import 'package:flutter/material.dart';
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

  @override
  Widget build(BuildContext context) {
    final players = playerService.players;

    return Scaffold(
      appBar: AppBar(
        title: const Text('List Pemain'),
        backgroundColor: const Color(0xFF2F6BFF),
        centerTitle: true,

        // ===== STRATEGI FUTSAL (SATU HALAMAN YANG SAMA) =====
        actions: [
          IconButton(
            tooltip: 'Strategi Futsal',
            icon: const Icon(Icons.sports_soccer),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const StrategyPage(),
                ),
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
            MaterialPageRoute(
              builder: (_) => const AddPlayerPage(),
            ),
          );

          if (result != null && result is Player) {
            setState(() {
              playerService.addPlayer(result);
            });
          }
        },
      ),

      body: players.isEmpty
          ? const Center(
              child: Text(
                'Belum ada pemain',
                style: TextStyle(fontSize: 16),
              ),
            )
          : ListView.builder(
              itemCount: players.length,
              itemBuilder: (context, index) {
                final p = players[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: ListTile(
                    title: Text(
                      p.name,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      '${p.position} • ${p.age} th • ${p.height} cm',
                    ),

                    // ===== DETAIL PEMAIN =====
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              PlayerDetailPage(player: p),
                        ),
                      );
                    },

                    // ===== MENU AKSI (EDIT / HAPUS) =====
                    trailing: PopupMenuButton<String>(
                      onSelected: (value) async {
                        if (value == 'edit') {
                          final result = await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  EditPlayerPage(player: p),
                            ),
                          );

                          if (result != null && result is Player) {
                            setState(() {
                              playerService.updatePlayer(index, result);
                            });
                          }
                        } else if (value == 'delete') {
                          setState(() {
                            playerService.deletePlayer(index);
                          });
                        }
                      },
                      itemBuilder: (context) => const [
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
            ),
    );
  }
}
