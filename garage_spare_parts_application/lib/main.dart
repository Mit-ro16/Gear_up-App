import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:garage_spare_parts_application/core/di/di.dart';
import 'package:garage_spare_parts_application/core/navigation/router/go_router.dart';
import 'package:garage_spare_parts_application/presentation/auth/bloc/signin_bloc/signin_bloc.dart';
import 'package:garage_spare_parts_application/presentation/auth/bloc/signup_bloc/signup_bloc.dart';
import 'package:garage_spare_parts_application/presentation/factories/bloc/factories_bloc/factory_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await initDependencies();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO(Mitali): for better understanding and readability of the code, it is better to use the blocproviders in the inner files
    // instead of using it in the main file.
    // in main we will keep anything that impacts the full app, like the router, the theme, the locale, etc.

    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => di<SigninBloc>()),
        BlocProvider(create: (_) => di<SignupBloc>()),
        BlocProvider(create: (_) => di<FactoryBloc>()),
      ],
      child: Builder(
        builder: (context) {
          return MaterialApp.router(
            title: 'Flutter Demo',
            debugShowCheckedModeBanner: false,
            routerConfig: appRouter,
          );
        },
      ),
    );
  }
}
