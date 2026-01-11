import 'package:flutter/material.dart';
import '../players/player_service.dart';
import '../notifications/notification_service.dart';
import '../notifications/notification_model.dart';
import '../../core/tab_controller.dart';

class StrategyPage extends StatefulWidget {
  const StrategyPage({super.key});

  @override
  State<StrategyPage> createState() => _StrategyPageState();
}

class _StrategyPageState extends State<StrategyPage> {
  final PlayerService playerService = PlayerService();
  final TabControllerService tabController = TabControllerService();

  static const double tokenSize = 52;
  late List<Offset> positions;

  Offset _defaultPos(int i) => Offset(20, 80.0 + i * 70);

  @override
  void initState() {
    super.initState();
    final players = playerService.players;

    positions = List.generate(
      players.length,
      (i) => playerService.getSavedPosition(i) ?? _defaultPos(i),
    );
  }

  // ===== WARNA TOKEN =====
  Color _color(String pos) {
    switch (pos) {
      case 'Kiper':
        return Colors.orange;
      case 'Anchor':
        return Colors.blue;
      case 'Flank':
        return Colors.green;
      case 'Pivot':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  // ===== FORMASI OTOMATIS =====
  void _autoFormation() {
    final players = playerService.players;
    if (players.isEmpty) return;

    setState(() {
      for (int i = 0; i < players.length; i++) {
        switch (players[i].position) {
          case 'Kiper':
            positions[i] = const Offset(170, 430);
            break;
          case 'Anchor':
            positions[i] = const Offset(170, 300);
            break;
          case 'Flank':
            positions[i] =
                i.isEven ? const Offset(60, 220) : const Offset(280, 220);
            break;
          case 'Pivot':
            positions[i] = const Offset(170, 120);
            break;
          default:
            positions[i] = _defaultPos(i);
        }
      }
    });
  }

  // ===== SIMPAN STRATEGI =====
  void _save() {
    for (int i = 0; i < positions.length; i++) {
      playerService.savePosition(i, positions[i]);
    }

    // 🔔 TAMBAH NOTIFIKASI
    NotificationService().addNotification(
      AppNotification(
        title: 'Strategi Disimpan',
        message: 'Tap untuk mengunduh strategi',
        time: DateTime.now(),
      ),
    );

    // 🔥 PINDAH KE TAB NOTIFIKASI
    tabController.index.value = 3;
  }

  // ===== BATAS LAPANGAN =====
  Offset _clamp(Offset n, double w, double h) => Offset(
        n.dx.clamp(0, w - tokenSize),
        n.dy.clamp(0, h - tokenSize),
      );

  @override
  Widget build(BuildContext context) {
    final players = playerService.players;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Strategi Futsal'),
        backgroundColor: const Color(0xFF2F6BFF),
        actions: [
          IconButton(
            icon: const Icon(Icons.auto_fix_high),
            tooltip: 'Formasi Otomatis',
            onPressed: _autoFormation,
          ),
          IconButton(
            icon: const Icon(Icons.save),
            tooltip: 'Simpan Strategi',
            onPressed: players.isNotEmpty ? _save : null,
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (_, c) => Stack(
          children: [
            // ===== LAPANGAN =====
            Positioned.fill(
              child: Image.asset(
                'assets/futsal_field.png',
                fit: BoxFit.cover,
              ),
            ),

            // ===== TOKEN PEMAIN =====
            for (int i = 0; i < players.length; i++)
              Positioned(
                left: positions[i].dx,
                top: positions[i].dy,
                child: GestureDetector(
                  onPanUpdate: (d) {
                    setState(() {
                      positions[i] = _clamp(
                        positions[i] + d.delta,
                        c.maxWidth,
                        c.maxHeight,
                      );
                    });
                  },
                  child: Container(
                    width: tokenSize,
                    height: tokenSize,
                    decoration: BoxDecoration(
                      color: _color(players[i].position),
                      shape: BoxShape.circle,
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 4,
                        ),
                      ],
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      players[i].name[0].toUpperCase(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
