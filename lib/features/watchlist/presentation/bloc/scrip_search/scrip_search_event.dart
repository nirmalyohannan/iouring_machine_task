import 'package:equatable/equatable.dart';

abstract class ScripSearchEvent extends Equatable {
  const ScripSearchEvent();

  @override
  List<Object> get props => [];
}

class SearchQueryChanged extends ScripSearchEvent {
  final String query;

  const SearchQueryChanged(this.query);

  @override
  List<Object> get props => [query];
}
