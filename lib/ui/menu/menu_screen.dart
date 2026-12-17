import 'package:flutter/material.dart';

import '../core/window_size.dart';
import 'menu_view_model.dart';
import 'widgets/menu_detail.dart';
import 'widgets/menu_grid.dart';
import 'widgets/menu_list.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key, required this.viewModel});

  final MenuViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final windowSize = windowSizeOf(context);

    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, _) {
        final header = _MenuHeader(viewModel: viewModel);

        // HP: daftar menu + overlay detail di atas navbar.
        if (windowSize == WindowSize.compact) {
          return LayoutBuilder(
            builder: (context, c) {
              final overlay = viewModel.overlayItem;
              return Stack(
                children: [
                  Positioned.fill(
                    child: MenuList(
                      header: header,
                      items: viewModel.filteredItems,
                      quantityOf: viewModel.quantityOf,
                      onTap: viewModel.openOverlay,
                      onAdd: viewModel.add,
                    ),
                  ),
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 0,
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 250),
                      transitionBuilder: (child, animation) => SlideTransition(
                        position: Tween<Offset>(
                          begin: const Offset(0, 0.25),
                          end: Offset.zero,
                        ).animate(animation),
                        child: FadeTransition(opacity: animation, child: child),
                      ),
                      child: overlay == null
                          ? const SizedBox.shrink(key: ValueKey('tutup'))
                          : Padding(
                              key: ValueKey(overlay.id),
                              padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                              child: ConstrainedBox(
                                constraints: BoxConstraints(
                                  minWidth: double.infinity,
                                  maxHeight: c.maxHeight * 0.7,
                                ),
                                child: SingleChildScrollView(
                                  child: GestureDetector(
                                    onVerticalDragEnd: (d) {
                                      if ((d.primaryVelocity ?? 0) > 200) {
                                        viewModel.closeOverlay();
                                      }
                                    },
                                    child: MenuDetail(
                                      item: overlay,
                                      showHandle: true,
                                      quantity: viewModel.quantityOf(overlay.id),
                                      onAdd: () => viewModel.add(overlay),
                                      onRemove: () => viewModel.remove(overlay),
                                      onClose: viewModel.closeOverlay,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                    ),
                  ),
                ],
              );
            },
          );
        }

        // Tablet / jendela lebar: grid + panel detail di samping.
        final selected = viewModel.selectedItem;
        final expanded = windowSize == WindowSize.expanded;
        return Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              flex: expanded ? 2 : 3,
              child: MenuGrid(
                header: header,
                items: viewModel.filteredItems,
                selectedId: selected?.id,
                onTap: viewModel.selectItem,
                onAdd: viewModel.add,
              ),
            ),
            Expanded(
              flex: expanded ? 1 : 2,
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(0, 16, 16, 16),
                child: MenuDetail(
                  item: selected,
                  quantity:
                      selected == null ? 0 : viewModel.quantityOf(selected.id),
                  onAdd: () => viewModel.add(selected!),
                  onRemove: () => viewModel.remove(selected!),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _MenuHeader extends StatelessWidget {
  const _MenuHeader({required this.viewModel});

  final MenuViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Menu Kantin', style: theme.textTheme.headlineSmall
              ?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 4),
          Text('Pilih menu favoritmu hari ini.',
              style: theme.textTheme.bodyMedium),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final category in viewModel.categories)
                ChoiceChip(
                  label: Text(category),
                  selected: viewModel.selectedCategory == category,
                  showCheckmark: false,
                  shape: const StadiumBorder(side: BorderSide.none),
                  backgroundColor: const Color(0xFFF1EFF4),
                  selectedColor: scheme.primary,
                  labelStyle: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: viewModel.selectedCategory == category
                        ? Colors.white
                        : Colors.black87,
                  ),
                  onSelected: (_) => viewModel.selectCategory(category),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
