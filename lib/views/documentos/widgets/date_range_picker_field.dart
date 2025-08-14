import 'package:flutter/material.dart';

class DateRangePickerField extends StatefulWidget {
  final ValueChanged<DateTimeRange?> onChanged;
  final DateTimeRange? initialRange;

  const DateRangePickerField({
    Key? key,
    required this.onChanged,
    this.initialRange,
  }) : super(key: key);

  @override
  State<DateRangePickerField> createState() => _DateRangePickerFieldState();
}

class _DateRangePickerFieldState extends State<DateRangePickerField> {
  DateTimeRange? _selectedRange;

  @override
  void initState() {
    super.initState();
    _selectedRange = widget.initialRange;
  }

  @override
  void didUpdateWidget(covariant DateRangePickerField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialRange != widget.initialRange) {
      _selectedRange = widget.initialRange;
    }
  }

  String _formatRange() {
    if (_selectedRange == null) return 'Selecionar período';
    final s = _selectedRange!.start.toLocal().toString().split(' ')[0];
    final e = _selectedRange!.end.toLocal().toString().split(' ')[0];
    return '$s — $e';
  }

  Future<void> _pickRange() async {
    final now = DateTime.now();
    final initial =
        _selectedRange ??
        DateTimeRange(start: now.subtract(const Duration(days: 7)), end: now);
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      initialDateRange: initial,
    );

    if (picked != null) {
      setState(() {
        _selectedRange = picked;
      });
      widget.onChanged(picked);
    }
  }

  void _clear() {
    setState(() {
      _selectedRange = null;
    });
    widget.onChanged(null);
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: _pickRange,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade400),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(_formatRange(), style: TextStyle(fontSize: 14)),
            ),
            if (_selectedRange != null)
              IconButton(
                icon: const Icon(Icons.clear, size: 20),
                onPressed: _clear,
                tooltip: 'Limpar período',
              )
            else
              const Icon(Icons.calendar_today, size: 18),
          ],
        ),
      ),
    );
  }
}
