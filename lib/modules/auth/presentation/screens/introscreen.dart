import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gymify/modules/auth/presentation/screens/signup.dart';
import '../../../../core/paths/images_paths.dart';
import '../../../../core/themes/app_color.dart' show AppColor, AppGradients;
import '../../../../generated/locale_keys.g.dart';
import '../components/positionedbutton.dart';
import '../routes/register_route.dart';
import 'package:go_router/go_router.dart';

class IntroScreen extends StatelessWidget {
  const IntroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: Stack(
        children: [
          Positioned(
            left: -9.w,
            top: 19.h,
            child: Stack(
            children: [
            Container(
            width: 453.w,
            height: 919.h,
            decoration: const BoxDecoration(
              gradient: AppColor.onboardingGradient,
            ),
          ),
           ],
           ),
          ),
          Positioned(
            top: -60.h,
            left: -85.w,
            height: 310.h,
            width: 619.w,
            child:
            Stack(
                children:[
                  Image.asset(
                    ImagesPaths.Group,
                    fit: BoxFit.contain,
                  ),
                 // AssetImage(ImagesPaths.onboarding),
                  //
                  Positioned(
                    top: 30.h, // adjust this to move your second image
                    left: 100.w,
                    child:
                    Row(children:[
                      Image.asset(
                        ImagesPaths.vector1,
                        height: 150.h, // you can size it too
                        width: 100.w,
                      ),
                      Column(
                          children:[
                            Text(
                          LocaleKeys.hgym.tr(),
                              style:
                              Theme.of(context).textTheme.titleSmall?.copyWith(
                                color: Colors.white,
                                fontSize: 30.sp,
                                fontWeight: FontWeight.w400,
                              )


                            ),
                            Text(
                             LocaleKeys.healthyCommunityGym.tr(),
                              style:
                           Theme.of(context).textTheme.titleSmall?.copyWith(
                             color: Colors.white,
                             fontSize: 10.sp,
                             fontWeight: FontWeight.w400,
                           )

                             // Text(LocaleKeys.healthyCommunityGym.tr()),
                            )
                          ]
                      ),

                    ]),


                  ),
                ]
            ),
          ),
          Padding(
            padding: EdgeInsets.only(bottom: 100.h), // adjust value as needed
            child: Align(
              alignment: Alignment.center,
              child: Image.asset(
                ImagesPaths.vector2,
                width: 200.w,
                height: 600.h,
              ),
            ),
          ),
          SizedBox(height: 15,),
          PositionedButton(
             text: LocaleKeys.signInn.tr(),
            top: 615,
            left: 85,
            width: 224,
            height: 74,
            borderRadius: 40,
            textColor: Colors.white,
            fontSize: 28,
            fontWeight: FontWeight.bold,
            onPressed: () =>context.push(SignUpRoute.name),
          ),
          PositionedButton(
            text: LocaleKeys.regestec.tr(),
            top: 700,
            left: 85,
            width: 228,
            height: 74,
            borderRadius: 40,
            textColor: Colors.white,
            fontSize: 28,
            fontWeight: FontWeight.bold,
            onPressed: () =>  context.push(SignUpRoute.name),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Image.asset(
              ImagesPaths.navbar,
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),

    );
  }
}
