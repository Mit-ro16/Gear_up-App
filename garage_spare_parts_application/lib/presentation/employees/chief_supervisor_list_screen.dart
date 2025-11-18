import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:garage_spare_parts_application/presentation/staff/screens/add_staff_form.dart';
import 'package:garage_spare_parts_application/presentation/staff/widgets/staff_card_widget.dart';
import 'package:get_it/get_it.dart';

import 'package:garage_spare_parts_application/presentation/staff/bloc/staff_bloc.dart';
import 'package:garage_spare_parts_application/presentation/staff/bloc/staff_event.dart';
import 'package:garage_spare_parts_application/presentation/staff/bloc/staff_state.dart';

class ChiefSupervisorListScreen extends StatefulWidget {
  const ChiefSupervisorListScreen({super.key});

  @override
  State<ChiefSupervisorListScreen> createState() =>
      _ChiefSupervisorListScreenState();
}

class _ChiefSupervisorListScreenState extends State<ChiefSupervisorListScreen> {
  final TextEditingController searchController = TextEditingController();

  final String role = "CHIEF_SUPERVISOR";

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => GetIt.I<StaffBloc>()..add(FetchStaff(role)),
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            "Chief Supervisor",
            style: TextStyle(
              color: Color.fromARGB(255, 3, 53, 97),
              fontWeight: FontWeight.bold,
            ),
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
                  hintText: "Search Chief Supervisor...",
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
                      return const Center(
                        child: Text("No Chief Supervisor found"),
                      );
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
          label: const Text(
            "Add Chief Supervisor",
            style: TextStyle(color: Colors.white),
          ),
          onPressed: () async {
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
