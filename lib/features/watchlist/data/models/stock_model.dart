import 'package:iouring_machine_task/features/watchlist/domain/entities/stock_entity.dart';

class StockModel extends StockEntity {
  const StockModel({
    required super.symbol,
    required super.exchange,
    required super.price,
    required super.change,
    required super.changePercent,
    required super.isUp,
    required super.bidQty,
    required super.bidPrice,
    required super.askQty,
    required super.askPrice,
    super.has52WTag,
  });

  factory StockModel.fromJson(Map<String, dynamic> json) {
    return StockModel(
      symbol: json['symbol'],
      exchange: json['exchange'],
      price: (json['price'] as num).toDouble(),
      change: (json['change'] as num).toDouble(),
      changePercent: (json['changePercent'] as num).toDouble(),
      isUp: json['isUp'],
      bidQty: json['bidQty'],
      bidPrice: (json['bidPrice'] as num).toDouble(),
      askQty: json['askQty'],
      askPrice: (json['askPrice'] as num).toDouble(),
      has52WTag: json['has52WTag'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'symbol': symbol,
      'exchange': exchange,
      'price': price,
      'change': change,
      'changePercent': changePercent,
      'isUp': isUp,
      'bidQty': bidQty,
      'bidPrice': bidPrice,
      'askQty': askQty,
      'askPrice': askPrice,
      'has52WTag': has52WTag,
    };
  }
}
