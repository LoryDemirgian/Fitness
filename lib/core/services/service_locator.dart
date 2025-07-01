import 'package:gymify/modules/auth/data/data_source/auth_data_source.dart';
import 'package:get_it/get_it.dart';
import 'package:gymify/modules/auth/data/data_source/auth_remote_data_source_imp.dart';
import 'package:gymify/modules/auth/presentation/blocs/login_bloc/login_bloc.dart';
import 'package:gymify/modules/auth/presentation/blocs/register_bloc.dart/register_bloc.dart';
import 'package:gymify/modules/auth/presentation/blocs/verify_otp_bloc/verify_otp_bloc.dart';
import 'package:gymify/modules/home/data/data_source/home_data_source.dart';
import 'package:gymify/modules/home/data/data_source/home_remote_data_source_imp.dart';
import 'package:gymify/modules/home/data/repository/home_repository_imp.dart';
import 'package:gymify/modules/home/domain/repository/home_repository.dart';
import 'package:gymify/modules/home/presentation/blocs/ads_bloc/ads_bloc.dart';
import 'package:gymify/modules/home/presentation/blocs/posts_bloc/posts_bloc.dart';
import 'package:logger/logger.dart';
import '../../modules/auth/data/repository/auth_repository_imp.dart';
import '../../modules/auth/domain/repository/auth_repository.dart';

final sl = GetIt.instance;
final Logger logger = Logger();

/// This class [ServicesLocator] is define to inject values and variables (Objects) into memory when the application is opened,
/// those values will remain stored and preserved for direct access in randomaccess memory according to the specified conditions
/// and situations.
///
/// The concept of injection depends on dependency injection, using the get_it library to provide this type of service,
///
/// it is necessary You have to call [ServicesLocator.init] in main.dart, main finction, before [runApp]
///
/// 1- to inject Your Bloc object use [registerFactory] function
///    Ex:   sl.registerFactory(() => YourBloc(sl()));
/// 2- to inject Your Repository, Data Source object use [registerLazySingleton] function
///    Ex:   sl.registerLazySingleton(() => YourDataSource());
///    Ex:   sl.registerLazySingleton(() => YourDataSource());
///
/// you can get any Object you inject by call [sl]
///    Ex: sl<YourBloc>();

// TODO: add (BLOCs , REPOSITORIES , DATA SOURCES)
class ServicesLocator {
  static ServicesLocator? _instance;
  ServicesLocator._();
  factory ServicesLocator() => _instance ??= ServicesLocator._();

  void init() {
    //// BLOCS

    sl.registerFactory(() => LoginBloc(sl()));
    sl.registerFactory(() => RegisterBloc(sl()));
    // sl.registerFactory(() => SignUpBloc(sl()));
    sl.registerFactory(() => VerifyOtpBloc(sl()));
    sl.registerFactory(() => AdsBloc(sl()));
    sl.registerFactory(() => PostsBloc(sl()));
    // sl.registerFactory(() => ResetPasswordBloc(sl()));

    //// REPOSITORIES

    //new repositores
    sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImp(sl()));
    sl.registerLazySingleton<HomeRepository>(() => HomeRepositoryImp(sl()));

    //// DATA SOURCES
    sl.registerLazySingleton<HomeDataSource>(() => HomeRemoteDataSourceImp());
    sl.registerLazySingleton<AuthDataSource>(() => AuthRemoteDataSourceImp());
  }
}
