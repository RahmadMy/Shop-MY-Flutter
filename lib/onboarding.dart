import 'package:flutter/material.dart';
import 'package:shopmy/homepage.dart';

class OnBoardingPage extends StatefulWidget {
  const OnBoardingPage({super.key});

  @override
  State<OnBoardingPage> createState() => _OnBoardingPageState();
}

class _OnBoardingPageState extends State<OnBoardingPage> {
  PageController page = PageController();
  int indexPage = 0;

  List<Map<String, String>> onBoardData = [
    {
      "title": "Alat Elekronik",
      "subtitle":
          "Tersedia beragam elektronik yang dapat membantu anda dalam kehidupan sehari-hari",
      "image":
          "https://media.dekoruma.com/article/2019/09/23230000/pulverit-it.jpg?fit=300%2C188&ssl=1"
    },
    {
      "title": "Baju Kemeja Pria",
      "subtitle": "Rekomendasi Baju Pria keren dan modis 2025",
      "image":
          "https://cardinal.co.id/cdn/shop/files/EAKAO00009P-01A-1.jpg?v=1756351693"
    },
    {
      "title": "Baju Wanita",
      "subtitle": "Rekomendasi Baju Wanita lucu dan modis 2025",
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTgc4xuUSsC2oaJcTandEEogrNsQU2wU7hSyA&s"
    },
    {
      "title": "Sepatu Cowok",
      "subtitle": "Rekomendasi Sepatu cowok keren dan kekinian 2025",
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSKocHmEqasZMwtqAohhxmjsasRXJIfkix5Ew&s"
    },
    {
      "title": "Sepatu Cewek",
      "subtitle": "Rekomendasi Sepatu cewek lucu dan kekinian 2025",
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSjDPMOv8hgoTrCx3fr-5XXi9eLtBxHzC6a5g&s"
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(children: <Widget>[
        Expanded(
          child: PageView.builder(
            controller: page,
            itemCount: onBoardData.length,
            onPageChanged: (index) {
              setState(() {
                indexPage = index;
              });
            },
            itemBuilder: (context, index) {
              return OnBoardLayout(
                title: onBoardData[index]["title"]!,
                subtitle: onBoardData[index]["subtitle"]!,
                image: onBoardData[index]["image"]!,
              );
            },
          ),
        ),
        Padding(
          padding: EdgeInsets.all(20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              indexPage == onBoardData.length - 1
                  ? TextButton(
                      onPressed: () {
                        Navigator.of(context).pushReplacement(MaterialPageRoute(
                          builder: (context) => const HomePage(),
                        ));
                      },
                      child: const Text("Get Started"))
                  : const Text(""),
              Row(
                children: List.generate(
                  onBoardData.length,
                  (index) => Container(
                    margin: EdgeInsets.symmetric(horizontal: 5),
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: indexPage == index
                            ? Colors.black45
                            : Colors.blueAccent),
                  ),
                ),
              ),
              IconButton(
                onPressed: () {
                  if (indexPage == onBoardData.length - 1) {
                    // Jika halaman terakhir → ke Home
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(
                        builder: (context) => const HomePage(),
                      ),
                    );
                  } else {
                    // Jika belum terakhir → lanjut halaman
                    page.nextPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  }
                },
                icon: const Icon(Icons.arrow_forward),
              ),
            ],
          ),
        )
      ]),
    );
  }
}

class OnBoardLayout extends StatelessWidget {
  const OnBoardLayout(
      {super.key,
      required this.title,
      required this.subtitle,
      required this.image});

  final String title;
  final String subtitle;
  final String image;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        Image.network(
          image,
          height: 350,
          width: 300,
        ),
        const SizedBox(
          height: 10,
        ),
        Text(
          title,
          style: const TextStyle(
              fontSize: 25, fontWeight: FontWeight.bold, color: Colors.black),
        ),
        const SizedBox(
          height: 5,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            subtitle,
            style: const TextStyle(
                fontSize: 15, fontWeight: FontWeight.bold, color: Colors.grey),
          ),
        ),
      ],
    );
  }
}
