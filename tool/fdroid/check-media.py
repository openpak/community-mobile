"""Reject Android catalogue APKs with incomplete MediaKit libraries."""

from pathlib import Path
import sys
import zipfile


def check_media(apk: Path) -> None:
    with zipfile.ZipFile(apk) as archive:
        files = set(archive.namelist())
        abis = {name.split("/")[1] for name in files if name.endswith("/libapp.so")}
        if not abis:
            raise ValueError("No Flutter application library")
        for abi in sorted(abis):
            for library in ("mpv", "mediakitandroidhelper"):
                name = f"lib/{abi}/lib{library}.so"
                if name not in files or not archive.getinfo(name).file_size:
                    raise ValueError(f"Missing playback library {name}")
        for name in (
            "assets/MediaKitAndroidHelper.LICENSE",
            "assets/licenses/mpv-android/LICENSE",
            "assets/licenses/mpv-android/NOTICE",
            "assets/licenses/mpv/LICENSE.GPL",
            "assets/licenses/ffmpeg/COPYING.GPLv3",
        ):
            if name not in files or not archive.getinfo(name).file_size:
                raise ValueError(f"Missing Android playback notice {name}")
        notice = Path(__file__).with_name("android-libmpv.txt").read_bytes()
        if archive.read("assets/flutter_assets/assets/licenses/android-libmpv.txt") != notice:
            raise ValueError("Unexpected F-Droid playback notice")
        print("Verified MediaKit libraries for", ", ".join(sorted(abis)))


if __name__ == "__main__":
    check_media(Path(sys.argv[1]))
