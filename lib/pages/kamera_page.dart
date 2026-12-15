import 'dart:typed_data';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/film_controller.dart';
import '../models/film.dart';

//Halaman untuk mengambil foto
class KameraPage extends StatefulWidget {
  final Film film;

  const KameraPage({super.key, required this.film});

  @override
  State<KameraPage> createState() => _KameraPageState();
}

class _KameraPageState extends State<KameraPage> {
  //Menyimpan controller kamera
  CameraController? _cameraController;
  List<CameraDescription> _daftarKamera = [];

  //Menyimpan lokasi file foto, data foto, dan pesan kesalahan
  String? _fotoPath;
  Uint8List? _fotoBytes;
  String? _pesanError;

  //Mengatur kondisi kesiapan kamera dan proses pengambilan foto
  bool _kameraSiap = false;
  bool _sedangMemproses = false;

  @override
  void initState() {
    super.initState();
    //Inisialisasi kamera saat halaman pertama kali dibuka
    _mulaiKamera();
  }

  //Mencari kamera yang tersedia dan membuat kamera belakang sebagai awal
  Future<void> _mulaiKamera() async {
    try {
      _daftarKamera = await availableCameras();

      if (_daftarKamera.isEmpty) {
        setState(() {
          _pesanError = 'Kamera tidak ditemukan pada perangkat ini.';
        });
        return;
      }

      CameraDescription kameraBelakang = _daftarKamera.firstWhere(
        (kamera) => kamera.lensDirection == CameraLensDirection.back,
        orElse: () => _daftarKamera.first,
      );

      await _pasangKamera(kameraBelakang);
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _pesanError = 'Tidak dapat membuka kamera : $e';
      });
    }
  }

  Future<void> _pasangKamera(CameraDescription kamera) async {
    setState(() {
      _kameraSiap = false;
      _pesanError = null;
    });

    await _cameraController?.dispose();

    final controller = CameraController(
      kamera,
      ResolutionPreset.medium,
      enableAudio: false,
    );

    _cameraController = controller;

    try {
      await controller.initialize();

      if (!mounted) return;

      setState(() {
        _kameraSiap = true;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _pesanError = 'Gagal menginisialisasi kamera : $e';
      });
    }
  }

  //Mengganti kamera belakang dan depan
  Future<void> _gantiKamera() async {
    if (_daftarKamera.length < 2 || _sedangMemproses) {
      return;
    }

    final kameraSekarang = _cameraController?.description;

    final kameraBerikutnya = _daftarKamera.firstWhere(
      (kamera) => kamera.lensDirection != kameraSekarang?.lensDirection,
      orElse: () => _daftarKamera.first,
    );

    await _pasangKamera(kameraBerikutnya);
  }

  //Mengambil foto menggunakan kamera
  Future<void> _ambilFoto() async {
    if (!_kameraSiap || _cameraController == null || _sedangMemproses) {
      return;
    }

    setState(() {
      _sedangMemproses = true;
    });

    try {
      final foto = await _cameraController!.takePicture();
      final bytes = await foto.readAsBytes();

      if (!mounted) return;

      setState(() {
        _fotoPath = foto.path;
        _fotoBytes = bytes;
      });
    } catch (e) {
      //Menampilkan pemberitahuan apabila pengambilan foto gagal
      Get.snackbar(
        'Gagal Mengambil Foto',
        'Terjadi kesalahan saat mengambil foto.',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      if (mounted) {
        setState(() {
          _sedangMemproses = false;
        });
      }
    }
  }

  //Menampilkan preview foto
  Future<void> _lihatFoto() async {
    if (_fotoBytes == null || _fotoPath == null) {
      return;
    }

    final gunakanFoto = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Preview Poster Film',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.memory(
                    _fotoBytes!,
                    height: 350,
                    width: double.infinity,
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.pop(context, false);
                        },
                        child: const Text('Tutup'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context, true);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.pink,
                          foregroundColor: Colors.white,
                        ),
                        child: const Text('Gunakan Foto'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );

    if (gunakanFoto == true && mounted) {
      final controller = Get.find<FilmController>();

      controller.setPosterPath(widget.film.id, _fotoPath!);

      Get.back();

      Get.snackbar(
        'Poster Disimpan',
        'Foto berhasil digunakan sebagai poster film.',
        backgroundColor: Colors.green,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  @override
  void dispose() {
    _cameraController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Kamera Film'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                Positioned.fill(
                  child: _kameraSiap && _cameraController != null
                      ? CameraPreview(_cameraController!)
                      : Center(
                          child: Text(
                            _pesanError ?? 'Menyiapkan kamera...',
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                ),

                if (_fotoBytes != null)
                  Positioned(
                    top: 16,
                    right: 16,
                    child: GestureDetector(
                      onTap: _lihatFoto,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.memory(
                          _fotoBytes!,
                          width: 60,
                          height: 60,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            color: Colors.black,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                IconButton(
                  onPressed: _gantiKamera,
                  icon: const Icon(
                    Icons.flip_camera_android,
                    color: Colors.white,
                    size: 32,
                  ),
                  tooltip: 'Ganti Kamera',
                ),

                GestureDetector(
                  onTap: _ambilFoto,
                  child: Container(
                    width: 72,
                    height: 72,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 5),
                      color: Colors.pink,
                    ),
                    child: _sedangMemproses
                        ? const Padding(
                            padding: EdgeInsets.all(20),
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                        : const Icon(
                            Icons.camera_alt,
                            color: Colors.white,
                            size: 32,
                          ),
                  ),
                ),

                const SizedBox(width: 48),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
