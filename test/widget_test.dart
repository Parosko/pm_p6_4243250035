import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wisata_sumut/main.dart';

void main() {
  testWidgets('Menampilkan daftar wisata dan membuka halaman detail', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(WisataSumutApp());
    await tester.pumpAndSettle();

    expect(find.text('Wisata Sumut'), findsOneWidget);
    expect(find.text('Danau Toba'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);

    await tester.tap(find.text('Danau Toba'));
    await tester.pumpAndSettle();

    expect(find.text('Kabupaten Samosir'), findsOneWidget);
    expect(find.byType(BackButton), findsOneWidget);
  });

  testWidgets('ID destinasi tidak ditemukan menampilkan halaman khusus', (
    tester,
  ) async {
    final router = buatRouter(initialLocation: '/destinasi/99');
    await tester.pumpWidget(WisataSumutApp(router: router));
    await tester.pumpAndSettle();

    expect(find.text('Destinasi Tidak Ditemukan'), findsOneWidget);
    expect(find.text('Kembali ke Beranda'), findsOneWidget);

    await tester.tap(find.text('Kembali ke Beranda'));
    await tester.pumpAndSettle();

    expect(find.text('Danau Toba'), findsOneWidget);
  });

  testWidgets('Berpindah tab dan tetap menjaga posisi halaman detail', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(WisataSumutApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Danau Toba'));
    await tester.pumpAndSettle();
    expect(find.byType(BackButton), findsOneWidget);

    await tester.tap(find.text('Tentang'));
    await tester.pumpAndSettle();
    expect(find.text('Tentang Aplikasi'), findsOneWidget);

    await tester.tap(find.text('Wisata'));
    await tester.pumpAndSettle();
    expect(find.byType(BackButton), findsOneWidget);
  });

  testWidgets('Layar lebar menampilkan NavigationRail dan grid 4 kolom', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(WisataSumutApp());
    await tester.pumpAndSettle();

    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);

    final grid = tester.widget<GridView>(find.byType(GridView));
    final delegate =
        grid.gridDelegate as SliverGridDelegateWithFixedCrossAxisCount;
    expect(delegate.crossAxisCount, 4);
  });

  testWidgets('Layar 360 dp tidak overflow di halaman daftar dan detail', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(360, 740);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(WisataSumutApp());
    await tester.pumpAndSettle();

    final grid = tester.widget<GridView>(find.byType(GridView));
    final delegate =
        grid.gridDelegate as SliverGridDelegateWithFixedCrossAxisCount;
    expect(delegate.crossAxisCount, 2);

    await tester.tap(find.text('Danau Toba'));
    await tester.pumpAndSettle();
    expect(find.text('Kabupaten Samosir'), findsOneWidget);
  });
}
