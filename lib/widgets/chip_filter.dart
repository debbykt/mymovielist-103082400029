import 'package:flutter/material.dart';

class ChipFilter extends StatelessWidget {
  final String judul;
  final bool aktif;
  final VoidCallback onTap;

  const ChipFilter({
    super.key,
    required this.judul,
    required this.aktif,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(judul),
        selected: aktif,
        onSelected: (_) => onTap(),
        selectedColor: Colors.pink,
      ),
    );
  }
}