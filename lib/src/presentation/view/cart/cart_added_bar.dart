import 'package:delivery/src/core/constant/app_colors.dart';
import 'package:delivery/src/core/utils/helper/text_helper.dart';
import 'package:flutter/material.dart';

class CartAddedBar extends StatelessWidget {
  const CartAddedBar({
    required this.itemCount,
    required this.onViewDetail,
    super.key,
  });

  final int itemCount;
  final VoidCallback onViewDetail;

  @override
  Widget build(BuildContext context) {
    if (itemCount == 0) return const SizedBox.shrink();

    return SafeArea(
      top: false,
      minimum: const EdgeInsets.fromLTRB(8, 8, 8, 12),
      child: Material(
        color: AppColors.secondary,
        borderRadius: BorderRadius.circular(7),
        elevation: 4,
        shadowColor: Colors.black.withValues(alpha: .18),
        child: InkWell(
          key: const Key('viewAddedItemsButton'),
          onTap: onViewDetail,
          borderRadius: BorderRadius.circular(7),
          child: SizedBox(
            height: 58,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      '$itemCount ${itemCount == 1 ? 'item' : 'items'} added',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextHelper.textbutton.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'View Detail',
                    style: TextHelper.textbutton.copyWith(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 6),
                  const Icon(
                    Icons.chevron_right_rounded,
                    size: 23,
                    color: Colors.white,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
