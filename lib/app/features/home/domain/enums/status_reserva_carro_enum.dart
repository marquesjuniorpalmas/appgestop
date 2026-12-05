// ignore_for_file: constant_identifier_names

enum StatusReservaCarroEnum {
  SOLICITADO('SOLICITADO'),
  RESERVADO_PARCIALMENTE('RESERVADO PARCIALMENTE'),
  RESERVADO('RESERVADO'),
  ALUGADO('ALUGADO'),
  DEVOLVIDO('DEVOLVIDO'),
  CANCELADO('CANCELADO');

  final String status;
  const StatusReservaCarroEnum(this.status);

  static StatusReservaCarroEnum fromText(String? value) {
    if (value == null) return StatusReservaCarroEnum.SOLICITADO;

    if (value == 'RESERVADO PARCIALMENTE') {
      return StatusReservaCarroEnum.RESERVADO_PARCIALMENTE;
    }
    if (value == 'RESERVADO') {
      return StatusReservaCarroEnum.RESERVADO;
    }
    if (value == 'DEVOLVIDO') {
      return StatusReservaCarroEnum.DEVOLVIDO;
    }
    if (value == 'ALUGADO') {
      return StatusReservaCarroEnum.ALUGADO;
    }
    if (value == 'CANCELADO') {
      return StatusReservaCarroEnum.CANCELADO;
    }
    return StatusReservaCarroEnum.SOLICITADO;
  }
}
