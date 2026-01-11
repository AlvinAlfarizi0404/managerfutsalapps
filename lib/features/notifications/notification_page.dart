import 'package:flutter/material.dart';
import 'notification_service.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final notifs = NotificationService().notifications;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifikasi'),
        backgroundColor: const Color(0xFF2F6BFF),
      ),
      body: notifs.isEmpty
          ? const Center(child: Text('Belum ada notifikasi'))
          : ListView.builder(
              itemCount: notifs.length,
              itemBuilder: (_, i) {
                final n = notifs[i];
                return ListTile(
                  title: Text(n.title),
                  subtitle: Text(n.message),
                  trailing: ElevatedButton.icon(
                    icon: const Icon(Icons.download),
                    label: const Text('Unduh'),
                    onPressed: () {},
                  ),
                );
              },
            ),
    );
  }
}
