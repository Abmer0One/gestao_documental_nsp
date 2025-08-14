import 'package:flutter/material.dart';

class DropdownPeriodo extends StatelessWidget {
  final ValueChanged<String?> onChanged;

  const DropdownPeriodo({super.key, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      decoration: InputDecoration(
        labelText: 'Período',
        border: OutlineInputBorder(),
      ),
      items: const [
        DropdownMenuItem(value: 'este_mes', child: Text('Este mês')),
        DropdownMenuItem(
          value: 'ultimos_3_meses',
          child: Text('Últimos 3 meses'),
        ),
        DropdownMenuItem(value: 'este_ano', child: Text('Este ano')),
      ],
      onChanged: onChanged,
    );
  }
}
