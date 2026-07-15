import 'package:delivery/src/presentation/controller/login_controller.dart';
import 'package:delivery/src/presentation/controller/home_controller.dart';
import 'package:delivery/src/presentation/controller/onboarding_controller.dart';
import 'package:delivery/src/presentation/controller/otp_controller.dart';
import 'package:delivery/src/presentation/controller/restaurant_details_controller.dart';
import 'package:delivery/src/presentation/controller/sign_up_controller.dart';
import 'package:delivery/src/presentation/controller/category_menu_controller.dart';
import 'package:delivery/src/presentation/controller/food_detail_controller.dart';
import 'package:delivery/src/presentation/view/login/login_screen.dart';
import 'package:delivery/src/presentation/view/login/sign_up_screen.dart';
import 'package:delivery/src/presentation/view/location/location_set_screen.dart';
import 'package:delivery/src/presentation/view/home/main_navigation_screen.dart';
import 'package:delivery/src/presentation/view/notification/notification_screen.dart';
import 'package:delivery/src/presentation/view/notification/order_notifications_screen.dart';
import 'package:delivery/src/presentation/view/onboarding/onboarding.dart';
import 'package:delivery/src/presentation/view/otp/otp_screen.dart';
import 'package:delivery/src/presentation/view/otp/otp_success_screen.dart';
import 'package:delivery/src/presentation/view/restaurant/restaurant_details_screen.dart';
import 'package:delivery/src/presentation/view/restaurant/category_menu_screen.dart';
import 'package:delivery/src/presentation/view/restaurant/food_detail_screen.dart';
import 'package:delivery/src/presentation/view/checkout/checkout_screen.dart';
import 'package:delivery/src/presentation/view/splash/splash_screen.dart';
import 'package:get/get.dart';

class AppRoutes {
  static const String splash = '/splash';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String signUp = '/sign-up';
  static const String otp = '/otp';
  static const String otpSuccess = '/otp-success';
  static const String locationSet = '/location-set';
  static const String notification = '/notification';
  static const String orderNotifications = '/order-notifications';
  static const String mainNavigation = '/main-navigation';
  static const String restaurantDetails = '/restaurant-details';
  static const String categoryMenu = '/category-menu';
  static const String foodDetail = '/food-detail';
  static const String checkout = '/checkout';

  static List<GetPage<dynamic>> get pages => [
    GetPage(name: splash, page: () => const SplashScreen()),
    GetPage(
      name: login,
      page: () => const LoginScreen(),
      binding: BindingsBuilder(
        () => Get.lazyPut<LoginController>(() => LoginController()),
      ),
    ),
    GetPage(
      name: signUp,
      page: () => const SignUpScreen(),
      binding: BindingsBuilder(
        () => Get.lazyPut<SignUpController>(() => SignUpController()),
      ),
    ),
    GetPage(
      name: otp,
      page: () => const OtpScreen(),
      binding: BindingsBuilder(
        () => Get.lazyPut<OtpController>(() => OtpController()),
      ),
    ),
    GetPage(name: otpSuccess, page: () => const OtpSuccessScreen()),
    GetPage(name: locationSet, page: () => const LocationSetScreen()),
    GetPage(name: notification, page: () => const NotificationScreen()),
    GetPage(
      name: orderNotifications,
      page: () => const OrderNotificationsScreen(),
    ),
    GetPage(
      name: mainNavigation,
      page: () => const MainNavigationScreen(),
      binding: BindingsBuilder(
        () => Get.lazyPut<HomeController>(
          () => HomeController(
            initialNavigationIndex: Get.arguments is int
                ? Get.arguments as int
                : 0,
          ),
        ),
      ),
    ),
    GetPage(
      name: restaurantDetails,
      page: () => const RestaurantDetailsScreen(),
      binding: BindingsBuilder(
        () => Get.lazyPut<RestaurantDetailsController>(
          () => RestaurantDetailsController(),
        ),
      ),
    ),
    GetPage(
      name: categoryMenu,
      page: () => const CategoryMenuScreen(),
      binding: BindingsBuilder(
        () =>
            Get.lazyPut<CategoryMenuController>(() => CategoryMenuController()),
      ),
    ),
    GetPage(
      name: foodDetail,
      page: () => const FoodDetailScreen(),
      binding: BindingsBuilder(
        () => Get.lazyPut<FoodDetailController>(() => FoodDetailController()),
      ),
    ),
    GetPage(name: checkout, page: () => const CheckoutScreen()),
    GetPage(
      name: onboarding,
      page: () => const OnboardingScreen(),
      binding: BindingsBuilder(
        () => Get.lazyPut<OnboardingController>(() => OnboardingController()),
      ),
    ),
  ];
}
