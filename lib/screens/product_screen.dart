import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart'; 
import 'product_detail_screen.dart'; 

class ProductScreen extends StatelessWidget {
  const ProductScreen({super.key});

  final List<Product> products = const [
    Product(name: 'Deku shirt', price: '99,000', color: Colors.green, imagePath: 'assets/shirt1.jpg', description: 'ເສື້ອໂຕນີ້ມີລາຄາຖືກ, ໃສ່ແລ້ວດູດີ, ແພມີຄວາມນຸ່ມ,ຍືດ ແລະ ຍັງມີລາຍຕົວລະຄອນຈາກກາຕູນເລື່ອງ MHA', rating: 3.9, warranty: '1 month'), 
    Product(name: 'Black hoodie', price: '300,000', color: Colors.green, imagePath: 'assets/shirt2.webp', description: 'ເສື້ອແຂນຍາວໂຕນີ້ມີລາຄາແພງນິດໆເນື່ອງຈາກວ່າແພມີຄວາມໜາໃຫ້ຄວາມອົບອຸ່ນ ແລະ ການອອກແບບກໍເບິ່ງລຽບໆສະບາຍຕາ', rating: 4.5, warranty: '1 month'),
    Product(name: 'Dragon ball shirt', price: '110,000', color: Colors.green, imagePath: 'assets/shirt3.jpg', description: 'ເສື້ອໂຕນີ້ມີສີ ແລະ ລວດລາຍທີ່ເບິ່ງສະບາຍຕາ, ລາຄາຈັບຕ້ອງໄດ້ ແລະ ນຸ່ງສະບາຍ', rating: 4.1, warranty: '1 month'),
    Product(name: 'AOT hoodie', price: '450,000', color: Colors.green, imagePath: 'assets/shirt4.webp', description: 'ເສື້ອໂຕນີ້ມີລາຄາແພງແຕ່ອາດຈະຄຸ້ມເພາະມີລວດລາຍທັງແຂນ ແລະ ຫຼັງ ທາງຫນ້າກໍຈະເບິ່ງລຽບໆສະອາດໆ', rating: 4.9, warranty: '2 months'),
    Product(name: 'Long sleeved shirt', price: '149,000', color: Colors.green, imagePath: 'assets/shirt5.jpg', description: 'ເສື້ອໂຕນີ້ມີຄວາມຢືດ, ບໍ່ໜາຫລາຍໃສ່ນອນກໍໄດ້ໃສ່ກັນໜາວກໍດີ', rating: 3.0, warranty: '1 month'),
    Product(name: 'Killua shirt', price: '90,000', color: Colors.green, imagePath: 'assets/shirt6.jpg', description: 'ເສື້ອໂຕນີ້ມີລວດລາຍທີ່ມີມິຕິບໍ່ຄືໃຜແລ້ວກໍບໍ່ມີໃຜຄື ແລະ ອີກຢ່າງລາຄາຖືກແຮງ', rating: 2.6, warranty: '1 month'),
    Product(name: 'Gojo shirt', price: '200,000', color: Colors.green, imagePath: 'assets/shirt7.jpg', description: 'ເສື້ອໂຕນີ້ມີລວດລາຍງາມທັງຫນ້າ ແລະ ຫຼັງ, ໃສ່ແລ້ວເບິ່ງດີເບິ່ງເທ້ແນ່ນອນ', rating: 4.7, warranty: '1 month'),
    Product(name: 'normal shirt', price: '75,000', color: Colors.green, imagePath: 'assets/shirt8.jpg', description: 'ເສື້ອໂຕນີ້ເປັນເສື້ອທຳມະດາບໍ່ມີຫຍັງພິເສດມີແຕ່ລາຄາຖືກ', rating: 2.2, warranty: '1 month'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Products'),
        centerTitle: true,
      ),

      drawer: const AppDrawer(), 
      
      body: GridView.builder(
        padding: const EdgeInsets.all(10.0),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, 
          childAspectRatio: 0.75, 
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemCount: products.length,
        itemBuilder: (ctx, i) {
          final product = products[i];
          
          return Card(
            elevation: 5,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ProductDetailScreen(product: product), 
                  ),
                );
              },
              borderRadius: BorderRadius.circular(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Hero( 
                    tag: product.name, 
                    child: AspectRatio(
                      aspectRatio: 1.0, 
                      child: Container(
                        // ignore: deprecated_member_use
                        color: product.color.withOpacity(0.2), 
                        child: ClipRRect( 
                          borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                          child: Image.asset( 
                            product.imagePath, 
                            fit: BoxFit.cover, 
                            errorBuilder: (context, error, stackTrace) {
                                return const Center(
                                  child: Icon(Icons.broken_image, color: Colors.grey, size: 50),
                                );
                            },
                          ),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          product.name,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Chip(
                          label: Text(
                            '₭ ${product.price}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          backgroundColor: product.color,
                          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}