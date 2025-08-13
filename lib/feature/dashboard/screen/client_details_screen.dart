import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:johnchen0213/feature/dashboard/controller/client_details_controller.dart';


class ClientDetailsScreen extends StatelessWidget {
  final ClientDetailsController controller =
      Get.put(ClientDetailsController());

  // Colors tuned to the screenshot
  final Color headerColor = const Color(0xFFE5B87A); // beige header
  final Color pageBg = const Color(0xFFF7F1EB); // page background

  @override
  Widget build(BuildContext context) {
    final c = controller.client.value;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: pageBg,
      body: Stack(
        children: [
          // Header background
          Container(
            height: 360,
            decoration: BoxDecoration(
              color: headerColor,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(48),
                bottomRight: Radius.circular(48),
              ),
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                // Top row: Back button + title (center) + spacer
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: Row(
                    children: [
                      // back arrow (use IconButton or your asset)
                      IconButton(
                        icon: const Icon(Icons.arrow_back_ios, color: Colors.black87, size: 20),
                        onPressed: () => Navigator.of(context).pop(),
                      ),

                      // title centered by Expanded
                      Expanded(
                        child: Center(
                          child: Text(
                            'Client Details',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: Colors.black87,
                            ),
                          ),
                        ),
                      ),

                      // keep space for symmetry (same width as IconButton)
                      const SizedBox(width: 48),
                    ],
                  ),
                ),

                // Header center content (avatar, name, role, joined)
                const SizedBox(height: 8),
                Center(
                  child: Column(
                    children: [
                      // Avatar with white ring
                      Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 6),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15),
                              blurRadius: 8,
                              offset: const Offset(0, 3),
                            )
                          ],
                        ),
                        child: CircleAvatar(
                          radius: 42,
                          backgroundImage: AssetImage(c.avatar),
                        ),
                      ),

                      const SizedBox(height: 12),
                      Text(
                        c.name,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),

                      const SizedBox(height: 6),
                      Text(
                        c.role,
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.black54,
                        ),
                      ),

                      const SizedBox(height: 8),
                      Text(
                        c.joined,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.black45,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Content cards positioned below header
          Positioned(
            top: 370,
            left: 0,
            right: 0,
            bottom: 0,
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
              child: Column(
                children: [
                  // Client Details card
                 // Client Details card
Container(
  width: double.infinity,
  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(12),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(0.05),
        blurRadius: 8,
        offset: const Offset(0, 3),
      )
    ],
  ),
  padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 14),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.center,

    children: [
      // Title
      Text(
        'Client Details',
        style: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w600,
          color: Colors.black87,
        ),
      ),
      const SizedBox(height: 12),

      // Row with Location & Phone
      Row(
        children: [
          Expanded(
            child: _infoBox(
              iconPath: 'assets/icons/location.png',
              text: c.location,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: _infoBox(
              iconPath: 'assets/icons/phone.png',
              text: c.phone,
            ),
          ),
        ],
      ),
      const SizedBox(height: 10),

      // Email full width
      _infoBox(
        iconPath: 'assets/icons/email.png',
        text: c.email,
       
      ),
    ],
  ),
),


                  const SizedBox(height: 16),

                  // Dog Details card
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        )
                      ],
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 14),
                    child: Column(
                      children: [
                        Text(
                          'Dog Details',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 12),

                        // Dog image (rounded rectangle) - centered
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.asset(
                            c.dog.image,
                            height: 120,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),

                        const SizedBox(height: 12),

                        // small orange caption
                        Text(
                          'Dog',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.orange.shade700,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 6),

                        // Dog name
                        Text(
                          c.dog.name,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 6),

                        // Breed & age
                        Text(
                          '${c.dog.breed}, ${c.dog.age}',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.black54,
                          ),
                        ),

                        const SizedBox(height: 12),

                        // Tags as chips
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          alignment: WrapAlignment.center,
                          children: c.dog.tags.map((t) => _tagChip(t)).toList(),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 18),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

Widget _infoBox({required String iconPath, required String text}) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
    decoration: BoxDecoration(
      color: Colors.grey.shade100,
      borderRadius: BorderRadius.circular(8),
      border: Border.all(color: Colors.grey.shade200),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,  // Center all children horizontally
      crossAxisAlignment: CrossAxisAlignment.center, // Align vertically center
      children: [
        Image.asset(iconPath, width: 18, height: 18),
        const SizedBox(width: 10),
        Flexible(   // Use Flexible instead of Expanded for centering nicely
          child: Text(
            text,
            style: const TextStyle(fontSize: 14, color: Colors.black87),
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,  // Center text inside the available space
          ),
        ),
      ],
    ),
  );
}



  // small tag chip that matches screenshot style
  Widget _tagChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.orange.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.orange.shade50,
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Text(
        label,
        style: TextStyle(fontSize: 12, color: Colors.orange.shade700),
      ),
    );
  }
}
