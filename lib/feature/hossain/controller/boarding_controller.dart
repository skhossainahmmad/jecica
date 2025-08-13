import 'package:get/get.dart';
import 'package:johnchen0213/feature/hossain/model/boarding_model.dart';


class BoardingController extends GetxController {
  var boardingList = <BoardingRequestInfo>[
    BoardingRequestInfo(
      id: '1',
      name: 'Devon Lane',
      imageUrl:
          'https://images.pexels.com/photos/774909/pexels-photo-774909.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=2',
      time: '12 pm',
      date: '12/07/2025',
      rate: '\$ 25/per hour',
    ),
    BoardingRequestInfo(
      id: '2',
      name: 'Devon Lane',
      imageUrl:
          'https://images.pexels.com/photos/1040881/pexels-photo-1040881.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=2',
      time: '12 pm',
      date: '12/07/2025',
      rate: '\$ 25/per hour',
    ),
    BoardingRequestInfo(
      id: '3',
      name: 'Devon Lane',
      imageUrl:
          'https://images.pexels.com/photos/91227/pexels-photo-91227.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=2',
      time: '12 pm',
      date: '12/07/2025',
      rate: '\$ 25/per hour',
    ),
    BoardingRequestInfo(
      id: '4',
      name: 'Devon Lane',
      imageUrl:
          'https://images.pexels.com/photos/1043474/pexels-photo-1043474.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=2',
      time: '12 pm',
      date: '12/07/2025',
      rate: '\$ 25/per hour',
    ),
  ].obs;

  void denyRequest(String requestId) {
    boardingList.removeWhere((request) => request.id == requestId);
  }
}