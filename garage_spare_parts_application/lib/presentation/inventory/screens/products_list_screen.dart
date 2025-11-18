import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:garage_spare_parts_application/presentation/inventory/tools/widgets/products_widgets/products_card.dart';
import 'package:get_it/get_it.dart';

import 'package:garage_spare_parts_application/presentation/inventory/blocs/products_bloc/product_bloc.dart';
import 'package:garage_spare_parts_application/presentation/inventory/blocs/products_bloc/product_event.dart';
import 'package:garage_spare_parts_application/presentation/inventory/blocs/products_bloc/product_state.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  final TextEditingController searchCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => GetIt.I<ProductBloc>()..add(FetchProducts(factoryId: 7)),
      child: Scaffold(
        appBar: AppBar(title: const Text("Products")),

        floatingActionButton: FloatingActionButton(
          backgroundColor: const Color.fromARGB(255, 3, 53, 97),
          onPressed: () {},
          child: const Icon(Icons.add, color: Colors.white),
        ),

        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              TextField(
                controller: searchCtrl,
                decoration: InputDecoration(
                  hintText: "Search products...",
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(vertical: 14),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onChanged: (v) {
                  if (v.trim().isEmpty) {
                    context.read<ProductBloc>().add(
                      FetchProducts(factoryId: 7),
                    );
                  } else {
                    context.read<ProductBloc>().add(
                      SearchProductsEvent(query: v.trim(), factoryId: 10),
                    );
                  }
                },
              ),

              const SizedBox(height: 16),

              Expanded(
                child: BlocBuilder<ProductBloc, ProductState>(
                  builder: (_, state) {
                    if (state is ProductLoading) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (state is ProductError) {
                      return Center(child: Text(state.message));
                    }

                    if (state is ProductLoaded) {
                      if (state.products.isEmpty) {
                        return const Center(child: Text("No products found"));
                      }

                      return ListView.builder(
                        itemCount: state.products.length,
                        itemBuilder: (_, i) {
                          final product = state.products[i];
                          return ProductCard(product: product);
                        },
                      );
                    }

                    return const SizedBox();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
