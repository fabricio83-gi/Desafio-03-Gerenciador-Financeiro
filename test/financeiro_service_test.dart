import 'package:test/test.dart';

import 'package:gerenciador_financeiro/financeiro_service.dart';

void main() {
  late FinanceiroService financeiro;

  setUp(() {
    financeiro = FinanceiroService();
  });

  test(
    'Adicionar movimentação',
    () {
      financeiro.adicionarMovimentacao(
        'Salário',
        3000,
        'Receita',
        'Trabalho',
      );

      expect(
        financeiro
            .listarMovimentacoes()
            .length,
        1,
      );
    },
  );

  test(
    'Calcular receitas',
    () {
      financeiro.adicionarMovimentacao(
        'Salário',
        3000,
        'Receita',
        'Trabalho',
      );

      expect(
        financeiro.totalReceitas,
        3000,
      );
    },
  );

  test(
    'Calcular despesas',
    () {
      financeiro.adicionarMovimentacao(
        'Mercado',
        500,
        'Despesa',
        'Alimentação',
      );

      expect(
        financeiro.totalDespesas,
        500,
      );
    },
  );

  test(
    'Calcular saldo',
    () {
      financeiro.adicionarMovimentacao(
        'Salário',
        3000,
        'Receita',
        'Trabalho',
      );

      financeiro.adicionarMovimentacao(
        'Mercado',
        500,
        'Despesa',
        'Alimentação',
      );

      expect(
        financeiro.saldo,
        2500,
      );
    },
  );

  test(
    'Remover movimentação',
    () {
      financeiro.adicionarMovimentacao(
        'Salário',
        3000,
        'Receita',
        'Trabalho',
      );

      expect(
        financeiro.removerMovimentacao(
          1,
        ),
        true,
      );
    },
  );
}