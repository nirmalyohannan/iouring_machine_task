import 'package:flutter/material.dart';

class WatchListTabBar extends StatelessWidget implements PreferredSizeWidget {
  final TabController controller;
  final List<String> tabs;
  final ValueChanged<int>? onTap;

  const WatchListTabBar(
      {super.key, required this.controller, required this.tabs, this.onTap});

  @override
  Size get preferredSize => const Size.fromHeight(50);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TabBar(
            controller: controller,
            isScrollable: true,
            labelColor: const Color(0xFF00BFA5),
            unselectedLabelColor: Colors.grey,
            indicatorColor: const Color(0xFF00BFA5),
            indicatorWeight: 3,
            labelStyle: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
            tabs: tabs.map((name) => Tab(text: name)).toList(),
            onTap: onTap,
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
