import 'package:delivery/src/core/constant/app_colors.dart';
import 'package:delivery/src/core/utils/helper/text_helper.dart';
import 'package:delivery/src/core/widgets/common_app_bar.dart';
import 'package:delivery/src/core/utils/navigation/app_routes.dart';
import 'package:delivery/src/presentation/view/orders/my_orders_screen.dart';
import 'package:delivery/src/presentation/view/profile/privacy_policy_screen.dart';
import 'package:delivery/src/presentation/view/profile/saved_addresses_screen.dart';
import 'package:delivery/src/presentation/view/profile/terms_condition_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({required this.onBack, super.key});

  final VoidCallback onBack;

  Future<void> _showLogoutConfirmation(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        key: const Key('logoutConfirmationDialog'),
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        contentPadding: const EdgeInsets.fromLTRB(22, 22, 22, 18),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.logout_rounded,
              size: 32,
              color: AppColors.secondary,
            ),
            const SizedBox(height: 14),
            Text(
              'Are you Sure !!',
              style: TextHelper.heading2.copyWith(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Are you Confirm to Logout ?',
              textAlign: TextAlign.center,
              style: TextHelper.textbutton.copyWith(
                fontSize: 11,
                fontWeight: FontWeight.w400,
                color: AppColors.textsecondary.withValues(alpha: .7),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    key: const Key('cancelLogoutButton'),
                    onPressed: () => Navigator.of(dialogContext).pop(false),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.secondary,
                      side: const BorderSide(color: AppColors.secondary),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                    child: const Text('Cancel'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    key: const Key('confirmLogoutButton'),
                    onPressed: () => Navigator.of(dialogContext).pop(true),
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.secondary,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                    child: const Text('Yes, Sure'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );

    if (confirmed == true) {
      Get.offAllNamed<void>(AppRoutes.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CommonAppBar(title: 'Profile', onBack: onBack),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
          child: Column(
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    width: 82,
                    height: 82,
                    padding: const EdgeInsets.all(2),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: ClipOval(
                      child: Image.asset(
                        'assets/images/profile_avatar.png',
                        key: const Key('profileAvatar'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    right: -1,
                    bottom: 5,
                    child: Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        color: AppColors.secondary,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      child: const Icon(
                        Icons.edit_rounded,
                        size: 11,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 9),
              Text(
                'Lunara',
                key: const Key('profileName'),
                style: TextHelper.heading2.copyWith(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                '+91 896745321',
                style: TextHelper.textbutton.copyWith(
                  fontSize: 11,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 64),
              _ProfileMenuItem(
                key: const Key('profileMyOrders'),
                icon: Icons.inventory_2_outlined,
                title: 'My Orders',
                onTap: () => Navigator.of(context).push<void>(
                  MaterialPageRoute(builder: (_) => const MyOrdersScreen()),
                ),
              ),
              const SizedBox(height: 14),
              _ProfileMenuItem(
                key: const Key('profileAddresses'),
                icon: Icons.location_on_outlined,
                title: 'Addresses',
                onTap: () => Navigator.of(context).push<void>(
                  MaterialPageRoute(
                    builder: (_) => const SavedAddressesScreen(),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              _ProfileMenuItem(
                key: const Key('profilePrivacy'),
                icon: Icons.privacy_tip_outlined,
                title: 'Privacy & Policy',
                onTap: () => Navigator.of(context).push<void>(
                  MaterialPageRoute(
                    builder: (_) => const PrivacyPolicyScreen(),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              _ProfileMenuItem(
                key: const Key('profileTerms'),
                icon: Icons.description_outlined,
                title: 'Terms & Condition',
                onTap: () => Navigator.of(context).push<void>(
                  MaterialPageRoute(
                    builder: (_) => const TermsConditionScreen(),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              _ProfileMenuItem(
                key: const Key('profileLogout'),
                icon: Icons.logout_rounded,
                title: 'Log Out',
                isDestructive: true,
                onTap: () => _showLogoutConfirmation(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProfileMenuItem extends StatelessWidget {
  const _ProfileMenuItem({
    required this.icon,
    required this.title,
    required this.onTap,
    this.isDestructive = false,
    super.key,
  });

  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final bool isDestructive;

  @override
  Widget build(BuildContext context) {
    final color = isDestructive ? Colors.red : AppColors.textPrimary;

    return Material(
      color: Colors.white.withValues(alpha: .45),
      borderRadius: BorderRadius.circular(7),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(7),
        child: Container(
          height: 48,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(7),
            border: Border.all(
              color: AppColors.secondary.withValues(alpha: .28),
            ),
          ),
          child: Row(
            children: [
              Icon(icon, size: 21, color: color),
              const SizedBox(width: 17),
              Expanded(
                child: Text(
                  title,
                  style: TextHelper.heading2.copyWith(
                    fontSize: 13,
                    color: color,
                  ),
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                size: 23,
                color: AppColors.textsecondary.withValues(alpha: .65),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
