import 'package:iouring_machine_task/features/watchlist/domain/entities/stock_entity.dart';

abstract class WatchlistRepository {
  Future<List<StockEntity>> getWatchlistData(String watchlistName);
}
