import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

import 'features/home/home_page.dart';
import 'features/players/player_list_page.dart';
import 'features/strategy/strategy_page.dart';
import 'features/notifications/notification_page.dart';
import 'features/notifications/notification_service.dart';
import 'core/tab_controller.dart';

class MainLayout extends StatelessWidget {
  MainLayout({super.key});

  final TabControllerService tabController = TabControllerService();

  final List<Widget> pages = const [
    HomePage(),          // 0
    PlayerListPage(),    // 1
    StrategyPage(),      // 2
    NotificationPage(),  // 3
  ];

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: tabController.index,
      builder: (context, currentIndex, _) {
        final badge = NotificationService().count;

        return Scaffold(
          body: pages[currentIndex],

          // ===== FLOATING NAVBAR =====
          bottomNavigationBar: Container(
            margin: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF2F6BFF),
              borderRadius: BorderRadius.circular(24),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 10,
                ),
              ],
            ),
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: GNav(
                selectedIndex: currentIndex,
                onTabChange: (i) {
                  tabController.index.value = i;
                },
                gap: 8,
                backgroundColor: const Color(0xFF2F6BFF),
                color: Colors.white70,
                activeColor: Colors.white,
                tabBackgroundColor: Colors.white24,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                tabs: [
                  const GButton(
                    icon: Icons.home,
                    text: 'Home',
                  ),
                  const GButton(
                    icon: Icons.group,
                    text: 'Pemain',
                  ),
                  const GButton(
                    icon: Icons.sports_soccer,
                    text: 'Strategi',
                  ),

                  // ===== NOTIFIKASI + BADGE =====
                  GButton(
                    icon: Icons.notifications, // WAJIB ADA
                    text: 'Notif',
                    leading: Stack(
                      children: [
                        const Icon(
                          Icons.notifications,
                          color: Colors.white,
                        ),
                        if (badge > 0)
                          Positioned(
                            right: 0,
                            top: 0,
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: const BoxDecoration(
                                color: Colors.red,
                                shape: BoxShape.circle,
                              ),
                              child: Text(
                                badge.toString(),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
