import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'player_model.dart';


class PlayerService {
  static final PlayerService _instance = PlayerService._internal();
  factory PlayerService() => _instance;
  PlayerService._internal();

  final Box<Player> _box = Hive.box<Player>('players');

  // 🔥 INI YANG KURANG KEMARIN
  ValueListenable<Box<Player>> listenable() => _box.listenable();

  List<Player> get players => _box.values.toList();

  // ===== CRUD =====
  void addPlayer(Player player) => _box.add(player);
  void updatePlayer(int index, Player player) => _box.putAt(index, player);
  void deletePlayer(int index) => _box.deleteAt(index);

  // ===== STRATEGI (MEMORY) =====
  final Map<int, Offset> savedPositions = {};
  void savePosition(int i, Offset o) => savedPositions[i] = o;
  Offset? getSavedPosition(int i) => savedPositions[i];
  void resetPositions() => savedPositions.clear();
}
