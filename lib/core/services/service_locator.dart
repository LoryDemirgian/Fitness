import 'package:gymify/modules/auth/data/data_source/auth_data_source.dart';

import 'package:get_it/get_it.dart';
import 'package:logger/logger.dart';

import '../../modules/auth/data/data_source/auth_reomte_data_source.dart';
import '../../modules/auth/data/repository/forgot_password_repository_imp.dart';
import '../../modules/auth/data/repository/resetpassword_repository_imp.dart' show ResetPasswordRepositoryImp;
import '../../modules/auth/data/repository/signup_repository_imp.dart';
import '../../modules/auth/data/repository/verifyotprepositoryImp.dart';
import '../../modules/auth/domain/repository/forgotpasswordrepository.dart';
import '../../modules/auth/domain/repository/resetpassword_repository.dart';
import '../../modules/auth/domain/repository/signup_repository.dart';
import '../../modules/auth/domain/repository/verifyotp_repository.dart';
import '../../modules/auth/presentation/blocs/forgotpassword/forgotpassword_bloc.dart';
import '../../modules/auth/presentation/blocs/register/signup_bloc.dart';
import '../../modules/auth/presentation/blocs/resetpassword/resetpassword_bloc.dart';
import '../../modules/auth/presentation/blocs/verifyregister/verifyotpbloc.dart';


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

    sl.registerFactory(() => ForgotPasswordBloc(sl()));
    sl.registerFactory(() => SignUpBloc(sl()));
    sl.registerFactory(() => VerifyOtpBloc(sl()));
    sl.registerFactory(() => ResetPasswordBloc(sl()));



    //// REPOSITORIES


    //new repositores
    sl.registerLazySingleton<SignUpRepository>(() => SignUpRepositoryImp(sl()));
    sl.registerLazySingleton<VerifyOtpRepository>(() => VerifyOtpRepositoryImp(sl()));
    sl.registerLazySingleton<ForgotPasswordRepository>(() => ForgotPasswordRepositoryImp(sl()));
    sl.registerLazySingleton<ResetPasswordRepository>(() => ResetPasswordRepositoryImp(sl()));




    //// DATA SOURCES
    sl.registerLazySingleton<AuthDataSource>(() => AuthRemoteDataSourceImp());




  }
}
