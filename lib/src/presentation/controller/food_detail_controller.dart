import 'package:get/get.dart';

class FoodDetailController extends GetxController {
  late final FoodDetailArguments food;

  final RxString selectedSpiceLevel = 'Medium'.obs;
  final RxBool extraChicken = true.obs;
  final RxBool raita = false.obs;

  @override
  void onInit() {
    super.onInit();
    food = Get.arguments is FoodDetailArguments
        ? Get.arguments as FoodDetailArguments
        : const FoodDetailArguments(
            name: 'Chicken Biriyani',
            image: 'assets/images/image 501.svg',
            price: 120,
            rating: 4.5,
          );
  }

  void selectSpiceLevel(String level) => selectedSpiceLevel.value = level;

  void toggleExtraChicken(bool? value) => extraChicken.value = value ?? false;

  void toggleRaita(bool? value) => raita.value = value ?? false;
}

class FoodDetailArguments {
  const FoodDetailArguments({
    required this.name,
    required this.image,
    required this.price,
    required this.rating,
  });

  final String name;
  final String image;
  final int price;
  final double rating;
}
