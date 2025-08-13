import 'package:flutter/material.dart';
import 'package:johnchen0213/feature/profile/widgets/widgets.dart';


class UserEditProfile extends StatefulWidget {
  const UserEditProfile({super.key});

  @override
  State<UserEditProfile> createState() => _UserEditProfileState();
}

class _UserEditProfileState extends State<UserEditProfile> {
  String? selectedService;
  String? selectedWeeks;

  bool _obscurePassword = true;

  List<DateTime> selectedDates = [];
  DateTime selectedDay = DateTime.now();
  TimeOfDay selectedTime = TimeOfDay.now();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF0DC),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Back arrow + Title
              SizedBox(
                height: 40, // or your preferred height
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back_ios_new, size: 20),
                        onPressed: () {},
                      ),
                    ),
                    const Center(
                      child: Text(
                        "Profile",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),
              Center(
                child: CircleAvatar(
                  radius: 80, // larger size
                  backgroundImage: AssetImage('assets/icons/profile_picture.png'),
                  backgroundColor: Colors.transparent,
                ),
              ),



              const SizedBox(height: 20),
              CustomWidgets.customTextField(
                label: "Fullname",
                hint: "Robert Cary",
                prefixIcon: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image.asset(
                    "assets/icons/add.png",
                    width: 20,
                    height: 20,
                    fit: BoxFit.contain,
                  ),
                ),
                fillColor: Colors.white,
                borderRadius: 10,
              ),

              const SizedBox(height: 20),
              CustomWidgets.customTextField(
                label: "Phone",
                hint: "+99999999",
                // controller: addressController,
                prefixIcon: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SizedBox(
                    width: 12,
                    height: 12,
                    child: Image.asset(
                      "assets/icons/phone-off-.png",
                      fit: BoxFit.contain,
                    ),
                  ),
                ),

                fillColor: Colors.white,
                borderRadius: 10,
              ),
              const SizedBox(height: 20),
              CustomWidgets.customTextField(
                label: "Email",
                hint: "Robertcarry@gmail.com",
                // controller: addressController,
                prefixIcon: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image.asset(
                    "assets/icons/male.png",
                    width: 20,
                    height: 20,
                    fit: BoxFit.contain,
                  ),
                ),
                fillColor: Colors.white,
                borderRadius: 10,
              ),
              const SizedBox(height: 20),

        CustomWidgets.customTextField(
        label: "Password",
          hint: "password",
          obscureText: _obscurePassword,
          prefixIcon: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset(
              "assets/icons/lock.png",
              width: 20,
              height: 20,
              fit: BoxFit.contain,
            ),
          ),
          suffixIcon: IconButton(
            icon: Icon(
              _obscurePassword ? Icons.visibility_off : Icons.visibility_outlined,
              color: Colors.grey,
            ),
            onPressed: () {
              setState(() {
                _obscurePassword = !_obscurePassword;
              });
            },
          ),
          fillColor: Colors.white,
          borderRadius: 10,
        ),

        const SizedBox(height: 20),
              const Spacer(),

              CustomWidgets.customButton(
                text: "Save",
                onPressed: () {
                  print("Button clicked!");
                },
              )
            ],
          ),
        ),
      ),
    );
  }




}
 