import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:johnchen0213/feature/notification/controller/notification_controller.dart';

import '../widgets/notification_tile.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NotificationController());

    return Scaffold(
      backgroundColor: const Color(0xFFFCEED3),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Back + Title
              Row(
                children: [
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.arrow_back),
                  ),
                  const Spacer(),
                  const Text(
                    "Notifications",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const Spacer(flex: 2),
                ],
              ),

              const SizedBox(height: 12),

              // Today Section
              const Text(
                "Today",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 8),
              ...controller.todayNotifications.map(
                (n) => NotificationTile(
                  title: n.title,
                  description: n.description,
                ),
              ),

              const SizedBox(height: 16),

              // Yesterday Section
              const Text(
                "Yesterday",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 8),
              ...controller.yesterdayNotifications.map(
                (n) => NotificationTile(
                  title: n.title,
                  description: n.description,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}