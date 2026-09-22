// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

class BancarioEntity extends Equatable {
  final int id;
  final int pessoaId;
  final String? mbway;
  final String? iban;
  final String? beneficiario;
  const BancarioEntity({
    required this.id,
    required this.pessoaId,
    this.mbway,
    this.iban,
    this.beneficiario,
  });

  @override
  List<Object?> get props => [id, pessoaId, mbway, iban, beneficiario];
}
