import 'package:iouring_machine_task/features/watchlist/data/models/stock_model.dart';

abstract class WatchlistDataSource {
  Future<List<StockModel>> getWatchlistData(String watchlistName);
}
