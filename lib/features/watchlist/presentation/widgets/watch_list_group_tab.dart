import 'package:flutter/material.dart';
import 'package:iouring_machine_task/stock_data_model.dart';
import 'package:iouring_machine_task/features/watchlist/presentation/widgets/stock_list_item.dart';

class WatchListGroupTab extends StatelessWidget {
  final List<StockData> stocks;
  const WatchListGroupTab({super.key, required this.stocks});

  @override
  Widget build(BuildContext context) {
    if (stocks.isEmpty) {
      return const Center(child: Text('No items'));
    }

    return ListView.separated(
      itemCount: stocks.length,
      separatorBuilder: (context, index) => const Divider(height: 1),
      itemBuilder: (context, index) {
        return StockListItem(stock: stocks[index]);
      },
    );
  }
}
