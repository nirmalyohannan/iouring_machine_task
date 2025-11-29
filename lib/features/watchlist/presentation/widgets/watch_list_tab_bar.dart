import 'package:flutter/material.dart';

class WatchListTabBar extends StatelessWidget implements PreferredSizeWidget {
  const WatchListTabBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(50);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TabBar(
            isScrollable: true,
            labelColor: const Color(0xFF00BFA5),
            unselectedLabelColor: Colors.grey,
            indicatorColor: const Color(0xFF00BFA5),
            indicatorWeight: 3,
            labelStyle: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
            tabs: const [
              Tab(text: 'Watchlist 1'),
              Tab(text: 'Watchlist 🤖'),
              Tab(text: 'Watchlist 3'),
              Tab(text: 'NIFTY'),
            ],
          ),
        ),
        IconButton(
          icon: const Icon(Icons.tune, color: Color(0xFF00BFA5)),
          onPressed: () {},
        ),
      ],
    );
  }
}
