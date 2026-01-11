import '../players/player_model.dart';
import 'package:flutter/material.dart';

class StrategyPosition {
  final Player player;
  Offset position;

  StrategyPosition({
    required this.player,
    required this.position,
  });
}
