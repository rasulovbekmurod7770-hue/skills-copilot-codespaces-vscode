import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lesson_tasks/features/users/cubit/user_state.dart';
import 'package:lesson_tasks/features/users/model/user_model.dart';
import 'package:lesson_tasks/features/users/repo/user_repo.dart';

class UserCubit extends Cubit<UserState> {
  UserCubit() : super(UserInitial());

  Future<void> getUsers() async {
    emit(UserLoading());
    try {
      final users = await UserRepo().getUsers();
      emit(UserLoaded(users: users));
    } catch (e) {
      emit(UserError(message: e.toString()));
    }
  }

  Future<void> createUser(UserModel user) async {
    emit(UserLoading());
    try {
      final newUser = UserRepo().createUser(user);
      emit(UserOperationSucces(massage: "post successfully created "));
    } catch (e) {
      emit(UserError(message: e.toString()));
    }
  }

  Future<void> editUser(UserModel user) async {
    emit(UserLoading());
    try {
      final newUser = await UserRepo().editUser(user);
      emit(UserOperationSucces(massage: "successfully edited ${newUser.name}"));
    } catch (e) {
      emit(UserError(message: e.toString()));
    }
  }

  Future<void> deleteUser(String id)async{
    emit(UserLoading());
    try {
      final deletedUser = UserRepo().deleteUser(id);
      emit(UserOperationSucces(massage: "user successfully deleted $id"));
    } catch (e) {
      emit(UserError(message: e.toString()));
    }
  }
}
