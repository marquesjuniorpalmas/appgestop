// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

class ReservaCarroRegister extends Equatable {
  final int carroId;
  final String tipoReserva;
  const ReservaCarroRegister({
    required this.carroId,
    required this.tipoReserva,
  });

  @override
  List<Object> get props => [carroId, tipoReserva];
}
