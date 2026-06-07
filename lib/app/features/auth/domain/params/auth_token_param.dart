// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

class AuthTokenParam extends Equatable {
  final String token;
  const AuthTokenParam({
    required this.token,
  });
  
  @override
  List<Object?> get props => [token];
}
