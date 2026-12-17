import 'package:flutter/foundation.dart';

import '../../data/repositories/menu_repository.dart';
import '../../domain/models/menu_item.dart';

/// Format angka menjadi rupiah, contoh: 15000 -> "Rp 15.000".
String formatRupiah(int value) {
  final s = value.toString();
  final buffer = StringBuffer();
  for (var i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) buffer.write('.');
    buffer.write(s[i]);
  }
  return 'Rp $buffer';
}

typedef OrderLine = ({MenuItem item, int qty});

/// State menu, kategori, item terpilih, overlay detail (HP), dan keranjang.
class MenuViewModel extends ChangeNotifier {
  MenuViewModel({required MenuRepository repository}) {
    _items = repository.getMenuItems();
    categories = ['Semua', ...{for (final m in _items) m.kategori}];
  }

  static const String semua = 'Semua';

  List<MenuItem> _items = const [];
  late final List<String> categories;

  String _selectedCategory = semua;
  int? _selectedId;
  MenuItem? _overlayItem;
  final Map<int, int> _cart = {};

  String get selectedCategory => _selectedCategory;

  List<MenuItem> get filteredItems => _selectedCategory == semua
      ? _items
      : _items.where((m) => m.kategori == _selectedCategory).toList();

  /// Item terpilih untuk panel detail tablet (default: item pertama).
  MenuItem? get selectedItem {
    final list = filteredItems;
    if (list.isEmpty) return null;
    return list.firstWhere((m) => m.id == _selectedId, orElse: () => list.first);
  }

  /// Item yang sedang tampil di overlay detail (HP). Null = overlay tertutup.
  MenuItem? get overlayItem => _overlayItem;

  void selectCategory(String category) {
    if (category == _selectedCategory) return;
    _selectedCategory = category;
    notifyListeners();
  }

  void selectItem(MenuItem item) {
    _selectedId = item.id;
    notifyListeners();
  }

  void openOverlay(MenuItem item) {
    _overlayItem = item;
    notifyListeners();
  }

  void closeOverlay() {
    if (_overlayItem == null) return;
    _overlayItem = null;
    notifyListeners();
  }

  // ---- Keranjang ----

  int quantityOf(int id) => _cart[id] ?? 0;

  void add(MenuItem item) {
    _cart[item.id] = quantityOf(item.id) + 1;
    notifyListeners();
  }

  void remove(MenuItem item) {
    final current = quantityOf(item.id);
    if (current <= 1) {
      _cart.remove(item.id);
    } else {
      _cart[item.id] = current - 1;
    }
    notifyListeners();
  }

  void removeAll(MenuItem item) {
    _cart.remove(item.id);
    notifyListeners();
  }

  void clear() {
    _cart.clear();
    notifyListeners();
  }

  List<OrderLine> get orderLines => [
        for (final m in _items)
          if (quantityOf(m.id) > 0) (item: m, qty: quantityOf(m.id)),
      ];

  int get totalCount => _cart.values.fold(0, (a, b) => a + b);

  int get totalPrice =>
      orderLines.fold(0, (sum, l) => sum + l.item.harga * l.qty);
}
