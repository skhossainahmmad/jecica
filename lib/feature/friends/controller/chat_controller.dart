import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

// class ChatController extends GetxController {
//   final WebSocketService _socketService = WebSocketService();

//   var usersWithLastMessages = [].obs;
//   var chats = [].obs;
//   var isLoadingChats = true.obs;

//   void connectSocket(String url, String token) {
//     _socketService.connect(url, token);
//     _socketService.messages.listen((message) {
//       _handleMessage(message);
//     });
//     fetchUserList();
//   }

//   void _handleMessage(dynamic message) {
//     if (kDebugMode) {
//       print("Received WebSocket message: $message");
//     }

//     final data = jsonDecode(message);

//     switch (data['event']) {
//       case "messageList":
//         usersWithLastMessages.value = data['data'];
//         break;
//       case "fetchChats":
//         chats.value = data['data'];
//         isLoadingChats.value = false;
//         break;
//       case "message":
//         chats.add(data['data']);
//         chats.refresh();
//         break;
//       default:
//         if (kDebugMode) {
//           print("Unknown event type: ${data['event']}");
//         }
//     }
//   }

//   void fetchUserList() {
//     _socketService.sendMessage("messageList", {});
//   }

//   void fetchChats(String receiverId) {
//     isLoadingChats.value = true;
//     _socketService.sendMessage("fetchChats", {"receiverId": receiverId});
//   }

//   void sendMessage(String receiverId, String message, {List<String>? images}) {
//     final payload = {
//       "receiverId": receiverId,
//       "message": message,
//       "images": images ?? [],
//     };
//     _socketService.sendMessage("message", payload);
//   }

//   @override
//   void onClose() {
//     _socketService.close();
//     super.onClose();
//   }

//   @override
//   void onInit() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     String? token = prefs.getString('token');
//     if (kDebugMode) {
//       print("Initializing WebSocket connection...");
//     }

//     if (token != null) {
//       connectSocket('ws://nathancloud-chattingapp.onrender.com', token);
//     } else {
//       if (kDebugMode) {
//         print("No token found.");
//       }
//     }

//     super.onInit();
//   }
// }
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import '../../../../core/network_caller/endpoints.dart';
import '../service/chat_service.dart';

class ChatController extends GetxController {
  final WebSocketService _socketService = WebSocketService();

  var usersWithLastMessages = [].obs;
  var chats = [].obs;
  var isLoadingChats = true.obs;
  var isUploadingImage = false.obs;
  var selectedImagePath = "".obs;
  var isOptionsVisible = false.obs; // This is the missing part

  // WebSocket connection
  void connectSocket(String url, String token) {
    _socketService.connect(url, token);
    _socketService.messages.listen((message) {
      _handleMessage(message);
    });
    fetchUserList();
  }

  // Handle incoming WebSocket messages
  void _handleMessage(dynamic message) {
    if (kDebugMode) {
      print("Received WebSocket message: $message");
    }

    final data = jsonDecode(message);

    switch (data['event']) {
      case "messageList":
        usersWithLastMessages.value = data['data'];
        break;
      case "fetchChats":
        chats.value = data['data'];
        isLoadingChats.value = false;
        break;
      case "message":
        if (data['data']['images'] != null &&
            data['data']['images'].isNotEmpty) {
          // Handle image message
          var imageUrl = data['data']['images'][0];
          chats.add({'image': imageUrl, 'message': data['data']['message']});
        } else {
          // Handle text message
          chats.add(data['data']);
        }
        chats.refresh();
        break;
      default:
        if (kDebugMode) {
          print("Unknown event type: ${data['event']}");
        }
    }
  }

  // Fetch the user list
  void fetchUserList() {
    _socketService.sendMessage("messageList", {});
  }

  // Fetch chats for a specific receiver
  void fetchChats(String receiverId) {
    isLoadingChats.value = true;
    _socketService.sendMessage("fetchChats", {"receiverId": receiverId});
  }

  // Send a message to a receiver
  void sendMessage(String receiverId, String message, {List<String>? images}) {
    final payload = {
      "receiverId": receiverId,
      "message": message,
      "images": images ?? [],
    };
    _socketService.sendMessage("message", payload);
  }

  // Pick an image from the gallery
  final ImagePicker _imagePicker = ImagePicker();

  Future<void> pickImage() async {
    try {
      final XFile? image = await _imagePicker.pickImage(
        source: ImageSource.gallery,
      );
      if (image != null) {
        selectedImagePath.value = image.path;
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error selecting image: $e");
      }
    }
  }

  // Upload the selected image
  Future<void> uploadImage(String receiverId, String message) async {
    if (selectedImagePath.value.isEmpty) return;

    isUploadingImage.value = true;

    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString('token');
      if (token == null) {
        return;
      }

      var uri = Uri.parse('${Urls.baseUrl}/chats/image-upload');
      var request = http.MultipartRequest('POST', uri)
        ..headers['Authorization'] = token;

      var file = await http.MultipartFile.fromPath(
        'images',
        selectedImagePath.value,
      );
      request.files.add(file);

      var response = await request.send();

      if (response.statusCode == 200) {
        var responseBody = await response.stream.bytesToString();
        var responseJson = jsonDecode(responseBody);
        var imageUrl = responseJson['data'][0];

        sendMessage(receiverId, message, images: [imageUrl]);

        selectedImagePath.value = '';
      } else {
        if (kDebugMode) {
          print("Failed to upload image: ${response.statusCode}");
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error uploading image: $e");
      }
    } finally {
      isUploadingImage.value = false;
    }
  }

  // Close the WebSocket connection
  @override
  void onClose() {
    _socketService.close();
    super.onClose();
  }

  // Initialize the WebSocket connection when the controller is initialized
  @override
  void onInit() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    if (kDebugMode) {
      print("Initializing WebSocket connection...");
    }

    if (token != null) {
      connectSocket('ws://nathancloud-chattingapp.onrender.com', token);
    } else {
      if (kDebugMode) {
        print("No token found.");
      }
    }

    super.onInit();
  }
}
