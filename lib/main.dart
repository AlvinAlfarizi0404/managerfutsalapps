import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'core/routes/app_routes.dart';
import 'features/players/player_model.dart';
import 'features/notifications/notification_model.dart';
import 'features/auth/auth_service.dart';

Future<void> main() async {
  // WAJIB sebelum async init
  WidgetsFlutterBinding.ensureInitialized();

  // ===== INIT HIVE =====
  await Hive.initFlutter();

  // ===== REGISTER ADAPTER =====
  if (!Hive.isAdapterRegistered(PlayerAdapter().typeId)) {
    Hive.registerAdapter(PlayerAdapter());
  }

  if (!Hive.isAdapterRegistered(AppNotificationAdapter().typeId)) {
    Hive.registerAdapter(AppNotificationAdapter());
  }

  // ===== OPEN BOX =====
  await Hive.openBox<Player>('players');
  await Hive.openBox<AppNotification>('notifications');

  // ===== INIT AUTH (LOGIN SESSION) =====
  await AuthService.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      // ===== ROUTING =====
      initialRoute: AppRoutes.login,
      routes: AppRoutes.routes,

      // ===== THEME =====
      theme: ThemeData(
        primaryColor: const Color(0xFF2F6BFF),
        useMaterial3: false,
      ),
    );
  }
}
