import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iouring_machine_task/features/watchlist/presentation/bloc/scrip_search/scrip_search_bloc.dart';
import 'package:iouring_machine_task/features/watchlist/presentation/widgets/scrip_search_bar.dart';

class SearchScripAppBar extends StatelessWidget implements PreferredSizeWidget {
  const SearchScripAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(80);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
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
                context.read<ScripSearchBloc>().add(SearchQueryChanged(query));
              },
            ),
          ),
        ],
      ),
    );
  }
}
