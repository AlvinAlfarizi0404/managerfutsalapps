import 'package:flutter/material.dart';
import 'player_model.dart';

class PlayerService {
  static final PlayerService _instance = PlayerService._internal();
  factory PlayerService() => _instance;
  PlayerService._internal();

  final List<Player> players = [];
  final Map<int, Offset> savedPositions = {};

  void addPlayer(Player p) => players.add(p);
  void updatePlayer(int i, Player p) => players[i] = p;
  void deletePlayer(int i) {
    players.removeAt(i);
    savedPositions.remove(i);
  }

  void savePosition(int i, Offset o) => savedPositions[i] = o;
  Offset? getSavedPosition(int i) => savedPositions[i];
  void resetPositions() => savedPositions.clear();
}
