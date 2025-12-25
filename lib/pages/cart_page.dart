import 'package:flutter/material.dart';
import '../models/cart_data.dart'; // Global cart
import 'checkout_page.dart';
import 'product_details_page.dart';
import '../models/product.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  // Recommended products
  final List<Product> products = [
    Product(name: "Women's Dress", category: "Home", price: 949.99, imageUrl: "assets/images/womendress.png"),
    Product(name: "Men's Shoes", category: "Home", price: 919.99, imageUrl: "assets/images/shoes.png"),
    Product(name: "Makeup Kit", category: "Home", price: 912.99, imageUrl: "assets/images/makeup.png"),
    Product(name: "Smart Watch", category: "Home", price: 7819.99, imageUrl: "assets/images/smartwatch.png"),
    Product(name: "Kids Toy", category: "Home", price: 815.99, imageUrl: "assets/images/toy.png"),
    Product(name: "Men's T-Shirt", category: "Men", price: 914.99, imageUrl: "assets/images/mens_tshirt.png"),
    Product(name: "Women's Bag", category: "Women", price: 939.99, imageUrl: "assets/images/handbag.png"),
    Product(name: "Makeup Kit", category: "Beauty", price: 914.99, imageUrl: "assets/images/makeup.png"),
  ];

  @override
  Widget build(BuildContext context) {
    double totalPrice = 0;
    for (var product in globalCart) {
      totalPrice += product.price * product.quantity;
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Cart"),
        backgroundColor: Colors.green,
      ),
      body: Column(
        children: [
          // Upper half: Cart items
          Expanded(
            flex: 1,
            child: globalCart.isEmpty
                ? const Center(
                    child: Text(
                      "Your cart is empty",
                      style: TextStyle(fontSize: 18),
                    ),
                  )
                : ListView.builder(
                    itemCount: globalCart.length,
                    itemBuilder: (context, index) {
                      final product = globalCart[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        child: ListTile(
                          leading: Image.asset(product.imageUrl, width: 60, height: 60, fit: BoxFit.cover),
                          title: Text(product.name),
                          subtitle: Text(
                              "Rs. ${product.price} x ${product.quantity} = Rs. ${(product.price * product.quantity).toStringAsFixed(2)}"),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () {
                              setState(() {
                                globalCart.removeAt(index);
                              });
                            },
                          ),
                        ),
                      );
                    },
                  ),
          ),

          // Recommended Products Grid (2 columns per row)
          Expanded(
            flex: 1,
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: GridView.builder(
                itemCount: products.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, // 2 products per row
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 0.75,
                ),
                itemBuilder: (context, index) {
                  final product = products[index];
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ProductDetailsPage(product: product),
                        ),
                      );
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey.shade300),
                        color: Colors.white,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(12),
                              topRight: Radius.circular(12),
                            ),
                            child: Image.asset(
                              product.imageUrl,
                              height: 100,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  product.name,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  "Rs. ${product.price}",
                                  style: const TextStyle(
                                      color: Colors.green, fontWeight: FontWeight.bold, fontSize: 15),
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
            ),
          ),

          // Total + Checkout button
          Container(
            padding: const EdgeInsets.all(15),
            color: Colors.grey.shade200,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Total: Rs. ${totalPrice.toStringAsFixed(2)}",
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const CheckoutPage()),
                    );
                  },
                  child: const Text(
                    "Checkout",
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
