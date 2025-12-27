import 'package:flutter/material.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

class VideoPage extends StatefulWidget {
  const VideoPage({super.key});

  @override
  State<VideoPage> createState() => _VideoPageState();
}

class _VideoPageState extends State<VideoPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final Map<String, List<Map<String, String>>> videoKategori = {
    'Flutter': [
      {'judul': 'Belajar Flutter Dasar', 'id': '1gDhl4leEzA'},
      {'judul': 'Widget Flutter', 'id': 'VPvVD8t02U8'},
      {'judul': 'Layout Flutter', 'id': 'RJEnTRBxaJE'},
      {'judul': 'GridView Flutter', 'id': 'KJpkjHGiI5A'},
    ],
    'Dart': [
      {'judul': 'Dasar Bahasa Dart', 'id': 'Ej_Pcr4uC2Q'},
      {'judul': 'Function & Class Dart', 'id': '5rtujDjt50I'},
      {'judul': 'OOP Dart', 'id': 'cS2pV8hZ0bE'},
    ],
    'UI/UX': [
      {'judul': 'Prinsip UI Design', 'id': '9B7pW7pWmJ0'},
      {'judul': 'UX untuk Pemula', 'id': 'lVwZ6gqfZgQ'},
      {'judul': 'Design Mobile App', 'id': 'kzZz3vZ7N1o'},
    ],
  };

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: videoKategori.keys.length,
      vsync: this,
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _playVideo(BuildContext context, String videoId) {
    showDialog(
      context: context,
      builder: (_) {
        return Dialog(
          insetPadding: const EdgeInsets.all(12),
          child: AspectRatio(
            aspectRatio: 16 / 9,
            child: YoutubePlayer(
              controller: YoutubePlayerController.fromVideoId(
                videoId: videoId,
                autoPlay: true,
                params: const YoutubePlayerParams(showFullscreenButton: true),
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final kategori = videoKategori.keys.toList();

    return Column(
      children: [
        // ===== TAB KATEGORI =====
        TabBar(
          controller: _tabController,
          labelColor: Colors.green,
          unselectedLabelColor: Colors.grey,
          indicatorColor: Colors.green,
          tabs: kategori.map((e) => Tab(text: e)).toList(),
        ),

        // ===== ISI VIDEO =====
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: kategori.map((kat) {
              final videos = videoKategori[kat]!;

              return Padding(
                padding: const EdgeInsets.all(12),
                child: GridView.builder(
                  itemCount: videos.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.85,
                  ),
                  itemBuilder: (context, index) {
                    final video = videos[index];

                    return InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () => _playVideo(context, video['id']!),
                      child: Card(
                        elevation: 3,
                        color: Colors.green.shade50,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                          side: BorderSide(color: Colors.green.shade300),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            // Thumbnail + Play Icon
                            Stack(
                              alignment: Alignment.center,
                              children: [
                                ClipRRect(
                                  borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(12),
                                  ),
                                  child: Image.network(
                                    'https://img.youtube.com/vi/${video['id']}/0.jpg',
                                    height: 120,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                const Icon(
                                  Icons.play_circle_fill,
                                  size: 50,
                                  color: Colors.white,
                                ),
                              ],
                            ),

                            Padding(
                              padding: const EdgeInsets.all(8),
                              child: Text(
                                video['judul']!,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
