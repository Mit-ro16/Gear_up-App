import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:garage_spare_parts_application/data/model/staff_model.dart';
import 'package:garage_spare_parts_application/presentation/staff/bloc/staff_bloc.dart';
import 'package:garage_spare_parts_application/presentation/staff/bloc/staff_event.dart';

class StaffCard extends StatelessWidget {
  final StaffModel staff;

  const StaffCard(this.staff, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 3, 53, 97),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: Colors.white,
            backgroundImage: staff.profileImageURL.isNotEmpty
                ? NetworkImage(staff.profileImageURL)
                : null,
            child: staff.profileImageURL.isEmpty
                ? const Icon(Icons.person, size: 30)
                : null,
          ),

          const SizedBox(width: 16),

          // ✅ Staff details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  staff.fullName,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(staff.email, style: const TextStyle(color: Colors.white70)),
                Text("Factory: ${staff.assignedFactory}",
                    style: const TextStyle(color: Colors.white70)),
                Text("Bay: ${staff.assignedBay}",
                    style: const TextStyle(color: Colors.white70)),
              ],
            ),
          ),

          // ✅ Edit + Delete buttons
          Column(
            children: [
              IconButton(
                icon: const Icon(Icons.edit, color: Colors.white),
                onPressed: () {
                  // TODO: Navigate to Edit Staff Screen
                },
              ),
              IconButton(
                icon: const Icon(Icons.delete, color: Colors.redAccent),
                onPressed: () {
                  _confirmDelete(context, staff.id);
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _confirmDelete(BuildContext context, int id) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Confirm Delete"),
        content: const Text("Are you sure you want to delete this staff member?"),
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
              context.read<StaffBloc>().add(DeleteStaffEvent(id)); // ✅
            },
          ),
        ],
      ),
    );
  }
}
