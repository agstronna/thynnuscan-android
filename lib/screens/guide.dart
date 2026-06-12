import 'package:flutter/material.dart';
import '../utils/constants.dart';
import '../widgets/bottom_nav.dart';

class PanduanPage extends StatelessWidget {
  const PanduanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lightBg,
      extendBody: true, // Agar konten bisa scroll di bawah navigasi
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            // --- HEADER (Identik dengan detection.dart) ---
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
                  Text("PANDUAN PENGGUNA",
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold)),
                  Text("Pusat Bantuan Thynnuscan",
                      style: TextStyle(color: Colors.white70, fontSize: 13)),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // --- BANNER IMAGE (Pengganti Icon Utama) ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: oceanBlue.withOpacity(0.15),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.asset(
                    'assets/images/Banner_Aplikasi_Deteksi.png',
                    width: double.infinity,
                    height: 120, // Sesuaikan tinggi banner agar proporsional
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            // --- LIST PANDUAN (Gaya Card Sama Dengan Result/Home) ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  _buildPanduanStep(
                      "1",
                      "BUKA MENU DETEKSI",
                      "Tekan ikon kamera pada menu navigasi bawah untuk memulai proses analisis.",
                      Icons.camera_alt_rounded,
                      primaryTeal),
                  _buildPanduanStep(
                      "2",
                      "PILIH SUMBER FOTO",
                      "Ambil foto secara langsung melalui kamera atau pilih gambar dari galeri perangkat.",
                      Icons.add_a_photo_rounded,
                      sunOrange),
                  _buildPanduanStep(
                      "3",
                      "PASTIKAN FOKUS OBJEK",
                      "Pastikan bagian mata atau insang ikan terlihat jelas, tidak kabur, dan mendapatkan pencahayaan yang cukup.",
                      Icons.center_focus_strong_rounded,
                      freshGreen),
                  _buildPanduanStep(
                      "4",
                      "LIHAT HASIL ANALISIS",
                      "Tekan tombol 'Mulai Deteksi' untuk menampilkan tingkat kesegaran serta estimasi masa simpan ikan.",
                      Icons.fact_check_rounded,
                      oceanBlue),
                ],
              ),
            ),

            const SizedBox(height: 120), // Ruang ekstra untuk bottom nav
          ],
        ),
      ),

      bottomNavigationBar: CustomBottomNav(
        activeIndex: 2, // Sesuai urutan menu Panduan
        onTap: (index) {
          // Navigasi dikelola di main.dart
        },
        onCameraTap: () {},
      ),
    );
  }

  Widget _buildPanduanStep(
      String step, String title, String desc, IconData icon, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            // Penanda Nomor
            Container(
              width: 50,
              decoration: BoxDecoration(
                color: color,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  bottomLeft: Radius.circular(20),
                ),
              ),
              child: Center(
                child: Text(
                  step,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold),
                ),
              ),
            ),
            // Konten
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(icon, size: 18, color: color),
                        const SizedBox(width: 8),
                        Text(
                          title,
                          style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: color,
                              letterSpacing: 0.5),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      desc,
                      style: TextStyle(
                          fontSize: 12, color: Colors.grey[600], height: 1.4),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
