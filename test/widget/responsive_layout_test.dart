import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nusa_kantin/main.dart';
import 'package:nusa_kantin/ui/core/window_size.dart';
import 'package:nusa_kantin/ui/menu/widgets/menu_detail.dart';

Future<void> pumpApp(
  WidgetTester tester,
  Size size, {
  double textScale = 1.0,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1.0;
  tester.platformDispatcher.textScaleFactorTestValue = textScale;
  addTearDown(() {
    tester.view.reset();
    tester.platformDispatcher.clearTextScaleFactorTestValue();
  });
  await tester.pumpWidget(const NusaKantinApp());
  await tester.pumpAndSettle();
}

/// Tambah satu menu, buka tab Pesanan, lalu pastikan halaman tampil.
Future<void> addAndOpenOrder(WidgetTester tester) async {
  final addButton = find.byTooltip('Tambah ke pesanan').first;
  await tester.ensureVisible(addButton);
  await tester.pumpAndSettle();
  await tester.tap(addButton);
  await tester.pumpAndSettle();

  await tester.tap(find.byIcon(Icons.shopping_bag_outlined));
  await tester.pumpAndSettle();
  expect(find.text('Pesanan Saya'), findsOneWidget);
}

void main() {
  test('batas WindowSize', () {
    expect(WindowSize.fromWidth(599), WindowSize.compact);
    expect(WindowSize.fromWidth(600), WindowSize.medium);
    expect(WindowSize.fromWidth(839), WindowSize.medium);
    expect(WindowSize.fromWidth(840), WindowSize.expanded);
  });

  testWidgets('compact: NavigationBar + ListView, tanpa grid', (tester) async {
    await pumpApp(tester, const Size(400, 800));
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(NavigationRail), findsNothing);
    expect(find.byType(ListView), findsWidgets);
    expect(find.byType(GridView), findsNothing);
    expect(find.byType(MenuDetail), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('compact: ketuk menu membuka overlay, tombol tutup menutup',
      (tester) async {
    await pumpApp(tester, const Size(400, 800));
    await tester.tap(find.text('Nasi Goreng Kampus'));
    await tester.pumpAndSettle();
    expect(find.byType(MenuDetail), findsOneWidget);

    await tester.tap(find.byTooltip('Tutup'));
    await tester.pumpAndSettle();
    expect(find.byType(MenuDetail), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('medium: NavigationRail + grid + panel detail', (tester) async {
    await pumpApp(tester, const Size(700, 900));
    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
    expect(find.byType(GridView), findsOneWidget);
    expect(find.byType(MenuDetail), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('expanded: grid + panel detail', (tester) async {
    await pumpApp(tester, const Size(1200, 800));
    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byType(GridView), findsOneWidget);
    expect(find.byType(MenuDetail), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  for (final size in const [
    Size(400, 800), // HP portrait
    Size(400, 640), // HP kecil
    Size(800, 400), // HP landscape
    Size(700, 900), // tablet kecil
    Size(1200, 800), // tablet / desktop
  ]) {
    testWidgets('tanpa overflow, teks 200%, $size', (tester) async {
      await pumpApp(tester, size, textScale: 2.0);
      expect(tester.takeException(), isNull);
      if (size.width < 600) {
        await tester.tap(find.text('Nasi Goreng Kampus').first);
        await tester.pumpAndSettle();
        expect(find.byType(MenuDetail), findsOneWidget);
        expect(tester.takeException(), isNull);
        await tester.tap(find.byTooltip('Tutup'));
        await tester.pumpAndSettle();
      }
      await addAndOpenOrder(tester);
      expect(tester.takeException(), isNull);
    });
  }
}
