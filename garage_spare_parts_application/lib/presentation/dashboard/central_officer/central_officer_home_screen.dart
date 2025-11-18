import 'package:flutter/material.dart';
import 'package:garage_spare_parts_application/data/datasources/local/shared_prefrences/shared_prefrences.dart';
import 'package:garage_spare_parts_application/presentation/orders/screens/order_requests_screen.dart';
import 'package:garage_spare_parts_application/presentation/merchandise/screens/rewards_screen.dart';
import 'package:garage_spare_parts_application/presentation/factories/screens/factory_lists_screen.dart';
import 'package:garage_spare_parts_application/presentation/inventory/screens/inventory_screen.dart';
import 'package:garage_spare_parts_application/presentation/profile/screens/profile_screen.dart';

class CentralOfficerHomeScreen extends StatefulWidget {
  const CentralOfficerHomeScreen({super.key});

  @override
  State<CentralOfficerHomeScreen> createState() =>
      _CentralOfficerHomeScreenState();
}

class _CentralOfficerHomeScreenState extends State<CentralOfficerHomeScreen> {
  int selectedIndex = 0;
  int? factoryId;

  @override
  void initState() {
    super.initState();
    _loadFactoryId();
  }

  Future<void> _loadFactoryId() async {
    factoryId = await SharedPrefs.getFactoryId();
    // TODO(Mitali): dont setstate if using bloc
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> screens = [
      const FactoriesListScreen(isCentralOfficer: true),
      const OrderRequestsScreen(),
      InventoryScreen(factoryId: factoryId ?? 0, userRole: "CENTRAL_OFFICER"),
      const RewardsScreen(),
      const Center(child: Text("Distributors", style: TextStyle(fontSize: 20))),
    ];

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: const Text(
          // TODO(Mitali): use string constants for text in the app. and make 
          'Central Officer Dashboard',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 3, 53, 97),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ProfileScreen()),
                );
              },
              child: const Icon(
                Icons.account_circle_outlined,
                size: 28,
                color: Color.fromARGB(255, 3, 53, 97),
              ),
            ),
          ),
        ],
      ),
      body: screens[selectedIndex],
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  Widget _buildBottomNavBar() {
    final items = [
      {'icon': Icons.precision_manufacturing, 'label': 'Factories'},
      {'icon': Icons.assignment_turned_in, 'label': 'Order Requests'},
      {'icon': Icons.inventory_2, 'label': 'Inventory'},
      {'icon': Icons.card_giftcard, 'label': 'Rewards'},
      {'icon': Icons.local_shipping, 'label': 'Distributors'},
    ];

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: const BoxDecoration(color: Color.fromARGB(255, 3, 53, 97)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(items.length, (index) {
          final item = items[index];
          final bool active = selectedIndex == index;

          return GestureDetector(
            onTap: () => setState(() => selectedIndex = index),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  item['icon'] as IconData,
                  color: active ? Colors.blueAccent : Colors.white,
                  size: 22,
                ),
                const SizedBox(height: 4),
                Text(
                  item['label'] as String,
                  style: TextStyle(
                    color: active ? Colors.blueAccent : Colors.white,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
