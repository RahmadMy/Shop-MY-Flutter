import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:shopmy/GridDress.dart';
import 'package:shopmy/GridElectronic.dart';
import 'package:shopmy/GridSepatuCewek.dart';
import 'package:shopmy/GridSepatuCowok.dart';
import 'package:shopmy/GridTshirt.dart';
import 'package:shopmy/DetailProduct.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextEditingController searchProduct = TextEditingController();
  PageController bannerController = PageController();
  Timer? bannerTimer;
  int indexBanner = 0;
  List<Map<String, dynamic>> allProductList = []; 
  bool isLoading = true;
  String errorMessage = "";

  @override
  void initState() {
    super.initState();
    bannerController.addListener(() {
      setState(() {
        indexBanner = bannerController.page!.round() ?? 0;
      });
    });
    bannerOnBoarding();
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
            allProductList = List<Map<String, dynamic>>.from(data);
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

  void bannerOnBoarding() {
    bannerTimer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (indexBanner < 2) {
        indexBanner++;
      } else {
        indexBanner = 0;
      }
      bannerController.animateToPage(indexBanner,
          duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
    });
  }

  @override
  Widget build(BuildContext context) {
    List<String> bannerList = [
      'lib/images/ecommerce1.png',
      'lib/images/ecommerce2.png',
      'lib/images/ecommerce3.png'
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "MY. Online Shop",
          style: TextStyle(
              fontWeight: FontWeight.bold, color: Colors.white, fontSize: 20),
        ),
        centerTitle: true,
        backgroundColor: Colors.green.shade400,
        leading: IconButton(
          onPressed: () {},
          icon: const Icon(
            Icons.arrow_back,
            size: 22,
            color: Colors.white,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.info_rounded,
              size: 22,
              color: Colors.white,
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.shopping_cart,
              size: 22,
              color: Colors.white,
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 16),
        child: SingleChildScrollView(
          child: Column(
            children: <Widget>[
              TextField(
                controller: searchProduct,
                decoration: InputDecoration(
                  labelText: "Search Product",
                  labelStyle: const TextStyle(
                      fontSize: 17,
                      color: Colors.blue,
                      fontWeight: FontWeight.bold),
                  suffixIcon: const Align(
                    widthFactor: 1.0,
                    heightFactor: 1.0,
                    child: Icon(
                      Icons.filter_list,
                      color: Colors.red,
                    ),
                  ),
                  prefixIcon: const Align(
                    widthFactor: 1.0,
                    heightFactor: 1.0,
                    child: Icon(
                      Icons.search_rounded,
                      color: Colors.red,
                    ),
                  ),
                  filled: true,
                  fillColor: Colors.green.shade100,
                  border: const OutlineInputBorder(
                    borderSide: BorderSide(width: 2.0, style: BorderStyle.solid),
                    borderRadius: BorderRadius.all(
                      Radius.circular(25),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 5),
              SizedBox(
                height: 140,
                child: PageView.builder(
                  controller: bannerController,
                  itemCount: bannerList.length,
                  itemBuilder: (context, index) {
                    return Image.asset(
                      bannerList[index],
                      fit: BoxFit.cover,
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(5),
                child: SizedBox(
                  height: 100,
                  width: double.infinity,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: <Widget>[
                      Card(
                        elevation: 5,
                        child: InkWell(
                          onTap: () {
                            Navigator.of(context).pushReplacement(
                              MaterialPageRoute(
                                builder: (context) => const GridElectronic(),
                              ),
                            );
                          },
                          child: SizedBox(
                            height: 80,
                            width: 60,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Image.asset('lib/images/electronic.png',
                                    height: 35, width: 35),
                                const SizedBox(height: 6), // jarak gambar & teks
                                const Text(
                                  'Electronic',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      fontSize: 7,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Card(
                        elevation: 5,
                        child: InkWell(
                          onTap: () {
                            Navigator.of(context).pushReplacement(
                              MaterialPageRoute(
                                builder: (context) => const GridSepatuCewek(),
                              ),
                            );
                          },
                          child: SizedBox(
                            height: 80,
                            width: 60,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Image.asset('lib/images/sepatucewek.png',
                                    height: 35, width: 35),
                                const SizedBox(height: 6), // jarak gambar & teks
                                const Text(
                                  'Sepatu Cewek',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      fontSize: 7,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Card(
                        elevation: 5,
                        child: InkWell(
                          onTap: () {
                            Navigator.of(context).pushReplacement(
                              MaterialPageRoute(
                                builder: (context) => const GridSepatuCowok(),
                              ),
                            );
                          },
                          child: SizedBox(
                            height: 80,
                            width: 60,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Image.asset('lib/images/sepatucowok.png',
                                    height: 35, width: 35),
                                const SizedBox(height: 6), // jarak gambar & teks
                                const Text(
                                  'Sepatu Cowok',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      fontSize: 7,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Card(
                        elevation: 5,
                        child: InkWell(
                          onTap: () {
                            Navigator.of(context).pushReplacement(
                              MaterialPageRoute(
                                builder: (context) => const GridTshirt(),
                              ),
                            );
                          },
                          child: SizedBox(
                            height: 80,
                            width: 60,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Image.asset('lib/images/shirt.png',
                                    height: 35, width: 35),
                                const SizedBox(height: 6), // jarak gambar & teks
                                const Text(
                                  'T-Shirt',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      fontSize: 7,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Card(
                        elevation: 5,
                        child: InkWell(
                          onTap: () {
                            Navigator.of(context).pushReplacement(
                              MaterialPageRoute(
                                builder: (context) => const GridDress(),
                              ),
                            );
                          },
                          child: SizedBox(
                            height: 80,
                            width: 60,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Image.asset('lib/images/dress.png',
                                    height: 35, width: 35),
                                const SizedBox(height: 6), // jarak gambar & teks
                                const Text(
                                  'Dress',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      fontSize: 7,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(5),
                child: Column(
                  children: <Widget>[
                    const Text(
                      'Our Product List',
                      style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          color: Colors.black),
                    ),
                    const SizedBox(height: 5),
                    if (isLoading)
                      const Center(child: CircularProgressIndicator())
                    else if (errorMessage.isNotEmpty)
                      Center(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            "Error: $errorMessage",
                            style: const TextStyle(color: Colors.red),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      )
                    else if (allProductList.isEmpty) ...[
                      const Center(
                        child: Text("Product Not Found"),
                      ),
                    ] else ...[
                      GridView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                childAspectRatio: 0.8,
                                mainAxisSpacing: 5,
                                crossAxisSpacing: 5),
                        itemCount: allProductList.length,
                        itemBuilder: (context, index) {
                          // CHANGE: Access Map using key string
                          final productItem = allProductList[index];
                          return GestureDetector(
                            onTap: () {
                               Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => DetailProduct(product: productItem),
                                ),
                              );
                            },
                            child: Card(
                              elevation: 2,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: ClipRRect(
                                      borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
                                      child: Image.network(
                                        productItem['images']?.toString() ?? '',
                                        width: double.infinity,
                                        fit: BoxFit.contain,
                                        errorBuilder: (context, error, stackTrace) {
                                          return const Center(child: Icon(Icons.broken_image, size: 50));
                                        },
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          productItem['name']?.toString() ?? 'No Name',
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          'Rp ${productItem['price']?.toString() ?? '0'}',
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                            fontSize: 12,
                                            color: Colors.green,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
