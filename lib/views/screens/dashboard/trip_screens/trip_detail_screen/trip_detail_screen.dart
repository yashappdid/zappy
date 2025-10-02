import 'package:flutter/material.dart';
import '../../../../../services/route_helper.dart';
import '../../dashboard_screen.dart';
import 'components/trip_header.dart';
import 'components/delivery_timeline.dart';

class TripDetailScreen extends StatelessWidget {
  const TripDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> images = [
      "https://picsum.photos/400/300?1",
      "https://picsum.photos/400/300?2",
      "https://picsum.photos/400/300?3",
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: Text(
          "Trip Detail",
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w400,
                fontSize: 15,
                color: Colors.black,
              ),
        ),
        leading: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
              color: Colors.orangeAccent.shade100,
              borderRadius: BorderRadius.circular(80)),
          child: IconButton(
            onPressed: () {
              Navigator.push(
                context,
                getCustomRoute(child: DashboardScreen()),
              );
            },
            icon: const Icon(Icons.arrow_back_ios_new_sharp,
                size: 18, color: Colors.black54),
          ),
        ),
      ),
      body: Column(
        children: [
          const TripHeader(
            tripId: "#1561428552",
            createdAt: "04 Sep 2025, 09:45 AM",
            distance: "5.2 km",
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: DeliveryTimeline(
              startTime: "04 Sep 2025, 09:45 AM",
              endTime: "04 Sep 2025, 09:45 AM",
              parcelTitle: "Pav Bhaji Parcel",
              tripDetails: "Trip From Wagale Estate to Ghodbunder Road",
              deliveryNote: "Delivered Parcel Safely",
              images: images,
            ),
          )
        ],
      ),
    );
  }
}
