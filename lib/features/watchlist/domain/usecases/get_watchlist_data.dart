import 'package:iouring_machine_task/features/watchlist/domain/entities/stock_entity.dart';
import 'package:iouring_machine_task/features/watchlist/domain/repositories/watchlist_repository.dart';

class GetWatchlistData {
  final WatchlistRepository repository;

  GetWatchlistData(this.repository);

  Future<List<StockEntity>> call(String watchlistName) async {
    return await repository.getWatchlistData(watchlistName);
  }
}
