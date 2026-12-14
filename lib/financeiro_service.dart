import 'dart:async';

import 'package:gerenciador_financeiro/movimentacao.dart';

class FinanceiroService {
  final List<Movimentacao> _movimentacoes = [];
  int _contadorId = 1;

  void adicionarMovimentacao(
    String descricao,
    double valor,
    String tipo,
    String categoria,
  ) {
    _movimentacoes.add(
      Movimentacao(
        id: _contadorId++,
        descricao: descricao,
        valor: valor,
        tipo: tipo,
        categoria: categoria,
      ),
    );
  }

  List<Movimentacao> listarMovimentacoes() {
    return _movimentacoes;
  }

  List<Movimentacao> filtrarPorTipo(String tipo) {
    return _movimentacoes
        .where(
          (m) => m.tipo.toLowerCase() == tipo.toLowerCase(),
        )
        .toList();
  }

  List<Movimentacao> filtrarPorCategoria(String categoria) {
    return _movimentacoes
        .where(
          (m) =>
              m.categoria.toLowerCase() ==
              categoria.toLowerCase(),
        )
        .toList();
  }

  bool removerMovimentacao(int id) {
    final tamanhoAntes = _movimentacoes.length;

    _movimentacoes.removeWhere(
      (m) => m.id == id,
    );

    return tamanhoAntes != _movimentacoes.length;
  }

  double get totalReceitas {
    return _movimentacoes
        .where((m) => m.tipo == 'Receita')
        .fold(
          0.0,
          (total, item) => total + item.valor,
        );
  }

  double get totalDespesas {
    return _movimentacoes
        .where((m) => m.tipo == 'Despesa')
        .fold(
          0.0,
          (total, item) => total + item.valor,
        );
  }

  double get saldo {
    return totalReceitas - totalDespesas;
  }

  Map<String, double> gastosPorCategoria() {
    final categorias = <String, double>{};

    for (final mov in _movimentacoes) {
      if (mov.tipo == 'Despesa') {
        categorias[mov.categoria] =
            (categorias[mov.categoria] ?? 0) +
                mov.valor;
      }
    }

    return categorias;
  }

  Future<void> exibirResumoFinanceiro() async {
    print('\nCarregando resumo financeiro...');

    await Future.delayed(
      const Duration(seconds: 2),
    );

    print('\n===== RESUMO FINANCEIRO =====');

    print(
      'Total de Receitas: R\$ ${totalReceitas.toStringAsFixed(2)}',
    );

    print(
      'Total de Despesas: R\$ ${totalDespesas.toStringAsFixed(2)}',
    );

    print(
      'Saldo Atual: R\$ ${saldo.toStringAsFixed(2)}',
    );

    print('\nGastos por Categoria:');

    final categorias = gastosPorCategoria();

    if (categorias.isEmpty) {
      print('Nenhuma despesa cadastrada.');
    } else {
      categorias.forEach((categoria, valor) {
        print(
          '$categoria: R\$ ${valor.toStringAsFixed(2)}',
        );
      });
    }

    print('============================');
  }
}