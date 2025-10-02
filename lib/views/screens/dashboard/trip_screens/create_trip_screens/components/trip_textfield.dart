import 'package:flutter/material.dart';
import 'package:zappy_rider/services/input_decoration.dart';
import 'package:zappy_rider/views/screens/dashboard/trip_screens/components/label_text.dart';

class TripTitleNoteField extends StatelessWidget {
  final TextEditingController titleController;
  final TextEditingController noteController;

  const TripTitleNoteField({
    super.key,
    required this.titleController,
    required this.noteController,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title Field
        const LabelText(text: "Title *"),
        const SizedBox(height: 5),
        TextFormField(
          controller: titleController,
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return "Title is required";
            } else if (value.trim().length < 5) {
              return "Minimum 5 characters required";
            }
            return null;
          },
          decoration: CustomDecoration.inputDecoration(
            hint: 'Enter title....',
            borderColor: Colors.grey,
            bgColor: Colors.grey[50]!,
            floating: true,
          ),
        ),

        const SizedBox(height: 20),

        // Note Field
        const LabelText(text: "Note *"),
        const SizedBox(height: 5),
        TextFormField(
          controller: noteController,
          maxLines: 8,
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return "Note is required";
            } else if (value.trim().length < 50) {
              return "Minimum 50 characters required";
            }
            return null;
          },
          decoration: CustomDecoration.inputDecoration(
            hint: 'Enter note....',
            borderColor: Colors.grey,
            bgColor: Colors.grey[50]!,
            floating: true,
          ),
        ),
      ],
    );
  }
}
