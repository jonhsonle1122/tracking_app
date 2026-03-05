import 'package:flutter/material.dart';

class FoodSearchBar extends StatelessWidget {
  final ValueChanged<String> onChanged;

  const FoodSearchBar({super.key, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: const InputDecoration(
        prefixIcon: Icon(Icons.search),
        hintText: 'Nhập tên món ăn (vd: chicken, rice...)',
        border: OutlineInputBorder(),
      ),
      onChanged: onChanged,
    );
  }
}

