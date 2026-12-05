import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';

import '../../data/models/gift_overview_model.dart';

/// Gifts sent and received, with their status (#15).
class GiftHistoryScreen extends StatelessWidget {
  final GiftOverviewModel overview;
  const GiftHistoryScreen({super.key, required this.overview});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Gift history'),
          bottom: TabBar(
            labelColor: AppColors.primaryColor,
            indicatorColor: AppColors.primaryColor,
            tabs: [
              Tab(text: 'Sent (${overview.sent.length})'),
              Tab(text: 'Received (${overview.received.length})'),
            ],
          ),
        ),
        body: SafeArea(
          child: TabBarView(
            children: [
              _GiftList(items: overview.sent, sent: true),
              _GiftList(items: overview.received, sent: false),
            ],
          ),
        ),
      ),
    );
  }
}

class _GiftList extends StatelessWidget {
  final List<GiftItem> items;
  final bool sent;
  const _GiftList({required this.items, required this.sent});

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            sent ? "You haven't sent any gifts yet." : "No gifts received yet.",
            style: AppText.bodyBase,
            textAlign: TextAlign.center,
          ),
        ),
      );
    }
    final date = DateFormat('dd MMM yyyy');
    return ListView.separated(
      padding: const EdgeInsets.all(20),
      itemCount: items.length,
      separatorBuilder: (_, _) => const Gap(12),
      itemBuilder: (context, index) {
        final gift = items[index];
        final who = sent
            ? (gift.recipientName?.isNotEmpty == true
                  ? gift.recipientName!
                  : gift.recipientEmail ?? 'Friend')
            : (gift.senderName?.isNotEmpty == true
                  ? gift.senderName!
                  : 'A friend');
        return Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xffE5E7EB)),
          ),
          child: Row(
            children: [
              const Icon(Icons.card_giftcard, color: AppColors.accent),
              const Gap(12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      sent ? 'To $who' : 'From $who',
                      style: AppText.bodyBase.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      [
                        if (gift.duration != null)
                          gift.duration == 'yearly' ? 'Yearly' : 'Monthly',
                        if (gift.createdAt != null)
                          date.format(gift.createdAt!.toLocal()),
                        if (!sent || gift.status == 'pending') gift.code,
                      ].join(' · '),
                      style: AppText.tinyText.copyWith(
                        color: AppColors.neutrals,
                      ),
                    ),
                  ],
                ),
              ),
              _StatusChip(status: gift.status),
            ],
          ),
        );
      },
    );
  }
}

class _StatusChip extends StatelessWidget {
  final String status;
  const _StatusChip({required this.status});

  @override
  Widget build(BuildContext context) {
    final (label, color) = switch (status) {
      'redeemed' => ('Used', const Color(0xff00C49A)),
      'expired' => ('Expired', const Color(0xff9CA3AF)),
      'refunded' => ('Refunded', const Color(0xff2979FF)),
      _ => ('Not used yet', const Color(0xffFFA726)),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: .12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: AppText.tinyText.copyWith(
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
