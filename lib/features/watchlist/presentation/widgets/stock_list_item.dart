import 'package:flutter/material.dart';
import 'package:iouring_machine_task/features/watchlist/domain/entities/stock_entity.dart';

class StockListItem extends StatelessWidget {
  final StockEntity stock;

  const StockListItem({super.key, required this.stock});

  @override
  Widget build(BuildContext context) {
    final Color priceColor = stock.isUp
        ? const Color(0xFF00BFA5)
        : const Color(0xFFD32F2F);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Left Side
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                stock.symbol,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Text(
                    stock.exchange,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(width: 8),
                  if (stock.has52WTag) ...[
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 4,
                        vertical: 1,
                      ),
                      decoration: BoxDecoration(
                        border: Border.all(color: const Color(0xFF00BFA5)),
                        borderRadius: BorderRadius.circular(2),
                      ),
                      child: const Text(
                        '52W L',
                        style: TextStyle(
                          fontSize: 10,
                          color: Color(0xFF00BFA5),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                  ],
                  RichText(
                    text: TextSpan(
                      style: const TextStyle(fontSize: 12),
                      children: [
                        TextSpan(
                          text: '${stock.bidQty}',
                          style: const TextStyle(color: Color(0xFF00BFA5)),
                        ),
                        const TextSpan(
                          text: ' @ ',
                          style: TextStyle(color: Colors.grey),
                        ),
                        TextSpan(
                          text: stock.bidPrice.toStringAsFixed(2),
                          style: const TextStyle(color: Color(0xFF00BFA5)),
                        ),
                        const TextSpan(text: '   '),
                        TextSpan(
                          text: '${stock.askQty}',
                          style: const TextStyle(color: Color(0xFFD32F2F)),
                        ),
                        const TextSpan(
                          text: ' @ ',
                          style: TextStyle(color: Colors.grey),
                        ),
                        TextSpan(
                          text: stock.askPrice.toStringAsFixed(2),
                          style: const TextStyle(color: Color(0xFFD32F2F)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
          // Right Side
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                children: [
                  Icon(
                    stock.isUp ? Icons.arrow_drop_up : Icons.arrow_drop_down,
                    color: priceColor,
                    size: 24,
                  ),
                  Text(
                    stock.price.toStringAsFixed(2),
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: priceColor,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                '${stock.change > 0 ? '+' : ''}${stock.change.toStringAsFixed(2)} (${stock.changePercent.toStringAsFixed(2)}%)',
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
