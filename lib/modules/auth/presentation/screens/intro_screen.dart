import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:gymify/core/constants/app_colors.dart';
import 'package:gymify/core/core_component/app_button.dart';
import 'package:gymify/core/extensions/ui_extensions/app_button_theme.dart';
import 'package:gymify/core/paths/images_paths.dart';
import 'package:gymify/core/paths/svgs_paths.dart';
import 'package:gymify/generated/locale_keys.g.dart';
import 'package:gymify/modules/auth/presentation/components/app_image.dart';
import 'package:gymify/modules/auth/presentation/routes/login_route.dart';
import 'package:gymify/modules/auth/presentation/routes/register_route.dart';

class IntroScreen extends StatelessWidget {
  const IntroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppImage(
        image: ImagesPaths.loginImage,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            SizedBox(height: 100.h),
            SvgPicture.asset(SvgsPaths.loginIcon),
            SizedBox(height: 20.h),
            SizedBox(
              width: 343.w,
              child: Text(
                LocaleKeys.discoverHowToShapeTheBody.tr(),
                softWrap: true,
                style: Theme.of(context).textTheme.displayLarge!.copyWith(
                  color: AppColors.white,
                  fontWeight: FontWeight.w800,
                  fontSize: 30.sp,
                ),
              ),
            ),
            SizedBox(height: 20.h),

            AppButton(
              label: LocaleKeys.login.tr(),
              onTap: () => context.pushNamed(LoginRoute.name),
            ),
            SizedBox(height: 20.h),
            Text(
              LocaleKeys.or.tr(),
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            SizedBox(height: 20.h),
            AppButton(
              label: LocaleKeys.createAccount.tr(),
              onTap: () => context.pushNamed(RegisterRoute.name),
              decoration: Theme.of(context).loginButtonTheme,
            ),
          ],
        ),
      ),
    );
  }
}
