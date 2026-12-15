import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/film_controller.dart';
import '../widgets/kartu_film.dart';
import '../widgets/chip_filter.dart';
import 'film_edit_page.dart';

class FilmListPage extends StatelessWidget {
  const FilmListPage({super.key});

  static const List<String> daftarGenre = [
    'Action',
    'Drama',
    'Comedy',
    'Horror',
    'Sci-Fi',
  ];

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FilmController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Daftar Film',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Obx(() {
        return Column(
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  ChipFilter(
                    judul: 'Semua',
                    aktif: controller.filterGenre.value.isEmpty,
                    onTap: () => controller.gantiFilter(''),
                  ),
                  ...daftarGenre.map(
                    (genre) => ChipFilter(
                      judul: genre,
                      aktif: controller.filterGenre.value == genre,
                      onTap: () => controller.gantiFilter(genre),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: controller.filmTerfilter.isEmpty
                  ? const Center(
                      child: Text('Belum ada film. Tambahkan film pertamamu!'),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: controller.filmTerfilter.length,
                      itemBuilder: (context, index) {
                        final film = controller.filmTerfilter[index];

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: KartuFilm(film: film),
                        );
                      },
                    ),
            ),
          ],
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.snackbar(
            'Tambah Film',
            'Mau tambah film?',
            backgroundColor: Colors.pink,
            colorText: Colors.white,
            snackPosition: SnackPosition.BOTTOM,
            mainButton: TextButton(
              onPressed: () {
                Get.closeCurrentSnackbar();
                Get.dialog(const FilmEditPage());
              },
              child: const Text(
                'TAMBAH',
                style: TextStyle(color: Colors.white),
              ),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}