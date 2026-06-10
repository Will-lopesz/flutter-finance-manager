/// Pessoa = atributo de cobrança do lançamento (não é orçamento separado).
/// `isSelf` marca o dono do app: gasto dele entra no "posso gastar"; gasto
/// dos demais vira "a receber". Invariante: exatamente UMA pessoa isSelf.
class Person {
  final int id;
  final String name;
  final bool isSelf;

  const Person({required this.id, required this.name, required this.isSelf});
}
