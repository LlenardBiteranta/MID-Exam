import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  final Map<String, String> coffeeDescriptions = {
    'Cappuccino':
    'An espresso-based coffee drink topped with steamed milk foam, often dusted with cocoa powder.',
    'Latte':
    'A creamy coffee made with espresso and steamed milk, topped with a small amount of foam.',
    'Espresso':
    'A strong and concentrated coffee brewed by forcing hot water through finely-ground coffee beans.',
    'Macchiato':
    'Espresso with a small amount of foamed milk, creating a bold and creamy flavor.',
    'Mocha':
    'A chocolate-flavored variant of a latte, combining espresso, steamed milk, and chocolate syrup.',
  };

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: SingleChildScrollView(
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
            children: [
              Text(
                "About Spanish Latte",
                style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.brown[800]),
              ),
              SizedBox(height: 15),
              Text(
                "The Spanish Latte is a popular coffee drink known for its creamy sweetness. "
                    "Made with a shot of espresso, steamed milk, and sweetened condensed milk, "
                    "it's rich and flavorful with a smooth texture. It’s often topped with a dash "
                    "of cinnamon or nutmeg for extra aroma.",
                style: TextStyle(fontSize: 18, color: Colors.brown[700]),
                textAlign: TextAlign.justify,
              ),
              SizedBox(height: 20),
              Image.network(
                'https://bing.com/th?id=OSK.a849abdff1d9aeca56928bf1a71f97a3',
                height: 180,
                fit: BoxFit.cover,
              ),
              SizedBox(height: 25),
              Text(
                "Other Popular Coffee Drinks:",
                style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.brown[800]),
              ),
              SizedBox(height: 10),
              ...coffeeDescriptions.entries.map(
                    (entry) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        entry.key,
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.brown[700]),
                      ),
                      SizedBox(height: 4),
                      Text(
                        entry.value,
                        style: TextStyle(fontSize: 16, color: Colors.brown[600]),
                      ),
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
}
