import 'package:iouring_machine_task/features/watchlist/data/datasources/scrip_data_source.dart';
import 'package:iouring_machine_task/features/watchlist/domain/entities/stock_entity.dart';
import 'package:iouring_machine_task/features/watchlist/domain/repositories/scrip_repository.dart';

class ScripRepositoryImpl implements ScripRepository {
  final ScripDataSource dataSource;

  ScripRepositoryImpl(this.dataSource);

  @override
  Future<List<StockEntity>> searchScrips(String query) async {
    return await dataSource.searchScrips(query);
  }
}
