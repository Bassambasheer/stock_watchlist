import 'package:diamond_hands_machine_test/core/app/app.dart';
import 'package:flutter/material.dart';

import 'core/app/injection_container.dart' as di;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  runApp(const App());
}
