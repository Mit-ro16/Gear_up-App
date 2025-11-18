import 'package:flutter/material.dart';

class ViewRedemtionHistory extends StatelessWidget {
  const ViewRedemtionHistory({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        ListTile(
          leading: Icon(Icons.history, color: Color.fromARGB(255, 3, 53, 97)),
          title: Text("Redeemed: Tool Kit"),
          subtitle: Text("Date: 10 Nov 2025 - 500 pts"),
        ),
        ListTile(
          leading: Icon(Icons.history, color: Color.fromARGB(255, 3, 53, 97)),
          title: Text("Redeemed: Gloves Set"),
          subtitle: Text("Date: 05 Nov 2025 - 150 pts"),
        ),
      ],
    );
  }
}
