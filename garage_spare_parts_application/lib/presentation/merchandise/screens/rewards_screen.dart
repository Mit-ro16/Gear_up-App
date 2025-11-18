import 'package:flutter/material.dart';
import 'package:garage_spare_parts_application/core/constants/string_constants.dart';
import 'package:garage_spare_parts_application/presentation/member/widgets/view_members_card.dart';
import 'package:garage_spare_parts_application/presentation/merchandise/widgets/view_merchandise_card.dart';
import 'package:garage_spare_parts_application/presentation/merchandise/widgets/view_redemtion_history_card.dart';


class RewardsScreen extends StatefulWidget {
  const RewardsScreen({super.key});

  @override
  State<RewardsScreen> createState() => _RewardsScreenState();
}

class _RewardsScreenState extends State<RewardsScreen> {
  String selectedCategory = StringConstants.membersTab;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              StringConstants.rewardsSectionTitle,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 3, 53, 97),
              ),
            ),
            const SizedBox(height: 16),
            _buildChipsRow(),
            const SizedBox(height: 16),
            Expanded(child: _buildContent()),
          ],
        ),
      ),
    );
  }

  Widget _buildChipsRow() {
    final categories = [
      StringConstants.membersTab,
      StringConstants.merchandiseTab,
      StringConstants.redemptionTab,
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: categories.map((category) {
        final isSelected = selectedCategory == category;
        return Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: ChoiceChip(
              label: Text(
                category,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: isSelected
                      ? Colors.white
                      : const Color.fromARGB(255, 3, 53, 97),
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
              selected: isSelected,
              selectedColor: const Color.fromARGB(255, 3, 53, 97),
              backgroundColor: Colors.grey[200],
              onSelected: (_) => setState(() => selectedCategory = category),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildContent() {
    switch (selectedCategory) {
      case StringConstants.membersTab:
        return const ViewMembersCard();
      case StringConstants.merchandiseTab:
        return const ViewMerchandiseCard();
      default:
        return const ViewRedemtionHistory();
    }
  }
}
