import 'package:equatable/equatable.dart';

class StockEntity extends Equatable {
  final String symbol;
  final String exchange;
  final double price;
  final double change;
  final double changePercent;
  final bool isUp;
  final int bidQty;
  final double bidPrice;
  final int askQty;
  final double askPrice;

  const StockEntity({
    required this.symbol,
    required this.exchange,
    required this.price,
    required this.change,
    required this.changePercent,
    required this.isUp,
    required this.bidQty,
    required this.bidPrice,
    required this.askQty,
    required this.askPrice,
  });

  @override
  List<Object?> get props => [
    symbol,
    exchange,
    price,
    change,
    changePercent,
    isUp,
    bidQty,
    bidPrice,
    askQty,
    askPrice,
  ];
}
