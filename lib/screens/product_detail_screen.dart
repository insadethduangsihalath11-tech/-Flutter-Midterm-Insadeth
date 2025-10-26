// lib/screens/product_detail_screen.dart

import 'package:flutter/material.dart';

class Product {
  final String name;
  final String price;
  final Color color;
  final String imagePath;
  final String description;
  final double rating;
  final String warranty;

  const Product({
    required this.name,
    required this.price,
    required this.color,
    required this.imagePath,
    required this.description,
    required this.rating,
    required this.warranty,
  });
}

class ProductDetailScreen extends StatelessWidget {
  final Product product; 

  const ProductDetailScreen({super.key, required this.product});


  Widget _buildSpecificationItem({
    required IconData icon, 
    required String title, 
    required String subtitle, 
    required Color color,
  }) {

    if (subtitle.isEmpty) return const SizedBox.shrink(); 
    
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.black54),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }


  Widget _buildRatingStars(double rating) {
    List<Widget> stars = [];
    int fullStars = rating.floor();
    bool hasHalfStar = (rating - fullStars) >= 0.5;

    for (int i = 0; i < 5; i++) {
      if (i < fullStars) {
        stars.add(const Icon(Icons.star, color: Colors.amber, size: 20));
      } else if (i == fullStars && hasHalfStar) {
        stars.add(const Icon(Icons.star_half, color: Colors.amber, size: 20));
      } else {
        stars.add(const Icon(Icons.star_border, color: Colors.amber, size: 20));
      }
    }

    return Row(children: stars);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(product.name), 
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('ແຊສິນຄ້າແລ້ວ')),
              );
            },
          ),
        ],
      ),
      
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Hero(
              tag: product.name,
              child: Container(
                height: 350, 
                width: double.infinity, 
                color: Colors.white, 
                alignment: Alignment.center,
                child: Image.asset(
                  product.imagePath,
                  fit: BoxFit.cover, 
                  errorBuilder: (context, error, stackTrace) {
                    return const Center(
                      child: Icon(Icons.broken_image, color: Colors.grey, size: 100),
                    );
                  },
                ),
              ),
            ),
            
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          product.name,
                          style: const TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          _buildRatingStars(product.rating),
                          Text(
                            '${product.rating.toStringAsFixed(1)} / 5.0',
                            style: const TextStyle(fontSize: 14, color: Colors.grey),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  

                  Chip(
                    label: Text(
                      'ລາຄາ: ₭ ${product.price}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    // ignore: deprecated_member_use
                    backgroundColor: product.color.withOpacity(0.9),
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  ),
                  const Divider(height: 30, thickness: 1),
                  

                  const Text(
                    "ຂໍ້ມູນສິນຄ້າ :",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Colors.deepPurple,
                    ),
                  ),
                  const SizedBox(height: 10),


                  _buildSpecificationItem(
                    icon: Icons.shield_sharp,
                    title: 'ຮັບປະກັນ',
                    subtitle: product.warranty,
                    color: Colors.blue,
                  ),
                  _buildSpecificationItem(
                    icon: Icons.straighten,
                    title: 'ຂະໜາດ',
                    subtitle: 'free size',
                    color: Colors.blueGrey,
                  ),

                  const Divider(height: 30, thickness: 1),
                  

                  const Text(
                    "ຄຳອະທິບາຍສິນຄ້າ :",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Colors.deepPurple,
                    ),
                  ),
                  const SizedBox(height: 10),
                  
                  Text(
                    product.description,
                    style: const TextStyle(fontSize: 16, height: 1.6),
                  ),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ],
        ),
      ),
      
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('ເພິ່ມ ${product.name} ໄປກະຕາແລ້ວ')),
          );
        },
        icon: const Icon(Icons.add_shopping_cart),
        label: const Text('ສັ່ງຊື້'),
        backgroundColor: Colors.white,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}