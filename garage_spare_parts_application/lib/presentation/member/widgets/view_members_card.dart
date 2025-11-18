import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:garage_spare_parts_application/core/di/di.dart';
import 'package:garage_spare_parts_application/presentation/member/bloc/member_bloc.dart';
import 'package:garage_spare_parts_application/presentation/member/bloc/member_event.dart';
import 'package:garage_spare_parts_application/presentation/member/bloc/member_state.dart';

class ViewMembersCard extends StatelessWidget {
  const ViewMembersCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => di<MemberBloc>()..add(FetchMembersEvent()),
      child: BlocBuilder<MemberBloc, MemberState>(
        builder: (context, state) {
          if (state is MemberLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is MemberLoaded) {
            if (state.members.isEmpty) {
              return const Center(child: Text("No members found"));
            }

            return ListView.builder(
              itemCount: state.members.length,
              itemBuilder: (context, index) {
                final m = state.members[index];
                return Card(
                  elevation: 3,
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: ListTile(
                    leading: const Icon(
                      Icons.person,
                      color: Color.fromARGB(255, 3, 53, 97),
                    ),
                    title: Text(m.distributorName),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Email: ${m.distributorEmail}"),
                        Text("Total Points: ${m.totalPoints}"),
                        Text("Redeemed Item: ${m.redeemedItem}"),
                        Text("Points Used: ${m.pointsUsed}"),
                        Text("Item Shipped: ${m.itemShipped ? "Yes" : "No"}"),
                        Text("Message: ${m.message}"),
                      ],
                    ),
                  ),
                );
              },
            );
          } else if (state is MemberError) {
            return Center(
              child: Text(
                state.message,
                style: const TextStyle(color: Colors.red),
              ),
            );
          } else {
            return const SizedBox();
          }
        },
      ),
    );
  }
}
