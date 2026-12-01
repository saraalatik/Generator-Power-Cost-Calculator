import 'package:flutter/material.dart';

import 'app_colors.dart';

class CheapestOption extends StatelessWidget {
  final String cheapest;
  final double savings;
  const CheapestOption({
    required this.cheapest,
    required this.savings,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.lightGreen,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.green, width: 1.3),
      ),
      child: Column(
        children: [
          const Icon(Icons.emoji_events, size: 42, color: AppColors.green),
          const SizedBox(height: 8),
          const Text(
            'Cheapest Option',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: AppColors.navy,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            cheapest,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
              color: AppColors.green,
            ),
          ),
          const Divider(height: 25),
          Text(
            'You can save: \$${savings.toStringAsFixed(2)}',
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.green,
            ),
          ),
        ],
      ),
    );
  }
}
