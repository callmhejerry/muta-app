import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/features/forum/presentation/widgets/post_reactions_widget.dart';

class ForumPostWidget extends StatelessWidget {
  final ForumPostEntity post;
  const ForumPostWidget({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 11,
      children: [
        ClipOval(
          child: SizedBox(
            height: 30,
            width: 30,
            child: Image.asset(post.poster.imageUrl!, fit: BoxFit.cover),
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    post.poster.name,
                    style: AppText.smallText.copyWith(
                      color: AppColors.tertiaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (post.poster.isVerified) ...[
                    Gap(3),
                    Icon(
                      Icons.verified,
                      color: AppColors.tertiaryColor,
                      size: 13,
                    ),
                  ],

                  Gap(9),
                  Text(
                    DateFormat.jm().format(post.createdAt),
                    style: AppText.tinyText.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppColors.neutrals,
                    ),
                  ),
                ],
              ),
              Gap(8),
              if (post.textContent != null) ...[
                Text(
                  post.textContent!,
                  style: AppText.smallText.copyWith(color: Color(0xff1E293B)),
                ),
                Gap(8),
              ],
              if (post.images.isNotEmpty)
                ImageRowPreview(imageUrls: post.images),

              if (post.reactions.isNotEmpty) ...[
                Gap(8),
                PostReactions(reactions: post.reactions),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class ForumPosterEntity {
  String? imageUrl;
  String name;
  bool isVerified;

  ForumPosterEntity({
    required this.name,
    required this.imageUrl,
    required this.isVerified,
  });
}

class ForumPostEntity {
  ForumPosterEntity poster;
  List<ForumPostReactionEntity> reactions;
  String? textContent;
  List<String> images;
  String? video;
  DateTime createdAt;

  ForumPostEntity({
    required this.images,
    required this.poster,
    required this.reactions,
    required this.textContent,
    required this.video,
    required this.createdAt,
  });
}

class ForumPostReactionEntity {
  String reaction;
  int count;

  ForumPostReactionEntity({required this.count, required this.reaction});
}

class ImageRowPreview extends StatelessWidget {
  final List<String> imageUrls;

  const ImageRowPreview({super.key, required this.imageUrls});

  @override
  Widget build(BuildContext context) {
    final int total = imageUrls.length;
    final int displayCount = total == 1 ? 1 : (total > 3 ? 3 : total);
    final double spacing = 5.0;

    return LayoutBuilder(
      builder: (context, constraints) {
        double totalSpacing = spacing * (displayCount - 1);
        double itemWidth =
            total == 1
                ? constraints.maxWidth
                : (constraints.maxWidth - totalSpacing) / displayCount;

        return Row(
          children: List.generate(displayCount, (index) {
            final imageUrl = imageUrls[index];

            Widget image = ClipRRect(
              borderRadius: BorderRadius.circular(7),
              child: Image.asset(
                imageUrl,
                width: itemWidth,
                height: 167,
                fit: BoxFit.cover,
              ),
            );

            // Overlay for the last image if there are more than 3
            if (index == 2 && total > 3) {
              image = Stack(
                children: [
                  image,
                  Container(
                    width: itemWidth,
                    height: 167,
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.75),
                      borderRadius: BorderRadius.circular(7),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      '+${total - 3}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              );
            }

            return Padding(
              padding: EdgeInsets.only(
                right: index == displayCount - 1 ? 0 : spacing,
              ),
              child: image,
            );
          }),
        );
      },
    );
  }
}
