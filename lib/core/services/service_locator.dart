import 'package:gymify/modules/auth/data/data_source/auth_data_source.dart';
import 'package:gymify/modules/auth/data/data_source/auth_remote_data_source_imp.dart';
import 'package:gymify/modules/auth/data/repository/auth_repository_imp.dart';
import 'package:gymify/modules/auth/domain/repository/auth_repository.dart';
import 'package:gymify/modules/auth/presentation/blocs/login/login_bloc.dart';
import 'package:gymify/modules/auth/presentation/blocs/register/register_bloc.dart';
import 'package:gymify/modules/home/data/data_source/home_data_source.dart';
import 'package:gymify/modules/home/data/data_source/home_data_source_imp.dart';
import 'package:gymify/modules/home/data/repository/home_repository_imp.dart';
import 'package:gymify/modules/home/domain/repository/home_repository.dart';
import 'package:gymify/modules/home/presentation/blocs/home_bloc/home_bloc.dart';
import 'package:gymify/modules/home/presentation/blocs/items_pagination_bloc/items_pagination_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:logger/logger.dart';

import '../../modules/authentication/data/data_source/Authentication_data_source.dart';
import '../../modules/authentication/data/data_source/authentication_reomte_data_source.dart';
import '../../modules/authentication/data/repository/signup_repository_imp.dart';
import '../../modules/authentication/data/repository/verifyotprepositoryImp.dart';
import '../../modules/authentication/domain/repository/signup_repository.dart';
import '../../modules/authentication/domain/repository/verifyotp_repository.dart';
import '../../modules/authentication/presentation/blocs/register/signup_bloc.dart';
import '../../modules/authentication/presentation/blocs/verifyregister/verifyotpbloc.dart';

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
    sl.registerFactory(() => HomeBloc(sl()));
    sl.registerFactory(() => ItemsPaginationBloc(sl()));

    //new
    sl.registerFactory(() => SignUpBloc(sl()));
   sl.registerFactory(() => VerifyOtpBloc(sl()));



    //// REPOSITORIES
    sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImp(sl()));
    sl.registerLazySingleton<HomeRepository>(() => HomeRepositoryImp(sl()));

    //new repositores
    sl.registerLazySingleton<SignUpRepository>(() => SignUpRepositoryImp(sl()));
    sl.registerLazySingleton<VerifyOtpRepository>(() => VerifyOtpRepositoryImp(sl()));


    //// DATA SOURCES
    sl.registerLazySingleton<AuthDataSource>(() => AuthRemoteDataSourceImp());
    sl.registerLazySingleton<HomeDataSource>(() => HomeDataSourceImp());

    //new Datasources
    sl.registerLazySingleton<AuthenticationDataSource>(() => AuthenticationRemoteDataSourceImp());

  }
}
