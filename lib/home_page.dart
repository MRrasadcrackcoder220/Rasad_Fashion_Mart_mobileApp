import 'package:flutter/material.dart';
import 'components.dart';
import 'product_list_fashion.dart';
import 'product_list_beauty.dart';
import 'product_list_electronics.dart';
import 'product_list_jewellery.dart';
import 'product_list_footwear.dart';
import 'product_list_toys.dart';
import 'product_list_furniture.dart';
import 'product_list_mobile.dart';
import 'chat_page.dart';
import 'profile_page.dart';
import 'cart_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Top Red Section
            Container(
              padding: const EdgeInsets.only(bottom: 30),
              decoration: const BoxDecoration(
                color: Color(0xFFE53935), // Red color matching mockup
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: SafeArea(
                bottom: false,
                child: Column(
                  children: [
                    const MockStatusBar(),
                    const SizedBox(height: 10),
                    
                    // Location and Notification area
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(Icons.location_on, color: Colors.black87, size: 20),
                          ),
                          const SizedBox(width: 12),
                          const Text(
                            'Colombo,Sri Lanka',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const Spacer(),
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(Icons.notifications_none, color: Colors.black87, size: 20),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 30),
                    
                    // Search Bar
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: TextField(
                          onSubmitted: (value) {
                            final query = value.toLowerCase().trim();
                            if (query == 'fashion') {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => const ProductListFashion()));
                            } else if (query == 'beauty') {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => const ProductListBeauty()));
                            } else if (query == 'electronics') {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => const ProductListElectronics()));
                            } else if (query.contains('jeweller')) {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => const ProductListJewellery()));
                            } else if (query.contains('footwea')) {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => const ProductListFootwear()));
                            } else if (query == 'toys') {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => const ProductListToys()));
                            } else if (query == 'furniture') {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => const ProductListFurniture()));
                            } else if (query == 'mobile') {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => const ProductListMobile()));
                            } else {
                              if (query.isNotEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Category not found')));
                              }
                            }
                          },
                          decoration: const InputDecoration(
                            hintText: 'Search',
                            hintStyle: TextStyle(color: Colors.grey, fontSize: 16),
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                            prefixIcon: Icon(Icons.search, color: Colors.grey),
                            suffixIcon: Icon(Icons.mic_none, color: Colors.grey),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            // Body Content
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // #SpecialForYou Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text(
                        '#SpecialForYou',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      Text(
                        'See All',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  
                  // Promo Banners (Horizontal Scroll)
                  SizedBox(
                    height: 160,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        _buildPromoCard('assets/images/Home_page_1.jfif'),
                        const SizedBox(width: 15),
                        _buildPromoCard('assets/images/Home_page_2.jfif'),
                        const SizedBox(width: 15),
                        _buildPromoCard('assets/images/Home_page_3.jfif'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 15),
                  
                  // Pagination Dots
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildDot(isActive: true),
                      const SizedBox(width: 6),
                      _buildDot(),
                      const SizedBox(width: 6),
                      _buildDot(),
                    ],
                  ),
                  const SizedBox(height: 30),
                  
                  // Category Header
                  const Text(
                    'Category',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 20),
                  
                  // Category Icons
                  Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => const ProductListFashion()),
                                );
                              },
                              child: _buildCategoryIcon(Icons.checkroom, 'Fashion', const Color(0xFFFFEBEE), Colors.redAccent),
                            ),
                          ),
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => const ProductListBeauty()),
                                );
                              },
                              child: _buildCategoryIcon(Icons.face_retouching_natural, 'Beauty', const Color(0xFFFCE4EC), Colors.pinkAccent),
                            ),
                          ),
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => const ProductListElectronics()),
                                );
                              },
                              child: _buildCategoryIcon(Icons.tv, 'Electronics', const Color(0xFFE3F2FD), Colors.blue),
                            ),
                          ),
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => const ProductListJewellery()),
                                );
                              },
                              child: _buildCategoryIcon(Icons.diamond, 'Jewellery', const Color(0xFFFFF3E0), Colors.orangeAccent),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => const ProductListFootwear()),
                                );
                              },
                              child: _buildCategoryIcon(Icons.snowshoeing, 'Footwear', const Color(0xFFF3E5F5), Colors.purpleAccent),
                            ),
                          ),
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => const ProductListToys()),
                                );
                              },
                              child: _buildCategoryIcon(Icons.toys, 'Toys', const Color(0xFFE8F5E9), Colors.green),
                            ),
                          ),
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => const ProductListFurniture()),
                                );
                              },
                              child: _buildCategoryIcon(Icons.chair, 'Furniture', const Color(0xFFEFEBE9), Colors.brown),
                            ),
                          ),
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => const ProductListMobile()),
                                );
                              },
                              child: _buildCategoryIcon(Icons.smartphone, 'Mobile', const Color(0xFFE0F7FA), Colors.cyan),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      
      // Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.redAccent,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        selectedFontSize: 12,
        unselectedFontSize: 12,
        onTap: (index) {
          if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ProductListFashion()),
            );
          } else if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const CartPage()),
            );
          } else if (index == 3) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ChatPage()),
            );
          } else if (index == 4) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ProfilePage()),
            );
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: 'Productlist'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_bag_outlined), label: 'Cart'),
          BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline), label: 'Chat'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }

  Widget _buildPromoCard(String imagePath) {
    return Container(
      width: 300,
      decoration: BoxDecoration(
        color: Colors.black87,
        borderRadius: BorderRadius.circular(20),
        image: DecorationImage(
          image: AssetImage(imagePath),
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _buildDot({bool isActive = false}) {
    return Container(
      height: 8,
      width: 8,
      decoration: BoxDecoration(
        color: isActive ? Colors.redAccent : Colors.grey.shade300,
        shape: BoxShape.circle,
      ),
    );
  }

  Widget _buildCategoryIcon(IconData icon, String label, Color bgColor, Color iconColor) {
    return Column(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: bgColor,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: iconColor, size: 30),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }
}
