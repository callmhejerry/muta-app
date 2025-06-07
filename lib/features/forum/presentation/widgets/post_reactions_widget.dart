import 'package:flutter/material.dart';
import 'package:muta_app/features/forum/presentation/widgets/forum_post_widget.dart';

class PostReactions extends StatelessWidget {
  const PostReactions({super.key, required this.reactions});

  final List<ForumPostReactionEntity> reactions;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      // runAlignment: WrapAlignment.spaceBetween,
      spacing: 10,
      runSpacing: 10,
      children:
          reactions
              .map(
                (rx) => Container(
                  height: 27.25,
                  width: 53.77,
                  padding: EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    border: Border.all(width: 0.74, color: Color(0xffCDCDCD)),
                    color: Color(0xffF7F7F7),
                    borderRadius: BorderRadius.circular(3.68),
                  ),
                  child: Row(
                    spacing: 3,
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        rx.reaction,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Flexible(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            rx.count.toString(),
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              )
              .toList(),
    );
  }
}
