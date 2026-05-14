import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/services/auth_service.dart';
import '../../domain/usecases/login_user.dart';
import 'login_event.dart';
import 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  // ignore: unused_field
  final LoginUser _loginUser;

  LoginBloc(this._loginUser) : super(const LoginInitial()) {
    on<GetStartedTapped>(_onGetStartedTapped);
    on<LogInTapped>(_onLogInTapped);
  }

  Future<void> _onGetStartedTapped(
    GetStartedTapped event,
    Emitter<LoginState> emit,
  ) async {
    await AuthService.setLoggedIn();
    emit(const LoginNavigateHome());
  }

  Future<void> _onLogInTapped(
    LogInTapped event,
    Emitter<LoginState> emit,
  ) async {
    await AuthService.setLoggedIn();
    emit(const LoginNavigateHome());
  }
}
