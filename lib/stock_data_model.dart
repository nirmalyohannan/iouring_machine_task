class StockData {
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
  final bool has52WTag;

  StockData({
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
    this.has52WTag = false,
  });
}
