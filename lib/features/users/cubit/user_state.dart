import 'package:lesson_tasks/features/users/model/user_model.dart';

abstract class UserState {}

final class UserInitial extends UserState {}

final class UserLoading extends UserState {}

final class UserError extends UserState {
  final String message;

  UserError({required this.message});
}

final class UserLoaded extends UserState {
  final List<UserModel> users;

  UserLoaded({required this.users});
}

final class UserOperationSucces extends UserState{
  final String massage;

  UserOperationSucces({required this.massage});
}
