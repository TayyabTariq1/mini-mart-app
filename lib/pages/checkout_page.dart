import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/cart_data.dart';

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  final addressController = TextEditingController();
  final cardController = TextEditingController();
  final jazzCashController = TextEditingController();
  final easyPaisaController = TextEditingController();

  String selectedPayment = 'Card';
  bool isLoading = false;

  bool get isFormValid {
    if (addressController.text.trim().isEmpty) return false;

    switch (selectedPayment) {
      case 'Card':
        return cardController.text.trim().isNotEmpty;
      case 'JazzCash':
        return jazzCashController.text.trim().isNotEmpty;
      case 'EasyPaisa':
        return easyPaisaController.text.trim().isNotEmpty;
      case 'Cash on Delivery':
        return true;
      default:
        return false;
    }
  }

  Future<void> saveOrder(double totalPrice) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    await FirebaseFirestore.instance.collection('orders').add({
      'userId': user.uid,
      'address': addressController.text.trim(),
      'paymentMethod': selectedPayment,
      'paymentDetail': selectedPayment == 'Card'
          ? cardController.text.trim()
          : selectedPayment == 'JazzCash'
              ? jazzCashController.text.trim()
              : selectedPayment == 'EasyPaisa'
                  ? easyPaisaController.text.trim()
                  : 'COD',
      'totalPrice': totalPrice,
      'items': globalCart
          .map((p) => {
                'name': p.name,
                'price': p.price,
                'quantity': p.quantity,
              })
          .toList(),
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  @override
  void dispose() {
    addressController.dispose();
    cardController.dispose();
    jazzCashController.dispose();
    easyPaisaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double totalPrice = 0;
    for (var p in globalCart) {
      totalPrice += p.price * p.quantity;
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Checkout'),
        backgroundColor: Colors.green,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Delivery Address',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: addressController,
              onChanged: (_) => setState(() {}),
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Enter delivery address',
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              'Items',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: globalCart.length,
              itemBuilder: (context, index) {
                final p = globalCart[index];
                return ListTile(
                  title: Text(p.name),
                  subtitle: Text('Rs. ${p.price} x ${p.quantity}'),
                  trailing: Text(
                    'Rs. ${(p.price * p.quantity).toStringAsFixed(2)}',
                  ),
                );
              },
            ),

            const SizedBox(height: 20),

            const Text(
              'Payment Method',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            /// ✅ MODERN RADIO GROUP (NO DEPRECATED WARNING)
            RadioGroup<String>(
              groupValue: selectedPayment,
              onChanged: (value) {
                setState(() {
                  selectedPayment = value!;
                });
              },
              child: Column(
                children: [
                  const RadioListTile(
                    title: Text('Card'),
                    value: 'Card',
                  ),
                  if (selectedPayment == 'Card')
                    TextField(
                      controller: cardController,
                      onChanged: (_) => setState(() {}),
                      decoration:
                          const InputDecoration(hintText: 'Enter Card Number'),
                    ),

                  const RadioListTile(
                    title: Text('JazzCash'),
                    value: 'JazzCash',
                  ),
                  if (selectedPayment == 'JazzCash')
                    TextField(
                      controller: jazzCashController,
                      onChanged: (_) => setState(() {}),
                      decoration: const InputDecoration(
                        hintText: 'Enter JazzCash Number',
                      ),
                    ),

                  const RadioListTile(
                    title: Text('EasyPaisa'),
                    value: 'EasyPaisa',
                  ),
                  if (selectedPayment == 'EasyPaisa')
                    TextField(
                      controller: easyPaisaController,
                      onChanged: (_) => setState(() {}),
                      decoration: const InputDecoration(
                        hintText: 'Enter EasyPaisa Number',
                      ),
                    ),

                  const RadioListTile(
                    title: Text('Cash on Delivery'),
                    value: 'Cash on Delivery',
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Total: Rs. ${totalPrice.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        isFormValid ? Colors.green : Colors.grey,
                  ),
                  onPressed: isFormValid && !isLoading
                      ? () async {
                          setState(() => isLoading = true);

                          final navigator =
                              Navigator.of(context); // ✅ SAFE

                          await saveOrder(totalPrice);

                          if (!mounted) return;

                          globalCart.clear();
                          navigator.pushNamed('/orderConfirmed');

                          setState(() => isLoading = false);
                        }
                      : null,
                  child: isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text('Submit Order'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
