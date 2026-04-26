import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'components.dart';
import 'product_details_footwear.dart';

class ProductListFootwear extends StatelessWidget {
  const ProductListFootwear({super.key});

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
                  _buildProductItem(
                    imagePath: 'assets/images/Footwear/download _1.jfif',
                    title: 'Nike Air\nClassic comfort,\neveryday style.',
                    price: '\$180.00',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const ProductDetailsFootwear()),
                      );
                    },
                  ),
                  _buildProductItem(
                    imagePath: 'assets/images/Footwear/download_2.jfif',
                    title: 'Adidas Ultraboost\nEnergy in every step.',
                    price: '\$560.00',
                  ),
                  _buildProductItem(
                    imagePath: 'assets/images/Footwear/dowload_3.jfif',
                    title: 'Puma RS-X\nBold and trendy.',
                    price: '\$170.00',
                  ),
                  _buildProductItem(
                    imagePath: 'assets/images/Footwear/download_4.jfif',
                    title: 'Converse Chuck\nTimeless street style.',
                    price: '\$53.00',
                  ),
                  ClipRect(
                    child: Align(
                      alignment: Alignment.topCenter,
                      heightFactor: 0.8, // Adjust as needed to avoid too much spacing
                      child: _buildProductItem(
                        imagePath: 'assets/images/Footwear/download_5.jfif',
                        title: 'Crocs Classic Clog\nComfort made easy.',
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
                color: const Color(0xFFFCF4FA),
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                children: [
                  const Icon(Icons.stars, color: Colors.black87, size: 20),
                  const SizedBox(width: 10),
                  const Text(
                    'Footwear',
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

  Widget _buildProductItem({required String imagePath, required String title, required String price, VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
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
                    maxLines: 3,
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
      ),
    );
  }
}
