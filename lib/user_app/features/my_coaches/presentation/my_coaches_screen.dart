import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/locator.dart';
import 'package:muta_app/shared_features/chats/presentation/routes/user_chat_routes.dart';
import 'package:muta_app/user_app/features/subscription/presentation/routes/subscription_route.dart';

import '../bloc/my_coaches_cubit.dart';
import '../bloc/pick_coach_cubit.dart';
import '../data/my_coach_model.dart';
import '../data/my_coaches_repository.dart';

/// Opens the Premium user's "My Coaches" page (#10).
/// Kept as a plain Navigator push so no route code generation is needed.
Future<void> openMyCoaches(BuildContext context) {
  return Navigator.of(context).push(
    MaterialPageRoute(
      builder: (_) => BlocProvider(
        create: (_) =>
            MyCoachesCubit(repository: MyCoachesRepository(appClient: sl()))
              ..load(),
        child: const MyCoachesScreen(),
      ),
    ),
  );
}

/// Lists the coaches a Premium user is subscribed to. Tapping a coach opens
/// that coach's page (chat, profile). Coach access no longer depends on the
/// Forum (#10), and users can subscribe to more than one coach (#11).
class MyCoachesScreen extends StatelessWidget {
  const MyCoachesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Coaches')),
      body: SafeArea(
        child: BlocBuilder<MyCoachesCubit, MyCoachesState>(
          builder: (context, state) {
            final cubit = context.read<MyCoachesCubit>();

            if (state.status == StateStatus.loading && state.result == null) {
              return const Center(
                child: CircularProgressIndicator(color: AppColors.primaryColor),
              );
            }

            if (state.status == StateStatus.error && state.result == null) {
              return _Message(
                text: state.errorMessage ?? 'Something went wrong',
                actionLabel: 'Try again',
                onAction: cubit.load,
              );
            }

            final result = state.result;
            if (result == null || !result.isPremium) {
              return _Message(
                text:
                    'Coaches are part of MutaFit Premium. Subscribe to work one-on-one with certified coaches.',
                actionLabel: 'Go Premium',
                onAction: () => const SubscriptionRoute().push(context),
              );
            }

            return RefreshIndicator(
              onRefresh: cubit.load,
              child: ListView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                children: [
                  Text(
                    'You are subscribed to ${result.coaches.length} of ${result.maxCoaches} coaches.',
                    style: AppText.smallText.copyWith(
                      color: AppColors.neutrals,
                    ),
                  ),
                  const Gap(16),
                  if (result.coaches.isEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 24),
                      child: Text(
                        "You haven't picked a coach yet. Add one to start chatting.",
                        textAlign: TextAlign.center,
                        style: AppText.bodyBase,
                      ),
                    ),
                  ...result.coaches.map(
                    (coach) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _CoachTile(
                        coach: coach,
                        onTap: () => _openCoachPage(context, coach),
                      ),
                    ),
                  ),
                  const Gap(8),
                  if (result.canAddMore)
                    AppSecondaryButton(
                      color: AppColors.primaryColor,
                      showLoading: state.isMutating,
                      onTap: () => _addCoach(context),
                      child: Text(
                        result.coaches.isEmpty
                            ? 'Choose a coach'
                            : 'Add another coach',
                        style: AppText.secButtonText.copyWith(
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Future<void> _openCoachPage(BuildContext context, MyCoachModel coach) {
    final cubit = context.read<MyCoachesCubit>();
    return Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => BlocProvider.value(
          value: cubit,
          child: MyCoachPageScreen(coach: coach),
        ),
      ),
    );
  }

  Future<void> _addCoach(BuildContext context) async {
    final cubit = context.read<MyCoachesCubit>();
    final existing = cubit.state.coaches.map((c) => c.id).toSet();
    final picked = await Navigator.of(context).push<MyCoachModel>(
      MaterialPageRoute(
        builder: (_) => BlocProvider(
          create: (_) =>
              PickCoachCubit(cubit.repository.getVerifiedCoaches, existing)
                ..load(),
          child: const _PickCoachScreen(),
        ),
      ),
    );
    if (picked == null || !context.mounted) return;
    try {
      await cubit.addCoach(picked.id);
      showSuccessMessage('${picked.fullName} added to your coaches');
    } catch (e, s) {
      showErrorMessage(
        e.toString(),
        title: 'Could not add coach',
        error: e,
        stackTrace: s,
      );
    }
  }
}

/// A single coach's page: profile summary plus direct actions.
class MyCoachPageScreen extends StatelessWidget {
  final MyCoachModel coach;
  const MyCoachPageScreen({super.key, required this.coach});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(coach.fullName)),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.fromLTRB(20, 8, 20, 16),
        child: AppPrimaryButton(
          onTap: () {
            final roomId = coach.chatRoomId;
            if (roomId == null) {
              showInfoMessage(
                'Your chat with this coach is being set up. Pull to refresh on My Coaches and try again.',
              );
              return;
            }
            UserChatRoute(chatId: roomId).push(context);
          },
          child: Text('Message coach', style: AppText.buttonText),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(child: _Avatar(url: coach.image, size: 110)),
              const Gap(16),
              Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: Text(
                        coach.fullName,
                        style: AppText.bodyLarge,
                        textAlign: TextAlign.center,
                      ),
                    ),
                    if (coach.isVerified) ...[
                      const Gap(6),
                      const Icon(
                        Icons.verified,
                        size: 18,
                        color: AppColors.primaryColor,
                      ),
                    ],
                  ],
                ),
              ),
              if (coach.isPrimary)
                Center(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text(
                      'Primary coach',
                      style: AppText.tinyText.copyWith(color: AppColors.accent),
                    ),
                  ),
                ),
              const Gap(24),
              _InfoRow(
                label: 'Experience',
                value: '${coach.yearsOfExperience} year(s)',
              ),
              if ((coach.location ?? '').isNotEmpty)
                _InfoRow(label: 'Location', value: coach.location!),
              const Gap(16),
              Text(
                'Specialties',
                style: AppText.smallText.copyWith(color: AppColors.neutrals),
              ),
              const Gap(8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: coach.specialty.isEmpty
                    ? [Text('—', style: AppText.smallText)]
                    : coach.specialty
                          .map(
                            (s) => Chip(
                              label: Text(s, style: AppText.tinyText),
                              backgroundColor: const Color(0xffEBEDF0),
                              side: BorderSide.none,
                            ),
                          )
                          .toList(),
              ),
              const Gap(32),
              TextButton.icon(
                onPressed: () => _confirmRemove(context),
                icon: const Icon(Icons.person_remove_outlined, size: 18),
                label: const Text('Remove this coach'),
                style: TextButton.styleFrom(foregroundColor: AppColors.error),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _confirmRemove(BuildContext context) async {
    final cubit = context.read<MyCoachesCubit>();
    final navigator = Navigator.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Remove coach?'),
        content: Text(
          'You will no longer be subscribed to ${coach.fullName}. Your chat history is kept.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: TextButton.styleFrom(foregroundColor: AppColors.error),
            child: const Text('Remove'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    try {
      await cubit.removeCoach(coach.id);
      if (navigator.mounted) navigator.pop();
    } catch (e, s) {
      showErrorMessage(
        e.toString(),
        title: 'Could not remove coach',
        error: e,
        stackTrace: s,
      );
    }
  }
}

class _PickCoachScreen extends StatelessWidget {
  const _PickCoachScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Choose a coach')),
      body: SafeArea(
        child: BlocBuilder<PickCoachCubit, PickCoachState>(
          builder: (context, state) {
            if (state.status == StateStatus.loading) {
              return const Center(
                child: CircularProgressIndicator(color: AppColors.primaryColor),
              );
            }
            if (state.status == StateStatus.error) {
              return _Message(
                text: state.errorMessage ?? 'Something went wrong',
                actionLabel: 'Try again',
                onAction: context.read<PickCoachCubit>().load,
              );
            }
            final coaches = state.coaches;
            if (coaches.isEmpty) {
              return const _Message(text: 'No other coaches available yet.');
            }
            return ListView.separated(
              padding: const EdgeInsets.all(20),
              itemCount: coaches.length,
              separatorBuilder: (_, _) => const Gap(12),
              itemBuilder: (context, index) => _CoachTile(
                coach: coaches[index],
                trailing: const Icon(Icons.add_circle_outline),
                onTap: () => Navigator.of(context).pop(coaches[index]),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _CoachTile extends StatelessWidget {
  final MyCoachModel coach;
  final VoidCallback onTap;
  final Widget? trailing;

  const _CoachTile({required this.coach, required this.onTap, this.trailing});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xffE5E7EB)),
        ),
        child: Row(
          children: [
            _Avatar(url: coach.image, size: 52),
            const Gap(12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          coach.fullName,
                          style: AppText.bodyBase.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (coach.isVerified) ...[
                        const Gap(4),
                        const Icon(
                          Icons.verified,
                          size: 16,
                          color: AppColors.primaryColor,
                        ),
                      ],
                    ],
                  ),
                  if (coach.specialty.isNotEmpty)
                    Text(
                      coach.specialty.take(3).join(' · '),
                      style: AppText.tinyText.copyWith(
                        color: AppColors.neutrals,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                ],
              ),
            ),
            trailing ?? const Icon(Icons.chevron_right),
          ],
        ),
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  final String? url;
  final double size;
  const _Avatar({required this.url, required this.size});

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: Container(
        width: size,
        height: size,
        color: AppColors.primaryColor10,
        child: url != null && url!.isNotEmpty
            ? CachedNetworkImage(imageUrl: url!, fit: BoxFit.cover)
            : Icon(
                Icons.person,
                size: size * .55,
                color: AppColors.primaryColor,
              ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          SizedBox(
            width: 110,
            child: Text(
              label,
              style: AppText.smallText.copyWith(color: AppColors.neutrals),
            ),
          ),
          Expanded(child: Text(value, style: AppText.bodyBase)),
        ],
      ),
    );
  }
}

class _Message extends StatelessWidget {
  final String text;
  final String? actionLabel;
  final VoidCallback? onAction;
  const _Message({required this.text, this.actionLabel, this.onAction});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(text, textAlign: TextAlign.center, style: AppText.bodyBase),
            if (actionLabel != null && onAction != null) ...[
              const Gap(16),
              FilledButton(
                onPressed: onAction,
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.primaryColor,
                ),
                child: Text(actionLabel!),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
