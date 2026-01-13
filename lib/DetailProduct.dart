import 'package:flutter/material.dart';

class DetailProduct extends StatefulWidget {
  final Map<String, dynamic> product;
  const DetailProduct({super.key, required this.product});

  @override
  State<DetailProduct> createState() => _DetailProductState();
}

class _DetailProductState extends State<DetailProduct> {
  String formatCurrency(dynamic price) {
    if (price == null) return "Rp 0";
    String priceStr = price.toString();
    try {
      String result = '';
      int count = 0;
      for (int i = priceStr.length - 1; i >= 0; i--) {
        count++;
        result = priceStr[i] + result;
        if (count % 3 == 0 && i > 0) {
          result = '.$result';
        }
      }
      return "Rp $result";
    } catch (e) {
      return "Rp $priceStr";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.product['name']?.toString() ?? 'Detail Product'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product Image
            Container(
              height: 300,
              width: double.infinity,
              color: Colors.white,
              child: Image.network(
                widget.product['images']?.toString() ?? '',
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return const Center(
                      child: Icon(Icons.broken_image, size: 100, color: Colors.grey));
                },
              ),
            ),
            
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Product Name
                  Text(
                    widget.product['name']?.toString() ?? 'No Name',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Price & Stock
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        formatCurrency(widget.product['price']),
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                      Text(
                        'Stok: ${widget.product['stock']?.toString() ?? '0'}',
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),

                  // Category & Vendor
                  Row(
                    children: [
                      Chip(
                        label: Text(widget.product['category']?.toString() ?? 'Uncategorized'),
                        backgroundColor: Colors.green[50], // Light green for category
                        labelStyle: const TextStyle(color: Colors.green),
                      ),
                      const SizedBox(width: 8),
                      Chip(
                        avatar: const Icon(Icons.store, size: 16),
                        label: Text(widget.product['vendors']?.toString() ?? 'Unknown Vendor'),
                        backgroundColor: Colors.blue[50], // Light blue for vendor
                        labelStyle: const TextStyle(color: Colors.blueAccent),
                      ),
                    ],
                  ),
                  
                  // Promo (only if exists and not '0' or empty)
                   if (widget.product['promo'] != null && 
                       widget.product['promo'].toString() != '0' &&
                       widget.product['promo'].toString().isNotEmpty)
                    Container(
                      margin: const EdgeInsets.only(top: 8),
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: Colors.red[50],
                        borderRadius: BorderRadius.circular(5),
                        border: Border.all(color: Colors.red.shade200),
                      ),
                      child: Text(
                        "Promo: ${widget.product['promo']}",
                        style: TextStyle(color: Colors.red[700], fontWeight: FontWeight.bold),
                      ),
                    ),

                  const SizedBox(height: 10),
                  
                  // Rating Section (Static for now, or from API if available)
                   Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber),
                      const SizedBox(width: 5),
                      Text(
                        '${widget.product['rating'] ?? '4.5'}', // Default or from API
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        '(Terjual ${widget.product['terjual'] ?? '100+'})', // Dummy sold count
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Description Title
                  const Text(
                    "Deskripsi Produk",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Description Content
                  Text(
                    widget.product['description']?.toString() ?? 
                    'Deskripsi produk belum tersedia.',
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.black87,
                      height: 1.5,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              spreadRadius: 2,
              blurRadius: 5,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: Row(
          children: [
            const SizedBox(width: 10),
            Expanded(
              flex: 3,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Berhasil ditambahkan ke keranjang")),
                   );
                },
                child: const Text(
                  "Beli Sekarang",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
