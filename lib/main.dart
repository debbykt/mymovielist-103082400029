import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controllers/film_controller.dart';
import 'pages/home_page.dart';

void main() {
  Get.put(FilmController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const warnaUtama = Color(0xFFC77996);

    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MyMovieList',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: warnaUtama,
          primary: warnaUtama,
          surface: const Color(0xFFFFF8FA),
        ),
        scaffoldBackgroundColor: const Color(0xFFFFF8FA),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFFFF8FA),
          foregroundColor: Color(0xFF754454),
          centerTitle: true,
        ),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}