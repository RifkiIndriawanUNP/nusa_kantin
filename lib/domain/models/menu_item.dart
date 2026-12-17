/// Satu item menu di kantin kampus.
class MenuItem {
  const MenuItem({
    required this.id,
    required this.nama,
    required this.kategori,
    required this.harga,
    required this.deskripsi,
  });

  final int id;
  final String nama;
  final String kategori;
  final int harga;
  final String deskripsi;
}
