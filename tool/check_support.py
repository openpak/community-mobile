"""Check user-facing destinations after an upstream merge."""
import argparse
import json
from pathlib import Path
import re
import zipfile

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument('--apk', type=Path, help='Also inspect every packaged Dart snapshot')
args = parser.parse_args()
root = Path(__file__).resolve().parents[1]
forbidden = re.compile(
    r'(?:github\.com/fluxerapp(?:/|\b)|(?:@|https?://)(?:[\w.-]+\.)?'
    r'fluxer(?:status)?\.(?:com|app|dev|gg|gift)\b)', re.I)
# These labels must spell the filename exactly as the domain verifier expects.
file_labels = {'connectionTokenFileDescription', 'connectionTokenFileDownload',
               'connectionSaveTokenDialogTitle', 'connectionTokenSavedToast'}
filename = re.compile(r'(?<![\w-])fluxer-verification(?![\w-])', re.ASCII)
errors = []
for name in ('lib', 'android/app/src', 'ios/Runner', 'fastlane/metadata/android',
             'tool/fdroid', '.github/pull_request_template.md', 'CONTRIBUTING.md'):
    target = root / name
    for path in target.rglob('*') if target.is_dir() else [target]:
        if 'test' in path.parts or 'androidTest' in path.parts:
            continue
        if path.suffix not in {'.dart', '.arb', '.kt', '.swift', '.xml', '.txt',
                               '.plist', '.yml', '.yaml', '.md'}:
            continue
        text = path.read_text()
        if path.suffix == '.arb':
            messages = []
            for key, value in json.loads(text).items():
                if key.startswith('@') or not isinstance(value, str):
                    continue
                if key == 'connectionTokenFileDescription' and '.well-known' not in value:
                    errors.append(f'{path.relative_to(root)}:{key} (directory)')
                if key in file_labels:
                    value, count = filename.subn('', value)
                    if count != 1:
                        errors.append(f'{path.relative_to(root)}:{key} (filename)')
                if 'fluxer' in value.casefold():
                    errors.append(f'{path.relative_to(root)}:{key}')
                messages.append(value)
            text = '\n'.join(messages)
        for i, line in enumerate(text.splitlines(), 1):
            if line.lstrip().startswith('//'):
                continue
            if re.search(r'\bfluxer\.dev\b', line, re.I) or forbidden.search(line):
                errors.append(f'{path.relative_to(root)}:{i}')
if args.apk:
    # Inspect the Dart UI, leaving third-party attribution and native parsers intact.
    with zipfile.ZipFile(args.apk) as apk:
        snapshots = [n for n in apk.namelist() if re.fullmatch(r'lib/[^/]+/libapp\.so', n)]
        if not snapshots:
            raise SystemExit('Missing Android Dart snapshot')
        for name in snapshots:
            data = apk.read(name).lower()
            for marker in (b'fluxer.dev', b'github.com/fluxerapp/', b'feedback.fluxer.com'):
                if marker in data or marker.decode().encode('utf-16le') in data:
                    errors.append(f'{name}: {marker.decode()}')
if errors:
    raise SystemExit('Upstream branding or destination in ' + ', '.join(errors[:20]))
print('OpenPak mobile support destinations passed')
