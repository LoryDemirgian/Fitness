// import 'package:gymify/core/errors/errors_handler.dart';
// import 'package:gymify/core/errors/failure.dart';
// import 'package:gymify/core/token/data/token_data_source.dart';
// import 'package:gymify/core/token/models/entities/token_entity.dart';
// import 'package:gymify/core/token/parameters/token_parameters.dart';

// import 'package:dartz/dartz.dart';

// class TokenRepository {
//   final TokenDataSource tokenDataSource;
//   TokenRepository(this.tokenDataSource);

//   Future<Either<Failure, TokenEntity>> refreshToken(
//       TokenParameters parameters) {
//     return ErrorsHandler.refreshTokenHandleEither(
//       () => tokenDataSource.refreshToken(parameters),
//     );
//   }
// }
