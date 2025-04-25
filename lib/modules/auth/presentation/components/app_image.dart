import 'package:flutter/material.dart';
import 'package:gymify/core/constants/app_gradient.dart';

class AppImage extends StatelessWidget {
  final String image;
  final Widget child;

  const AppImage({super.key, required this.image, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(image), fit: BoxFit.cover),
      ),
      child: Container(
        decoration: BoxDecoration(gradient: AppGradient.imageGradient),
        child: child,
      ),
    );
  }
}
