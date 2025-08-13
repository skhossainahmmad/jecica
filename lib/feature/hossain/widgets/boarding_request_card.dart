import 'package:flutter/material.dart';
import 'package:johnchen0213/feature/hossain/model/boarding_model.dart';


class BoardingRequestCard extends StatelessWidget {
  final BoardingRequestInfo request;
  final VoidCallback onDeny;
  final VoidCallback onRequest;

  const BoardingRequestCard({
    super.key,
    required this.request,
    required this.onDeny,
    required this.onRequest,
  });

  @override
  Widget build(BuildContext context) {
    const Color denyButtonBg = Color(0xFFFAEAD3);
    const Color denyButtonText = Color(0xFFB98B4E);
    const Color requestButtonBg = Color(0xFFB48A58);

    return Card(
      color: Colors.white,
      elevation: 2.0,
      shadowColor: Colors.black12,
      margin: const EdgeInsets.only(bottom: 16.0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundImage: NetworkImage(request.imageUrl),
                ),
                const SizedBox(width: 12),
                Text(
                  request.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Spacer(),
                Column(
                  children: [
                    Text(
                      request.time,
                      style: const TextStyle(color: Colors.grey, fontSize: 13),
                    ),
                    Text(
                      request.date,
                      style: const TextStyle(color: Colors.grey, fontSize: 13),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 10),
            Row(
              
              children: [
                Text(
                  request.rate,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w400,
                    color: requestButtonBg,
                  ),
                ),
                Spacer(),

                ElevatedButton(
                  onPressed: onDeny,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: denyButtonBg,
                    foregroundColor: denyButtonText,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                  ),
                  child: const Text('Deny'),
                ),

                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: onRequest,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: requestButtonBg,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                  ),
                  child: const Text('Request'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}