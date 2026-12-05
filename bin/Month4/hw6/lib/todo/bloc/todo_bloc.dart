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
      try {
        emit(LoadingTodoState());
        final List<TodoModel> list = await repository.getTodos();
        emit(LoadedTodoState(list: list));
      } catch (e, s) {
        print(e);
        print(s);
        emit(ErrorTodoState());
      }
    });
    on<CreateTodoEvent>((event, emit) async {
      try {
        emit(LoadingTodoState());
        final TodoModel todoModel = await repository.createTodo(
          event.todoModel
        );
        emit(SuccessCreatedTodoState(todoModel));
      } catch (e, s) {
        print(e);
        print(s);
        emit(ErrorTodoState());
      }
    });
    on<DeleteTodoEvent>((event, emit) async {
      try {
        final curstate = state;
        if (curstate is LoadedTodoState) {
          await repository.deleteTodo(event.id);
          final updlist = curstate.list.toList()
            ..removeWhere((todo) => todo.id == event.id);

          emit(LoadedTodoState(list: updlist));
        }
      } catch (e) {
        print(e);
      }
    });
  }
}
