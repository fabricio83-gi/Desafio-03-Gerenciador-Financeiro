import 'dart:io';

import 'package:gerenciador_financeiro/financeiro_service.dart';

Future<void> main() async {
  final financeiro = FinanceiroService();

  bool executando = true;

  print('''
====================================
      FINANÇA FÁCIL FABRÍCIO💰
====================================
Bem-vindo ao Gerenciador Financeiro!
====================================
''');

  while (executando) {
    print('''
=========== MENU ===========
1 - Cadastrar Receita
2 - Cadastrar Despesa
3 - Listar Movimentações
4 - Filtrar Movimentações
5 - Remover Movimentação
6 - Resumo Financeiro
7 - Sair
============================
''');

    stdout.write('Escolha uma opção: ');
    final opcao = stdin.readLineSync() ?? '';

    try {
      switch (opcao) {
        case '1':
          cadastrar(financeiro, 'Receita');
          break;

        case '2':
          cadastrar(financeiro, 'Despesa');
          break;

        case '3':
          listarMovimentacoes(financeiro);
          break;

        case '4':
          filtrarMovimentacoes(financeiro);
          break;

        case '5':
          removerMovimentacao(financeiro);
          break;

        case '6':
          await financeiro.exibirResumoFinanceiro();
          break;

        case '7':
          executando = false;
          print('\nEncerrando sistema...');
          break;

        default:
          print('\n❌ Opção inválida.');
      }
    } catch (e) {
      print('\nErro: $e');
    }
  }
}

void cadastrar(
  FinanceiroService financeiro,
  String tipo,
) {
  stdout.write('Descrição: ');
  final descricao = stdin.readLineSync()?.trim() ?? '';

  if (descricao.isEmpty) {
    print('❌ A descrição não pode ser vazia.');
    return;
  }

  stdout.write('Valor: ');
  final valor = double.tryParse(
    stdin.readLineSync() ?? '',
  );

  if (valor == null || valor <= 0 || !valor.isFinite) {
    print('❌ Valor inválido.');
    return;
  }

  stdout.write('Categoria: ');
  final categoria = stdin.readLineSync()?.trim() ?? '';

  if (categoria.isEmpty) {
    print('❌ A categoria não pode ser vazia.');
    return;
  }

  financeiro.adicionarMovimentacao(
    descricao,
    valor,
    tipo,
    categoria,
  );

  print('✅ Movimentação cadastrada com sucesso!');
}

void listarMovimentacoes(
  FinanceiroService financeiro,
) {
  final lista = financeiro.listarMovimentacoes();

  if (lista.isEmpty) {
    print('\nNenhuma movimentação cadastrada.');
    return;
  }

  print('\n===== MOVIMENTAÇÕES =====');

  for (var movimentacao in lista) {
    print(movimentacao);
  }
}

void filtrarMovimentacoes(
  FinanceiroService financeiro,
) {
  print('''
1 - Filtrar por Tipo
2 - Filtrar por Categoria
''');

  stdout.write('Escolha: ');
  final opcao = stdin.readLineSync() ?? '';

  if (opcao == '1') {
    stdout.write('Digite Receita ou Despesa: ');
    final tipo = stdin.readLineSync()?.trim() ?? '';

    final resultado =
        financeiro.filtrarPorTipo(tipo);

    if (resultado.isEmpty) {
      print('Nenhum resultado encontrado.');
      return;
    }

    for (var item in resultado) {
      print(item);
    }
  } else if (opcao == '2') {
    stdout.write('Categoria: ');
    final categoria = stdin.readLineSync()?.trim() ?? '';

    final resultado =
        financeiro.filtrarPorCategoria(
      categoria,
    );

    if (resultado.isEmpty) {
      print('Nenhum resultado encontrado.');
      return;
    }

    for (var item in resultado) {
      print(item);
    }
  } else {
    print('❌ Opção inválida.');
  }
}

void removerMovimentacao(
  FinanceiroService financeiro,
) {
  stdout.write('Informe o ID: ');

  final id = int.tryParse(
    stdin.readLineSync() ?? '',
  );

  if (id == null) {
    print('❌ ID inválido.');
    return;
  }

  final removido =
      financeiro.removerMovimentacao(id);

  if (removido) {
    print('✅ Movimentação removida.');
  } else {
    print('❌ ID não encontrado.');
  }
}