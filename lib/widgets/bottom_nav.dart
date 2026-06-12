import 'package:flutter/material.dart';
import '../utils/constants.dart';
import '../screens/home.dart'; 
import '../screens/detection.dart'; 
import '../screens/guide.dart'; 

class CustomBottomNav extends StatelessWidget {
  final int activeIndex;
  final Function(int)? onTap; 
  final VoidCallback onCameraTap;

  const CustomBottomNav({
    super.key, 
    required this.activeIndex, 
    this.onTap, 
    required this.onCameraTap
  });

  void _navigateTo(BuildContext context, int index) {
    // Jika user klik icon yang memang sedang aktif, jangan lakukan apa-apa
    if (index == activeIndex) return; 

    Widget nextPage;
    switch (index) {
      case 0:
        nextPage = const BerandaPage();
        break;
      case 1:
        nextPage = DeteksiIkanPage(onImageSelected: (file) {}); 
        break;
      case 2:
        nextPage = const PanduanPage(); 
        break;
      default:
        nextPage = const BerandaPage();
    }

    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (context, anim1, anim2) => nextPage,
        transitionDuration: Duration.zero, 
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 90,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05), 
            blurRadius: 10, 
            offset: const Offset(0, -5)
          )
        ],
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(35), 
          topRight: Radius.circular(35)
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(context, Icons.home_filled, "Beranda", activeIndex == 0, 0),
          _buildCenterCamera(context),
          _buildNavItem(context, Icons.menu_book_rounded, "Panduan", activeIndex == 2, 2),
        ],
      ),
    );
  }

  Widget _buildCenterCamera(BuildContext context) {
    return Transform.translate(
      offset: const Offset(0, -20),
      child: GestureDetector(
        onTap: () {
          // Hanya jalankan onCameraTap & navigasi jika sedang TIDAK di halaman deteksi
          if (activeIndex != 1) {
            onCameraTap(); 
            _navigateTo(context, 1);
          }
          // Jika activeIndex == 1, klik tombol ini tidak akan berefek apa-apa
        },
        child: Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [Color(0xFF1c838d), Color(0xFF084e6b)]),
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 5),
            boxShadow: [
              BoxShadow(
                color: Color(0xFF084e6b).withOpacity(0.3), 
                blurRadius: 15, 
                offset: const Offset(0, 8)
              )
            ],
          ),
          child: const Icon(Icons.camera_enhance_rounded, color: Colors.white, size: 32),
        ),
      ),
    );
  }

  Widget _buildNavItem(BuildContext context, IconData icon, String label, bool isActive, int index) {
    return GestureDetector(
      onTap: () {
        if (onTap != null) onTap!(index);
        _navigateTo(context, index);
      },
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon, 
            color: isActive ? oceanBlue : Colors.grey[400], 
            size: isActive ? 30 : 28,
          ),
          const SizedBox(height: 4),
          Text(
            label, 
            style: TextStyle(
              color: isActive ? oceanBlue : Colors.grey[400], 
              fontSize: 12, 
              fontWeight: isActive ? FontWeight.bold : FontWeight.normal
            )
          ),
        ],
      ),
    );
  }
}