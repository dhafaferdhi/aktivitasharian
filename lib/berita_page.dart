import 'package:flutter/material.dart';

class Berita {
  final String title;
  final String description;
  final String urlToImage;

  Berita({required this.title, required this.description, required this.urlToImage});

  factory Berita.fromJson(Map<String, dynamic> json) {
    return Berita(
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      urlToImage: json['urlToImage'] ?? '',
    );
  }
}

class BeritaPage extends StatefulWidget {
  const BeritaPage({super.key});

  @override
  _BeritaPageState createState() => _BeritaPageState();
}

class _BeritaPageState extends State<BeritaPage> {
  final List<Berita> _berita = [
    Berita(
      title: 'Teknologi AI Percepat Produktivitas',
      description: 'Riset terbaru menunjukkan adopsi AI meningkatkan efisiensi tim hingga 30%.',
      urlToImage: 'https://picsum.photos/seed/news1/400/300',
    ),
    Berita(
      title: 'Startup Lokal Tembus Pasar Global',
      description: 'Produk karya anak bangsa mulai digunakan di lebih dari 20 negara.',
      urlToImage: 'https://picsum.photos/seed/news2/400/300',
    ),
    Berita(
      title: 'Komunitas Developer Berkembang Pesat',
      description: 'Jumlah peserta meetup meningkat dua kali lipat selama setahun terakhir.',
      urlToImage: 'https://picsum.photos/seed/news3/400/300',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Berita'),
      ),
      body: ListView.builder(
        itemCount: _berita.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.all(10),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  _berita[index].urlToImage.isNotEmpty
                      ? Image.network(
                          _berita[index].urlToImage,
                          width: 100,
                          height: 100,
                          fit: BoxFit.cover,
                        )
                      : Container(
                          width: 100,
                          height: 100,
                          color: Colors.grey,
                        ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _berita[index].title,
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 5),
                        Text(_berita[index].description),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}