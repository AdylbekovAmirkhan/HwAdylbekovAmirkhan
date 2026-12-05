part of 'bloc.dart';

class TodoState {}
class InitState extends TodoState {}
class ErrorState extends TodoState {}
class LoadingState extends TodoState {}
class LoadedTodoState extends TodoState {
  final TodoModel todo;

  LoadedTodoState({required this.todo});
}