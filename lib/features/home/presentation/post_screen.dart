import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lesson_tasks/features/cubit/models/post_model.dart';
import 'package:lesson_tasks/features/cubit/post_cubit.dart';
import 'package:lesson_tasks/features/cubit/post_state.dart';
// import 'package:lesson_tasks/features/home/provider/notes_provider.dart';
// import 'package:provider/provider.dart';

class PostScreen extends StatefulWidget {
  const PostScreen({super.key});

  @override
  State<PostScreen> createState() => _NotesScreenState();
}



class _NotesScreenState extends State<PostScreen> {

@override
  void initState() {
    super.initState();
    context.read<PostCubit>().getPosts();
  }
  
  TextEditingController noteController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Note taking"), centerTitle: true),
      body: BlocBuilder<PostCubit, PostState>(
        builder: (context, state) {
          if (state is PostLoading) {
            return Center(child: CircularProgressIndicator.adaptive());
          } else if (state is PostError) {
            return Center(child: Text(state.massage));
          } else if (state is PostLoaded) {
            return ListView.separated(
              separatorBuilder: (context, index) => const SizedBox(height: 10),

              itemCount: state.posts.length,
              itemBuilder: (context, index) {
                final PostModel post = state.posts[index];
                return ListTile(title: Text(post.title));
              },
            );
          }
          return Center(child: Text(state.runtimeType.toString()));
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (diologcontext) {
              final noteController = TextEditingController();
              final formkey = GlobalKey<FormState>();
              return AlertDialog(
                title: Text("Write a note"),
                content: Form(
                  key: formkey,
                  child: TextFormField(
                    controller: noteController,
                    decoration: InputDecoration(
                      hintText: "What do you want to do today?",
                      border: OutlineInputBorder(
                        borderRadius: .circular(20),
                        borderSide: BorderSide(color: Colors.black, width: 1),
                      ),
                    ),
                  ),
                ),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text(
                      "cancel",
                      style: TextStyle(
                        color: Colors.red,
                        fontSize: 14,
                        fontWeight: .w500,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed:  () {
                      final PostModel post = PostModel(id: 1, userId: 1, title: noteController.text.trim(), body: "new body");
                      context.read<PostCubit>().createPosts(post);
                    },
                    child: Text(
                      "add",
                      style: TextStyle(
                        color: Colors.blue,
                        fontSize: 14,
                        fontWeight: .w500,
                      ),
                    ),
                  ),
                ],
              );
            },
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
