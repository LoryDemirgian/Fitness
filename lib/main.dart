import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gymify/core/routes/app_routes.dart';
import 'package:gymify/core/services/app_info_service.dart';
import 'package:gymify/core/services/cache_storage_services.dart';
import 'package:gymify/core/services/service_locator.dart';
import 'package:gymify/core/themes/app_theme.dart';
import 'package:gymify/core/translations/app_local.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:gymify/modules/exercises/presentation/blocs/meals_bloc.dart/meals_bloc.dart';
import 'package:gymify/modules/music/presentation/blocs/music_bloc.dart';
import 'package:gymify/modules/users/presentation/blocs/comment_bloc/comment_bloc.dart';
import 'package:gymify/modules/users/presentation/blocs/rate_bloc.dart/rate_bloc.dart';
import 'core/utils/print_log.dart';
import 'generated/codegen_loader.g.dart';

Future<void> initVariables() async {
  ServicesLocator().init();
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
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => sl<CommentBloc>()),
          BlocProvider(create: (context) => sl<RateBloc>()),
          BlocProvider(create: (context) => sl<MealsBloc>()),
          // BlocProvider(create: (context) => sl<MusicBloc>()),
        ],

        child: const MyApp(),
      ),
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
    return ScreenUtilInit(
      designSize: const Size(430, 932),
      ensureScreenSize: true,
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp.router(
          theme: AppTheme().lightTheme,
          debugShowCheckedModeBanner: false,
          localizationsDelegates: context.localizationDelegates,
          supportedLocales: context.supportedLocales,
          locale: context.locale,
          title: 'Gymify',
          routerConfig: AppRoutes.router,
        );
      },
    );
  }
}
