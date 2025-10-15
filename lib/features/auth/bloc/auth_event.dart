part of 'auth_bloc.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();
  @override
  List<Object?> get props => [];
}

class RegisterUserEvent extends AuthEvent {
  final String email;
  final String password;
  final String name;
  final String phone;

  const RegisterUserEvent(this.email, this.password, this.name, this.phone);

  @override
  List<Object?> get props => [email, password, name, phone];
}
