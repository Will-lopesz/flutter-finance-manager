import 'cycle.dart';

/// Helpers de exibição de datas/ciclos em PT-BR (UI é PT; código é EN).
const monthsPt = [
  'janeiro', 'fevereiro', 'março', 'abril', 'maio', 'junho',
  'julho', 'agosto', 'setembro', 'outubro', 'novembro', 'dezembro',
];

const monthsPtShort = [
  'jan', 'fev', 'mar', 'abr', 'mai', 'jun',
  'jul', 'ago', 'set', 'out', 'nov', 'dez',
];

/// "junho/2026"
String cycleLabel(YearMonth ym) => '${monthsPt[ym.month - 1]}/${ym.year}';

/// "Junho 2026" (título)
String cycleTitle(YearMonth ym) {
  final name = monthsPt[ym.month - 1];
  return '${name[0].toUpperCase()}${name.substring(1)} ${ym.year}';
}

/// "jun/26"
String cycleShort(YearMonth ym) =>
    '${monthsPtShort[ym.month - 1]}/${ym.year % 100}';

/// "04/06"
String shortDate(DateTime d) =>
    '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}';
