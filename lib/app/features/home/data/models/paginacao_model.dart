import 'package:gestop/app/features/home/domain/entities/paginacao_entity.dart';

class PaginacaoModel extends PaginacaoEntity {
  const PaginacaoModel({
    required super.totalItems,
    required super.perPage,
    required super.currentPage,
    required super.totalPages,
  });

  factory PaginacaoModel.fromJson(Map<String, dynamic> json) {
    return PaginacaoModel(
      currentPage: json['current_page'] as int,
      perPage: json['per_page'] as int,
      totalItems: json['total_items'] as int,
      totalPages: json['total_pages'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'current_page': currentPage,
      'per_page': perPage,
      'total_items': totalItems,
      'total_pages': totalPages,
    };
  }
}
