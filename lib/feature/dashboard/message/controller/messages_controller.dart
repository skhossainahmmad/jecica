import 'package:get/get.dart';

class ChatController extends GetxController {
  var messages = <ChatMessage>[].obs;

  void sendMessage(String text, {bool isMe = true}) {
    if (text.trim().isEmpty) return;
    messages.add(
      ChatMessage(
        text: text.trim(),
        time: DateTime.now(),
        isMe: isMe,
        isRead: isMe, // if it's my message, mark as read
      ),
    );
  }
}

class ChatMessage {
  final String text;
  final DateTime time;
  final bool isMe;
  final bool isRead;

  ChatMessage({
    required this.text,
    required this.time,
    required this.isMe,
    this.isRead = false,
  });
}
