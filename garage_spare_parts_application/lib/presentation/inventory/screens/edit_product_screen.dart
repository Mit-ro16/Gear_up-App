import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:garage_spare_parts_application/presentation/inventory/blocs/products_bloc/product_bloc.dart';
import 'package:garage_spare_parts_application/presentation/inventory/blocs/products_bloc/product_event.dart';

class EditProductScreen extends StatefulWidget {

  const EditProductScreen({
    super.key,
    required this.product,
    required this.factoryId,
  });
  final dynamic product;
  final int factoryId;

  @override
  State<EditProductScreen> createState() => _EditProductScreenState();
}

class _EditProductScreenState extends State<EditProductScreen> {
  late TextEditingController nameCtrl;
  late TextEditingController categoryCtrl;
  late TextEditingController priceCtrl;
  late TextEditingController qtyCtrl;

  @override
  void initState() {
    nameCtrl = TextEditingController(text: widget.product.productName);
    categoryCtrl = TextEditingController(text: widget.product.category);
    priceCtrl =
        TextEditingController(text: widget.product.productPrice.toString());
    qtyCtrl = TextEditingController(text: widget.product.quantity.toString());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Product")),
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
            ),
            TextField(
              controller: qtyCtrl,
              decoration: const InputDecoration(labelText: "Quantity"),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                // context.read<ProductBloc>().add(
                //       UpdateProductEvent(
                //         widget.product.id,
                //         {
                //           "productName": nameCtrl.text,
                //           "category": categoryCtrl.text,
                //           "productPrice":
                //               double.tryParse(priceCtrl.text) ?? 0,
                //           "quantity": int.tryParse(qtyCtrl.text) ?? 0,
                //           "factoryId": widget.factoryId,
                //         },
                //       ),
                //     );

                Navigator.pop(context, true);
              },
              child: const Text("Update Product"),
            )
          ],
        ),
      ),
    );
  }
}
