import 'package:delivery/src/core/constant/app_colors.dart';
import 'package:delivery/src/core/utils/helper/text_helper.dart';
import 'package:flutter/material.dart';

class RatingStars extends StatelessWidget {
  const RatingStars({
    required this.rating,
    super.key,
    this.size = 13,
    this.showValue = true,
  });

  final double rating;
  final double size;
  final bool showValue;

  @override
  Widget build(BuildContext context) {
    final safeRating = rating.clamp(0, 5).toDouble();
    final fullStars = safeRating.floor();
    final hasHalfStar = safeRating - fullStars >= .5;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (showValue) ...[
          Text(
            safeRating.toStringAsFixed(1),
            style: TextHelper.textbutton.copyWith(fontSize: size - 2),
          ),
          const SizedBox(width: 4),
        ],
        ...List.generate(5, (index) {
          final icon = index < fullStars
              ? Icons.star_rounded
              : index == fullStars && hasHalfStar
              ? Icons.star_half_rounded
              : Icons.star_border_rounded;
          return Icon(icon, size: size, color: AppColors.secondary2);
        }),
      ],
    );
  }
}
