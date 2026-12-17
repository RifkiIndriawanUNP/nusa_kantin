import 'package:flutter/material.dart';

import '../../../domain/models/menu_item.dart';
import '../../core/menu_visuals.dart';
import '../menu_view_model.dart';

/// Kartu detail menu. Dipakai sebagai overlay di atas navbar (HP) dan sebagai
/// panel di samping grid (tablet). Tata letak mengikuti lebar yang diberikan
/// induknya lewat [LayoutBuilder], bukan lebar layar.
class MenuDetail extends StatelessWidget {
  const MenuDetail({
    super.key,
    required this.item,
    required this.quantity,
    required this.onAdd,
    required this.onRemove,
    this.onClose,
    this.showHandle = false,
  });

  final MenuItem? item;
  final int quantity;
  final VoidCallback onAdd;
  final VoidCallback onRemove;
  final VoidCallback? onClose;
  final bool showHandle;

  @override
  Widget build(BuildContext context) {
    final item = this.item;
    if (item == null) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text('Pilih menu untuk melihat detail.',
              textAlign: TextAlign.center),
        ),
      );
    }

    final theme = Theme.of(context);
    final palette = paletteFor(item);

    return LayoutBuilder(
      builder: (context, constraints) {
        final wide = constraints.maxWidth >= 480;
        final imageSize =
            wide ? 160.0 : (constraints.maxWidth * 0.55).clamp(110.0, 220.0);
        final art = MenuImageDisc(item: item, size: imageSize.toDouble());
        final description = Text(
          item.deskripsi,
          style: theme.textTheme.bodyMedium?.copyWith(color: Colors.black87),
        );

        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: palette.background,
            borderRadius: BorderRadius.circular(28),
            boxShadow: const [
              BoxShadow(
                color: Color(0x1F000000),
                blurRadius: 20,
                offset: Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (showHandle)
                Center(
                  child: Container(
                    width: 36,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: Colors.black38,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
              Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white.withAlpha(150),
                    ),
                    child: MenuImage(item: item, size: 32),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.nama,
                          style: theme.textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.w700),
                        ),
                        Text(
                          item.kategori,
                          style: theme.textTheme.bodySmall
                              ?.copyWith(color: Colors.black54),
                        ),
                      ],
                    ),
                  ),
                  if (onClose != null)
                    IconButton.filled(
                      tooltip: 'Tutup',
                      onPressed: onClose,
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.white.withAlpha(180),
                        foregroundColor: Colors.black87,
                      ),
                      icon: const Icon(Icons.close),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              if (wide)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    art,
                    const SizedBox(width: 20),
                    Expanded(child: description),
                  ],
                )
              else ...[
                Center(child: art),
                const SizedBox(height: 12),
                description,
              ],
              const SizedBox(height: 16),
              // Pengganti kolom "user": harga + tombol  −  jumlah  +
              Container(
                padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(32),
                ),
                child: Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 12,
                  runSpacing: 8,
                  children: [
                    Text(
                      formatRupiah(item.harga),
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: palette.accent,
                      ),
                    ),
                    QuantityStepper(
                      quantity: quantity,
                      onAdd: onAdd,
                      onRemove: onRemove,
                      accent: palette.accent,
                      background: const Color(0xFFF3F3F5),
                      addTooltip: 'Tambah ke pesanan',
                      removeTooltip: 'Kurangi',
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
