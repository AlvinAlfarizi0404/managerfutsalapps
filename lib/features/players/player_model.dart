import 'package:hive/hive.dart';

part 'player_model.g.dart';

@HiveType(typeId: 0)
class Player extends HiveObject {
  @HiveField(0)
  String name;

  @HiveField(1)
  String position;

  @HiveField(2)
  int age;

  @HiveField(3)
  int height;

  @HiveField(4)
  String phone; // 🔥 NOMOR WHATSAPP

  Player({
    required this.name,
    required this.position,
    required this.age,
    required this.height,
    required this.phone,
  });
}
