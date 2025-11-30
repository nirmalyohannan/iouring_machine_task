import 'package:bloc/bloc.dart';
import 'package:iouring_machine_task/features/watchlist/domain/usecases/search_scrips.dart';
import 'scrip_search_event.dart';
import 'scrip_search_state.dart';

export 'scrip_search_event.dart';
export 'scrip_search_state.dart';

class ScripSearchBloc extends Bloc<ScripSearchEvent, ScripSearchState> {
  final SearchScrips searchScrips;

  ScripSearchBloc({required this.searchScrips}) : super(ScripSearchInitial()) {
    on<SearchQueryChanged>(_onSearchQueryChanged);
  }

  Future<void> _onSearchQueryChanged(
    SearchQueryChanged event,
    Emitter<ScripSearchState> emit,
  ) async {
    if (event.query.isEmpty) {
      emit(ScripSearchInitial());
      return;
    }

    emit(ScripSearchLoading());
    try {
      final results = await searchScrips(event.query);
      emit(ScripSearchLoaded(results));
    } catch (e) {
      emit(ScripSearchError(e.toString()));
    }
  }
}
