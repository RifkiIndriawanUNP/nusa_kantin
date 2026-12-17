import '../../domain/models/menu_item.dart';

/// Sumber data menu (data statis untuk contoh sederhana).
class MenuRepository {
  const MenuRepository();

  List<MenuItem> getMenuItems() => _items;

  static const List<MenuItem> _items = [
    MenuItem(
      id: 1,
      nama: 'Nasi Goreng Kampus',
      kategori: 'Makanan',
      harga: 15000,
      deskripsi:
          'Nasi goreng dengan telur mata sapi, ayam suwir, dan kerupuk. '
          'Porsi pas untuk mengisi tenaga sebelum kuliah siang.',
    ),
    MenuItem(
      id: 2,
      nama: 'Ayam Geprek Sambal Bawang',
      kategori: 'Makanan',
      harga: 18000,
      deskripsi:
          'Ayam goreng tepung yang digeprek dengan sambal bawang pedas, '
          'disajikan dengan nasi hangat dan lalapan.',
    ),
    MenuItem(
      id: 3,
      nama: 'Mie Goreng Spesial',
      kategori: 'Makanan',
      harga: 14000,
      deskripsi: 'Mie goreng bumbu khas dengan sawi, bakso, dan telur.',
    ),
    MenuItem(
      id: 4,
      nama: 'Soto Ayam',
      kategori: 'Makanan',
      harga: 16000,
      deskripsi:
          'Soto ayam kuah kuning dengan soun, telur rebus, dan perasan jeruk nipis.',
    ),
    MenuItem(
      id: 5,
      nama: 'Nasi Uduk Komplit',
      kategori: 'Makanan',
      harga: 17000,
      deskripsi:
          'Nasi uduk gurih dengan orek tempe, telur dadar, bihun, dan sambal kacang.',
    ),
    MenuItem(
      id: 6,
      nama: 'Es Teh Manis',
      kategori: 'Minuman',
      harga: 4000,
      deskripsi: 'Teh seduh segar dengan es batu dan gula secukupnya.',
    ),
    MenuItem(
      id: 7,
      nama: 'Es Jeruk Peras',
      kategori: 'Minuman',
      harga: 7000,
      deskripsi: 'Jeruk peras asli, segar, tanpa pengawet.',
    ),
    MenuItem(
      id: 8,
      nama: 'Kopi Susu Gula Aren',
      kategori: 'Minuman',
      harga: 12000,
      deskripsi: 'Kopi susu dingin dengan gula aren, teman terbaik begadang tugas.',
    ),
    MenuItem(
      id: 9,
      nama: 'Jus Alpukat',
      kategori: 'Minuman',
      harga: 13000,
      deskripsi: 'Alpukat mentega kental dengan sedikit cokelat di atasnya.',
    ),
    MenuItem(
      id: 10,
      nama: 'Pisang Goreng Keju',
      kategori: 'Camilan',
      harga: 8000,
      deskripsi: 'Pisang goreng renyah dengan taburan keju dan susu kental manis.',
    ),
    MenuItem(
      id: 11,
      nama: 'Risoles Mayo',
      kategori: 'Camilan',
      harga: 6000,
      deskripsi: 'Risoles isi sayur, telur, dan mayones. Dua potong per porsi.',
    ),
    MenuItem(
      id: 12,
      nama: 'Kentang Goreng',
      kategori: 'Camilan',
      harga: 10000,
      deskripsi: 'Kentang goreng renyah dengan saus sambal dan mayones.',
    ),
  ];
}
