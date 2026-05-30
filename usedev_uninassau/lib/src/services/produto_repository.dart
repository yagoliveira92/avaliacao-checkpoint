import '../models/produto_model.dart';

class ProdutoRepository {
  static const List<Produto> produtosMockados = [
    Produto(
      id: '1',
      nome: 'Camiseta Capy',
      imagePath: 'assets/Imagem produto Capy Mobile.png',
      descricao: 'Camiseta estilosa com estampa de Capivara.',
      preco: 89.90,
    ),
    Produto(
      id: '2',
      nome: 'Mousepad Code',
      imagePath: 'assets/Imagem produto Mousepad Mobile.png',
      descricao: 'Mousepad de alta performance para desenvolvedores.',
      preco: 59.90,
    ),
    Produto(
      id: '3',
      nome: 'Caneca Bug',
      imagePath: 'assets/Imagem produto Caneca Bug Mobile.png',
      descricao: 'Caneca perfeita para o café enquanto resolve bugs.',
      preco: 35.00,
    ),
    Produto(
      id: '4',
      nome: 'Boné 404',
      imagePath: 'assets/Imagem produto Boné 404 Mobile.png',
      descricao: 'Boné exclusivo para quem nunca se perde.',
      preco: 45.00,
    ),
    Produto(
      id: '5',
      nome: 'Quadro System',
      imagePath: 'assets/Imagem produto Quadro Mobile.png',
      descricao: 'Quadro decorativo com temática de sistemas.',
      preco: 120.00,
    ),
    Produto(
      id: '6',
      nome: 'Copo Térmico',
      imagePath: 'assets/Imagem produto Copo Mobile.png',
      descricao: 'Mantém sua bebida Sna temperatura ideal.',
      preco: 75.00,
    ),
    Produto(
      id: '7',
      nome: 'Abridor',
      imagePath: 'assets/Imagem produto Abridor Mobile.png',
      descricao: 'Abridor de garrafas prático e resistente.',
      preco: 25.00,
    ),
    Produto(
      id: '8',
      nome: 'Camiseta',
      imagePath: 'assets/Imagem produto Camiseta Mobile.png',
      descricao: 'Camiseta básica de alta qualidade.',
      preco: 69.90,
    ),
  ];
}
