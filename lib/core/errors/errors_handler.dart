import 'package:gymify/core/core_component/show_toast.dart';
import 'package:gymify/core/services/cache_storage_services.dart';
import 'package:gymify/core/services/service_locator.dart';
import 'package:gymify/core/token/data/token_data_source.dart';
import 'package:gymify/core/token/parameters/token_parameters.dart';
import 'package:gymify/core/token/repository/token_repository.dart';
import 'package:gymify/generated/locale_keys.g.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';

import '../utils/app_response.dart';
import 'error_message_model.dart';
import 'exception.dart';
import 'failure.dart';

/// The method of type: [FutureFunction] expresses a waiting condition of type Generic
/// The method of type: [RequestFunction] expresses a waiting condition of type Dio [Response]
typedef FutureFunction<T> = Future<T> Function();
typedef RequestFunction<T> = Future<Response<T>> Function();

/// class [ErrorsHandler] define as Global Exception Handler,
/// [exceptionThrower] handles throw cases of exception according to the application's use cases,
/// [handleEither] handles possible errors and converting to either form.

class ErrorsHandler {
// this function to handle APIs exception this make you don't have to call any try catch in your code
  static Future<AppResponse> exceptionThrower(RequestFunction function) async {
    try {
      /// call Future function and return [AppResponse]
      final response = await function();
      return AppResponse.fromDioResponse(response);
    } on DioException catch (e) {
      // check on Dio Exception
      logger.e(
          "==================== Dio Exception ====================== \n ${e.toString()} \n ${e.response?.data}");

      if (e.response!.statusCode == 401) {
        throw SessionExpiredException();
      }

      // if back end return an error response and its json format
      if (e.response != null && e.response!.data is Map<String, dynamic>) {
        throw ServerException(ErrorMessageModel.fromJson(e.response!));
      }

      // any anther throws to any anther exception types should be here
      // ...

      // un known Exception
      if (e.response != null) {
        throw UnknownException();
      }

      // no internet Exception
      throw NoInternetException();
    } catch (e) {
      logger.d(
          "================== Exception ======================  \n ${e.toString()} \n ${e.runtimeType}");

      // in json parsing error
      if (e is TypeError) {
        throw ParsingException(parsingMessage: e.toString());
      }

      rethrow;
    }
  }

  // this function check possible exceptions and return either (left as Failure , right as Type you generic send)
  static Future<Either<Failure, T>> handleEither<T>(
      FutureFunction<T> future) async {
    try {
      /// first call your [FutureFunction] function
      final result = await future();
      return Right(result);
    } catch (e) {
      /// then catch any errors + check types then return [Left] appropriate [Failure]
      logger.d(
          "================== in handleEither Exception ====================== \n ${e.runtimeType} \n ${e.toString()}");

      if (e is ServerException) {
        return Left(
          ServerFailure(
            e.errorMessageModel.statusMessage,
            statusCode: e.errorMessageModel.statusCode,
          ),
        );
      }
      if (e is NoInternetException) {
        return Left(NoInternetFailure());
      }
      if (e is UnknownException) {
        return Left(UnknownFailure());
      }
      if (e is ForceUpdateException) {
        return Left(ForceUpdateFailure());
      }
      if (e is AppUnderMaintenanceException) {
        return Left(AppUnderMaintenanceFailure());
      }
      // if (e is SessionExpiredException) {
      //   final refreshResult = await TokenRepository(TokenDataSource())
      //       .refreshToken(
      //           TokenParameters(token: CacheStorageServices().refreshToken));

      //   return refreshResult.fold(
      //     (l) => Left(l),
      //     (r) => handleEither(future),
      //   );
      // }
      if (e is ParsingException || e is TypeError) {
        return Left(
          ParsingFailure(
            parsingMessage:
                e is ParsingException ? e.parsingMessage : e.toString(),
          ),
        );
      }
      return Left(Failure(e.toString()));
    }
  }

  static Future<Either<Failure, T>> refreshTokenHandleEither<T>(
      FutureFunction<T> refreshFunction) async {
    try {
      logger
          .d("================== We try refresh token ======================");
      final result = await refreshFunction();
      logger
          .d("================== success refresh token ======================");
      return Right(result);
    } catch (e) {
      logger.e(
          "================== Error in refresh token ${e.runtimeType} ======================");
      showToast(message: LocaleKeys.yourSessionHasExpiredPleaseLogInAgain.tr());
      // TODO: find better place
      await CacheStorageServices().deleteCached();
      return Left(ForceLogoutFailure());
    }
  }
}
