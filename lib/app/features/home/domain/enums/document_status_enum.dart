// ignore_for_file: constant_identifier_names

enum DocumentStatusEnum {
  VALIDADO('validado'),
  PENDENTE('pendente'),
  EXPIRADO('expirado'),
  EM_ANALISE('em_analise');

  final String status;
  const DocumentStatusEnum(this.status);
}
