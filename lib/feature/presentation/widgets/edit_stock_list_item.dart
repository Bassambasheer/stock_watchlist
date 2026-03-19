import 'package:diamond_hands_machine_test/feature/data/model/stock_model.dart';
import 'package:flutter/material.dart';

class EditStockListItem extends StatelessWidget {
  final Stock stock;

  const EditStockListItem({super.key, required this.stock});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(color: Colors.black.withOpacity(0.05), width: 1),
        ),
      ),
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Icon(
              Icons.menu,
              color: Colors.black.withOpacity(0.4),
              size: 20,
            ),
          ),
          // Symbol
          Expanded(
            child: Text(
              stock.symbol,
              style: const TextStyle(
                color: Colors.black,
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          // Delete button
          IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.delete_outline,
              color: Colors.black.withOpacity(0.6),
              size: 20,
            ),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
        ],
      ),
    );
  }
}
