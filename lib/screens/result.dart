import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../utils/constants.dart';

import '../models/detection_box.dart';
import '../models/freshness_result.dart';

import '../widgets/bottom_nav.dart';

class HasilDeteksiPage extends StatefulWidget {
  final File imageFile;

  final List<DetectionBox> detections;

  final FreshnessResult? freshnessResult;

  const HasilDeteksiPage({
    super.key,
    required this.imageFile,
    required this.detections,
    required this.freshnessResult,
  });

  @override
  State<HasilDeteksiPage> createState() => _HasilDeteksiPageState();
}

class _HasilDeteksiPageState extends State<HasilDeteksiPage> {
  double imageWidth = 1;

  double imageHeight = 1;

  @override
  void initState() {
    super.initState();

    _loadImageSize();
  }

  // =====================================================
  // LOAD IMAGE SIZE
  // =====================================================

  Future<void> _loadImageSize() async {
    try {
      final bytes = await widget.imageFile.readAsBytes();

      final codec = await ui.instantiateImageCodec(
        bytes,
      );

      final frame = await codec.getNextFrame();

      if (!mounted) return;

      setState(() {
        imageWidth = frame.image.width.toDouble();

        imageHeight = frame.image.height.toDouble();
      });
    } catch (e) {
      debugPrint(
        "❌ ERROR LOAD IMAGE SIZE: $e",
      );
    }
  }

  // =====================================================
  // DETECTION COLOR
  // =====================================================

  Color _getLabelColor(String label) {
    switch (label.toLowerCase()) {
      case "mata":
      case "eye":
        return Colors.cyan.shade400;

      case "insang":
      case "gill":
        return Colors.redAccent.shade400;

      default:
        return Colors.amber.shade600;
    }
  }

  // =====================================================
  // FRESHNESS COLOR
  // =====================================================

  Color _getFreshnessColor(
    String label,
  ) {
    switch (label.toLowerCase()) {
      case "segar":
        return Colors.green.shade600;

      case "cukup segar":
        return Colors.orange.shade600;

      case "mulai busuk":
        return Colors.deepOrange.shade600;

      case "busuk":
        return Colors.red.shade600;

      default:
        return primaryTeal;
    }
  }

  // =====================================================
  // BUILD
  // =====================================================

  @override
  Widget build(BuildContext context) {
    final result = widget.freshnessResult;

    return Scaffold(
      backgroundColor: lightBg,
      extendBody: true,
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            // =====================================================
            // PREMIUM APP BAR HEADER
            // =====================================================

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
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Positioned(
                    left: 16,
                    top: 0,
                    bottom: 0,
                    child: Center(
                      child: IconButton(
                        icon: const Icon(
                          Icons.arrow_back_rounded,
                          color: Colors.white,
                        ),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                    ),
                  ),
                  const Column(
                    children: [
                      Text(
                        "HASIL ANALISIS AI",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "Kondisi Ikan Terdeteksi",
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // =====================================================
            // VISUALIZATION CARD (IMAGE + BBOX)
            // =====================================================

            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
              ),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(
                  20,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(
                    28,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: oceanBlue.withOpacity(0.06),
                      blurRadius: 24,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: primaryTeal.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(
                                Icons.camera_alt_outlined,
                                color: primaryTeal,
                                size: 20,
                              ),
                            ),
                            const SizedBox(width: 10),
                            const Text(
                              "Foto Deteksi Fisik",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: oceanBlue,
                              ),
                            ),
                          ],
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: skyBlue.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            "${widget.detections.length} Bagian Terdeteksi",
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: oceanBlue,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 18,
                    ),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final maxWidth = constraints.maxWidth;

                        const maxHeight = 320.0;

                        final scale =
                            (maxWidth / imageWidth < maxHeight / imageHeight)
                                ? maxWidth / imageWidth
                                : maxHeight / imageHeight;

                        final displayWidth = imageWidth * scale;

                        final displayHeight = imageHeight * scale;

                        final dx = (maxWidth - displayWidth) / 2;

                        final dy = (maxHeight - displayHeight) / 2;

                        return Container(
                          height: maxHeight,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: const Color(
                              0xFFF1F5F9,
                            ),
                            borderRadius: BorderRadius.circular(
                              20,
                            ),
                          ),
                          child: Stack(
                            children: [
                              Positioned(
                                left: dx,
                                top: dy,
                                child: SizedBox(
                                  width: displayWidth,
                                  height: displayHeight,
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(
                                      16,
                                    ),
                                    child: Image.file(
                                      widget.imageFile,
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                ),
                              ),
                              ...widget.detections.map(
                                (box) {
                                  final left = dx + (box.left * scale);

                                  final top = dy + (box.top * scale);

                                  final width = box.width * scale;

                                  final height = box.height * scale;

                                  final color = _getLabelColor(
                                    box.label,
                                  );

                                  return Positioned(
                                    left: left,
                                    top: top,
                                    child: Stack(
                                      clipBehavior: Clip.none,
                                      children: [
                                        Container(
                                          width: width,
                                          height: height,
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                              color: color,
                                              width: 2.5,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                        ),
                                        Positioned(
                                          top: -24,
                                          left: 0,
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 8,
                                              vertical: 4,
                                            ),
                                            decoration: BoxDecoration(
                                              color: color,
                                              borderRadius:
                                                  BorderRadius.circular(
                                                6,
                                              ),
                                            ),
                                            child: Text(
                                              "${box.label.toUpperCase()} ${(box.confidence * 100).toStringAsFixed(1)}%",
                                              style: const TextStyle(
                                                color: Colors.white,
                                                fontSize: 9,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // =====================================================
            // PREMIUM AGGREGATED GENERAL RESULT CARD
            // =====================================================

            if (result != null) ...[
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                ),
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(
                      color: _getFreshnessColor(result.freshnessLabel)
                          .withOpacity(0.15),
                      width: 1.5,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: _getFreshnessColor(result.freshnessLabel)
                            .withOpacity(0.05),
                        blurRadius: 24,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      // Aggregated Title Header
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                            vertical: 12, horizontal: 16),
                        decoration: BoxDecoration(
                          color: _getFreshnessColor(result.freshnessLabel)
                              .withOpacity(0.08),
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(26),
                            topRight: Radius.circular(26),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.auto_awesome_rounded,
                              color: _getFreshnessColor(result.freshnessLabel),
                              size: 18,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              "KESEGARAN RATA-RATA SECARA UMUM",
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color:
                                    _getFreshnessColor(result.freshnessLabel),
                                letterSpacing: 1.1,
                              ),
                            ),
                          ],
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          children: [
                            // Freshness Status Title
                            Text(
                              result.freshnessLabel.toUpperCase(),
                              style: TextStyle(
                                fontSize: 34,
                                fontWeight: FontWeight.w900,
                                color:
                                    _getFreshnessColor(result.freshnessLabel),
                                letterSpacing: 1.5,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              "Rata-rata Tingkat Keyakinan: ${(result.freshnessScore * 100).toStringAsFixed(1)}%",
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: Colors.grey,
                              ),
                            ),

                            const SizedBox(height: 24),

                            // Graphical Progress Gauge for shelf life
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Text(
                                      "Sisa Umur Simpan (Rata-rata)",
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black87,
                                      ),
                                    ),
                                    Text(
                                      "${result.estimatedHours.toStringAsFixed(1)} Jam / 18.0 Jam",
                                      style: const TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.bold,
                                        color: oceanBlue,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: LinearProgressIndicator(
                                    value: (result.estimatedHours /
                                            maxStorageHours)
                                        .clamp(0.0, 1.0),
                                    minHeight: 12,
                                    backgroundColor: const Color(0xFFF1F5F9),
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      _getFreshnessColor(result.freshnessLabel),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Text(
                                      "0 Jam (Busuk)",
                                      style: TextStyle(
                                          fontSize: 10, color: Colors.grey),
                                    ),
                                    Text(
                                      result.estimatedHours > 12.0
                                          ? "Kondisi Prima"
                                          : result.estimatedHours > 6.0
                                              ? "Batas Simpan Sedang"
                                              : "Segera Olah / Simpan Es",
                                      style: TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                        color: _getFreshnessColor(
                                            result.freshnessLabel),
                                      ),
                                    ),
                                    const Text(
                                      "18 Jam (Segar)",
                                      style: TextStyle(
                                          fontSize: 10, color: Colors.grey),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Detailed breakdown per eye/gill
              _buildDetailCard(),

              const SizedBox(height: 24),

              // Tactical action tips based on status
              _buildRekomendasiCard(result.freshnessLabel),
            ],

            const SizedBox(height: 32),

            // =====================================================
            // RE-DETECT ACTION BUTTON
            // =====================================================

            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 30,
              ),
              child: SizedBox(
                width: double.infinity,
                height: 58,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pop(
                      context,
                    );
                  },
                  icon: const Icon(
                    Icons.refresh_rounded,
                    color: Colors.white,
                    size: 20,
                  ),
                  label: const Text(
                    "ANALISIS ULANG",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      letterSpacing: 1,
                      color: Colors.white,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: oceanBlue,
                    elevation: 4,
                    shadowColor: oceanBlue.withOpacity(0.4),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        20,
                      ),
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 120),
          ],
        ),
      ),
      bottomNavigationBar: CustomBottomNav(
        activeIndex: 1,
        onTap: (_) {},
        onCameraTap: () {},
      ),
    );
  }

  // =====================================================
  // DETAILED COMPONENT-WISE CARD
  // =====================================================

  Widget _buildDetailCard() {
    final mataDetections = widget.detections
        .where((d) =>
            d.label.toLowerCase() == "mata" || d.label.toLowerCase() == "eye")
        .toList();
    final insangDetections = widget.detections
        .where((d) =>
            d.label.toLowerCase() == "insang" ||
            d.label.toLowerCase() == "gill")
        .toList();

    // Sort by confidence descending
    mataDetections.sort((a, b) => b.confidence.compareTo(a.confidence));
    insangDetections.sort((a, b) => b.confidence.compareTo(a.confidence));

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
      ),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: oceanBlue.withOpacity(0.06),
              blurRadius: 24,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(
                  Icons.analytics_outlined,
                  color: oceanBlue,
                  size: 24,
                ),
                SizedBox(width: 10),
                Text(
                  "Rincian Detil Per Bagian",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: oceanBlue,
                  ),
                ),
              ],
            ),
            const Divider(height: 30, thickness: 1),
            if (mataDetections.isEmpty && insangDetections.isEmpty)
              const Center(
                child: Text(
                  "Tidak ada rincian data deteksi per bagian.",
                  style: TextStyle(color: Colors.grey),
                ),
              ),
            if (mataDetections.isNotEmpty) ...[
              Row(
                children: [
                  Icon(Icons.remove_red_eye_outlined,
                      color: Colors.cyan.shade600, size: 18),
                  const SizedBox(width: 8),
                  Text(
                    "DETEKSI MATA",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                      color: Colors.cyan.shade600,
                      letterSpacing: 1.2,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              ...List.generate(mataDetections.length, (index) {
                final det = mataDetections[index];
                return _buildDetailItem(
                  label: "Mata ${index + 1}",
                  status: det.status ?? "Tidak Diketahui",
                  confidence: det.confidence,
                  hours: det.estimatedHours ?? 0.0,
                );
              }),
              if (insangDetections.isNotEmpty) const SizedBox(height: 16),
            ],
            if (insangDetections.isNotEmpty) ...[
              Row(
                children: [
                  Icon(Icons.water_drop_outlined,
                      color: Colors.redAccent.shade400, size: 18),
                  const SizedBox(width: 8),
                  Text(
                    "DETEKSI INSANG",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                      color: Colors.redAccent.shade400,
                      letterSpacing: 1.2,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              ...List.generate(insangDetections.length, (index) {
                final det = insangDetections[index];
                return _buildDetailItem(
                  label: "Insang ${index + 1}",
                  status: det.status ?? "Tidak Diketahui",
                  confidence: det.confidence,
                  hours: det.estimatedHours ?? 0.0,
                );
              }),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildDetailItem({
    required String label,
    required String status,
    required double confidence,
    required double hours,
  }) {
    final statusColor = _getFreshnessColor(status);
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: oceanBlue,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: statusColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Masa Simpan: ${hours.toStringAsFixed(1)} Jam",
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              Text(
                "Akurasi AI: ${(confidence * 100).toStringAsFixed(1)}%",
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: confidence,
              minHeight: 6,
              backgroundColor: const Color(0xFFE2E8F0),
              valueColor: AlwaysStoppedAnimation<Color>(statusColor),
            ),
          ),
        ],
      ),
    );
  }

  // =====================================================
  // PRACTICAL RECOMMENDATIONS CARD
  // =====================================================

  Widget _buildRekomendasiCard(String label) {
    final cleanLabel = label.trim().toLowerCase();

    String nelayanTips = "";
    String pedagangTips = "";
    String ibuRumahTanggaTips = "";
    Color themeColor = primaryTeal;
    IconData headerIcon = Icons.info_outline;

    if (cleanLabel == "segar") {
      themeColor = Colors.green.shade600;
      headerIcon = Icons.verified_user_outlined;
      nelayanTips =
          "Kualitas Premium! Sangat layak dijual dengan harga tinggi atau disimpan untuk pengiriman luar kota.";
      pedagangTips =
          "Bisa dipajang di lapak seharian dengan es standar. Tampilan segar alami sangat menarik minat pembeli.";
      ibuRumahTanggaTips =
          "Sehat dikonsumsi seluruh keluarga. Sangat cocok untuk semua jenis masakan (digoreng, dikukus, dibakar) atau disimpan di dalam freezer hingga 3-5 hari.";
    } else if (cleanLabel == "cukup segar") {
      themeColor = Colors.orange.shade600;
      headerIcon = Icons.gpp_maybe_outlined;
      nelayanTips =
          "Segera tambahkan es batu cadangan di dalam box penyimpanan agar kualitas ikan tidak cepat menurun saat melaut.";
      pedagangTips =
          "Disarankan dijual lebih cepat hari ini. Pastikan dipajang dengan es batu serut yang cukup tebal di bagian bawah.";
      ibuRumahTanggaTips =
          "Masih aman dan lezat dikonsumsi. Sebaiknya segera dimasak hari ini (digoreng garing, bumbu kuning, atau balado pedas).";
    } else if (cleanLabel == "mulai busuk") {
      themeColor = Colors.deepOrange.shade600;
      headerIcon = Icons.warning_amber_rounded;
      nelayanTips =
          "Kualitas mulai turun. Segera pisahkan dari tangkapan segar lainnya agar tidak mempercepat pembusukan stok ikan lain.";
      pedagangTips =
          "Jual murah segera secara obral hari ini, atau olah menjadi produk awetan seperti ikan asin atau ikan asap.";
      ibuRumahTanggaTips =
          "Kurang disarankan untuk balita atau anak-anak. Jika ingin dimasak, buang bagian mata dan insang, cuci bersih dengan air mengalir, serta gunakan bumbu rempah yang kuat.";
    } else {
      // Busuk
      themeColor = Colors.red.shade600;
      headerIcon = Icons.dangerous_outlined;
      nelayanTips =
          "TIDAK LAYAK JUAL. Sebaiknya dibuang atau dijadikan bahan pupuk organik maupun umpan pancing guna mencegah pencemaran bakteri.";
      pedagangTips =
          "Jangan dipajang! Segera buang agar tidak menimbulkan bau busuk di pasar dan menjaga kepercayaan pembeli lapak.";
      ibuRumahTanggaTips =
          "BAHAYA KESEHATAN. Jangan dimasak atau dikonsumsi karena berisiko tinggi menyebabkan keracunan makanan.";
    }

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
      ),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: oceanBlue.withOpacity(0.06),
              blurRadius: 24,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  headerIcon,
                  color: themeColor,
                  size: 26,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    "Panduan Praktis & Rekomendasi",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: themeColor,
                    ),
                  ),
                ),
              ],
            ),
            const Divider(height: 30, thickness: 1),

            // Nelayan
            _buildTipsSection(
              title: "Jalur Nelayan (Tangkapan & Palka)",
              tips: nelayanTips,
              icon: Icons.anchor_rounded,
              iconColor: oceanBlue,
            ),
            const SizedBox(height: 18),

            // Pedagang
            _buildTipsSection(
              title: "Jalur Pedagang (Lapak & Pasar)",
              tips: pedagangTips,
              icon: Icons.storefront_rounded,
              iconColor: Colors.purple.shade400,
            ),
            const SizedBox(height: 18),

            // Ibu Rumah Tangga
            _buildTipsSection(
              title: "Jalur Rumah Tangga (Konsumsi & Dapur)",
              tips: ibuRumahTanggaTips,
              icon: Icons.restaurant_rounded,
              iconColor: Colors.pink.shade400,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTipsSection({
    required String title,
    required String tips,
    required IconData icon,
    required Color iconColor,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: iconColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            color: iconColor,
            size: 20,
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: oceanBlue,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                tips,
                style: const TextStyle(
                  fontSize: 12.5,
                  color: Colors.black87,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
