"""Verify the merged stable APK's browser return path and optional device routing."""

import argparse
import os
from pathlib import Path
import subprocess
import xml.etree.ElementTree as ET

PACKAGE = "org.openpak.community"
ACTIVITY = "com.fluxer.SsoCallbackActivity"
CALLBACK = f"{PACKAGE}://auth/sso/callback"
ANDROID = "{http://schemas.android.com/apk/res/android}"
VIEW = "android.intent.action.VIEW"
BROWSE = "android.intent.category.BROWSABLE"
DEFAULT = "android.intent.category.DEFAULT"


def check_manifest(xml):
    root = ET.fromstring(xml)
    if root.get("package") != PACKAGE:
        raise ValueError("wrong application ID")
    matches = []
    for component in root.findall("application/*"):
        if component.tag not in ("activity", "activity-alias"):
            continue
        for intent in component.findall("intent-filter"):
            data = intent.findall("data")
            if not any(item.get(ANDROID + "scheme") == PACKAGE for item in data):
                continue
            # Android combines all data elements in a filter. Reject additional
            # host, scheme or path alternatives even on the intended activity.
            if (component.tag != "activity" or
                    component.get(ANDROID + "name") != ACTIVITY or
                    component.get(ANDROID + "exported") != "true" or
                    component.get(ANDROID + "enabled", "true") != "true" or
                    {a.get(ANDROID + "name") for a in intent.findall("action")} != {VIEW} or
                    not {BROWSE, DEFAULT} <= {c.get(ANDROID + "name") for c in intent.findall("category")} or
                    [item.attrib for item in data] != [{
                        ANDROID + "scheme": PACKAGE,
                        ANDROID + "host": "auth",
                        ANDROID + "path": "/sso/callback",
                    }]):
                raise ValueError("unexpected Community callback filter")
            matches.append(component)
    if len(matches) != 1:
        raise ValueError("expected exactly one Community callback")


def check_device(adb):
    # No package restriction. A competing handler must fail the check.
    for url, expected in (
        (CALLBACK, [f"{PACKAGE}/{ACTIVITY}"]),
        (CALLBACK + "/extra", []),
    ):
        result = subprocess.check_output([
            adb, "shell", "cmd", "package", "query-activities", "--components",
            "-a", VIEW, "-c", BROWSE, "-c", DEFAULT, "-d", url,
        ], text=True).strip()
        handlers = [] if result == "No activities found" else result.splitlines()
        if handlers != expected:
            raise ValueError("unexpected installed sign-in handlers")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("apk", type=Path)
    parser.add_argument("--device", action="store_true")
    args = parser.parse_args()
    sdk = Path(os.environ["ANDROID_HOME"])
    analyzer = sdk / "cmdline-tools/latest/bin/apkanalyzer"
    check_manifest(subprocess.check_output([analyzer, "manifest", "print", args.apk]))
    print("PASS packaged Android sign-in callback")
    if args.device:
        check_device(sdk / "platform-tools/adb")
