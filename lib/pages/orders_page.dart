import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final userId = FirebaseAuth.instance.currentUser?.uid;

    if (userId == null) {
      return const Scaffold(
        body: Center(child: Text("User not logged in")),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Your Orders")),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('orders')
            .where('userId', isEqualTo: userId)
            .orderBy('createdAt', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text("Something went wrong: ${snapshot.error}"));
          }

          final orders = snapshot.data?.docs ?? [];

          if (orders.isEmpty) {
            return const Center(child: Text("No orders yet"));
          }

          return ListView.builder(
            itemCount: orders.length,
            itemBuilder: (context, index) {
              final order = orders[index];
              final totalPrice = order.get('totalPrice') ?? 0;
              final createdAt = order.get('createdAt') as Timestamp?;
              final items = List<Map<String, dynamic>>.from(order.get('items') ?? []);
              final formattedDate = createdAt != null
                  ? "${createdAt.toDate().day}-${createdAt.toDate().month}-${createdAt.toDate().year}"
                  : "Unknown date";

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ExpansionTile(
                  title: Text("Order #${order.id}"),
                  subtitle: Text("Total: Rs. $totalPrice\nDate: $formattedDate"),
                  children: items.map((item) {
                    final name = item['name'] ?? "Unknown";
                    final quantity = item['quantity'] ?? 0;
                    final price = item['price'] ?? 0;
                    return ListTile(
                      title: Text(name),
                      subtitle: Text("Quantity: $quantity"),
                      trailing: Text("Rs. $price"),
                    );
                  }).toList(),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
