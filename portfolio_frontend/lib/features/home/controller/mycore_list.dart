import 'package:flutter/material.dart';
import 'package:portfolio/api/core/api_image.dart';
import 'package:portfolio/api/model/my_core.dart';
import 'package:portfolio/shared/style/style.dart';
import 'package:portfolio/shared/theme/colors.dart';

class MyCoreList extends StatelessWidget {
  const MyCoreList({super.key, required this.mycore});

  final List<MyCore> mycore;

  @override
  Widget build(BuildContext context) {
    if (mycore.isEmpty) return const SizedBox.shrink();

    return SizedBox(
      height: 80,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: mycore.length,
        itemBuilder: (context, index) {
          final item = mycore[index];
          return Container(
            width: 140,
            margin: const EdgeInsets.only(right: 8),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.cardColor,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.borderColor),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image(
                  image: ApiImage.imageProviderFor(
                    item.image,
                    fallbackAsset: 'assets/icons/backend.png',
                  ),
                  width: 24,
                  height: 24,
                  errorBuilder: (context, error, stackTrace) {
                    return Image.asset(
                      'assets/icons/backend.png',
                      width: 24,
                      height: 24,
                    );
                  },
                ),
                const SizedBox(height: 4),
                Text(
                  item.name,
                  style: AppStyle.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}