import 'package:flutter/material.dart';

class DropdownCategoria extends StatelessWidget {
  final ValueChanged<String?> onChanged;

  const DropdownCategoria({super.key, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      decoration: const InputDecoration(
        labelText: 'Categoria',
        border: OutlineInputBorder(),
      ),
      items: const [
        DropdownMenuItem(
          value: 'Documentação Institucional',
          child: Text('Institucional'),
        ),
        DropdownMenuItem(value: 'Comunicado', child: Text('Comunicado')),
        DropdownMenuItem(
          value: 'Formação e Referência Litúrgica',
          child: Text('Formação'),
        ),
        DropdownMenuItem(
          value: 'Celebrativos e Pastorais',
          child: Text('Celebrativos'),
        ),
        DropdownMenuItem(
          value: 'Música Litúrgica',
          child: Text('Música Litúrgica'),
        ),
        DropdownMenuItem(
          value: 'Materiais de Comunicação',
          child: Text('Comunicação'),
        ),
        DropdownMenuItem(value: 'Outros', child: Text('Outros')),
      ],
      onChanged: onChanged,
    );
  }
}
