import 'package:flutter/material.dart';

class TabControllerService {
  static final TabControllerService _instance =
      TabControllerService._internal();
  factory TabControllerService() => _instance;
  TabControllerService._internal();

  final ValueNotifier<int> index = ValueNotifier(0);
}
