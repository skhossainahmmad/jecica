import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:johnchen0213/feature/dashboard/controller/home_dashboard_controller.dart';

class HomeDashboardScreen extends StatelessWidget {
  final HomeDashboardController controller = Get.put(HomeDashboardController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDEEDC),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ------------------------------
              // HEADER (Static)
              // ------------------------------
              Row(
                children: [
                  const CircleAvatar(
                    radius: 25,
                    backgroundImage: AssetImage('assets/images/profile.png'),
                  ),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text("Hello", style: TextStyle(fontSize: 14)),
                      Text(
                        "Jackson Don",
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const Spacer(),
                  const Icon(Icons.notifications_none, size: 28),
                ],
              ),

              const SizedBox(height: 20),

              // ------------------------------
              // BODY (Scrollable)
              // ------------------------------
              Expanded(
                child: ListView(
                  children: [
                    const Text(
                      "Ongoing Appointment",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),

                    Obx(() => Column(
                          children: controller.ongoingAppointments.map((appointment) {
                            return appointmentCard(
                              serviceType: appointment["serviceType"]!,
                              bookingId: appointment["bookingId"]!,
                              status: appointment["status"]!,
                              avatar: appointment["avatar"]!,
                              name: appointment["name"]!,
                              schedule: appointment["schedule"]!,
                              price: appointment["price"]!,
                              duration: appointment["duration"]!,
                              location: appointment["location"]!,
                              buttonText: "End",
                              buttonColor: const Color(0xFFFABE7A),
                            );
                          }).toList(),
                        )),

                    const SizedBox(height: 20),

                    const Text(
                      "Upcoming Appointment",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),

                    Obx(() => Column(
                          children: controller.upcomingAppointments.map((appointment) {
                            return appointmentCard(
                              serviceType: appointment["serviceType"]!,
                              bookingId: appointment["bookingId"]!,
                              status: appointment["status"]!,
                              avatar: appointment["avatar"]!,
                              name: appointment["name"]!,
                              schedule: appointment["schedule"]!,
                              price: appointment["price"]!,
                              duration: appointment["duration"]!,
                              location: appointment["location"]!,
                              buttonText: "Cancel",
                              buttonColor: const Color(0xFFFABE7A),
                            );
                          }).toList(),
                        )),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget appointmentCard({
  required String serviceType,
  required String bookingId,
  required String status,
  required String avatar,
  required String name,
  required String schedule,
  required String price,
  required String duration,
  required String location,
  String buttonText = "",
  Color buttonColor = Colors.transparent,
}) {
  return Stack(
    clipBehavior: Clip.none,
    children: [
      Container(
        margin: const EdgeInsets.only(top: 20, bottom: 16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),

            // Booking ID + Status
            Center(
              child: Column(
                children: [
                  Text(
                    bookingId,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18, // increased
                    ),
                  ),
                  Text(
                    "Booking Status: $status",
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 16, // increased
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // Divider line before details
            const Divider(thickness: 1, color: Colors.grey),
            const SizedBox(height: 12),

            // Image + Name + Details
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Left side: Avatar + Name
                Column(
                  children: [
                    CircleAvatar(
                      radius: 35,
                      backgroundImage: AssetImage(avatar),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16, // increased
                      ),
                    ),
                  ],
                ),

                const SizedBox(width: 20),

                // Right side: Details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      detailRow("Schedule:", schedule),
                      const SizedBox(height: 8),
                      detailRow("Price:", price),
                      const SizedBox(height: 8),
                      detailRow("Duration:", duration),
                      const SizedBox(height: 8),
                      detailRow("Location:", location),
                    ],
                  ),
                ),
              ],
            ),

            if (buttonText.isNotEmpty) ...[
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: buttonColor,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                  ),
                  child: Text(
                    buttonText,
                    style: const TextStyle(fontSize: 16), // bigger button text
                  ),
                ),
              ),
            ]
          ],
        ),
      ),

      // Service type chip
      Positioned(
        top: 0,
        left: 0,
        right: 0,
        child: Align(
          alignment: Alignment.center,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.brown,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              serviceType,
              style: const TextStyle(color: Colors.white, fontSize: 14), // increased
            ),
          ),
        ),
      ),
    ],
  );
}

Widget detailRow(String title, String value) {
  return Padding(
    padding: const EdgeInsets.only(top: 2),
    child: Row(
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 16, // increased
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(width: 4),
        Flexible(
          child: Text(
            value,
            style: const TextStyle(fontSize: 16, color: Colors.black87), // increased
          ),
        ),
      ],
    ),
  );
}

}
