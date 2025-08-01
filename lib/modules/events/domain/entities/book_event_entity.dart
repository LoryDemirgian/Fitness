import 'package:equatable/equatable.dart';

class BookEventEntity extends Equatable {
  final String message;

  const BookEventEntity({required this.message});

  @override
  List<Object?> get props => [message];
}
