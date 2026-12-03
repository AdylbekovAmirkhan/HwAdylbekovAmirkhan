import 'package:flutter/material.dart';
import 'package:hw6/models/todo_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hw6/repository/todo_repository.dart';
part 'todo_event.dart';
part 'todo_state.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  final TodoRepository repository = TodoRepository();
  TodoBloc() : super(TodoInitial()) {
    on<LoadTodoEvent>((event, emit) async {
      try{
        emit(LoadingTodoState());
        final List<TodoModel> list = await repository.getTodos();
        emit(LoadedTodoState(list: list));
      }
      catch(e, s) {
        print(e);
        print(s);
        emit(ErrorTodoState());
      }
    });
  }
}