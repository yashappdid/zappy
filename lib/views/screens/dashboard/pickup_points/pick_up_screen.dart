import 'package:flutter/material.dart';
import 'package:zappy_rider/services/constants.dart';
import 'package:zappy_rider/views/screens/dashboard/home_screen/components/pickup_items.dart';

class PickUpScreen extends StatelessWidget {
  const PickUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        centerTitle: true,
        title: Text(
          "Pick-Up Points",
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w400,
                fontSize: 15,
                color: Colors.black,
              ),
        ),
      ),
      body: SingleChildScrollView(
        padding: AppConstants.screenPadding,
        child: GridView.builder(
          shrinkWrap: true,
          itemCount: 10,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisExtent: 150,
          ),
          itemBuilder: (context, index) {
            return PickupItem();
          },
        ),
      ),
    );
  }
}
