import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/chat_controller.dart';
import 'chat_screen.dart';

class UserListScreen extends StatelessWidget {
  final ChatController _chatController = Get.find<ChatController>();

  UserListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Padding(
        padding: const EdgeInsets.only(top: 60),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Friends',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.edit, color: Colors.white),
                    onPressed: () {
                      //Get.snackbar('Edit', 'Edit button tapped!');
                     /* Get.to(
                        () => CreateGroupScreen(),
                      ); */// Navigate to chat page on tap
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 8.0,
              ),
              child: TextField(
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: 'Search friend',
                  hintStyle: TextStyle(color: Colors.white54),
                  prefixIcon: Icon(Icons.search, color: Colors.white54),
                  filled: true,
                  fillColor: const Color(
                    0xFF2C2C2E,
                  ), // Dark gray for search bar
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                    borderSide: BorderSide.none, // No border line
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 0,
                    horizontal: 16,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Obx(() {
              if (_chatController.usersWithLastMessages.isEmpty) {
                return const Center(child: Text("No messages found."));
              }

              return Expanded(
                child: ListView.builder(
                  padding: EdgeInsets.zero,
                  itemCount: _chatController.usersWithLastMessages.length,
                  itemBuilder: (context, index) {
                    final user = _chatController.usersWithLastMessages[index];
                    final userName = user['user']['name'] ?? "Unknown User";
                    final lastMessage =
                        user['lastMessage']['message'] ?? "No message";
                    final lastMessageTime =
                        user['lastMessage']['createdAt'] ?? "";
                    final profileImage = user['user']['photos']?['url'] ?? "";

                    return Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16.0,
                        vertical: 8.0,
                      ),
                      child: ListTile(
                        tileColor: const Color(
                          0xFF2C2C2E,
                        ), // Grey background for the list tile
                        leading: Container(
                          height: 50,
                          width: 50,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            shape: BoxShape.rectangle,
                            image: DecorationImage(
                              image:
                                  profileImage.isNotEmpty
                                      ? NetworkImage(profileImage)
                                      : AssetImage("assets/images/no_image.png")
                                          as ImageProvider,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        title: Text(
                          userName,
                          style: TextStyle(
                            color: Colors.white,
                          ), // White text for title
                        ),
                        subtitle: Text(
                          lastMessage,
                          style: TextStyle(
                            color: Colors.white70,
                          ), // Lighter grey text for subtitle
                        ),
                        trailing: Text(
                          lastMessageTime.split("T").first,
                          style: TextStyle(
                            color: Colors.white54,
                          ), // Lighter grey for time
                        ),
                        onTap: () {
                          Get.to(
                            () => ChatScreen(
                              name: userName,
                              receiverId: user['user']['id'],
                              photos: profileImage,
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
              );
            }),
            Padding(
              padding: const EdgeInsets.only(
                left: 16.0,
                right: 16.0,
                bottom: 8.0,
              ),
              child: Text(
                'Find friends',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


