import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:garage_spare_parts_application/presentation/inventory/tools/tools_bloc/tools_bloc.dart';
import 'package:garage_spare_parts_application/presentation/inventory/tools/tools_bloc/tools_event.dart';

class AddToolScreen extends StatefulWidget {
  const AddToolScreen({super.key, required this.factoryId});
  final int? factoryId;

  @override
  State<AddToolScreen> createState() => _AddToolScreenState();
}

class _AddToolScreenState extends State<AddToolScreen> {
  final nameCtrl = TextEditingController();
  final typeCtrl = TextEditingController();
  final categoryCtrl = TextEditingController();
  final qtyCtrl = TextEditingController();

  String selectedNature = "PERISHABLE";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Tool"),
        backgroundColor: const Color.fromARGB(255, 3, 53, 97),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: nameCtrl,
                decoration: const InputDecoration(labelText: "Tool Name"),
              ),

              TextField(
                controller: categoryCtrl,
                decoration: const InputDecoration(labelText: "Tool Category"),
              ),

              TextField(
                controller: typeCtrl,
                decoration: const InputDecoration(labelText: "Tool Type"),
              ),

              TextField(
                controller: qtyCtrl,
                decoration: const InputDecoration(labelText: "Quantity"),
                keyboardType: TextInputType.number,
              ),

              const SizedBox(height: 12),

              DropdownButtonFormField<String>(
                value: selectedNature,
                items: const [
                  DropdownMenuItem(
                    value: "PERISHABLE",
                    child: Text("PERISHABLE"),
                  ),
                  DropdownMenuItem(
                    value: "NON_PERISHABLE",
                    child: Text("NON PERISHABLE"),
                  ),
                ],
                onChanged: (value) {
                  setState(() => selectedNature = value!);
                },
                decoration: const InputDecoration(labelText: "Tool Nature"),
              ),

              const SizedBox(height: 24),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 3, 53, 97),
                  minimumSize: const Size(double.infinity, 50),
                ),
                onPressed: () {
                  if (widget.factoryId == null || widget.factoryId == 0) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          "Factory ID not found — please log in again",
                        ),
                      ),
                    );
                    return;
                  }

                  context.read<ToolsBloc>().add(
                    AddToolEvent(
                      toolName: nameCtrl.text.trim(),
                      toolType: typeCtrl.text.trim(),
                      toolCategory: categoryCtrl.text.trim(),
                      quantity: int.tryParse(qtyCtrl.text.trim()) ?? 0,
                      toolNature: selectedNature,
                      factoryId: widget.factoryId!, 
                    ),
                  );

                  Navigator.pop(context, true);
                },

                child: const Text(
                  "Add Tool",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
