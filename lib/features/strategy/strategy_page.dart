import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:path_provider/path_provider.dart';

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
  final NotificationService notificationService = NotificationService();
  final TabControllerService tabController = TabControllerService();

  static const double tokenSize = 52;
  final GlobalKey _repaintKey = GlobalKey();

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

  // ===== EXPORT STRATEGI KE PNG =====
  Future<String> _exportStrategy() async {
    final boundary =
        _repaintKey.currentContext!.findRenderObject() as RenderRepaintBoundary;

    final ui.Image image = await boundary.toImage(pixelRatio: 3);
    final byteData =
        await image.toByteData(format: ui.ImageByteFormat.png);

    final pngBytes = byteData!.buffer.asUint8List();

    final dir = await getApplicationDocumentsDirectory();
    final file = File(
      '${dir.path}/strategi_${DateTime.now().millisecondsSinceEpoch}.png',
    );

    await file.writeAsBytes(pngBytes);
    return file.path;
  }

  // ===== SIMPAN + NOTIF =====
  Future<void> _saveStrategy() async {
    for (int i = 0; i < positions.length; i++) {
      playerService.savePosition(i, positions[i]);
    }

    final imagePath = await _exportStrategy();

    notificationService.addNotification(
      AppNotification(
        title: 'Strategi Disimpan',
        message: 'Tap untuk share strategi ke WhatsApp',
        time: DateTime.now(),
        imagePath: imagePath,
      ),
    );

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Strategi berhasil disimpan')),
    );

    // pindah ke tab NOTIFIKASI
    tabController.index.value = 3;
  }

  // ===== BATAS AREA LAPANGAN =====
  Offset _clamp(Offset n, double w, double h) {
    final dx = n.dx.clamp(0.0, w - tokenSize);
    final dy = n.dy.clamp(0.0, h - tokenSize);
    return Offset(dx, dy);
  }

  @override
  Widget build(BuildContext context) {
    final players = playerService.players;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Strategi Futsal'),
        backgroundColor: const Color(0xFF2F6BFF),
        centerTitle: true,
        actions: [
          IconButton(
            tooltip: 'Formasi Otomatis',
            icon: const Icon(Icons.auto_fix_high),
            onPressed: players.isNotEmpty ? _autoFormation : null,
          ),
          IconButton(
            tooltip: 'Simpan & Export',
            icon: const Icon(Icons.save),
            onPressed: players.isNotEmpty ? _saveStrategy : null,
          ),
        ],
      ),
      body: players.isEmpty
          ? const Center(child: Text('Belum ada pemain'))
          : LayoutBuilder(
              builder: (_, c) => RepaintBoundary(
                key: _repaintKey,
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: Image.asset(
                        'assets/futsal_field.png',
                        fit: BoxFit.cover,
                      ),
                    ),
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
            ),
    );
  }
}
