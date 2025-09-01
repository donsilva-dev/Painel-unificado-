import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:painel/components/custom_form_fild.dart';
import 'package:painel/screen/client_panel.dart';
import 'package:painel/screen/montage_panel.dart';
import 'package:painel/screen/operator_panel.dart';
import 'package:painel/utils/ip_input_formatter.dart';
import '../controllers/configuration_controller.dart';

class Configuration extends StatefulWidget {
  const Configuration({super.key});

  @override
  State<Configuration> createState() => _ConfigurationState();
}

class _ConfigurationState extends State<Configuration> {
  late final ConfigurationController controller;

  @override
  void initState() {
    super.initState();
    controller = ConfigurationController();
    controller.carregar();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('configuracoes_do_painel'.tr()),
        backgroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(25),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildServidorSection(),
              _buildTempoSection(),
              _buildGridSection(),
              _buildTagSection(),
              _buildSwitches(),
              _buildLeguagem(),
              _buildSalvarButton(context),
            ],
          ),
        ),
      ),
    );
  }

  // 🔹 Sessão Servidor
  Widget _buildServidorSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 8, bottom: 8),
          child: Text(
            'configuracao_servidor'.tr(),
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
        ),
        Row(
          children: [
            Expanded(
              child: CustomFormFild(
                controller: controller.servidor,
                label: 'servidor'.tr(),
                hintText: "0.0.0.0",
                icon: Icons.point_of_sale,
                inputFormatters: [IpInputFormatter()],
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: CustomFormFild(
                controller: controller.broker,
                label: 'broker'.tr(),
                hintText: "0.0.0.0",
                icon: Icons.add_to_drive,
                inputFormatters: [IpInputFormatter()],
              ),
            ),
          ],
        ),
        SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: CustomFormFild(
                controller: controller.porta,
                label: 'porta'.tr(),
                hintText: "8080",
                icon: Icons.door_back_door,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(4),
                ],
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: CustomFormFild(
                controller: controller.loja,
                label: 'loja'.tr(),
                hintText: "13",
                icon: Icons.store,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(4),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  // 🔹 Sessão Tempo
  Widget _buildTempoSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 8, bottom: 8),
          child: Text(
            'tempo_limite_limpeza'.tr(),
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
        ),
        SizedBox(
          width: 200,
          child: CustomFormFild(
            controller: controller.tempo,
            label: 'tempo_limite'.tr(),
            icon: Icons.timer,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          ),
        ),
      ],
    );
  }

  // 🔹 Sessão Grid
  Widget _buildGridSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 8, bottom: 8),
          child: Text(
            'Grid',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
        ),
        Row(
          children: [
            Expanded(
              child: CustomFormFild(
                controller: controller.crossAxisCount,
                label: 'crossAxisCount',
                icon: Icons.grid_view,
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: CustomFormFild(
                controller: controller.childAspectRatio,
                label: 'childAspectRatio',
                icon: Icons.grid_view,
              ),
            ),
          ],
        ),
        SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: CustomFormFild(
                controller: controller.crossAxisSpacing,
                label: 'childAxisSpacing',
                icon: Icons.grid_view,
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: CustomFormFild(
                controller: controller.mainAxisSpacing,
                label: 'mainAxisSpacing',
                icon: Icons.grid_view,
              ),
            ),
          ],
        ),
      ],
    );
  }

  // 🔹 Sessão Tag
  Widget _buildTagSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 8, bottom: 8),
          child: Text(
            'Tag',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
        ),
        SizedBox(
          width: 200,
          child: CustomFormFild(
            controller: controller.tagCardapio,
            label: 'Tag',
            hintText: "cardapio".tr(),
            icon: Icons.tag,
          ),
        ),
      ],
    );
  }

  // 🔹 Switches
  Widget _buildSwitches() {
    return Padding(
      padding: const EdgeInsets.only(top: 10, bottom: 10),
      child: Row(
        children: [
          // 🔹 Operador ativa
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('operador_ativo'.tr()),
              Row(
                children: [
                  Text('nao'.tr(), style: TextStyle(fontSize: 12)),
                  Transform.scale(
                    scale: 0.5,
                    child: Switch(
                      value: controller.operadorAtivo,
                      activeColor: Colors.orange,
                      onChanged: (bool value) {
                        setState(() {
                          controller.operadorAtivo = value;
                        });
                      },
                    ),
                  ),
                  Text('sim'.tr(), style: TextStyle(fontSize: 12)),
                ],
              ),
            ],
          ),
          SizedBox(width: 50),
          // 🔹 Montagem ativa
          Column(
            children: [
              Text('montagem_ativo'.tr(), style: TextStyle(fontSize: 12)),
              Row(
                children: [
                  Text('nao'.tr(), style: TextStyle(fontSize: 12)),
                  Transform.scale(
                    scale: 0.5,
                    child: Switch(
                      value: controller.montagemAtivo,
                      activeColor: Colors.orange,
                      onChanged: (bool value) {
                        setState(() {
                          controller.montagemAtivo = value;
                        });
                      },
                    ),
                  ),
                  Text('sim'.tr(), style: TextStyle(fontSize: 12)),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  // 🔹 Linguagem
  Widget _buildLeguagem() {
    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 10, top: 8),
              child: Text(
                'linguagem'.tr(),
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            Row(
              children: [
                InkWell(
                  onTap: () {
                    context.setLocale(Locale('pt'));
                    print('Brasil selecionado');
                  },
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      'assets/image/brasil.jpg',
                      fit: BoxFit.cover,
                      width: 50,
                      height: 50,
                    ),
                  ),
                ),

                SizedBox(width: 8),
                InkWell(
                  onTap: () {
                    context.setLocale(Locale('es')); // muda para espanhol
                    setState(() {});
                    print('Espanha selecionado');
                  },
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      'assets/image/espanha.jpg',
                      fit: BoxFit.cover,
                      width: 50,
                      height: 50,
                    ),
                  ),
                ),
                SizedBox(width: 8),
                InkWell(
                  onTap: () {
                    context.setLocale(Locale('en')); // muda para espanhol
                    print('Usa selecionado');
                  },
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      'assets/image/usa.png',
                      fit: BoxFit.cover,
                      width: 50,
                      height: 50,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  // 🔹 Botão Salvar
  Widget _buildSalvarButton(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: Padding(
        padding: const EdgeInsets.only(top: 50),

        child: SizedBox(
          width: 200,
          height: 50,
          child: ElevatedButton(
            onPressed: () {
              // Salva no service via controller
              final config = controller.salvar();

              // Exibe mensagem
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text('Configurações salvas!')));

              // Se montagem ativa, abre MontagePanel
              if (config.montagemAtivo) {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const MontagePanel()),
                );
                return;
              }
              // Se montagem nao for ativa, abre ClientPanel
              if (!config.montagemAtivo) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const ClientPanel()),
                );
              }

              // Se operador ativo, abre OperatorPanel
              if (config.operadorAtivo) {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const OperatorPanel()),
                );
                return;
              }
              // Se operador nao for ativo, abre ClientPanel
              if (!config.operadorAtivo) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const ClientPanel()),
                );
                return;
              }
            },

            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: Text('salvar'.tr(), style: TextStyle(fontSize: 18)),
          ),
        ),
      ),
    );
  }
}
