"""Use Maven Central's mpv runtime with the existing MediaKit Android plugin."""

import json
import shutil
from pathlib import Path
from urllib.parse import unquote, urlparse

name = "media_kit_libs_android_video"
config = json.loads(Path(".dart_tool/package_config.json").read_text())
entry = next(p for p in config["packages"] if p["name"] == name)
url = urlparse(entry["rootUri"])
if url.scheme != "file":
    raise SystemExit("Expected MediaKit in the package cache")
src = Path(unquote(url.path))
out = Path(".dart_tool/fdroid-mpv")
shutil.copytree(
    src, out, ignore=shutil.ignore_patterns("build", ".gradle", ".dart_tool")
)
pubspec = out / "pubspec.yaml"
if "version: 1.3.9" not in pubspec.read_text().splitlines():
    raise SystemExit("Review MediaKit dependencies after upgrades")
pubspec.write_text(pubspec.read_text().replace("resolution: workspace\n", ""))
gradle = out / "android/build.gradle"
before, marker, _ = gradle.read_text().partition("task downloadDependencies")
old = 'implementation fileTree(dir: "$buildDir/output", include: "*.jar")'
if not marker or before.count(old) != 1:
    raise SystemExit("Unexpected MediaKit build")
gradle.write_text(
    before.replace(old, "implementation 'dev.edde746:mpv-android:0.1.0'").rstrip()
    + "\n"
)
override = Path("pubspec_overrides.yaml")
text = override.read_text()
start = text.index("  media_kit_libs_android_video:\n")
end = text.index("  media_kit_libs_ios_video:\n", start)
override.write_text(text[:start] + f"  {name}:\n    path: {out}\n" + text[end:])

# The F-Droid candidate uses the minimum supported by this AAR.
app = Path("android/app/build.gradle.kts")
text = app.read_text()
old_sdk = "minSdk = flutter.minSdkVersion"
if text.count(old_sdk) != 1:
    raise SystemExit("Review the Android minimum before changing playback libraries")
app.write_text(
    text.replace(old_sdk, "minSdk = if (fdroidBuild) 25 else flutter.minSdkVersion")
)
