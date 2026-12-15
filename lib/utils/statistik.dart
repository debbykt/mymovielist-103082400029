import '../models/film.dart';

//Menghitung rata-rata rating seluruh film dengan dua angka desimal
double hitungRataRating(List<Film> daftarFilm) {
  if (daftarFilm.isEmpty) {
    return 0.0;
  }

  double total = 0;

  for (var film in daftarFilm) {
    total += film.rating;
  }

  return double.parse((total / daftarFilm.length).toStringAsFixed(2));
}

//Menentukan genre yang paling banyak muncul dalam daftar film
String genreTerbanyak(List<Film> daftarFilm) {
  if (daftarFilm.isEmpty) {
    return 'Belum ada';
  }

  Map<String, int> jumlahGenre = {};

  for (var film in daftarFilm) {
    jumlahGenre[film.genre] = (jumlahGenre[film.genre] ?? 0) + 1;
  }

  String genrePalingBanyak = '';
  int jumlahTerbanyak = 0;

  jumlahGenre.forEach((genre, jumlah) {
    if (jumlah > jumlahTerbanyak) {
      genrePalingBanyak = genre;
      jumlahTerbanyak = jumlah;
    }
  });

  return genrePalingBanyak;
}

//Mengambil film dengan rating minimal tertentu dan mengurutkannya
List<Film> filterFavorit(List<Film> daftarFilm, double minRating) {
  List<Film> hasil = daftarFilm
      .where((film) => film.rating >= minRating)
      .toList();

  hasil.sort((a, b) => b.rating.compareTo(a.rating));

  return hasil;
}