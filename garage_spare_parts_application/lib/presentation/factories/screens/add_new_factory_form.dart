import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:garage_spare_parts_application/core/utils/validators.dart';
import 'package:garage_spare_parts_application/domain/entity/factory_entity.dart';
import 'package:garage_spare_parts_application/presentation/factories/bloc/factories_bloc/factory_bloc.dart';
import 'package:garage_spare_parts_application/presentation/factories/bloc/factories_bloc/factory_state.dart';
import 'package:garage_spare_parts_application/presentation/factories/bloc/factories_bloc/factory_event.dart';

class AddFactoryForm extends StatefulWidget {
  const AddFactoryForm({super.key});

  @override
  State<AddFactoryForm> createState() => _AddFactoryFormState();
}

class _AddFactoryFormState extends State<AddFactoryForm> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController addressController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocListener<FactoryBloc, FactoriesState>(
      listener: (context, state) {
        if (state is FactoryCreated) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(state.message)));

          Navigator.pop(context, true);
        }

        if (state is FactoriesError) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      child: Scaffold(
        appBar: AppBar(elevation: 0, title: const Text("Add Factory")),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                buildLabel("Factory Name"),
                buildTextField(
                  controller: nameController,
                  hint: "Enter factory name",
                  validator: AppValidators.factoryName,
                ),
                const SizedBox(height: 20),

                buildLabel("City"),
                buildTextField(
                  controller: cityController,
                  hint: "Enter city",
                  validator: AppValidators.city,
                ),
                const SizedBox(height: 20),

                buildLabel("Address"),
                buildTextField(
                  controller: addressController,
                  hint: "Enter full address",
                  maxLines: 3,
                  validator: AppValidators.address,
                ),
                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 3, 53, 97),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        final factory = FactoryEntity(
                          id: 0,
                          factoryName: nameController.text.trim(),
                          city: cityController.text.trim(),
                          address: addressController.text.trim(),
                        );

                        context
                            .read<FactoryBloc>()
                            .add(CreateFactoryEvent(factory));
                      }
                    },
                    child: const Text(
                      "Submit",
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildLabel(String text) {
    return Text(
      text,
      style: const TextStyle(color: Colors.white70, fontSize: 15),
    );
  }

  Widget buildTextField({
    required TextEditingController controller,
    required String hint,
    required String? Function(String?) validator,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      validator: validator,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        filled: true,
        fillColor: const Color.fromARGB(255, 3, 53, 97),
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white70),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
