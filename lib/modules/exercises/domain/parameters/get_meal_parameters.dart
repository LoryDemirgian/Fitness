import 'package:equatable/equatable.dart';

class GetMealParameters extends Equatable {
  final String meal;

  const GetMealParameters({required this.meal});

  @override
  // TODO: implement props
  List<Object?> get props => [meal];
}
