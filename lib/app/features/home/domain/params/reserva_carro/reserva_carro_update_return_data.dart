// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

class ReservaCarroUpdateReturnData extends Equatable {
  final int id;
  final String dataDevolucao;
  const ReservaCarroUpdateReturnData({
    required this.id,
    required this.dataDevolucao,
  });

  @override
  List<Object> get props => [id, dataDevolucao];
}
