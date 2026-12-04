part of 'todo_bloc.dart';

@immutable
sealed class TodoEvent {}
final class LoadTodoEvent extends TodoEvent {}

final class CreateTodoEvent extends TodoEvent {
  final TodoModel todoModel;

  CreateTodoEvent({required this.todoModel});

}

final class DeleteTodoEvent extends TodoEvent {
  final int? id;
  DeleteTodoEvent(this.id);
}

