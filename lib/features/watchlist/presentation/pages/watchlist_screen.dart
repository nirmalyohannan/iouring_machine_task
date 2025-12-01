import 'package:flutter/material.dart';
import 'package:iouring_machine_task/features/watchlist/presentation/widgets/watch_list_appbar.dart';
import 'package:iouring_machine_task/features/watchlist/presentation/widgets/watch_list_group_tab.dart';
import 'package:iouring_machine_task/features/watchlist/presentation/widgets/scrip_search_bar.dart';

class WatchlistScreen extends StatelessWidget {
  const WatchlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> watchlistNames = const [
      'Watchlist 1',
      'Tata Stocks',
      'Watchlist 3',
      'NIFTY',
    ];
    return DefaultTabController(
      length: watchlistNames.length,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: WatchlistAppBar(watchlistNames: watchlistNames),
        body: Column(
          children: [
            ScripSearchBar(isReadOnly: true),
            Expanded(
              child: TabBarView(
                children: watchlistNames.map((name) {
                  return WatchListGroupTab(watchlistName: name);
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
