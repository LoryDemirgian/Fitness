import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/paths/images_paths.dart';
import '../../../../core/themes/app_color.dart' show AppColor, AppGradients;
import '../../../../generated/locale_keys.g.dart';
import '../components/appscaffold.dart';
import '../components/positionedbutton.dart';
import '../routes/login_route.dart';
import '../routes/register_route.dart';
import 'package:go_router/go_router.dart';

/*class IntroScreen extends StatelessWidget {
  const IntroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: AppColor.onboardingGradient,
        ),
        child: Column(
          children: [
            // Group image with vector and text overlaid
            SizedBox(
              height: 260.h,
              width: double.infinity,
              child:
              Container(
                width: double.infinity,
                height: 260.h,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(ImagesPaths.Group),
                    fit: BoxFit.cover,
                  ),
                ),
                padding: EdgeInsets.only(top: 10.h, left: 5.w),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.asset(
                      ImagesPaths.vector1,
                      height: 150.h,
                      width: 100.w,
                    ),
                    SizedBox(width: 10.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          LocaleKeys.hgym.tr(),
                          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            color: Colors.white,
                            fontSize: 30.sp,
                            fontWeight: FontWeight.w400,
                          ),
                          textAlign: TextAlign.left,
                        ),
                        Text(
                          LocaleKeys.healthyCommunityGym.tr(),
                          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            color: Colors.white,
                            fontSize: 10.sp,
                            fontWeight: FontWeight.w400,
                          ),
                          textAlign: TextAlign.left,
                        ),
                      ],
                    ),
                  ],
                ),
              ),

            ),

            // Middle big image
            Image.asset(
              ImagesPaths.vector2,
              width: 200.w,
              height: 400.h,
            ),

            // Sign In button with spacing
            Padding(
              padding: EdgeInsets.only(top: 20.h),
              child: PositionedButton(
                text: LocaleKeys.signInn.tr(),
                borderRadius: 40,
                textColor: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
                onPressed: () => context.push(LoginRoute.name),
              ),
            ),

            // Register button with spacing
            Padding(
              padding: EdgeInsets.only(top: 10.h),
              child: PositionedButton(
                text: LocaleKeys.regestec.tr(),
                borderRadius: 40,
                textColor: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
                onPressed: () => context.push(SignUpRoute.name),
              ),
            ),

            const Spacer(), // pushes navbar to the bottom

            // Bottom navbar image (aligned properly)
            SizedBox(
              height: 50.h,
              width: double.infinity,
              child: Image.asset(
                ImagesPaths.navbar,
                fit: BoxFit.cover,
              ),
            ),
          ],
        ),
      ),
    );
  }
}*/

class IntroScreen extends StatelessWidget {
  const IntroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      hasNavBar: false, // We'll handle the navbar manually in this screen
      hasAppBar: false, // No app bar needed for intro screen
      gradient: AppColor.onboardingGradient,
      child: Column(
        children: [
          // Group image with vector and text overlaid
          SizedBox(
            height: 260.h,
            width: double.infinity,
            child: Container(
              width: double.infinity,
              height: 260.h,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(ImagesPaths.Group),
                  fit: BoxFit.cover,
                ),
              ),
              padding: EdgeInsets.only(top: 10.h, left: 5.w),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset(
                    ImagesPaths.vector1,
                    height: 150.h,
                    width: 100.w,
                  ),
                  SizedBox(width: 10.w),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        LocaleKeys.hgym.tr(),
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: Colors.white,
                          fontSize: 30.sp,
                          fontWeight: FontWeight.w400,
                        ),
                        textAlign: TextAlign.left,
                      ),
                      Text(
                        LocaleKeys.healthyCommunityGym.tr(),
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: Colors.white,
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w400,
                        ),
                        textAlign: TextAlign.left,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Middle big image
          Image.asset(
            ImagesPaths.vector2,
            width: 200.w,
            height: 400.h,
          ),

          // Sign In button with spacing
          Padding(
            padding: EdgeInsets.only(top: 20.h),
            child: PositionedButton(
              text: LocaleKeys.signInn.tr(),
              borderRadius: 40,
              textColor: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
              onPressed: () => context.push(LoginRoute.name),
            ),
          ),

          // Register button with spacing
          Padding(
            padding: EdgeInsets.only(top: 10.h),
            child: PositionedButton(
              text: LocaleKeys.regestec.tr(),
              borderRadius: 40,
              textColor: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
              onPressed: () => context.push(SignUpRoute.name),
            ),
          ),

          const Spacer(), // pushes navbar to the bottom

          // Bottom navbar image (aligned properly)
          SizedBox(
            height: 50.h,
            width: double.infinity,
            child: Image.asset(
              ImagesPaths.navbar,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
}