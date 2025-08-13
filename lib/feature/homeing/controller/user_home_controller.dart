import 'package:get/get.dart';
import 'package:johnchen0213/feature/homeing/model/service_model.dart';
import 'package:johnchen0213/feature/homeing/model/sitter_model.dart';


class HomeController extends GetxController {
  var searchText = ''.obs;

  var services = <ServiceModel>[
    ServiceModel("Boarding", "assets/images/boarding.png"),
    ServiceModel("Walking", "assets/images/day_care.png"),
    ServiceModel("Day Care", "assets/images/walking.png"),
    
  ].obs;

  var sitters = <SitterModel>[
    SitterModel("Ethan Walker", 25, 4.9, "assets/images/ethan.png"),
    SitterModel("Emily Carter", 30, 4.8, "assets/images/emily.png"),
  ].obs;

  void updateSearch(String text) {
    searchText.value = text;
  }
}