import 'package:flutter/material.dart';
import '../utils/constants.dart';
import '../widgets/bottom_nav.dart';

class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lightBg,
      extendBody: true,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // --- HEADER & WHAT IS THYNNUSCAN ---
            Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                Container(
                  width: double.infinity,
                  height: 250, // Disesuaikan sedikit lebih pendek
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [primaryTeal, oceanBlue],
                    ),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(40),
                      bottomRight: Radius.circular(40),
                    ),
                  ),
                  child: Column(
                    children: const [
                      SizedBox(height: 50),
                      Text("THYNNUSCAN",
                          style: TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.w900,
                              color: Colors.white,
                              letterSpacing: 2)),
                      SizedBox(height: 8),
                      Text("Teknologi Cerdas untuk Pilihan lkan Berkualitas",
                          textAlign: TextAlign.center,
                          style:
                              TextStyle(fontSize: 13, color: Colors.white70)),
                    ],
                  ),
                ),
                Positioned(
                  top: 150, // Naik sedikit
                  child: Container(
                    width: MediaQuery.of(context).size.width * 0.85,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: [
                        BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 15,
                            offset: const Offset(0, 8))
                      ],
                    ),
                    child: Column(
                      children: const [
                        Text("Apa itu Thynnuscan?",
                            style: TextStyle(
                                color: oceanBlue,
                                fontWeight: FontWeight.bold,
                                fontSize: 18)),
                        SizedBox(height: 10),
                        Text(
                            "Thynnuscan adalah aplikasi mobile yang digunakan untuk mendeteksi tingkat kesegaran serta estimasi masa simpan ikan tongkol secara otomatis berdasarkan citra mata dan insang menggunakan AI.",
                            textAlign: TextAlign
                                .justify, // <--- Ini untuk rata kiri-kanan (justify)
                            style: TextStyle(
                                fontSize: 12,
                                height: 1.5,
                                color: Colors.black87)),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            // GAP DIKECILKAN: Jarak antara Card 'What is' ke 'Panduan'
            const SizedBox(height: 80),

            // --- SEKSI CIRI-CIRI KESEGARAN DENGAN FOTO ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Ciri-ciri Kesegaran Ikan",
                    style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                        color: oceanBlue),
                  ),
                  const SizedBox(height: 12),
                  _buildFreshnessCard(
                    context,
                    "Segar",
                    "assets/images/Segar.png",
                    "Cembung sempurna, kornea jernih, dan pupil hitam pekat.",
                    "Merah cerah, bersih, serta tanpa lendir berlebih.",
                    const Color(0xFF2D6A4F),
                  ),
                  _buildFreshnessCard(
                    context,
                    "Cukup Segar",
                    "assets/images/Cukup_Segar.png",
                    "Permukaan rata/datar dan kornea sedikit keruh.",
                    "Merah sedikit pucat dengan lapisan lendir tipis transparan.",
                    const Color(0xFF52B788),
                  ),
                  _buildFreshnessCard(
                    context,
                    "Mulai Busuk",
                    "assets/images/Mulai_Busuk.png",
                    "Cekung dan warna pupil mulai memudar.",
                    "Cokelat kemerahan serta lendir mulai keruh.",
                    const Color(0xFFE67E22),
                  ),
                  _buildFreshnessCard(
                    context,
                    "Busuk",
                    "assets/images/Busuk.png",
                    "Sangat cekung, kusam, dan diselimuti lendir kotor.",
                    "Abu-abu kemerahan dan berlendir tebal.",
                    const Color(0xFF9E2A2B),
                  ),
                ],
              ),
            ),

            // GAP DIKECILKAN: Jarak antara Panduan ke Fitur Unggulan
            const SizedBox(height: 20),

            // --- FITUR UNGGULAN ---
            // --- SEKSI FITUR UNGGULAN ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Fitur Unggulan",
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: oceanBlue),
                  ),
                  const SizedBox(height: 8), // Jarak teks ke grid dikecilkan
                  GridView.count(
                    shrinkWrap: true,
                    padding:
                        EdgeInsets.zero, // Menghapus padding bawaan GridView
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1.4, // Disesuaikan agar lebih compact
                    children: [
                      _buildFeatureItem(Icons.camera_enhance, "Deteksi AI",
                          "Proses Otomatis"),
                      _buildFeatureItem(
                          Icons.bolt, "Proses Cepat", "Hasil Seketika"),
                      _buildFeatureItem(
                          Icons.verified_user, "Edukasi", "Info Kesegaran"),
                      _buildFeatureItem(
                          Icons.auto_awesome, "Modern", "UI User-Friendly"),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 105), // Jarak akhir sebelum nav bar
          ],
        ),
      ),
      bottomNavigationBar: CustomBottomNav(
        activeIndex: 0,
        onTap: (index) {},
        onCameraTap: () {},
      ),
    );
  }

  // WIDGET CARD KESEGARAN (DENGAN FOTO)
  Widget _buildFreshnessCard(BuildContext context, String status,
      String imagePath, String mata, String insang, Color themeColor) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15), // Jarak antar card dikurangi
      decoration: BoxDecoration(
        color: themeColor,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
              color: themeColor.withOpacity(0.2),
              blurRadius: 8,
              offset: const Offset(0, 4))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
            child: Row(
              children: [
                const Icon(Icons.check_circle_outline,
                    color: Colors.white, size: 18),
                const SizedBox(width: 8),
                Text(status,
                    style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: const BoxDecoration(
              color: Color(0xFFF8FAFC),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(22),
                bottomRight: Radius.circular(22),
              ),
            ),
            child: Column(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: Container(
                    color: Colors.grey[200],
                    width: double.infinity,
                    height: 150, // Sedikit lebih efisien ukurannya
                    child: Image.asset(
                      imagePath,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: _buildInfoItem("MATA", mata, themeColor)),
                    const SizedBox(width: 12),
                    Container(
                        width: 1.5,
                        height: 55,
                        color: themeColor.withOpacity(0.1)),
                    const SizedBox(width: 12),
                    Expanded(
                        child: _buildInfoItem("INSANG", insang, themeColor)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoItem(String label, String content, Color accentColor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: TextStyle(
                fontWeight: FontWeight.w900,
                fontSize: 10,
                color: accentColor,
                letterSpacing: 1.2)),
        const SizedBox(height: 4),
        Text(content,
            style: const TextStyle(
                fontSize: 10,
                color: Color(0xFF2C3E50),
                height: 1.3,
                fontWeight: FontWeight.w500)),
      ],
    );
  }

  Widget _buildFeatureItem(IconData icon, String title, String desc) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: primaryTeal.withOpacity(0.05)),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 12,
              offset: const Offset(0, 6))
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: primaryTeal.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: primaryTeal, size: 24),
          ),
          const SizedBox(height: 8),
          Text(title,
              style: const TextStyle(
                  fontWeight: FontWeight.bold, fontSize: 12, color: oceanBlue)),
          const SizedBox(height: 2),
          Text(desc, style: const TextStyle(fontSize: 9, color: Colors.grey)),
        ],
      ),
    );
  }
}
