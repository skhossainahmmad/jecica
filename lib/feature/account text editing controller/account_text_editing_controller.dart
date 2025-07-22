import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AccountTextEditingController extends GetxController {
  GlobalKey<FormState> formKey=GlobalKey<FormState>();
  var selectedRole = 'User'.obs;
  void setRole(String role) => selectedRole.value = role;

  TextEditingController firstName = TextEditingController();
  TextEditingController lastName = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController conformPassword = TextEditingController();
  TextEditingController dogName = TextEditingController();
  TextEditingController age = TextEditingController();
  TextEditingController dogBreed = TextEditingController();
  TextEditingController food = TextEditingController();

  RxBool rememberMe = false.obs;
  RxBool iconVisible = false.obs;
  RxBool isPasswordVisible = false.obs;
  RxBool isConfirmPasswordVisible = false.obs;
  RxBool isClicked = false.obs;

  void login(BuildContext context) {
    isClicked.value = true;
    // TODO: Implement login logic
    Future.delayed(Duration(seconds: 2), () {
      isClicked.value = false;
    });
  }
}
