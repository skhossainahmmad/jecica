import 'package:get/get.dart';
import 'package:johnchen0213/feature/dog_list/model/model.dart';


class DogListController extends GetxController {
  var dogs = <DogListModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadDummyDogs();
  }

  void loadDummyDogs() {
    dogs.assignAll([
      DogListModel(
        name: "Buddy",
        owner: "John",
        imageUrl: "https://images.unsplash.com/photo-1558788353-f76d92427f16",
        duration: "2 years",
      ),
      DogListModel(
        name: "Luna",
        owner: "Emma",
        imageUrl: "https://images.unsplash.com/photo-1517849845537-4d257902454a",
        duration: "1 year",
      ),
      DogListModel(
        name: "Charlie",
        owner: "Michael",
        imageUrl: "https://images.unsplash.com/photo-1507149833265-60c372daea22",
        duration: "3 years",
      ),
      DogListModel(
        name: "Milo",
        owner: "Sophia",
        imageUrl: "https://images.unsplash.com/photo-1552058544-f2b08422138a",
        duration: "6 months",
      ),
    ]);
  }

  void removeDog(int index) {
    dogs.removeAt(index);
  }
}
