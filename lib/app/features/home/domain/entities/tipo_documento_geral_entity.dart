// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';

class TipoDocumentoGeralEntity extends Equatable {
  final int total;
  final int sent;
  final int validated;
  final int underReview;
  final int expired;
  final int pending;
  final int personType;
  const TipoDocumentoGeralEntity({
    required this.total,
    required this.sent,
    required this.validated,
    required this.underReview,
    required this.expired,
    required this.pending,
    required this.personType,
  });

  @override
  List<Object?> get props => [
    total,
    sent,
    validated,
    underReview,
    expired,
    pending,
    personType,
  ];
}
