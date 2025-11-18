import 'package:garage_spare_parts_application/presentation/dashboard/planthead/planthead_home_screen.dart';
import 'package:go_router/go_router.dart';

import 'package:garage_spare_parts_application/presentation/auth/screens/sign_in_screen.dart';
import 'package:garage_spare_parts_application/presentation/auth/screens/signup_screen.dart';

import 'package:garage_spare_parts_application/presentation/dashboard/owner/factory_owner_home_screen.dart';
import 'package:garage_spare_parts_application/presentation/factories/screens/factory_lists_screen.dart';
import 'package:garage_spare_parts_application/presentation/factories/screens/add_new_factory_form.dart';

import 'package:garage_spare_parts_application/presentation/dashboard/central_officer/central_officer_home_screen.dart';

final GoRouter appRouter = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      name: 'signin',
      builder: (context, state) => const SignInScreen(),
    ),
    GoRoute(
      path: '/signup',
      name: 'signup',
      builder: (context, state) => const SignupScreen(),
    ),

    GoRoute(
      path: '/owner/dashboard',
      name: 'ownerDashboard',
      builder: (context, state) => const FactoryOwnerHomeScreen(),
    ),
    GoRoute(
      path: '/factories',
      name: 'factories',
      builder: (context, state) => const FactoriesListScreen(),
    ),
    GoRoute(
      path: '/add-factory',
      name: 'addFactory',
      builder: (context, state) => const AddFactoryForm(),
    ),

    GoRoute(
      path: '/central/dashboard',
      name: 'centralDashboard',
      builder: (context, state) => const CentralOfficerHomeScreen(),
    ),
    GoRoute(
      path: '/planthead',
      name: 'planthead',
      builder: (context, state) {
        
        return PlantHeadHomeScreen();
      },
    ),
  ],
);
