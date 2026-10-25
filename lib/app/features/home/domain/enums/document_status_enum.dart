// ignore_for_file: constant_identifier_names

enum DocumentStatusEnum {
  VALIDADO('Validado'),
  PENDENTE('Pendente'),
  EXPIRADO('Expirado'),
  OUTRO('Outro'),
  EM_ANALISE('Em análise');

  final String status;
  const DocumentStatusEnum(this.status);

  static DocumentStatusEnum fromText(String? value) {
    if (value == null) return DocumentStatusEnum.PENDENTE;


    if (value == 'Validado') {
      return DocumentStatusEnum.VALIDADO;
    }
    if (value == 'Em análise') {
      return DocumentStatusEnum.EM_ANALISE;
    }
    if (value == 'Expirado') {
      return DocumentStatusEnum.EXPIRADO;
    }
    if (value == 'Outro') {
      return DocumentStatusEnum.OUTRO;
    }
    return DocumentStatusEnum.PENDENTE;
  }
}
