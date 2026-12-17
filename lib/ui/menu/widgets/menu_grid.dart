import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../domain/models/menu_item.dart';
import '../../core/menu_visuals.dart';
import '../menu_view_model.dart';

/// Grid menu untuk layar medium/expanded.
///
/// Memakai [SliverGridDelegateWithMaxCrossAxisExtent]. Tinggi sel mengikuti
/// skala teks agar tidak overflow saat teks diperbesar sampai 200%.
class MenuGrid extends StatelessWidget {
  const MenuGrid({
    super.key,
    required this.header,
    required this.items,
    required this.selectedId,
    required this.onTap,
    required this.onAdd,
  });

  final Widget header;
  final List<MenuItem> items;
  final int? selectedId;
  final ValueChanged<MenuItem> onTap;
  final ValueChanged<MenuItem> onAdd;

  @override
  Widget build(BuildContext context) {
    final textScale =
        math.max(1.0, MediaQuery.textScalerOf(context).scale(14) / 14);

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(child: header),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          sliver: SliverGrid(
            gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 200,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              mainAxisExtent: 112 + 64 * textScale,
            ),
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final item = items[index];
                return _MenuGridCard(
                  item: item,
                  selected: item.id == selectedId,
                  onTap: () => onTap(item),
                  onAdd: () => onAdd(item),
                );
              },
              childCount: items.length,
            ),
          ),
        ),
      ],
    );
  }
}

class _MenuGridCard extends StatelessWidget {
  const _MenuGridCard({
    required this.item,
    required this.selected,
    required this.onTap,
    required this.onAdd,
  });

  final MenuItem item;
  final bool selected;
  final VoidCallback onTap;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final palette = paletteFor(item);
    return Material(
      color: palette.background,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: selected
            ? BorderSide(color: palette.accent, width: 2)
            : BorderSide.none,
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: SizedBox.expand(child: MenuImage(item: item))),
              const SizedBox(height: 8),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.nama,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.titleSmall
                              ?.copyWith(fontWeight: FontWeight.w700),
                        ),
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.centerLeft,
                          child: Text(
                            formatRupiah(item.harga),
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w800,
                              color: palette.accent,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 6),
                  IconButton.filled(
                    tooltip: 'Tambah ke pesanan',
                    onPressed: onAdd,
                    style: IconButton.styleFrom(
                      backgroundColor: palette.accent,
                      foregroundColor: Colors.white,
                    ),
                    icon: const Icon(Icons.add_shopping_cart, size: 20),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
