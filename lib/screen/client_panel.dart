import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:painel/components/logo_widget.dart';
import 'package:painel/utils/configuration.dart';
import 'package:painel/services/configuration_service.dart';

class ClientPanel extends StatefulWidget {
  //final double fontSize;

  const ClientPanel({super.key});

  @override
  State<ClientPanel> createState() => _ClientPanel();
}

class _ClientPanel extends State<ClientPanel> {
  final FocusNode _focusNode = FocusNode();

  int _crossAxisCount = 1; // valor padrão
  double _childAspectRatio = 1.0; // valor padrão
  double _crossAxisSpacing = 1.0; //alor padrão
  double _mainAxisSpacing = 1.0; //alor padrão

  @override
  void initState() {
    super.initState();
    _focusNode.requestFocus();
    _loadConfig();
    // Deixar tela full screen
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

    // Bloqueia orientação apenas em paisagem
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeRight,
      DeviceOrientation.landscapeLeft,
    ]);
  }

  bool _fullscreen = false;

  void _loadConfig() async {
    final config = await ConfigurationService.carregar();
    if (config != null) {
      setState(() {
        _crossAxisCount = config.crossAxisCount;
        _childAspectRatio = config.childAspectRatio;
        _crossAxisSpacing = config.crossAxisSpacing;
        _mainAxisSpacing = config.mainAxisSpacing;
        _fullscreen = config.fullscreen;
      });
      // Aplicar fullscreen se estiver ativo
      if (_fullscreen) {
        SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
      }
    }
  }

  void _handleKeyEvent(KeyEvent event) async {
    if (event is KeyDownEvent) {
      if (event.logicalKey == LogicalKeyboardKey.f1) {
        final valores = await Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const Configuration()),
        );

        if (valores != null && valores is Map) {
          setState(() {
            _crossAxisCount =
                (valores['crossAxisCount'] ?? _crossAxisCount) as int;
            _childAspectRatio =
                (valores['childAspectRatio'] ?? _childAspectRatio).toDouble();

            _crossAxisSpacing =
                (valores['crossAxisSpacing'] ?? _crossAxisSpacing).toDouble();

            _mainAxisSpacing = (valores['mainAxisSpacing'] ?? _mainAxisSpacing)
                .toDouble();
          });
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return KeyboardListener(
      focusNode: _focusNode,
      onKeyEvent: _handleKeyEvent,
      child: Scaffold(
        body: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // container pedidos em preparos
                Expanded(
                  child: Container(
                    color: Colors.grey,
                    //width: _childAspectRatio * 100,
                    height: 100,
                    child: Center(
                      child: Text(
                        'pedidos_em_preparos'.tr(),
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),

                //Logo
                LogoWidget(),

                // container pedidos prontos
                Expanded(
                  child: Container(
                    color: Colors.green,
                    //width: 600,
                    height: 100,
                    child: Center(
                      child: Text(
                        'pedidos_prontos'.tr(),
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // GridView para pedidos em preparos
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.5,
                    child: GridView.count(
                      crossAxisCount: _crossAxisCount,
                      childAspectRatio: _childAspectRatio,
                      crossAxisSpacing: _crossAxisSpacing,
                      mainAxisSpacing: _mainAxisSpacing,

                      padding: EdgeInsets.only(left: 20),
                      children: [
                        ...List.generate(10, (index) {
                          return Text(
                            '${index + 1}',
                            style: TextStyle(fontSize: 30, color: Colors.black),
                          );
                        }),
                      ],
                    ),
                  ),

                  //GridView para pedidos em prontos
                  Expanded(
                    child: GridView.count(
                      crossAxisCount: 6,
                      childAspectRatio: 2,
                      crossAxisSpacing: 5,
                      mainAxisSpacing: 5,

                      children: [
                        ...List.generate(0, (index) {
                          return Text(
                            '${index + 1}',
                            style: TextStyle(
                              fontSize: 30,
                              //fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          );
                        }),
                      ],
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
