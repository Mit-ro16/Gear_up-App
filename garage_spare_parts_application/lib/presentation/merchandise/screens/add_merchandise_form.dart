import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:garage_spare_parts_application/core/di/di.dart';
import 'package:garage_spare_parts_application/presentation/merchandise/bloc/merchandise_bloc.dart';
import 'package:garage_spare_parts_application/presentation/merchandise/bloc/merchandise_event.dart';
import 'package:garage_spare_parts_application/presentation/merchandise/bloc/merchandise_state.dart';

class AddMerchandiseForm extends StatefulWidget {
  const AddMerchandiseForm({super.key});

  @override
  State<AddMerchandiseForm> createState() => _AddMerchandiseFormState();
}

class _AddMerchandiseFormState extends State<AddMerchandiseForm> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController descController = TextEditingController();
  final TextEditingController pointsController = TextEditingController();
  bool inStock = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Merchandise"),
        backgroundColor: const Color.fromARGB(255, 3, 53, 97),
      ),
      body: BlocProvider(
        create: (_) => di<MerchandiseBloc>(),
        child: BlocConsumer<MerchandiseBloc, MerchandiseState>(
          listener: (context, state) {
            if (state is MerchandiseAdded) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message)),
              );
              Navigator.pop(context, true);
            } else if (state is MerchandiseError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message)),
              );
            }
          },
          builder: (context, state) {
            return Padding(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    TextFormField(
                      controller: nameController,
                      decoration: const InputDecoration(labelText: "Item Name"),
                      validator: (val) =>
                          val == null || val.isEmpty ? "Required" : null,
                    ),
                    TextFormField(
                      controller: descController,
                      decoration:
                          const InputDecoration(labelText: "Item Description"),
                      validator: (val) =>
                          val == null || val.isEmpty ? "Required" : null,
                    ),
                    TextFormField(
                      controller: pointsController,
                      decoration:
                          const InputDecoration(labelText: "Price Points"),
                      keyboardType: TextInputType.number,
                      validator: (val) =>
                          val == null || val.isEmpty ? "Required" : null,
                    ),
                    SwitchListTile(
                      title: const Text("In Stock"),
                      value: inStock,
                      onChanged: (val) => setState(() => inStock = val),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: state is MerchandiseLoading
                          ? null
                          : () {
                              if (_formKey.currentState!.validate()) {
                                context.read<MerchandiseBloc>().add(
                                      AddMerchandiseEvent(
                                        itemName: nameController.text.trim(),
                                        itemDescription:
                                            descController.text.trim(),
                                        pricePoints:
                                            int.parse(pointsController.text),
                                        inStock: inStock,
                                      ),
                                    );
                              }
                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            const Color.fromARGB(255, 3, 53, 97),
                        minimumSize: const Size(double.infinity, 50),
                      ),
                      child: state is MerchandiseLoading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text(
                              "Add Merchandise",
                              style: TextStyle(color: Colors.white),
                            ),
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
