import 'package:flutter/material.dart';

class BerandaPage extends StatelessWidget {
  final Function(int) onNavigate;

  const BerandaPage({super.key, required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          CircleAvatar(
            radius: 60,
            backgroundColor: Colors.green.shade100,
            backgroundImage: const AssetImage('image/anggota1.jpeg'),
          ),
          const SizedBox(height: 20),
          const Text(
            'Ali Nurrohmat',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Halo! Saya Ali Nurrohmat, mahasiswa Informatika yang '
            'tertarik pada pengembangan aplikasi mobile dan desain UI.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 20),

          // Hobby
          Card(
            color: Colors.green.shade50,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(color: Colors.green.shade300),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: const [
                  Text(
                    'Hobby',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                  SizedBox(height: 10),
                  ListTile(
                    leading: Icon(Icons.code, color: Colors.green),
                    title: Text('Ngoding / Programming'),
                  ),
                  ListTile(
                    leading: Icon(Icons.design_services, color: Colors.green),
                    title: Text('Desain UI/UX'),
                  ),
                  ListTile(
                    leading: Icon(Icons.music_note, color: Colors.green),
                    title: Text('Mendengarkan Musik'),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 30),

          const Text(
            'Menu Cepat',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
          ),
          const SizedBox(height: 15),

          // GRID MENU
          GridView.count(
            crossAxisCount: 3,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            children: [
              _menuButton(
                icon: Icons.group,
                label: 'Anggota',
                onTap: () => onNavigate(1),
              ),
              _menuButton(
                icon: Icons.video_library,
                label: 'Video',
                onTap: () => onNavigate(2),
              ),
              _menuButton(
                icon: Icons.fastfood,
                label: 'Makanan',
                onTap: () => onNavigate(3),
              ),
            ],
          ),
        ],
      ),
    );
  }

  static Widget _menuButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: Colors.green.shade100,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.green.withValues(alpha: 0.3),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.green, size: 30),
            const SizedBox(height: 8),
            Text(
              label,
              style: const TextStyle(
                color: Colors.green,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
