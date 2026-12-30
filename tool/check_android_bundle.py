"""Preflight the standalone Community bundle before signing or upload."""

import argparse
import json
import os
import struct
import subprocess
import xml.etree.ElementTree as ET
from pathlib import Path
from zipfile import ZipFile

ANDROID = "{http://schemas.android.com/apk/res/android}"
PACKAGE = "org.openpak.community"
ABIS = {"arm64-v8a", "armeabi-v7a", "x86_64"}
LIBRARIES = {
    "libapp.so",
    "libflutter.so",
    "libfluxer_markdown_parser.so",
    "libfluxer_altcha.so",
    "libfluxer_voice.so",
}


def check_manifest(root, version):
    app = root.find("application")
    if (
        root.get("package") != PACKAGE
        or app is None
        or app.get(ANDROID + "label") != "OpenPak Community"
    ):
        raise ValueError("Expected standalone OpenPak Community")
    if version < 1 or root.get(ANDROID + "versionCode") != str(version):
        raise ValueError("Unexpected Community version code")
    if app.get(ANDROID + "debuggable", "false") != "false":
        raise ValueError("Debuggable application")
    handlers = []
    for component in [*app.findall("activity"), *app.findall("activity-alias")]:
        for intent in component.findall("intent-filter"):
            data = intent.findall("data")
            if not any(d.get(ANDROID + "scheme") == PACKAGE for d in data):
                continue
            categories = {c.get(ANDROID + "name") for c in intent.findall("category")}
            if (
                component.get(ANDROID + "exported") != "true"
                or not {
                    "android.intent.category.BROWSABLE",
                    "android.intent.category.DEFAULT",
                }
                <= categories
                or not any(
                    a.get(ANDROID + "name") == "android.intent.action.VIEW"
                    for a in intent.findall("action")
                )
                or len(data) != 1
                or data[0].attrib
                != {
                    ANDROID + "scheme": PACKAGE,
                    ANDROID + "host": "auth",
                    ANDROID + "path": "/sso/callback",
                }
            ):
                raise ValueError("Unexpected OpenPak sign-in filter")
            handlers.append(component.get(ANDROID + "name"))
    if handlers != ["com.fluxer.SsoCallbackActivity"]:
        raise ValueError("Expected one OpenPak sign-in callback")


def check_play_manifest(root):
    for name in ("READ_MEDIA_IMAGES", "READ_MEDIA_VIDEO",
                 "READ_MEDIA_VISUAL_USER_SELECTED", "READ_EXTERNAL_STORAGE"):
        if root.find(f"uses-permission[@{ANDROID}name='android.permission.{name}']") is not None:
            raise ValueError(f"Unexpected gallery permission {name}")

    app = root.find("application")
    if app is None:
        raise ValueError("Missing Community application")
    permissions = {entry.get(ANDROID + "name", "") for entry in root.findall("uses-permission")}
    types = {name for name in permissions if name.startswith("android.permission.FOREGROUND_SERVICE_")}
    if types != {"android.permission.FOREGROUND_SERVICE_DATA_SYNC",
                 "android.permission.FOREGROUND_SERVICE_MEDIA_PLAYBACK"}:
        raise ValueError(f"Unexpected Play foreground permissions: {sorted(types)}")
    if permissions & {"android.permission.USE_FULL_SCREEN_INTENT", "android.permission.MANAGE_OWN_CALLS"}:
        raise ValueError("Unexpected call permission in Play chat")
    expected = {
        "com.fluxer.UploadKeepAliveService": ("dataSync", "0x00000001"),
        "com.ryanheise.audioservice.AudioService": ("mediaPlayback", "0x00000002"),
    }
    for component in app:
        name = component.get(ANDROID + "name", "")
        if name.startswith("com.hiennv.flutter_callkit_incoming.") or name.endswith(".ScreenShareForegroundService"):
            raise ValueError(f"Unexpected call component {name}")
        service_type = component.get(ANDROID + "foregroundServiceType")
        if component.tag == "service" and service_type is not None:
            if service_type not in expected.pop(name, ()):
                raise ValueError(f"Unexpected foreground service {name}")
    if expected:
        raise ValueError(f"Missing foreground service: {sorted(expected)}")
    metadata = {
        m.get(ANDROID + "name"): m.get(ANDROID + "value")
        for m in app.findall("meta-data")
    }
    for flag in ("firebase_messaging_auto_init_enabled", "firebase_analytics_collection_enabled"):
        if metadata.get(flag) != "false":
            raise ValueError(f"Expected {flag} disabled before consent")
    for key in ("PUSH_PROVIDER", "PUSH_PROVIDER_FLAVOR"):
        if metadata.get("com.fluxer." + key) != "fcm":
            raise ValueError("Expected Community FCM flavor")
    if metadata.get("com.fluxer.BUILD_ENVIRONMENT") != "stable":
        raise ValueError("Expected stable Community")
    if (
        root.find(f"uses-permission[@{ANDROID}name='com.android.vending.BILLING']")
        is not None
    ):
        raise ValueError("Unexpected Play billing permission")
    for kind, action, name, exported in (
        ("receiver", "com.google.android.c2dm.intent.RECEIVE", "Receiver", "true"),
        ("service", "com.google.firebase.MESSAGING_EVENT", "Service", "false"),
    ):
        component = app.find(
            f"{kind}[@{ANDROID}name='com.fluxer.FluxerFirebaseMessaging{name}']"
        )
        if (
            component is None
            or component.get(ANDROID + "exported") != exported
            or component.get(ANDROID + "enabled") == "false"
            or component.find(f"intent-filter/action[@{ANDROID}name='{action}']")
            is None
        ):
            raise ValueError(f"Missing or misconfigured Community FCM {kind}")
        if (
            kind == "receiver"
            and component.get(ANDROID + "permission")
            != "com.google.android.c2dm.permission.SEND"
        ):
            raise ValueError("Unprotected FCM receiver")
        stock = "io.flutter.plugins.firebase.messaging.FlutterFirebaseMessaging" + name
        if app.find(f"{kind}[@{ANDROID}name='{stock}']") is not None:
            raise ValueError(f"Duplicate Flutter FCM {kind}")


def check_play_telecom(archive):
    # DEX encodes this short ASCII method name with a one-byte length.
    # Check every split, including dependencies outside the app package.
    method = b"registerPhoneAccount"
    marker = bytes([len(method)]) + method + b"\0"
    dex = [name for name in archive.namelist() if "/dex/" in name and name.endswith(".dex")]
    if not dex:
        raise ValueError("Missing compiled Android code")
    for name in dex:
        if marker in archive.read(name):
            raise ValueError(f"Unexpected Telecom registration reference in {name}")


def check_audio_controls(names):
    # audio_service resolves these drawables by name at runtime, after shrinking.
    files = {Path(name).stem for name in names if name.startswith("base/res/drawable")}
    required = {"ic_stat_fluxer", "audio_service_pause", "audio_service_play_arrow",
                "audio_service_stop"}
    if missing := required - files:
        raise ValueError(f"Missing Android playback icons: {sorted(missing)}")


def check_libraries(names):
    libraries = {}
    for name in names:
        if name.startswith("base/lib/") and name.endswith(".so"):
            _, _, abi, lib = name.split("/")
            libraries.setdefault(abi, set()).add(lib)
    if libraries.keys() != ABIS:
        raise ValueError(f"Unexpected Community architectures: {sorted(libraries)}")
    required = LIBRARIES.union(*libraries.values())
    for abi, available in libraries.items():
        missing = required - available
        if missing:
            raise ValueError(f"{abi} missing {sorted(missing)}")


def check_elf_alignment(stream, name, machine):
    # ELF64 little-endian program headers. Only PT_LOAD segments are mapped.
    header = stream.read(64)
    if (
        len(header) != 64
        or header[:6] != b"\x7fELF\x02\x01"
        or struct.unpack_from("<H", header, 18)[0] != machine
    ):
        raise ValueError(f"Unexpected ELF architecture in {name}")
    offset = struct.unpack_from("<Q", header, 32)[0]
    size, count = struct.unpack_from("<HH", header, 54)
    if offset < 64 or size != 56 or not count:
        raise ValueError(f"Invalid program headers in {name}")
    stream.seek(offset)
    found = False
    for _ in range(count):
        raw = stream.read(size)
        if len(raw) != size:
            raise ValueError(f"Truncated program headers in {name}")
        kind, _, file_offset, address, _, _, _, align = struct.unpack("<II6Q", raw)
        if kind != 1:
            continue
        found = True
        if align < 16384 or align & (align - 1) or (address - file_offset) % align:
            raise ValueError(f"Invalid 16 KB load alignment in {name}")
    if not found:
        raise ValueError(f"No load segments in {name}")


def check_page_sizes(archive, config):
    native = config.get("optimizations", {}).get("uncompressNativeLibraries", {})
    if native.get("enabled") and native.get("alignment") != "PAGE_ALIGNMENT_16K":
        raise ValueError("Expected 16 KB ZIP alignment for uncompressed libraries")
    machines = {"arm64-v8a": 183, "x86_64": 62}
    checked = 0
    for item in archive.infolist():
        parts = item.filename.split("/")
        if (
            len(parts) == 4
            and parts[1] == "lib"
            and parts[2] in machines
            and parts[3].endswith(".so")
        ):
            with archive.open(item) as stream:
                check_elf_alignment(stream, item.filename, machines[parts[2]])
            checked += 1
    return checked


def firebase_values(config):
    try:
        project = config["project_info"]
        (client,) = [
            entry
            for entry in config["client"]
            if entry["client_info"]["android_client_info"]["package_name"] == PACKAGE
        ]
        values = {
            "project_id": project["project_id"],
            "gcm_defaultSenderId": project["project_number"],
            "google_app_id": client["client_info"]["mobilesdk_app_id"],
            "google_api_key": client["api_key"][0]["current_key"],
        }
    except (KeyError, TypeError, IndexError, ValueError):
        raise ValueError("Expected one Community Android Firebase client") from None
    if not all(isinstance(value, str) and value.strip() for value in values.values()):
        raise ValueError("Incomplete Community Firebase configuration")
    sender = values["gcm_defaultSenderId"]
    if not sender.isdecimal() or not values["google_app_id"].startswith(
        f"1:{sender}:android:"
    ):
        raise ValueError("Community Firebase sender and Android app disagree")
    return values


def check_resource(name, expected, dump):
    # A single default string prevents locale-specific project overrides.
    lines = [line.strip() for line in dump.splitlines() if line.strip()]
    if (
        len(lines) != 3
        or lines[0] != f"Package '{PACKAGE}':"
        or not lines[1].endswith(f" - string/{name}")
        or lines[2] != f'(default) - [STR] "{expected}"'
    ):
        raise ValueError(f"Unexpected Community Firebase resource {name}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("bundle", type=Path)
    parser.add_argument("version_code", type=int)
    parser.add_argument("--bundletool", default=os.environ.get("BUNDLETOOL_JAR"))
    parser.add_argument(
        "--play", action="store_true", help="Require stable FCM and no billing"
    )
    parser.add_argument(
        "--firebase-config",
        type=Path,
        help="Expected Community google-services.json for --play",
    )
    args = parser.parse_args()
    if args.firebase_config and not args.play:
        parser.error("--firebase-config requires --play")
    if not args.bundletool:
        parser.error("Pass --bundletool or set BUNDLETOOL_JAR")
    java = ["java", "-jar", args.bundletool]
    bundle = f"--bundle={args.bundle}"
    subprocess.run([*java, "validate", bundle], check=True, stdout=subprocess.DEVNULL)
    xml = subprocess.check_output([*java, "dump", "manifest", "--module=base", bundle])
    manifest = ET.fromstring(xml)
    check_manifest(manifest, args.version_code)
    if args.play:
        check_play_manifest(manifest)
        path = args.firebase_config or Path("android/app/google-services.json")
        values = firebase_values(json.loads(path.read_text(encoding="utf-8")))
        for name, expected in values.items():
            dump = subprocess.check_output(
                [
                    *java,
                    "dump",
                    "resources",
                    bundle,
                    f"--resource=string/{name}",
                    "--values",
                ],
                text=True,
            )
            check_resource(name, expected, dump)
        print("Verified packaged Community Firebase client and sender")
    with ZipFile(args.bundle) as archive:
        check_libraries(archive.namelist())
        check_audio_controls(archive.namelist())
        if args.play:
            check_play_telecom(archive)
            config = json.loads(
                subprocess.check_output([*java, "dump", "config", bundle])
            )
            checked = check_page_sizes(archive, config)
            print(f"Verified 16 KB alignment for {checked} 64-bit libraries")
    print(
        f"Verified {PACKAGE} {args.version_code}, sign-in callback and {', '.join(sorted(ABIS))}"
    )


if __name__ == "__main__":
    main()
