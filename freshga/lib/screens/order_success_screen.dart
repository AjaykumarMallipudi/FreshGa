import 'package:flutter/material.dart';

class OrderSuccessScreen extends StatelessWidget {
  final String username;
  final String userId;
  final String amount;
  final DateTime orderDate;

  const OrderSuccessScreen({
    Key? key,
    required this.username,
    required this.userId,
    required this.amount,
    required this.orderDate,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green.shade50.withOpacity(0.85),
      body: Center(
        child: Container(
          margin: EdgeInsets.all(30),
          padding: EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(36),
            boxShadow: [
              BoxShadow(
                  color: Colors.black12, blurRadius: 8, offset: Offset(0, 5)),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.check_circle_rounded, color: Colors.green, size: 64),
              SizedBox(height: 14),
              Text("Order successful",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              SizedBox(height: 7),
              Text(
                "${orderDate.day}/${orderDate.month}/${orderDate.year} at ${orderDate.hour.toString().padLeft(2, '0')}:${orderDate.minute.toString().padLeft(2, '0')}",
                style: TextStyle(color: Colors.grey[700], fontSize: 15),
              ),
              SizedBox(height: 18),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _roundedButton(
                      "View Details", Colors.green[700]!, Colors.white,
                      onPressed: () {}),
                  SizedBox(width: 7),
                  _roundedButton(
                      "Favorite Order", Colors.green.shade100, Colors.green,
                      onPressed: () {}),
                  SizedBox(width: 7),
                  _roundedButton("Reorder", Colors.green.shade100, Colors.green,
                      onPressed: () {}),
                ],
              ),
              SizedBox(height: 12),
              Container(
                margin: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                padding: EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                        child: Text(username[0]),
                        backgroundColor: Colors.green[100]),
                    SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(username,
                            style: TextStyle(fontWeight: FontWeight.bold)),
                        Text("ID: $userId",
                            style: TextStyle(
                                color: Colors.grey[600], fontSize: 13)),
                      ],
                    ),
                    Spacer(),
                    Text("₹$amount",
                        style: TextStyle(
                            fontSize: 20,
                            color: Colors.black,
                            fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              SizedBox(height: 18),
              Align(
                  alignment: Alignment.centerLeft,
                  child: Text("Ads", style: TextStyle(color: Colors.grey))),
              SizedBox(height: 7),
              SizedBox(
                height: 40,
                child: Row(
                  children: [
                    // Replace with your ad images or leave empty
                  ],
                ),
              ),
              SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context)
                      .popUntil((route) => route.isFirst); // Go to home
                },
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    padding: EdgeInsets.symmetric(vertical: 16, horizontal: 80),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(32))),
                child: Text("Done",
                    style: TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                        fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _roundedButton(String text, Color bg, Color fg,
      {required VoidCallback onPressed}) {
    return MaterialButton(
      color: bg,
      minWidth: 0,
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      onPressed: onPressed,
      child:
          Text(text, style: TextStyle(color: fg, fontWeight: FontWeight.bold)),
    );
  }
}
