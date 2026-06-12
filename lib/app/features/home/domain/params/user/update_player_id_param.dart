import 'package:equatable/equatable.dart';

class UpdatePlayerIdParam extends Equatable {
  final String playerId;

  const UpdatePlayerIdParam({required this.playerId});

  @override
  List<Object?> get props => [playerId];
}
