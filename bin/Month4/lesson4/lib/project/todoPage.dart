import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lesson4/project/bloc/todoBloc.dart';
import 'package:lesson4/project/bloc/todoEvent.dart';
import 'package:lesson4/project/bloc/todoState.dart';

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  final TodoBloc _todoBloc = TodoBloc();

  @override
  void dispose() {
    _todoBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Todo")),
      body: Center(
        child: BlocBuilder<TodoBloc, TodoState>(
          bloc: _todoBloc,
          builder: (context, state) {
            if (state is TodoErrorState) {
              return Text(state.errorText);
            } else if (state is TodoLoadingState) {
              return const CircularProgressIndicator();
            } else if (state is TodoLoadedState) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(state.model.id.toString()),
                  Text(state.model.todo),
                  Text(state.model.completed.toString()),
                  Text(state.model.userId.toString()),
                ],
              );
            } else {
              return ElevatedButton(
                onPressed: () {
                  _todoBloc.add(GetEvent());
                },
                child: const Text('Загрузить'),
              );
            }
          },
        ),
      ),
    );
  }
}
