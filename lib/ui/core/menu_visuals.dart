import 'package:flutter/material.dart';

import '../../domain/models/menu_item.dart';

/// Folder aset foto PNG (tanpa background). Sesuaikan dengan folder Anda dan
/// daftarkan di pubspec.yaml -> flutter: assets: - assets/images/
const String kMenuImageDir = 'assets/images/';

/// Nama file foto tiap menu (kunci = id menu). Ubah sesuai nama file di folder
/// assets Anda. Menu yang tidak ada di sini memakai "<id>.png".
const Map<int, String> _imageFiles = {
  1: 'nasi_goreng.png',
  2: 'ayam_geprek.png',
  3: 'mie_goreng.png',
  4: 'soto_ayam.png',
  5: 'nasi_uduk.png',
  6: 'es_teh.png',
  7: 'es_jeruk.png',
  8: 'kopi_susu.png',
  9: 'jus_alpukat.png',
  10: 'pisang_goreng.png',
  11: 'risoles.png',
  12: 'kentang_goreng.png',
};

String menuImagePath(MenuItem item) =>
    '$kMenuImageDir${_imageFiles[item.id] ?? '${item.id}.png'}';

/// Pasangan warna latar pastel + warna aksen (tombol, harga).
class MenuPalette {
  const MenuPalette(this.background, this.accent);
  final Color background;
  final Color accent;
}

const List<MenuPalette> _palettes = [
  MenuPalette(Color(0xFFFCE1E6), Color(0xFF8B1E3F)), // pink
  MenuPalette(Color(0xFFDDEBFA), Color(0xFF1E4E8C)), // biru
  MenuPalette(Color(0xFFDCF0D3), Color(0xFF2B4A2B)), // hijau
  MenuPalette(Color(0xFFFFF0C9), Color(0xFF8A5A00)), // kuning
  MenuPalette(Color(0xFFEADFF7), Color(0xFF5B2C91)), // ungu
  MenuPalette(Color(0xFFFFE2D2), Color(0xFFA8431A)), // peach
  MenuPalette(Color(0xFFD2F4EE), Color(0xFF0F6B5F)), // mint
];

MenuPalette paletteFor(MenuItem item) => _palettes[item.id % _palettes.length];

IconData categoryIcon(String kategori) => switch (kategori) {
      'Makanan' => Icons.rice_bowl,
      'Minuman' => Icons.local_cafe,
      'Camilan' => Icons.bakery_dining,
      _ => Icons.restaurant,
    };

/// Foto menu (PNG transparan). Jika file belum ada, tampil ikon kategori
/// sehingga aplikasi tetap berjalan tanpa error.
class MenuImage extends StatelessWidget {
  const MenuImage({super.key, required this.item, this.size});

  final MenuItem item;
  final double? size;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      menuImagePath(item),
      width: size,
      height: size,
      fit: BoxFit.contain,
      errorBuilder: (context, error, stack) => SizedBox(
        width: size,
        height: size,
        child: LayoutBuilder(
          builder: (context, c) {
            final s = c.biggest.shortestSide;
            return Center(
              child: Icon(
                categoryIcon(item.kategori),
                size: s.isFinite ? s * 0.5 : 48,
                color: paletteFor(item).accent,
              ),
            );
          },
        ),
      ),
    );
  }
}

/// Foto menu di atas lingkaran putih transparan.
class MenuImageDisc extends StatelessWidget {
  const MenuImageDisc({super.key, required this.item, required this.size});

  final MenuItem item;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      padding: EdgeInsets.all(size * 0.06),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withAlpha(120),
      ),
      child: MenuImage(item: item, size: size * 0.88),
    );
  }
}

/// Tombol  −  jumlah  +  berbentuk pil.
class QuantityStepper extends StatelessWidget {
  const QuantityStepper({
    super.key,
    required this.quantity,
    required this.onAdd,
    required this.onRemove,
    required this.accent,
    this.background = Colors.white,
    this.addTooltip = 'Tambah jumlah',
    this.removeTooltip = 'Kurangi jumlah',
  });

  final int quantity;
  final VoidCallback onAdd;
  final VoidCallback onRemove;
  final Color accent;
  final Color background;
  final String addTooltip;
  final String removeTooltip;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.black12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(2),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              tooltip: removeTooltip,
              onPressed: quantity > 0 ? onRemove : null,
              visualDensity: VisualDensity.compact,
              icon: const Icon(Icons.remove, size: 18),
            ),
            ConstrainedBox(
              constraints: const BoxConstraints(minWidth: 24),
              child: Text(
                '$quantity',
                textAlign: TextAlign.center,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            IconButton.filled(
              tooltip: addTooltip,
              onPressed: onAdd,
              visualDensity: VisualDensity.compact,
              style: IconButton.styleFrom(
                backgroundColor: accent,
                foregroundColor: Colors.white,
              ),
              icon: const Icon(Icons.add, size: 18),
            ),
          ],
        ),
      ),
    );
  }
}
