import 'package:flutter/material.dart';

class ReviewCard extends StatelessWidget {
  final String name;
  final String timeAgo;
  final int rating;
  final String review;
  final int likes;
  final int dislikes;

  const ReviewCard({
    super.key,
    required this.name,
    required this.timeAgo,
    required this.rating,
    required this.review,
    required this.likes,
    required this.dislikes,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CircleAvatar(
                radius: 14,
                backgroundImage: AssetImage("assets/images/emily_carter.png")
              ),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(
                    timeAgo,
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            children: List.generate(
              5,
              (index) => Icon(
                index < rating ? Icons.star : Icons.star_border,
                size: 16,
                color: Colors.amber,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(review, style: const TextStyle(fontSize: 14, height: 1.3)),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(
                Icons.thumb_up_alt_outlined,
                size: 16,
                color: Colors.grey[600],
              ),
              const SizedBox(width: 4),
              Text(likes.toString()),
              const SizedBox(width: 12),
              Icon(
                Icons.thumb_down_alt_outlined,
                size: 16,
                color: Colors.grey[600],
              ),
              const SizedBox(width: 4),
              Text(dislikes.toString()),
            ],
          ),
        ],
      ),
    );
  }
}