import 'package:iouring_machine_task/features/watchlist/data/datasources/watchlist_data_source.dart';
import 'package:iouring_machine_task/features/watchlist/domain/entities/stock_entity.dart';
import 'package:iouring_machine_task/features/watchlist/domain/repositories/watchlist_repository.dart';

class WatchlistRepositoryImpl implements WatchlistRepository {
  final WatchlistDataSource dataSource;

  WatchlistRepositoryImpl({required this.dataSource});

  @override
  Future<List<StockEntity>> getWatchlistData(String watchlistName) async {
    return await dataSource.getWatchlistData(watchlistName);
  }
}
