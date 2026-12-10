// ignore_for_file: constant_identifier_names

enum StatusCarroEnum {
  RESERVADO('Reservado'),
  DISPONIVEL('Disponível');

  final String status;
  const StatusCarroEnum(this.status);

  static StatusCarroEnum fromText(String? value) {
    if (value == null) return StatusCarroEnum.RESERVADO;

    if (value == 'Disponível') {
      return StatusCarroEnum.DISPONIVEL;
    }
    return StatusCarroEnum.RESERVADO;
  }
}
