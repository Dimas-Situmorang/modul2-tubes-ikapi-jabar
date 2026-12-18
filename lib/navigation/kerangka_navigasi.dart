import 'package:flutter/material.dart';

import '../navigation/app_routes.dart';
import '../pages/app_pages.dart';

class KerangkaNavigasi extends StatefulWidget {
  const KerangkaNavigasi({super.key});
  @override
  State<KerangkaNavigasi> createState() => _KerangkaNavigasiState();
}

class _KerangkaNavigasiState extends State<KerangkaNavigasi> {
  int index = 0;
  static const labels = ['Beranda', 'Katalog', 'Akun'];
  static const icons = [
    Icons.home_outlined,
    Icons.grid_view_outlined,
    Icons.person_outline,
  ];
  static const pages = [BerandaPage(), KatalogPage(), AkunPage()];
  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final wide = box.maxWidth >= 600;
      return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.transparent,
          title: Row(
            children: [
              Image.asset(
                'assets/ikapi/logo-ikapi-jabar.png',
                width: 96,
                height: 38,
                fit: BoxFit.contain,
              ),
              const SizedBox(width: 8),
              const Text(
                'Store',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
              ),
            ],
          ),
          actions: [
            IconButton(
              tooltip: 'Keranjang',
              onPressed: () =>
                  Navigator.pushNamed(context, AppRoutes.keranjang),
              icon: const Icon(Icons.shopping_bag_outlined),
            ),
            const SizedBox(width: 8),
          ],
        ),
        drawer: NavigationDrawer(
          selectedIndex: index,
          onDestinationSelected: (value) => setState(() {
            Navigator.pop(context);
            index = value;
          }),
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(28, 18, 16, 8),
              child: Text(
                'IKAPI Jawa Barat',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            ...List.generate(
              3,
              (i) => NavigationDrawerDestination(
                icon: Icon(icons[i]),
                label: Text(labels[i]),
              ),
            ),
            const Padding(
              padding: EdgeInsets.fromLTRB(28, 18, 16, 8),
              child: Text('Informasi'),
            ),
            ListTile(
              leading: const Icon(Icons.info_outline),
              title: const Text('Tentang IKAPI'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, AppRoutes.tentang);
              },
            ),
            ListTile(
              leading: const Icon(Icons.menu_book_outlined),
              title: const Text('Panduan Pembaca'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, AppRoutes.kebijakan);
              },
            ),
          ],
        ),
        body: Row(
          children: [
            if (wide)
              NavigationRail(
                selectedIndex: index,
                labelType: NavigationRailLabelType.all,
                onDestinationSelected: (value) => setState(() => index = value),
                destinations: List.generate(
                  3,
                  (i) => NavigationRailDestination(
                    icon: Icon(icons[i]),
                    selectedIcon: Icon(icons[i]),
                    label: Text(labels[i]),
                  ),
                ),
              ),
            Expanded(
              child: IndexedStack(index: index, children: pages),
            ),
          ],
        ),
        bottomNavigationBar: wide
            ? null
            : NavigationBar(
                selectedIndex: index,
                onDestinationSelected: (value) => setState(() => index = value),
                destinations: List.generate(
                  3,
                  (i) => NavigationDestination(
                    icon: Icon(icons[i]),
                    selectedIcon: Icon(icons[i]),
                    label: labels[i],
                  ),
                ),
              ),
      );
    },
  );
}
