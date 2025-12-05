import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Team Collaboration App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Lab 6: GitHub Collaboration'),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            // Header Section - Easy to modify
            Container(
              padding: const EdgeInsets.all(20),
              margin: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.blue.shade100,
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Text(
                'Welcome to Our Team Project!',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
                textAlign: TextAlign.center,
              ),
            ),

            const SizedBox(height: 30),

            // Team Members Section - Each member can add their name
            const Text(
              'Team Members:',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 15),

            // Member cards - Easy to customize
            _buildMemberCard('Member 1', Colors.purple),
            _buildMemberCard('Member 2', Colors.orange),
            _buildMemberCard('Member 3', Colors.green),
            _buildMemberCard('Member 4', Colors.red),

            const SizedBox(height: 30),

            // Footer text - Easy to modify
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Text(
                'System Integration & Architecture',
                style: TextStyle(
                  fontSize: 16,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Show a simple message
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Great job collaborating!'),
              duration: Duration(seconds: 2),
            ),
          );
        },
        tooltip: 'Celebrate',
        child: const Icon(Icons.thumb_up),
      ),
    );
  }

  // Helper method to build member cards
  static Widget _buildMemberCard(String name, Color color) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 40),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color, width: 2),
      ),
      child: Row(
        children: [
          Icon(Icons.person, color: color),
          const SizedBox(width: 10),
          Text(
            name,
            style: TextStyle(
              fontSize: 16,
              color: color.withOpacity(0.8),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}