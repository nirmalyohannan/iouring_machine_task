import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iouring_machine_task/features/watchlist/domain/usecases/get_watchlist_data.dart';
import 'package:iouring_machine_task/features/watchlist/presentation/bloc/watchlist/watchlist_event.dart';
import 'package:iouring_machine_task/features/watchlist/presentation/bloc/watchlist/watchlist_state.dart';

class WatchlistBloc extends Bloc<WatchlistEvent, WatchlistState> {
  final GetWatchlistData getWatchlistData;

  WatchlistBloc({required this.getWatchlistData}) : super(WatchlistInitial()) {
    on<LoadWatchlistData>(_onLoadWatchlistData);
  }

  Future<void> _onLoadWatchlistData(
    LoadWatchlistData event,
    Emitter<WatchlistState> emit,
  ) async {
    emit(WatchlistLoading());
    try {
      final stocks = await getWatchlistData(event.watchlistName);
      emit(WatchlistLoaded(stocks));
    } catch (e) {
      emit(WatchlistError(e.toString()));
    }
  }
}
