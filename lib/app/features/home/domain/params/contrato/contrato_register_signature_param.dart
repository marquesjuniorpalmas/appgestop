// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:io';

import 'package:equatable/equatable.dart';

class ContratoRegisterSignatureParam extends Equatable {
  final int id;
  final File assinatura;
  const ContratoRegisterSignatureParam({
    required this.id,
    required this.assinatura,
  });

  @override
  List<Object?> get props => [id, assinatura];
}
