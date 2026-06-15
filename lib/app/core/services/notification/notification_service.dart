// Perguntar o aceite da notificação
// Caso o usuário já tenha o player id após isso, verificar se é igual ao que veio
// Se for igual, não faz nada
// Se for diferente, substitui
// Caso o usuário não tenha o player id, adicionar o que veio após a permissão
// Caso o usuário não aceite a permissão, não será feito nada

abstract interface class NotificationService {
  Future<String?> getSubscriptionId(String? playerId);
}
