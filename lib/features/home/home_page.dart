import 'package:flutter/material.dart';
import '../../core/tab_controller.dart';
import '../players/player_service.dart';
import '../notifications/notification_service.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final playerService = PlayerService();
    final tabController = TabControllerService();
    final notifCount = NotificationService().notifications.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Futsal Manager'),
        backgroundColor: const Color(0xFF2F6BFF),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ===== HEADER =====
            const Text(
              'Dashboard Pelatih',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Text(
              'Kelola pemain dan strategi tim futsal',
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 24),

            // ===== STATISTIK =====
            Row(
              children: [
                _statCard(
                  icon: Icons.group,
                  label: 'Pemain',
                  value: playerService.players.length.toString(),
                ),
                const SizedBox(width: 12),
                _statCard(
                  icon: Icons.notifications,
                  label: 'Notifikasi',
                  value: notifCount.toString(),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // ===== QUICK ACTION =====
            const Text(
              'Aksi Cepat',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            Row(
              children: [
                // ➕ TAMBAH PEMAIN ➜ TAB PLAYER LIST
                _actionButton(
                  icon: Icons.add,
                  label: 'Tambah Pemain',
                  onTap: () {
                    tabController.index.value = 1; // Player List
                  },
                ),
                const SizedBox(width: 12),

                // ⚽ STRATEGI ➜ TAB NOTIFIKASI
                _actionButton(
                  icon: Icons.sports_soccer,
                  label: 'Strategi',
                  onTap: () {
                    tabController.index.value = 3; // Notifikasi
                  },
                ),
              ],
            ),

            const Spacer(),

            // ===== FOOTER =====
            const Center(
              child: Text(
                '© 2026 Futsal Manager\nUAS Pemrograman Mobile',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ===== STAT CARD =====
  Widget _statCard({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF9DBDFF),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Icon(icon, size: 32, color: const Color(0xFF2F6BFF)),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Text(label),
          ],
        ),
      ),
    );
  }

  // ===== ACTION BUTTON =====
  Widget _actionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: Column(
            children: [
              Icon(icon, size: 32, color: const Color(0xFF2F6BFF)),
              const SizedBox(height: 8),
              Text(label),
            ],
          ),
        ),
      ),
    );
  }
}
