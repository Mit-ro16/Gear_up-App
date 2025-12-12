import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:garage_spare_parts_application/core/di/di.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';
import 'package:garage_spare_parts_application/core/utils/validators.dart';
import 'package:garage_spare_parts_application/domain/usecase/staff_usecases/add_staff_usecase.dart';

class AddStaffForm extends StatefulWidget {
  final String role;

  const AddStaffForm({super.key, required this.role});

  @override
  State<AddStaffForm> createState() => _AddStaffFormState();
}

class _AddStaffFormState extends State<AddStaffForm> {
  final _formKey = GlobalKey<FormState>();

  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _cityController = TextEditingController();
  final _addressController = TextEditingController();
  final _factoryController = TextEditingController();
  final _bayController = TextEditingController();

  File? _profileImage;
  bool isLoading = false;

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final file = await picker.pickImage(source: ImageSource.gallery);
    if (file != null) {
      setState(() => _profileImage = File(file.path));
    }
  }

  Future<void> _addStaff() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => isLoading = true);
    final addStaffUsecase = di<AddStaffUsecase>();

    final result = await addStaffUsecase.call(
      fullName: _fullNameController.text.trim(),
      email: _emailController.text.trim(),
      userCity: _cityController.text.trim(),
      userAddress: _addressController.text.trim(),
      assignedFactory: _factoryController.text.trim(),
      assignedBay: _bayController.text.trim(),
      profileImageURL: _profileImage?.path ?? "",
      role: widget.role,
    );

    if (!mounted) return;

    result.fold(
      (Failure failure) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text("Error: ${failure.message}")));
      },
      (String message) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(message)));
        Navigator.pop(context, true);
      },
    );

    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Add Staff",
          style: TextStyle(
            color: Color.fromARGB(255, 3, 53, 97),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
            
              GestureDetector(
                onTap: _pickImage,
                child: CircleAvatar(
                  radius: 50,
                  backgroundColor: const Color.fromARGB(255, 3, 53, 97),
                  backgroundImage:
                      _profileImage != null ? FileImage(_profileImage!) : null,
                  child: _profileImage == null
                      ? const Icon(Icons.person, color: Colors.white, size: 50)
                      : null,
                ),
              ),
              const SizedBox(height: 20),

            

              _buildTextField(
                controller: _fullNameController,
                label: "Full Name",
                validator: AppValidators.factoryName, 
              ),

              _buildEmailField(_emailController),

              _buildTextField(
                controller: _cityController,
                label: "City",
                validator: AppValidators.city,
              ),

              _buildTextField(
                controller: _addressController,
                label: "Address",
                validator: AppValidators.address,
              ),

              _buildTextField(
                controller: _factoryController,
                label: "Assigned Factory",
                validator: AppValidators.factoryName,
              ),

              _buildTextField(
                controller: _bayController,
                label: "Assigned Bay",
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Enter Assigned Bay";
                  }
                  final regex = RegExp(r"^[a-zA-Z0-9 ]+$");
                  if (!regex.hasMatch(value.trim())) {
                    return "Bay should be alphanumeric only";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 30),

              isLoading
                  ? const CircularProgressIndicator()
                  : ElevatedButton.icon(
                      onPressed: _addStaff,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 3, 53, 97),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 40, vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      icon: const Icon(Icons.person_add, color: Colors.white),
                      label: const Text(
                        "Add Staff",
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
            ],
          ),
        ),
      ),
    );
  }

  
  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String? Function(String?) validator,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        validator: validator,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
      ),
    );
  }

 
  Widget _buildEmailField(TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        validator: AppValidators.email,
        keyboardType: TextInputType.emailAddress,
        decoration: InputDecoration(
          labelText: "Email",
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
      ),
    );
  }
}
