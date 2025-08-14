import 'package:flutter/material.dart';
import 'package:liturgia_gestao_web/routes/app_routes.dart';
import 'package:liturgia_gestao_web/widgets/sidebar_menu.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void _logout(BuildContext context) async {
    //await FirebaseService().signOut();
    Navigator.pushReplacementNamed(context, '/login');
  }

  @override
  Widget build(BuildContext context) {
    // final user = FirebaseService().currentUser;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F8FF),
      body: Row(
        children: [
          // Sidebar Menu
          const SidebarMenu(currentRoute: AppRoutes.home),

          // Conteúdo Principal
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(30.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Cabeçalho
                  Row(
                    children: [
                      const Text(
                        "Olá, ",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      Text(
                        'abiudmota@liturgiadapaz.com',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      TextButton(
                        onPressed: () => _logout(context),
                        child: const Text("Logout"),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  const Text(
                    "Bem-vindo ao sistema de Gestão Documental",
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 40),

                  // Gráfico ou estatísticas (mock visual)
                  Container(
                    height: 220,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: const Center(
                      child: Text("Visualização de Crescimento e Estatísticas"),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Ações rápidas
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _quickStatBox("Documentos", "1.203"),
                      _quickStatBox("Enviados Hoje", "35"),
                      _quickStatBox("Categorias", "12"),
                      _quickStatBox("Usuários", "6"),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Painel lateral direito com perfil e progresso
          Container(
            width: 260,
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(40),
                bottomLeft: Radius.circular(40),
              ),
            ),
            child: Column(
              children: [
                CircleAvatar(
                  backgroundColor: Colors.grey.shade300,
                  radius: 30,
                  child: const Icon(Icons.person, size: 30),
                ),
                const SizedBox(height: 10),
                Text(
                  'abiudmota@liturgiadapaz.com',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 30),
                _profileInfo("Total de Arquivos", "523"),
                _profileInfo("Este Mês", "45"),
                _profileInfo("Último Acesso", "15 Jul 2025"),
                const SizedBox(height: 30),
                const Text("Audit Progress"),
                const SizedBox(height: 10),
                CircularProgressIndicator(
                  value: 0.75,
                  backgroundColor: Colors.grey.shade200,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _quickStatBox(String title, String value) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 5),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            Text(title, style: const TextStyle(fontSize: 14)),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  Widget _profileInfo(String title, String value) {
    return Column(
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 12, color: Colors.black54),
        ),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        const Divider(height: 20),
      ],
    );
  }
}
