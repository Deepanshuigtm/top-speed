import 'package:equatable/equatable.dart';

abstract class LoginEvent extends Equatable {
  const LoginEvent();

  @override
  List<Object?> get props => [];
}

class GetStartedTapped extends LoginEvent {
  const GetStartedTapped();
}

class LogInTapped extends LoginEvent {
  const LogInTapped();
}
