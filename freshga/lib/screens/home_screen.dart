import 'package:flutter/material.dart';
import 'package:freshga/screens/fruits_screen.dart';
import 'package:freshga/screens/profile_screen.dart'; // ✅ Import your Profile Page

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    // Example local asset paths
    final coconutImage = 'assets/img/coconut.png';
    final fruitsImage = 'assets/img/fruits.png';
    final milkImage = 'assets/img/milk.png';
    final veggiesImage = 'assets/img/veggies.png';
    final bannerImage = coconutImage;

    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          if (index == 2) {
            // 👤 When “More” is tapped → Go to Profile Page
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ProfileScreen()),
            );
          } else {
            // 🏠 or 🛒
            setState(() {
              _selectedIndex = index;
            });
          }
        },
        items: const [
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
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Greeting and profile icon
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'Hello, Ajay',
                          style: TextStyle(
                            fontSize: 22,
                            color: Colors.green,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 3),
                        Text(
                          'Vijayawada, Andhra Pradesh',
                          style: TextStyle(fontSize: 14, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                  CircleAvatar(
                    backgroundColor: Color(0xFFE8F5E9),
                    child: Icon(Icons.person, color: Colors.green),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Search Field
              Container(
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(16),
                ),
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                child: Row(
                  children: const [
                    Icon(Icons.search, color: Colors.grey),
                    SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: 'Search Fresh Items',
                          hintStyle: TextStyle(color: Colors.grey),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),

              // Banner
              Container(
                width: double.infinity,
                height: 88,
                decoration: BoxDecoration(
                  color: Colors.green[100],
                  borderRadius: BorderRadius.circular(16),
                  image: DecorationImage(
                    image: AssetImage(bannerImage),
                    fit: BoxFit.cover,
                    colorFilter: ColorFilter.mode(
                        Colors.green.withOpacity(0.12), BlendMode.dstATop),
                  ),
                ),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Text(
                      'Your Daily Freshness Partner',
                      style: TextStyle(
                        fontSize: 17,
                        color: Colors.green[800],
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 18),

              const Text('Our Items',
                  style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),

              // Custom grid for "Our Items"
              SizedBox(
                width: double.infinity,
                height: 400,
                child: Stack(
                  children: [
                    Positioned(
                      left: 0,
                      top: 0,
                      child: itemCardCustom(
                        title: "Coconut Water",
                        subtitle: "Natural hydration",
                        imagePath: coconutImage,
                        width: 160,
                        height: 70,
                        borderColor: Colors.green,
                      ),
                    ),
                    Positioned(
                      left: 170,
                      top: 0,
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => FruitsScreen()),
                          );
                        },
                        child: itemCardCustom(
                          title: "Fruits",
                          subtitle: "Your health booster",
                          imagePath: fruitsImage,
                          width: 160,
                          height: 150,
                          borderColor: Colors.green,
                        ),
                      ),
                    ),
                    Positioned(
                      left: 0,
                      top: 80,
                      child: itemCardCustom(
                        title: "Milk",
                        subtitle: "Fresh and pure",
                        imagePath: milkImage,
                        width: 160,
                        height: 70,
                        borderColor: Colors.green,
                      ),
                    ),
                    Positioned(
                      left: 0,
                      top: 170,
                      child: itemCardCustom(
                        title: "Fresh veggies",
                        subtitle: "Straight from kart",
                        imagePath: veggiesImage,
                        width: 330,
                        height: 100,
                        borderColor: Colors.green,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 13),
            ],
          ),
        ),
      ),
    );
  }

  Widget itemCardCustom({
    required String title,
    required String subtitle,
    required String imagePath,
    required double width,
    required double height,
    Color? borderColor,
  }) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(
          color: borderColor ?? Colors.transparent,
          width: 1,
        ),
      ),
      elevation: 2,
      child: Container(
        width: width,
        height: height,
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 7),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: TextStyle(
                          fontSize: 14,
                          color: Colors.green[800],
                          fontWeight: FontWeight.bold)),
                  const SizedBox(height: 2),
                  Text(subtitle,
                      style: TextStyle(fontSize: 11, color: Colors.grey[800])),
                ],
              ),
            ),
            Image.asset(
              imagePath,
              height: height * 0.7,
              fit: BoxFit.contain,
            ),
          ],
        ),
      ),
    );
  }
}
