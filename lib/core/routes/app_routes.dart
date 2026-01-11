import 'package:flutter/material.dart';

// AUTH
import '../../features/auth/login_page.dart';

// MAIN LAYOUT (FLOATING NAVBAR)
import '../../main_layout.dart';

// PLAYERS
import '../../features/players/add_player_page.dart';

class AppRoutes {
  // ===== ROUTE NAME =====
  static const String login = '/';
  static const String main = '/main';
  static const String addPlayer = '/add-player';

  // ===== ROUTE MAP =====
  static final Map<String, WidgetBuilder> routes = {
    // LOGIN PAGE
    login: (context) => const LoginPage(),

    // HALAMAN UTAMA SETELAH LOGIN (NAVBAR)
    main: (context) => MainLayout(),


    // TAMBAH PEMAIN (DARI PLAYER LIST)
    addPlayer: (context) => const AddPlayerPage(),
  };
}
