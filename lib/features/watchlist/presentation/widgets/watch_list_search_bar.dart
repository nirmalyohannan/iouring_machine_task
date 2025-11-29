import 'package:flutter/material.dart';

class WatchListSearchBar extends StatelessWidget {
  const WatchListSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          color: const Color(0xFFF5F5F5), // Light grey background
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Row(
          children: [
            const SizedBox(width: 12),
            const Icon(Icons.search, color: Colors.grey),
            const SizedBox(width: 12),
            const Expanded(
              child: Text(
                'Search and Add Scripts',
                style: TextStyle(color: Colors.grey, fontSize: 16),
              ),
            ),
            Container(width: 1, height: 24, color: Colors.grey.shade300),
            IconButton(
              icon: const Icon(Icons.grid_view, color: Color(0xFF00BFA5)),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.tune, color: Color(0xFF00BFA5)),
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}
