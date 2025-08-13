import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class CreatePetProfileScreen extends StatelessWidget {
  final ImagePicker _picker = ImagePicker();

  final Rx<File?> pickedImage1 = Rx<File?>(null);
  final RxInt totalDogs = 1.obs;
  final RxString gender = ''.obs;
  final TextEditingController breedController = TextEditingController();
  final TextEditingController aboutDogController = TextEditingController();

  // New controllers and Rx variables
  final TextEditingController weightController = TextEditingController();
  final RxString vaccination = ''.obs;
  final RxString spayedNeutered = ''.obs;

  Future<void> _pickImage(Rx<File?> imageVar) async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      imageVar.value = File(pickedFile.path);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF1E7),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: BackButton(color: Colors.brown),
        title: const Text(
          "Create profile",
          style: TextStyle(color: Colors.brown),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Tell us about your pet",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 6),
              const Text(
                "You must add at least one photo to create your profile, please make sure your pet’s face is well lit and visible",
                style: TextStyle(fontSize: 13, color: Colors.grey),
              ),
              const SizedBox(height: 16),

              // Image Upload
              Obx(() => Row(
                    children: [
                      for (int i = 0; i < 3; i++)
                        Expanded(
                          child: GestureDetector(
                            onTap: () => _pickImage(
                                i == 0 ? pickedImage1 : Rx<File?>(null)),
                            child: Container(
                              height: 90,
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF8E4D8),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: pickedImage1.value != null && i == 0
                                  ? ClipRRect(
                                      borderRadius: BorderRadius.circular(12),
                                      child: Image.file(
                                        pickedImage1.value!,
                                        fit: BoxFit.cover,
                                      ),
                                    )
                                  : Center(
                                      child: Icon(
                                        Icons.image,
                                        color: Colors.grey,
                                      ),
                                    ),
                            ),
                          ),
                        ),
                    ],
                  )),

              const SizedBox(height: 24),

              // Total Dogs
              const Text("Total dog", style: TextStyle(fontWeight: FontWeight.bold)),
              Obx(() => Row(
                    children: List.generate(4, (index) {
                      return Expanded(
                        child: RadioListTile<int>(
                          value: index + 1,
                          groupValue: totalDogs.value,
                          onChanged: (val) => totalDogs.value = val!,
                          title: Text("${index + 1} Dog${index > 0 ? 's' : ''}",
                              style: const TextStyle(fontSize: 12)),
                        ),
                      );
                    }),
                  )),
              const SizedBox(height: 10),

              // Gender Dropdown
              const Text("Gender", style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Obx(() => Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8E4D8),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: gender.value.isEmpty ? null : gender.value,
                        hint: const Text("Select Gender"),
                        isExpanded: true,
                        items: ["Male", "Female"]
                            .map((e) => DropdownMenuItem(
                                  value: e,
                                  child: Text(e),
                                ))
                            .toList(),
                        onChanged: (val) => gender.value = val ?? '',
                      ),
                    ),
                  )),
              const SizedBox(height: 16),

              // Breed Input
              const Text("Breed", style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              TextField(
                controller: breedController,
                decoration: InputDecoration(
                  hintText: "Golden",
                  filled: true,
                  fillColor: const Color(0xFFF8E4D8),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                ),
              ),

              // Dog Weight Input
              const SizedBox(height: 16),
              const Text("Weight (kg)", style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              TextField(
                controller: weightController,
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  hintText: "12.5",
                  filled: true,
                  fillColor: const Color(0xFFF8E4D8),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                ),
              ),

              // Vaccination Dropdown
              const SizedBox(height: 16),
              const Text("Vaccination", style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Obx(() => Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8E4D8),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: vaccination.value.isEmpty ? null : vaccination.value,
                        hint: const Text("Select Vaccination Status"),
                        isExpanded: true,
                        items: [
                          "Up to date",
                          "Not vaccinated",
                          "Partially vaccinated"
                        ]
                            .map((e) => DropdownMenuItem(
                                  value: e,
                                  child: Text(e),
                                ))
                            .toList(),
                        onChanged: (val) => vaccination.value = val ?? '',
                      ),
                    ),
                  )),

              // Spayed/Neutered Dropdown
              const SizedBox(height: 16),
              const Text("Spayed / Neutered",
                  style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Obx(() => Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8E4D8),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value:
                            spayedNeutered.value.isEmpty ? null : spayedNeutered.value,
                        hint: const Text("Select Option"),
                        isExpanded: true,
                        items: ["Yes", "No"]
                            .map((e) => DropdownMenuItem(
                                  value: e,
                                  child: Text(e),
                                ))
                            .toList(),
                        onChanged: (val) => spayedNeutered.value = val ?? '',
                      ),
                    ),
                  )),

              const SizedBox(height: 16),

              // About My Dog
              const Text("About my dog",
                  style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              TextField(
                controller: aboutDogController,
                maxLines: 4,
                decoration: InputDecoration(
                  hintText:
                      "Rocky is a friendly and high-energy pup who loves chasing tennis balls...",
                  filled: true,
                  fillColor: const Color(0xFFF8E4D8),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.all(16),
                ),
              ),
              const SizedBox(height: 20),

              // Add Another Pets Button
              ElevatedButton.icon(
                onPressed: () {
                  // Add another pet logic
                },
                icon: const Icon(Icons.add, color: Colors.red),
                label: const Text(
                  "Add another pets",
                  style: TextStyle(color: Colors.red),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFDEDF3),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Save Button
              ElevatedButton(
                onPressed: () {
                  // Save logic
                },
                child: const Text("Save"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF865132),
                  foregroundColor: Colors.white,
                  minimumSize: const Size.fromHeight(50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
