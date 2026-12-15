import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/film.dart';
import '../controllers/film_controller.dart';

class FilmEditPage extends StatefulWidget {
  final Film? film;

  const FilmEditPage({super.key, this.film});

  @override
  State<FilmEditPage> createState() => _FilmEditPageState();
}

class _FilmEditPageState extends State<FilmEditPage> {
  final controller = Get.find<FilmController>();
  final formKey = GlobalKey<FormState>();

  late final TextEditingController judulController;
  late final TextEditingController catatanController;

  final List<String> genreList = [
    'Action',
    'Drama',
    'Comedy',
    'Horror',
    'Sci-Fi',
  ];

  String? genreTerpilih;
  double rating = 5.0;
  DateTime tanggalTonton = DateTime.now();

  @override
  void initState() {
    super.initState();

    judulController = TextEditingController(text: widget.film?.judul ?? '');
    catatanController = TextEditingController(text: widget.film?.catatan ?? '');

    genreTerpilih = genreList.contains(widget.film?.genre)
        ? widget.film?.genre
        : null;

    rating = widget.film?.rating ?? 5.0;
    tanggalTonton = widget.film?.tglTonton ?? DateTime.now();
  }

  @override
  void dispose() {
    judulController.dispose();
    catatanController.dispose();
    super.dispose();
  }

  Future<void> pilihTanggal() async {
    final tanggal = await showDatePicker(
      context: context,
      initialDate: tanggalTonton,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );

    if (tanggal != null) {
      setState(() {
        tanggalTonton = tanggal;
      });
    }
  }

  void simpanFilm() {
    if (!formKey.currentState!.validate()) {
      Get.snackbar(
        'Periksa Form',
        'Mohon lengkapi data film dengan benar.',
        backgroundColor: Colors.orange,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    final filmBaru = Film(
      id: widget.film?.id ?? DateTime.now().microsecondsSinceEpoch.toString(),
      judul: judulController.text.trim(),
      genre: genreTerpilih!,
      rating: rating,
      tglTonton: tanggalTonton,
      catatan: catatanController.text.trim(),
      posterPath: widget.film?.posterPath,
    );

    if (widget.film == null) {
      controller.tambahFilm(filmBaru);
    } else {
      controller.updateFilm(filmBaru);
    }

    Get.back();

    Get.snackbar(
      widget.film == null ? 'Film Ditambahkan' : 'Film Diperbarui',
      widget.film == null
          ? 'Film berhasil ditambahkan!'
          : 'Film berhasil diperbarui!',
      backgroundColor: widget.film == null ? Colors.green : Colors.blue,
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  Widget buildForm(bool isEdit) {
    return Form(
      key: formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextFormField(
            controller: judulController,
            decoration: const InputDecoration(
              labelText: 'Judul Film',
              prefixIcon: Icon(Icons.movie),
              border: OutlineInputBorder(),
            ),
            validator: (value) {
              if (value == null || value.trim().length < 2) {
                return 'Judul minimal 2 karakter.';
              }
              return null;
            },
          ),
          const SizedBox(height: 16),

          TextFormField(
            controller: catatanController,
            maxLines: 3,
            decoration: const InputDecoration(
              labelText: 'Catatan',
              prefixIcon: Icon(Icons.notes),
              border: OutlineInputBorder(),
              alignLabelWithHint: true,
            ),
          ),
          const SizedBox(height: 16),

          DropdownButtonFormField<String>(
            initialValue: genreTerpilih,
            decoration: const InputDecoration(
              labelText: 'Genre Film',
              border: OutlineInputBorder(),
            ),
            items: genreList.map((genre) {
              return DropdownMenuItem(value: genre, child: Text(genre));
            }).toList(),
            onChanged: (value) {
              setState(() {
                genreTerpilih = value;
              });
            },
            validator: (value) {
              if (value == null) {
                return 'Silakan pilih genre film.';
              }
              return null;
            },
          ),
          const SizedBox(height: 20),

          Text(
            'Rating : ${rating.toStringAsFixed(1)} / 10',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          Slider(
            value: rating,
            min: 0,
            max: 10,
            divisions: 20,
            label: rating.toStringAsFixed(1),
            onChanged: (value) {
              setState(() {
                rating = value;
              });
            },
          ),
          const SizedBox(height: 12),

          OutlinedButton.icon(
            onPressed: pilihTanggal,
            icon: const Icon(Icons.calendar_month),
            label: Text(
              'Tanggal Tonton : ${tanggalTonton.day}/'
              '${tanggalTonton.month}/${tanggalTonton.year}',
            ),
          ),
          const SizedBox(height: 24),

          ElevatedButton.icon(
            onPressed: simpanFilm,
            icon: const Icon(Icons.save),
            label: Text(isEdit ? 'PERBARUI' : 'SIMPAN'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.pink,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
          ),
          const SizedBox(height: 10),

          OutlinedButton(
            onPressed: () => Get.back(),
            child: const Text('BATAL'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.film != null;

    if (!isEdit) {
      return Dialog(
        insetPadding: const EdgeInsets.all(16),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 500),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Tambah Film',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),
                buildForm(false),
              ],
            ),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Film'),
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 500),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: buildForm(true),
          ),
        ),
      ),
    );
  }
}