class Produto {
  const Produto({
    required this.nome,
    required this.imagemUrl,
    required this.preco,
    required this.descricao,
    this.mostrarTamanho = false,
  });

  final String nome;
  final String imagemUrl;
  final double preco;
  final String descricao;
  final bool mostrarTamanho;

  factory Produto.fromJson(Map<String, dynamic> json) {
    return Produto(
      nome: json['nome'] as String,
      imagemUrl: json['imagemUrl'] as String,
      preco: (json['preco'] as num).toDouble(),
      descricao: json['descricao'] as String? ?? '',
      mostrarTamanho: json['mostrarTamanho'] as bool? ?? false,
    );
  }
}
