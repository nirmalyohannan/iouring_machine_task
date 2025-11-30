import 'package:iouring_machine_task/features/watchlist/data/datasources/watchlist_data_source.dart';
import 'package:iouring_machine_task/features/watchlist/data/models/stock_model.dart';

class WatchlistMockDataSource implements WatchlistDataSource {
  @override
  Future<List<StockModel>> getWatchlistData() async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    return [
      const StockModel(
        symbol: 'NATIONALUM',
        exchange: 'NSE',
        price: 193.70,
        change: 4.02,
        changePercent: 2.11,
        isUp: true,
        bidQty: 82,
        bidPrice: 193.71,
        askQty: 30,
        askPrice: 193.74,
      ),
      const StockModel(
        symbol: 'WIPRO',
        exchange: 'NSE',
        price: 310.15,
        change: -0.05,
        changePercent: -0.01,
        isUp: false,
        bidQty: 164,
        bidPrice: 310.15,
        askQty: 954,
        askPrice: 310.20,
      ),
      const StockModel(
        symbol: 'UPL',
        exchange: 'NSE',
        price: 637.95,
        change: 17.45,
        changePercent: 2.81,
        isUp: true,
        bidQty: 81,
        bidPrice: 638.00,
        askQty: 87,
        askPrice: 638.10,
      ),
      const StockModel(
        symbol: 'ULTRACEMCO',
        exchange: 'NSE',
        price: 11621.50,
        change: 143.00,
        changePercent: 1.24,
        isUp: true,
        bidQty: 3,
        bidPrice: 11621.20,
        askQty: 9,
        askPrice: 11625.00,
      ),
      const StockModel(
        symbol: 'TITAN',
        exchange: 'NSE',
        price: 3264.05,
        change: 8.60,
        changePercent: 0.26,
        isUp: true,
        bidQty: 84,
        bidPrice: 3264.05,
        askQty: 34,
        askPrice: 3264.40,
      ),
      const StockModel(
        symbol: 'TECHM',
        exchange: 'NSE',
        price: 1686.60,
        change: 6.40,
        changePercent: 0.38,
        isUp: true,
        bidQty: 24,
        bidPrice: 1686.50,
        askQty: 50,
        askPrice: 1686.65,
      ),
      const StockModel(
        symbol: 'TCS',
        exchange: 'NSE',
        price: 3942.00,
        change: -8.15,
        changePercent: -0.20,
        isUp: false,
        bidQty: 12,
        bidPrice: 3942.00,
        askQty: 13,
        askPrice: 3942.70,
        has52WTag: true,
      ),
    ];
  }
}
