import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'components.dart';
import 'order_confirmation_page.dart';
import 'global_state.dart';

class ReviewPage extends StatelessWidget {
  const ReviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E1E1E),
      body: SafeArea(
        bottom: false,
        child: Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              _buildTopHeader(context),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 30),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Steps indicator
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildStepItem(
                            icon: Icons.location_on_outlined,
                            label: 'Address',
                            isActive: false,
                          ),
                          _buildStepItem(
                            icon: Icons.credit_card,
                            label: 'Payment',
                            isActive: false,
                          ),
                          _buildStepItem(
                            icon: Icons.reviews_outlined,
                            label: 'Review',
                            isActive: true,
                          ),
                        ],
                      ),
                      
                      const SizedBox(height: 40),
                      
                      const Text(
                        'Order Summary',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                          decoration: TextDecoration.underline,
                          decorationColor: Colors.blue,
                          decorationThickness: 2,
                        ),
                      ),
                      
                      const SizedBox(height: 20),
                      
                      // Order Items
                      ...GlobalState.cartItems.map((item) => Container(
                        margin: const EdgeInsets.only(bottom: 15),
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: const BoxDecoration(
                          color: Color(0xFFD63D41), // Card Background Color
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 100,
                              height: 80,
                              color: Colors.white,
                              padding: const EdgeInsets.all(5),
                              child: Image.asset(
                                item.imagePath,
                                fit: BoxFit.contain,
                                errorBuilder: (context, error, stackTrace) => const Icon(Icons.image, size: 40),
                              ),
                            ),
                            const SizedBox(width: 20),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    item.title,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black87,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  const SizedBox(height: 10),
                                  Text(
                                    item.price,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black87,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      )),
                      
                      const SizedBox(height: 60),
                      
                      // Totals
                      _buildSummaryRow('Sub Total', '\$${GlobalState.cartItems.fold<int>(0, (sum, item) => sum + ((int.tryParse(item.price.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0) * item.quantity))}', isBold: false),
                      const SizedBox(height: 20),
                      _buildSummaryRow('Shipping', '\$5', isBold: false),
                      const SizedBox(height: 30),
                      _buildSummaryRow('Total', '\$${GlobalState.cartItems.fold<int>(0, (sum, item) => sum + ((int.tryParse(item.price.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0) * item.quantity)) + 5}', isBold: true),
                      
                      const SizedBox(height: 50),
                      
                      // Place order Button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            for (var item in GlobalState.cartItems) {
                              GlobalState.orderHistory.add(OrderItemData(
                                title: item.title,
                                price: item.price,
                                imagePath: item.imagePath,
                                date: 'Today',
                                id: '#ORD-${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}',
                                status: 'Processing',
                              ));
                            }
                            GlobalState.cartItems.clear();
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => const OrderConfirmationPage()),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFDE3B40),
                            foregroundColor: Colors.black,
                            padding: const EdgeInsets.symmetric(vertical: 20),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(25),
                            ),
                            elevation: 0,
                          ),
                          child: const Text(
                            'Place order',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {required bool isBold}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 16,
            fontWeight: isBold ? FontWeight.bold : FontWeight.w600,
            color: isBold ? Colors.black87 : Colors.grey.shade400,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }

  Widget _buildTopHeader(BuildContext context) {
    return Container(
      color: const Color(0xFFE2474B),
      child: Column(
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: MockStatusBar(),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 10, right: 15, bottom: 15),
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.black87),
                  onPressed: () => Navigator.pop(context),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
                const SizedBox(width: 10),
                const Expanded(
                  child: Text(
                    'Checkout',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: const BoxDecoration(color: Colors.white),
                  child: const Icon(CupertinoIcons.heart_solid, color: Colors.black, size: 20),
                ),
                const SizedBox(width: 10),
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: const BoxDecoration(color: Colors.white),
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      const Icon(CupertinoIcons.cart, color: Colors.black87, size: 20),
                      Positioned(
                        right: -6,
                        top: -6,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            color: Color(0xFFE2474B),
                            shape: BoxShape.circle,
                          ),
                          child: const Text(
                            '1',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepItem({
    required IconData icon,
    required String label,
    required bool isActive,
  }) {
    return Column(
      children: [
        Container(
          width: 70,
          height: 70,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isActive ? const Color(0xFFEEEBEB) : Colors.transparent,
          ),
          child: Icon(
            icon,
            size: 35,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: isActive ? const Color(0xFFDE3B40) : Colors.black87,
          ),
        ),
      ],
    );
  }
}
