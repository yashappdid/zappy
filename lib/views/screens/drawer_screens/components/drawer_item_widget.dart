import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../generated/assets.dart';

class DrawerItemWidget extends StatelessWidget {
  const DrawerItemWidget({
    super.key,
    this.onTap,
    required this.title,
    required this.svgIcons,
    this.icons,
  });
  final Function()? onTap;
  final String title;
  final String svgIcons;
  final IconData? icons;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        color: Colors.transparent,
        child: Row(
          children: [
            Expanded(
              child: Row(
                children: [
                  Container(
                    width: 45,
                    height: 45,
                    decoration: BoxDecoration(
                      color: Color(0xFFE8EDFE),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: icons != null
                          ? Icon(
                              icons,
                              color: Colors.red,
                              size: 24,
                            )
                          : SvgPicture.asset(
                              svgIcons,
                              width: 24,
                              height: 24,
                            ),
                    ),
                  ),
                  SizedBox(width: 10),
                  Text(
                    title,
                    style: Theme.of(context).textTheme.labelMedium!.copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          color: Color(0xFF000000),
                        ),
                  ),
                ],
              ),
            ),
            //
            SvgPicture.asset(
              width: 24,
              height: 24,
              Assets.svgsArrowRight,
            )
          ],
        ),
      ),
    );
  }
}
