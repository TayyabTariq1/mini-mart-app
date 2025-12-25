import 'package:flutter/material.dart';
import '../models/product.dart';
import '../models/cart_data.dart'; // Global cart
import 'cart_page.dart';

class ProductDetailsPage extends StatefulWidget {
  final Product product;
  const ProductDetailsPage({super.key, required this.product});

  @override
  State<ProductDetailsPage> createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends State<ProductDetailsPage> {
  int quantity = 1;

  void addOrUpdateCart() {
    bool exists = false;
    for (var p in globalCart) {
      if (p.name == widget.product.name) {
        p.quantity = quantity; // Update quantity
        exists = true;
        break;
      }
    }
    if (!exists) {
      globalCart.add(Product(
        name: widget.product.name,
        category: widget.product.category,
        price: widget.product.price,
        imageUrl: widget.product.imageUrl,
        quantity: quantity,
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.product.name), backgroundColor: Colors.green),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(
              widget.product.imageUrl,
              height: MediaQuery.of(context).size.height * 0.45,
              fit: BoxFit.contain,
            ),
            Padding(
              padding: const EdgeInsets.all(15),
              child: Text(widget.product.name,
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Text("Rs. ${widget.product.price}",
                  style: const TextStyle(fontSize: 22, color: Colors.green)),
            ),
            Padding(
              padding: const EdgeInsets.all(15),
              child: const Text(
                "This is a sample product description. Maximum 2 lines displayed.",
                maxLines: 2,
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                children: [
                  const Text("Qty", style: TextStyle(fontSize: 18)),
                  const SizedBox(width: 20),
                  GestureDetector(
                    onTap: () { if (quantity > 1) setState(() => quantity--); },
                    child: Container(
                      width: 35, height: 35,
                      decoration: BoxDecoration(border: Border.all(color: Colors.green)),
                      child: const Icon(Icons.remove, color: Colors.green),
                    ),
                  ),
                  const SizedBox(width: 15),
                  Text(quantity.toString(), style: const TextStyle(fontSize: 20)),
                  const SizedBox(width: 15),
                  GestureDetector(
                    onTap: () { setState(() => quantity++); },
                    child: Container(
                      width: 35, height: 35,
                      decoration: BoxDecoration(border: Border.all(color: Colors.green)),
                      child: const Icon(Icons.add, color: Colors.green),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Buttons
            Padding(
              padding: const EdgeInsets.all(15),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                      onPressed: () {
                        addOrUpdateCart();
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Product added to cart')),
                        );
                        setState(() {}); // Refresh page
                      },
                      child: const Text("Add to Cart",
                          style: TextStyle(color: Colors.white, fontSize: 18)),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                      onPressed: () {
                        addOrUpdateCart();
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const CartPage()),
                        );
                      },
                      child: const Text("Go to Cart",
                          style: TextStyle(color: Colors.white, fontSize: 18)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}



