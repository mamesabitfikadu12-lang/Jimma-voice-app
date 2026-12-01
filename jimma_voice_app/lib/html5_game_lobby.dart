import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class Html5GameLobbyPage extends StatefulWidget {
  final VoidCallback? onBalanceChanged;
  const Html5GameLobbyPage({super.key, this.onBalanceChanged});

  @override
  State<Html5GameLobbyPage> createState() => _Html5GameLobbyPageState();
}

class _Html5GameLobbyPageState extends State<Html5GameLobbyPage> {
  static const List<Map<String, String>> _games = [
    {'title': 'Daily Lucky Spin Wheel', 'tag': 'NEW BONUS', 'icon': '\u{1F3A1}', 'path': '/index.php'},
    {'title': 'Astrodice 3D', 'tag': '3D CASINO', 'icon': '\u{1F3B2}', 'path': '/CASINO_BUNDLE/Astrodice_3D/index.html'},
    {'title': 'Balloon Crash', 'tag': 'HOT MULTIPLIER', 'icon': '\u{1F388}', 'path': '/CASINO_BUNDLE/Balloon-Crash/index.html'},
    {'title': 'Chicken Road', 'tag': 'POPULAR', 'icon': '\u{1F414}', 'path': '/CASINO_BUNDLE/Chicken-Road/index.html'},
    {'title': 'Money Wheel', 'tag': 'VIP SPIN', 'icon': '\u{1F3B0}', 'path': '/CASINO_BUNDLE/Money-Wheel/index.html'},
    {'title': 'Orbit Crash', 'tag': '3D SPACE', 'icon': '\u{1F680}', 'path': '/CASINO_BUNDLE/Orbit-Crash/index.html'},
    {'title': 'Golden Plinko', 'tag': 'INSTANT WIN', 'icon': '\u{2728}', 'path': '/CASINO_BUNDLE/plinko/index.html'},
    {'title': 'Mini Roulette', 'tag': 'CLASSIC', 'icon': '\u{1F3AF}', 'path': '/CASINO_BUNDLE/mini-rullet/index.html'},
    {'title': 'Jungle Crash', 'tag': 'ADVENTURE', 'icon': '\u{1F334}', 'path': '/CASINO_BUNDLE/Jungle_Crash/index.html'},
    {'title': 'Royal Step Casino', 'tag': 'ROYAL VIP', 'icon': '\u{1F451}', 'path': '/CASINO_BUNDLE/Royal-step-Casino/index.html'},
    {'title': 'Lucky Card', 'tag': 'HIGH PAYOUT', 'icon': '\u{1F0CF}', 'path': '/CASINO_BUNDLE/Lucky_Card/index.html'},
    {'title': 'Rock Paper Scissors', 'tag': 'PVP BATTLE', 'icon': '\u{270A}', 'path': '/CASINO_BUNDLE/casino-rps/index.html'},
    {'title': 'Chick Thimble', 'tag': 'SKILL WIN', 'icon': '\u{1F95A}', 'path': '/CASINO_BUNDLE/chick-thimble/index.html'},
    {'title': 'Royal Under Over 7', 'tag': 'DICE 7', 'icon': '\u{1F3B2}', 'path': '/CASINO_BUNDLE/Royal_Under_Over7/index.html'},
    {'title': 'Stairway to Wealth', 'tag': 'JACKPOT', 'icon': '\u{1F3C6}', 'path': '/CASINO_BUNDLE/stairway-to-wealth/index.html'},
    {'title': 'FX Casino', 'tag': 'PRO TRADE', 'icon': '\u{1F4C8}', 'path': '/CASINO_BUNDLE/FX_Casino/index.html'},
  ];

  Future<void> _launchGame(String path) async {
    final uri = Uri.parse('https://mosabitshob.com' + path);
    await launchUrl(uri, mode: LaunchMode.inAppWebView);
  }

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
          childAspectRatio: 0.96,
        ),
        itemCount: _games.length,
        itemBuilder: (context, idx) {
          final g = _games[idx];
          return InkWell(
            onTap: () => _launchGame(g['path'] ?? '/index.php'),
            borderRadius: BorderRadius.circular(18),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFF141422),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: const Color(0xFFF5B942).withOpacity(0.45)),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(g['icon'] ?? '', style: const TextStyle(fontSize: 42)),
                  const SizedBox(height: 10),
                  Text(g['title'] ?? '', textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(color: const Color(0xFFF5B942).withOpacity(0.2), borderRadius: BorderRadius.circular(8)),
                    child: Text(g['tag'] ?? '', style: const TextStyle(color: Color(0xFFF5B942), fontSize: 10, fontWeight: FontWeight.w600)),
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
