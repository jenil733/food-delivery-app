import 'package:delivery/src/core/constant/app_colors.dart';
import 'package:delivery/src/core/utils/helper/text_helper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CommonAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CommonAppBar({
    required this.title,
    super.key,
    this.onBack,
    this.showBackButton = true,
  });

  final String title;
  final VoidCallback? onBack;
  final bool showBackButton;

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      toolbarHeight: preferredSize.height,
      elevation: 0,
      backgroundColor: AppColors.secondary,
      foregroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(7)),
      ),
      titleSpacing: 16,
      title: Row(
        
        children: [
          if (showBackButton) ...[
            IconButton(
              onPressed: onBack ?? Get.back<void>,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints.tightFor(width: 28, height: 40),
              icon: const Icon(Icons.arrow_back_rounded, size: 21),
            ),
            const SizedBox(width: 7),
          ],
          Expanded(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextHelper.heading2.copyWith(color: Colors.white, fontSize: 17,
      fontWeight: FontWeight.w500,),
            ),
          ),
        ],
      ),
    );
  }
}
