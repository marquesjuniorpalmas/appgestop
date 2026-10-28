// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

class CarroImagemEntity extends Equatable {
  final int id;
  final String imagem;
  const CarroImagemEntity({
    required this.id,
    required this.imagem,
  });

  @override
  List<Object> get props => [id, imagem];
}
