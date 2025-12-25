import 'package:flutter/material.dart';
import '../models/product.dart';
import 'product_details_page.dart';

class CategoriesPage extends StatefulWidget {
  const CategoriesPage({super.key});

  @override
  State<CategoriesPage> createState() => _CategoriesPageState();
}

class _CategoriesPageState extends State<CategoriesPage> {
  String searchQuery = "";

  // ⭐ Using your HOME PAGE categories & images
  final List<Map<String, dynamic>> allItems = [
    {"name": "Women's Dress", "image": "assets/images/womendress.png"},
    {"name": "Men's Shoes", "image": "assets/images/shoes.png"},
    {"name": "Makeup Kit", "image": "assets/images/makeup.png"},
    {"name": "Smart Watch", "image": "assets/images/smartwatch.png"},
    {"name": "Kids Toy", "image": "assets/images/toy.png"},

    {"name": "Men's T-Shirt", "image": "assets/images/mens_tshirt.png"},
    {"name": "Men's Watch", "image": "assets/images/mens_watch.png"},
    {"name": "Men's Jeans", "image": "assets/images/mens_jeans.png"},
    {"name": "Men's Jacket", "image": "assets/images/mens_jacket.png"},
    {"name": "Men's Belt", "image": "assets/images/mens_belt.png"},

    {"name": "Kids Shirt", "image": "assets/images/kids_shirt.png"},
    {"name": "Kids Shorts", "image": "assets/images/kids_shorts.png"},
    {"name": "Kids Cap", "image": "assets/images/kids_cap.png"},
    {"name": "Kids Shoes", "image": "assets/images/kids_shoes.png"},

    {"name": "Women's Bag", "image": "assets/images/handbag.png"},
    {"name": "Women's Shoes", "image": "assets/images/women_shoes.png"},
    {"name": "Women's Watch", "image": "assets/images/women_watch.png"},
    {"name": "Women's Jewelry", "image": "assets/images/women_jewelry.png"},
    {"name": "Women's Hat", "image": "assets/images/women_hat.png"},

    {"name": "Lipstick", "image": "assets/images/lipstick.png"},
    {"name": "Perfume", "image": "assets/images/perfume.png"},
    {"name": "Nail Polish", "image": "assets/images/nail_polish.png"},
    {"name": "Face Cream", "image": "assets/images/face_cream.png"},
    {"name": "Hair Oil", "image": "assets/images/hair_oil.png"},

    {"name": "Puzzle", "image": "assets/images/puzzle.png"},
    {"name": "Action Figure", "image": "assets/images/action_figure.png"},
    {"name": "Doll", "image": "assets/images/doll.png"},

    {"name": "Backpack", "image": "assets/images/backpack.png"},
    {"name": "Travel Bag", "image": "assets/images/travel_bag.png"},
    {"name": "Wallet", "image": "assets/images/wallet.png"},
    {"name": "Laptop Bag", "image": "assets/images/laptop_bag.png"},
    {"name": "Clutch", "image": "assets/images/clutch.png"},
  ];

  @override
  Widget build(BuildContext context) {
    final filteredItems = allItems.where((item) {
      return item["name"]
          .toString()
          .toLowerCase()
          .contains(searchQuery.toLowerCase());
    }).toList();

    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: Container(
          height: 42,
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: BorderRadius.circular(25),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: TextField(
            onChanged: (value) {
              setState(() {
                searchQuery = value;
              });
            },
            decoration: const InputDecoration(
              border: InputBorder.none,
              hintText: "Search categories...",
              icon: Icon(Icons.search, color: Colors.grey),
              suffixIcon: Icon(Icons.camera_alt, color: Colors.grey),
            ),
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Heading
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                border: Border.all(color: Colors.green, width: 2),
              ),
              child: const Text(
                "Shop by Category",
                style: TextStyle(
                    fontSize: 16, fontWeight: FontWeight.bold, color: Colors.green),
              ),
            ),

            const SizedBox(height: 20),

            // GRID circular icons
            Expanded(
              child: GridView.builder(
                itemCount: filteredItems.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  mainAxisSpacing: 18,
                  crossAxisSpacing: 18,
                  childAspectRatio: 0.72,
                ),
                itemBuilder: (context, index) {
                  final item = filteredItems[index];

                  final prod = Product(
                    name: item["name"],
                    category: "Category",
                    price: 999.99,
                    imageUrl: item["image"],
                  );

                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ProductDetailsPage(product: prod),
                        ),
                      );
                    },
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 32,
                          backgroundColor: Colors.grey.shade200,
                          backgroundImage: AssetImage(item["image"]),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          item["name"],
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          style: const TextStyle(
                              fontSize: 11, fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}


