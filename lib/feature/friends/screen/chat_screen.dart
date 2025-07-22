import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';


// class ChatScreen extends StatelessWidget {
//   final String receiverId;
//   final String name;
//   final String? imageUrl;
//   final TextEditingController _messageController = TextEditingController();

//   final ChatController _chatController = Get.find();

//   ChatScreen({
//     super.key,
//     required this.receiverId,
//     required this.name,
//     this.imageUrl,
//   });

//   @override
//   Widget build(BuildContext context) {
//     _chatController.fetchChats(receiverId);

//     return Scaffold(
//       appBar: AppBar(
//         automaticallyImplyLeading: false,
//         title: Row(
//           children: [
//             IconButton(
//               onPressed: () => Get.back(),
//               icon: Icon(Icons.arrow_back_ios_new),
//             ),
//             Container(
//               height: 45,
//               width: 45,
//               decoration: BoxDecoration(
//                 //borderRadius: BorderRadius.circular(8.r),
//                 shape: BoxShape.circle,
//                 image: DecorationImage(
//                   image:
//                       imageUrl != null
//                           ? NetworkImage(imageUrl!)
//                           : AssetImage("assets/icons/userImage.png"),
//                   fit: BoxFit.cover,
//                 ),
//               ),
//             ),
//             SizedBox(width: 16.w),
//             Text(
//               name,
//               style: globalTextStyle(
//                 color: AppColors.blackColor,
//                 fontSize: 16.sp,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//           ],
//         ),
//         actions: [
//           // Padding(
//           //   padding: EdgeInsets.only(right: 16.r),
//           //   child: GestureDetector(
//           //     onTap: () {},
//           //     child: CircleAvatar(
//           //       backgroundColor: AppColors.primaryColor.withValues(alpha: 0.1),
//           //       child: Icon(
//           //         Icons.folder_outlined,
//           //         color: AppColors.primaryColor,
//           //       ),
//           //     ),
//           //   ),
//           // ),
//         ],
//       ),
//       body: Column(
//         children: [
//           Expanded(
//             child: Obx(() {
//               if (_chatController.isLoadingChats.value) {
//                 return const Center(child: CircularProgressIndicator());
//               }
//               if (_chatController.chats.isEmpty) {
//                 return const Center(child: Text("No messages found."));
//               }
//               return ListView.builder(
//                 itemCount: _chatController.chats.length,
//                 itemBuilder: (context, index) {
//                   final chat = _chatController.chats[index];
//                   final isMine = chat['senderId'] != receiverId;
//                   return Align(
//                     alignment:
//                         isMine ? Alignment.centerRight : Alignment.centerLeft,
//                     child: Container(
//                       margin: const EdgeInsets.all(8),
//                       padding: const EdgeInsets.all(12),
//                       decoration: BoxDecoration(
//                         color:
//                             isMine
//                                 ? AppColors.primaryColor
//                                 : Colors.grey.shade300,
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                       child: Text(
//                         chat['message'] ?? '',
//                         style: globalTextStyle(
//                           color:
//                               isMine
//                                   ? AppColors.whiteColor
//                                   : AppColors.blackColor,
//                           fontSize: 14.sp,
//                           fontWeight: FontWeight.w400,
//                         ),
//                       ),
//                     ),
//                   );
//                 },
//               );
//             }),
//           ),
//           Padding(
//             padding: const EdgeInsets.only(
//               left: 25.0,
//               right: 25.0,
//               bottom: 30.0,
//             ),
//             child: Row(
//               children: [
//                 Expanded(
//                   child: TextField(
//                     controller: _messageController,
//                     decoration: InputDecoration(
//                       fillColor: AppColors.primaryColor.withValues(alpha: 0.1),
//                       filled: true,
//                       hintText: "Type a message...",
//                       border: InputBorder.none,
//                       contentPadding: const EdgeInsets.symmetric(
//                         horizontal: 20,
//                         vertical: 10,
//                       ),
//                       focusedBorder: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(30),
//                         borderSide: BorderSide(
//                           color: AppColors.primaryColor,
//                           width: 0,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//                 IconButton(
//                   icon: Image.asset(
//                     "assets/icons/send.png",
//                     height: 45.h,
//                     width: 45.w,
//                   ),
//                   onPressed: () {
//                     final message = _messageController.text.trim();
//                     if (message.isNotEmpty) {
//                       _chatController.sendMessage(receiverId, message);
//                       _messageController.clear();
//                     }
//                   },
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../../core/const/icons_path.dart';
import '../../../../core/const/image_path.dart';
import '../../../../core/style/global_text_style.dart';
import '../controller/chat_controller.dart';

class ChatScreen extends StatelessWidget {
  final String receiverId;
  final String name;

  final String? photos;

  final TextEditingController _messageController = TextEditingController();

  final ChatController _chatController = Get.find();
  ChatScreen({
    super.key,
    required this.receiverId,
    required this.name,
    this.photos,
  });

  @override
  Widget build(BuildContext context) {
    _chatController.fetchChats(receiverId);

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: GestureDetector(
          onTap: () => Get.back(),
          child: Padding(
            padding: EdgeInsets.only(left: 16.r),
            child: Container(
              height: 22.h,
              width: 22.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFF292929),
              ),
              child: Padding(
                padding: EdgeInsets.all(6.r),
                child: Icon(Icons.arrow_back, color: Colors.white),
              ),
            ),
          ),
        ),
        title: Row(
          children: [
            Container(
              height: 32,
              width: 32,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.r),
                image: DecorationImage(
                  image:
                      photos != null
                          ? NetworkImage(photos!)
                          : AssetImage(ImagePath.edit1) as ImageProvider,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(width: 16.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: globalTextStyle(
                    color: Colors.white,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  'online',
                  style: globalTextStyle(
                    color: Color(0xFF9C9C9C),
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.only(
          left: 15,
          right: 15,
          top: 10,
          bottom: 10,
        ),
        child: Column(
          children: [
            Expanded(
              child: Obx(() {
                if (_chatController.isLoadingChats.value) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (_chatController.chats.isEmpty) {
                  return const Center(child: Text("No messages found."));
                }
                return ListView.builder(
                  itemCount: _chatController.chats.length,
                  itemBuilder: (context, index) {
                    final chat = _chatController.chats[index];
                    final isMine = chat['senderId'] != receiverId;

                    return Align(
                      alignment:
                          isMine ? Alignment.centerRight : Alignment.centerLeft,
                      child: Container(
                        margin: const EdgeInsets.all(8),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color:
                              isMine ? Colors.white : const Color(0xFF252525),
                          borderRadius: BorderRadius.only(
                            topLeft:
                                isMine
                                    ? Radius.circular(12)
                                    : Radius.circular(4),
                            topRight: const Radius.circular(12),
                            bottomLeft: const Radius.circular(12),
                            bottomRight:
                                isMine
                                    ? Radius.circular(4)
                                    : const Radius.circular(12),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment:
                              isMine
                                  ? CrossAxisAlignment.end
                                  : CrossAxisAlignment.start,
                          children: [
                            // Display image if exists
                            if (chat['images'] != null &&
                                chat['images'].isNotEmpty)
                              Padding(
                                padding: const EdgeInsets.only(bottom: 8.0),
                                child: Image.network(
                                  chat['images'][0], // Render the first image in the list
                                  width: 150,
                                  height: 150,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return const Text(
                                      "Image failed to load",
                                      style: TextStyle(color: Colors.red),
                                    );
                                  },
                                ),
                              ),
                            // Display text message if exists
                            if (chat['message'] != null &&
                                chat['message'].isNotEmpty)
                              Text(
                                chat['message'],
                                style: globalTextStyle(
                                  color:
                                      isMine
                                          ? Colors.black
                                          : Colors.white.withValues(alpha: 0.8),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              }),
            ),
            Align(
              alignment: Alignment.bottomLeft,
              child: Obx(
                () =>
                    _chatController.isOptionsVisible.value
                        ? Container(
                          width: 200,
                          decoration: BoxDecoration(
                            color: Color(0xFF252525),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                InkWell(
                                  onTap: _chatController.pickImage,
                                  child: Image.asset(
                                    ImagePath.chooseImage,
                                    width: 35,
                                  ),
                                ),
                                // InkWell(
                                //   // onTap: controller.pickFile,
                                //   child: Image.asset(
                                //     ImagePath.chooseFile,
                                //     width: 35,
                                //   ),
                                // ),
                              ],
                            ),
                          ),
                        )
                        : SizedBox.shrink(),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Obx(
                () => Column(
                  children: [
                    SizedBox(height: 10),
                    Row(
                      children: [
                        if (_chatController.selectedImagePath.value.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(right: 8.0),
                            child: Stack(
                              children: [
                                Image.file(
                                  File(_chatController.selectedImagePath.value),
                                  height: 40,
                                  width: 40,
                                  fit: BoxFit.cover,
                                ),
                                Positioned(
                                  top: 0,
                                  right: 0,
                                  child: GestureDetector(
                                    onTap: () {
                                      _chatController.selectedImagePath.value =
                                          ""; // Clear the selected image
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Colors.red,
                                      ),
                                      child: Icon(
                                        Icons.close,
                                        size: 16,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        Expanded(
                          child: ConstrainedBox(
                            constraints: BoxConstraints(maxHeight: 150),
                            child: TextField(
                              controller: _messageController,
                              maxLines: null,
                              minLines: 1,
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: Colors.white,
                                hintText: "Your message",
                                hintStyle: TextStyle(
                                  color: Colors.black.withValues(alpha: 0.4),
                                ),
                                prefixIcon: GestureDetector(
                                  onTap: () {
                                    _chatController.isOptionsVisible.value =
                                        !_chatController.isOptionsVisible.value;
                                  },
                                  child: Icon(Icons.add, color: Colors.black),
                                ),
                                suffixIcon: GestureDetector(
                                  onTap: () {
                                    final message =
                                        _messageController.text.trim();

                                    if (message.isNotEmpty) {
                                      _chatController.uploadImage(
                                        receiverId,
                                        message,
                                      );
                                      _chatController.sendMessage(
                                        receiverId,
                                        message,
                                      );
                                      _messageController.clear();
                                    } else {
                                      AlertDialog(
                                        title: Text("Please write something"),
                                      );
                                      return;
                                    }
                                  },
                                  child: Image.asset(
                                    IconsPath.sendIcon,
                                    width: 24,
                                  ),
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Colors.transparent,
                                  ),
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Colors.transparent,
                                  ),
                                  borderRadius: BorderRadius.circular(15),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
