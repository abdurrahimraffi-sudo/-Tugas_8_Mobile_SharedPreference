import 'package:flutter/material.dart';

import 'app.dart';
import 'services/user_service.dart';

Future<void> main() async {
  // Wajib sebelum memakai plugin di luar runApp.
  WidgetsFlutterBinding.ensureInitialized();
  await UserService.muat();
  runApp(const MyApp());
}
