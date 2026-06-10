import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

/// Dinheiro é SEMPRE inteiro em centavos no domínio (ex: R$ 48,82 -> 4882).
/// Nunca usar `double` para valor monetário — erro de ponto flutuante
/// quebra soma de fatura e divisão de parcela. `double` só some aqui, na
/// borda de exibição.
///
/// (Vindo do React Native: pense nisto como o equivalente a guardar tudo em
/// "cents" e formatar só na view — sem `Intl.NumberFormat` espalhado pela app.)
extension type const Money(int cents) {
  /// Constrói a partir de reais em texto/usuário. Use só em parsing de input.
  factory Money.fromReais(num reais) => Money((reais * 100).round());

  Money operator +(Money other) => Money(cents + other.cents);
  Money operator -(Money other) => Money(cents - other.cents);
  Money operator *(int factor) => Money(cents * factor);

  bool get isZero => cents == 0;
  bool get isNegative => cents < 0;

  /// Reais como double — APENAS para libs externas que exigem double.
  double get asReais => cents / 100;
}

final _brl = NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$');

/// Formata centavos como BRL: 4882 -> "R$ 48,82". Só na camada de exibição.
String formatBrl(Money money) => _brl.format(money.cents / 100);

/// Soma uma lista de valores em centavos.
Money sumMoney(Iterable<Money> values) =>
    values.fold(const Money(0), (acc, m) => acc + m);

final _plainBrl = NumberFormat('#,##0.00', 'pt_BR');

/// Formata centavos sem o símbolo: 123456 -> "1.234,56" (o R\$ vem do
/// prefixText do campo).
String formatAmount(Money money) => _plainBrl.format(money.cents / 100);

/// Máscara de moeda estilo app de banco: o usuário digita SÓ dígitos e o
/// valor preenche da direita pra esquerda (4 -> 0,04; 4882 -> 48,82).
/// Elimina a ambiguidade ponto/vírgula do teclado iOS.
class BrlInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    final digits = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.isEmpty) return const TextEditingValue();
    if (digits.length > 12) return oldValue; // R$ 9.999.999.999,99 chega
    final text = formatAmount(Money(int.parse(digits)));
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}

/// Parse de input do usuário em BRL: "48,82", "1.234,56", "R$ 48", "48".
/// Retorna null se não der pra interpretar.
Money? tryParseBrl(String input) {
  final cleaned = input
      .replaceAll('R\$', '')
      .trim()
      .replaceAll('.', '') // separador de milhar
      .replaceAll(',', '.'); // vírgula decimal -> ponto
  if (cleaned.isEmpty) return null;
  final value = double.tryParse(cleaned);
  if (value == null || value < 0) return null;
  return Money((value * 100).round());
}
