// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

class PaginacaoEntity extends Equatable {
  final int totalItems;
  final int perPage;
  final int currentPage;
  final int totalPages;
  const PaginacaoEntity({
    required this.totalItems,
    required this.perPage,
    required this.currentPage,
    required this.totalPages,
  });

  @override
  List<Object?> get props => [totalItems, perPage, currentPage, totalPages];
}
