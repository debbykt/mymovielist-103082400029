//Model untuk menyimpan informasi sebuah film
class Film {
  String id;
  String judul;
  String genre;
  double rating;
  DateTime tglTonton;
  String catatan;
  String? posterPath;

  //Konstruktor untuk mengisi data film
  Film({
    required this.id,
    required this.judul,
    required this.genre,
    required this.rating,
    required this.tglTonton,
    required this.catatan,
    this.posterPath,
  });
}