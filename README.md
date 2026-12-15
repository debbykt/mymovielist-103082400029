# MyMovieList

Aplikasi Flutter untuk mencatat, mengelola, dan melihat daftar film yang telah ditonton. My Movie List membantu pengguna menyimpan informasi film, memberikan rating, menambahkan catatan, serta melihat statistik film melalui tampilan yang sederhana dan menarik.

## Identitas Pengembang

Nama : Debby Kristina Tampubolon
NIM : 103082400029 
Program Studi : Rekayasa Perangkat Lunak
Nama Aplikasi : My Movie List 

## Deskripsi Aplikasi

My Movie List adalah aplikasi pencatatan daftar film berbasis Flutter. Pengguna dapat menambahkan film yang telah ditonton, mengubah informasi film, menghapus film, memberikan rating, dan menambahkan catatan pribadi.

Aplikasi ini dikembangkan menggunakan Flutter dengan GetX sebagai state management untuk mengelola perubahan data secara reaktif.

## Fitur Aplikasi

1. Beranda
   - Menampilkan jumlah film yang tersimpan
   - Menampilkan rata-rata rating film
   - Menampilkan genre film terbanyak
   - Menampilkan tiga film terbaru

2. Daftar Film
   - Menampilkan daftar film
   - Memfilter film berdasarkan genre
   - Menambahkan film baru
   - Mengubah informasi film
   - Menghapus film dengan konfirmasi

3. Detail Film
   - Menampilkan informasi lengkap film
   - Menampilkan judul, genre, rating, tanggal ditonton, dan catatan
   - Menambahkan foto poster menggunakan kamera

4. Profil
   - Mengisi nama, NIM, kelas, dan email
   - Memvalidasi data profil

5. Statistik Film
   - Menghitung rata-rata rating
   - Menentukan genre yang paling banyak ditonton
   - Menampilkan film favorit berdasarkan rating

## Teknologi yang Digunakan

- Flutter
- Bahasa pemrograman Dart
- GetX untuk state management dan navigasi
- Camera untuk mengambil foto menggunakan kamera perangkat
- Material Design 3

## Struktur Folder

lib/
├── controllers/
│   └── film_controller.dart
├── models/
│   └── film.dart
├── pages/
│   ├── beranda_page.dart
│   ├── film_detail_page.dart
│   ├── film_edit_page.dart
│   ├── film_list_page.dart
│   ├── home_page.dart
│   ├── kamera_page.dart
│   └── profil_page.dart
├── utils/
│   └── statistik.dart
├── widgets/
│   ├── chip_filter.dart
│   └── kartu_film.dart
└── main.dart

test/
├── statistik_test.dart
└── widget_test.dart

## Cara Menjalankan Aplikasi

1. Pastikan Flutter dan Dart sudah terpasang.
2. Clone repository : git clone https://github.com/debbykt/mymovielist-103082400029.git
3. Masuk ke folder proyek : cd mymovielist-103082400029
4. Install dependencies : flutter pub get
5. Jalankan aplikasi : flutter run

## Pengujian

Aplikasi diperiksa dengan perintah :
dart format lib test
flutter analyze
flutter test

Hasil pengujian terakhir :
- Dart Format : berhasil.
- Flutter Analyze : No issues found.
- Flutter Test : All tests passed (6 tests).

## Screenshot Aplikasi

1. Halaman Beranda
![Beranda](docs/screenshots/01-beranda.png)

2. Halaman Daftar Film
![Daftar Film](docs/screenshots/02-daftar-film.png)

3. Form Tambah Film
![Tambah Film](docs/screenshots/03-tambah-film.png)

4. Halaman Detail Film
![Detail Film](docs/screenshots/04-detail-film.png)

5. Halaman Profil
![Profil](docs/screenshots/05-profil.png)