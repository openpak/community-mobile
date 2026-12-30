import copy
import io
import struct
import unittest
import xml.etree.ElementTree as ET
from pathlib import Path
from zipfile import ZipFile

from check_android_bundle import (
    ANDROID,
    check_audio_controls,
    check_libraries,
    check_manifest,
    check_page_sizes,
    check_play_manifest,
    check_play_telecom,
    check_resource,
    firebase_values,
)


class TelecomTest(unittest.TestCase):
    def test_check_all_compiled_splits(self):
        import io
        from zipfile import ZipFile

        with ZipFile(io.BytesIO(), "w") as archive:
            with self.assertRaisesRegex(ValueError, "Missing compiled"):
                check_play_telecom(archive)
            archive.writestr("base/dex/classes.dex", b"\x16unregisterPhoneAccount\0")
            check_play_telecom(archive)
            archive.writestr("base/dex/classes2.dex", b"\x14registerPhoneAccount\0")
            with self.assertRaisesRegex(ValueError, "Telecom registration"):
                check_play_telecom(archive)


class AudioControlsTest(unittest.TestCase):
    def test_release_keeps_all_dynamic_drawables(self):
        names = {
            "base/res/drawable/ic_stat_fluxer.xml",
            "base/res/drawable-hdpi-v4/audio_service_stop.png",
            "base/res/drawable-hdpi-v4/audio_service_pause.png",
            "base/res/drawable-hdpi-v4/audio_service_play_arrow.png",
        }
        check_audio_controls(names)
        for missing in names:
            with self.subTest(missing=missing):
                with self.assertRaisesRegex(ValueError, "playback icons"):
                    check_audio_controls((names - {missing}) | {"base/assets/" + Path(missing).name})


class FirebaseTest(unittest.TestCase):
    def setUp(self):
        self.client = {
            "client_info": {
                "android_client_info": {"package_name": "org.openpak.community"},
                "mobilesdk_app_id": "1:123:android:abcd",
            },
            "api_key": [{"current_key": "test-key"}],
        }
        other = copy.deepcopy(self.client)
        other["client_info"]["android_client_info"]["package_name"] = (
            "org.openpak.staff"
        )
        other["api_key"][0]["current_key"] = "other-key"
        self.config = {
            "project_info": {"project_id": "test-project", "project_number": "123"},
            "client": [other, self.client],
        }

    def test_selects_community_and_rejects_resource_mismatches(self):
        values = firebase_values(self.config)
        self.assertEqual(values["google_api_key"], "test-key")
        self.assertEqual(len(values), 4)
        for name, value in values.items():
            dump = (
                "Package 'org.openpak.community':\n"
                f"0x7f120062 - string/{name}\n"
                f'\t(default) - [STR] "{value}"\n'
            )
            check_resource(name, value, dump)
            for invalid in (
                "",
                dump.replace(value, "wrong-project"),
                dump + '(fr) - [STR] "other"',
            ):
                with self.assertRaises(ValueError) as err:
                    check_resource(name, value, invalid)
                self.assertNotIn("test-key", str(err.exception))

    def test_wrong_sender(self):
        self.config["project_info"]["project_number"] = "456"
        with self.assertRaises(ValueError):
            firebase_values(self.config)

    def test_missing_or_duplicate_client(self):
        for clients in (self.config["client"][:1], [self.client, self.client]):
            with self.assertRaises(ValueError):
                firebase_values(dict(self.config, client=clients))


class PageSizeTest(unittest.TestCase):
    def check(
        self,
        alignment=16384,
        address=0,
        zip_alignment="PAGE_ALIGNMENT_16K",
        machine=183,
        trim=0,
    ):
        header = bytearray(64)
        header[:6] = b"\x7fELF\x02\x01"
        struct.pack_into("<H", header, 18, machine)
        struct.pack_into("<Q", header, 32, 64)
        struct.pack_into("<HH", header, 54, 56, 2)
        first = struct.pack("<II6Q", 1, 0, 0, 0, 0, 0, 0, 65536)
        second = struct.pack("<II6Q", 1, 0, 0, address, 0, 0, 0, alignment)
        native = {"enabled": True, "alignment": zip_alignment}
        config = {"optimizations": {"uncompressNativeLibraries": native}}
        with ZipFile(io.BytesIO(), "w") as archive:
            archive.writestr("base/lib/armeabi-v7a/a.so", b"32-bit")
            archive.writestr(
                "feature/lib/arm64-v8a/a.so", header + first + second[: 56 - trim]
            )
            return check_page_sizes(archive, config)

    def test_alignment(self):
        self.assertEqual(self.check(), 1)
        for args in (
            {"alignment": 4096},
            {"alignment": 24576},
            {"address": 4096},
            {"zip_alignment": "PAGE_ALIGNMENT_4K"},
            {"machine": 62},
            {"trim": 1},
        ):
            with self.subTest(args=args), self.assertRaises(ValueError):
                self.check(**args)


class BundleTest(unittest.TestCase):
    def setUp(self):
        # Resolve the source placeholders as the Android manifest merger does.
        source = (
            Path(__file__).resolve().parents[1]
            / "android/app/src/main/AndroidManifest.xml"
        )
        self.root = ET.parse(source).getroot()
        self.root.set("package", "org.openpak.community")
        self.root.set(ANDROID + "versionCode", "12")
        self.app = self.root.find("application")
        self.app.set(ANDROID + "label", "OpenPak Community")
        self.callback = self.app.find(
            f"activity[@{ANDROID}name='.SsoCallbackActivity']"
        )
        self.callback.set(ANDROID + "name", "com.fluxer.SsoCallbackActivity")

    def play_manifest(self):
        for key, value in [("PUSH_PROVIDER", "fcm"), ("BUILD_ENVIRONMENT", "stable")]:
            self.app.find(f"meta-data[@{ANDROID}name='com.fluxer.{key}']").set(
                ANDROID + "value", value
            )
        source = (
            Path(__file__).resolve().parents[1]
            / "android/app/src/fcm/AndroidManifest.xml"
        )
        flavor = ET.parse(source).getroot()
        for permission in flavor.findall("uses-permission"):
            if permission.get("{http://schemas.android.com/tools}node") == "remove":
                for entry in self.root.findall("uses-permission"):
                    if entry.get(ANDROID + "name") == permission.get(ANDROID + "name"):
                        self.root.remove(entry)
        for component in flavor.find("application"):
            if component.get("{http://schemas.android.com/tools}node") == "remove":
                for entry in self.app.findall(component.tag):
                    if entry.get(ANDROID + "name") == component.get(ANDROID + "name"):
                        self.app.remove(entry)
            else:
                self.app.append(component)
        self.app.find(f"service[@{ANDROID}name='.UploadKeepAliveService']").set(
            ANDROID + "name", "com.fluxer.UploadKeepAliveService"
        )

    def test_play_uses_android_picker(self):
        self.play_manifest()
        for name in ("READ_MEDIA_IMAGES", "READ_MEDIA_VIDEO",
                     "READ_MEDIA_VISUAL_USER_SELECTED", "READ_EXTERNAL_STORAGE"):
            with self.subTest(permission=name):
                root = copy.deepcopy(self.root)
                ET.SubElement(root, "uses-permission", {ANDROID + "name": "android.permission." + name})
                with self.assertRaisesRegex(ValueError, name):
                    check_play_manifest(root)

    def test_play_foreground_services(self):
        self.play_manifest()
        check_play_manifest(self.root)
        for permission in ("FOREGROUND_SERVICE_PHONE_CALL", "FOREGROUND_SERVICE_MICROPHONE",
                           "FOREGROUND_SERVICE_CAMERA", "FOREGROUND_SERVICE_MEDIA_PROJECTION",
                           "USE_FULL_SCREEN_INTENT", "MANAGE_OWN_CALLS"):
            root = copy.deepcopy(self.root)
            ET.SubElement(root, "uses-permission", {ANDROID + "name": "android.permission." + permission})
            with self.assertRaisesRegex(ValueError, "permission"):
                check_play_manifest(root)
        for service in self.app.findall("service"):
            key = ANDROID + "foregroundServiceType"
            if key not in service.attrib:
                continue
            mask = {"dataSync": "0x00000001", "mediaPlayback": "0x00000002"}[service.get(key)]
            service.set(key, "0x00000084")
            with self.assertRaisesRegex(ValueError, "Unexpected foreground service"):
                check_play_manifest(self.root)
            del service.attrib[key]
            with self.assertRaisesRegex(ValueError, "Missing foreground service"):
                check_play_manifest(self.root)
            service.set(key, mask)
        check_play_manifest(self.root)
        ET.SubElement(self.app, "receiver", {
            ANDROID + "name": "com.hiennv.flutter_callkit_incoming.CallkitIncomingBroadcastReceiver"
        })
        with self.assertRaisesRegex(ValueError, "Unexpected call component"):
            check_play_manifest(self.root)

    def test_google_consent_defaults(self):
        self.play_manifest()
        for flag in ("firebase_messaging_auto_init_enabled", "firebase_analytics_collection_enabled"):
            setting = self.app.find(f"meta-data[@{ANDROID}name='{flag}']")
            for value in ("true", ""):
                setting.set(ANDROID + "value", value)
                with self.assertRaisesRegex(ValueError, flag):
                    check_play_manifest(self.root)
            setting.set(ANDROID + "value", "false")

    def test_play(self):
        with self.assertRaises(ValueError):
            check_play_manifest(self.root)
        self.play_manifest()
        check_play_manifest(self.root)
        ET.SubElement(
            self.root,
            "uses-permission",
            {ANDROID + "name": "com.android.vending.BILLING"},
        )
        with self.assertRaises(ValueError):
            check_play_manifest(self.root)

    def test_play_delivery(self):
        self.play_manifest()
        for kind, name, key, wrong in [
            ("receiver", "Receiver", "permission", ""),
            ("receiver", "Receiver", "enabled", "false"),
            ("service", "Service", "exported", "true"),
        ]:
            root = copy.deepcopy(self.root)
            component = root.find(
                f"application/{kind}[@{ANDROID}name='com.fluxer.FluxerFirebaseMessaging{name}']"
            )
            component.set(ANDROID + key, wrong)
            with self.assertRaises(ValueError):
                check_play_manifest(root)
        ET.SubElement(
            self.app,
            "receiver",
            {
                ANDROID
                + "name": "io.flutter.plugins.firebase.messaging.FlutterFirebaseMessagingReceiver"
            },
        )
        with self.assertRaises(ValueError):
            check_play_manifest(self.root)

    def test_release(self):
        check_manifest(self.root, 12)

    def test_other_apps(self):
        for package in ["org.openpak.staff", "org.openpak.openpak"]:
            self.root.set("package", package)
            with self.assertRaises(ValueError):
                check_manifest(self.root, 12)

    def test_wrong_version_or_debug(self):
        with self.assertRaises(ValueError):
            check_manifest(self.root, 13)
        self.app.set(ANDROID + "debuggable", "true")
        with self.assertRaises(ValueError):
            check_manifest(self.root, 12)

    def test_ambiguous_callback(self):
        self.app.append(copy.deepcopy(self.callback))
        with self.assertRaises(ValueError):
            check_manifest(self.root, 12)

    def test_wrong_callback(self):
        self.callback.find("intent-filter/data").set(ANDROID + "path", "/other")
        with self.assertRaises(ValueError):
            check_manifest(self.root, 12)

    def test_architectures(self):
        libs = [
            f"base/lib/{abi}/lib{name}.so"
            for abi in ("arm64-v8a", "armeabi-v7a", "x86_64")
            for name in (
                "app",
                "flutter",
                "fluxer_altcha",
                "fluxer_markdown_parser",
                "fluxer_voice",
            )
        ]
        check_libraries(libs)
        with self.assertRaises(ValueError):
            check_libraries(libs + ["base/lib/arm64-v8a/libsqlite3.so"])
        for incomplete in [libs[:-1], libs[:-5], libs + ["base/lib/x86/libapp.so"]]:
            with self.assertRaises(ValueError):
                check_libraries(incomplete)


if __name__ == "__main__":
    unittest.main()
