import 'package:flutter/material.dart';
import '../../../routes/app_routes.dart';

class SidebarMenu extends StatelessWidget {
  final String currentRoute;

  const SidebarMenu({super.key, required this.currentRoute});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      color: const Color(0xFFFFFFFF),
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CircleAvatar(
            backgroundColor: Color(0xFF192E59),
            child: Text('M'),
          ),
          const SizedBox(height: 30),
          _SidebarItem(
            icon: Icons.dashboard,
            label: "Painel",
            routeName: AppRoutes.home,
            currentRoute: currentRoute,
          ),
          _SidebarItem(
            icon: Icons.folder,
            label: "Documentos",
            routeName: AppRoutes.documentos,
            currentRoute: currentRoute,
          ),
          _SidebarItem(
            icon: Icons.people,
            label: "Utilizadores",
            routeName: AppRoutes.utilizadores,
            currentRoute: currentRoute,
          ),
          _SidebarItem(
            icon: Icons.settings,
            label: "Definições",
            routeName: AppRoutes.definicoes,
            currentRoute: currentRoute,
          ),
        ],
      ),
    );
  }
}

class _SidebarItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String routeName;
  final String currentRoute;

  const _SidebarItem({
    required this.icon,
    required this.label,
    required this.routeName,
    required this.currentRoute,
  });

  @override
  Widget build(BuildContext context) {
    final bool isSelected = currentRoute == routeName;

    return InkWell(
      onTap: () {
        if (!isSelected) {
          Navigator.pushReplacementNamed(context, routeName);
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        color: isSelected ? const Color(0xFFE8EDF9) : Colors.transparent,
        child: Row(
          children: [
            Icon(icon, size: 20, color: Colors.black87),
            const SizedBox(width: 10),
            Text(label, style: const TextStyle(fontSize: 14)),
          ],
        ),
      ),
    );
  }
}
