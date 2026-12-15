import 'package:flutter_test/flutter_test.dart';
import 'package:my_movie_list/controllers/film_controller.dart';
import 'package:my_movie_list/models/film.dart';

void main() {
  late FilmController controller;

  Film buatFilm({
    required String id,
    required String judul,
    required String genre,
    double rating = 8.0,
    String? posterPath,
  }) {
    return Film(
      id: id,
      judul: judul,
      genre: genre,
      rating: rating,
      tglTonton: DateTime(2026, 1, 10),
      catatan: 'Catatan film',
      posterPath: posterPath,
    );
  }

  setUp(() {
    controller = FilmController();
  });

  group('Pengujian FilmController', () {
    test('Film baru berhasil ditambahkan', () {
      final film = buatFilm(id: '1', judul: 'Avengers', genre: 'Action');

      controller.tambahFilm(film);

      expect(controller.daftarFilm.length, 1);
      expect(controller.daftarFilm.first.judul, 'Avengers');
    });

    test('Data film berhasil diperbarui', () {
      controller.tambahFilm(
        buatFilm(id: '1', judul: 'Avengers', genre: 'Action'),
      );

      controller.updateFilm(
        buatFilm(id: '1', judul: 'Avengers Endgame', genre: 'Action'),
      );

      expect(controller.daftarFilm.first.judul, 'Avengers Endgame');
    });

    test('Film berhasil dihapus berdasarkan ID', () {
      controller.tambahFilm(
        buatFilm(id: '1', judul: 'Avengers', genre: 'Action'),
      );

      controller.hapusFilm('1');

      expect(controller.daftarFilm, isEmpty);
    });

    test('Poster film berhasil disimpan', () {
      controller.tambahFilm(
        buatFilm(id: '1', judul: 'Avengers', genre: 'Action'),
      );

      controller.setPosterPath('1', 'gambar/avengers.jpg');

      expect(controller.daftarFilm.first.posterPath, 'gambar/avengers.jpg');
    });

    test('Daftar film berhasil difilter berdasarkan genre', () {
      controller.tambahFilm(
        buatFilm(id: '1', judul: 'Avengers', genre: 'Action'),
      );
      controller.tambahFilm(
        buatFilm(id: '2', judul: 'Titanic', genre: 'Drama'),
      );

      controller.gantiFilter('Action');

      expect(controller.filmTerfilter.length, 1);
      expect(controller.filmTerfilter.first.judul, 'Avengers');
    });

    test('Semua film ditampilkan jika filter genre kosong', () {
      controller.tambahFilm(
        buatFilm(id: '1', judul: 'Avengers', genre: 'Action'),
      );
      controller.tambahFilm(
        buatFilm(id: '2', judul: 'Titanic', genre: 'Drama'),
      );

      controller.gantiFilter('');

      expect(controller.filmTerfilter.length, 2);
    });
  });
}
