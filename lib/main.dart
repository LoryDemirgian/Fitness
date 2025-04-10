import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:gymify/core/constants/apis_urls.dart';
import 'package:gymify/core/routes/app_routes.dart';
import 'package:gymify/core/services/app_info_service.dart';
import 'package:gymify/core/services/cache_storage_services.dart';
import 'package:gymify/core/services/service_locator.dart';
import 'package:gymify/core/themes/app_theme.dart';
import 'package:gymify/core/translations/app_local.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import 'core/utils/print_log.dart';
import 'generated/codegen_loader.g.dart';

Future<void> initVariables() async {
  ServicesLocator().init();
  await ApisUrls().initBaseUrl();
  await AppInfoService().initInfo();
  await CacheStorageServices.init();
  await CacheStorageServices().initCacheLanguage();
  await EasyLocalization.ensureInitialized();
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initVariables();

  // set up easy_localization lib
  runApp(
    EasyLocalization(
      supportedLocales: AppLocale().supportedLocales,
      fallbackLocale: AppLocale().english,
      path: 'resources/langs',
      assetLoader: const CodegenLoader(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    printLog("update Material app");
    printLog("Current Language: ${AppLocale().currentLanguage(context)}");
    printLog("Cache Language: ${AppLocale().currencyCacheLanguage()}");
    // return Sizer Builder
    return ResponsiveSizer(builder: (context, orientation, deviceType) {
      return AdaptiveTheme(
        light: AppTheme().lightTheme(context),
        dark: AppTheme().darkTheme(context),
        initial: AdaptiveThemeMode.light,
        builder: (theme, darkTheme) => MaterialApp.router(
          localizationsDelegates: context.localizationDelegates,
          supportedLocales: context.supportedLocales,
          locale: context.locale,
          title: 'Base project v2',
          theme: theme,
          darkTheme: darkTheme,
          routerConfig: AppRoutes.router,
        ),
      );
    });
  }
}
