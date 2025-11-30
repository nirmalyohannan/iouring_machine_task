import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iouring_machine_task/features/watchlist/data/datasources/watchlist_mock_data_source.dart';
import 'package:iouring_machine_task/features/watchlist/data/repositories/watchlist_repository_impl.dart';
import 'package:iouring_machine_task/features/watchlist/domain/usecases/get_watchlist_data.dart';
import 'package:iouring_machine_task/features/watchlist/presentation/bloc/watchlist/watchlist_bloc.dart';
import 'package:iouring_machine_task/features/watchlist/presentation/bloc/watchlist/watchlist_event.dart';
import 'package:iouring_machine_task/features/watchlist/presentation/bloc/watchlist/watchlist_state.dart';
import 'package:iouring_machine_task/features/watchlist/presentation/widgets/watch_list_group_tab.dart';
import 'package:iouring_machine_task/features/watchlist/presentation/widgets/scrip_search_bar.dart';
import 'package:iouring_machine_task/features/watchlist/presentation/widgets/watch_list_tab_bar.dart';
import 'package:iouring_machine_task/features/watchlist/presentation/widgets/watchlist_shimmer.dart';

class WatchlistScreen extends StatelessWidget {
  const WatchlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => WatchlistBloc(
        getWatchlistData: GetWatchlistData(
          WatchlistRepositoryImpl(dataSource: WatchlistMockDataSource()),
        ),
      )..add(LoadWatchlistData()),
      child: DefaultTabController(
        length: 4,
        child: Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 0,
            title: const Text(
              'Watchlist',
              style: TextStyle(
                color: Colors.black87,
                fontSize: 28,
                fontWeight: FontWeight.w500,
              ),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.push_pin_outlined, color: Colors.grey),
                onPressed: () {},
              ),
            ],
            bottom: WatchListTabBar(),
          ),
          body: Column(
            children: [
              ScripSearchBar(isReadOnly: true),
              Expanded(
                child: BlocBuilder<WatchlistBloc, WatchlistState>(
                  builder: (context, state) {
                    if (state is WatchlistLoading) {
                      return const WatchlistShimmer();
                    } else if (state is WatchlistLoaded) {
                      return TabBarView(
                        children: [
                          WatchListGroupTab(stocks: state.stocks),
                          WatchListGroupTab(stocks: []),
                          WatchListGroupTab(stocks: []),
                          WatchListGroupTab(stocks: []),
                        ],
                      );
                    } else if (state is WatchlistError) {
                      return Center(child: Text(state.message));
                    }
                    return const SizedBox.shrink();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
