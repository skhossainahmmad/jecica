import 'package:get/get.dart';

class WalkController extends GetxController {
  var startLocation = "Warsaw, Indiana(IN), 46582".obs;
  var endLocation = "Wilmer, Alabama(AL), 36587".obs;

  void updateStart(String newLocation) {
    startLocation.value = newLocation;
  }

  void updateEnd(String newLocation) {
    endLocation.value = newLocation;
  }

  void completeWalk() {
    // Handle completion logic
    print("Walk completed from $startLocation to $endLocation");
  }
}
