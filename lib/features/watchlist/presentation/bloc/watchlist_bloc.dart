import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iouring_machine_task/features/watchlist/domain/entities/stock_entity.dart';
import 'package:iouring_machine_task/features/watchlist/domain/usecases/get_watchlist_data.dart';
import 'package:iouring_machine_task/features/watchlist/presentation/bloc/watchlist_event.dart';
import 'package:iouring_machine_task/features/watchlist/presentation/bloc/watchlist_state.dart';

class WatchlistBloc extends Bloc<WatchlistEvent, WatchlistState> {
  final GetWatchlistData getWatchlistData;
  List<StockEntity> _allStocks = [];

  WatchlistBloc({required this.getWatchlistData}) : super(WatchlistInitial()) {
    on<LoadWatchlistData>(_onLoadWatchlistData);
    on<SearchWatchlistData>(_onSearchWatchlistData);
  }

  Future<void> _onLoadWatchlistData(
    LoadWatchlistData event,
    Emitter<WatchlistState> emit,
  ) async {
    emit(WatchlistLoading());
    try {
      final stocks = await getWatchlistData();
      _allStocks = stocks;
      emit(WatchlistLoaded(stocks));
    } catch (e) {
      emit(WatchlistError(e.toString()));
    }
  }

  Future<void> _onSearchWatchlistData(
    SearchWatchlistData event,
    Emitter<WatchlistState> emit,
  ) async {
    try {
      if (state is WatchlistLoading) {
        return;
      }
      var query = event.query.toLowerCase();
      final filteredStocks = _allStocks
          .where(
            (stock) =>
                stock.symbol.toLowerCase().contains(query) ||
                stock.exchange.toLowerCase().contains(query),
          )
          .toList();
      emit(WatchlistLoaded(filteredStocks));
    } catch (e) {
      emit(WatchlistError(e.toString()));
    }
  }
}
