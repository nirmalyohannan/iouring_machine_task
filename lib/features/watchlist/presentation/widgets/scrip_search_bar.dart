import 'package:flutter/material.dart';
import 'package:iouring_machine_task/features/watchlist/presentation/pages/scrip_search_screen.dart';

class ScripSearchBar extends StatelessWidget {
  final bool isReadOnly;
  final ValueChanged<String>? onChanged;
  final bool autoFocus;

  const ScripSearchBar({
    super.key,
    this.isReadOnly = false,
    this.onChanged,
    this.autoFocus = false,
  });

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: 'scrip_search_bar',
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Container(
          height: 48,
          decoration: BoxDecoration(
            color: const Color(0xFFF5F5F5), // Light grey background
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: Material(
            color: Colors.transparent,
            child: TextField(
              autofocus: autoFocus,
              readOnly: isReadOnly,
              onTap: isReadOnly
                  ? () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SearchScripScreen(),
                        ),
                      );
                    }
                  : null,
              onChanged: onChanged,
              decoration: InputDecoration(
                hintText: 'Search and Add Scripts',
                hintStyle: const TextStyle(color: Colors.grey, fontSize: 16),
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 10),
                suffixIcon: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 1,
                      height: 24,
                      color: Colors.grey.shade300,
                    ),
                    IconButton(
                      icon: const Icon(
                        Icons.grid_view,
                        color: Color(0xFF00BFA5),
                      ),
                      onPressed: () {},
                    ),
                    IconButton(
                      icon: const Icon(Icons.tune, color: Color(0xFF00BFA5)),
                      onPressed: () {},
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
