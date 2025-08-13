import 'package:get/get.dart';

class HomeDashboardController extends GetxController {
  var ongoingAppointments = [
    {
      "serviceType": "Dog Care Service",
      "bookingId": "#ABC123",
      "status": "Ongoing",
      "name": "Mike",
      "avatar": "assets/images/mike.png",
      "schedule": "02 Aug 2023, 10:00 AM",
      "price": "\$150.20",
      "duration": "90 Minutes",
      "location": "1234 Elm Street, NJ USA"
    },
    {
      "serviceType": "Dog Care Service",
      "bookingId": "#ABC123",
      "status": "Ongoing",
      "name": "Mike",
      "avatar": "assets/images/mike.png",
      "schedule": "02 Aug 2023, 10:00 AM",
      "price": "\$150.20",
      "duration": "90 Minutes",
      "location": "1234 Elm Street, NJ USA"
    }
  ].obs;

  var upcomingAppointments = [
    {
      "serviceType": "Dog Care Service",
      "bookingId": "#ABC124",
      "status": "Upcoming",
      "name": "Sarah",
      "avatar": "assets/images/sarah.png",
      "schedule": "05 Aug 2023, 3:00 PM",
      "price": "\$120.00",
      "duration": "60 Minutes",
      "location": "5678 Oak Avenue, NY USA"
    },
    {
      "serviceType": "Dog Care Service",
      "bookingId": "#ABC124",
      "status": "Upcoming",
      "name": "Sarah",
      "avatar": "assets/images/sarah.png",
      "schedule": "05 Aug 2023, 3:00 PM",
      "price": "\$120.00",
      "duration": "60 Minutes",
      "location": "5678 Oak Avenue, NY USA"
    }
  ].obs;
}
