import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lesson_tasks/features/cubit/models/post_model.dart';
import 'package:lesson_tasks/features/cubit/post_state.dart';
import 'package:lesson_tasks/features/cubit/repository/post_repo.dart';

class PostCubit extends Cubit<PostState>{
  PostCubit() : super(PostInitial());

  Future<void> getPosts()async {
    emit(PostLoading());
    try {
      final posts = await PostRepo().getPosts();
      emit(PostLoaded(posts: posts));
    } catch (e) {
      emit(PostError(massage: e.toString()));
    }
  }

  Future <void> createPosts(PostModel post)async{
    emit(PostLoading());
    try {
      final newPost = await PostRepo().createPost(post);
      emit(PostOperationSuccess(massage: "post successfully created ${newPost.title}"));
    } catch (e) {
      emit(PostError(massage: e.toString()));
    }
  }
}