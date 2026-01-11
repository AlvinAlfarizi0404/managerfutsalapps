import 'package:flutter/material.dart';
import '../players/player_model.dart';

class StrategyPlayer {
  final Player player;
  Offset position;

  StrategyPlayer({
    required this.player,
    required this.position,
  });
}
