import 'package:flutter/material.dart';
import 'screen/beranda_page.dart';
import 'screen/daftar_anggota_page.dart';
import 'screen/video_page.dart';
import 'screen/makanan_page.dart';
import 'screen/akun_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  late final List<Widget> _pages = [
    // 🔹 Beranda TERHUBUNG ke Bottom Navigation
    BerandaPage(
      onNavigate: (index) {
        _onItemTapped(index);
      },
    ),

    // 🔹 Page lain
    const DaftarAnggotaPage(),
    const VideoPage(),
    const MakananPage(),
    const AkunPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 🌿 AppBar Hijau (Custom Tinggi)
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(80),
        child: AppBar(
          backgroundColor: Colors.green,
          centerTitle: true,
          title: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: Colors.white,
                backgroundImage: const AssetImage('image/logo_hijau.png'),
              ),
              const SizedBox(width: 10),
              const Text(
                'Aplikasi Hijauku',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ],
          ),
        ),
      ),

      // 🔹 Halaman aktif
      body: _pages[_selectedIndex],

      // 🌿 Bottom Navigation Hijau
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        backgroundColor: Colors.green.shade50,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
          BottomNavigationBarItem(icon: Icon(Icons.group), label: 'Anggota'),
          BottomNavigationBarItem(
            icon: Icon(Icons.video_library),
            label: 'Video',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.fastfood), label: 'Makanan'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Akun'),
        ],
      ),
    );
  }
}
