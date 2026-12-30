import 'dart:math';

class SplashQuote {
  const SplashQuote({required this.text, required this.source});
  final String text;
  final String source;
}

const List<SplashQuote> _baseSplashQuotes = <SplashQuote>[
  SplashQuote(text: 'Ready for another round?', source: 'OpenPak'),
  SplashQuote(text: 'Who is online today?', source: 'OpenPak'),
  SplashQuote(text: 'Getting the party together…', source: 'OpenPak'),
];

List<SplashQuote> buildSplashQuotes() {
  final List<SplashQuote> quotes = List<SplashQuote>.from(_baseSplashQuotes);
  quotes.add(
    SplashQuote(
      text:
          'Your odds of landing on this particular loading quote were 1 in ${quotes.length + 1}.',
      source: 'vky',
    ),
  );
  return quotes;
}

SplashQuote pickRandomSplashQuote() {
  final List<SplashQuote> quotes = buildSplashQuotes();
  final int quoteIndex = Random().nextInt(quotes.length);
  return quotes[quoteIndex];
}
