import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:painel/components/custom_keyboard.dart';
import 'package:painel/utils/configuration.dart';

class MontagePanel extends StatefulWidget {
  const MontagePanel({super.key});

  @override
  State<MontagePanel> createState() => _MontagePanelState();
}

class _MontagePanelState extends State<MontagePanel> {
  final FocusNode _focusNode = FocusNode();
  //bool operadorAtivo = true;
  @override
  void initState() {
    super.initState();
    _focusNode.requestFocus();
    // Deixar tela full screen
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.leanBack);
  }

  void _handleKeyEvent(KeyEvent event) async {
    if (event is KeyDownEvent) {
      if (event.logicalKey == LogicalKeyboardKey.f1) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const Configuration()),
        );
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
            showModalBottomSheet(
              context: context,
              backgroundColor: Colors.transparent,
              builder: (BuildContext context) {
                return AlertDialog(title: CustomKeyboard());
              },
            );
          },
          child: Icon(Icons.add),
        ),
        body: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Container(
                    color: Colors.grey,
                    width: 100,
                    height: 100,
                    child: Center(
                      child: Text(
                        'montagem_em_preparo'.tr(),
                        style: TextStyle(
                          fontSize: 25,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    color: Colors.black,
                    width: 100,
                    height: 100,
                    child: Center(
                      child: Text(
                        'montagem_pronto'.tr(),
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 25,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
