import 'package:flutter/material.dart';
import 'package:liturgia_gestao_web/widgets/sidebar_menu.dart';
import '../routes/app_routes.dart';

class DefinicoesView extends StatelessWidget {
  const DefinicoesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F8FF),
      body: Row(
        children: [
          const SidebarMenu(currentRoute: AppRoutes.definicoes),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(30),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Configurações",
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 20),
                  Text(
                    "Personalize o sistema conforme as necessidades da liturgia.",
                  ),
                ],
              ),
            ),
          ),

          _buildRightPanel(),
        ],
      ),
    );
  }

  Widget _buildRightPanel() {
    return Container(
      width: 260,
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(40),
          bottomLeft: Radius.circular(40),
        ),
      ),
      child: const Column(
        children: [
          Icon(Icons.settings, size: 40, color: Colors.grey),
          SizedBox(height: 20),
          Text(
            "Configure categorias, permissões e preferências do sistema.",
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
