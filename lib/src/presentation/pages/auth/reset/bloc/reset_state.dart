part of 'reset_bloc.dart';

enum FormStatus { invalid, valid, validating, posting, valido }

class ResetState extends Equatable {
  final Email? email;
  final String? tok;
  final Resource? response;
  final FormStatus formStatus;
  final Password? password;
  const ResetState({
    this.email = const Email.pure(),
    this.tok = '',
    this.password = const Password.pure(),
    this.formStatus = FormStatus.invalid,
    this.response,
  });

  ResetState copyWith({
    Email? email,
    Password? password,
    String? tok,
    FormStatus? formStatus,
    Resource? response,
  }) =>
      ResetState(
        formStatus: formStatus ?? this.formStatus,
        tok: tok ?? this.tok,
        password: password ?? this.password,
        email: email ?? this.email,
        response: response ?? this.response,
      );

  @override
  List<Object?> get props => [email, tok, password, response, formStatus];
}
