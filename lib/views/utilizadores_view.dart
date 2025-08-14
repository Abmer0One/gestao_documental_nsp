import 'package:flutter/material.dart';
import 'package:liturgia_gestao_web/widgets/sidebar_menu.dart';
import '../routes/app_routes.dart';

class UtilizadoresView extends StatelessWidget {
  const UtilizadoresView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F8FF),
      body: Row(
        children: [
          const SidebarMenu(currentRoute: AppRoutes.utilizadores),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(30),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Gestão de Utilizadores",
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 20),
                  Text(
                    "Aqui serão listados todos os utilizadores cadastrados.",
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
          Icon(Icons.people_outline, size: 40, color: Colors.grey),
          SizedBox(height: 20),
          Text(
            "Adicione ou remova utilizadores conforme a necessidade da comissão.",
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
