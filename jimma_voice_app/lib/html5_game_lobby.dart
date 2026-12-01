import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class Html5GameLobbyPage extends StatefulWidget {
  final VoidCallback? onBalanceChanged;
  const Html5GameLobbyPage({super.key, this.onBalanceChanged});

  @override
  State<Html5GameLobbyPage> createState() => _Html5GameLobbyPageState();
}

class _Html5GameLobbyPageState extends State<Html5GameLobbyPage> {
  static final List<Map<String, dynamic>> _games = [
    {'title': 'Daily Lucky Spin Wheel', 'tag': 'NEW • BONUS', 'icon': Icons.casino, 'url': 'https://mosabitshob.com'},
    {'title': 'Astrodice 3D', 'tag': '3D CASINO', 'icon': Icons.view_in_ar, 'url': 'https://mosabitshob.com'},
    {'title': 'Balloon Crash', 'tag': 'HOT • MULTIPLIER', 'icon': Icons.air, 'url': 'https://mosabitshob.com'},
    {'title': 'Chicken Road', 'tag': 'POPULAR', 'icon': Icons.directions_run, 'url': 'https://mosabitshob.com'},
    {'title': 'Money Wheel', 'tag': 'VIP SPIN', 'icon': Icons.track_changes, 'url': 'https://mosabitshob.com'},
    {'title': 'Orbit Crash', 'tag': '3D SPACE', 'icon': Icons.rocket_launch, 'url': 'https://mosabitshob.com'},
    {'title': 'Golden Plinko', 'tag': 'INSTANT WIN', 'icon': Icons.auto_awesome, 'url': 'https://mosabitshob.com'},
    {'title': 'Mini Roulette', 'tag': 'CLASSIC', 'icon': Icons.donut_large, 'url': 'https://mosabitshob.com'},
    {'title': 'Jungle Crash', 'tag': 'ADVENTURE', 'icon': Icons.forest, 'url': 'https://mosabitshob.com'},
    {'title': 'Royal Step Casino', 'tag': 'VIP', 'icon': Icons.workspace_premium, 'url': 'https://mosabitshob.com'},
    {'title': 'Lucky Card', 'tag': 'CARDS', 'icon': Icons.style, 'url': 'https://mosabitshob.com'},
    {'title': 'Rock Paper Scissors', 'tag': 'QUICK MATCH', 'icon': Icons.sports_mma, 'url': 'https://mosabitshob.com'},
  ];

  Future<void> _launchGame(String url) async {
    final uri = Uri.parse(url);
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
          childAspectRatio: 1.05,
        ),
        itemCount: _games.length,
        itemBuilder: (ctx, i) {
          final g = _games[i];
          return InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: () => _launchGame(g['url'] as String),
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
                  Icon(g['icon'] as IconData, color: const Color(0xFFF5B942), size: 42),
                  const SizedBox(height: 10),
                  Text(g['title'] as String, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(color: const Color(0xFFF5B942).withOpacity(0.2), borderRadius: BorderRadius.circular(8)),
                    child: Text(g['tag'] as String, style: const TextStyle(color: Color(0xFFF5B942), fontSize: 10, fontWeight: FontWeight.w600)),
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
