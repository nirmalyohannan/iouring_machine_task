import 'package:iouring_machine_task/features/watchlist/domain/entities/stock_entity.dart';
import 'package:iouring_machine_task/features/watchlist/domain/repositories/scrip_repository.dart';

class SearchScrips {
  final ScripRepository repository;

  SearchScrips(this.repository);

  Future<List<StockEntity>> call(String query) async {
    return await repository.searchScrips(query);
  }
}
