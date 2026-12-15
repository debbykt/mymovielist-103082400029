import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:my_movie_list/controllers/film_controller.dart';
import 'package:my_movie_list/main.dart';

void main() {
  setUp(() {
    Get.testMode = true;
    Get.reset();
    Get.put(FilmController());
  });

  tearDown(() {
    Get.reset();
    Get.testMode = false;
  });

  testWidgets('Aplikasi My Movie List berhasil ditampilkan', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Beranda'), findsWidgets);
    expect(find.text('Daftar Film'), findsWidgets);
    expect(find.text('Profil'), findsWidgets);
  });

  testWidgets('Navigasi dapat berpindah ke setiap tab', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(
      tester.widget<NavigationBar>(find.byType(NavigationBar)).selectedIndex,
      0,
    );

    await tester.tap(find.text('Daftar Film').last);
    await tester.pumpAndSettle();

    expect(
      tester.widget<NavigationBar>(find.byType(NavigationBar)).selectedIndex,
      1,
    );

    await tester.tap(find.text('Profil').last);
    await tester.pumpAndSettle();

    expect(
      tester.widget<NavigationBar>(find.byType(NavigationBar)).selectedIndex,
      2,
    );

    await tester.tap(find.text('Beranda').last);
    await tester.pumpAndSettle();

    expect(
      tester.widget<NavigationBar>(find.byType(NavigationBar)).selectedIndex,
      0,
    );
  });
}
