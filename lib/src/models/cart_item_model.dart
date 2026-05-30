class CartItem {
  CartItem({
    required this.nome,
    required this.imagemUrl,
    required this.preco,
    required this.quantidade,
    this.tamanho = '',
  });

  final String nome;
  final String imagemUrl;
  final double preco;
  int quantidade;
  String tamanho;
}
