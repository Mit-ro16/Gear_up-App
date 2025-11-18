import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:garage_spare_parts_application/core/di/di.dart';
import 'package:garage_spare_parts_application/presentation/merchandise/bloc/merchandise_bloc.dart';
import 'package:garage_spare_parts_application/presentation/merchandise/bloc/merchandise_event.dart';
import 'package:garage_spare_parts_application/presentation/merchandise/bloc/merchandise_state.dart';
import 'package:garage_spare_parts_application/presentation/merchandise/screens/add_merchandise_form.dart';
import 'package:garage_spare_parts_application/presentation/merchandise/screens/edit_merchandise_form.dart';

class ViewMerchandiseCard extends StatelessWidget {
  const ViewMerchandiseCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => di<MerchandiseBloc>()..add(FetchMerchandiseEvent()),
      child: BlocConsumer<MerchandiseBloc, MerchandiseState>(
        listener: (context, state) {
          if (state is MerchandiseDeleted || state is MerchandiseUpdated) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  state is MerchandiseDeleted
                      ? 'Deleted successfully'
                      : 'Updated successfully',
                ),
              ),
            );
            context.read<MerchandiseBloc>().add(FetchMerchandiseEvent());
          }
        },
        builder: (context, state) {
          if (state is MerchandiseLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is MerchandiseLoaded) {
            if (state.items.isEmpty) {
              return const Center(child: Text("No merchandise found"));
            }

            return Column(
              children: [
                Expanded(
                  child: GridView.builder(
                    itemCount: state.items.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 0.9,
                    ),
                    itemBuilder: (context, index) {
                      final item = state.items[index];
                      return Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 3, 53, 97),
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15),
                              blurRadius: 5,
                              offset: const Offset(2, 3),
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.card_giftcard,
                              color: Colors.white,
                              size: 40,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              item.itemName,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "Points: ${item.pricePoints}",
                              style: const TextStyle(color: Colors.white70),
                            ),
                            Text(
                              item.inStock ? "In Stock" : "Out of Stock",
                              style: TextStyle(
                                color: item.inStock
                                    ? Colors.green
                                    : Colors.red,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                ElevatedButton.icon(
                                  onPressed: () async {
                                    final result = await Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => EditMerchandiseForm(item: item),
                                      ),
                                    );
                                    if (result == true && context.mounted) {
                                      context.read<MerchandiseBloc>().add(FetchMerchandiseEvent());
                                    }
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.blueAccent,
                                    minimumSize: const Size(60, 35),
                                    padding: const EdgeInsets.symmetric(horizontal: 8),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                  icon: const Icon(Icons.edit, size: 16, color: Colors.white),
                                  label: const Text("Edit", style: TextStyle(color: Colors.white, fontSize: 12)),
                                ),
                                const SizedBox(width: 8),
                                ElevatedButton.icon(
                                  onPressed: () {
                                    _confirmDelete(context, item.id);
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.redAccent,
                                    minimumSize: const Size(60, 35),
                                    padding: const EdgeInsets.symmetric(horizontal: 8),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                  icon: const Icon(Icons.delete, size: 16, color: Colors.white),
                                  label: const Text("Delete", style: TextStyle(color: Colors.white, fontSize: 12)),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 10),
                Center(
                  child: ElevatedButton.icon(
                    onPressed: () async {
                      final result = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const AddMerchandiseForm(),
                        ),
                      );
                      if (result == true && context.mounted) {
                        context.read<MerchandiseBloc>().add(FetchMerchandiseEvent());
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 3, 53, 97),
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    icon: const Icon(Icons.add, color: Colors.white),
                    label: const Text("Add Merchandise", style: TextStyle(color: Colors.white, fontSize: 15)),
                  ),
                ),
                const SizedBox(height: 10),
              ],
            );
          } else if (state is MerchandiseError) {
            return Center(
              child: Text(state.message, style: const TextStyle(color: Colors.red)),
            );
          } else {
            return const SizedBox();
          }
        },
      ),
    );
  }

  void _confirmDelete(BuildContext context, int id) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Confirm Delete"),
        content: const Text("Are you sure you want to delete this merchandise?"),
        actions: [
          TextButton(
            child: const Text("Cancel"),
            onPressed: () => Navigator.pop(context),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
            child: const Text("Delete", style: TextStyle(color: Colors.white)),
            onPressed: () {
              Navigator.pop(context);
              context.read<MerchandiseBloc>().add(DeleteMerchandiseEvent(id));
            },
          ),
        ],
      ),
    );
  }
}
