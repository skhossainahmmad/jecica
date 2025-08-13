import 'package:get/get.dart';
import 'package:johnchen0213/feature/notification/model/notification_model.dart';


class NotificationController extends GetxController {
  final List<NotificationItem> todayNotifications = [
    NotificationItem(
      title: "Service Reminder",
      description:
          "Your Doggy Daycare appointment is scheduled for tomorrow at 5:00 PM.",
    ),
    NotificationItem(
      title: "Booking Confirmation",
      description:
          "Your booking is confirmed! Will arrive on Time. Tap here for details",
    ),
  ];

  final List<NotificationItem> yesterdayNotifications = [
    NotificationItem(
      title: "Service Provider on the Way",
      description:
          "Your dog is on the way to your location! Expected arrival on time.",
    ),
    NotificationItem(
      title: "Payment Received",
      description:
          "Thank you! Your payment of \$20 for Boarding has been successfully processed.",
    ),
  ];
}