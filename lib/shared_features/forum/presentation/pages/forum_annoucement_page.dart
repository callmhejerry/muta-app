import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:muta_app/shared_features/forum/presentation/widgets/forum_post_widget.dart';
import 'package:muta_app/shared_features/forum/presentation/widgets/forum_time_header.dart';

class ForumAnnoucementPage extends StatelessWidget {
  const ForumAnnoucementPage({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      key: PageStorageKey<String>('Annoucements'),
      slivers: [
        SliverGap(17),
        SliverOverlapInjector(
          handle: NestedScrollView.sliverOverlapAbsorberHandleFor(context),
        ),
        SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          sliver: SliverList.separated(
            itemBuilder: (context, index) {
              if (index % 2 == 0) {
                return ForumTimeHeader(
                  isNew: false,
                  date: DateFormat('MMMM d, yyyy').format(DateTime.now()),
                );
              }
              return ForumPostWidget(
                post: ForumPostEntity(
                  createdAt: DateTime.now(),
                  images: [
                    'assets/images/dead-lift.jpg',
                    'assets/images/yoga-woman.jpg',
                    'assets/images/dead-lift.jpg',
                    'assets/images/dead-lift.jpg',
                    'assets/images/dead-lift.jpg',
                  ],
                  poster: ForumPosterEntity(
                    name: 'Jerressy',
                    imageUrl: 'assets/images/dead-lift.jpg',
                    isVerified: true,
                  ),
                  reactions: [
                    ForumPostReactionEntity(count: 983, reaction: '😂'),
                    ForumPostReactionEntity(count: 9, reaction: '❤️'),
                    ForumPostReactionEntity(count: 983, reaction: '🔥'),
                    ForumPostReactionEntity(count: 983, reaction: '😩'),
                    ForumPostReactionEntity(count: 83, reaction: '😍'),
                    ForumPostReactionEntity(count: 93, reaction: '🫡'),
                    ForumPostReactionEntity(count: 983, reaction: '🥳'),
                  ],
                  textContent:
                      'Hey everyone! Just a quick reminder to keep the discussions respectful and on-topic. We’re here to support each other on our fitness journeys 💪. Let’s stay positive and keep crushing it!',
                  video: null,
                ),
              );
            },
            separatorBuilder: (context, index) => Gap(10),
            itemCount: 10,
          ),
        ),
      ],
    );
  }
}
