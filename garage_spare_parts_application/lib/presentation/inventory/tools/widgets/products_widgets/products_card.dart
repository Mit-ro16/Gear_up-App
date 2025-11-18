import 'package:flutter/material.dart';
class ProductCard extends StatelessWidget {
  final dynamic product;
  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 3, 53, 97),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ✅ Title + edit button
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  product.productName,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.edit, color: Colors.white),
                onPressed: () {
                  // TODO: Navigate to edit product screen
                },
              ),
            ],
          ),

          const SizedBox(height: 8),
          Text("Category: ${product.category}",
              style: const TextStyle(color: Colors.white70)),
          Text("Price: ₹${product.productPrice}",
              style: const TextStyle(color: Colors.white70)),
          Text("Quantity: ${product.quantity}",
              style: const TextStyle(color: Colors.white70)),
          Text("Factory: ${product.factoryName}",
              style: const TextStyle(color: Colors.white70)),
          Text("Available: ${product.isAvailable ? "Yes" : "No"}",
              style: const TextStyle(color: Colors.white70)),
        ],
      ),
    );
  }
}
