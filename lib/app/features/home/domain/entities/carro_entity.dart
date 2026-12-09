// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

import 'package:gestop/app/features/home/domain/entities/carro_categoria_entity.dart';
import 'package:gestop/app/features/home/domain/entities/carro_imagem_entity.dart';

class CarroEntity extends Equatable {
  final int id;
  final String? matricula;
  final String? marca;
  final String? modelo;
  final int? ano;
  final double? valorCaucao;
  final double? valorAluguer;
  final String? dataCobrancaAluguer;
  final String? dataPrevistaDisponibilidade;
  final bool? entregaImediata;
  final String? tipoCaixa;
  final String? tipoCombustivel;
  final String? statusReserva;
  final bool reservouCarro;
  final bool temCarroReservado;
  final String status;
  final List<CarroCategoriaEntity> categorias;
  final List<CarroImagemEntity> imagens;
  const CarroEntity({
    required this.id,
    this.matricula,
    this.marca,
    this.modelo,
    this.ano,
    this.valorCaucao,
    this.valorAluguer,
    this.dataCobrancaAluguer,
    this.dataPrevistaDisponibilidade,
    this.entregaImediata,
    this.tipoCaixa,
    this.tipoCombustivel,
    this.statusReserva,
    required this.reservouCarro,
    required this.temCarroReservado,
    required this.status,
    required this.categorias,
    required this.imagens,
  });

  @override
  List<Object?> get props {
    return [
      id,
      matricula,
      marca,
      modelo,
      ano,
      valorCaucao,
      valorAluguer,
      dataCobrancaAluguer,
      dataPrevistaDisponibilidade,
      entregaImediata,
      tipoCaixa,
      tipoCombustivel,
      statusReserva,
      categorias,
      imagens,
      reservouCarro,
      temCarroReservado,
      status,
    ];
  }
}
