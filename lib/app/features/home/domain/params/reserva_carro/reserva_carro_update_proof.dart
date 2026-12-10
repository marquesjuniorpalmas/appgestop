// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:io';

import 'package:equatable/equatable.dart';

class ReservaCarroUpdateProof extends Equatable {
  final int id;
  final File comprovante;
  const ReservaCarroUpdateProof({
    required this.id,
    required this.comprovante,
  });

  @override
  List<Object> get props => [id, comprovante];
}
