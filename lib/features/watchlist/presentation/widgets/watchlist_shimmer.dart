import 'package:flutter/material.dart';
import 'package:shimmer_animation/shimmer_animation.dart';

class WatchlistShimmer extends StatelessWidget {
  const WatchlistShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: 10, // Show 10 shimmer items
      separatorBuilder: (context, index) => const Divider(height: 1),
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
          child: Shimmer(
            duration: const Duration(seconds: 2), // Default duration
            interval: const Duration(seconds: 0), // Default interval
            color: Colors.grey, // Default color
            colorOpacity: 0.3, // Default opacity
            enabled: true, // Default enabled
            direction: const ShimmerDirection.fromLTRB(), // Default direction
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Left Side
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Symbol placeholder
                    Container(width: 80, height: 16, color: Colors.grey[300]),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        // Exchange placeholder
                        Container(
                          width: 40,
                          height: 12,
                          color: Colors.grey[300],
                        ),
                        const SizedBox(width: 8),
                        // Bid/Ask placeholder
                        Container(
                          width: 100,
                          height: 12,
                          color: Colors.grey[300],
                        ),
                      ],
                    ),
                  ],
                ),
                // Right Side
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Row(
                      children: [
                        // Icon placeholder
                        Container(
                          width: 24,
                          height: 24,
                          color: Colors.grey[300],
                        ),
                        const SizedBox(width: 4),
                        // Price placeholder
                        Container(
                          width: 60,
                          height: 16,
                          color: Colors.grey[300],
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    // Change placeholder
                    Container(width: 80, height: 12, color: Colors.grey[300]),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
