import 'package:equatable/equatable.dart';

abstract class WatchlistEvent extends Equatable {
  const WatchlistEvent();

  @override
  List<Object> get props => [];
}

class LoadWatchlistData extends WatchlistEvent {
  final String watchlistName;

  const LoadWatchlistData(this.watchlistName);

  @override
  List<Object> get props => [watchlistName];
}
