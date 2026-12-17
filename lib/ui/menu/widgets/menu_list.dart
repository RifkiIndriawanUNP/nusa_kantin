import 'package:flutter/material.dart';

import '../../../domain/models/menu_item.dart';
import '../../core/menu_visuals.dart';
import '../menu_view_model.dart';

/// Daftar menu untuk layar compact (HP) memakai [ListView.builder].
/// Kartu selebar layar, tinggi mengikuti isi.
class MenuList extends StatelessWidget {
  const MenuList({
    super.key,
    required this.header,
    required this.items,
    required this.quantityOf,
    required this.onTap,
    required this.onAdd,
  });

  final Widget header;
  final List<MenuItem> items;
  final int Function(int id) quantityOf;
  final ValueChanged<MenuItem> onTap;
  final ValueChanged<MenuItem> onAdd;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.only(bottom: 24),
      itemCount: items.length + 1,
      itemBuilder: (context, index) {
        if (index == 0) return header;
        final item = items[index - 1];
        return _MenuListCard(
          item: item,
          quantity: quantityOf(item.id),
          onTap: () => onTap(item),
          onAdd: () => onAdd(item),
        );
      },
    );
  }
}

class _MenuListCard extends StatelessWidget {
  const _MenuListCard({
    required this.item,
    required this.quantity,
    required this.onTap,
    required this.onAdd,
  });

  final MenuItem item;
  final int quantity;
  final VoidCallback onTap;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final palette = paletteFor(item);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Material(
        color: palette.background,
        borderRadius: BorderRadius.circular(24),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                MenuImageDisc(item: item, size: 84),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.nama,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      Text(
                        item.kategori,
                        style: theme.textTheme.bodySmall
                            ?.copyWith(color: Colors.black54),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        item.deskripsi,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall
                            ?.copyWith(color: Colors.black54),
                      ),
                      const SizedBox(height: 4),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          formatRupiah(item.harga),
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                            color: palette.accent,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Badge(
                  label: Text('$quantity'),
                  isLabelVisible: quantity > 0,
                  child: IconButton.filled(
                    tooltip: 'Tambah ke pesanan',
                    onPressed: onAdd,
                    style: IconButton.styleFrom(
                      backgroundColor: palette.accent,
                      foregroundColor: Colors.white,
                    ),
                    icon: const Icon(Icons.add),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
