import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

Future<bool?> showConfirmSubscriptionCancellationModal({
  required BuildContext context,
}) async {
  return showModalBottomSheet<bool>(
    context: context,
    builder: (context) {
      return Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(45),
            topRight: Radius.circular(45),
          ),
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  padding: EdgeInsets.zero,
                  onPressed: () {
                    context.pop(false);
                  },
                  icon: Icon(Icons.arrow_back),
                ),
                IconButton(
                  padding: EdgeInsets.zero,
                  onPressed: () {
                    context.pop(false);
                  },
                  icon: Icon(Icons.close),
                ),
              ],
            ),
            Gap(10),
          ],
        ),
      );
    },
    isScrollControlled: true,
    constraints: BoxConstraints(maxHeight: MediaQuery.heightOf(context) * .7),
  );
}
