import 'dart:io';
import 'package:flutter/material.dart';
import 'package:zappy_rider/views/base/helper_widget/image_picker_sheet.dart';
import 'package:zappy_rider/views/screens/dashboard/trip_screens/components/label_text.dart';

class TripImagePicker extends StatelessWidget {
  final List<File> pickedImages;
  final Function(File) onImagePicked;
  final Function(File) onImageRemoved;

  const TripImagePicker({
    super.key,
    required this.pickedImages,
    required this.onImagePicked,
    required this.onImageRemoved,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LabelText(text: "Click Photo of your Parcel *"),
        const SizedBox(height: 10),

        pickedImages.isEmpty
            ? Center(
                child: GestureDetector(
                  onTap: () async {
                    File? image = await getImageBottomSheet(context);
                    if (image != null) {
                      onImagePicked(image);
                    }
                  },
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 70),
                    height: 150,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: Colors.grey),
                    ),
                    child: const Icon(Icons.camera, size: 50, color: Colors.grey),
                  ),
                ),
              )
            : Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  ...pickedImages.map((image) => Stack(
                        children: [
                          Container(
                            height: 100,
                            width: 100,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Colors.grey),
                              image: DecorationImage(
                                image: FileImage(image),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Positioned(
                            top: -1,
                            right: -4,
                            child: GestureDetector(
                              onTap: () => onImageRemoved(image),
                              child: const CircleAvatar(
                                radius: 12,
                                backgroundColor: Colors.red,
                                child: Icon(Icons.close,
                                    size: 12, color: Colors.white),
                              ),
                            ),
                          )
                        ],
                      )),
                  GestureDetector(
                    onTap: () async {
                      File? image = await getImageBottomSheet(context);
                      if (image != null) {
                        onImagePicked(image);
                      }
                    },
                    child: Container(
                      height: 100,
                      width: 100,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey),
                      ),
                      child: const Icon(Icons.add, size: 40, color: Colors.grey),
                    ),
                  )
                ],
              ),
      ],
    );
  }
}
