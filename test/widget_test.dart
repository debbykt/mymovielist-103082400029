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
}