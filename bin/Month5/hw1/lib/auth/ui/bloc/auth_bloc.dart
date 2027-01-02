import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hw1/auth/domain/usecase/login_use_case.dart';
import 'package:hw1/auth/ui/bloc/auth_event.dart';
import 'package:hw1/auth/ui/bloc/auth_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc({required this.loginUseCase}) : super(AuthInitial()) {
    on<LoginSubmittedEvent>(_onLoginSubmitted);
  }

  final LoginUseCase loginUseCase;

  Future<void> _onLoginSubmitted(
    LoginSubmittedEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    try {
      await loginUseCase.call(
        username: event.username.trim(),
        password: event.password.trim(),
      );
      emit(AuthSuccess());
    } catch (e) {
      emit(AuthFailure(message: e.toString()));
    }
  }
}
