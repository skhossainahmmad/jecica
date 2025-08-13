import 'package:get/get.dart';
import 'package:johnchen0213/feature/dashboard/model/client_model.dart';
import 'package:johnchen0213/feature/dashboard/model/dog_model.dart';


class ClientDetailsController extends GetxController {
  final client = Client(
    name: 'Jack Brown',
    role: 'New Client',
    joined: 'Joined 2 weeks ago',
    location: 'Jackson Heights',
    phone: '01770045668',
    email: 'jack12@gmail.com',
    avatar: 'assets/images/jack_brown.png', // <-- replace with your asset
    dog: Dog(
      name: 'Max',
      breed: 'Golden Retriever',
      age: '3 years old',
      image: 'assets/images/dog_max.png', // <-- replace with your asset
      tags: ['Friendly', 'Food Lover', 'Travel', 'Playful'],
    ),
  ).obs;
}
