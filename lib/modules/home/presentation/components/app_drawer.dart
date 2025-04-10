import 'package:gymify/core/constants/app_colors.dart';
import 'package:gymify/core/enums/app_languages.dart';
import 'package:gymify/core/services/cache_storage_services.dart';
import 'package:gymify/core/themes/app_theme.dart';
import 'package:gymify/core/translations/app_local.dart';
import 'package:gymify/generated/locale_keys.g.dart';
import 'package:gymify/modules/home/presentation/routes/home_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
          child: ListView(
        padding: EdgeInsets.symmetric(vertical: 2.w, horizontal: 5.w),
        children: [
          SizedBox(height: 15.w),
          _buildThemeComponent(context),
          SizedBox(height: 6.w),
          _buildLanguageComponent(context),
          SizedBox(height: 6.w),
          _buildLogoutComponent(context),
        ],
      )),
    );
  }

  Widget _buildThemeComponent(BuildContext context) => Row(
        children: [
          const Icon(Icons.dark_mode_outlined),
          SizedBox(width: 2.w),
          TextButton(
            onPressed: () => AppTheme().changeTheme(context),
            child: Text(
              AppTheme().isLight(context)
                  ? LocaleKeys.darkMode.tr()
                  : LocaleKeys.lightMode.tr(),
              style: Theme.of(context).textTheme.bodySmall,
            ),
          )
        ],
      );

  Widget _buildLogoutComponent(BuildContext context) => Row(
        children: [
          const Icon(Icons.logout),
          SizedBox(width: 3.w),
          TextButton(
            onPressed: () => _logout(context),
            child: Text(
              LocaleKeys.logout.tr(),
              style: Theme.of(context)
                  .textTheme
                  .bodySmall!
                  .copyWith(color: AppColors.red),
            ),
          )
        ],
      );
}

void _logout(BuildContext context) async {
  await CacheStorageServices().removeToken();
  Future.delayed(
    Duration.zero,
    () => context.go(HomeRoute.name),
  );
}

Widget _buildLanguageComponent(BuildContext context) => Row(
      children: [
        const Icon(Icons.translate),
        SizedBox(width: 2.w),
        TextButton(
          onPressed: () =>
              AppLocale().changeLanguage(context, AppLanguages.english),
          child: Text(
            LocaleKeys.arabic.tr(),
            style: AppLocale().isArabic(context)
                ? Theme.of(context).textTheme.displaySmall
                : Theme.of(context).textTheme.bodySmall,
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 1.w),
          child: Text(
            "/",
            style: Theme.of(context).textTheme.displayLarge,
          ),
        ),
        TextButton(
          onPressed: () =>
              AppLocale().changeLanguage(context, AppLanguages.arabic),
          child: Text(
            LocaleKeys.english.tr(),
            style: AppLocale().isEnglish(context)
                ? Theme.of(context).textTheme.displaySmall
                : Theme.of(context).textTheme.bodySmall,
          ),
        ),
      ],
    );
