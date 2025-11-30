import 'package:equatable/equatable.dart';
import 'package:iouring_machine_task/features/watchlist/domain/entities/stock_entity.dart';

abstract class ScripSearchState extends Equatable {
  const ScripSearchState();

  @override
  List<Object> get props => [];
}

class ScripSearchInitial extends ScripSearchState {}

class ScripSearchLoading extends ScripSearchState {}

class ScripSearchLoaded extends ScripSearchState {
  final List<StockEntity> scrips;

  const ScripSearchLoaded(this.scrips);

  @override
  List<Object> get props => [scrips];
}

class ScripSearchError extends ScripSearchState {
  final String message;

  const ScripSearchError(this.message);

  @override
  List<Object> get props => [message];
}
