import 'package:flutter_test/flutter_test.dart';
import 'package:my_movie_list/models/film.dart';
import 'package:my_movie_list/utils/statistik.dart';

void main() {
  group('Pengujian Fungsi Statistik', () {
    final daftarFilm = [
      Film(
        id: '1',
        judul: 'Avengers',
        genre: 'Action',
        rating: 8.5,
        tglTonton: DateTime(2026, 1, 10),
        catatan: 'Film bagus',
      ),
      Film(
        id: '2',
        judul: 'Titanic',
        genre: 'Drama',
        rating: 9.0,
        tglTonton: DateTime(2026, 1, 11),
        catatan: 'Cerita menarik',
      ),
      Film(
        id: '3',
        judul: 'Iron Man',
        genre: 'Action',
        rating: 7.5,
        tglTonton: DateTime(2026, 1, 12),
        catatan: 'Aksi keren',
      ),
    ];

    test('Rata-rata rating dihitung dengan benar', () {
      expect(hitungRataRating(daftarFilm), 8.33);
    });

    test('Rata-rata rating list kosong menghasilkan 0.0', () {
      expect(hitungRataRating([]), 0.0);
    });

    test('Genre terbanyak menghasilkan Action', () {
      expect(genreTerbanyak(daftarFilm), 'Action');
    });

    test('Genre list kosong menghasilkan Belum ada', () {
      expect(genreTerbanyak([]), 'Belum ada');
    });

    test('Film favorit diurutkan berdasarkan rating tertinggi', () {
      final hasil = filterFavorit(daftarFilm, 8.0);

      expect(hasil.length, 2);
      expect(hasil[0].judul, 'Titanic');
      expect(hasil[1].judul, 'Avengers');
    });

    test('Film dengan rating tepat pada batas minimum tetap masuk favorit', () {
      final hasil = filterFavorit(daftarFilm, 8.5);

      expect(hasil.length, 2);
      expect(hasil[0].judul, 'Titanic');
      expect(hasil[1].judul, 'Avengers');
    });

    test('Daftar film kosong menghasilkan daftar favorit kosong', () {
      final hasil = filterFavorit([], 8.0);

      expect(hasil, isEmpty);
    });

    test('Semua film favorit diurutkan dari rating tertinggi', () {
      final hasil = filterFavorit(daftarFilm, 7.0);

      expect(hasil.length, 3);
      expect(hasil[0].rating, 9.0);
      expect(hasil[1].rating, 8.5);
      expect(hasil[2].rating, 7.5);
    });
  });
}
