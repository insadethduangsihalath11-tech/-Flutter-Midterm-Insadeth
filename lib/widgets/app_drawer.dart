import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  void _navigateTo(BuildContext context, String routeName) {
    Navigator.pop(context);
    Navigator.pushReplacementNamed(context, routeName);
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          UserAccountsDrawerHeader(
            accountName: const Text(
              'Jimmy Insadeth',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            accountEmail: const Text(
              'insadethduangsihalath11@gmail.com',
              style: TextStyle(
                color: Colors.white70,
              ),
            ),
            currentAccountPicture: const CircleAvatar(
              backgroundColor: Colors.white,
              backgroundImage: AssetImage('mine.jpg'), 
            ),
           
            decoration: const BoxDecoration(
              color: Colors.deepPurple,
            ),
          ),
          
          ListTile(
            leading: const Icon(Icons.home, color: Colors.deepPurple),
            title: const Text('Home', style: TextStyle(fontSize: 16)),
            onTap: () => _navigateTo(context, '/'),
            selected: ModalRoute.of(context)?.settings.name == '/',
          ),
          ListTile(
            leading: const Icon(Icons.shopping_bag, color: Colors.deepOrange),
            title: const Text('Product', style: TextStyle(fontSize: 16)),
            onTap: () => _navigateTo(context, '/products'),
            selected: ModalRoute.of(context)?.settings.name == '/products',
          ),
          ListTile(
            leading: const Icon(Icons.person, color: Color.fromARGB(255, 0, 60, 255)),
            title: const Text('Developer', style: TextStyle(fontSize: 16)),
            onTap: () => _navigateTo(context, '/developer'),
            selected: ModalRoute.of(context)?.settings.name == '/developer',
          ),
          
          const Divider(height: 20, thickness: 1, indent: 15, endIndent: 15),
        ],
      ),
    );
  }
}