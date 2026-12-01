import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class GamesLobbyScreen extends StatelessWidget {
  const GamesLobbyScreen({super.key});

  static const List<Map<String, dynamic>> _games = [
    {'title': 'Daily Lucky Spin Wheel', 'tag': 'HOT • SPIN', 'url': 'https://mosabitshob.com', 'icon': Icons.casino_rounded, 'color': Color(0xFFF5B942)},
    {'title': 'VIP Casino Lobby (All 15)', 'tag': 'ALL GAMES', 'url': 'https://mosabitshob.com', 'icon': Icons.apps_rounded, 'color': Color(0xFFFFD54F)},
    {'title': 'Astrodice 3D', 'tag': '3D DICE', 'url': 'https://mosabitshob.com', 'icon': Icons.cyclone_rounded, 'color': Color(0xFFFFCA28)},
    {'title': 'Balloon Crash', 'tag': 'CRASH', 'url': 'https://mosabitshob.com', 'icon': Icons.air_rounded, 'color': Color(0xFFFF7043)},
    {'title': 'Chicken Road', 'tag': 'POPULAR', 'url': 'https://mosabitshob.com', 'icon': Icons.directions_run_rounded, 'color': Color(0xFFFFB300)},
    {'title': 'Money Wheel', 'tag': 'WHEEL', 'url': 'https://mosabitshob.com', 'icon': Icons.donut_large_rounded, 'color': Color(0xFFFFD54F)},
    {'title': 'Orbit Crash', 'tag': 'SPACE', 'url': 'https://mosabitshob.com', 'icon': Icons.rocket_launch_rounded, 'color': Color(0xFF4FC3F7)},
    {'title': 'Golden Plinko', 'tag': 'PLINKO', 'url': 'https://mosabitshob.com', 'icon': Icons.grain_rounded, 'color': Color(0xFFFFD740)},
    {'title': 'Mini Roulette', 'tag': 'ROULETTE', 'url': 'https://mosabitshob.com', 'icon': Icons.track_changes_rounded, 'color': Color(0xFFEF5350)},
    {'title': 'Jungle Crash', 'tag': 'ADVENTURE', 'url': 'https://mosabitshob.com', 'icon': Icons.forest_rounded, 'color': Color(0xFF66BB6A)},
    {'title': 'Royal Step Casino', 'tag': 'ROYAL', 'url': 'https://mosabitshob.com', 'icon': Icons.stairs_rounded, 'color': Color(0xFFF5B942)},
    {'title': 'Royal Under Over 7', 'tag': 'DICE 7', 'url': 'https://mosabitshob.com', 'icon': Icons.looks_one_rounded, 'color': Color(0xFFFFB74D)},
    {'title': 'Stairway to Wealth', 'tag': 'GOLD', 'url': 'https://mosabitshob.com', 'icon': Icons.trending_up_rounded, 'color': Color(0xFFFFD54F)},
    {'title': 'FX Casino', 'tag': 'TRADING', 'url': 'https://mosabitshob.com', 'icon': Icons.show_chart_rounded, 'color': Color(0xFF26A69A)},
    {'title': 'Lucky Card', 'tag': 'CARDS', 'url': 'https://mosabitshob.com', 'icon': Icons.style_rounded, 'color': Color(0xFFAB47BC)},
    {'title': 'Chick Thimble', 'tag': 'CLASSIC', 'url': 'https://mosabitshob.com', 'icon': Icons.egg_rounded, 'color': Color(0xFFFFEE58)},
    {'title': 'Rock Paper Scissors', 'tag': 'PVP', 'url': 'https://mosabitshob.com', 'icon': Icons.front_hand_rounded, 'color': Color(0xFF29B6F6)},
  ];

  Future<void> _openGame(BuildContext context, String url) async {
    final uri = Uri.parse(url);
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF07070D),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D0D16),
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFFF5B942)),
        title: const Text(
          '3D HTML5 & VIP Casino Lobby',
          style: TextStyle(color: Color(0xFFF5B942), fontWeight: FontWeight.bold, fontSize: 18),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(14),
        child: GridView.builder(
          itemCount: _games.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.08,
          ),
          itemBuilder: (context, index) {
            final game = _games[index];
            final Color accent = game['color'] as Color;
            return InkWell(
              onTap: () => _openGame(context, game['url'] as String),
              borderRadius: BorderRadius.circular(18),
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF17141F), Color(0xFF0E0E17)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: const Color(0xFFF5B942).withOpacity(0.45), width: 1.2),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: accent.withOpacity(0.16),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(game['icon'] as IconData, color: accent, size: 28),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF5B942).withOpacity(0.18),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            game['tag'] as String,
                            style: const TextStyle(color: Color(0xFFF5B942), fontSize: 10, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                    Text(
                      game['title'] as String,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                    Row(
                      children: const [
                        Text('PLAY NOW', style: TextStyle(color: Color(0xFFF5B942), fontSize: 11, fontWeight: FontWeight.w800)),
                        SizedBox(width: 4),
                        Icon(Icons.play_arrow_rounded, color: Color(0xFFF5B942), size: 16),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
