import 'package:gestop/app/core/utils/constants/texts/text_constant.dart';
import 'package:gestop/app/features/home/domain/entities/bancario_entity.dart';

class BancarioModel extends BancarioEntity {
  const BancarioModel({
    required super.id,
    required super.pessoaId,
    super.beneficiario,
    super.iban,
    super.mbway,
  });

  factory BancarioModel.fromJson(Map<String, dynamic> json) {
    return BancarioModel(
      id: json['id'] as int,
      pessoaId: json['pessoa_id'] as int,
      beneficiario: (json['beneficiario'] as String?) ?? TextConstant.unavailable,
      iban: (json['iban'] as String?) ?? TextConstant.unavailable,
      mbway: (json['mbway'] as String?) ?? TextConstant.unavailable,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'pessoa_id': pessoaId,
      'beneficiario': beneficiario,
      'iban': iban,
      'mbway': mbway,
    };
  }
}
