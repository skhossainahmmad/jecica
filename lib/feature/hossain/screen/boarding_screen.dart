import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:johnchen0213/feature/homeing/screen/sitter_profile_screen.dart';
import 'package:johnchen0213/feature/hossain/controller/boarding_controller.dart';
import 'package:johnchen0213/feature/hossain/widgets/boarding_request_card.dart';

class BoardingScreen extends StatelessWidget {
  const BoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize the controller. GetX will create it on the first call
    // and find the existing instance on subsequent rebuilds.
    final BoardingController controller = Get.put(BoardingController());

    const Color scaffoldBgColor = Color(0xFFFEF9F3);
    const Color textColor = Color(0xFF333333);

    return Scaffold(
      backgroundColor: scaffoldBgColor,
      appBar: AppBar(
        leading: const Icon(Icons.arrow_back_ios, color: textColor),
        title: const Text(
          'Boarding',
          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        centerTitle: true,
        backgroundColor: scaffoldBgColor,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            const Text(
              "Today's",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: textColor,
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              // Wrap the part of the UI that depends on the controller's state
              // with an Obx widget. It will automatically rebuild when the
              // `.obs` variables inside it change.
              child: Obx(() {
                return ListView.builder(
                  itemCount: controller.boardingList.length,
                  itemBuilder: (context, index) {
                    final request = controller.boardingList[index];
                    return BoardingRequestCard(
                      request: request,
                      onDeny: () => controller.denyRequest(request.id),
                      onRequest: () => {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SitterProfileScreen(),
                          ),
                        ),
                      },
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}