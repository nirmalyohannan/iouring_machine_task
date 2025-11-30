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
      ),
      child: const _WatchlistView(),
    );
  }
}

class _WatchlistView extends StatefulWidget {
  const _WatchlistView();

  @override
  State<_WatchlistView> createState() => _WatchlistViewState();
}

class _WatchlistViewState extends State<_WatchlistView>
    with TickerProviderStateMixin {
  late TabController _tabController;
  final List<String> _watchlistNames = const [
    'Watchlist 1',
    'Tata Stocks',
    'Watchlist 3',
    'NIFTY',
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _watchlistNames.length, vsync: this);
    context.read<WatchlistBloc>().add(LoadWatchlistData(_watchlistNames[0]));
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
        bottom: WatchListTabBar(
          controller: _tabController,
          tabs: _watchlistNames,
          onTap: (index) => context.read<WatchlistBloc>().add(
            LoadWatchlistData(_watchlistNames[index]),
          ),
        ),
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
                    // Disable scrolling
                    // Scrolling listener working delayed providing wrong offset value, current index, isIndexChanging bool etc..
                    // Resulting in Late WatchList Updation (Bad UX)
                    physics: const NeverScrollableScrollPhysics(),
                    controller: _tabController,
                    children: _watchlistNames.map((name) {
                      return WatchListGroupTab(stocks: state.stocks);
                    }).toList(),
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
    );
  }
}
