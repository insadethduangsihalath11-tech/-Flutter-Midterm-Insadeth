// lib/screens/developer_screen.dart

import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';

class DeveloperScreen extends StatelessWidget {
  const DeveloperScreen({super.key});

  final String studentName = "Insadeth Duangsihalath";
  final String studentId = "StudentID : 10009520";
  final String profileImagePath = "assets/mine.jpg"; 
  final String bio = "...........";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Developer Profile', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      drawer: const AppDrawer(), 
      
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    blurRadius: 20,
                    // ignore: deprecated_member_use
                    color: const Color.fromARGB(255, 0, 0, 0).withOpacity(0.6),
                    offset: const Offset(0, 10),
                  )
                ],
              ),
              child: ClipOval(
                child: Image.asset(
                  profileImagePath,
                  width: 180,
                  height: 180,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => 
                      const Icon(Icons.person, size: 180, color: Colors.grey),
                ),
              ),
            ),
            
            const SizedBox(height: 25),
            
            Text(
              studentName,
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.w900,
                color: Colors.deepPurple,
              ),
            ),
            
            const SizedBox(height: 5),
            
            Text(
              studentId,
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey.shade600,
                fontStyle: FontStyle.italic,
              ),
            ),

            const SizedBox(height: 30),

            // 🌟 ส่วน Bio
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const Text(
                      "🙋‍♂️ About me", 
                      style: TextStyle(
                        fontSize: 20, 
                        fontWeight: FontWeight.bold, 
                        color: Colors.deepOrange
                      )
                    ),
                    const Divider(color: Colors.deepOrange, thickness: 1.5, height: 15),
                    Text(
                      bio,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.black87,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

           
            
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }
  }
