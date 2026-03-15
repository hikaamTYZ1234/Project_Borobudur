import 'package:flutter/material.dart';

class DaftarWisataPage extends StatelessWidget {
  const DaftarWisataPage({super.key});

  final List<Map<String, String>> wisataList = const [
    {
      'nama': 'Candi Borobudur',
      'lokasi': 'Magelang, Jawa Tengah',
      'deskripsi': 'Candi Buddha terbesar di dunia',
      'gambar':
          'https://lh3.googleusercontent.com/gps-cs-s/AHVAweriJlNQ5_jPkfA1FQUCvBIKWOt3FYyJqdGwcNoFGzj4zoxKpHla5i09p5vjFdGMaUqRx96NJwq_Mg2LnctWeInB7JDq_epc1hwQMfGIi_X6nciNunQBBKVAWElrUV9y1bvxGgE=w408-h306-k-no',
      'kategori': 'Candi',
    },
    {
      'nama': 'Puthuk Setumbu',
      'lokasi': 'Magelang, Jawa Tengah',
      'deskripsi': 'Bukit Wisata Sunrise dengan pemandangan Candi Borobudur',
      'gambar':
          'https://lh3.googleusercontent.com/gps-cs-s/AHVAwerOMs25hyMYvtQaaTuWqk2DZJPpMcxpZuqoHJF-DjSO1R1-_xIBO9xCu9-O_WCvd065HlkWSheJ-j5u2W9peg39n7FHPcPJfirvOUf8da-pzcJPEFWkD3n8UCPoMK4U3n-3DLHw=w408-h510-k-no',
      'kategori': 'Alam',
    },
    {
      'nama': 'Taman Lumbini',
      'lokasi': 'Magelang, Jawa Tengah',
      'deskripsi': 'Taman  Yang berada diwilayah borobudur',
      'gambar':
          'https://lh3.googleusercontent.com/gps-cs-s/AHVAwepc9dxeLYhncMHbIcX23Rk-nBv0my8Qav7cdHEPRTrStI4HSL45hncLHEVa0wGOfiLFhVpmjzPYjKsaPX8JZnGYq2byC_uwuQTWeKyNKKSs8qdgk2U_sPE3oadaml8KGA8pAUiD=w408-h306-k-no',
      'kategori': 'Taman',
    },
    {
      'nama': 'Desa Wisata Karangrejo',
      'lokasi': 'Magelang, Jawa Tengah',
      'deskripsi': 'Desa Bagian Dari Wisata Candi Borobudur',
      'gambar':
          'https://lh3.googleusercontent.com/gps-cs-s/AHVAwepZuZ6mUVHHyrd-YdDyKxF1q3ZWeH7SOQmfsYCLrWPIYyjSfKdBi_AUbi2kTjbyv3a9KpDoydZS0z-6BJtdtDXKaTlEtFqmdprBKbLgfL2HDROeCNM7GLSQt8PccHQma3xQtq3J9g=w408-h544-k-no',
      'kategori': 'Desa Wisata',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Wisata Borobudur'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 4,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.75,
          ),
          itemCount: wisataList.length,
          itemBuilder: (context, index) {
            final wisata = wisataList[index];
            return Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 3,
                    child: ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(12),
                      ),
                      child: Image.network(
                        wisata['gambar']!,
                        fit: BoxFit.cover,
                        width: double.infinity,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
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
                  ),
                  Expanded(
                    flex: 2,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            wisata['nama']!,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            wisata['lokasi']!,
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.grey[600],
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.blue[50],
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              wisata['kategori']!,
                              style: const TextStyle(
                                fontSize: 9,
                                color: Colors.blue,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
