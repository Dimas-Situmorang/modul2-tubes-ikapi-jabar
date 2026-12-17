import 'package:flutter/material.dart';
import 'main_original.dart' as original;
import 'tubes/modul2_demo.dart';

Future<void> main() async {
  if (const bool.fromEnvironment('PPBL_DEMO')) {
    runApp(const TubesDemoApp());
  } else {
    await original.main();
  }
}
