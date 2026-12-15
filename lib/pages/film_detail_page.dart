import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../models/film.dart';
import '../controllers/film_controller.dart';
import 'film_edit_page.dart';
import 'kamera_page.dart';

//Halaman untuk menampilkan informasi film
class FilmDetailPage extends StatelessWidget {
  final Film film;

  const FilmDetailPage({super.key, required this.film});

  Widget _tampilkanPoster(Film dataFilm) {
    if (dataFilm.posterPath == null) {
      return const Icon(Icons.movie, size: 90, color: Colors.pink);
    }

    if (kIsWeb) {
      return Image.network(
        dataFilm.posterPath!,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return const Icon(Icons.movie, size: 90, color: Colors.pink);
        },
      );
    }

    return Image.file(
      File(dataFilm.posterPath!),
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return const Icon(Icons.movie, size: 90, color: Colors.pink);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FilmController>();

    return Obx(() {
      final filmTerbaru = controller.daftarFilm.firstWhere(
        (item) => item.id == film.id,
        orElse: () => film,
      );

      return Scaffold(
        appBar: AppBar(
          title: const Text(
            'Detail Film',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          actions: [
            //Membuka halaman edit dengan data film baru
            IconButton(
              onPressed: () {
                Get.to(FilmEditPage(film: filmTerbaru));
              },
              icon: const Icon(Icons.edit),
              tooltip: 'Edit Film',
            ),
          ],
        ),

        //Membuka halaman kamera
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () {
            Get.to(() => KameraPage(film: filmTerbaru));
          },
          backgroundColor: Colors.pink,
          foregroundColor: Colors.white,
          icon: const Icon(Icons.camera_alt),
          label: const Text('Ambil Foto Poster'),
        ),

        //Menampilkan poster, informasi, rating, tanggal, dan catatan film
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 180,
                height: 240,
                decoration: BoxDecoration(
                  color: Colors.pink.shade100,
                  borderRadius: BorderRadius.circular(16),
                ),
                clipBehavior: Clip.antiAlias,
                child: _tampilkanPoster(filmTerbaru),
              ),

              const SizedBox(height: 24),

              Text(
                filmTerbaru.judul,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              Chip(
                label: Text(
                  filmTerbaru.genre,
                  style: const TextStyle(color: Colors.white),
                ),
                backgroundColor: Colors.pink,
              ),

              const SizedBox(height: 20),

              //Menampilkan rating dan tanggal film
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.star, color: Colors.amber, size: 28),
                          const SizedBox(width: 10),
                          Text(
                            '${filmTerbaru.rating} / 10',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),

                      const Divider(height: 28),

                      Row(
                        children: [
                          const Icon(Icons.calendar_month, color: Colors.pink),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'Tanggal ditonton : '
                              '${filmTerbaru.tglTonton.day}/'
                              '${filmTerbaru.tglTonton.month}/'
                              '${filmTerbaru.tglTonton.year}',
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Catatan Film',
                  style: Theme.of(context).textTheme.titleLarge
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
              ),

              const SizedBox(height: 8),

              //Menampilkan catatan
              Card(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    filmTerbaru.catatan.isEmpty
                        ? 'Tidak ada catatan.'
                        : filmTerbaru.catatan,
                    style: const TextStyle(fontSize: 15),
                  ),
                ),
              ),

              const SizedBox(height: 80),
            ],
          ),
        ),
      );
    });
  }
}
