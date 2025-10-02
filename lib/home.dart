import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  final List<String> coffeeDrinks = [
    'Cappuccino',
    'Latte',
    'Espresso',
    'Macchiato',
    'Mocha',
    'Americano',
    'Flat White',
    'Cortado',
  ];

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Container(
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: Colors.brown.shade400, width: 2),
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.brown.shade100.withOpacity(0.5),
                blurRadius: 8,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min, // hug content vertically
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.network(
                'https://bing.com/th?id=OSK.a849abdff1d9aeca56928bf1a71f97a3',
                height: 200,
              ),
              SizedBox(height: 20),
              Text(
                "Welcome to the Spanish Latte Recipe App!",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.brown[800],
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 10),
              Text(
                "Discover the perfect blend of espresso, steamed milk, and sweetened condensed milk.",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.brown[700],
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 25),
              Text(
                "Other Popular Coffee Drinks:",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.brown[800],
                ),
              ),
              SizedBox(height: 10),
              for (var drink in coffeeDrinks)
                Text(
                  "• $drink",
                  style: TextStyle(fontSize: 16, color: Colors.brown[600]),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
