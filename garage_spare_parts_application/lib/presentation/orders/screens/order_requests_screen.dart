import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:garage_spare_parts_application/core/di/di.dart';
import 'package:garage_spare_parts_application/presentation/orders/bloc/order_bloc.dart';
import 'package:garage_spare_parts_application/presentation/orders/bloc/order_event.dart';
import 'package:garage_spare_parts_application/presentation/orders/bloc/order_state.dart';

class OrderRequestsScreen extends StatelessWidget {
  const OrderRequestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => di<OrderBloc>()..add(FetchOrdersEvent()),
      child: Scaffold(
        appBar: AppBar(title: const Text("Order Requests")),

        body: BlocBuilder<OrderBloc, OrderState>(
          builder: (context, state) {
            if (state is OrdersLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is OrdersError) {
              return Center(child: Text(state.message));
            }

            if (state is OrdersLoaded) {
              return ListView.builder(
                padding: const EdgeInsets.only(
                  bottom: 80,
                ), 
                itemCount: state.orders.length,
                itemBuilder: (context, index) {
                  final order = state.orders[index];

                  return Card(
                    margin: const EdgeInsets.all(10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            order.distributorName,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(order.distributorLocation),
                          const SizedBox(height: 10),

                          ...order.items.map(
                            (e) => Text(
                              "${e.itemName} — Qty: ${e.quantity}",
                              style: const TextStyle(fontSize: 14),
                            ),
                          ),

                          const SizedBox(height: 10),
                          Text("Factory: ${order.assignedFactoryName}"),
                          Text("Delivery: ${order.deliveryStatus}"),
                          Text("Remarks: ${order.remarks}"),
                        ],
                      ),
                    ),
                  );
                },
              );
            }

            return const SizedBox();
          },
        ),

        // ✅ STICKY bottom button
        bottomNavigationBar: _buildMakeRequestButton(context),
      ),
    );
  }

  Widget _buildMakeRequestButton(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      color: Colors.white,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color.fromARGB(255, 3, 53, 97),
          minimumSize: const Size(double.infinity, 55),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        onPressed: () {
          _openMakeRequestForm(context);
        },
        child: const Text(
          "Make Request",
          style: TextStyle(fontSize: 18, color: Colors.white),
        ),
      ),
    );
  }

  void _openMakeRequestForm(BuildContext context) {
    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          left: 16,
          right: 16,
          top: 20,
        ),
        child: _MakeRequestForm(),
      ),
    );
  }
}

class _MakeRequestForm extends StatefulWidget {
  @override
  State<_MakeRequestForm> createState() => _MakeRequestFormState();
}

class _MakeRequestFormState extends State<_MakeRequestForm> {
  final productNameCtrl = TextEditingController();
  final qtyCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "New Order Request",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 20),

        TextField(
          controller: productNameCtrl,
          decoration: const InputDecoration(
            labelText: "Product Name",
            border: OutlineInputBorder(),
          ),
        ),

        const SizedBox(height: 15),

        TextField(
          controller: qtyCtrl,
          decoration: const InputDecoration(
            labelText: "Quantity",
            border: OutlineInputBorder(),
          ),
          keyboardType: TextInputType.number,
        ),

        const SizedBox(height: 20),

        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color.fromARGB(255, 3, 53, 97),
            minimumSize: const Size(double.infinity, 50),
          ),
          onPressed: () {
            final name = productNameCtrl.text.trim();
            final qty = int.tryParse(qtyCtrl.text.trim()) ?? 0;

            if (name.isEmpty || qty <= 0) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Enter valid details")),
              );
              return;
            }

            Navigator.pop(context);
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(const SnackBar(content: Text("Request Sent!")));

            // TODO: Call API here
            // BlocProvider.of<OrderBloc>(context).add(MakeOrderRequestEvent(...));
          },
          child: const Text(
            "Send Request",
            style: TextStyle(color: Colors.white),
          ),
        ),

        const SizedBox(height: 20),
      ],
    );
  }
}
