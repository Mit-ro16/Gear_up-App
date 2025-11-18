import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:garage_spare_parts_application/presentation/inventory/blocs/products_bloc/product_bloc.dart';
import 'package:garage_spare_parts_application/presentation/inventory/blocs/products_bloc/product_event.dart';

class AddProductScreen extends StatefulWidget {
  const AddProductScreen({super.key, required this.factoryId});
  final int factoryId;

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  final nameCtrl = TextEditingController();
  final categoryCtrl = TextEditingController();
  final priceCtrl = TextEditingController();
  final qtyCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Product")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: "Product Name"),
            ),
            TextField(
              controller: categoryCtrl,
              decoration: const InputDecoration(labelText: "Category"),
            ),
            TextField(
              controller: priceCtrl,
              decoration: const InputDecoration(labelText: "Price"),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: qtyCtrl,
              decoration: const InputDecoration(labelText: "Quantity"),
              keyboardType: TextInputType.number,
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                // context.read<ProductBloc>().add(
                //       AddProductEvent({
                //         "productName": nameCtrl.text,
                //         "category": categoryCtrl.text,
                //         "productPrice":
                //             double.tryParse(priceCtrl.text) ?? 0,
                //         "quantity": int.tryParse(qtyCtrl.text) ?? 0,
                //         "factoryId": widget.factoryId,
                //       }),
                //     );

                Navigator.pop(context, true);
              },
              child: const Text("Add Product"),
            )
          ],
        ),
      ),
    );
  }
}
