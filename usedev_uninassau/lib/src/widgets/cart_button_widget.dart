import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:usedev_uninassau/src/services/cart_service.dart';
import 'package:usedev_uninassau/src/services/secure_storage_service.dart';

class CartButtonWidget extends StatelessWidget {
  CartButtonWidget({super.key})
    : _cartService = CartService(),
      _storageService = SecureStorageService();

  final CartService _cartService;
  final SecureStorageService _storageService;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () => _abrirCarrinho(context),
      icon: ListenableBuilder(
        listenable: _cartService,
        builder: (context, child) {
          return Badge.count(
            count: _cartService.totalItems,
            isLabelVisible: _cartService.totalItems > 0,
            child: child!,
          );
        },
        child: const Icon(Icons.shopping_cart_outlined, size: 40),
      ),
    );
  }

  Future<void> _abrirCarrinho(BuildContext context) async {
    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) {
        String? mensagem;
        var compraConfirmada = false;

        return StatefulBuilder(
          builder: (context, setModalState) {
            return ListenableBuilder(
              listenable: _cartService,
              builder: (context, child) {
                final itens = _cartService.items;

                return Padding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                  child: compraConfirmada
                      ? Text(
                          'Compra efetuada.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: const Color(0xFF780BF7),
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            fontFamily: GoogleFonts.poppins().fontFamily,
                          ),
                        )
                      : itens.isEmpty
                      ? Text(
                          'Carrinho vazio.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 18,
                            fontFamily: GoogleFonts.poppins().fontFamily,
                          ),
                        )
                      : Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              'Carrinho',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                fontFamily: GoogleFonts.orbitron().fontFamily,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Flexible(
                              child: ListView.separated(
                                shrinkWrap: true,
                                itemCount: itens.length,
                                separatorBuilder: (context, index) =>
                                    const Divider(height: 20),
                                itemBuilder: (context, index) {
                                  final item = itens[index];

                                  return Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(6),
                                        child: Image.network(
                                          item.product.url,
                                          width: 64,
                                          height: 64,
                                          fit: BoxFit.cover,
                                          errorBuilder:
                                              (context, error, stackTrace) {
                                                return Container(
                                                  width: 64,
                                                  height: 64,
                                                  color: const Color(
                                                    0xFFEFEFEF,
                                                  ),
                                                  child: const Icon(
                                                    Icons.image_not_supported,
                                                  ),
                                                );
                                              },
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              item.product.nome,
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                fontFamily:
                                                    GoogleFonts.poppins()
                                                        .fontFamily,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              '${item.quantity} x ${item.product.precoFormatado}',
                                              style: TextStyle(
                                                fontFamily:
                                                    GoogleFonts.poppins()
                                                        .fontFamily,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          IconButton(
                                            onPressed: () =>
                                                _cartService.decrementQuantity(
                                                  item.product,
                                                ),
                                            icon: const Icon(
                                              Icons.remove_circle_outline,
                                            ),
                                          ),
                                          IconButton(
                                            onPressed: () =>
                                                _cartService.incrementQuantity(
                                                  item.product,
                                                ),
                                            icon: const Icon(
                                              Icons.add_circle_outline,
                                            ),
                                          ),
                                          IconButton(
                                            onPressed: () => _cartService
                                                .removeProduct(item.product),
                                            icon: const Icon(
                                              Icons.delete_outline,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  );
                                },
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              'Total: R\$ ${_cartService.totalPrice.toStringAsFixed(2)}',
                              textAlign: TextAlign.end,
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                fontFamily: GoogleFonts.poppins().fontFamily,
                              ),
                            ),
                            if (mensagem != null) ...[
                              const SizedBox(height: 12),
                              Text(
                                mensagem!,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: const Color(0xFF780BF7),
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: GoogleFonts.poppins().fontFamily,
                                ),
                              ),
                            ],
                            const SizedBox(height: 12),
                            OutlinedButton.icon(
                              onPressed: () {
                                _cartService.clear();
                                Navigator.pop(context);
                              },
                              icon: const Icon(Icons.delete_outline),
                              label: const Text('Limpar carrinho'),
                            ),
                            const SizedBox(height: 10),
                            ElevatedButton.icon(
                              onPressed: () async {
                                final compraEfetuada = await _confirmarCompra();

                                setModalState(() {
                                  compraConfirmada = compraEfetuada;
                                  mensagem = compraEfetuada
                                      ? 'Compra efetuada.'
                                      : 'Voce precisa estar logado.';
                                });
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF780BF7),
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 14,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(6),
                                ),
                              ),
                              icon: const Icon(Icons.check_circle_outline),
                              label: Text(
                                'Confirmar compra',
                                style: TextStyle(
                                  fontFamily: GoogleFonts.poppins().fontFamily,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                );
              },
            );
          },
        );
      },
    );
  }

  Future<bool> _confirmarCompra() async {
    final sessao = await _storageService.buscarSessaoValida();

    if (sessao == null) {
      return false;
    }

    _cartService.clear();
    return true;
  }
}
