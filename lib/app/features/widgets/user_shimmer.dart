import 'package:assignment/app/core/utils/constants.dart';
import 'package:flutter/material.dart';

/// Shimmer skeleton shown while the first page of users is loading.
/// Uses a manual animated shimmer without external dependencies.
class UserShimmer extends StatefulWidget {
  const UserShimmer({super.key});

  @override
  State<UserShimmer> createState() => _UserShimmerState();
}

class _UserShimmerState extends State<UserShimmer>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);

    _animation = Tween<double>(begin: 0.4, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return ListView.builder(
          itemCount: 8,
          padding: const EdgeInsets.symmetric(
              vertical: AppConstants.paddingSmall),
          itemBuilder: (context, index) {
            return Opacity(
              opacity: _animation.value,
              child: _ShimmerTile(),
            );
          },
        );
      },
    );
  }
}

class _ShimmerTile extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final Color shimmerColor = Colors.grey[300]!;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.paddingMedium,
        vertical: AppConstants.paddingSmall,
      ),
      child: Row(
        children: [
          // Avatar placeholder
          CircleAvatar(
            radius: AppConstants.avatarRadiusSmall,
            backgroundColor: shimmerColor,
          ),
          const SizedBox(width: AppConstants.paddingMedium),
          // Text placeholders
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 14,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: shimmerColor,
                    borderRadius: BorderRadius.circular(
                        AppConstants.borderRadiusSmall),
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  height: 12,
                  width: 180,
                  decoration: BoxDecoration(
                    color: shimmerColor,
                    borderRadius: BorderRadius.circular(
                        AppConstants.borderRadiusSmall),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
