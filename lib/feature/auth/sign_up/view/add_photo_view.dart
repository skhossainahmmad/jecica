import 'package:dotted_border/dotted_border.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:io';

import '../../../../core/global_widegts/custom_button_container.dart';
import '../controller/sign_up_controller.dart';
import 'about_view.dart';

class AddPhotoView extends StatelessWidget {
  AddPhotoView({super.key});

  final SignUpController controller = Get.put(SignUpController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(
            left: 24,
            right: 24,
            top: 60,
            bottom: 50,
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  InkWell(
                    onTap: () {
                      Get.back();
                    },
                    child: Icon(
                      Icons.arrow_back,
                      color: Colors.white,
                      size:
                          MediaQuery.of(context).size.width *
                          0.05, // Responsive size
                    ),
                  ),
                  SizedBox(
                    width:
                        MediaQuery.of(context).size.width *
                        0.03, // Responsive spacing
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Add Photos",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize:
                                MediaQuery.of(context).size.width *
                                0.04, // Responsive font size
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          "Your first uploaded photo will be your profile picture.",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize:
                                MediaQuery.of(context).size.width *
                                0.035, // Responsive font size
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 25),

              // Use the buildImagePickerField widget
              buildImagePickerField(context),

              const SizedBox(height: 20),
              CustomButtonContainer(
                text: "Next",
                onTap: () {
                  Get.to(() => AboutView());

                  // if (controller.photos.isEmpty) {
                  //   EasyLoading.showError("Please add at least one photo.");
                  // } else {
                  //   Get.to(() => AboutView());
                  // }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildImagePickerField(BuildContext context) {
    return FormField(
      builder: (state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // const Text(
            //   "Photos *",
            //   style: TextStyle(fontSize: 16, color: Colors.white),
            // ),
            const SizedBox(height: 5),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: List.generate(5, (index) {
                if (index < controller.photos.length) {
                  String filePath = controller.photos[index];

                  return FutureBuilder(
                    future: File(filePath).exists(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.done) {
                        if (snapshot.hasData && snapshot.data == true) {
                          return Stack(
                            children: [
                              Container(
                                width: 150,
                                height: 200,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  image: DecorationImage(
                                    image: FileImage(File(filePath)),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              Positioned(
                                right: 0,
                                bottom: 0,
                                child: GestureDetector(
                                  onTap: () {
                                    controller.photos.removeAt(index);
                                    state.didChange(controller.photos);
                                  },
                                  child: Container(
                                    height: 30,
                                    width: 30,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      color: Colors.white,
                                    ),
                                    child: const Icon(
                                      Icons.edit_note,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          );
                        } else {
                          return Container(
                            width: 100,
                            height: 100,
                            color: Colors.grey,
                            child: const Center(
                              child: Text(
                                "File not found",
                                textAlign: TextAlign.center,
                                style: TextStyle(color: Colors.red),
                              ),
                            ),
                          );
                        }
                      }
                      return const CircularProgressIndicator();
                    },
                  );
                } else {
                  return GestureDetector(
                    onTap: () async {
                      FilePickerResult? result = await FilePicker.platform
                          .pickFiles(
                            allowMultiple: false,
                            type: FileType.image,
                          );
                      if (result != null) {
                        if (controller.photos.length < 12) {
                          String? filePath = result.files.first.path;
                          if (filePath != null) {
                            controller.photos.add(filePath);
                            state.didChange(controller.photos);
                          } else {
                            Get.snackbar("Error", "Invalid file path");
                          }
                        } else {
                          Get.snackbar(
                            "Error",
                            "You can select up to 12 images",
                          );
                        }
                      }
                    },
                    child: DottedBorder(
                      color: Colors.white, // Border color
                      strokeWidth: 1, // Border width
                      borderType: BorderType.RRect, // Rounded rectangle border
                      radius: const Radius.circular(8), // Border radius
                      dashPattern: [6, 3], // Dash length and spacing
                      child: Container(
                        width: 150,
                        height: 200,
                        decoration: BoxDecoration(
                          color: const Color(0xFF252525), // Background color
                          borderRadius: BorderRadius.circular(
                            8,
                          ), // Match the border radius
                        ),
                        child: const Icon(
                          Icons.add,
                          size: 40,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  );
                }
              }),
            ),
            const SizedBox(height: 10),
          ],
        );
      },
    );
  }
}
