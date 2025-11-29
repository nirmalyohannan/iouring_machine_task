import 'package:flutter/material.dart';
import 'package:iouring_machine_task/features/watchlist/presentation/widgets/watch_list_group_tab.dart';
import 'package:iouring_machine_task/features/watchlist/presentation/widgets/watch_list_search_bar.dart';
import 'package:iouring_machine_task/features/watchlist/presentation/widgets/watch_list_tab_bar.dart';
import 'package:iouring_machine_task/stock_data_model.dart';

class WatchlistScreen extends StatelessWidget {
  const WatchlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<StockData> stocks = [
      StockData(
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
      StockData(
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
      StockData(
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
      StockData(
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
      StockData(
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
      StockData(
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
      StockData(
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
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          title: const Text(
            'Watchlist',
            style: TextStyle(
              color: Colors.black87,
              fontSize: 28,
              fontWeight: FontWeight.w500,
            ),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.push_pin_outlined, color: Colors.grey),
              onPressed: () {},
            ),
          ],
          bottom: WatchListTabBar(),
        ),
        body: Column(
          children: [
            WatchListSearchBar(),
            Expanded(
              child: TabBarView(
                children: [
                  WatchListGroupTab(stocks: stocks),
                  WatchListGroupTab(stocks: []),
                  WatchListGroupTab(stocks: []),
                  WatchListGroupTab(stocks: []),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
