import 'package:flutter/material.dart';
import 'bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});
  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  final BlocTodo _todoBloc = BlocTodo();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: BlocBuilder<BlocTodo, TodoState>(
          bloc: _todoBloc,
          builder: (context, state) {
            if (state is ErrorState) {
              return Text("error");
            }
            if (state is LoadingState) {
              return CircularProgressIndicator.adaptive();
            }
            if (state is LoadedTodoState) {
              return Column(
                children: [
                  Text(state.todo.id.toString()),
                  Text(state.todo.todo),
                  Text(state.todo.completed.toString()),
                  Text(state.todo.userId)
                ],
              );
            }
            return TextButton(onPressed: () {
              _todoBloc.add(LoadTodoEvent());
            }, child: Text("Load"));
          },
        ),
      ),
    );
  }
}
