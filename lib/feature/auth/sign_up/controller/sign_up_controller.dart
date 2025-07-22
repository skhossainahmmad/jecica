import 'dart:async';
import 'dart:io';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';

import '../../../../core/global_widegts/custom_toast.dart';
import '../../../../core/network_caller/endpoints.dart';
import '../../../bottom_nav_bar/view/bottom_navbar.dart';
import '../dummy_data/all_traits_model.dart';

class SignUpController extends GetxController {
  /*final MyProfileController myProfileController = Get.put(
    MyProfileController(),
  );*/
  // Interests and favorite foods models
  final interestitems = AllTraitsModel.traitsItems.obs; // Interests
  final fooditems = AllTraitsModel.foodItems.obs; // Favorite Foods

  final selectedinterest = <AllTraitsModel>[].obs;
  final selectedfood = <AllTraitsModel>[].obs;

  /// User profile data fields
  final fullNameController = TextEditingController();
  final ethnicity = ''.obs;
  final gender = ''.obs;
  final dob = ''.obs;
  final heightController = TextEditingController();
  final weightController = TextEditingController();
  var sexOrientation = ''.obs;
  var educationcontroller = TextEditingController();
  var interest = <String>[].obs;
  var distance = '0'.obs; // Default distance value
  var favouriteFood = <String>[].obs;
  var photos = <String>[].obs; // Reactive list
  final aboutMeController = TextEditingController();
  //var profileImagePath = ''.obs; // Path to the selected profile image
  final latitude = 0.0.obs; // Reactive latitude field
  final longitude = 0.0.obs; // Reactive longitude field

  var isLoading = false.obs;

  var selectedNumber = 0.0.obs;
  var selectedUnit = 'feet'.obs;

  // List of available units
  final List<String> units = ['feet', 'meter'];

  void updateNumber(double newNumber) {
    selectedNumber.value = newNumber;
  }

  // Method to update the selected unit
  void updateUnit(String newUnit) {
    selectedUnit.value = newUnit;
  }

  String get resultString => '${selectedNumber.value} ${selectedUnit.value}';

  var selectedWeight = 0.0.obs;
  var selectedUnitWeight = 'Kg'.obs;

  // List of available units
  final List<String> weightUnits = ['Kg', 'Pounds'];

  void updateWeight(double newNumber) {
    selectedWeight.value = newNumber;
  }

  // Method to update the selected unit
  void updateWeightUnit(String newUnit) {
    selectedUnitWeight.value = newUnit;
  }

  String get resultWeightString =>
      '${selectedWeight.value} ${selectedUnitWeight.value}';

  @override
  void onInit() {
    updateUserData();
    //myProfileController.fetchUserProfile();

    super.onInit();
  }

  // Method to set latitude and longitude
  void setLocation(double lat, double long) {
    latitude.value = lat;
    longitude.value = long;
    if (kDebugMode) {
      print("Location updated: Latitude = $lat, Longitude = $long");
    }
  }

  /// Toggle selected traits (Interests)
  void interestToggle(AllTraitsModel trait) {
    if (selectedinterest.contains(trait)) {
      selectedinterest.remove(trait);
      if (kDebugMode) {
        print("Trait removed: ${trait.text}");
      }
    } else if (selectedinterest.length < 15) {
      selectedinterest.add(trait);
      if (kDebugMode) {
        print("Trait added: ${trait.text}");
      }
    } else {
      if (kDebugMode) {
        print("Trait selection limit reached.");
      }
      errorToast(
        title: "Limit Reached",
        message: "You can select up to 15 traits only.",
      );
    }

    // Sync selected interests to `interest` list
    interest.assignAll(selectedinterest.map((t) => t.text));
    if (kDebugMode) {
      print("Selected traits: ${interest.toList()}");
    }
  }

  /// Toggle selected favorite foods
  void foodToggle(AllTraitsModel food) {
    if (selectedfood.contains(food)) {
      selectedfood.remove(food);
      if (kDebugMode) {
        print("Food removed: ${food.text}");
      }
    } else if (selectedfood.length < 5) {
      selectedfood.add(food);
      if (kDebugMode) {
        print("Food added: ${food.text}");
      }
    } else {
      if (kDebugMode) {
        print("Food selection limit reached.");
      }
      errorToast(
        title: "Limit Reached",
        message: "You can select up to 5 favorite foods only.",
      );
    }

    // Sync selected foods to `favouriteFood` list
    favouriteFood.assignAll(selectedfood.map((f) => f.text));
    if (kDebugMode) {
      print("Selected favorite foods: ${favouriteFood.toList()}");
    }
  }

  /// Update user profile data
  Future<void> updateUserData() async {
    try {
      isLoading.value = true;
      if (kDebugMode) {
        print("[updateUserData] Updating user data...");
      }
      if (kDebugMode) {
        print("Loading state set to true.");
      }

      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token') ?? '';

      if (token.isEmpty) {
        if (kDebugMode) {
          print("[updateUserData] Token not found. Exiting update.");
        }
        isLoading.value = false;
        EasyLoading.showError('Authentication token not found');
        return;
      }

      //EasyLoading.show(status: 'Updating user data...');
      // Ensure dob is in the correct format (yyyy-MM-dd)
      String formattedDob = '';
      try {
        // Check if dob is not empty and is in a valid format
        if (dob.value.isNotEmpty) {
          DateTime parsedDob = DateFormat(
            'd/M/yyyy',
          ).parseStrict(dob.value); // Adjust this format if necessary
          formattedDob = DateFormat('yyyy-MM-dd').format(parsedDob);
        }
      } catch (e) {
        // If date format is invalid, handle the error
        if (kDebugMode) {
          print("[updateUserData] Invalid date format: $e");
        }
        EasyLoading.showError('Invalid date format');
        return;
      }

      // Prepare the data payload
      final dataPayload = {
        "ethnicity": ethnicity.value,
        "name": fullNameController.text,
        "gender": gender.value,
        "dob": formattedDob,
        "hight": resultString,
        "weight": resultWeightString,
        "sexOrientation": sexOrientation.value,
        "education": educationcontroller.text,
        "interest": interest,
        "distance": distance.value,
        "favoritesFood": favouriteFood,
        "about": aboutMeController.text,
        "lat": latitude.value.toString(),
        "long": longitude.value.toString(),
      };

      if (kDebugMode) {
        print('[updateUserData] Data Payload: $dataPayload');
      }

      // Prepare the multipart request
      final request = http.MultipartRequest(
        'PUT',
        Uri.parse('${Urls.baseUrl}/users/update-profile'),
      )..headers['Authorization'] = token;

      // Add the data as a JSON string
      request.fields['data'] = jsonEncode(dataPayload);
      if (kDebugMode) {
        print(
          "[updateUserData] Added payload data to request.${jsonEncode(dataPayload)}",
        );
      }

      if (photos.isNotEmpty) {
        for (var photoPath in photos) {
          final imageFile = File(photoPath);
          if (imageFile.existsSync()) {
            final imageStream = http.ByteStream(imageFile.openRead());
            final length = await imageFile.length();

            final multipartFile = http.MultipartFile(
              'images', // Use a plural key for multiple images
              imageStream,
              length,
              filename: imageFile.path.split('/').last,
              contentType: MediaType('image', 'jpeg'),
            );
            request.files.add(multipartFile);
          } else {}
        }
      }

      // Send the request
      final response = await request.send();
      if (kDebugMode) {
        print("[updateUserData] Response status code: ${response.statusCode}");
      }

      final responseBody = await response.stream.bytesToString();
      if (kDebugMode) {
        print("[updateUserData] Response body: $responseBody");
      }

      // Handle the response
      if (response.statusCode == 200) {
        Get.offAll(() => BottomNavbar());
        EasyLoading.showSuccess('User data updated successfully');
        // Refresh user data
        if (kDebugMode) {
          print("[updateUserData] Update successful.");
        }
      } else {
        // EasyLoading.showError(
        //     'Failed to update data: ${response.statusCode} $responseBody');
        if (kDebugMode) {
          print("[updateUserData] Update failed.");
        }
      }
    } catch (e) {
      // EasyLoading.showError('An error occurred: $e');
      if (kDebugMode) {
        print("[updateUserData] Error: $e");
      }
    } finally {
      isLoading.value = false;
      if (kDebugMode) {
        print("Loading state set to false.");
      }
    }
  }
}


