import 'package:flutter/material.dart';
import 'order_success_screen.dart'; // Import your order success screen here

class CheckoutScreen extends StatefulWidget {
  final List<Map<String, dynamic>> cartItems;

  CheckoutScreen({required this.cartItems, Key? key}) : super(key: key);

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  String deliveryDate = "Wednesday 16, July";
  String slot = "Morning 5-8 AM";
  String addressUser = "John Doe";
  String addressPhone = "+1 (201) 121-0122";
  String addressDetails = "767 5th Ave\nApartment #20\nNew York, NY 10153\nUSA";

  void showSlotPicker() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: EdgeInsets.all(20),
        child: Wrap(
          children: [
            ListTile(
              leading: Icon(Icons.wb_sunny, color: Colors.orange),
              title: Text('Morning 5-8 AM',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              onTap: () {
                setState(() {
                  slot = "Morning 5-8 AM";
                });
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: Icon(Icons.nightlight_round, color: Colors.indigo),
              title: Text('Evening 5-8 PM',
                  style: TextStyle(fontWeight: FontWeight.bold)),
              onTap: () {
                setState(() {
                  slot = "Evening 5-8 PM";
                });
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget buildStepBar() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          stepCircle(true),
          stepDivider(),
          stepCircle(true),
          stepDivider(),
          stepCircle(false),
        ],
      ),
    );
  }

  Widget stepCircle(bool active) => Container(
        width: 22,
        height: 22,
        decoration: BoxDecoration(
          color: active ? Colors.green : Colors.transparent,
          border: Border.all(color: Colors.green, width: 2),
          borderRadius: BorderRadius.circular(12),
        ),
        child: active ? Icon(Icons.check, size: 15, color: Colors.white) : null,
      );

  Widget stepDivider() => Container(
        width: 26,
        height: 3,
        color: Colors.green.withOpacity(0.7),
      );

  Widget buildCartItem(Map<String, dynamic> item) {
    return Card(
      elevation: 0,
      margin: EdgeInsets.symmetric(vertical: 5),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13)),
      child: Padding(
        padding: EdgeInsets.all(11),
        child: Row(
          children: [
            Image.asset(item['img'], height: 54, width: 54),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item['name'],
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                  Text(item['desc'],
                      style: TextStyle(color: Colors.grey[700], fontSize: 12)),
                  SizedBox(height: 7),
                  Text(item['price'],
                      style: TextStyle(
                          color: Colors.green, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            SizedBox(width: 7),
            IconButton(
              icon: Icon(Icons.remove_circle, color: Colors.green[600]),
              onPressed: () {
                setState(() {
                  if (item['qty'] > 1) item['qty']--;
                });
              },
            ),
            Text('${item['qty']}',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
            IconButton(
              icon: Icon(Icons.add_circle, color: Colors.green[600]),
              onPressed: () {
                setState(() {
                  item['qty']++;
                });
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    double totalAmount = widget.cartItems.fold<double>(
      0,
      (sum, item) =>
          sum +
          (double.parse(item['price'].toString().replaceAll('\$', '')) *
              (item['qty'] as int)),
    );

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          children: [
            Text("Checkout",
                textAlign: TextAlign.center,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22)),
            SizedBox(height: 3),
            buildStepBar(),
            Row(
              children: [
                Text("Delivery $deliveryDate",
                    style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                Spacer(),
                InkWell(
                  onTap: showSlotPicker,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 13, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.green[50],
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.green, width: 1),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.access_time, color: Colors.green, size: 16),
                        SizedBox(width: 5),
                        Text(slot,
                            style: TextStyle(
                                color: Colors.green,
                                fontWeight: FontWeight.w500)),
                        SizedBox(width: 2),
                        Icon(Icons.expand_more, size: 16, color: Colors.green),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 3),
            Text("${widget.cartItems.length} products",
                style: TextStyle(
                    color: Colors.grey[500], fontWeight: FontWeight.w500)),
            SizedBox(height: 14),
            ...widget.cartItems.map((item) => buildCartItem(item)).toList(),
            SizedBox(height: 16),
            Row(
              children: [
                Text("Delivery $deliveryDate",
                    style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[900],
                        fontWeight: FontWeight.w600)),
                Spacer(),
                Icon(Icons.chevron_right, color: Colors.grey[700]),
              ],
            ),
            SizedBox(height: 13),
            Text(addressUser, style: TextStyle(fontWeight: FontWeight.bold)),
            Text(addressPhone,
                style: TextStyle(
                    color: Colors.black87, fontWeight: FontWeight.w400)),
            SizedBox(height: 4),
            Text(addressDetails, style: TextStyle(color: Colors.grey[700])),
            SizedBox(height: 26),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => OrderSuccessScreen(
                      username: addressUser,
                      userId: "FG-2024-9876",
                      amount: totalAmount.toStringAsFixed(2),
                      orderDate: DateTime.now(),
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  padding: EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(28))),
              child: Text("Order",
                  style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}
