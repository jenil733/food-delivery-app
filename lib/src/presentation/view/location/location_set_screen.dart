import 'package:delivery/src/core/constant/app_colors.dart';
import 'package:delivery/src/core/constant/app_image.dart';
import 'package:delivery/src/core/utils/helper/text_helper.dart';
import 'package:delivery/src/core/utils/navigation/app_routes.dart';
import 'package:delivery/src/core/widgets/global_button.dart';
import 'package:delivery/src/presentation/view/splash/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class LocationSetScreen extends StatelessWidget {
  const LocationSetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.transparent,
        systemNavigationBarColor: AppColors.background,
      ),
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          bottom: false,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final topHeight = (constraints.maxHeight * 0.5)
                  .clamp(270.0, 340.0)
                  .toDouble();
              final availableBottomHeight = constraints.maxHeight - topHeight;
              final bottomHeight = availableBottomHeight < 360
                  ? 360.0
                  : availableBottomHeight;

              return SingleChildScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                child: Column(
                  children: [
                    SizedBox(
                      height: topHeight,
                      child: Center(
                        child: EmbeddedSvgAsset(
                          locationScreen,
                          width: constraints.maxWidth,
                          height: topHeight,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),

                    ConstrainedBox(
                      constraints: BoxConstraints(minHeight: bottomHeight),
                      child: IntrinsicHeight(
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.fromLTRB(20, 22, 20, 28),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(32),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.secondary.withValues(
                                  alpha: 0.12,
                                ),
                                blurRadius: 10,
                                spreadRadius: 0,
                                offset: const Offset(0, -4),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              ClipRect(
                                child: EmbeddedSvgAsset(
                                  locationMap,
                                  width: 230,
                                  height: 107,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              const SizedBox(height: 20),
                              Text(
                                'Location permission is off',
                                style: TextHelper.heading1,
                              ),
                              const SizedBox(height: 12),
                              Text(
                                'Enabling location helps us reach you\nquickly with accurate delivery',
                                textAlign: TextAlign.center,
                                style: TextHelper.heading2,
                              ),
                              const Spacer(),
                              _CurrentLocationButton(
                                onEnable: () =>
                                    Get.toNamed<void>(AppRoutes.notification),
                              ),
                              const SizedBox(height: 14),
                              const _LocationSearchField(),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _CurrentLocationButton extends StatelessWidget {
  const _CurrentLocationButton({required this.onEnable});

  final VoidCallback onEnable;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      padding: const EdgeInsets.fromLTRB(14, 7, 8, 7),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.secondary.withValues(alpha: 0.4)),
        borderRadius: BorderRadius.circular(7),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.my_location_rounded,
            size: 20,
            color: Color.fromARGB(255, 144, 26, 5),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              'Use my current Location',
              style: TextHelper.textbutton,
            ),
          ),
          SizedBox(
            width: 100,
            child: GlobalButton(
              label: 'Enable',
              height: 32,
              borderRadius: 7,
              textStyle: TextHelper.textbutton,
              onPressed: onEnable,
            ),
          ),
        ],
      ),
    );
  }
}

class _LocationSearchField extends StatelessWidget {
  const _LocationSearchField();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: TextField(
        style: TextHelper.textbutton,
        decoration: InputDecoration(
          hintText: 'Search your current Location',
          hintStyle: TextHelper.textbutton,
          prefixIcon: const Icon(
            Icons.search_rounded,
            color: AppColors.textPrimary,
          ),
          contentPadding: const EdgeInsets.symmetric(vertical: 12),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(7),
            borderSide: BorderSide(
              color: AppColors.secondary.withValues(alpha: 0.4),
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(7),
            borderSide: const BorderSide(color: AppColors.secondary),
          ),
        ),
      ),
    );
  }
}
