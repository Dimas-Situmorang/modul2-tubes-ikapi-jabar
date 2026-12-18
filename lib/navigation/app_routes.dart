import 'package:flutter/material.dart';

import '../models/book.dart';
import '../pages/app_pages.dart';
import 'kerangka_navigasi.dart';

class AppRoutes {
  static const beranda = '/', katalog = '/katalog', detail = '/buku/detail';
  static const keranjang = '/keranjang',
      tentang = '/tentang',
      kebijakan = '/kebijakan';
  static Map<String, WidgetBuilder> daftarRoute() => {
    beranda: (_) => const KerangkaNavigasi(),
    keranjang: (_) => const KeranjangPage(),
    tentang: (_) => const InformasiPage(judul: 'Tentang IKAPI Jawa Barat'),
    kebijakan: (_) => const InformasiPage(judul: 'Informasi Pembaca'),
  };
  static Route<dynamic>? bentukRoute(RouteSettings settings) {
    if (settings.name == detail && settings.arguments is Book) {
      return MaterialPageRoute<void>(
        settings: settings,
        builder: (_) => DetailBukuPage(book: settings.arguments! as Book),
      );
    }
    return null;
  }

  static Route<dynamic> routeTidakDikenal(RouteSettings settings) =>
      MaterialPageRoute<void>(
        settings: settings,
        builder: (_) => RuteTidakDikenal(nama: settings.name ?? ''),
      );
}
