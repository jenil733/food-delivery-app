import 'package:delivery/src/core/utils/helper/text_helper.dart';
import 'package:delivery/src/presentation/controller/restaurant_details_controller.dart';
import 'package:delivery/src/presentation/view/splash/splash_screen.dart';
import 'package:flutter/material.dart';

class FoodCategoryCard extends StatelessWidget {
  const FoodCategoryCard({required this.item, super.key, this.onTap});

  final FoodCategoryItem item;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF8C746E).withValues(alpha: 0.16),
            blurRadius: 6,
            spreadRadius: 0,
            offset: const Offset(2, 4),
          ),
        ],
      ),
      child: Material(
        color: item.backgroundColor,
        borderRadius: BorderRadius.circular(10),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(4, 6, 4, 5),
            child: Column(
              children: [
                Expanded(
                  child: EmbeddedSvgAsset(
                    item.image,
                    width: 48,
                    height: 48,
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  item.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: TextHelper.textbutton.copyWith(fontSize: 10),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
