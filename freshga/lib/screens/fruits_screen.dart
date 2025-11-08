import 'package:flutter/material.dart';
import 'package:freshga/screens/product_details.dart';

class FruitsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final fruitsList = [
      {
        'name': 'Red Apples',
        'price': '\$23.88',
        'img': 'assets/img/milk.png',
        'liked': true,
        'detail':
            'Fresh red apples, loaded with vitamins and perfect for snacking.'
      },
      {
        'name': 'Snap Pea',
        'price': 'Green',
        'img': 'assets/img/milk.png',
        'liked': false,
        'detail': 'Sweet crunchy snap peas, great for salads and stir fries.'
      },
      {
        'name': 'Lettuce',
        'price': '\$38.22',
        'img': 'assets/img/milk.png',
        'liked': false,
        'detail': 'Leafy lettuce, crisp and fresh for all your salads.'
      },
      {
        'name': 'Kale',
        'price': '\$11.54',
        'img': 'assets/img/milk.png',
        'liked': true,
        'detail': 'Power-packed kale, perfect for smoothies and sauteing.'
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart), label: 'Kart'),
          BottomNavigationBarItem(icon: Icon(Icons.more_horiz), label: 'More'),
        ],
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top AppBar/Title with Back and Cart icon
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: Icon(Icons.arrow_back, color: Colors.green),
                    onPressed: () => Navigator.pop(context),
                  ),
                  Text(
                    "Fruits",
                    style: TextStyle(
                        fontSize: 24,
                        color: Colors.green,
                        fontWeight: FontWeight.bold),
                  ),
                  Icon(Icons.shopping_basket_outlined, color: Colors.green),
                ],
              ),
              SizedBox(height: 10),
              // Search box
              Container(
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(14),
                ),
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: 'Explore Healthy Fruits',
                            hintStyle: TextStyle(color: Colors.grey)),
                      ),
                    ),
                    Icon(Icons.search, color: Colors.green),
                  ],
                ),
              ),
              SizedBox(height: 16),
              Text('Our items',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
              SizedBox(height: 8),
              // Tabs (Recent, Liked, Seasonal, Exotics)
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    tabChip('Recent', selected: true),
                    tabChip('Liked'),
                    tabChip('Seasonal'),
                    tabChip('Exotics'),
                  ],
                ),
              ),
              SizedBox(height: 8),
              Text('Our Items',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
              SizedBox(height: 8),
              // Grid of fruits with navigation on tap
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                crossAxisSpacing: 10,
                mainAxisSpacing: 12,
                childAspectRatio: 1.2,
                children: List.generate(fruitsList.length, (index) {
                  final item = fruitsList[index];
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ProductDetailScreen(
                            name: item['name'] as String,
                            price: item['price'] as String,
                            imagePath: item['img'] as String,
                            detail: item['detail'] as String,
                          ),
                        ),
                      );
                    },
                    child: fruitCard(
                      name: item['name'] as String,
                      price: item['price'] as String,
                      img: item['img'] as String,
                      liked: item['liked'] as bool,
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget tabChip(String text, {bool selected = false}) {
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: Chip(
        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 0),
        backgroundColor: selected ? Colors.green : Colors.transparent,
        label: Text(
          text,
          style: TextStyle(
              color: selected ? Colors.white : Colors.green,
              fontWeight: FontWeight.w500,
              fontSize: 13),
        ),
        shape: StadiumBorder(
            side: BorderSide(color: Colors.green.shade200, width: 1)),
      ),
    );
  }

  Widget fruitCard({
    required String name,
    required String price,
    required String img,
    required bool liked,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image + heart icon
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image.asset(img, height: 48),
                Icon(
                  liked ? Icons.favorite : Icons.favorite_border,
                  color: liked ? Colors.green : Colors.grey[400],
                  size: 20,
                ),
              ],
            ),
            SizedBox(height: 8),
            Text(name,
                style: TextStyle(
                    fontSize: 15,
                    color: Colors.green[900],
                    fontWeight: FontWeight.bold)),
            Text(price, style: TextStyle(fontSize: 12, color: Colors.grey)),
            SizedBox(height: 6),
            // Plus/add button
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  padding: EdgeInsets.all(2.5),
                  child: Icon(Icons.add, color: Colors.white, size: 22),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
