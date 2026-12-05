part of 'bloc.dart';

sealed class TodoEvent {}

class LoadTodoEvent extends TodoEvent {}

class CreateTodoEvent extends TodoEvent {
  final TodoEvent;
  CreateTodoEvent({required this.TodoEvent});
}