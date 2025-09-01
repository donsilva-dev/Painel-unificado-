import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:painel/components/custom_keyboard.dart';
import 'package:painel/components/product_card.dart';
import 'package:painel/components/status_card.dart';
import 'package:painel/mocks/mock_products.dart';
import 'package:painel/models/product_model.dart';
import 'package:painel/utils/configuration.dart';
import 'package:painel/services/product_service.dart';
import 'package:painel/utils/ready_order.dart';

class OperatorPanel extends StatefulWidget {
  const OperatorPanel({super.key});

  @override
  State<OperatorPanel> createState() => _OperatorPanelState();
}

class _OperatorPanelState extends State<OperatorPanel> {
  final ProductService productService = ProductService();

  final FocusNode _focusNode = FocusNode();

  // 🔹 agora a lista é local e mutável
  late List<Product> _products; // pedidos em preparo
  late List<ReadyOrder> _readyOrders;

  Timer? _ticker; // 🔹 atualiza a UI a cada 1s para mostrar o contador

  @override
  void initState() {
    super.initState();
    _focusNode.requestFocus();
    // Deixar tela full screen
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.leanBack);
    _products = List.from(mockProducts); // cópia para poder remover
    _readyOrders = [];

    // 🔹 Rebuild a cada segundo para atualizar os "segundos em prontos"
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _ticker?.cancel();
    _focusNode.dispose();
    super.dispose();
  }

  void _handleKeyEvent(KeyEvent event) {
    if (event is KeyDownEvent) {
      if (event.logicalKey == LogicalKeyboardKey.f1) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const Configuration()),
        );
      }
    }
  }

  // 🔹 Função para abrir o teclado e excluir pedido
  void _openKeyboard() async {
    final result = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => AlertDialog(title: CustomKeyboard()),
    );
    if (!mounted) return; // 🔹 garante que o widget ainda está na tela

    if (result != null && result.isNotEmpty) {
      final int? number = int.tryParse(result);

      if (number != null) {
        final productIndex = _products.indexWhere((p) => p.number == number);

        if (productIndex != -1) {
          //final product = _products[productIndex];

          setState(() {
            _products.removeAt(productIndex);
            _readyOrders.insert(
              0,
              ReadyOrder(number: number, readyTime: DateTime.now()),
            );
          });

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Pedido Nº $number foi para PRONTOS")),
          );

          // 🔹 Timer de 1 minuto para remover o número automaticamente
          Timer(const Duration(seconds: 60), () {
            if (!mounted) return;
            setState(() {
              _readyOrders.removeWhere((o) => o.number == number);
            });
          });
        }
        // Se o pedido não foi encontrado, mostrar mensagem
        else {
          final removed = _products.any((p) => p.number == number);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                removed
                    ? "Pedido Nº $number removido"
                    : "Pedido Nº $number não encontrado",
              ),
            ),
          );
        }
        setState(() {
          _products.removeWhere((p) => p.number == number);
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return KeyboardListener(
      focusNode: _focusNode,
      onKeyEvent: _handleKeyEvent,
      child: Scaffold(
        floatingActionButton: FloatingActionButton(
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
          onPressed: () {
            _openKeyboard();
          },
          child: Icon(Icons.add),
        ),

        body: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: StatusCard(
                    label: 'pedidos_em_preparos',
                    color: Colors.grey,
                  ),
                ),
                Expanded(
                  child: StatusCard(
                    label: 'pedidos_prontos',
                    color: Colors.black,
                  ),
                ),
              ],
            ),
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // 🔹 Pedidos em preparo
                  SizedBox(
                    height:
                        MediaQuery.of(context).size.height * 0.9, // 90% da tela
                    width:
                        MediaQuery.of(context).size.width * 0.50, // 50% da tela
                    child: Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: GridView.builder(
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2, // duas colunas
                              childAspectRatio: 1.0, // proporção largura/altura
                              // largura 2x altura
                              crossAxisSpacing: 2,
                              mainAxisSpacing: 2,
                            ),
                        itemCount: _products.length,
                        itemBuilder: (context, index) {
                          final product = _products[index];
                          return ProductCard(product: product);
                        },
                      ),
                    ),
                  ),
                  // 🔹 Pedidos prontos
                  SizedBox(
                    height:
                        MediaQuery.of(context).size.height * 0.9, // 90% da tela
                    width:
                        MediaQuery.of(context).size.width * 0.50, // 50% da tela
                    child: Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: GridView.builder(
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 6, // duas colunas
                              childAspectRatio: 2.0, // proporção largura/altura
                              // largura 2x altura
                              crossAxisSpacing: 2,
                              mainAxisSpacing: 2,
                            ),
                        itemCount: _readyOrders.length,
                        itemBuilder: (context, index) {
                          final order = _readyOrders[index];
                          final elapsed = DateTime.now()
                              .difference(order.readyTime)
                              .inSeconds;
                          final shown = elapsed.clamp(0, 59);
                          // 🔹 UI mostra 0..59s; ao dar 60s, o Timer acima remove o card
                          return Row(
                            children: [
                              Text(
                                '${order.number}',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                ' ($shown s)',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: shown >= 50 ? Colors.red : Colors.grey,
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
