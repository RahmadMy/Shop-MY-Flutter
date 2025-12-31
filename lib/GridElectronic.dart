import 'dart:async';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shopmy/homepage.dart';

class GridElectronic extends StatefulWidget {
  const GridElectronic({super.key});

  @override
  State<GridElectronic> createState() => _GridElectronicState();
}

class _GridElectronicState extends State<GridElectronic> {
  final List<Map<String, dynamic>> products = [
    {
      'image':
          'https://www.lg.com/content/dam/channel/wcms/id/images/tv/43lm5500pta_ati_eain_id_c/gallery/43LM5500PTA_DZ01.jpg',
      'title': 'Smart TV LED 43 Inch',
      'subtitle': 'Full HD • Android TV • HDMI',
      'rating': 5,
    },
    {
      'image':
          'https://images.tokopedia.net/img/cache/500-square/VqbcmM/2023/2/20/kulkas.jpg',
      'title': 'Kulkas 2 Pintu',
      'subtitle': 'Hemat Listrik • Kapasitas Besar',
      'rating': 4,
    },
    {
      'image':
          'https://images.tokopedia.net/img/cache/500-square/VqbcmM/2023/3/5/laptop.jpg',
      'title': 'Laptop Core i5',
      'subtitle': 'SSD 512GB • RAM 16GB',
      'rating': 5,
    },
    {
      'image':
          'https://media.dekoruma.com/article/2019/09/23230000/pulverit-it.jpg',
      'title': 'Mesin Cuci Otomatis',
      'subtitle': 'Water Resistant • 7 Kg',
      'rating': 4,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Electronic'),
        backgroundColor: Colors.green,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => const HomePage(),
              ),
            );
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.builder(
          itemCount: products.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.65, // ⬅️ penting untuk card tinggi
          ),
          itemBuilder: (context, index) {
            final product = products[index];
            return InkWell(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const HomePage(),
                ),
              );
            },
            child: Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Image
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          product['image'],
                          fit: BoxFit.cover,  
                          width: double.infinity,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),

                    // Title
                    Text(
                      product['title'],
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 4),

                    // Subtitle
                    Text(
                      product['subtitle'],
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 11,
                        color: Colors.grey,
                      ),
                    ),

                    const SizedBox(height: 6),

                    // Rating
                    Row(
                      children: List.generate(
                        5,
                        (star) => Icon(
                          Icons.star,
                          size: 14,
                          color: star < product['rating']
                              ? Colors.amber
                              : Colors.grey.shade300,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            );
          },
        ),
      ),
    );
  }
}
