from pathlib import Path
import json
import sys
import zipfile

with zipfile.ZipFile(sys.argv[1]) as apk:
    assert apk.testzip() is None
    library, = (n for n in apk.namelist() if n.endswith('/libapp.so'))
    raw = apk.read(library)
    assert len([n for n in apk.namelist() if n.startswith('assets/licenses/') and not n.endswith('/')]) >= 63

labels = ('openPakShowDiscussions', 'openPakSearchGuides', 'openPakLobbyTitle',
          'openPakLiveNow', 'openPakShareReview', 'openPakMessagePreviews',
          'openPakMessagePreviewsHint', 'openPakMessagePreviewsError', 'retry', 'genericError')
langs = set()
for loc in Path('fastlane/metadata/android').iterdir():
    lang = loc.name.split('-')[0]
    langs.add(lang)
    strings = json.loads(Path('lib/l10n/fluxer_' + lang + '.arb').read_text())
    for key in labels:
        text = strings[key].split('\n')[-1]
        encodings = ['utf-8', 'utf-16le'] + (['latin1'] if text.isascii() or max(map(ord, text)) < 256 else [])
        assert text and any(text.encode(enc) in raw for enc in encodings), (lang, key)
    assert (loc / 'changelogs' / (sys.argv[2] + '.txt')).stat().st_size
assert langs == set('de en es fr it ja ko nl pl pt ru'.split())
print('Verified packaged labels and release notes for', sorted(langs))
