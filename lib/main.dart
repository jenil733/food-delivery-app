import 'package:delivery/src/core/utils/navigation/app_routes.dart';
import 'package:delivery/src/presentation/controller/cart_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

Future<void> main() async {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Delivery',
      debugShowCheckedModeBanner: false,
      builder: (context, child) =>
          SafeArea(child: child ?? const SizedBox.shrink()),
      initialBinding: BindingsBuilder(
        () => Get.put<CartController>(CartController(), permanent: true),
      ),
      initialRoute: AppRoutes.splash,
      getPages: AppRoutes.pages,
    );
  }
}
