import 'package:gestop/app/features/home/domain/entities/tipo_documento_geral_entity.dart';

class TipoDocumentoGeralModel extends TipoDocumentoGeralEntity {
  const TipoDocumentoGeralModel({
    required super.total,
    required super.sent,
    required super.validated,
    required super.underReview,
    required super.expired,
    required super.pending,
    required super.personType,
  });

  factory TipoDocumentoGeralModel.fromJson(Map<String, dynamic> json) {
    return TipoDocumentoGeralModel(
      total: json['total'] as int,
      sent: json['sent'] as int,
      validated: json['validated'] as int,
      underReview: json['under_review'] as int,
      expired: json['expired'] as int,
      pending: json['pending'] as int,
      personType: json['person_type'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'total': total,
      'sent': sent,
      'validated': validated,
      'under_review': underReview,
      'expired': expired,
      'pending': pending,
      'person_type': personType,
    };
  }
}
