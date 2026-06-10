# Meu Bolso

App de controle financeiro pessoal organizado por **ciclo de pagamento** — em vez do mês de calendário, tudo é agrupado pela janela entre um pagamento e o próximo. Offline-first, sem nuvem: os dados vivem só no dispositivo.

A ideia central: você lança cada compra em segundos (valor, cartão/conta, categoria, parcelas e a quem pertence) e o app responde "quanto posso gastar neste ciclo", "quanto vou cobrar de cada pessoa" e "como estou frente às minhas metas".

## Stack

- **Flutter / Dart** — app iOS (offline, single-device).
- **Riverpod** — gerência de estado e injeção de dependência; streams reativas ligadas direto na UI.
- **Drift** (SQLite) — persistência tipada com migrations versionadas.
- **Clean Architecture** — três camadas com dependências apontando pra dentro:
  - `domain/` — regra de negócio pura (cálculos de ciclo, fatura, metas, recebíveis). Sem Flutter, sem Drift. Testável isoladamente.
  - `data/` — implementação concreta (Drift) por trás de uma interface do domínio.
  - `presentation/` — telas por feature + providers Riverpod.
  - `core/` — utilitários compartilhados (dinheiro em centavos, datas, tema).

## Rodar

```sh
flutter run                      # device (cabo + Developer Mode) ou simulador
flutter test                     # suíte completa
dart run build_runner build      # regenerar código Drift após mudar tabela
```

## Funcionalidades

1. **Onboarding** — dia de pagamento, renda padrão, sugestões de cartões, recorrentes e parcelas em aberto. Tudo pulável.
2. **Dashboard** — deslize horizontal entre ciclos (passado/futuro). Herói "Posso gastar" = renda − gastos próprios − poupança. Avisa quando parcelas terminam e o orçamento "libera".
3. **Lançar compra** — valor com máscara, cartão/conta, categoria, pessoa, parcelas (com prévia). Mostra em qual fatura cai e qual ciclo paga.
4. **Faturas** — total por cartão, agrupado por pessoa, com override manual.
5. **A receber** — quanto cobrar de cada pessoa no ciclo, com baixa de pagamento.
6. **Recorrentes** — "pra sempre" ou "N vezes"; valor ajustável por ciclo sem mexer no padrão.
7. **Renda** — padrão + ajuste por ciclo.
8. **Vencidos** — ledger solto por pessoa, puramente documental.
9. **Metas de renda** — meta de poupança (alvo) e tetos de gastos fixos/dia-a-dia, com feedback visual em 3 faixas (verde/âmbar/vermelho) e um pote de patrimônio acumulado rumo a um objetivo.
10. **Notificações** — resumo do ciclo agendado alguns dias antes do pagamento.
11. **Backup** — exporta/importa JSON (substitui tudo, com confirmação).

## Conceitos-chave

- **Ciclo**: janela `[dia de pagamento, próximo)`, rotulada pelo mês do salário. O fechamento do cartão decide a **fatura**; o vencimento decide o **ciclo** que paga.
- **Pessoa** é atributo de cobrança: a fatura soma todos; "posso gastar" considera só o que é seu; o resto vira "a receber".
- **Dinheiro** é sempre `int` em centavos. Parcelas e projeções são derivadas (nunca persistidas) — editar um dado recalcula tudo.
