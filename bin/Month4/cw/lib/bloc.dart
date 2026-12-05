import 'package:cw/repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'model.dart';
part 'event.dart';
part 'state.dart';

class BlocTodo extends Bloc<TodoEvent, TodoState> {
  final Repository repository = Repository();
  BlocTodo() : super(InitState()) {
    on<LoadTodoEvent>((event, emit) async {
      try {
        emit(LoadingState());
        final TodoModel todo = await repository.getTodo();
        emit(LoadedTodoState(todo: todo));
      } catch (e, s) {
        emit(ErrorState());
        print(e);
        print(s);
      }
    },);
  }
}