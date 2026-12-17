import 'package:flutter/material.dart';

import '../core/menu_visuals.dart';
import '../menu/menu_view_model.dart';

class PesananScreen extends StatelessWidget {
  const PesananScreen({super.key, required this.viewModel});

  final MenuViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, _) {
        final lines = viewModel.orderLines;
        if (lines.isEmpty) return const _EmptyOrder();

        return LayoutBuilder(
          builder: (context, c) {
            // Lebar cukup ATAU landscape: daftar & ringkasan berdampingan.
            final sideBySide = c.maxWidth >= 600 || c.maxWidth > c.maxHeight;
            final list = _OrderList(lines: lines, viewModel: viewModel);
            final summary = _Summary(viewModel: viewModel);

            if (sideBySide) {
              final panelWidth =
                  (c.maxWidth * 0.4).clamp(260.0, 380.0).toDouble();
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: list),
                  SizedBox(
                    width: panelWidth,
                    height: c.maxHeight,
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(0, 16, 16, 16),
                      child: summary,
                    ),
                  ),
                ],
              );
            }

            return Column(
              children: [
                Expanded(child: list),
                ConstrainedBox(
                  constraints: BoxConstraints(maxHeight: c.maxHeight * 0.45),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                    child: summary,
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }
}

class _EmptyOrder extends StatelessWidget {
  const _EmptyOrder();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.receipt_long_outlined,
                size: 64, color: theme.colorScheme.outline),
            const SizedBox(height: 12),
            Text('Belum ada pesanan',
                style: theme.textTheme.titleMedium,
                textAlign: TextAlign.center),
            const SizedBox(height: 4),
            const Text('Tambahkan menu dari halaman Menu.',
                textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

class _OrderList extends StatelessWidget {
  const _OrderList({required this.lines, required this.viewModel});

  final List<OrderLine> lines;
  final MenuViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: lines.length + 1,
      itemBuilder: (context, index) {
        if (index == 0) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Text('Pesanan Saya',
                style: theme.textTheme.headlineSmall
                    ?.copyWith(fontWeight: FontWeight.w800)),
          );
        }
        final line = lines[index - 1];
        final palette = paletteFor(line.item);
        return Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: palette.background,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MenuImageDisc(item: line.item, size: 76),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: Text(
                              line.item.nama,
                              style: theme.textTheme.titleMedium
                                  ?.copyWith(fontWeight: FontWeight.w700),
                            ),
                          ),
                        ),
                        IconButton(
                          tooltip: 'Hapus',
                          onPressed: () => viewModel.removeAll(line.item),
                          visualDensity: VisualDensity.compact,
                          icon: const Icon(Icons.delete_outline),
                        ),
                      ],
                    ),
                    Text(
                      'Harga per 1: ${formatRupiah(line.item.harga)}',
                      style: theme.textTheme.bodySmall
                          ?.copyWith(color: Colors.black54),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        QuantityStepper(
                          quantity: line.qty,
                          accent: palette.accent,
                          onAdd: () => viewModel.add(line.item),
                          onRemove: () => viewModel.remove(line.item),
                        ),
                        Text(
                          formatRupiah(line.item.harga * line.qty),
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                            color: palette.accent,
                          ),
                        ),
                      ],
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

class _Summary extends StatelessWidget {
  const _Summary({required this.viewModel});

  final MenuViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    Widget row(String label, String value, {bool bold = false}) {
      final style = bold
          ? theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)
          : theme.textTheme.bodyMedium;
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: Text(label, style: style)),
            const SizedBox(width: 8),
            Text(value, style: style),
          ],
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF4F1F8),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Ringkasan',
              style: theme.textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          row('Jumlah item', '${viewModel.totalCount}'),
          const Divider(),
          row('Total harga', formatRupiah(viewModel.totalPrice), bold: true),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              FilledButton.icon(
                onPressed: () {
                  final total = formatRupiah(viewModel.totalPrice);
                  viewModel.clear();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Pesanan dikirim. Total $total')),
                  );
                },
                icon: const Icon(Icons.check),
                label: const Text('Pesan sekarang'),
              ),
              OutlinedButton(
                onPressed: viewModel.clear,
                child: const Text('Kosongkan'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
