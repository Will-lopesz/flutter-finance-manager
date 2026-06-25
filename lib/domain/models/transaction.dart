import '../../core/money.dart';

/// De onde saiu o dinheiro: cartão de crédito, conta (pix/débito/boleto) ou
/// a reserva de emergência (abate direto do pote de patrimônio das Metas —
/// não toca o "posso gastar" do mês).
enum SourceType { card, account, reserve }

/// Lançamento. `personId` é o atributo de cobrança: se a pessoa não for a
/// `isSelf`, o valor vira "a receber" — mas a fatura do cartão soma tudo.
/// Lump permitido: valor cheio do mês sem itemizar (é só um lançamento comum).
class Transaction {
  final int id;
  final Money amount;
  final SourceType sourceType;
  final int sourceId; // id do cartão ou da conta, conforme sourceType
  final int categoryId;
  final String description;
  final int personId;
  final DateTime date;

  /// 1 = à vista (fatia 3). Parcelamento real entra na fatia 4.
  final int installmentCount;

  /// Aporte avulso de poupança (Caixinha/Reserva pontual) — abate o
  /// "posso gastar" no bucket de poupança, não no de gastos.
  final bool isSavings;

  /// Só relevante quando [isSavings]: marca se este aporte soma no pote das
  /// metas de patrimônio (6×/93× salário). Reservas de outro motivo ficam
  /// `false` — ainda abatem o "posso gastar", mas não avançam a meta.
  final bool savingsCountsToGoal;

  const Transaction({
    required this.id,
    required this.amount,
    required this.sourceType,
    required this.sourceId,
    required this.categoryId,
    required this.description,
    required this.personId,
    required this.date,
    this.installmentCount = 1,
    this.isSavings = false,
    this.savingsCountsToGoal = true,
  });
}
