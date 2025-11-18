import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:garage_spare_parts_application/core/constants/string_constants.dart';
import 'package:garage_spare_parts_application/presentation/auth/bloc/signup_bloc/signup_bloc.dart';
import 'package:garage_spare_parts_application/presentation/auth/bloc/signup_bloc/signup_event.dart';
import 'package:garage_spare_parts_application/presentation/auth/bloc/signup_bloc/signup_state.dart';
import 'package:garage_spare_parts_application/presentation/auth/widgets/button.dart';
import 'package:garage_spare_parts_application/presentation/auth/widgets/custom_textfield.dart';
import 'package:garage_spare_parts_application/presentation/auth/widgets/heading_details_section.dart';
import 'package:go_router/go_router.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final formKey = GlobalKey<FormState>();
  final fullNameController = TextEditingController();
  final emailController = TextEditingController();
  final businessNameController = TextEditingController();
  final businessRegistrationNumberController = TextEditingController();
  final addressController = TextEditingController();
  final cityController = TextEditingController();
  final pincodeController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: BlocConsumer<SignupBloc, SignupState>(
        listener: (context, state) {
          if (state is SignupSuccess) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(const SnackBar(content: Text("Signup successful")));
            context.go('/'); 
          } else if (state is SignupFailure) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.errorMessage)));
          }
        },
        builder: (context, state) {
          final isLoading = state is SignupLoading;
          return Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 30),
              child: Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Text(
                        StringConstants.createDistributorAccount,
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: const Color.fromARGB(255, 3, 53, 97),
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),
                    const HeadingDetailsSection(
                      title: StringConstants.personalDetails,
                    ),
                    const SizedBox(height: 10),
                    CustomTextField(
                      controller: fullNameController,
                      labelText: StringConstants.fullName,
                      prefixIcon: Icons.person,
                      validator: (value) => value!.isEmpty
                          ? StringConstants.fullNameRequired
                          : null,
                    ),
                    const SizedBox(height: 20),
                    CustomTextField(
                      controller: emailController,
                      labelText: StringConstants.email,
                      prefixIcon: Icons.email,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return StringConstants.emailRequired;
                        }
                        if (!RegExp(
                          r'^[\w-]+@([\w-]+\.)+[\w-]{2,4}$',
                        ).hasMatch(value)) {
                          return StringConstants.validEmail;
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 25),
                    const HeadingDetailsSection(
                      title: StringConstants.businessDetails,
                    ),
                    const SizedBox(height: 10),
                    CustomTextField(
                      controller: businessNameController,
                      labelText: StringConstants.businessName,
                      prefixIcon: Icons.business,
                      validator: (value) => value!.isEmpty
                          ? StringConstants.businessNameRequired
                          : null,
                    ),
                    const SizedBox(height: 20),
                    CustomTextField(
                      controller: businessRegistrationNumberController,
                      labelText: StringConstants.businessRegistrationNumber,
                      prefixIcon: Icons.business,
                      validator: (value) => value!.isEmpty
                          ? StringConstants.businessRegistrationnumberRequired
                          : null,
                    ),
                    const SizedBox(height: 25),
                    const HeadingDetailsSection(
                      title: StringConstants.addressDetails,
                    ),
                    const SizedBox(height: 10),
                    CustomTextField(
                      controller: cityController,
                      labelText: StringConstants.city,
                      prefixIcon: Icons.location_city,
                      validator: (value) =>
                          value!.isEmpty ? StringConstants.cityRequired : null,
                    ),
                    const SizedBox(height: 20),
                    CustomTextField(
                      controller: addressController,
                      labelText: StringConstants.address,
                      prefixIcon: Icons.location_on,
                      validator: (value) => value!.isEmpty
                          ? StringConstants.addressRequired
                          : null,
                    ),
                    const SizedBox(height: 20),
                    const HeadingDetailsSection(
                      title: StringConstants.securityDetails,
                    ),
                    const SizedBox(height: 10),
                    CustomTextField(
                      controller: passwordController,
                      labelText: StringConstants.password,
                      prefixIcon: Icons.lock,
                      obscureText: true,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return StringConstants.passwordRequired;
                        }
                        if (value.length < 6) {
                          return StringConstants.passwordMinLength;
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),
                    CustomTextField(
                      controller: confirmPasswordController,
                      labelText: StringConstants.confirmPassword,
                      prefixIcon: Icons.lock,
                      obscureText: true,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return StringConstants.confirmPassword;
                        }
                        if (value != passwordController.text) {
                          return StringConstants.passwordMismatch;
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 30),
                    Button(
                      label: StringConstants.signUp,
                      isLoading: isLoading,
                      onPressed: () {
                        if (formKey.currentState!.validate()) {
                          context.read<SignupBloc>().add(
                            SignUpEvent(
                              fullNameController.text.trim(),
                              emailController.text.trim(),
                              businessNameController.text.trim(),
                              businessRegistrationNumberController.text.trim(),
                              cityController.text.trim(),
                              addressController.text.trim(),
                              passwordController.text.trim(),
                              confirmPasswordController.text.trim(),
                            ),
                          );
                        }
                      },
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
