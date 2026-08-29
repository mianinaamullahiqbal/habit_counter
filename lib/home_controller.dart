import 'package:get/get.dart';

class HomeController extends GetxController {
  var waterCount = 0.obs;
  var pushupCount = 0.obs;
  var pagesCount = 0.obs;

  int get totalCount => waterCount.value + pushupCount.value + pagesCount.value;
}
