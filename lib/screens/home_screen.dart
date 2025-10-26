// lib/screens/home_screen.dart

import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});


  final List<Map<String, dynamic>> promos = const [
    {'title': 'ລົດລາຄາ 5%', 'subtitle': 'ເມື່ອຊື້ຄົບ 5 ໂຕ', 'color': Colors.green, 'icon': Icons.local_offer},
    {'title': 'ສົ່ງຟີທຸກອໍເດີ້', 'subtitle': 'ເມື່ອຊື້ຄົບ 1 ລ້ານກີບ', 'color': Colors.blue, 'icon': Icons.delivery_dining},
    {'title': 'ຊື້ 10 ແຖມ 1', 'subtitle': 'ຊື້ເສື້ອຄົບ 10 ແຖມ Killua shirt ໂຕ 1', 'color': Colors.purple, 'icon': Icons.credit_card},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_active),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('ບໍ່ມີການແຈ້ງເຕືອນ')),
              );
            },
          ),
        ],
      ),
      drawer: const AppDrawer(),
      
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            _buildWelcomeHeader(context),
            
            const Padding(
              padding: EdgeInsets.fromLTRB(20, 15, 20, 10),
              child: Text(
                '🔥 ໂປຣໂມຊັນປະຈຳເດືອນ',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.deepOrange),
              ),
            ),

            _buildPromotionsSection(context), 
            
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
  
  Widget _buildWelcomeHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      // ignore: deprecated_member_use
      color: Colors.deepPurple.withOpacity(0.05),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'ຍິນດີຕ້ອນຮັບ',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w900,
              color: Colors.deepPurple,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            'ເບິ່ງໂປຣໂມຊັນລ່າສຸດ',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey.shade700,
            ),
          ),
        ],
      ),
    );
  }


  Widget _buildPromotionsSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        // ใช้ List ของ promos มาสร้าง Card ในแนวตั้ง
        children: promos.map((promo) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 12.0), // ระยะห่างระหว่าง Card
            child: _buildPromoCard(
              context, 
              promo['title'] as String, 
              promo['subtitle'] as String, 
              promo['color'] as Color, 
              promo['icon'] as IconData,
            ),
          );
        }).toList(),
      ),
    );
  }

 
  Widget _buildPromoCard(BuildContext context, String title, String subtitle, Color color, IconData icon) {
    return Card(
      color: color,
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 40, color: Colors.white),
            const SizedBox(width: 15),
            
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 14,
                      // ignore: deprecated_member_use
                      color: Colors.white.withOpacity(0.8),
                    ),
                  ),
                  const SizedBox(height: 10),

                  SizedBox(
                    width: 150,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pushNamed(context, '/products');
                      },
                      icon: const Icon(Icons.shopping_bag_outlined, size: 16),
                      label: const Text('ຊື້ເລີຍ'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: color,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        padding: const EdgeInsets.symmetric(vertical: 5),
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
}