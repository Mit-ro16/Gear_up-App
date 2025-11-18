import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:garage_spare_parts_application/core/constants/string_constants.dart';
import 'package:garage_spare_parts_application/core/utils/validators.dart';
import 'package:garage_spare_parts_application/presentation/auth/bloc/signin_bloc/signin_bloc.dart';
import 'package:garage_spare_parts_application/presentation/auth/bloc/signin_bloc/signin_event.dart';
import 'package:garage_spare_parts_application/presentation/auth/bloc/signin_bloc/signin_state.dart';
import 'package:go_router/go_router.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: BlocConsumer<SigninBloc, SigninState>(
        listener: (context, state) {
          if (state is SigninSuccess) {
            final role = state.userRole;

            final userName = state.userName ?? "User";

            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text("Welcome back, $userName!")));
            //TODO(Mitali): Use enum classes provided by dart for filters/roles etc.
            switch (role) {
              case "OWNER":
                context.go('/owner/dashboard');
                break;

              case "CENTRAL_OFFICER":
                context.go('/central/dashboard');
                break;

              case "PLANT_HEAD":
                // Navigator.pushReplacement(
                //   context,
                //   MaterialPageRoute(
                //     builder: (_) => PlantHeadHomeScreen(factoryId: factoryId ?? 0),
                //   ),
                // );
                context.go('/planthead');
                break;

              case "CHIEF_SUPERVISOR":
                // Navigator.pushReplacement(
                //   context,
                //   MaterialPageRoute(
                //     builder: (_) =>
                //         ChiefSupervisorHomeScreen(factoryId: factoryId ?? 0),
                //   ),
                // );
                break;

              case "WORKER":
                // Navigator.pushReplacement(
                //   context,
                //   MaterialPageRoute(
                //     builder: (_) => WorkerHomeScreen(factoryId: factoryId ?? 0),
                //   ),
                // );
                break;

              case "DISTRIBUTOR":
                // Navigator.pushReplacement(
                //   context,
                //   MaterialPageRoute(builder: (_) => const DistributorHomeScreen()),
                // );
                break;

              case "CUSTOMER":
                // Navigator.pushReplacement(
                //   context,
                //   MaterialPageRoute(builder: (_) => const CustomerHomeScreen()),
                // );
                break;

              default:
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(const SnackBar(content: Text("Unknown role")));
            }
          } else if (state is SigninFailure) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },

        builder: (context, state) {
          bool isLoading = state is SigninLoading;

          return Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    StringConstants.welcomeBack,
                    style: TextStyle(
                      fontSize: 30,
                      color: Color.fromARGB(255, 3, 53, 97),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Form(
                    key: formKey,
                    child: Column(
                      children: [
                        TextFormField(
                          controller: emailController,
                          decoration: const InputDecoration(
                            labelText: StringConstants.email,
                            prefixIcon: Icon(Icons.email),
                            border: OutlineInputBorder(),
                          ),
                          validator: AppValidators.email,
                        ),
                        const SizedBox(height: 20),
                        TextFormField(
                          controller: passwordController,
                          obscureText: true,
                          decoration: const InputDecoration(
                            labelText: StringConstants.password,
                            prefixIcon: Icon(Icons.lock),
                            border: OutlineInputBorder(),
                          ),
                          validator: AppValidators.password,
                        ),
                        const SizedBox(height: 30),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color.fromARGB(
                                255,
                                3,
                                53,
                                97,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            onPressed: isLoading
                                ? null
                                : () {
                                    if (formKey.currentState!.validate()) {
                                      context.read<SigninBloc>().add(
                                        SignInEvent(
                                          emailController.text.trim(),
                                          passwordController.text.trim(),
                                        ),
                                      );
                                    }
                                  },
                            child: isLoading
                                ? const CircularProgressIndicator(
                                    color: Colors.white,
                                  )
                                : const Text(
                                    StringConstants.signIn,
                                    style: TextStyle(
                                      fontSize: 18,
                                      color: Colors.white,
                                    ),
                                  ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(StringConstants.noAccount),
                            TextButton(
                              onPressed: () {
                                context.go('/signup');
                              },
                              child: const Text(
                                StringConstants.distributorSiginup,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
