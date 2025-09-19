import 'package:flutter/material.dart';

class DrawerScreens extends StatelessWidget {
  const DrawerScreens({super.key});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      body: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            height: size.height * .25,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
              gradient: LinearGradient(
                colors: [
                  Color(0xFFFFE372),
                  Color(0xFFFFCC00),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            top: size.height * .2,
            child: Column(
              children: [
                Container(
                  width: 90,
                  height: 90,
                  decoration: BoxDecoration(
                    color: Color(0xFF2563EB),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      'R',
                      style: Theme.of(context).textTheme.labelMedium!.copyWith(
                            fontSize: 30,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                    ),
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'Rakesh Kumar',
                  style: Theme.of(context).textTheme.labelMedium!.copyWith(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                ),
                Text(
                  '+91 8111111111',
                  style: Theme.of(context).textTheme.labelMedium!.copyWith(
                        fontSize: 12,
                      ),
                )
              ],
            ),
          ),
          Positioned(
            top: size.height * .36,
            left: 0,
            right: 0,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [],
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
