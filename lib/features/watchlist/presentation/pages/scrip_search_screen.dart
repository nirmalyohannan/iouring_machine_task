import 'package:flutter/material.dart';
import 'package:iouring_machine_task/features/watchlist/presentation/widgets/scrip_search_bar.dart';

class SearchScripScreen extends StatelessWidget {
  const SearchScripScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(100),
        child: SafeArea(
          child: Row(
            children: [
              IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.arrow_back),
              ),
              Expanded(child: const ScripSearchBar()),
            ],
          ),
        ),
      ),
      body: const Center(child: Text('Search Scrip')),
    );
  }
}
