import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lesson_tasks/features/users/cubit/user_cubit.dart';
import 'package:lesson_tasks/features/users/cubit/user_state.dart';
import 'package:lesson_tasks/features/users/model/user_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<UserCubit>().getUsers();
  }

  TextEditingController namecontroller = TextEditingController();
  TextEditingController lastnamecontroller = TextEditingController();
  TextEditingController citycontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<UserCubit, UserState>(
        builder: (context, state) {
          if (state is UserLoading) {
            return Center(child: CircularProgressIndicator.adaptive());
          } else if (state is UserError) {
            return Center(child: Text(state.message));
          } else if (state is UserLoaded) {
            return ListView.separated(
              itemCount: state.users.length,
              separatorBuilder: (context, index) => SizedBox(height: 10),
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(state.users[index].name),
                  trailing: Row(
                    mainAxisSize: .min,
                    children: [
                      IconButton(
                        onPressed: () {
                          context.read<UserCubit>().deleteUser("31");
                        },
                        icon: Icon(Icons.edit),
                      ),
                      IconButton(onPressed: () {}, icon: Icon(Icons.delete)),
                    ],
                  ),
                );
              },
            );
          }
          return SizedBox();
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (diologcontext) {
              final namecontroller = TextEditingController();
              final formkey = GlobalKey<FormState>();
              return AlertDialog(
                title: Text("create new user"),
                content: Form(
                  key: formkey,
                  child: TextFormField(
                    controller: namecontroller,
                    decoration: InputDecoration(
                      hintText: "name",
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
                    onPressed: () {
                      final UserModel newUser = UserModel(
                        name: namecontroller.text.toString(),
                        lastname: lastnamecontroller.text.trim(),
                        city: citycontroller.text.trim(),
                        image: "",
                        id: "",
                      );
                      context.read<UserCubit>().createUser(newUser);
                      Navigator.pop(context);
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
