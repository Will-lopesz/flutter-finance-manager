/// Cartão de crédito (modelo de domínio, sem Drift/Flutter).
///
/// `CreditCard` e não `Card` pra não colidir com o widget `Card` do Material.
/// Dias 1–31; `closingDay` decide em qual fatura a compra cai, `dueDay`
/// decide qual ciclo (salário) paga — regra no PRD.
class CreditCard {
  final int id;
  final String name;
  final int closingDay; // 1..31
  final int dueDay; // 1..31

  const CreditCard({
    required this.id,
    required this.name,
    required this.closingDay,
    required this.dueDay,
  });

  /// Validação compartilhada entre form e repositório.
  static bool isValidDay(int day) => day >= 1 && day <= 31;
}
