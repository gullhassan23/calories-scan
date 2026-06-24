import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../constants/app_constants.dart';

class PortionEditorSheet extends StatefulWidget {
  const PortionEditorSheet({
    super.key,
    required this.currentGrams,
    required this.onChanged,
  });

  final double currentGrams;
  final ValueChanged<double> onChanged;

  @override
  State<PortionEditorSheet> createState() => _PortionEditorSheetState();
}

class _PortionEditorSheetState extends State<PortionEditorSheet> {
  late final TextEditingController _controller;
  late double _selectedGrams;

  @override
  void initState() {
    super.initState();
    _selectedGrams = widget.currentGrams;
    _controller = TextEditingController(
      text: widget.currentGrams.toStringAsFixed(0),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _selectPreset(int grams) {
    setState(() {
      _selectedGrams = grams.toDouble();
      _controller.text = grams.toString();
    });
    widget.onChanged(_selectedGrams);
  }

  void _applyCustom() {
    final value = double.tryParse(_controller.text.trim());
    if (value == null || value <= 0) {
      Get.snackbar('Invalid', 'Enter a valid weight in grams.');
      return;
    }
    setState(() => _selectedGrams = value);
    widget.onChanged(value);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Edit Portion',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: AppConstants.presetPortions.map((grams) {
              final selected = _selectedGrams.round() == grams;
              return ChoiceChip(
                label: Text('${grams}g'),
                selected: selected,
                onSelected: (_) => _selectPreset(grams),
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _controller,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Custom (grams)',
              suffixText: 'g',
            ),
            onChanged: (value) {
              final parsed = double.tryParse(value);
              if (parsed != null && parsed > 0) {
                setState(() => _selectedGrams = parsed);
                widget.onChanged(parsed);
              }
            },
          ),
          const SizedBox(height: 16),
          FilledButton(onPressed: _applyCustom, child: const Text('Apply')),
        ],
      ),
    );
  }
}
