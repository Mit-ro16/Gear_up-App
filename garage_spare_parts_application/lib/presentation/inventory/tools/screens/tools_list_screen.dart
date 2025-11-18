import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:garage_spare_parts_application/presentation/inventory/tools/tools_bloc/tools_bloc.dart';
import 'package:garage_spare_parts_application/presentation/inventory/tools/tools_bloc/tools_event.dart';
import 'package:garage_spare_parts_application/presentation/inventory/tools/tools_bloc/tools_state.dart';
import 'package:garage_spare_parts_application/presentation/inventory/tools/widgets/tools_widgets/tool_card_widget.dart';
import 'package:get_it/get_it.dart';

import 'add_tool_screen.dart';

class ToolsScreen extends StatefulWidget {
  const ToolsScreen({super.key, required this.factoryId});
  final int factoryId;
 

  @override
  State<ToolsScreen> createState() => _ToolsScreenState();
}

class _ToolsScreenState extends State<ToolsScreen> {
  final TextEditingController searchCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => GetIt.I<ToolsBloc>()..add(FetchTools()),
      child: Builder(
        builder: (context) {
          final toolsBloc = context.read<ToolsBloc>();

          return Scaffold(
            appBar: AppBar(title: const Text("Tools")),

            floatingActionButton: FloatingActionButton(
              backgroundColor: const Color.fromARGB(255, 3, 53, 97),
              child: const Icon(Icons.add, color: Colors.white),
              onPressed: () async {
                final added = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => BlocProvider.value(
                      value: toolsBloc, 
                      child: AddToolScreen(factoryId: widget.factoryId),
                    ),
                  ),
                );

                if (added == true) {
                  toolsBloc.add(FetchTools());
                }
              },
            ),

            body: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  TextField(
                    controller: searchCtrl,
                    decoration: InputDecoration(
                      hintText: "Search tools...",
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onChanged: (value) {
                      if (value.isEmpty) {
                        toolsBloc.add(FetchTools());
                      } else {
                        toolsBloc.add(
                          SearchToolsEvent(
                            query: value,
                            factoryId: widget.factoryId,
                          ),
                        );
                      }
                    },
                  ),

                  const SizedBox(height: 16),

                  Expanded(
                    child: BlocBuilder<ToolsBloc, ToolsState>(
                      builder: (_, state) {
                        if (state is ToolsLoading) {
                          return const Center(
                              child: CircularProgressIndicator());
                        }

                        if (state is ToolsError) {
                          return Center(child: Text(state.message));
                        }

                        if (state is ToolsLoaded) {
                          if (state.tools.isEmpty) {
                            return const Center(child: Text("No tools found"));
                          }

                          return ListView.builder(
                            itemCount: state.tools.length,
                            itemBuilder: (_, index) =>
                                ToolCard(tool: state.tools[index]),
                          );
                        }

                        return const SizedBox();
                      },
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
