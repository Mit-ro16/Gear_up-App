import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:garage_spare_parts_application/presentation/inventory/tools/tools_bloc/tools_bloc.dart';
import 'package:garage_spare_parts_application/presentation/inventory/tools/tools_bloc/tools_event.dart';
class ToolCard extends StatelessWidget {
  final dynamic tool;

  const ToolCard({required this.tool, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 3, 53, 97),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ✅ Top Row: Tool name + edit/delete buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                tool.toolName,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit, color: Colors.white),
                    onPressed: () {
                      _openEditDialog(context, tool);
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.redAccent),
                    onPressed: () {
                      _confirmDelete(context, tool.id.toString());
                    },
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 8),
          Text("Category: ${tool.toolCategory}",
              style: const TextStyle(color: Colors.white70)),
          Text("Type: ${tool.toolType}",
              style: const TextStyle(color: Colors.white70)),
          Text("Nature: ${tool.toolNature}",
              style: const TextStyle(color: Colors.white70)),
          Text("Factory: ${tool.factoryName}",
              style: const TextStyle(color: Colors.white70)),
          Text("Quantity: ${tool.quantity}",
              style: const TextStyle(color: Colors.white70)),
        ],
      ),
    );
  }

  // ✅ DELETE TOOL CONFIRMATION
  void _confirmDelete(BuildContext context, String id) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Delete Tool"),
        content: const Text("Are you sure you want to delete this tool?"),
        actions: [
          TextButton(
            child: const Text("Cancel"),
            onPressed: () => Navigator.pop(context),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text("Delete"),
            onPressed: () {
              Navigator.pop(context);
              context.read<ToolsBloc>().add(DeleteToolEvent());
            },
          ),
        ],
      ),
    );
  }

  // ✅ EDIT TOOL DIALOG
  void _openEditDialog(BuildContext context, dynamic tool) {
    final nameCtrl = TextEditingController(text: tool.toolName);
    final categoryCtrl = TextEditingController(text: tool.toolCategory);
    final typeCtrl = TextEditingController(text: tool.toolType);
    final natureCtrl = TextEditingController(text: tool.toolNature);
    final factoryCtrl = TextEditingController(text: tool.factoryName);
    final qtyCtrl = TextEditingController(text: tool.quantity.toString());

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Edit Tool"),
        content: SingleChildScrollView(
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
                controller: natureCtrl,
                decoration: const InputDecoration(labelText: "Tool Nature"),
              ),
              TextField(
                controller: factoryCtrl,
                decoration: const InputDecoration(labelText: "Factory Name"),
              ),
              TextField(
                controller: qtyCtrl,
                decoration: const InputDecoration(labelText: "Quantity"),
                keyboardType: TextInputType.number,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            child: const Text("Cancel"),
            onPressed: () => Navigator.pop(context),
          ),
          ElevatedButton(
            child: const Text("Update"),
            onPressed: () {
              // context.read<ToolsBloc>().add(
              //       UpdateToolEvent(
              //         tool.id.toString(),
              //         nameCtrl.text,
              //         categoryCtrl.text,
              //         typeCtrl.text,
              //         natureCtrl.text,
              //         factoryCtrl.text,
              //         int.tryParse(qtyCtrl.text) ?? 0,
              //       ),
              //     );

              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}
