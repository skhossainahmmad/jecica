import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/global_widegts/custom_text_field.dart';
import '../../../../core/style/global_text_style.dart';
import '../../../account text editing controller/account_text_editing_controller.dart';

class RegisterUserWidget extends StatelessWidget {
  RegisterUserWidget({super.key});
  final AccountTextEditingController accountTextEditingController = Get.put(AccountTextEditingController());
  final RxString selectedRole = "User".obs;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 20),
        Align(
          alignment: Alignment.topLeft,
          child: Text(
            "First Name",
            style: globalTextStyle(
              color: const Color(0xFF11104A),
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: 5,),
        CustomTextField(
          controller: accountTextEditingController.firstName,
          hintText: "e.g. Merry",
          suffixIcon: Image.asset("assets/icons/persionIcon.png", width: 10),
        ),
        const SizedBox(height: 10),
        Align(
          alignment: Alignment.topLeft,
          child: Text(
            "Last Name",
            style: globalTextStyle(
              color: const Color(0xFF11104A),
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: 5,),

        CustomTextField(
          controller: accountTextEditingController.lastName,
          hintText: "e.g. Jonas",
          suffixIcon: Image.asset("assets/icons/persionIcon.png", width: 10),
        ),
        const SizedBox(height: 10),
        Align(
          alignment: Alignment.topLeft,
          child: Text(
            "Email",
            style: globalTextStyle(
              color: const Color(0xFF11104A),
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: 5,),
        CustomTextField(
          controller: accountTextEditingController.email,
          hintText: "e.g. merry_456@gmail.com",
          suffixIcon: Image.asset("assets/icons/Message.png", width: 10),
        ),
        const SizedBox(height: 10),
        Align(
          alignment: Alignment.topLeft,
          child: Text(
            "Password",
            style: globalTextStyle(
              color: const Color(0xFF11104A),
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: 5,),
        Obx(() => CustomTextField(
          controller: accountTextEditingController.password,
          hintText: "e.g. #123@156",
          isObscure: !accountTextEditingController.iconVisible.value,
          suffixIcon: IconButton(
            icon: Icon(
              accountTextEditingController.iconVisible.value ? Icons.visibility_off : Icons.visibility,
              color: Colors.black,
            ),
            onPressed: () {
              accountTextEditingController.iconVisible.value = !accountTextEditingController.iconVisible.value;
            },
          ),
        )),
        const SizedBox(height: 10),
        /*Align(
          alignment: Alignment.topLeft,
          child: Text(
            "Dog Name",
            style: globalTextStyle(
              color: const Color(0xFF11104A),
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: 5,),
        CustomTextField(
          controller: accountTextEditingController.dogName,
          hintText: "e.g. Merry",
          suffixIcon: Image.asset("assets/icons/persionIcon.png", width: 10),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Age",
                    style: globalTextStyle(
                      color: const Color(0xFF11104A),
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 5),
                  SizedBox(
                    height: 50,
                    child: CustomTextField(
                      controller: accountTextEditingController.age,
                      hintText: "Dog Age",
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Dog Breed",
                    style: globalTextStyle(
                      color: const Color(0xFF11104A),
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 5),
                  SizedBox(
                    height: 50,
                    child: CustomTextField(
                      controller: accountTextEditingController.dogBreed,
                      hintText: "Dog Breed",
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),

        const SizedBox(height: 10),
        Align(
          alignment: Alignment.topLeft,
          child: Text(
            "Food",
            style: globalTextStyle(
              color: const Color(0xFF11104A),
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: 5,),
        CustomTextField(
          controller: accountTextEditingController.food,
          hintText: "Food Preference",
        ),*/
        const SizedBox(height: 30),
      ],
    );
  }
}
