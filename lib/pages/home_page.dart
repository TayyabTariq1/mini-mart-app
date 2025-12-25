  import 'package:flutter/material.dart';
  import 'package:firebase_auth/firebase_auth.dart';
  import '../models/product.dart';
  import '../widgets/product_search_delegate.dart';
  import 'product_details_page.dart';
  import 'package:image_picker/image_picker.dart';
  import 'dart:io';
  import 'image_preview_page.dart';
  import 'package:flutter/gestures.dart';

  class HomePage extends StatefulWidget {
    const HomePage({super.key});

    @override
    State<HomePage> createState() => _HomePageState();
  }

  class _HomePageState extends State<HomePage> {
    final ImagePicker picker = ImagePicker();
    bool showSafetyInfo = false;

    int bottomIndex = 0; // ⭐ NEW BOTTOM BAR INDEX

    final List<String> categories = [
      "All",
      "Home",
      "Men",
      "Kids",
      "Women",
      "Beauty",
      "Toy",
      "Bags",
    ];

    int selectedIndex = 0;

    final List<Product> products = [
      Product(name: "Women's Dress", category: "Home", price: 949.99, imageUrl: "assets/images/womendress.png"),
      Product(name: "Men's Shoes", category: "Home", price: 919.99, imageUrl: "assets/images/shoes.png"),
      Product(name: "Makeup Kit", category: "Home", price: 912.99, imageUrl: "assets/images/makeup.png"),
      Product(name: "Smart Watch", category: "Home", price: 7819.99, imageUrl: "assets/images/smartwatch.png"),
      Product(name: "Kids Toy", category: "Home", price: 815.99, imageUrl: "assets/images/toy.png"),
      
      Product(name: "Men's Shoes", category: "Men", price: 919.99, imageUrl: "assets/images/shoes.png"),
      Product(name: "Men's T-Shirt", category: "Men", price: 914.99, imageUrl: "assets/images/mens_tshirt.png"),
      Product(name: "Men's Watch", category: "Men", price: 959.99, imageUrl: "assets/images/mens_watch.png"),
      Product(name: "Men's Jeans", category: "Men", price: 929.99, imageUrl: "assets/images/mens_jeans.png"),
      Product(name: "Men's Jacket", category: "Men", price: 949.99, imageUrl: "assets/images/mens_jacket.png"),
      Product(name: "Men's Belt", category: "Men", price: 99.99, imageUrl: "assets/images/mens_belt.png"),

      Product(name: "Kids Toy", category: "Kids", price: 815.99, imageUrl: "assets/images/toy.png"),
      Product(name: "Kids Shirt", category: "Kids", price: 912.99, imageUrl: "assets/images/kids_shirt.png"),
      Product(name: "Kids Shorts", category: "Kids", price: 910.99, imageUrl: "assets/images/kids_shorts.png"),
      Product(name: "Kids Cap", category: "Kids", price: 95.99, imageUrl: "assets/images/kids_cap.png"),
      Product(name: "Kids Shoes", category: "Kids", price: 914.99, imageUrl: "assets/images/kids_shoes.png"),

      Product(name: "Women's Dress", category: "Women", price: 929.99, imageUrl: "assets/images/dress.png"),
      Product(name: "Women's Bag", category: "Women", price: 939.99, imageUrl: "assets/images/handbag.png"),
      Product(name: "Women's Shoes", category: "Women", price: 294.99, imageUrl: "assets/images/women_shoes.png"),
      Product(name: "Women's Watch", category: "Women", price: 959.99, imageUrl: "assets/images/women_watch.png"),
      Product(name: "Women's Jewelry", category: "Women", price: 919.99, imageUrl: "assets/images/women_jewelry.png"),
      Product(name: "Women's Hat", category: "Women", price: 912.99, imageUrl: "assets/images/women_hat.png"),

      Product(name: "Makeup Kit", category: "Beauty", price: 914.99, imageUrl: "assets/images/makeup.png"),
      Product(name: "Lipstick", category: "Beauty", price: 99.99, imageUrl: "assets/images/lipstick.png"),
      Product(name: "Perfume", category: "Beauty", price: 929.99, imageUrl: "assets/images/perfume.png"),
      Product(name: "Nail Polish", category: "Beauty", price: 95.99, imageUrl: "assets/images/nail_polish.png"),
      Product(name: "Face Cream", category: "Beauty", price: 912.99, imageUrl: "assets/images/face_cream.png"),
      Product(name: "Hair Oil", category: "Beauty", price: 97.99, imageUrl: "assets/images/hair_oil.png"),

      Product(name: "Kids Toy", category: "Toy", price: 99.99, imageUrl: "assets/images/kids_toy.png"),
      Product(name: "Puzzle", category: "Toy", price: 914.99, imageUrl: "assets/images/puzzle.png"),
      Product(name: "Action Figure", category: "Toy", price: 919.99, imageUrl: "assets/images/action_figure.png"),
      Product(name: "Doll", category: "Toy", price: 914.99, imageUrl: "assets/images/doll.png"),

      Product(name: "Backpack", category: "Bags", price: 929.99, imageUrl: "assets/images/backpack.png"),
      Product(name: "Travel Bag", category: "Bags", price: 949.99, imageUrl: "assets/images/travel_bag.png"),
      Product(name: "Wallet", category: "Bags", price: 914.99, imageUrl: "assets/images/wallet.png"),
      Product(name: "Laptop Bag", category: "Bags", price: 959.99, imageUrl: "assets/images/laptop_bag.png"),
      Product(name: "Clutch", category: "Bags", price: 919.99, imageUrl: "assets/images/clutch.png"),
    ];

    Future<void> openCamera() async {
      final XFile? pickedFile =
          await picker.pickImage(source: ImageSource.camera);

      if (pickedFile != null) {
        if (!mounted) return;
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => ImagePreviewPage(image: File(pickedFile.path)),
          ),
        );
      }
    }

    List<Product> get filteredProducts {
      if (selectedIndex == 0) return products;
      String category = categories[selectedIndex];
      return products.where((p) => p.category == category).toList();
    }

    @override
    Widget build(BuildContext context) {
      return Scaffold(

        appBar: AppBar(
          title: const Text("Mini Mart"),
          actions: [
            ElevatedButton(
    onPressed: () async {
      await FirebaseAuth.instance.signOut();
      // 🔥 AuthGate automatically LoginPage pe le jayega
    },
    child: const Text("Logout"),
  ),
            IconButton(
              icon: const Icon(Icons.search),
              onPressed: () {
                showSearch(
                  context: context,
                  delegate: SimpleProductSearch(products),
                );
              },
            ),
            IconButton(
              icon: const Icon(Icons.camera_alt),
              onPressed: openCamera,
            ),
          ],
        ),

        body: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.green.shade600,
                borderRadius: BorderRadius.circular(6),
              ),
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Why choose Mini Mart?",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  GestureDetector(
                    onTap: () {
                      setState(() {
                        showSafetyInfo = !showSafetyInfo;
                      });
                    },
                    child: Row(
                      children: const [
                        Icon(Icons.verified, color: Colors.white, size: 18),
                        SizedBox(width: 4),
                        Text(
                          "Safe payments",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            if (showSafetyInfo)
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 12),
                child: const Text(
                  "Mini Mart offers encrypted and secure payment processing. "
                  "Your financial information is always protected.",
                  style: TextStyle(fontSize: 14),
                ),
              ),

            const SizedBox(height: 10),

            ScrollConfiguration(
              behavior: ScrollConfiguration.of(context).copyWith(
                dragDevices: {
                  PointerDeviceKind.touch,
                  PointerDeviceKind.mouse,
                  PointerDeviceKind.trackpad,
                },
              ),
              child: SizedBox(
                height: 55,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    final isSelected = index == selectedIndex;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedIndex = index;
                        });
                      },
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: isSelected ? Colors.black : Colors.grey.shade200,
                        ),
                        child: Center(
                          child: Text(
                            categories[index],
                            style: TextStyle(
                              color: isSelected ? Colors.white : Colors.black,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),

            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(4),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 4,
                  crossAxisSpacing: 4,
                  childAspectRatio: 0.68,
                ),
                itemCount: filteredProducts.length,
                itemBuilder: (_, i) => GestureDetector(
                  onTap: () {
                    // ✅ UPDATED NAVIGATION WITH IMAGE, TITLE & PRICE
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ProductDetailsPage(product: filteredProducts[i]),
                      ),
                    );
                  },
                  child: Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    elevation: 2,
                    margin: EdgeInsets.zero,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(4.0),
                            child: ClipRRect(
                              borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
                              child: Image.asset(
                                filteredProducts[i].imageUrl,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                filteredProducts[i].name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold, 
                                  fontSize: 13
                                ),
                              ),
                              Text(
                                "\$${filteredProducts[i].price}",
                                style: const TextStyle(
                                  color: Colors.grey, 
                                  fontSize: 11
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    }
  }
