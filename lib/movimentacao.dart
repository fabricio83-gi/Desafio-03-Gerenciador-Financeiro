class Movimentacao {
  final int id;
  final String descricao;
  final double valor;
  final String tipo;
  final String categoria;

  Movimentacao({
    required this.id,
    required this.descricao,
    required this.valor,
    required this.tipo,
    required this.categoria,
  });

  @override
  String toString() {
    return '''
ID: $id
Descrição: $descricao
Valor: R\$ ${valor.toStringAsFixed(2)}
Tipo: $tipo
Categoria: $categoria
''';
  }
}