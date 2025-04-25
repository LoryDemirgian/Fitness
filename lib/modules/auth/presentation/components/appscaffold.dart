import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:gymify/core/constants/app_gradient.dart';

import '../../../../core/paths/images_paths.dart';

class AppScaffold extends StatelessWidget {
  final Widget child;
  final String? title;
  final String? backRoute;
  final bool hasNavBar;
  final bool hasAppBar;
  final String? backgroundImagePath;
  final Gradient gradient;
  final bool hasVectorInAppBar;
  final EdgeInsetsGeometry? padding;

  const AppScaffold({
    super.key,
    required this.child,
    this.title,
    this.backRoute,
    this.hasNavBar = true,
    this.hasAppBar = true,
    this.backgroundImagePath,
    this.gradient = AppGradient.gradientName,
    this.hasVectorInAppBar = true,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar:
          hasAppBar && title != null
              ? AppBar(
                backgroundColor: Colors.transparent,
                elevation: 0,
                leading:
                    backRoute != null
                        ? IconButton(
                          icon: Image.asset(ImagesPaths.arrow, width: 24.w),
                          onPressed: () => context.go(backRoute!),
                        )
                        : null,
                title: Text(
                  title!,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: Colors.white,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                actions:
                    hasVectorInAppBar
                        ? [
                          Padding(
                            padding: EdgeInsets.only(right: 10.w),
                            child: Image.asset(
                              ImagesPaths.vector1,
                              height: 70.h,
                              width: 40.w,
                            ),
                          ),
                        ]
                        : null,
              )
              : null,
      body: Stack(
        children: [
          // Background image (if provided)
          if (backgroundImagePath != null)
            Container(
              width: double.infinity,
              height: double.infinity,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(backgroundImagePath!),
                  fit: BoxFit.cover,
                ),
              ),
            ),

          // Gradient overlay
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(gradient: gradient),
          ),

          // Content
          SafeArea(
            child: Padding(padding: padding ?? EdgeInsets.zero, child: child),
          ),
        ],
      ),
      bottomNavigationBar:
          hasNavBar
              ? SizedBox(
                height: 70.h,
                child: Image.asset(
                  ImagesPaths.bottombar,
                  fit: BoxFit.cover,
                  width: double.infinity,
                ),
              )
              : null,
    );
  }
}
