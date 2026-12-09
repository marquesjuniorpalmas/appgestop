import 'package:gestop/app/features/home/data/models/carro_categoria_model.dart';
import 'package:gestop/app/features/home/data/models/carro_imagem_model.dart';
import 'package:gestop/app/features/home/domain/entities/carro_entity.dart';

class CarroModel extends CarroEntity {
  const CarroModel({
    required super.id,
    super.ano,
    super.dataCobrancaAluguer,
    super.dataPrevistaDisponibilidade,
    super.entregaImediata,
    super.marca,
    super.matricula,
    super.modelo,
    super.statusReserva,
    super.tipoCaixa,
    super.tipoCombustivel,
    super.valorAluguer,
    super.valorCaucao,
    required super.categorias,
    required super.imagens,
    required super.reservouCarro,
    required super.temCarroReservado,
    required super.status,
  });

  static double? _toDouble(dynamic value) {
    if (value == null) return null;
    if (value is num) return value.toDouble();
    if (value is String) return double.tryParse(value.replaceAll(',', '.'));
    return null;
  }

  factory CarroModel.fromJson(Map<String, dynamic> json) {
    return CarroModel(
      id: json['id'] as int,
      dataCobrancaAluguer: json['data_cobranca_aluguer'] as String?,
      dataPrevistaDisponibilidade:
          json['data_prevista_disponibilidade'] as String?,
      ano: json['ano'] as int?,
      entregaImediata: json['entrega_imediata'] as bool?,
      marca: json['marca'] as String?,
      matricula: json['matricula'] as String?,
      modelo: json['modelo'] as String?,
      statusReserva: json['status_reserva'] as String?,
      tipoCaixa: json['tipo_caixa'] as String?,
      tipoCombustivel: json['tipo_combustivel'] as String?,
      valorAluguer: _toDouble(json['valor_aluguer']),
      valorCaucao: _toDouble(json['valor_caucao']),
      reservouCarro: json['reservou_carro'] as bool,
      temCarroReservado: json['tem_carro_reservado'] as bool,
      status: json['status'] as String,
      categorias: json['categorias'] != null
          ? (json['categorias'] as List)
                .map(
                  (e) =>
                      CarroCategoriaModel.fromJson(e as Map<String, dynamic>),
                )
                .toList()
          : [],
      imagens: json['imagens'] != null
          ? (json['imagens'] as List)
                .map(
                  (e) => CarroImagemModel.fromJson(e as Map<String, dynamic>),
                )
                .toList()
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'data_cobranca_aluguer': dataCobrancaAluguer,
      'data_prevista_disponibilidade': dataPrevistaDisponibilidade,
      'ano': ano,
      'entrega_imediata': entregaImediata,
      'marca': marca,
      'matricula': matricula,
      'modelo': modelo,
      'status': status,
      'status_reserva': statusReserva,
      'tipo_caixa': tipoCaixa,
      'tipo_combustivel': tipoCombustivel,
      'valor_aluguer': valorAluguer,
      'valor_caucao': valorCaucao,
    };
  }
}
