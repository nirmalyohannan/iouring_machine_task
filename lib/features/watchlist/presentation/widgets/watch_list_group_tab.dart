import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:iouring_machine_task/features/watchlist/domain/entities/stock_entity.dart';
import 'package:iouring_machine_task/features/watchlist/presentation/widgets/stock_list_item.dart';

class WatchListGroupTab extends StatelessWidget {
  final List<StockEntity> stocks;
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
        return Animate(
          autoPlay: true,
          delay: Duration(milliseconds: 75 * index),
          effects: [
            FadeEffect(),
            MoveEffect(begin: const Offset(20, 0), end: Offset.zero),
          ],
          child: StockListItem(stock: stocks[index]),
        );
      },
    );
  }
}
