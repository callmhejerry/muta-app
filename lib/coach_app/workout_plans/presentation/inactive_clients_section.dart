import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/locator.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:muta_app/coach_app/home/blocs/coach_bottom_navigation_bloc/coach_navigation_bloc.dart';

import '../data/coach_plan_models.dart';
import '../data/coach_plans_repository.dart';
import 'coach_workout_plans_screen.dart';

/// Coach home: shortcut to the plan builder (#2) and clients who have not
/// recorded any activity for a while (#3). Push alerts for the same list are
/// sent daily by the backend (lib/cron/inactiveClientAlerts.js).
class CoachToolsSection extends StatefulWidget {
  const CoachToolsSection({super.key});

  @override
  State<CoachToolsSection> createState() => _CoachToolsSectionState();
}

class _CoachToolsSectionState extends State<CoachToolsSection> {
  final Future<List<InactiveClient>> _inactive = CoachPlansRepository(
    appClient: sl(),
  ).inactiveClients(days: 3);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: () => openCoachWorkoutPlans(context),
            borderRadius: BorderRadius.circular(12),
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.primaryColor10,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(Icons.fitness_center, color: AppColors.primaryColor),
                  const Gap(12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Workout plans',
                          style: AppText.bodyBase.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          'Create and edit personalised plans for your clients',
                          style: AppText.tinyText.copyWith(
                            color: AppColors.neutrals,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right),
                ],
              ),
            ),
          ),
          const Gap(16),
          FutureBuilder<List<InactiveClient>>(
            future: _inactive,
            builder: (context, snapshot) {
              final clients = snapshot.data ?? [];
              if (clients.isEmpty) return const SizedBox.shrink();
              return Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xffFFF7F3),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xffFFE1D7)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.notifications_active_outlined,
                          color: AppColors.accent,
                          size: 18,
                        ),
                        const Gap(6),
                        Expanded(
                          child: Text(
                            '${clients.length} client(s) need a check-in',
                            style: AppText.smallText.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const Gap(8),
                    ...clients.take(5).map(
                      (c) => ListTile(
                        contentPadding: EdgeInsets.zero,
                        dense: true,
                        leading: CircleAvatar(
                          radius: 16,
                          backgroundColor: AppColors.primaryColor10,
                          backgroundImage: c.client.image != null
                              ? CachedNetworkImageProvider(c.client.image!)
                              : null,
                          child: c.client.image == null
                              ? const Icon(Icons.person, size: 16)
                              : null,
                        ),
                        title: Text(c.client.name),
                        subtitle: Text(
                          c.daysInactive == null
                              ? 'No activity recorded yet'
                              : 'No activity for ${c.daysInactive} day(s)',
                        ),
                        trailing: TextButton(
                          onPressed: () => context
                              .read<CoachNavigationBloc>()
                              .onTap(context: context, index: 1),
                          child: const Text('Message'),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          const Gap(16),
        ],
      ),
    );
  }
}
