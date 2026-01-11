import 'dart:io';

import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:share_plus/share_plus.dart';

import 'notification_service.dart';
import 'notification_model.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  // ===== SHARE KE WHATSAPP =====
  Future<void> _shareToWhatsapp(
    BuildContext context,
    AppNotification notif,
  ) async {
    // 🔒 CEK IMAGE PATH
    if (notif.imagePath == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Gambar strategi tidak tersedia'),
        ),
      );
      return;
    }

    final file = File(notif.imagePath!);

    if (!file.existsSync()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('File strategi tidak ditemukan'),
        ),
      );
      return;
    }

    await Share.shareXFiles(
      [XFile(file.path)],
      text: 'Strategi futsal: ${notif.title}',
    );
  }

  @override
  Widget build(BuildContext context) {
    final service = NotificationService();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifikasi'),
        backgroundColor: const Color(0xFF2F6BFF),
        centerTitle: true,
        actions: [
          IconButton(
            tooltip: 'Hapus semua',
            icon: const Icon(Icons.delete_sweep),
            onPressed: service.clearAll,
          ),
        ],
      ),

      // 🔥 LISTEN KE HIVE (AUTO UPDATE)
      body: ValueListenableBuilder(
        valueListenable:
            Hive.box<AppNotification>('notifications').listenable(),
        builder: (context, Box<AppNotification> box, _) {
          final notifs = box.values.toList().reversed.toList();

          if (notifs.isEmpty) {
            return const Center(
              child: Text(
                'Belum ada notifikasi',
                style: TextStyle(fontSize: 16),
              ),
            );
          }

          return ListView.builder(
            itemCount: notifs.length,
            itemBuilder: (_, i) {
              final n = notifs[i];

              return Card(
                margin:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ListTile(
                  leading: const Icon(
                    Icons.notifications_active,
                    color: Color(0xFF2F6BFF),
                  ),
                  title: Text(
                    n.title,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(n.message),

                  // 🔥 SHARE BUTTON
                  trailing: ElevatedButton.icon(
                    icon: const Icon(Icons.share),
                    label: const Text('Share'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                    ),
                    onPressed: () => _shareToWhatsapp(context, n),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
