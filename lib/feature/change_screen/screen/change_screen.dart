
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:table_calendar/table_calendar.dart';

class ChangeServiceScreen extends StatefulWidget {
  const ChangeServiceScreen({super.key});

  @override
  State<ChangeServiceScreen> createState() => _ChangeServiceScreenState();
}

class _ChangeServiceScreenState extends State<ChangeServiceScreen> {
  String? selectedService;
  String? selectedWeeks;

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
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios_new, size: 20),
                    onPressed: () {},
                  ),
                  const SizedBox(width: 4),
                  const Text(
                    "Change Service",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Service Dropdown
              const Text("Service", style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 6),
              Container(
                width: 170, // ছোট চওড়া
                height: 40, // কম height
                padding: const EdgeInsets.symmetric(horizontal: 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: Colors.transparent),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton2<String>(
                    isExpanded: true,
                    value: selectedService,
                    hint: const Text(
                      "Placeholder",
                      style: TextStyle(fontSize: 14),
                    ),
                    onChanged: (value) {
                      setState(() => selectedService = value);
                    },
                    items: [
                      DropdownMenuItem(
                        value: "Day Care",
                        child: Text(
                          "Day Care",
                          style: const TextStyle(color: Color(0xFF9C6644)),
                        ),
                      ),
                      DropdownMenuItem(
                        value: "Dog Sitting",
                        child: const Text(
                          "Dog Sitting",
                          style: TextStyle(color: Colors.black),
                        ),
                      ),
                    ],

                    // নতুন API অনুযায়ী styling
                    buttonStyleData: const ButtonStyleData(
                      height: 40,
                      padding: EdgeInsets.symmetric(horizontal: 8),
                    ),
                    iconStyleData: const IconStyleData(
                      icon: Icon(Icons.arrow_drop_down),
                    ),
                    dropdownStyleData: DropdownStyleData(
                      maxHeight: 200,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                  ),
                ),
              ),



              const SizedBox(height: 20),

              // Address
              const Text("Address", style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 6),
        SizedBox(
          width: 350, // এখানে width সেট করো
          height: 40, // এখানে height সেট করো
          child: TextField(
            decoration: InputDecoration(
              hintText: "Put your address",
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),

        const SizedBox(height: 20),

              // Change schedule
              const Text("Change schedule", style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 4),
              const Text("How many days in a week ?"),
              const SizedBox(height: 6),
        Container(
          width: 200,
          height: 40,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: Colors.transparent),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton2<String>(
              isExpanded: true,
              value: selectedService,
              hint: const Text(
                "Select weeks",
                style: TextStyle(fontSize: 14),
              ),
              onChanged: (value) {
                setState(() => selectedService = value);
              },
              items: ["1", "2", "3", "4", "5"]
                  .map((week) => DropdownMenuItem(
                value: week,
                child: Text(
                  week,
                  style: const TextStyle(color: Color(0xFF9C6644)),
                ),
              ))
                  .toList(),

              // নতুন API অনুযায়ী styling
              buttonStyleData: const ButtonStyleData(
                height: 40,
                padding: EdgeInsets.symmetric(horizontal: 8),
              ),
              iconStyleData: const IconStyleData(
                icon: Icon(Icons.arrow_drop_down),
              ),
              dropdownStyleData: DropdownStyleData(
                maxHeight: 200,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),

              // Calendar
              _buildCalendar(),

              const Spacer(),

              // Submit Button
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFA85A2C),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                  onPressed: () {},
                  child: const Text(
                    "Submit",
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCalendar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white, // light beige background
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(8),
      child: TableCalendar(
        firstDay: DateTime.utc(2020, 1, 1),
        lastDay: DateTime.utc(2030, 12, 31),
        focusedDay: selectedDay,
        calendarFormat: CalendarFormat.month,
        startingDayOfWeek: StartingDayOfWeek.sunday,
        onDaySelected: (selected, focused) {
          setState(() {
            if (selectedDates.contains(selected)) {
              selectedDates.remove(selected);
            } else {
              selectedDates.add(selected);
            }
            selectedDay = focused;
          });
        },
        selectedDayPredicate: (day) {
          return selectedDates.any((d) => isSameDay(d, day));
        },
        calendarStyle: CalendarStyle(
          outsideDaysVisible: true,
          selectedDecoration: const BoxDecoration(
            color: Color(0xFFB36A2E), // brown circle
            shape: BoxShape.circle,
          ),
          todayDecoration: const BoxDecoration(
            color: Colors.transparent, // no special today highlight
            shape: BoxShape.circle,
          ),
          todayTextStyle: const TextStyle(color: Colors.black),
          defaultTextStyle: const TextStyle(color: Colors.black),
          weekendTextStyle: const TextStyle(color: Colors.black),
          outsideTextStyle: const TextStyle(color: Colors.grey),
        ),
        headerStyle: const HeaderStyle(
          formatButtonVisible: false,
          titleCentered: false,
          leftChevronVisible: false,
          rightChevronVisible: false,
        ),
        calendarBuilders: CalendarBuilders(
          headerTitleBuilder: (context, day) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // বামে মাস এবং বছর
                Text(
                  DateFormat.yMMMM().format(day),
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),

                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.chevron_left, color: Colors.brown),
                      onPressed: () {
                        setState(() {
                          selectedDay = DateTime(
                            selectedDay.year,
                            selectedDay.month - 1,
                          );
                        });
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.chevron_right, color: Colors.brown),
                      onPressed: () {
                        setState(() {
                          selectedDay = DateTime(
                            selectedDay.year,
                            selectedDay.month + 1,
                          );
                        });
                      },
                    ),
                  ],
                ),
              ],
            );
          },
        ),


        daysOfWeekStyle: const DaysOfWeekStyle(
          weekdayStyle: TextStyle(
            color: Colors.black54,
            fontWeight: FontWeight.w500,
          ),
          weekendStyle: TextStyle(
            color: Colors.black54,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }



}
 