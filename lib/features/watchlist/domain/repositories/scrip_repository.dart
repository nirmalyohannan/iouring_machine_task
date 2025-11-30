import 'package:iouring_machine_task/features/watchlist/domain/entities/stock_entity.dart';

abstract class ScripRepository {
  Future<List<StockEntity>> searchScrips(String query);
}
