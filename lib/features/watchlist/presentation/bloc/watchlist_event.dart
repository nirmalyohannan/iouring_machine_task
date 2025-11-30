import 'package:equatable/equatable.dart';

abstract class WatchlistEvent extends Equatable {
  const WatchlistEvent();

  @override
  List<Object> get props => [];
}

class LoadWatchlistData extends WatchlistEvent {}

class SearchWatchlistData extends WatchlistEvent {
  final String query;
  const SearchWatchlistData({required this.query});
}
