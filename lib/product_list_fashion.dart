import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'components.dart';
import 'product_details_fashion.dart';

class ProductListFashion extends StatelessWidget {
  const ProductListFashion({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const MockStatusBar(),
            _buildTopBar(context),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const ProductDetailsFashion()),
                      );
                    },
                    child: _buildProductItem(
                      imagePath: 'assets/images/fasion/download_1.jfif',
                      title: 'Create Your Own\nNames List T-Shirt',
                      price: '\$17.00',
                    ),
                  ),
                  _buildProductItem(
                    imagePath: 'assets/images/fasion/download_2.jfif',
                    title: 'Mom Fits choice',
                    price: '\$23.00',
                  ),
                  _buildProductItem(
                    imagePath: 'assets/images/fasion/download_3.jfif',
                    title: 'Personalised with\nyou Hat',
                    price: '\$17.00',
                  ),
                  _buildProductItem(
                    imagePath: 'assets/images/fasion/dowload_4.jfif',
                    title: 'Tmex East Reader\nDay',
                    price: '\$53.00',
                  ),
                  ClipRect(
                    child: Align(
                      alignment: Alignment.topCenter,
                      heightFactor: 0.5,
                      child: _buildProductItem(
                        imagePath: 'assets/images/fasion/download_5.jfif',
                        title: 'Day with perfect in\nthe life',
                        price: '\$53.00',
                      ),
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

  Widget _buildTopBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black87),
            onPressed: () => Navigator.pop(context),
          ),
          const SizedBox(width: 5),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
              decoration: BoxDecoration(
                color: const Color(0xFFFCF4FA), // Very light pinkish-purple color
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                children: [
                  const Icon(Icons.stars, color: Colors.black87, size: 20),
                  const SizedBox(width: 10),
                  const Text(
                    'Fashion',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                  ),
                  const Spacer(),
                  const Icon(CupertinoIcons.command, color: Colors.black54, size: 16),
                  const SizedBox(width: 2),
                  const Text(
                    'C',
                    style: TextStyle(fontSize: 12, color: Colors.black54, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(width: 15),
                  const Icon(Icons.more_vert, color: Colors.black54, size: 20),
                ],
              ),
            ),
          ),
          const SizedBox(width: 10),
        ],
      ),
    );
  }

  Widget _buildProductItem({required String imagePath, required String title, required String price}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 35),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 140,
            height: 100,
            decoration: BoxDecoration(
              color: Colors.white,
              image: DecorationImage(
                image: AssetImage(imagePath),
                fit: BoxFit.contain,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                    color: Colors.black87,
                    height: 1.4,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Text(
                  price,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'More like this',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: Colors.red,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
