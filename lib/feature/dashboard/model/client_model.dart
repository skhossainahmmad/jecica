import 'dog_model.dart';

class Client {
  final String name;
  final String role; // e.g. "New Client"
  final String joined; // e.g. "Joined 2 weeks ago"
  final String location;
  final String phone;
  final String email;
  final String avatar;
  final Dog dog;

  Client({
    required this.name,
    required this.role,
    required this.joined,
    required this.location,
    required this.phone,
    required this.email,
    required this.avatar,
    required this.dog,
  });
}
