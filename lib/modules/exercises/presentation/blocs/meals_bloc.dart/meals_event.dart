part of 'meals_bloc.dart';

sealed class MealsEvent extends Equatable {}

class GetMealsEvent extends MealsEvent {
  final String meal;

  GetMealsEvent({required this.meal});
  @override
  List<Object?> get props => [meal];
}
