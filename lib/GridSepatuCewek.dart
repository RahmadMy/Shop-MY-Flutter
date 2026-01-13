import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shopmy/homepage.dart';
import 'package:shopmy/DetailProduct.dart';

class GridSepatuCewek extends StatefulWidget {
  const GridSepatuCewek({super.key});

  @override
  State<GridSepatuCewek> createState() => _GridSepatuCewekState();
}

class _GridSepatuCewekState extends State<GridSepatuCewek> {
  List<Map<String, dynamic>> allProductList = [];
  bool isLoading = true;
  String errorMessage = "";

  @override
  void initState() {
    super.initState();
    getProductItem();
  }

  Future<void> getProductItem() async {
    const String apiUrl = "http://10.0.2.2/server_shop/allproduct.php";

    try {
      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = json.decode(response.body);

        if (responseData['status'] == true) {
          List<dynamic> data = responseData['data'];
          setState(() {
            allProductList = List<Map<String, dynamic>>.from(data)
                .where((item) => item['category'] == 'sepatu wanita')
                .toList();
            isLoading = false;
            errorMessage = "";
          });
        } else {
          throw Exception("API Error: ${responseData['message']}");
        }
      } else {
        throw Exception("Failed to load products. Status Code: ${response.statusCode}");
      }
    } catch (exc) {
      if (kDebugMode) {
        print(exc);
      }
      setState(() {
        isLoading = false;
        errorMessage = exc.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sepatu Cewek'),
        backgroundColor: Colors.green,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(
                builder: (context) => const HomePage(),
              ),
            );
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: isLoading
            ? const Center(child: CircularProgressIndicator())
            : errorMessage.isNotEmpty
                ? Center(
                    child: Text(
                      "Error: $errorMessage",
                      style: const TextStyle(color: Colors.red),
                    ),
                  )
                : allProductList.isEmpty
                    ? const Center(child: Text("No Sepatu Cewek products found"))
                    : GridView.builder(
                        itemCount: allProductList.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 0.65,
                        ),
                        itemBuilder: (context, index) {
                          final product = allProductList[index];
                          return InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => DetailProduct(product: product),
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
                                          product['images']?.toString() ?? '',
                                          fit: BoxFit.contain, // Keep full image visible
                                          width: double.infinity,
                                          errorBuilder: (context, error, stackTrace) {
                                            return const Center(
                                                child: Icon(Icons.broken_image,
                                                    size: 50));
                                          },
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 8),

                                    // Title (Name)
                                    Text(
                                      product['name']?.toString() ?? 'No Name',
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),

                                    const SizedBox(height: 4),

                                    // Price
                                    Text(
                                      'Rp ${product['price']?.toString() ?? '0'}',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: Colors.green,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),

                                    const SizedBox(height: 6),

                                    // Rating (Static for now as API might not have it)
                                    Row(
                                      children: List.generate(
                                        5,
                                        (star) => Icon(
                                          Icons.star,
                                          size: 14,
                                          color: Colors.amber,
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
