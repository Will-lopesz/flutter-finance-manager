/// Conta bancária: só rótulo de origem de pagamento (sem saldo — fora de
/// escopo rastrear o banco de verdade).
class Account {
  final int id;
  final String name;

  const Account({required this.id, required this.name});
}
