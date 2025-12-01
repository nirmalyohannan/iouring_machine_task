import 'package:flutter/material.dart';
import 'package:iouring_machine_task/features/watchlist/presentation/widgets/watch_list_tab_bar.dart';

class WatchlistAppBar extends StatelessWidget implements PreferredSizeWidget {
  const WatchlistAppBar({super.key, required this.watchlistNames});

  final List<String> watchlistNames;

  @override
  Size get preferredSize => const Size.fromHeight(50);

  @override
  Widget build(BuildContext context) {
    return AppBar(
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
      bottom: WatchListTabBar(tabs: watchlistNames),
    );
  }
}
