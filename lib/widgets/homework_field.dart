import 'package:flutter/material.dart';

class HomeworkField extends StatefulWidget {
  final int index;
  final double initialValue;
  final Function(double) onChanged;

  const HomeworkField({
    super.key,
    required this.index,
    required this.initialValue,
    required this.onChanged,
  });

  @override
  State<HomeworkField> createState() => _HomeworkFieldState();
}

class _HomeworkFieldState extends State<HomeworkField> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue.toString());
  }

  void _validateInput(String value) {
    final double? parsed = double.tryParse(value);
    if (parsed == null || parsed < 0 || parsed > 100) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Enter a number between 0 and 100'),
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }
    widget.onChanged(parsed);
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _controller,
      keyboardType:
      const TextInputType.numberWithOptions(decimal: true, signed: false),
      decoration: InputDecoration(
        labelText: 'Homework ${widget.index + 1} (0–100)',
        border: const OutlineInputBorder(),
      ),
      onChanged: _validateInput,
    );
  }
}
