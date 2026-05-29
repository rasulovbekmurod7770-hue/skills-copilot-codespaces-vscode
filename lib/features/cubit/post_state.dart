import 'package:lesson_tasks/features/cubit/models/post_model.dart';

abstract class PostState {}

final class PostInitial extends PostState{}

final class PostLoading extends PostState{}

final class PostError extends PostState{
  final String massage;

  PostError({required this.massage});
}

final class PostLoaded extends PostState{
  final List<PostModel> posts;

  PostLoaded({required this.posts});
}

final class PostOperationSuccess extends PostState{
  final String massage;

  PostOperationSuccess({required this.massage});
}

