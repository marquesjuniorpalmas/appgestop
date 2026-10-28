// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

class CarroCartaVerdeEntity extends Equatable{
  final String? cartaVerde;
  const CarroCartaVerdeEntity({
    this.cartaVerde,
  });

  @override
  List<Object?> get props => [cartaVerde];
}
