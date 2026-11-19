// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:io';

import 'package:equatable/equatable.dart';

class RecibosEnviadosUpdateFileParam extends Equatable {
  final int id;
  final File documento;
  const RecibosEnviadosUpdateFileParam({
    required this.id,
    required this.documento,
  });

  @override
  List<Object> get props => [id, documento];
}
