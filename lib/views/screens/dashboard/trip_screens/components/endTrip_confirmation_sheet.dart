import 'dart:io';

import 'package:flutter/material.dart';
import 'package:zappy_rider/services/input_decoration.dart';
import 'package:zappy_rider/services/route_helper.dart';
import 'package:zappy_rider/services/theme.dart';
import 'package:zappy_rider/views/base/custom_widget.dart/common_button.dart';
import 'package:zappy_rider/views/screens/dashboard/dashboard_screen.dart';
import 'package:zappy_rider/views/screens/dashboard/trip_screens/components/label_text.dart';
import 'package:zappy_rider/views/screens/dashboard/trip_screens/components/trip_image_picker.dart';

class EndTripConfirmationSheet extends StatefulWidget {
  const EndTripConfirmationSheet({super.key});

  @override
  State<EndTripConfirmationSheet> createState() =>
      _EndTripConfirmationSheetState();
}

class _EndTripConfirmationSheetState extends State<EndTripConfirmationSheet> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _noteController = TextEditingController(
      text: "I am ending the trip after delivering the parcel .");

  final List<File> pickedImages = [];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
          EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Container(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Column(
                    children: [
                      Image.asset("assets/images/endTrip.png", scale: 1.5),
                      Text(
                        "Ready to end trip?",
                        style:
                            Theme.of(context).textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "Please attach note + photo before confirming",
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Colors.grey.shade800,
                            ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                const LabelText(text: "Note *"),
                const SizedBox(height: 6),
                TextFormField(
                  controller: _noteController,
                  maxLines: 4,
                  decoration: CustomDecoration.inputDecoration(
                    hint: 'Enter note....',
                    borderColor: Colors.grey,
                    bgColor: Colors.grey[50]!,
                    floating: true,
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Note is required";
                    } else if (value.trim().length < 50) {
                      return "Minimum 50 characters required";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 6),
                Text(
                  "Minimum 50 characters required",
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                ),
                const SizedBox(height: 20),
                TripImagePicker(
                  pickedImages: pickedImages,
                  onImagePicked: (image) {
                    setState(() => pickedImages.add(image));
                  },
                  onImageRemoved: (image) {
                    setState(() => pickedImages.remove(image));
                  },
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: CustomButton(
                        color: CustomTheme.light.hintColor,
                        onTap: () => Navigator.pop(context),
                        child: const Text("Cancel",
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold)),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: CustomButton(
                        color: secondaryColor,
                        onTap: () {
                          if (_formKey.currentState!.validate()) {
                            if (pickedImages.isEmpty) {
                            } else {
                              Navigator.push(
                                context,
                                getCustomRoute(child: const DashboardScreen()),
                              );
                            }
                          }
                        },
                        child: const Text("Confirm",
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold)),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
