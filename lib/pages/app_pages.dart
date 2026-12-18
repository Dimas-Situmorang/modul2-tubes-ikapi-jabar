import 'package:flutter/material.dart';

import '../models/book.dart';
import '../navigation/app_routes.dart';

class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.only(bottom: 24),
    children: [
      Container(
        margin: const EdgeInsets.fromLTRB(16, 14, 16, 6),
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: const Color(0xfff5f6ff),
          borderRadius: BorderRadius.circular(22),
        ),
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Bacaan pilihan dari Jawa Barat',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: Color(0xff222225),
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Jelajahi katalog digital penerbit anggota IKAPI Jawa Barat.',
              style: TextStyle(color: Color(0xff62636b)),
            ),
            SizedBox(height: 14),
            _Tag(text: 'KATALOG E-BOOK • DATA CONTOH'),
          ],
        ),
      ),
      const Padding(
        padding: EdgeInsets.fromLTRB(18, 20, 18, 10),
        child: Text(
          'Jelajahi kategori',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
      const Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _Category(name: 'Sastra', icon: Icons.auto_stories_outlined),
            _Category(name: 'Pendidikan', icon: Icons.school_outlined),
            _Category(name: 'Budaya', icon: Icons.museum_outlined),
            _Category(name: 'Bisnis', icon: Icons.storefront_outlined),
          ],
        ),
      ),
      const Padding(
        padding: EdgeInsets.fromLTRB(18, 22, 18, 8),
        child: Text(
          'Pilihan pembaca',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: demoBooks.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: .64,
          ),
          itemBuilder: (context, index) => _BookCard(book: demoBooks[index]),
        ),
      ),
    ],
  );
}

class KatalogPage extends StatelessWidget {
  const KatalogPage({super.key});
  @override
  Widget build(BuildContext context) => DefaultTabController(
    length: 3,
    child: Column(
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(18, 16, 18, 2),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Katalog Buku Digital',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 18),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Karya literasi dari penerbit anggota IKAPI Jawa Barat',
              style: TextStyle(color: Color(0xff62636b)),
            ),
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: TabBar(
            tabs: [
              Tab(text: 'Semua'),
              Tab(text: 'Sastra'),
              Tab(text: 'Pendidikan'),
            ],
          ),
        ),
        Expanded(
          child: TabBarView(
            children: [
              _BookGrid(books: demoBooks),
              _BookGrid(
                books: demoBooks.where((b) => b.category == 'Sastra').toList(),
              ),
              _BookGrid(
                books: demoBooks
                    .where((b) => b.category == 'Pendidikan')
                    .toList(),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class _BookGrid extends StatelessWidget {
  const _BookGrid({required this.books});
  final List<Book> books;
  @override
  Widget build(BuildContext context) => GridView.builder(
    padding: const EdgeInsets.all(14),
    itemCount: books.length,
    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: .64,
    ),
    itemBuilder: (context, index) => _BookCard(book: books[index]),
  );
}

class _BookCard extends StatelessWidget {
  const _BookCard({required this.book});
  final Book book;
  @override
  Widget build(BuildContext context) => Card(
    color: Colors.white,
    clipBehavior: Clip.antiAlias,
    elevation: 0,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
      side: const BorderSide(color: Color(0xffe5e7eb)),
    ),
    child: InkWell(
      onTap: () =>
          Navigator.pushNamed(context, AppRoutes.detail, arguments: book),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Center(
                child: SizedBox(width: 112, child: BookCover(book: book)),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              book.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
            ),
            Text(
              book.author,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: Color(0xff62636b), fontSize: 11),
            ),
            const SizedBox(height: 4),
            Text(
              rupiah(book.price),
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Color(0xff222225),
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class DetailBukuPage extends StatelessWidget {
  const DetailBukuPage({super.key, required this.book});
  final Book book;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Detail Buku')),
    body: ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Center(
          child: SizedBox(width: 190, child: BookCover(book: book)),
        ),
        const SizedBox(height: 20),
        Text(
          book.title,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        Text(
          '${book.author} • ${book.publisher}',
          style: const TextStyle(color: Color(0xff62636b)),
        ),
        const SizedBox(height: 12),
        _Tag(text: book.category.toUpperCase()),
        const SizedBox(height: 14),
        Text(book.summary),
        const SizedBox(height: 12),
        const Text(
          'Data katalog ini merupakan contoh untuk tugas praktikum.',
          style: TextStyle(color: Color(0xff62636b), fontSize: 12),
        ),
        const SizedBox(height: 18),
        Text(
          rupiah(book.price),
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        const SizedBox(height: 12),
        FilledButton.icon(
          onPressed: () => Navigator.pop(
            context,
            '${book.title} ditambahkan ke keranjang contoh.',
          ),
          icon: const Icon(Icons.shopping_bag_outlined),
          label: const Text('Tambah ke Keranjang'),
        ),
      ],
    ),
  );
}

class AkunPage extends StatelessWidget {
  const AkunPage({super.key});
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(18),
    children: [
      const Text(
        'Akun Pembaca',
        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
      ),
      const Card(
        child: ListTile(
          leading: CircleAvatar(child: Icon(Icons.person_outline)),
          title: Text('Pembaca IKAPI'),
          subtitle: Text('Masuk untuk melihat koleksi dan pesanan Anda.'),
        ),
      ),
      ListTile(
        leading: const Icon(Icons.shopping_bag_outlined),
        title: const Text('Keranjang'),
        onTap: () => Navigator.pushNamed(context, AppRoutes.keranjang),
      ),
      ListTile(
        leading: const Icon(Icons.info_outline),
        title: const Text('Tentang IKAPI'),
        onTap: () => Navigator.pushNamed(context, AppRoutes.tentang),
      ),
      OutlinedButton.icon(
        onPressed: () => Navigator.pushNamed(context, '/rute-tidak-terdaftar'),
        icon: const Icon(Icons.route_outlined),
        label: const Text('Uji route tidak dikenal'),
      ),
    ],
  );
}

class KeranjangPage extends StatelessWidget {
  const KeranjangPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Keranjang')),
    body: const Center(
      child: Padding(
        padding: EdgeInsets.all(24),
        child: Text(
          'Keranjang contoh. Pilih buku dari katalog untuk melihat alur navigasi.',
        ),
      ),
    ),
  );
}

class InformasiPage extends StatelessWidget {
  const InformasiPage({super.key, required this.judul});
  final String judul;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(judul)),
    body: const Center(
      child: Padding(
        padding: EdgeInsets.all(24),
        child: Text(
          'IKAPI Jawa Barat mewadahi penerbit dan literasi di Jawa Barat.',
        ),
      ),
    ),
  );
}

class RuteTidakDikenal extends StatelessWidget {
  const RuteTidakDikenal({super.key, required this.nama});
  final String nama;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Halaman tidak ditemukan')),
    body: Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Rute $nama belum terdaftar.'),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: () => Navigator.pushNamedAndRemoveUntil(
              context,
              AppRoutes.beranda,
              (_) => false,
            ),
            child: const Text('Kembali ke Beranda'),
          ),
        ],
      ),
    ),
  );
}

class _Tag extends StatelessWidget {
  const _Tag({required this.text});
  final String text;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
    decoration: BoxDecoration(
      color: const Color(0xfff5f6ff),
      borderRadius: BorderRadius.circular(7),
    ),
    child: Text(
      text,
      style: const TextStyle(
        color: Color(0xff673de6),
        fontWeight: FontWeight.bold,
        fontSize: 10,
      ),
    ),
  );
}

class _Category extends StatelessWidget {
  const _Category({required this.name, required this.icon});
  final String name;
  final IconData icon;
  @override
  Widget build(BuildContext context) => Chip(
    avatar: Icon(icon, size: 17, color: const Color(0xff673de6)),
    label: Text(name),
    backgroundColor: const Color(0xfff5f6ff),
    side: BorderSide.none,
  );
}
