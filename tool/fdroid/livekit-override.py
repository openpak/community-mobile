"""Use the locally compiled LiveKit Android libraries from the pinned SDK."""

import json
import shutil
from pathlib import Path
from urllib.parse import unquote, urlparse

base = Path(".dart_tool/fdroid-livekit")
provider = base / "livekit_ffi"
config = json.loads(Path(".dart_tool/package_config.json").read_text())
entry = next(p for p in config["packages"] if p["name"] == "livekit_ffi")
uri = urlparse(entry["rootUri"])
if uri.scheme != "file":
    raise SystemExit("Expected the hosted livekit_ffi package in a clean checkout")
source = Path(unquote(uri.path))
if "version: 0.16.0" not in (source / "pubspec.yaml").read_text().splitlines():
    raise SystemExit("Review LiveKit bindings and native library versions together")
shutil.copytree(source, provider)
hook = provider / "hook/build.dart"
shutil.copyfile(Path(__file__).with_name("livekit-hook.dart"), hook)
for triple in [
    "aarch64-linux-android",
    "armv7-linux-androideabi",
    "x86_64-linux-android",
]:
    dest = provider / "android-libs" / triple
    dest.mkdir(parents=True)
    shutil.copyfile(
        base / "sdk/target" / triple / "release/liblivekit_ffi.so",
        dest / "liblivekit_ffi.so",
    )
with Path("pubspec_overrides.yaml").open("a") as overrides:
    overrides.write(f"\n  livekit_ffi:\n    path: {provider}\n")
