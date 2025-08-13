import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Message {
  final String name;
  final String avatarUrl;
  final String lastMessage;
  final String time;
  final int unreadCount;

  Message({
    required this.name,
    required this.avatarUrl,
    required this.lastMessage,
    required this.time,
    required this.unreadCount,
  });
}

class MessagesListController extends GetxController {
  var messages = <Message>[
    Message(
      name: 'Wade Warren',
      avatarUrl: 'https://randomuser.me/api/portraits/men/1.jpg',
      lastMessage: 'It is a long established fact that...',
      time: '4:30 PM',
      unreadCount: 0,
    ),
    Message(
      name: 'Luca Romano',
      avatarUrl: 'https://randomuser.me/api/portraits/men/2.jpg',
      lastMessage: 'It is a long established fact',
      time: '8:00 AM',
      unreadCount: 3,
    ),
    Message(
      name: 'David Smith',
      avatarUrl: 'https://randomuser.me/api/portraits/men/3.jpg',
      lastMessage: 'It is a long established fact that...',
      time: '10:30 PM',
      unreadCount: 0,
    ),
    Message(
      name: 'Carlos Gomez',
      avatarUrl: 'https://randomuser.me/api/portraits/men/4.jpg',
      lastMessage: 'It is a long established fact',
      time: '12:00 PM',
      unreadCount: 4,
    ),
  ].obs;
}

