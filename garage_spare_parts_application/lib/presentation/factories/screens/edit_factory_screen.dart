import 'package:flutter/material.dart';
import 'package:garage_spare_parts_application/data/model/factory_model.dart';
import 'package:garage_spare_parts_application/domain/entity/factory_entity.dart';
import 'package:garage_spare_parts_application/presentation/factories/bloc/factories_bloc/factory_bloc.dart';
import 'package:garage_spare_parts_application/presentation/factories/bloc/factories_bloc/factory_event.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EditFactoryScreen extends StatefulWidget {
  final FactoryModel factory;

  const EditFactoryScreen({super.key, required this.factory});

  @override
  State<EditFactoryScreen> createState() => _EditFactoryScreenState();
}

class _EditFactoryScreenState extends State<EditFactoryScreen> {
  late TextEditingController nameController;
  late TextEditingController cityController;
  late TextEditingController addressController;

  @override
  void initState() {
    nameController = TextEditingController(text: widget.factory.factoryName);
    cityController = TextEditingController(text: widget.factory.city);
    addressController = TextEditingController(text: widget.factory.address);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Factory")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: "Factory Name"),
            ),
            TextField(
              controller: cityController,
              decoration: const InputDecoration(labelText: "City"),
            ),
            TextField(
              controller: addressController,
              decoration: const InputDecoration(labelText: "Address"),
            ),
            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                context.read<FactoryBloc>().add(
                  UpdateFactoryEvent(
                    widget.factory.id,
                    FactoryEntity(
                      id: 0,
                      factoryName: nameController.text,
                      city: cityController.text,
                      address: addressController.text,
                    ),
                  ),
                );
                Navigator.pop(context);
              },
              child: const Text("Update"),
            ),
          ],
        ),
      ),
    );
  }
}
