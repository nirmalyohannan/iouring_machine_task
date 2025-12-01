import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iouring_machine_task/features/watchlist/data/datasources/watchlist_mock_data_source.dart';
import 'package:iouring_machine_task/features/watchlist/data/repositories/watchlist_repository_impl.dart';
import 'package:iouring_machine_task/features/watchlist/domain/usecases/get_watchlist_data.dart';
import 'package:iouring_machine_task/features/watchlist/presentation/bloc/watchlist/watchlist_bloc.dart';
import 'package:iouring_machine_task/features/watchlist/presentation/bloc/watchlist/watchlist_event.dart';
import 'package:iouring_machine_task/features/watchlist/presentation/bloc/watchlist/watchlist_state.dart';
import 'package:iouring_machine_task/features/watchlist/presentation/widgets/animate_list_item.dart';
import 'package:iouring_machine_task/features/watchlist/presentation/widgets/stock_list_item.dart';
import 'package:iouring_machine_task/features/watchlist/presentation/widgets/watchlist_shimmer.dart';

class WatchListGroupTab extends StatelessWidget {
  final String watchlistName;
  const WatchListGroupTab({super.key, required this.watchlistName});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => WatchlistBloc(
        getWatchlistData: GetWatchlistData(
          WatchlistRepositoryImpl(dataSource: WatchlistMockDataSource()),
        ),
      )..add(LoadWatchlistData(watchlistName)),
      child: BlocConsumer<WatchlistBloc, WatchlistState>(
        listener: (context, state) {
          if (state is WatchlistError) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text("Something went wrong!")));
          }
        },
        builder: (context, state) {
          if (state is WatchlistLoading || state is WatchlistInitial) {
            return const WatchlistShimmer();
          }
          if (state is WatchlistError) {
            return Center(child: Text(state.message));
          }
          if (state is WatchlistLoaded) {
            if (state.stocks.isEmpty) {
              return const Center(child: Text('No items'));
            }

            return ListView.separated(
              itemCount: state.stocks.length,
              separatorBuilder: (context, index) => const Divider(height: 1),
              itemBuilder: (context, index) {
                return AnimateListItem(
                  index: index,
                  child: StockListItem(stock: state.stocks[index]),
                );
              },
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
