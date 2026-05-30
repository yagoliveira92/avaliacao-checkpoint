class ProductModel {
  const ProductModel({
    required this.id,
    required this.nome,
    required this.url,
    required this.preco,
    required this.descricao,
  });

  final int id;
  final String nome;
  final String url;
  final double preco;
  final String descricao;

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: _asInt(json['id']),
      nome: (json['title'] ?? json['nome'] ?? json['name'] ?? '').toString(),
      url: (json['thumbnail'] ?? json['image'] ?? json['url'] ?? '').toString(),
      preco: _asDouble(json['price'] ?? json['preco']),
      descricao: (json['description'] ?? json['descricao'] ?? '').toString(),
    );
  }

  String get precoFormatado => 'R\$ ${preco.toStringAsFixed(2)}';

  static int _asInt(Object? value) {
    if (value is int) return value;
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }

  static double _asDouble(Object? value) {
    if (value is num) return value.toDouble();
    return double.tryParse(value?.toString() ?? '') ?? 0;
  }
}
