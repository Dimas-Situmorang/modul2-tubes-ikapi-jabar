import 'package:flutter/material.dart';
import '../tubes/modul2_demo.dart';
class AppRoutes {
  static const beranda = '/';
  static const sensor = '/sensor';
  static const tentang = '/tentang';
  static Map<String, WidgetBuilder> daftarRoute() => {
    beranda: (_) => const AgriShell(),
    sensor: (_) => const SensorDetailPage(),
    tentang: (_) => const TentangPage(),
  };
  static Route<dynamic>? bentukRoute(RouteSettings settings) => null;
  static Route<dynamic> routeTidakDikenal(RouteSettings settings) =>
      MaterialPageRoute<void>(builder: (_) => UnknownPage(name: settings.name ?? ''));
}
