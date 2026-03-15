import 'package:flutter/material.dart';

class RekomendasiPage extends StatelessWidget {
  const RekomendasiPage({super.key});

  final List<Map<String, String>> rekomendasiList = const [
    {
      'nama': 'Svargabumi Borobudur',
      'lokasi': 'Magelang, Jawa Tengah',
      'deskripsi':
          'Wisata sawah dengan spot foto instagramable yang menawarkan pemandangan alam pedesaan..',
      'gambar':
          'https://lh3.googleusercontent.com/gps-cs-s/AHVAweqrX0HctGVbGR9mCPvVt7QB3vHkhH1OMnrltfahSz-MYlR506-sekGNgxFqAnNifpgiRNtuCxpajJnUZpTA5mec_ntLCAIi4xnOyNdS7dtWlH7rm4M0Q_HzdLWvL6JsTtv3g7g4=w408-h306-k-no',
      'rating': '4.8',
    },
    {
      'nama': 'Candi Mendut',
      'lokasi': 'Magelang, Jawa Tengah',
      'deskripsi':
          'Candi Buddha bersejarah yang terkenal dengan patung Buddha besar di dalamnya..',
      'gambar':
          'https://lh3.googleusercontent.com/gps-cs-s/AHVAweqySMXc5yNzYG14U725yH17KoeE1p8SGXQK4DnRL4_rCYuWZEI3BjRaVdhIVYD2eqQFFKGh6v8dA7NRDQMOXQ9XeA7Zf-JOeoYkbGUDKaj62NikdV678S9AmtYnm4chCV_MzoaH8w=w720-h240-k-no',
      'rating': '4.7',
    },
    {
      'nama': 'Candi Pawon',
      'lokasi': 'Magelang, Jawa Tengah',
      'deskripsi':
          'Candi Buddha kecil yang berada di jalur antara Candi Mendut dan Candi Borobudur.',
      'gambar':
          'https://lh3.googleusercontent.com/gps-cs-s/AHVAweq-p9rXhlsn-GwNh3brllrx8a9GNuMz1n32E6VY8dcGIZYK3IdXQqtm-8uRcjD9PirkPcwdIK3NjHWiasSGWa5c9ZMG2yrNiieIaeNvxU3K3_1lJ2l-OlZb0UlDTzzlMF__Ec2HCQ=w397-h298-k-no',
      'rating': '4.6',
    },
    {
      'nama': 'Bukit Barede',
      'lokasi': 'Magelang, Jawa Tengah',
      'deskripsi':
          'Bukit wisata yang terkenal sebagai tempat menikmati sunrise dengan pemandangan alam yang indah..',
      'gambar':
          'https://lh3.googleusercontent.com/gps-cs-s/AHVAweo9CGqYJr_SfruKzo7lAAOLdX3gvAaRtHHRkBmlTitXPemG2SQaWYuPsgFLp_7OLPHbVStMH2fFbazHnmr1mzPVchfTjbr6HtrIPpaiMaIh6DIuMfYhRQUlG050_Ndcr0-L0-cN=w426-h240-k-no',
      'rating': '4.5',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rekomendasi Wisata Borobudur'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 4,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.custom(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 1,
            childAspectRatio: 1.2,
            mainAxisSpacing: 12,
          ),
          childrenDelegate: SliverChildBuilderDelegate((context, index) {
            final item = rekomendasiList[index];
            return Card(
              elevation: 6,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.horizontal(
                      left: Radius.circular(16),
                    ),
                    child: Image.network(
                      item['gambar']!,
                      width: 175,
                      height: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: 175,
                          color: Colors.grey[300],
                          child: const Center(
                            child: Icon(
                              Icons.broken_image,
                              size: 40,
                              color: Colors.grey,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  item['nama']!,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.amber,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(
                                      Icons.star,
                                      size: 12,
                                      color: Colors.white,
                                    ),
                                    const SizedBox(width: 2),
                                    Text(
                                      item['rating']!,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            item['lokasi']!,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            item['deskripsi']!,
                            style: const TextStyle(fontSize: 12),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 8),
                          ElevatedButton(
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Anda memilih ${item['nama']}'),
                                  backgroundColor: Colors.blue,
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue,
                              foregroundColor: Colors.white,
                              minimumSize: const Size(double.infinity, 30),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: const Text(
                              'Lihat Detail',
                              style: TextStyle(fontSize: 12),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          }, childCount: rekomendasiList.length),
        ),
      ),
    );
  }
}
