import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class Html5GameLobbyPage extends StatelessWidget {
  const Html5GameLobbyPage({super.key});

  static final List<Map<String, String>> _games = [
    {'name': 'Daily Lucky Spin Wheel', 'tag': 'NEW • BONUS', 'url': 'https://://mosabitshob.comspin_wheel/'},
    {'name': 'Astrodice 3D', 'tag': '3D CASINO', 'url': 'https://://mosabitshob.comCASINO_BUNDLE/Astrodice_3D/'},
    {'name': 'Balloon Crash', 'tag': 'HOT • MULTIPLIER', 'url': 'https://://mosabitshob.comCASINO_BUNDLE/Balloon-Crash/'},
    {'name': 'Chicken Road', 'tag': 'POPULAR', 'url': 'https://://mosabitshob.comCASINO_BUNDLE/Chicken-Road/'},
    {'name': 'Money Wheel', 'tag': 'VIP SPIN', 'url': 'https://://mosabitshob.comCASINO_BUNDLE/Money-Wheel/'},
    {'name': 'Orbit Crash', 'tag': '3D SPACE', 'url': 'https://://mosabitshob.comCASINO_BUNDLE/Orbit-Crash/'},
    {'name': 'Golden Plinko', 'tag': 'INSTANT WIN', 'url': 'https://://mosabitshob.comCASINO_BUNDLE/plinko/'},
    {'name': 'Mini Roulette', 'tag': 'CLASSIC', 'url': 'https://://mosabitshob.comCASINO_BUNDLE/mini-rullet/'},
    {'name': 'Jungle Crash', 'tag': 'ADVENTURE', 'url': 'https://://mosabitshob.comCASINO_BUNDLE/Jungle_Crash/'},
    {'name': 'Royal Step Casino', 'tag': 'VIP', 'url': 'https://://mosabitshob.comCASINO_BUNDLE/Royal-step-Casino/'},
    {'name': 'Lucky Card', 'tag': 'CARDS', 'url': 'https://://mosabitshob.comCASINO_BUNDLE/Lucky_Card/'},
    {'name': 'Rock Paper Scissors', 'tag': 'QUICK MATCH', 'url': 'https://://mosabitshob.comrps/'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF07070D),
      appBar: AppBar(
        backgroundColor: const Color(0xFF10101A),
        title: const Text('3D HTML5 & VIP Casino Lobby', style: TextStyle(color: Color(0xFFF5B942), fontWeight: FontWeight.bold)),
        iconTheme: const IconThemeData(color: Color(0xFFF5B942)),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(14),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.05,
        ),
        itemCount: _games.length,
        itemBuilder: (ctx, i) {
          final g = _games[i];
          return InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: () => Navigator.push(ctx, MaterialPageRoute(builder: (_) => _GameWebScreen(title: g['name']!, url: g['url']!))),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFF1A1508), Color(0xFF0E0E18)], begin: Alignment.topLeft, end: Alignment.bottomRight),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFF5B942), width: 1.2),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.network(
                    'assets/games/' + (69 + (i % 15)).toString() + '_' + (39 + (i % 10)).toString() + '.png',
                    width: 46,
                    height: 46,
                    errorBuilder: (_, __, ___) => const Icon(Icons.casino, color: Color(0xFFF5B942), size: 42),
                  ),
                  const SizedBox(height: 8),
                  Text(g['name']!, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(color: const Color(0xFFF5B942).withOpacity(0.2), borderRadius: BorderRadius.circular(8)),
                    child: Text(g['tag']!, style: const TextStyle(color: Color(0xFFF5B942), fontSize: 10, fontWeight: FontWeight.w600)),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _GameWebScreen extends StatefulWidget {
  final String title;
  final String url;
  const _GameWebScreen({required this.title, required this.url});

  @override
  State<_GameWebScreen> createState() => _GameWebScreenState();
}

class _GameWebScreenState extends State<_GameWebScreen> {
  late final WebViewController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ;
    if (widget.url.startsWith("assets/")) { _ctrl.loadFlutterAsset(widget.url + "index.html"); } else { _ctrl.loadRequest(Uri.parse(widget.url)); }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF07070D),
      appBar: AppBar(
        backgroundColor: const Color(0xFF10101A),
        title: Text(widget.title, style: const TextStyle(color: Color(0xFFF5B942))),
        iconTheme: const IconThemeData(color: Color(0xFFF5B942)),
      ),
      body: WebViewWidget(controller: _ctrl),
    );
  }
}
