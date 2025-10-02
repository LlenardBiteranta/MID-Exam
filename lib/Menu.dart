import 'package:flutter/material.dart';

// Optional: Define a data class for better type safety and readability
class Ingredient {
  final String name;
  final String quantity;
  final String? imageUrl; // Make imageUrl nullable for robustness

  Ingredient({required this.name, required this.quantity, this.imageUrl});
}

class MenuPage extends StatelessWidget {
  // Using the Ingredient class
  final List<Ingredient> ingredients = [
    Ingredient(
      name: "Espresso",
      quantity: "1 shot",
      imageUrl: "https://tse1.mm.bing.net/th/id/OIP.ibRM9gByRKryEgTMKe6K2QHaJ3?rs=1&pid=ImgDetMain&o=7&rm=3",
    ),
    Ingredient(
      name: "Steamed Milk",
      quantity: "1 cup",
      imageUrl: "https://majalah.ottencoffee.co.id/wp-content/uploads/2017/09/steamed-milk-wet.jpg",
    ),
    Ingredient(
      name: "Sweetened Condensed Milk",
      quantity: "2 tbsp",
      imageUrl: "https://tse2.mm.bing.net/th/id/OIP.UGmn1R-DhREaxe7nCMkq-QAAAA?rs=1&pid=ImgDetMain&o=7&rm=3",
    ),
    Ingredient(
      name: "Cinnamon (optional)",
      quantity: "",
      imageUrl: "https://images.immediate.co.uk/production/volatile/sites/30/2016/08/Cinnamon-sticks-and-ground-cinnamon-2a732e4.jpg?quality=90&resize=960%2C872",
    ),
    Ingredient(
      name: "Missing Image Example",
      quantity: "1 tsp",
      imageUrl: null, // Example of a missing image URL
    ),
    Ingredient(
      name: "Invalid Image URL Example",
      quantity: "2 dashes",
      imageUrl: "https://invalid-url-that-will-fail.com/image.jpg", // Example of an invalid URL
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.all(16),
      itemCount: ingredients.length,
      itemBuilder: (context, index) {
        final item = ingredients[index];
        Widget leadingWidget;

        if (item.imageUrl != null && item.imageUrl!.startsWith('http')) {
          leadingWidget = Image.network(
            item.imageUrl!,
            width: 50,
            height: 50,
            fit: BoxFit.cover,
            loadingBuilder: (BuildContext context, Widget child, ImageChunkEvent? loadingProgress) {
              if (loadingProgress == null) {
                return child; // Image is fully loaded
              }
              return Container( // Or any other placeholder
                width: 50,
                height: 50,
                child: Center(
                  child: CircularProgressIndicator(
                    value: loadingProgress.expectedTotalBytes != null
                        ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                        : null,
                  ),
                ),
              );
            },
            errorBuilder: (BuildContext context, Object exception, StackTrace? stackTrace) {
              // You can return any widget here, e.g., an icon or placeholder text
              return Container(
                width: 50,
                height: 50,
                color: Colors.grey[300],
                child: Icon(Icons.broken_image, color: Colors.grey[600]),
              );
            },
          );
        } else {
          // Fallback widget if imageUrl is null, empty, or not an http URL
          leadingWidget = Container(
            width: 50,
            height: 50,
            color: Colors.grey[200], // A light grey box as a placeholder
            child: Icon(Icons.image_not_supported, color: Colors.grey[500]),
          );
        }

        return Card(
          margin: EdgeInsets.symmetric(vertical: 8),
          child: ListTile(
            leading: leadingWidget,
            title: Text(item.name),
            subtitle: Text(item.quantity),
          ),
        );
      },
    );
  }
}
