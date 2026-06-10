import '../../core/money.dart';

/// Dívida vencida/solta (sem ciclo) — valor em atraso fora do fluxo de ciclos.
/// Normalmente de um terceiro com o usuário (ex: um familiar).
/// **Puramente documental**: marcar recebido só registra a data; NÃO mexe no
/// "posso gastar" — se quiser refletir, o usuário lança override de renda ou
/// poupança avulsa naquele ciclo (decisão do grill Q1).
class OverdueItem {
  final int id;
  final String description;
  final Money amount;
  final int personId;
  final DateTime? receivedAt; // null = em aberto

  const OverdueItem({
    required this.id,
    required this.description,
    required this.amount,
    required this.personId,
    this.receivedAt,
  });

  bool get isOpen => receivedAt == null;
}
