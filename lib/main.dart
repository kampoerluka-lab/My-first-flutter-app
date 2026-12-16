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
          title: Text('Pastora - For Herders'),
        ),
        body: ListView(
          padding: EdgeInsets.all(12),
          children: [
            // 1. PASTURE AND WATER
            Card(
              elevation: 4,
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundColor: Colors.green,
                      child: Icon(Icons.grass, color: Colors.white),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Pasture - Garoua',
                              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          Text('Grass is GREEN - Water point: AVAILABLE'),
                          Text('12 km away - Good for your cattle'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // 2. WEATHER AND DROUGHT ALERT
            Card(
              elevation: 4,
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundColor: Colors.orange,
                      child: Icon(Icons.warning, color: Colors.white),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Drought Alert - Maroua',
                              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          Text('No rain for 14 days - DRY spell coming'),
                          Text('Move animals before conditions worsen'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // 3. LIVESTOCK MARKET PRICES
            Card(
              elevation: 4,
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundColor: Colors.brown,
                      child: Icon(Icons.attach_money, color: Colors.white),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Market Prices - Maroua',
                              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          Text('Cow: 350,000 FCFA - Goat: 45,000 FCFA'),
                          Text('Sheep: 60,000 FCFA - Garoua is cheaper for cows'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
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