import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:garage_spare_parts_application/presentation/inventory/tools/tools_bloc/tools_bloc.dart';
import 'package:garage_spare_parts_application/presentation/inventory/tools/tools_bloc/tools_event.dart';
import 'package:garage_spare_parts_application/presentation/inventory/screens/products_list_screen.dart';
import 'package:garage_spare_parts_application/presentation/inventory/tools/screens/tools_list_screen.dart';
import 'package:get_it/get_it.dart';

class InventoryScreen extends StatelessWidget { 

  const InventoryScreen({
    super.key,
    required this.factoryId,
    required this.userRole,
  });
  final int factoryId;
  final String userRole;

  bool get isFactoryOwner => userRole == "FACTORY_OWNER";
  bool get isCentralOfficer => userRole == "CENTRAL_OFFICER";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: const Text(
          "Inventory",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 3, 53, 97),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            if (isFactoryOwner) 
              _buildInventoryCard(
                context,
                title: "Tools",
                icon: Icons.build,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => BlocProvider(
                        create: (_) =>
                            GetIt.I<ToolsBloc>()..add(FetchTools()),
                        child: ToolsScreen(factoryId: factoryId),
                      ),
                    ),
                  );
                },
              ),

            if (isFactoryOwner) const SizedBox(height: 20),

          
            _buildInventoryCard(
              context,
              title: "Products",
              icon: Icons.shopping_bag,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ProductsScreen(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInventoryCard(
    BuildContext context, {
    required String title,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 3, 53, 97),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.white, size: 32),
            const SizedBox(width: 20),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
