import 'package:iouring_machine_task/features/watchlist/data/models/stock_model.dart';

abstract class ScripDataSource {
  Future<List<StockModel>> searchScrips(String query);
}

class ScripDataSourceImpl implements ScripDataSource {
  final List<StockModel> _mockScrips = [
    const StockModel(
      symbol: 'TATASTEEL',
      exchange: 'NSE',
      price: 150.0,
      change: 2.5,
      changePercent: 1.69,
      isUp: true,
      bidQty: 100,
      bidPrice: 149.5,
      askQty: 50,
      askPrice: 150.5,
      has52WTag: false,
    ),
    const StockModel(
      symbol: 'RELIANCE',
      exchange: 'NSE',
      price: 2500.0,
      change: -10.0,
      changePercent: -0.4,
      isUp: false,
      bidQty: 200,
      bidPrice: 2499.0,
      askQty: 150,
      askPrice: 2501.0,
      has52WTag: true,
    ),
    const StockModel(
      symbol: 'INFY',
      exchange: 'NSE',
      price: 1400.0,
      change: 5.0,
      changePercent: 0.36,
      isUp: true,
      bidQty: 500,
      bidPrice: 1399.0,
      askQty: 300,
      askPrice: 1401.0,
      has52WTag: false,
    ),
    const StockModel(
      symbol: 'HDFCBANK',
      exchange: 'NSE',
      price: 1600.0,
      change: 15.0,
      changePercent: 0.95,
      isUp: true,
      bidQty: 1000,
      bidPrice: 1599.0,
      askQty: 800,
      askPrice: 1601.0,
      has52WTag: false,
    ),
    const StockModel(
      symbol: 'ICICIBANK',
      exchange: 'NSE',
      price: 950.0,
      change: -5.0,
      changePercent: -0.52,
      isUp: false,
      bidQty: 600,
      bidPrice: 949.0,
      askQty: 400,
      askPrice: 951.0,
      has52WTag: false,
    ),
    const StockModel(
      symbol: 'SBIN',
      exchange: 'NSE',
      price: 580.0,
      change: 8.0,
      changePercent: 1.4,
      isUp: true,
      bidQty: 700,
      bidPrice: 579.0,
      askQty: 500,
      askPrice: 581.0,
      has52WTag: false,
    ),
    const StockModel(
      symbol: 'ADANIENT',
      exchange: 'NSE',
      price: 2400.0,
      change: 50.0,
      changePercent: 2.13,
      isUp: true,
      bidQty: 300,
      bidPrice: 2399.0,
      askQty: 200,
      askPrice: 2401.0,
      has52WTag: true,
    ),
    const StockModel(
      symbol: 'WIPRO',
      exchange: 'NSE',
      price: 400.0,
      change: -2.0,
      changePercent: -0.5,
      isUp: false,
      bidQty: 400,
      bidPrice: 399.0,
      askQty: 300,
      askPrice: 401.0,
      has52WTag: false,
    ),
    const StockModel(
      symbol: 'TCS',
      exchange: 'NSE',
      price: 3500.0,
      change: 20.0,
      changePercent: 0.57,
      isUp: true,
      bidQty: 150,
      bidPrice: 3499.0,
      askQty: 100,
      askPrice: 3501.0,
      has52WTag: false,
    ),
    const StockModel(
      symbol: 'ITC',
      exchange: 'NSE',
      price: 450.0,
      change: 1.0,
      changePercent: 0.22,
      isUp: true,
      bidQty: 800,
      bidPrice: 449.0,
      askQty: 600,
      askPrice: 451.0,
      has52WTag: false,
    ),
  ];

  @override
  Future<List<StockModel>> searchScrips(String query) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 300));

    if (query.isEmpty) {
      return [];
    }

    final lowercaseQuery = query.toLowerCase();
    return _mockScrips.where((scrip) {
      return scrip.symbol.toLowerCase().contains(lowercaseQuery);
    }).toList();
  }
}
