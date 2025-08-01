import 'package:gymify/core/utils/base_parameters.dart';

class GetUsersParameters extends BaseParameters {
  final String role;

  const GetUsersParameters({required this.role});

  @override
  List<Object?> get props => [role];

  @override
  Map<String, dynamic> toJson() {
    return {"role": role};
  }
}
