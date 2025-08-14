import 'package:flutter/material.dart';
import 'package:liturgia_gestao_web/controllers/documentos_controller.dart';
import 'package:liturgia_gestao_web/views/documentos/widgets/dropdown_categoria.dart';
import 'package:liturgia_gestao_web/views/documentos/widgets/date_range_picker_field.dart';
import 'package:liturgia_gestao_web/views/documentos/widgets/dropdown_tipo_documento.dart';
import 'package:liturgia_gestao_web/views/documentos/widgets/search_field.dart';

class DocumentosHeader extends StatefulWidget {
  final DocumentosController controller;

  const DocumentosHeader({super.key, required this.controller});

  @override
  State<DocumentosHeader> createState() => _DocumentosHeaderState();
}

class _DocumentosHeaderState extends State<DocumentosHeader> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Primeira linha: Título
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text(
              "Filtrar Documentos",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ],
        ),

        const SizedBox(height: 16),

        // Segunda linha: Pesquisa + Filtros + Botão Search
        Padding(
          padding: const EdgeInsets.only(bottom: 20),
          child: Row(
            children: [
              // Campo de busca
              Expanded(
                flex: 3,
                child: SearchField(
                  onChanged: widget.controller.onSearchChanged,
                ),
              ),
              const SizedBox(width: 12),

              // Categoria
              Expanded(
                flex: 2,
                child: DropdownCategoria(
                  onChanged: (value) {
                    if (value != null)
                      widget.controller.onCategoriaChanged(value);
                  },
                ),
              ),
              const SizedBox(width: 12),

              // Período: agora é um único calendário (intervalo)
              Expanded(
                flex: 2,
                child: DateRangePickerField(
                  initialRange: widget.controller.dateRange,
                  onChanged: (range) {
                    widget.controller.onDateRangeChanged(range);
                    setState(() {}); // para atualizar o campo visível
                  },
                ),
              ),
              const SizedBox(width: 12),

              // Tipo de documento
              Expanded(
                flex: 2,
                child: DropdownTipoDocumento(
                  onChanged: (value) {
                    if (value != null) widget.controller.onTipoChanged(value);
                  },
                ),
              ),
              const SizedBox(width: 12),

              // Botão limpar filtros
              SizedBox(
                height: 48,
                child: OutlinedButton(
                  onPressed: () {
                    widget.controller.limparFiltros();
                    setState(
                      () {},
                    ); // força actualizar o campo de intervalo visível
                  },
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: Colors.grey.shade400),
                  ),
                  child: const Text("Limpar"),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
