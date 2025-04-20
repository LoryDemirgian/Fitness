import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gymify/modules/authentication/presentation/screens/signup.dart';

import '../../../../core/themes/gradient.dart' show AppGradients;
import '../../../../generated/locale_keys.g.dart';
import '../../../auth/presentation/screens/login_screen.dart';
//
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
             // update the path accordingly

          child: Stack(
          children: [
            Container(
            width: 453.w,
            height: 919.h,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/onboarding.png"),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Container(
            width: 453.w,
            height: 919.h,
            decoration: const BoxDecoration(
              gradient: AppGradients.onboardingGradient,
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
                    'assets/images/Group 1.png',
                    fit: BoxFit.contain,
                  ),
                  Positioned(
                    top: 30.h, // adjust this to move your second image
                    left: 100.w,
                    child:
                    Row(children:[
                      Image.asset(
                        'assets/images/Vector 1.png',
                        height: 150.h, // you can size it too
                        width: 100.w,
                      ),
                      Column(
                          children:[
                            Text(
                              'H.C GYM',
                              style: GoogleFonts.inknutAntiqua(
                                color: Colors.white,
                                fontSize: 30.sp,
                                fontWeight: FontWeight.w400,
                              ),

                            ),
                            Text(
                              "  HEALTHY COMMUNITY GYM",
                              style: GoogleFonts.inknutAntiqua(
                                color: Colors.white,
                                fontSize: 10.sp,
                                fontWeight: FontWeight.w400,
                              ),

                             // Text(LocaleKeys.healthyCommunityGym.tr()),
                            )
                          ]
                      )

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
                'assets/images/Vector 1 (1).png',
                width: 200.w,
                height: 600.h,
              ),
            ),
          ),

          SizedBox(height: 15,),
          Positioned(
            top: 615.h,
            left: 85.w,
            child: Container(
              width: 224.w,
              height: 74.h,
              decoration: BoxDecoration(
                color: const Color(0xFFF612567),
                borderRadius: BorderRadius.circular(32.r),
              ),
              child: TextButton(
                onPressed: () {
                 context.pushNamed("");
                 //يساعد بلترجيع للصفحة يلي بدنا ياها
                    // context.goNamed(signuproute.named),
                },
                child: Text(
                  'SIGN IN',
                  style: GoogleFonts.inknutAntiqua(
                    color: Colors.white,
                    fontSize: 30.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),
          ),

          Positioned(
            top: 700.h,
            left: 85.w,
            child: Container(
              width: 228.w,
              height: 74.h,
              decoration: BoxDecoration(
                color: const Color(0xFFF612567),
                borderRadius: BorderRadius.circular(32.r),
              ),
              child: TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const SignUpScreen()),
                  );
                },
                child: Text(
                  'REGESTEC',
                  style: GoogleFonts.inknutAntiqua(
                    color: Colors.white,
                    fontSize: 30.sp,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Image.asset(
              'assets/images/Rectangle 2.png',
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),

    );
  }
}
