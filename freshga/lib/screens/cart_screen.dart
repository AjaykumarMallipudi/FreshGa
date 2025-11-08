import 'package:flutter/material.dart';
import 'checkout_screen.dart'; // <-- Import your checkout screen

class CartScreen extends StatefulWidget {
  final List<Map<String, dynamic>> cartItems;

  const CartScreen({required this.cartItems, Key? key}) : super(key: key);

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  late List<Map<String, dynamic>> cartItems;

  @override
  void initState() {
    super.initState();
    cartItems = List<Map<String, dynamic>>.from(widget.cartItems);
  }

  double getTotalAmountDecimal() {
    double total = 0;
    for (var item in cartItems) {
      total += (double.parse(item['price'].toString().replaceAll('\$', '')) *
          (item['qty'] as int));
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.only(top: 18, left: 18, right: 18, bottom: 12),
          children: [
            Row(
              children: [
                IconButton(
                  icon: Icon(Icons.arrow_back, color: Colors.black87),
                  onPressed: () => Navigator.pop(context),
                ),
                Spacer(),
                Text("My Cart",
                    style:
                        TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                Spacer(flex: 2),
                Icon(Icons.more_vert, color: Colors.black54),
              ],
            ),
            SizedBox(height: 8),
            ...cartItems.map((item) => cartItemTile(item)).toList(),
            SizedBox(height: 10),
            // Promo code bar
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 38,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text("Apply a promo code",
                          style: TextStyle(color: Colors.grey[700])),
                    ),
                  ),
                ),
                SizedBox(width: 11),
                Container(
                  height: 38,
                  width: 60,
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Center(
                    child: Text("Apply",
                        style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                )
              ],
            ),
            SizedBox(height: 18),
            // Price breakdown
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Subtotal:",
                    style: TextStyle(color: Colors.grey[700], fontSize: 16)),
                Text("\$${getTotalAmountDecimal().toStringAsFixed(2)}",
                    style: TextStyle(color: Colors.black87, fontSize: 16)),
              ],
            ),
            SizedBox(height: 7),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Delivery Fee:",
                    style: TextStyle(color: Colors.grey[700], fontSize: 16)),
                Text("\$0",
                    style: TextStyle(color: Colors.green, fontSize: 16)),
              ],
            ),
            SizedBox(height: 5),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Total Amount:",
                    style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 18)),
                Text("\$${getTotalAmountDecimal().toStringAsFixed(2)}",
                    style: TextStyle(
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                        fontSize: 19)),
              ],
            ),
            SizedBox(height: 18),
            // Checkout button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2),
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => CheckoutScreen(cartItems: cartItems)),
                  );
                },
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 17),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(32)),
                ),
                child: Text("Checkout",
                    style: TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                        fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget cartItemTile(Map<String, dynamic> item) {
    return Stack(
      children: [
        Card(
          margin: EdgeInsets.only(bottom: 13, top: 7),
          elevation: 1,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
            child: Row(
              children: [
                Image.asset(item['img'], height: 48),
                SizedBox(width: 17),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item['name'],
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold)),
                      Text(item['desc'],
                          style:
                              TextStyle(color: Colors.grey[700], fontSize: 12)),
                      SizedBox(height: 8),
                      Text(item['price'],
                          style: TextStyle(
                              fontSize: 15, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
                Row(
                  children: [
                    IconButton(
                      icon: Icon(Icons.remove, color: Colors.green),
                      onPressed: () {
                        setState(() {
                          if (item['qty'] > 1) item['qty']--;
                        });
                      },
                    ),
                    Text(item['qty'].toString(),
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16)),
                    IconButton(
                      icon: Icon(Icons.add, color: Colors.green),
                      onPressed: () {
                        setState(() {
                          item['qty']++;
                        });
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        // Delete button (slidable effect optional)
        if (item['qty'] <= 0)
          Positioned(
            right: 10,
            top: 19,
            child: GestureDetector(
              onTap: () {
                setState(() {
                  cartItems.remove(item);
                });
              },
              child: Container(
                width: 42,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Icon(Icons.delete, color: Colors.white, size: 26),
              ),
            ),
          ),
      ],
    );
  }
}
