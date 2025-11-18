import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:garage_spare_parts_application/core/di/di.dart';
import 'package:garage_spare_parts_application/presentation/factories/bloc/factories_bloc/factory_bloc.dart';
import 'package:garage_spare_parts_application/presentation/factories/bloc/factories_bloc/factory_event.dart';
import 'package:garage_spare_parts_application/presentation/factories/bloc/factories_bloc/factory_state.dart';
import 'package:garage_spare_parts_application/presentation/factories/screens/add_new_factory_form.dart';
import 'package:garage_spare_parts_application/presentation/factories/screens/edit_factory_screen.dart';
import 'package:garage_spare_parts_application/presentation/inventory/screens/inventory_screen.dart';
import 'package:garage_spare_parts_application/data/model/factory_model.dart';
import 'package:garage_spare_parts_application/data/datasources/local/shared_prefrences/shared_prefrences.dart';

class FactoriesListScreen extends StatefulWidget {
  final bool isCentralOfficer;

  const FactoriesListScreen({super.key, this.isCentralOfficer = false});

  @override
  State<FactoriesListScreen> createState() => _FactoriesListScreenState();
}

class _FactoriesListScreenState extends State<FactoriesListScreen> {
  final TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => di<FactoryBloc>()..add(FetchFactories()),
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            widget.isCentralOfficer ? "All Factories" : "My Factories",
          ),
        ),

        floatingActionButton: widget.isCentralOfficer
            ? null
            : FloatingActionButton(
                backgroundColor: Colors.blue,
                child: const Icon(Icons.add, size: 28),
                onPressed: () async {
                  final result = await Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const AddFactoryForm()),
                  );

                  if (result == true) {
                    context.read<FactoryBloc>().add(FetchFactories());
                  }
                },
              ),

        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              TextField(
                controller: searchController,
                decoration: InputDecoration(
                  hintText: "Search factories...",
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onChanged: (value) {
                  if (value.isEmpty) {
                    context.read<FactoryBloc>().add(FetchFactories());
                  } else {
                    context.read<FactoryBloc>().add(
                      SearchFactoriesEvent(value),
                    );
                  }
                },
              ),

              const SizedBox(height: 16),

              Expanded(
                child: BlocBuilder<FactoryBloc, FactoriesState>(
                  builder: (context, state) {
                    if (state is FactoriesLoading) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (state is FactoriesError) {
                      return Center(
                        child: Text(
                          state.message,
                          style: const TextStyle(color: Colors.red),
                        ),
                      );
                    }

                    if (state is FactoriesLoaded) {
                      if (state.factories.isEmpty) {
                        return const Center(
                          child: Text(
                            "No factories found",
                            style: TextStyle(fontSize: 16),
                          ),
                        );
                      }

                      return ListView.builder(
                        itemCount: state.factories.length,
                        itemBuilder: (context, index) {
                          final factory = state.factories[index];
                          return FactoryCard(
                            factory: factory,
                            isCentralOfficer: widget.isCentralOfficer,
                          );
                        },
                      );
                    }

                    return const SizedBox();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class FactoryCard extends StatelessWidget {
  final FactoryModel factory;
  final bool isCentralOfficer;

  const FactoryCard({
    super.key,
    required this.factory,
    required this.isCentralOfficer,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isCentralOfficer
          ? null
          : () async {
              // ✅ Save the integer id directly
              await SharedPrefs.saveFactoryId(factory.id);

              // Navigate to inventory
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => InventoryScreen(
                    factoryId: factory.id,
                    userRole: "FACTORY_OWNER",
                  ),
                ),
              );
            },

      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 3, 53, 97),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  factory.factoryName,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                if (!isCentralOfficer)
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.white),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => BlocProvider.value(
                                value: context.read<FactoryBloc>(),
                                child: EditFactoryScreen(factory: factory),
                              ),
                            ),
                          );
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.redAccent),
                        onPressed: () {
                          _confirmDelete(context, factory.id);
                        },
                      ),
                    ],
                  ),
              ],
            ),

            const SizedBox(height: 6),
            Text(factory.city, style: const TextStyle(color: Colors.white70)),
            const SizedBox(height: 6),
            Text(
              factory.address,
              style: const TextStyle(color: Colors.white70),
            ),
          ],
        ),
      ),
    );
  }

  void _confirmDelete(BuildContext context, int id) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Confirm Delete"),
        content: const Text("Are you sure you want to delete this factory?"),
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
              context.read<FactoryBloc>().add(DeleteFactoryEvent(id));
            },
          ),
        ],
      ),
    );
  }
}
