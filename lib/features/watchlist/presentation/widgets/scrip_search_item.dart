import 'package:flutter/material.dart';
import 'package:iouring_machine_task/features/watchlist/domain/entities/stock_entity.dart';

class ScripSearchItem extends StatelessWidget {
  const ScripSearchItem({super.key, required this.scrip});

  final StockEntity scrip;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(scrip.symbol),
      subtitle: Text(scrip.exchange),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            scrip.price.toStringAsFixed(2),
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          Text(
            '${scrip.change > 0 ? '+' : ''}${scrip.change.toStringAsFixed(2)} (${scrip.changePercent.toStringAsFixed(2)}%)',
            style: TextStyle(
              color: scrip.change >= 0 ? Colors.green : Colors.red,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
