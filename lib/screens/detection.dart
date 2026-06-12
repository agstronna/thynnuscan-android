import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../utils/constants.dart';
import '../main.dart';

import '../widgets/bottom_nav.dart';

import 'result.dart';

class DeteksiIkanPage extends StatefulWidget {
  final File? currentImage;
  final Function(File?) onImageSelected;

  const DeteksiIkanPage({
    super.key,
    this.currentImage,
    required this.onImageSelected,
  });

  @override
  State<DeteksiIkanPage> createState() => _DeteksiIkanPageState();
}

class _DeteksiIkanPageState extends State<DeteksiIkanPage> {
  final ImagePicker _picker = ImagePicker();

  File? _displayImage;

  bool _isLoading = false;

  @override
  void initState() {
    super.initState();

    _displayImage = widget.currentImage;
  }

  // =========================================================
  // PICK IMAGE
  // =========================================================

  Future<void> _getImage(
    ImageSource source,
  ) async {
    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: source,
        imageQuality: 95,
      );

      if (pickedFile == null) return;

      final pathLower = pickedFile.path.toLowerCase();
      final allowed = pathLower.endsWith('.jpg') ||
          pathLower.endsWith('.jpeg') ||
          pathLower.endsWith('.png');

      if (!allowed) {
        _showError(
          "Format gambar harus JPG, JPEG, atau PNG",
        );
        return;
      }

      final imageFile = File(pickedFile.path);

      setState(() {
        _displayImage = imageFile;
      });

      widget.onImageSelected(
        imageFile,
      );
    } catch (e) {
      debugPrint(
        "❌ ERROR PICK IMAGE: $e",
      );

      _showError(
        "Gagal mengambil gambar.",
      );
    }
  }

  // =========================================================
  // DETEKSI IKAN
  // =========================================================

  Future<void> _deteksiIkan() async {
    if (_displayImage == null) {
      _showError(
        "Silakan pilih gambar terlebih dahulu.",
      );
      return;
    }

    if (!isAiModelReady) {
      _showError(
        "Koneksi ke backend belum siap.",
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      debugPrint(
        "🚀 MEMULAI DETEKSI IKAN DENGAN BACKEND API",
      );

      // Call the FastAPI endpoint
      final response = await fishAnalysisService.analyzeFish(_displayImage!);

      if (response.detections.isEmpty) {
        _showBukanIkanDialog();
        return;
      }

      if (response.freshnessResult == null) {
        _showError(
          "Gagal melakukan analisis kesegaran.",
        );
        return;
      }

      debugPrint(
        "📦 TOTAL DETEKSI: ${response.detections.length}",
      );

      debugPrint(
        "✅ KLASIFIKASI: ${response.freshnessResult!.freshnessLabel}",
      );

      debugPrint(
        "🎯 CONFIDENCE: ${(response.freshnessResult!.freshnessScore * 100).toStringAsFixed(1)}%",
      );

      debugPrint(
        "⏳ ESTIMASI: ${response.freshnessResult!.estimatedHours.toStringAsFixed(1)} jam",
      );

      // =====================================================
      // NAVIGATE RESULT
      // =====================================================

      if (!mounted) return;

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => HasilDeteksiPage(
            imageFile: _displayImage!,
            detections: response.detections,
            freshnessResult: response.freshnessResult,
          ),
        ),
      );
    } catch (e, s) {
      debugPrint(
        "❌ ERROR DETEKSI BACKEND: $e",
      );

      debugPrint(
        "$s",
      );

      _showError(
        "Gagal terhubung ke server backend atau terjadi kesalahan analisis.",
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  // =========================================================
  // ERROR DIALOG
  // =========================================================

  void _showError(String pesan) {
    if (!mounted) return;

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text(
          "Deteksi Gagal",
        ),
        content: Text(pesan),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text(
              "OK",
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // BUKAN GAMBAR IKAN DIALOG
  // =========================================================

  void _showBukanIkanDialog() {
    if (!mounted) return;

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
        title: Row(
          children: const [
            Icon(Icons.warning_amber_rounded, color: Colors.orange, size: 28),
            SizedBox(width: 10),
            Text(
              "Bukan Gambar Ikan",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: oceanBlue,
              ),
            ),
          ],
        ),
        content: const Text(
          "Gambar yang Anda unggah terdeteksi bukan gambar ikan, atau objek mata dan insang ikan tidak terlihat dengan jelas.\n\nPastikan Anda mengunggah foto ikan tongkol yang fokus, beresolusi baik, dan objek mata/insang terlihat jelas agar AI dapat bekerja.",
          style: TextStyle(fontSize: 14, height: 1.4),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text(
              "OK",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: primaryTeal,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // BUILD
  // =========================================================

  @override
  Widget build(BuildContext context) {
    final ready = _displayImage != null;

    return Stack(
      children: [
        Scaffold(
          backgroundColor: lightBg,
          body: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.only(top: 60, bottom: 30),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [primaryTeal, oceanBlue],
                    ),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(30),
                      bottomRight: Radius.circular(30),
                    ),
                  ),
                  child: const Column(
                    children: [
                      Text(
                        "DETEKSI IKAN",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "Analisis Kesegaran Ikan Berbasis AI",
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(
                    20,
                  ),
                  child: Column(
                    children: [
                      _buildInstructionCard(),
                      const SizedBox(
                        height: 25,
                      ),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(
                          20,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(
                            30,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(
                                0.04,
                              ),
                              blurRadius: 20,
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Container(
                              height: 300,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: const Color(
                                  0xFFF1F5F9,
                                ),
                                borderRadius: BorderRadius.circular(
                                  20,
                                ),
                                border: Border.all(
                                  color: ready ? primaryTeal : Colors.grey,
                                  width: 1.5,
                                ),
                              ),
                              child: _displayImage == null
                                  ? _buildEmptyState()
                                  : ClipRRect(
                                      borderRadius: BorderRadius.circular(
                                        18,
                                      ),
                                      child: Image.file(
                                        _displayImage!,
                                        fit: BoxFit.contain,
                                      ),
                                    ),
                            ),
                            const SizedBox(
                              height: 20,
                            ),
                            Row(
                              children: [
                                Expanded(
                                  child: _buildSourceBtn(
                                    Icons.photo_library,
                                    "Galeri",
                                    () => _getImage(
                                      ImageSource.gallery,
                                    ),
                                    primaryTeal,
                                  ),
                                ),
                                const SizedBox(
                                  width: 15,
                                ),
                                Expanded(
                                  child: _buildSourceBtn(
                                    Icons.camera_alt,
                                    "Kamera",
                                    () => _getImage(
                                      ImageSource.camera,
                                    ),
                                    oceanBlue,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: 35,
                      ),
                      _buildDetectionButton(
                        ready,
                      ),
                      const SizedBox(
                        height: 50,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          bottomNavigationBar: CustomBottomNav(
            activeIndex: 1,
            onTap: (_) {},
            onCameraTap: () {},
          ),
        ),

        // =====================================================
        // LOADING
        // =====================================================

        if (_isLoading)
          Container(
            color: Colors.black.withOpacity(0.5),
            child: const Center(
              child: Card(
                child: Padding(
                  padding: EdgeInsets.all(
                    25,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircularProgressIndicator(),
                      SizedBox(
                        height: 20,
                      ),
                      Text(
                        "AI sedang menganalisis...",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(
                        height: 5,
                      ),
                      Text(
                        "YOLOv8 + MobileNetV3",
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  // =========================================================
  // EMPTY STATE
  // =========================================================

  Widget _buildEmptyState() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.add_a_photo_rounded,
          size: 60,
          color: oceanBlue.withOpacity(
            0.3,
          ),
        ),
        const SizedBox(
          height: 10,
        ),
        const Text(
          "Unggah Foto Ikan",
          style: TextStyle(
            color: oceanBlue,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(
          height: 5,
        ),
        const Text(
          "Format JPG / PNG",
          style: TextStyle(
            fontSize: 11,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }

  // =========================================================
  // BUTTON DETEKSI
  // =========================================================

  Widget _buildDetectionButton(
    bool active,
  ) {
    return SizedBox(
      width: double.infinity,
      height: 60,
      child: ElevatedButton(
        onPressed: active ? _deteksiIkan : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.orange,
          disabledBackgroundColor: Colors.grey.shade400,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              20,
            ),
          ),
        ),
        child: const Text(
          "MULAI DETEKSI",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
      ),
    );
  }

  // =========================================================
  // CARD INSTRUKSI
  // =========================================================

  Widget _buildInstructionCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(
        18,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(
          20,
        ),
      ),
      child: const Row(
        children: [
          Icon(
            Icons.lightbulb_outline,
            color: primaryTeal,
          ),
          SizedBox(width: 15),
          Expanded(
            child: Text(
              "Pastikan mata dan insang ikan terlihat jelas untuk mendapatkan hasil analisis yang optimal.",
              style: TextStyle(
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // BUTTON SOURCE
  // =========================================================

  Widget _buildSourceBtn(
    IconData icon,
    String label,
    VoidCallback onTap,
    Color color,
  ) {
    return OutlinedButton.icon(
      onPressed: onTap,
      icon: Icon(icon),
      label: Text(label),
      style: OutlinedButton.styleFrom(
        foregroundColor: color,
        side: BorderSide(
          color: color,
        ),
        padding: const EdgeInsets.symmetric(
          vertical: 14,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(
            14,
          ),
        ),
      ),
    );
  }
}
