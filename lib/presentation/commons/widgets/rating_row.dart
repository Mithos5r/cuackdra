import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

class RatingRow extends StatelessWidget {
  final double rating;
  final int? reviewCount;
  final double size;

  const RatingRow({
    super.key,
    required this.rating,
    this.reviewCount,
    this.size = 14,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.star, size: 14, color: AppColors.ratingStar),
        const SizedBox(width: 2),
        Text(
          rating.toStringAsFixed(1),
          style: Theme.of(context).textTheme.labelSmall,
        ),
        if (reviewCount != null) ...[
          const SizedBox(width: 2),
          Text('($reviewCount)', style: Theme.of(context).textTheme.labelSmall),
        ],
      ],
    );
  }
}
