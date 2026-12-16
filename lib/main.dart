import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My First App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
      ),
      home: Scaffold(
        appBar: AppBar(
          title: Text('My Items'),
        ),
        body: ListView.builder(
          itemCount: 3,
          itemBuilder: (context, index) {
            final items = ['Phone', 'Laptop', 'Headphones'];
            return Row(
              children: [
                Icon(Icons.warning),
                Expanded(
                  child: Text('This is a very very very very very long text that will overflow the screen'),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 30,
              child: Text('L'),
            ),
            SizedBox(width: 16),
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Luka Kampoer', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                Text('Flutter Student'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}