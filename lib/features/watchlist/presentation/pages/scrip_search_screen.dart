import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iouring_machine_task/features/watchlist/data/datasources/scrip_data_source.dart';
import 'package:iouring_machine_task/features/watchlist/data/repositories/scrip_repository_impl.dart';
import 'package:iouring_machine_task/features/watchlist/domain/usecases/search_scrips.dart';
import 'package:iouring_machine_task/features/watchlist/presentation/bloc/scrip_search/scrip_search_bloc.dart';
import 'package:iouring_machine_task/features/watchlist/presentation/widgets/scrip_search_bar.dart';

class SearchScripScreen extends StatelessWidget {
  const SearchScripScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ScripSearchBloc(
        searchScrips: SearchScrips(ScripRepositoryImpl(ScripDataSourceImpl())),
      ),
      child: const _SearchScripView(),
    );
  }
}

class _SearchScripView extends StatelessWidget {
  const _SearchScripView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(80),
        child: SafeArea(
          child: Row(
            children: [
              IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.arrow_back),
              ),
              Expanded(
                child: ScripSearchBar(
                  autoFocus: true,
                  onChanged: (query) {
                    context.read<ScripSearchBloc>().add(
                      SearchQueryChanged(query),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      body: BlocBuilder<ScripSearchBloc, ScripSearchState>(
        builder: (context, state) {
          if (state is ScripSearchLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ScripSearchLoaded) {
            if (state.scrips.isEmpty) {
              return const Center(child: Text('No results found'));
            }
            return ListView.separated(
              itemCount: state.scrips.length,
              separatorBuilder: (context, index) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final scrip = state.scrips[index];
                return ListTile(
                  title: Text(scrip.symbol),
                  subtitle: Text(scrip.exchange),
                  trailing: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        scrip.price.toStringAsFixed(2),
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      Text(
                        '${scrip.change > 0 ? '+' : ''}${scrip.change.toStringAsFixed(2)} (${scrip.changePercent.toStringAsFixed(2)}%)',
                        style: TextStyle(
                          color: scrip.change >= 0 ? Colors.green : Colors.red,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  onTap: () {
                    // Handle scrip selection if needed
                  },
                );
              },
            );
          } else if (state is ScripSearchError) {
            return Center(child: Text('Error: ${state.message}'));
          }
          return const Center(child: Text('Search for scrips to add'));
        },
      ),
    );
  }
}
