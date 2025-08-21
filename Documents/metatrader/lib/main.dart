// main.dart
// Flutter >=3.10

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const QuotesApp());
}

class QuotesApp extends StatelessWidget {
  const QuotesApp({super.key});

  @override
  Widget build(BuildContext context) {
    const black = Color(0xFF000000);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: black,
        colorScheme: const ColorScheme.dark(
          primary: Colors.white,
          surface: black,
          background: black,
        ),
        textTheme: GoogleFonts.robotoTextTheme(
          Theme.of(context).textTheme.apply(
            bodyColor: Colors.white,
            displayColor: Colors.white,
          ),
        ),
        useMaterial3: false,
        appBarTheme: const AppBarTheme(
          backgroundColor: black,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
          iconTheme: IconThemeData(color: Colors.white),
        ),
      ),
      home: const QuotesScreen(),
    );
  }
}

class QuotesScreen extends StatelessWidget {
  const QuotesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const grey = Color(0xFFAAAAAA);
    const divider = Color(0xFF333333);
    const red = Color(0xFFFF0000);
    const green = Color(0xFF00FF00);

    final staticQuotes = [
      StaticQuote(
        symbol: 'EURUSD',
        bidString: '1.1408^2',
        askString: '1.1409^6',
        lowFormatted: '1.14072',
        highFormatted: '1.14343',
        time: '07:38:03',
        spread: 14,
        change: 1,
        askChange: -1,
      ),
      StaticQuote(
        symbol: 'GBPUSD',
        bidString: '1.3541^1',
        askString: '1.3546^2',
        lowFormatted: '1.35398',
        highFormatted: '1.35648',
        time: '07:38:04',
        spread: 21,
        change: -1,
        askChange: 1,
      ),
    ];

    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          toolbarHeight: 56,
          leading: const Icon(Icons.menu, size: 24),
          title: const Text('Quotes'),
          actions: const [
            Icon(Icons.add, size: 24),
            SizedBox(width: 16),
            Icon(Icons.edit, size: 24),
            SizedBox(width: 8),
          ],
        ),
        body: ListView.separated(
          physics: const AlwaysScrollableScrollPhysics(),
          itemCount: staticQuotes.length,
          separatorBuilder: (_, __) => const Divider(
            height: 1,
            thickness: 1,
            color: divider,
          ),
          itemBuilder: (context, index) {
            final q = staticQuotes[index];
            final bidColor = q.change < 0 ? red : (q.change > 0 ? green : Colors.white);
            final askColor = q.askChange > 0 ? green : (q.askChange < 0 ? red : Colors.white);

            return Container(
              color: Colors.black,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              height: 84,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SizedBox(
                          width: 80,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                q.symbol,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                q.time,
                                style: const TextStyle(fontSize: 12, color: grey),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Sebaran: ${q.spread}',
                                style: const TextStyle(fontSize: 12, color: grey),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Align(
                            alignment: Alignment.centerRight,
                            child: buildPriceRichText(q.bidString, bidColor),
                          ),
                        ),
                        const SizedBox(width: 14),
                        SizedBox(
                          width: 80,
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: buildPriceRichText(q.askString, askColor),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Low: ${q.lowFormatted}  High: ${q.highFormatted}',
                    style: const TextStyle(fontSize: 12, color: grey),
                  ),
                ],
              ),
            );
          },
        ),
        bottomNavigationBar: const _BottomBar(),
      ),
    );
  }
}

class StaticQuote {
  const StaticQuote({
    required this.symbol,
    required this.bidString,
    required this.askString,
    required this.lowFormatted,
    required this.highFormatted,
    required this.time,
    required this.spread,
    required this.change,
    required this.askChange,
  });

  final String symbol;
  final String bidString;
  final String askString;
  final String lowFormatted;
  final String highFormatted;
  final String time;
  final int spread;
  final int change;
  final int askChange;
}

RichText buildPriceRichText(String priceWithSup, Color color) {
  String base = priceWithSup;
  String? superDigit;
  final caret = priceWithSup.indexOf('^');
  if (caret != -1 && caret < priceWithSup.length - 1) {
    base = priceWithSup.substring(0, caret);
    superDigit = priceWithSup.substring(caret + 1);
  }
  return RichText(
    text: TextSpan(
      style: TextStyle(
        color: color,
        fontSize: 24,
        fontWeight: FontWeight.bold,
        height: 1.0,
        fontFamily: GoogleFonts.roboto().fontFamily,
      ),
      children: [
        TextSpan(text: base),
        if (superDigit != null && superDigit.isNotEmpty)
          WidgetSpan(
            alignment: PlaceholderAlignment.aboveBaseline,
            baseline: TextBaseline.alphabetic,
            child: Transform.translate(
              offset: const Offset(0, -6),
              child: Text(
                superDigit,
                textScaleFactor: 0.7,
                style: TextStyle(
                  color: color,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  height: 1.0,
                  fontFamily: GoogleFonts.roboto().fontFamily,
                ),
              ),
            ),
          ),
      ],
    ),
  );
}

class _BottomBar extends StatelessWidget {
  const _BottomBar();

  @override
  Widget build(BuildContext context) {
    const blueLight = Color(0xFF00BFFF);
    const height = 56.0;

    Widget item(IconData icon, {Widget? badge}) {
      const color = blueLight;
      return Expanded(
        child: SizedBox(
          height: height,
          child: Center(
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Icon(icon, size: 24, color: color),
                if (badge != null) Positioned(right: -10, top: -6, child: badge),
              ],
            ),
          ),
        ),
      );
    }

    return Container(
      height: height,
      color: Colors.black,
      child: Row(
        children: [
          item(Icons.north_east),
          item(Icons.candlestick_chart),
          item(Icons.south_west),
          item(Icons.person_outline),
          item(
            Icons.chat_bubble_outline,
            badge: Container(
              padding: const EdgeInsets.all(2),
              decoration: const BoxDecoration(
                color: Color(0xFFFFA500),
                shape: BoxShape.circle,
              ),
              constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
              child: const Center(
                child: Text(
                  '1',
                  style: TextStyle(fontSize: 10, color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}