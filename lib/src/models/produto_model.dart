// lib/src/models/produto_model.dart

class Produto {
  final int id;
  final String nome;
  final String descricao;
  final double preco;
  final double desconto;
  final double avaliacao;
  final int estoque;
  final String categoria;
  final String imagem;

  const Produto({
    required this.id,
    required this.nome,
    required this.descricao,
    required this.preco,
    required this.desconto,
    required this.avaliacao,
    required this.estoque,
    required this.categoria,
    required this.imagem,
  });

  factory Produto.fromJson(Map<String, dynamic> json) {
    return Produto(
      id: json['id'] as int? ?? 0,
      nome: json['title'] as String? ?? 'Produto',
      descricao: json['description'] as String? ?? '',
      preco: (json['price'] as num?)?.toDouble() ?? 0.0,
      desconto: (json['discountPercentage'] as num?)?.toDouble() ?? 0.0,
      avaliacao: (json['rating'] as num?)?.toDouble() ?? 0.0,
      estoque: json['stock'] as int? ?? 0,
      categoria: json['category'] as String? ?? '',
      imagem: json['thumbnail'] as String? ?? '',
    );
  }

  double get precoComDesconto => preco * (1 - desconto / 100);

  String get precoFormatado =>
      'R\$ ${precoComDesconto.toStringAsFixed(2).replaceAll('.', ',')}';
}
