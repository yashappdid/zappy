import 'package:flutter/material.dart';

class TripHeader extends StatelessWidget {
  final String tripId;
  final String createdAt;
  final String distance;

  const TripHeader({
    super.key,
    required this.tripId,
    required this.createdAt,
    required this.distance,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.centerRight,
          end: Alignment.centerLeft,
          colors: [Colors.lightBlueAccent.shade200, Colors.blue.shade100],
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            height: 60,
            width: 60,
            color: Colors.white,
            child: Center(child: Text("Image")),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                "Trip ID : $tripId",
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "Trip Created : $createdAt",
                style: const TextStyle(color: Colors.white),
              ),
              Text(
                "Total Travel Distance : $distance",
                style: const TextStyle(color: Colors.white),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
