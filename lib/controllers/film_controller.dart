import 'package:get/get.dart';
import '../models/film.dart';

//Mengelola data film dan filter genre secara reaktif menggunakan GetX
class FilmController extends GetxController {
  final RxList<Film> daftarFilm = <Film>[].obs;
  final RxString filterGenre = ''.obs;

  //Menambahkan film baru ke dalam daftar
  void tambahFilm(Film film) {
    daftarFilm.add(film);
  }

  //Memperbarui data film berdasarkan ID
  void updateFilm(Film filmBaru) {
    final index = daftarFilm.indexWhere((film) => film.id == filmBaru.id);

    if (index != -1) {
      daftarFilm[index] = filmBaru;
    }
  }

  //Menghapus film berdasarkan ID
  void hapusFilm(String id) {
    daftarFilm.removeWhere((film) => film.id == id);
  }

  //Menyimpan atau memperbarui lokasi poster film
  void setPosterPath(String id, String path) {
    final index = daftarFilm.indexWhere((film) => film.id == id);

    if (index != -1) {
      final film = daftarFilm[index];

      daftarFilm[index] = Film(
        id: film.id,
        judul: film.judul,
        genre: film.genre,
        rating: film.rating,
        tglTonton: film.tglTonton,
        catatan: film.catatan,
        posterPath: path,
      );
    }
  }

  //Mengubah genre yang sedang dipilih pengguna
  void gantiFilter(String genre) {
    filterGenre.value = genre;
  }

  //Mengambil daftar film sesuai genre yang dipilih
  List<Film> get filmTerfilter {
    if (filterGenre.value.isEmpty) {
      return daftarFilm.toList();
    }

    return daftarFilm.where((film) => film.genre == filterGenre.value).toList();
  }
}