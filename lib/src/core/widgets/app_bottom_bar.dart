import 'package:delivery/src/core/constant/app_colors.dart';
import 'package:delivery/src/core/constant/app_image.dart';
import 'package:delivery/src/core/utils/helper/text_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AppBottomBar extends StatelessWidget {
  const AppBottomBar({
    required this.currentIndex,
    required this.onTap,
    super.key,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  static const _items = [
    _BottomBarItem(label: 'Home', asset: bt1),
    _BottomBarItem(label: 'Cart', asset: bt2),
    _BottomBarItem(label: 'Restaraunt', asset: bt3),
    _BottomBarItem(label: 'Profile', asset: bt4),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      minimum: const EdgeInsets.fromLTRB(2, 0, 2, 8),
      child: Container(
        height: 64,
        decoration: BoxDecoration(
          color: AppColors.secondary,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Row(
          children: List.generate(_items.length, (index) {
            final selected = index == currentIndex;
            final item = _items[index];
            return Expanded(
              child: InkWell(
                onTap: () => onTap(index),
                borderRadius: BorderRadius.circular(24),
                child: Semantics(
                  selected: selected,
                  label: item.label,
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 220),
                    child: selected
                        ? Column(
                            key: ValueKey('selected-$index'),
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset(
                                item.asset,
                                width: 24,
                                height: 24,
                                colorFilter: const ColorFilter.mode(
                                  AppColors.secondary2,
                                  BlendMode.srcIn,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                item.label,
                                style: TextHelper.heading1.copyWith(
                                  color: AppColors.secondary2,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          )
                        : Center(
                            key: ValueKey('unselected-$index'),
                            child: SvgPicture.asset(
                              item.asset,
                              width: 22,
                              height: 22,
                              colorFilter: const ColorFilter.mode(
                                Colors.white,
                                BlendMode.srcIn,
                              ),
                            ),
                          ),
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

class _BottomBarItem {
  const _BottomBarItem({required this.label, required this.asset});

  final String label;
  final String asset;
}
