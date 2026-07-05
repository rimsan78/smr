import 'package:flutter/material.dart';
import '../models/product.dart';
import '../models/cart_model.dart';

class ProductsScreen extends StatelessWidget {
  ProductsScreen({super.key});

  final List<Product> products = [
    const Product(
      name: "Fresh Chicken 1KG",
      price: 1300,
      image: "assets/images/chicken.png",
    ),
    const Product(
      name: "Fresh Eggs (12)",
      price: 650,
      image: "assets/images/eggs.png",
    ),
    const Product(
      name: "Milk 1L",
      price: 450,
      image: "assets/images/milk.png",
    ),
    const Product(
      name: "Rice 5KG",
      price: 1250,
      image: "assets/images/rice.png",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Products"),
        backgroundColor: Colors.green,
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];

          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              leading: Image.asset(
                product.image,
                width: 50,
                height: 50,
                fit: BoxFit.cover,
              ),
              title: Text(
                product.name,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                "LKR ${product.price.toStringAsFixed(0)}",
              ),
              trailing: ElevatedButton(
                onPressed: () {
                  CartModel.addProduct(product);

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("${product.name} added to cart"),
                    ),
                  );
                },
                child: const Text("Add"),
              ),
            ),
          );
        },
      ),
    );
  }
}