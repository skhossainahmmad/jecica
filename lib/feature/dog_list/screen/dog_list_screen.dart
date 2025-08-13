import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:johnchen0213/core/appbar/appbar.dart';
import 'package:johnchen0213/feature/dog_list/controller/dog_list_controller.dart';

class DogListScreen extends StatelessWidget {
  final controller = Get.put(DogListController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF0DC),
      appBar: CustomAppBar(title: "Dogs List"),
      body: Obx(() {
        return ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          itemCount: controller.dogs.length,
          itemBuilder: (context, index) {
            final dog = controller.dogs[index];
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 24,
                    backgroundImage: NetworkImage(dog.imageUrl), // switched to NetworkImage
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          dog.name,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          dog.owner,
                          style: const TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                  OutlinedButton(
  style: OutlinedButton.styleFrom(
    side: const BorderSide(color: Colors.red), // red border
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(20),
    ),
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
  ),
  onPressed: () {
    controller.removeDog(index);
  },
  child: const Text(
    'Remove',
    style: TextStyle(
      color: Colors.red,
      fontWeight: FontWeight.bold,
    ),
  ),
),



                ],
              ),
            );
          },
        );
      }),
    );
  }
}
