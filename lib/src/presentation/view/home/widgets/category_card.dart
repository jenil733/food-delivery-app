import 'package:delivery/src/presentation/controller/home_controller.dart';
import 'package:delivery/src/presentation/view/splash/splash_screen.dart';
import 'package:flutter/material.dart';

class CategoryCard extends StatelessWidget {
  const CategoryCard({required this.category, super.key, this.onTap});

  final HomeCategory category;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final visual = _visualFor(category.image);

    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(10),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          height: 94,
          child: Center(
            child: SizedBox(
              width: 75,
              height: 94,
              child: Stack(
                children: [
                  Positioned(
                    left: 2,
                    right: 2,
                    top: 0,
                    height: 90,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: visual.backgroundColor,
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.05),
                            offset: const Offset(0, 2),
                            blurRadius: 2,
                          ),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    left: visual.left,
                    top: visual.top,
                    width: visual.width,
                    height: visual.height,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(visual.imageRadius),
                      child: EmbeddedSvgAsset(
                        category.image,
                        width: visual.width,
                        height: visual.height,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  _CategoryVisual _visualFor(String asset) {
    if (asset.contains('0581')) {
      return const _CategoryVisual(
        backgroundColor: Color(0xFFE8C481),
        left: 2,
        top: 23,
        width: 67,
        height: 44,
      );
    }
    if (asset.contains('0583')) {
      return const _CategoryVisual(
        backgroundColor: Color(0xFFFFF1B0),
        left: 8,
        top: 14,
        width: 60,
        height: 60,
        imageRadius: 20,
      );
    }
    if (asset.contains('0584')) {
      return const _CategoryVisual(
        backgroundColor: Color(0xFFDFD1AE),
        left: 4,
        top: 12,
        width: 71,
        height: 71,
      );
    }
    return const _CategoryVisual(
      backgroundColor: Colors.white,
      left: 9,
      top: 16,
      width: 55,
      height: 58,
    );
  }
}

class _CategoryVisual {
  const _CategoryVisual({
    required this.backgroundColor,
    required this.left,
    required this.top,
    required this.width,
    required this.height,
    this.imageRadius = 0,
  });

  final Color backgroundColor;
  final double left;
  final double top;
  final double width;
  final double height;
  final double imageRadius;
}
