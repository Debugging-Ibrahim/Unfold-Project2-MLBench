import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../../utils/constants/colors.dart';

/// UShimmerEffect: Base dark-mode shimmer building block using Unfold surface colors.
class UShimmerEffect extends StatelessWidget {
  const UShimmerEffect({
    super.key,
    required this.width,
    required this.height,
    this.radius = 12.0,
    this.color,
  });

  final double width;
  final double height;
  final double radius;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: color ?? UColors.surface, // #222D49
      highlightColor: UColors.surfaceElevated, // #2C395B
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: color ?? UColors.surface,
          borderRadius: BorderRadius.circular(radius),
        ),
      ),
    );
  }
}

/// UPostCardSkeleton: Shimmer placeholder matching the UPostCard layout.
class UPostCardSkeleton extends StatelessWidget {
  const UPostCardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20.0),
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: UColors.surface.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(24.0),
        border: Border.all(
          color: UColors.softWhite.withValues(alpha: 0.05),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header: Avatar + Author Info
          const Row(
            children: [
              UShimmerEffect(width: 44, height: 44, radius: 22),
              SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  UShimmerEffect(width: 120, height: 14, radius: 6),
                  SizedBox(height: 6),
                  UShimmerEffect(width: 80, height: 11, radius: 5),
                ],
              ),
            ],
          ),

          const SizedBox(height: 14.0),

          // Main Media Box
          const UShimmerEffect(width: double.infinity, height: 260, radius: 20),

          const SizedBox(height: 14.0),

          // Caption lines
          const UShimmerEffect(width: double.infinity, height: 12, radius: 6),
          const SizedBox(height: 6),
          const UShimmerEffect(width: 180, height: 12, radius: 6),

          const SizedBox(height: 14.0),

          // Footer Action Pills
          const Row(
            children: [
              UShimmerEffect(width: 65, height: 28, radius: 14),
              SizedBox(width: 10),
              UShimmerEffect(width: 65, height: 28, radius: 14),
              Spacer(),
              UShimmerEffect(width: 32, height: 32, radius: 16),
            ],
          ),
        ],
      ),
    );
  }
}

/// UProfileSkeleton: Shimmer placeholder matching Profile header, stats & grid.
class UProfileSkeleton extends StatelessWidget {
  const UProfileSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Column(
        children: [
          const SizedBox(height: 16),
          // Large Avatar
          const Center(child: UShimmerEffect(width: 90, height: 90, radius: 45)),
          const SizedBox(height: 16),
          // Name & Handle
          const UShimmerEffect(width: 160, height: 20, radius: 8),
          const SizedBox(height: 8),
          const UShimmerEffect(width: 100, height: 14, radius: 6),
          const SizedBox(height: 24),
          // Stats Row (Posts, Followers, Following)
          Container(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
            decoration: BoxDecoration(
              color: UColors.surface,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                UShimmerEffect(width: 50, height: 30, radius: 8),
                UShimmerEffect(width: 50, height: 30, radius: 8),
                UShimmerEffect(width: 50, height: 30, radius: 8),
              ],
            ),
          ),
          const SizedBox(height: 24),
          // Grid 3x3 Skeletons
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 8.0,
              mainAxisSpacing: 8.0,
              childAspectRatio: 1.0,
            ),
            itemCount: 6,
            itemBuilder: (_, __) => const UShimmerEffect(width: double.infinity, height: double.infinity, radius: 14),
          ),
        ],
      ),
    );
  }
}

/// UGridSkeleton: Shimmer masonry placeholder for Explore grid.
class UGridSkeleton extends StatelessWidget {
  const UGridSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12.0,
        mainAxisSpacing: 12.0,
        childAspectRatio: 0.8,
      ),
      itemCount: 6,
      itemBuilder: (_, index) {
        return UShimmerEffect(
          width: double.infinity,
          height: index % 2 == 0 ? 220 : 180,
          radius: 18,
        );
      },
    );
  }
}
