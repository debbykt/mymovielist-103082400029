import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/film_controller.dart';
import '../utils/statistik.dart';

class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FilmController>();

    return Scaffold(
      backgroundColor: const Color(0xFFFFF8FA),
      body: Obx(() {
        final daftarFilm = controller.daftarFilm.toList();
        final filmTerbaru = daftarFilm.reversed.take(3).toList();

        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                alignment: Alignment.topCenter,
                children: [
                  Container(
                    width: double.infinity,
                    height: 230,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Color(0xFFC77996),
                          Color(0xFFE8B5C6),
                          Color(0xFFF5DCE5),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.vertical(
                        bottom: Radius.circular(30),
                      ),
                    ),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 1100),
                        child: const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 24),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'My Movie List',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 8),
                              Text(
                                'Catat film favoritmu disini!',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 15,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.only(top: 175),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 1100),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: LayoutBuilder(
                            builder: (context, constraints) {
                              final kartu = [
                                _kartuStatistik(
                                  'Total Film',
                                  '${daftarFilm.length}',
                                  Icons.movie,
                                ),
                                _kartuStatistik(
                                  'Rata-rata Rating',
                                  hitungRataRating(daftarFilm)
                                      .toStringAsFixed(2),
                                  Icons.star,
                                ),
                                _kartuStatistik(
                                  'Genre Favorit',
                                  genreTerbanyak(daftarFilm),
                                  Icons.category,
                                ),
                              ];

                              if (constraints.maxWidth < 600) {
                                return Column(
                                  children: [
                                    for (int i = 0; i < kartu.length; i++) ...[
                                      kartu[i],
                                      if (i != kartu.length - 1)
                                        const SizedBox(height: 12),
                                    ],
                                  ],
                                );
                              }

                              return Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  for (int i = 0; i < kartu.length; i++) ...[
                                    Expanded(child: kartu[i]),
                                    if (i != kartu.length - 1)
                                      const SizedBox(width: 16),
                                  ],
                                ],
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 28),

              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1100),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Film Terbaru',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF754454),
                          ),
                        ),
                        const SizedBox(height: 14),

                        if (filmTerbaru.isEmpty)
                          const Center(
                            child: Padding(
                              padding: EdgeInsets.all(20),
                              child: Text(
                                'Belum ada film yang ditambahkan.',
                                textAlign: TextAlign.center,
                                style: TextStyle(color: Color(0xFF8A6674)),
                              ),
                            ),
                          )
                        else
                          SizedBox(
                            height: 150,
                            child: ListView.separated(
                              scrollDirection: Axis.horizontal,
                              itemCount: filmTerbaru.length,
                              separatorBuilder: (_, index) =>
                                  const SizedBox(width: 12),
                              itemBuilder: (context, index) {
                                final film = filmTerbaru[index];

                                return Container(
                                  width: 180,
                                  padding: const EdgeInsets.all(14),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFFCEEF2),
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(
                                      color: const Color(0xFFF5DCE5),
                                    ),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        film.judul,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                          color: Color(0xFF754454),
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        film.genre,
                                        style: const TextStyle(
                                          color: Color(0xFF8A6674),
                                        ),
                                      ),
                                      const Spacer(),
                                      Row(
                                        children: [
                                          const Icon(
                                            Icons.star,
                                            color: Color(0xFFD69A45),
                                            size: 18,
                                          ),
                                          const SizedBox(width: 4),
                                          Text('${film.rating}'),
                                        ],
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),
            ],
          ),
        );
      }),
    );
  }

  Widget _kartuStatistik(String judul, String nilai, IconData ikon) {
    return Card(
      color: const Color(0xFFFCEEF2),
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: Color(0xFFF5DCE5)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(ikon, color: const Color(0xFFC77996), size: 28),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    judul,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF8A6674),
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    nilai,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF754454),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}