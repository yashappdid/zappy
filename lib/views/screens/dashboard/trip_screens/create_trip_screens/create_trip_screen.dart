import 'dart:io';
import 'package:flutter/material.dart';
import 'package:zappy_rider/services/route_helper.dart';
import 'package:zappy_rider/services/theme.dart';
import 'package:zappy_rider/views/base/custom_widget.dart/common_button.dart';
import 'package:zappy_rider/views/screens/dashboard/dashboard_screen.dart';

import 'package:zappy_rider/views/screens/dashboard/trip_screens/create_trip_screens/components/trip_textfield.dart';

import '../components/trip_image_picker.dart';

class CreateTripScreen extends StatefulWidget {
  const CreateTripScreen({super.key});

  @override
  State<CreateTripScreen> createState() => _CreateTripScreenState();
}

class _CreateTripScreenState extends State<CreateTripScreen> {
  List<File> pickedImages = [];
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _noteController = TextEditingController();
  final TextEditingController _titleController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: Text(
          "Create Trip",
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
            borderRadius: BorderRadius.circular(80),
          ),
          child: IconButton(
            onPressed: () {
              Navigator.push(context, getCustomRoute(child: DashboardScreen()));
            },
            icon: const Icon(Icons.arrow_back_ios_new_sharp,
                size: 18, color: Colors.black54),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TripTitleNoteField(
                titleController: _titleController,
                noteController: _noteController,
              ),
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
              CustomButton(
                onTap: () {
                  if (_formKey.currentState!.validate()) {
                    if (pickedImages.isEmpty) {
                      // Show picker again
                    } else {
                      Navigator.push(
                        context,
                        getCustomRoute(child: const CreateTripScreen()),
                      );
                    }
                  }
                },
                title: pickedImages.isEmpty ? "Click Photo" : "Create Trip",
                color: pickedImages.isEmpty ? primaryColor : secondaryColor,
                textStyle: TextStyle(
                  color: pickedImages.isEmpty ? Colors.black : Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
