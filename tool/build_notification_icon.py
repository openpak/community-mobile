"""Generate Android's small notification mask from the Community launcher."""
import argparse
import re
import subprocess
from pathlib import Path
import xml.etree.ElementTree as ET

DRAWABLE = Path(__file__).resolve().parents[1] / "android/app/src/main/res/drawable"
ANDROID = "http://schemas.android.com/apk/res/android"
A = "{" + ANDROID + "}"


def notification_icon():
    ET.register_namespace("android", ANDROID)
    icon = ET.parse(DRAWABLE / "openpak_community_mark.xml").getroot()
    # Crop the adaptive launcher's padding, keeping the gap and transparent eyes.
    for axis in ("width", "height"):
        icon.set(A + axis, "24dp")
    group = icon.find("group")
    for axis in ("X", "Y"):
        group.set(A + "scale" + axis, "1.5")
    for path in group.findall("path"):
        path.set(A + "fillColor", "@android:color/white")
    ET.indent(icon, space="    ")
    return ET.tostring(icon, encoding="utf-8") + b"\n"


def check_apk(apk, aapt2):
    # Resource shrinking renames the XML file. Resolve it through the resource table.
    table = subprocess.check_output([aapt2, "dump", "resources", apk], text=True)
    entry = re.search(
        r"drawable/ic_stat_fluxer\s+\(\) \(file\) (res/\S+\.xml)", table
    )
    if not entry:
        raise SystemExit("Missing default notification icon in APK")
    tree = subprocess.check_output(
        [aapt2, "dump", "xmltree", apk, "--file", entry[1]], text=True
    )
    paths = re.findall(r':pathData\([^)]*\)="([^"]+)"', tree)
    expected = ET.fromstring(notification_icon()).findall("group/path")
    if paths != [path.get(A + "pathData") for path in expected]:
        raise SystemExit("APK notification artwork differs from the Community mark")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    parser.add_argument("--apk", type=Path, help="Check packaged artwork without writing")
    parser.add_argument("--aapt2", default="aapt2")
    args = parser.parse_args()
    target = DRAWABLE / "ic_stat_fluxer.xml"
    data = notification_icon()
    if args.apk:
        check_apk(args.apk, args.aapt2)
    elif args.check:
        if target.read_bytes() != data:
            raise SystemExit("Run python3 tool/build_notification_icon.py")
    else:
        target.write_bytes(data)
