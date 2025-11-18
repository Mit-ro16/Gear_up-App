import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:garage_spare_parts_application/core/di/di.dart';
import 'package:garage_spare_parts_application/domain/entity/merchandise_entity.dart';
import 'package:garage_spare_parts_application/presentation/merchandise/bloc/merchandise_bloc.dart';
import 'package:garage_spare_parts_application/presentation/merchandise/bloc/merchandise_event.dart';
import 'package:garage_spare_parts_application/presentation/merchandise/bloc/merchandise_state.dart';

class EditMerchandiseForm extends StatefulWidget {
  final MerchandiseEntity item;

  const EditMerchandiseForm({super.key, required this.item});

  @override
  State<EditMerchandiseForm> createState() => _EditMerchandiseFormState();
}

class _EditMerchandiseFormState extends State<EditMerchandiseForm> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController nameController;
  late TextEditingController descController;
  late TextEditingController pointsController;
  late bool inStock;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.item.itemName);
    descController = TextEditingController(text: widget.item.itemDescription);
    pointsController = TextEditingController(
      text: widget.item.pricePoints.toString(),
    );
    inStock = widget.item.inStock;
  }

  @override
  void dispose() {
    nameController.dispose();
    descController.dispose();
    pointsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => di<MerchandiseBloc>(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Edit Merchandise"),
          backgroundColor: const Color.fromARGB(255, 3, 53, 97),
        ),
        body: BlocConsumer<MerchandiseBloc, MerchandiseState>(
          listener: (context, state) {
            if (state is MerchandiseUpdated) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Merchandise updated successfully!"),
                  backgroundColor: Colors.green,
                ),
              );
              Navigator.pop(context, true);
            } else if (state is MerchandiseError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Colors.red,
                ),
              );
            }
          },
          builder: (context, state) {
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: _formKey,
                child: ListView(
                  children: [
                    TextFormField(
                      controller: nameController,
                      decoration: const InputDecoration(
                        labelText: "Item Name",
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) =>
                          value == null || value.isEmpty ? "Required" : null,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: descController,
                      decoration: const InputDecoration(
                        labelText: "Item Description",
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) =>
                          value == null || value.isEmpty ? "Required" : null,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: pointsController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: "Price Points",
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) =>
                          value == null || value.isEmpty ? "Required" : null,
                    ),
                    const SizedBox(height: 16),
                    SwitchListTile(
                      title: const Text("In Stock"),
                      value: inStock,
                      onChanged: (val) => setState(() => inStock = val),
                      activeColor: const Color.fromARGB(255, 3, 53, 97),
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton.icon(
                      icon: const Icon(Icons.save, color: Colors.white),
                      label: Text(
                        state is MerchandiseLoading
                            ? "Updating..."
                            : "Update Merchandise",
                        style: const TextStyle(color: Colors.white),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 3, 53, 97),
                        minimumSize: const Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: state is MerchandiseLoading
                          ? null
                          : () {
                              if (_formKey.currentState!.validate()) {
                                context.read<MerchandiseBloc>().add(
                                  UpdateMerchandiseEvent(
                                    id: widget.item.id,
                                    itemName: nameController.text.trim(),
                                    itemDescription: descController.text.trim(),
                                    pricePoints: int.parse(
                                      pointsController.text,
                                    ),
                                    inStock: inStock,
                                  ),
                                );
                              }
                            },
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
