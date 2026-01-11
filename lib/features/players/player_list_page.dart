import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'player_model.dart';
import 'player_service.dart';
import 'add_player_page.dart';
import 'edit_player_page.dart';
import 'player_detail_page.dart';
import '../strategy/strategy_page.dart';

class PlayerListPage extends StatefulWidget {
  const PlayerListPage({super.key});

  @override
  State<PlayerListPage> createState() => _PlayerListPageState();
}

class _PlayerListPageState extends State<PlayerListPage> {
  final PlayerService playerService = PlayerService();

  // ===== DIALOG KONFIRMASI =====
  Future<void> _confirmDelete(BuildContext context, int index) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Hapus Pemain'),
        content: const Text(
          'Apakah Anda yakin ingin menghapus pemain ini?',
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    if (confirm == true) {
      playerService.deletePlayer(index);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pemain berhasil dihapus')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('List Pemain'),
        backgroundColor: const Color(0xFF2F6BFF),
        centerTitle: true,
        actions: [
          IconButton(
            tooltip: 'Strategi Futsal',
            icon: const Icon(Icons.sports_soccer),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const StrategyPage()),
              );
            },
          ),
        ],
      ),

      // ===== ADD PLAYER =====
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF2F6BFF),
        child: const Icon(Icons.add),
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddPlayerPage()),
          );

          if (result != null && result is Player) {
            playerService.addPlayer(result);
          }
        },
      ),

      // ===== LISTEN HIVE =====
      body: ValueListenableBuilder<Box<Player>>(
        valueListenable: playerService.listenable(),
        builder: (context, box, _) {
          final players = box.values.toList();

          if (players.isEmpty) {
            return const Center(
              child: Text(
                'Belum ada pemain',
                style: TextStyle(fontSize: 16),
              ),
            );
          }

          return ListView.builder(
            itemCount: players.length,
            itemBuilder: (context, index) {
              final p = players[index];

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ListTile(
                  title: Text(
                    p.name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    '${p.position} • ${p.age} th • ${p.height} cm',
                  ),

                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => PlayerDetailPage(player: p),
                      ),
                    );
                  },

                  trailing: PopupMenuButton<String>(
                    onSelected: (value) async {
                      if (value == 'edit') {
                        final result = await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => EditPlayerPage(player: p),
                          ),
                        );

                        if (result != null && result is Player) {
                          playerService.updatePlayer(index, result);
                        }
                      } else if (value == 'delete') {
                        await _confirmDelete(context, index);
                      }
                    },
                    itemBuilder: (_) => const [
                      PopupMenuItem(
                        value: 'edit',
                        child: Row(
                          children: [
                            Icon(Icons.edit, color: Colors.blue),
                            SizedBox(width: 8),
                            Text('Edit'),
                          ],
                        ),
                      ),
                      PopupMenuItem(
                        value: 'delete',
                        child: Row(
                          children: [
                            Icon(Icons.delete, color: Colors.red),
                            SizedBox(width: 8),
                            Text('Hapus'),
                          ],
                        ),
                      ),
                    ],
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
