import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/film_controller.dart';
import '../models/film.dart';
import '../pages/film_detail_page.dart';
import '../pages/film_edit_page.dart';

class KartuFilm extends StatelessWidget {
  final Film film;

  const KartuFilm({super.key, required this.film});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FilmController>();

    return GestureDetector(
      onTap: () {
        Get.to(() => FilmDetailPage(film: film));
      },
      onLongPress: () {
        Get.to(() => FilmEditPage(film: film));
      },
      onDoubleTap: () async {
        final konfirmasi = await Get.dialog<bool>(
          AlertDialog(
            title: const Text('Hapus Film'),
            content: Text(
              'Apakah kamu yakin ingin menghapus film "${film.judul}"?',
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Get.back(result: false);
                },
                child: const Text('BATAL'),
              ),
              ElevatedButton(
                onPressed: () {
                  Get.back(result: true);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                ),
                child: const Text('HAPUS'),
              ),
            ],
          ),
        );

        if (konfirmasi == true) {
          controller.hapusFilm(film.id);

          Get.snackbar(
            'Film Dihapus',
            '${film.judul} berhasil dihapus.',
            backgroundColor: Colors.red,
            colorText: Colors.white,
            snackPosition: SnackPosition.BOTTOM,
          );
        }
      },
      child: Card(
        elevation: 2,
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: Colors.pink.shade100,
            child: const Icon(Icons.movie, color: Colors.pink),
          ),
          title: Text(
            film.judul,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Text(film.genre),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.star, color: Colors.amber, size: 18),
              const SizedBox(width: 4),
              Text('${film.rating}'),
            ],
          ),
        ),
      ),
    );
  }
}