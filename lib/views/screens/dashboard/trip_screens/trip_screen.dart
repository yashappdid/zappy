import 'package:flutter/material.dart';
import 'package:zappy_rider/views/base/custom_widget.dart/common_button.dart';
import 'package:zappy_rider/views/screens/dashboard/trip_screens/components/endTrip_confirmation_sheet.dart';

class TripScreen extends StatelessWidget {
  const TripScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: const Text('Trips'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: CustomButton(
            onTap: () {
              showEndTripBottomSheet(context);
            },
            title: "End Trip",
            color: Colors.red,
          ),
        ),
      ),
    );
  }
}

void showEndTripBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) {
      return const EndTripConfirmationSheet();
    },
  );
}

