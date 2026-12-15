import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:my_movie_list/pages/profil_page.dart';

void main() {
  setUp(() {
    Get.testMode = true;
    Get.reset();
  });

  tearDown(() {
    Get.closeAllSnackbars();
    Get.reset();
    Get.testMode = false;
  });

  testWidgets('Halaman profil menampilkan empat kolom input', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const GetMaterialApp(home: ProfilPage()));

    expect(find.byType(TextField), findsNWidgets(4));
    expect(find.text('Nama Lengkap'), findsOneWidget);
    expect(find.text('NIM'), findsOneWidget);
    expect(find.text('Kelas'), findsOneWidget);
    expect(find.text('Email'), findsOneWidget);
  });

  testWidgets('Kolom nama hanya menerima huruf dan spasi', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const GetMaterialApp(home: ProfilPage()));

    await tester.enterText(
      find.widgetWithText(TextField, 'Nama Lengkap'),
      'Debby123',
    );

    final field = tester.widget<TextField>(
      find.widgetWithText(TextField, 'Nama Lengkap'),
    );

    expect(field.controller!.text, 'Debby');
  });

  testWidgets('Kolom NIM hanya menerima angka', (WidgetTester tester) async {
    await tester.pumpWidget(const GetMaterialApp(home: ProfilPage()));

    await tester.enterText(
      find.widgetWithText(TextField, 'NIM'),
      '103082abc400029',
    );

    final field = tester.widget<TextField>(
      find.widgetWithText(TextField, 'NIM'),
    );

    expect(field.controller!.text, '103082400029');
  });

  testWidgets('Tombol simpan menampilkan peringatan jika data kosong', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const GetMaterialApp(home: ProfilPage()));

    await tester.tap(find.text('SIMPAN'));
    await tester.pump();

    expect(find.text('Peringatan'), findsOneWidget);
    expect(find.text('Semua data profil harus diisi!'), findsOneWidget);

    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();
  });
}
