import 'dart:async';
import 'package:flutter/material.dart';
import 'package:freshga/screens/cart_screen.dart';

List<Map<String, dynamic>> cartItems = [
  {
    'img': 'assets/img/apple.png',
    'name': 'Fresh Organic Apple',
    'desc': 'Organic Apples – crunchy, tasty.',
    'price': '\$5.50',
    'qty': 1,
  },
  {
    'img': 'assets/img/banana.png',
    'name': 'Crisp Natural Pear',
    'desc': 'Organic Apples – crunchy, tasty.',
    'price': '\$5.50',
    'qty': 1,
  },
];

class ProductDetailScreen extends StatefulWidget {
  final String name;
  final String price;
  final String imagePath;
  final String detail;

  ProductDetailScreen({
    required this.name,
    required this.price,
    required this.imagePath,
    required this.detail,
  });

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen>
    with SingleTickerProviderStateMixin {
  int quantity = 1;
  bool showCartButton = false;
  late AnimationController _controller;
  late Animation<Offset> _slideAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 350),
      vsync: this,
    );
    _slideAnim = Tween<Offset>(
      begin: Offset(0, 1),
      end: Offset(0, 0),
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
  }

  void showAnimatedCartButton() {
    setState(() {
      showCartButton = true;
    });
    _controller.forward();
    Future.delayed(Duration(seconds: 3), () {
      if (mounted) {
        _controller.reverse().then((value) {
          if (mounted) {
            setState(() {
              showCartButton = false;
            });
          }
        });
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget buildSuggestions() => Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Image.asset('assets/img/apple.png', height: 34),
          SizedBox(width: 14),
          Image.asset('assets/img/apple.png', height: 34),
          SizedBox(width: 14),
          Image.asset('assets/img/banana.png', height: 34),
        ],
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          SafeArea(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                // Big image
                Padding(
                  padding: EdgeInsets.only(top: 30, bottom: 8),
                  child: Center(
                    child: Image.asset(widget.imagePath,
                        height: 170, fit: BoxFit.contain),
                  ),
                ),
                // Name + Favorite + Price Row
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              widget.name,
                              style: TextStyle(
                                fontSize: 23,
                                color: Colors.black87,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.2,
                              ),
                            ),
                          ),
                          Icon(Icons.local_florist,
                              color: Colors.green, size: 18),
                          SizedBox(width: 3),
                          Text('4.9', style: TextStyle(color: Colors.black54)),
                          SizedBox(width: 18),
                          Text(widget.price,
                              style: TextStyle(
                                  fontSize: 24,
                                  color: Colors.green[700],
                                  fontWeight: FontWeight.bold)),
                        ],
                      ),
                      SizedBox(height: 8),

                      // Quantity bar
                      Row(
                        children: [
                          IconButton(
                            onPressed: () {
                              if (quantity > 1) setState(() => quantity--);
                            },
                            icon: Icon(Icons.remove_circle_outline,
                                color: Colors.green, size: 26),
                          ),
                          Text('$quantity',
                              style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.green.shade800,
                                  fontWeight: FontWeight.bold)),
                          IconButton(
                            onPressed: () {
                              setState(() => quantity++);
                            },
                            icon: Icon(Icons.add_circle_outline,
                                color: Colors.green, size: 26),
                          ),
                          Spacer(),
                          // Optional: Add kg/unit selector here
                        ],
                      ),

                      SizedBox(height: 12),

                      // Product Detail
                      Text('Product Detail',
                          style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Colors.green)),
                      SizedBox(height: 4),
                      Text(
                        widget.detail,
                        style: TextStyle(color: Colors.grey[700], fontSize: 13),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Row(
                        children: [
                          Text(
                            'Read more',
                            style: TextStyle(
                                color: Colors.green,
                                fontSize: 13,
                                fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                      SizedBox(height: 14),

                      // Suggestions
                      Text('Other items you might like',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[900],
                            fontWeight: FontWeight.w500,
                          )),
                      SizedBox(height: 5),
                      buildSuggestions(),
                      SizedBox(height: 23),
                    ],
                  ),
                ),

                // Add To Cart button (fixed at bottom visually)
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  child: ElevatedButton(
                    onPressed: showAnimatedCartButton,
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 17),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(32)),
                    ),
                    child: Text('Add to Cart',
                        style: TextStyle(
                            fontSize: 18,
                            color: Colors.white,
                            fontWeight: FontWeight.bold)),
                  ),
                ),
                SizedBox(height: 70),
              ],
            ),
          ),
          if (showCartButton)
            Positioned(
              left: 0,
              right: 0,
              bottom: 25,
              child: SlideTransition(
                position: _slideAnim,
                child: Center(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              CartScreen(cartItems: cartItems),
                        ),
                      );
                    },
                    child: Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 42, vertical: 14),
                      decoration: BoxDecoration(
                        color: Colors.green,
                        borderRadius: BorderRadius.circular(26),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.green.withOpacity(0.20),
                            blurRadius: 16,
                            offset: Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Text(
                        'View Cart',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                        ),
                      ),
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
