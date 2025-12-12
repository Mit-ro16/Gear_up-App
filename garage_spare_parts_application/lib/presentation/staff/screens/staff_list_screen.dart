import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:garage_spare_parts_application/presentation/staff/screens/add_staff_form.dart';
import 'package:garage_spare_parts_application/presentation/staff/widgets/staff_card_widget.dart';
import 'package:get_it/get_it.dart';

import 'package:garage_spare_parts_application/presentation/staff/bloc/staff_bloc.dart';
import 'package:garage_spare_parts_application/presentation/staff/bloc/staff_event.dart';
import 'package:garage_spare_parts_application/presentation/staff/bloc/staff_state.dart';

class StaffListScreen extends StatefulWidget {
  const StaffListScreen({super.key, required this.category});
  final String category;

  @override
  State<StaffListScreen> createState() => _StaffListScreenState();
}

class _StaffListScreenState extends State<StaffListScreen> {
  final TextEditingController searchController = TextEditingController();

  String _mapCategoryToRole(String category) {
    switch (category) {
      case "Plant Head":
        return "PLANT_HEAD";
      case "Chief":
        return "CHIEF_SUPERVISOR";
      case "Workers":
        return "WORKER";
      case "Central Offices":
        return "CENTRAL_OFFICER";
      default:
        return "";
    }
  }

  @override
  Widget build(BuildContext context) {
    final role = _mapCategoryToRole(widget.category);

    return BlocProvider(
      create: (_) => GetIt.I<StaffBloc>()..add(FetchStaff(role)),
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            widget.category,
            style: const TextStyle(color: Color.fromARGB(255, 3, 53, 97)),
          ),
          backgroundColor: Colors.white,
          elevation: 0,
        ),

        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: TextField(
                controller: searchController,
                decoration: InputDecoration(
                  hintText: "Search ${widget.category}...",
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onChanged: (value) {
                  final bloc = context.read<StaffBloc>();
                  if (value.isEmpty) {
                    bloc.add(FetchStaff(role));
                  } else {
                    bloc.add(SearchStaffEvent(value, role));
                  }
                },
              ),
            ),

            Expanded(
              child: BlocBuilder<StaffBloc, StaffState>(
                builder: (context, state) {
                  if (state is StaffLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (state is StaffError) {
                    return Center(
                      child: Text(
                        state.message,
                        style: const TextStyle(color: Colors.red),
                      ),
                    );
                  }

                  if (state is StaffLoaded) {
                    if (state.staff.isEmpty) {
                      return const Center(child: Text("No staff found"));
                    }

                    return ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: state.staff.length,
                      itemBuilder: (_, index) {
                        final member = state.staff[index];
                        return StaffCard(member);
                      },
                    );
                  }

                  return const SizedBox();
                },
              ),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton.extended(
          backgroundColor: const Color.fromARGB(255, 3, 53, 97),
          icon: const Icon(Icons.add, color: Colors.white),
          label: const Text("Add Staff", style: TextStyle(color: Colors.white)),
          onPressed: () async {
            final role = _mapCategoryToRole(widget.category);
            final result = await Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => AddStaffForm(role: role)),
            );

            if (result == true && context.mounted) {
              context.read<StaffBloc>().add(FetchStaff(role));
            }
          },
        ),
      ),
    );
  }
}
