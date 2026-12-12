import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/form_validation_mixin.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/core/widgets/app_text_field.dart';

import 'package:intl/intl.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/locator.dart';

import '../../bloc/gift_subscription_cubit/gift_subscription_cubit.dart';
import '../../data/datasource/subscription_datasource.dart';
import '../../data/models/gift_overview_model.dart';
import '../routes/subscription_route.dart';
import 'gift_history_screen.dart';
import 'gift_welcome_scren.dart';

class GiftSubscriptionScreen extends StatefulWidget {
  final String? firstName;
  final String? emailAddress;
  final String? phoneNumber;

  const GiftSubscriptionScreen({
    super.key,
    required this.emailAddress,
    required this.firstName,
    required this.phoneNumber,
  });

  @override
  State<GiftSubscriptionScreen> createState() => _GiftSubscriptionScreenState();
}

class _GiftSubscriptionScreenState extends State<GiftSubscriptionScreen>
    with FormValidationMixin {
  late TextEditingController emailController;
  late TextEditingController phoneController;
  late TextEditingController firstNameController;
  late TextEditingController customMessageController;

  /// #15: gifting history / previous recipients. The intro page is only shown
  /// to first-time gifters (once per app session).
  static bool _welcomeShownThisSession = false;

  @override
  void initState() {
    super.initState();
    emailController = TextEditingController(text: widget.emailAddress);
    phoneController = TextEditingController(text: widget.phoneNumber);
    firstNameController = TextEditingController(text: widget.firstName);
    customMessageController = TextEditingController();
  }

  void _showWelcome(GiftOverviewModel? overview) {
    if (overview?.isFirstTimeGifter != true || _welcomeShownThisSession) return;
    _welcomeShownThisSession = true;
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => const GiftWelcomeScreen()));
  }

  void _giftAgain(PreviousRecipient recipient) {
    firstNameController.text = recipient.name ?? '';
    emailController.text = recipient.email ?? '';
    phoneController.text = recipient.phoneNumber ?? '';
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('Gift ${recipient.displayName} again?'),
        content: const Text(
          'Their details have been filled in. Add a message (optional) and continue to choose a plan.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Edit details'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(dialogContext).pop();
              SelectPlanRoute(
                email: emailController.text,
                giftMessage: customMessageController.text,
                isGift: true,
                recipientName: firstNameController.text,
                phoneNumber: phoneController.text,
              ).push(context);
            },
            child: const Text('Choose plan'),
          ),
        ],
      ),
    );
  }

  Future<void> _enterGiftCode() async {
    final controller = TextEditingController();
    final code = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Redeem a gift'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Gifts are activated by the person who receives them. Enter the code from your email or SMS.',
            ),
            const Gap(12),
            TextField(
              controller: controller,
              textCapitalization: TextCapitalization.characters,
              decoration: const InputDecoration(hintText: 'MUTAG-XXXXXXXX'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () =>
                Navigator.of(dialogContext).pop(controller.text.trim()),
            child: const Text('Continue'),
          ),
        ],
      ),
    );
    // controller.dispose();
    if (code == null || code.isEmpty || !mounted) return;
    RedeemSubscriptionRoute(
      code: code.toUpperCase(),
      gifter: 'A friend',
    ).push(context);
  }

  @override
  void dispose() {
    emailController.dispose();
    customMessageController.dispose();
    phoneController.dispose();
    firstNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => GiftSubscriptionCubit(
        () => sl<SubscriptionDatasource>().getGiftOverview(),
      )..load(),
      child: _buildScreen(),
    );
  }

  Widget _buildScreen() {
    return Scaffold(
      appBar: AppBar(
        title: Text('Gift Fit'),
        actions: [
          TextButton(onPressed: _enterGiftCode, child: const Text('Redeem')),
        ],
        // actions: [
        //   TextButton(
        //     onPressed: () {
        //       const RedeemSubscriptionRoute(
        //         code: "code",
        //         gifter: "Gifted by",
        //       ).push(context);
        //     },
        //     child: Text("Redeem"),
        //   ),
        // ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.only(left: 20, right: 20, bottom: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Gap(16),
            BlocConsumer<GiftSubscriptionCubit, GiftSubscriptionState>(
              listenWhen: (previous, current) =>
                  previous.overview != current.overview ||
                  (current.recipient != null &&
                      previous.recipient != current.recipient),
              listener: (context, state) {
                if (state.recipient case final recipient?) {
                  context.read<GiftSubscriptionCubit>().consumeRecipient();
                  _giftAgain(recipient);
                } else {
                  _showWelcome(state.overview);
                }
              },
              buildWhen: (previous, current) =>
                  previous.overview != current.overview,
              builder: (context, state) {
                final overview = state.overview;
                if (overview == null || overview.isFirstTimeGifter) {
                  return const SizedBox.shrink();
                }
                final cubit = context.read<GiftSubscriptionCubit>();
                return _GiftHistorySummary(
                  overview: overview,
                  onGiftAgain: cubit.selectRecipient,
                  onRefresh: cubit.load,
                );
              },
            ),
            Gap(24),
            Align(
              child: Text(
                'Gift subscription for a friend or family',
                style: AppText.bodyLarge,
              ),
            ),
            Gap(16),
            Align(
              child: Text(
                'Pay for MutaFit Premium for a friend or relative',
                style: AppText.smallText,
              ),
            ),
            Gap(50),
            AppTextField(
              title: Text(
                "Recipient’s first name or nick name",
                style: AppText.smallText,
              ),
              controller: firstNameController,
              hintText: 'Enter first name or nick name',
              prefixIcon: Icon(Icons.person_outline, size: 14),
            ),
            Gap(20),

            AppTextField(
              title: Text(
                "Recipient’s email address",
                style: AppText.smallText,
              ),
              controller: emailController,
              validator: validateEmail,
              hintText: 'Enter email',
              prefixIcon: SvgPicture.asset(
                'assets/svgs/mail.svg',
                fit: BoxFit.scaleDown,
              ),
            ),
            Gap(20),
            AppTextField(
              title: Text("Recipient’s phone number", style: AppText.smallText),
              controller: phoneController,
              hintText: 'Enter phone number',
              autovalidateMode: .onUserInteraction,
              validator: validateNigerianPhoneNumber,
              prefixIcon: SvgPicture.asset(
                'assets/svgs/call.svg',
                fit: BoxFit.scaleDown,
              ),
            ),
            Gap(20),
            AppTextField(
              title: Text(
                "Custom message to recipient (optional)",
                style: AppText.smallText,
              ),
              controller: customMessageController,
              hintText: 'Write a message... ',
              minlines: 5,
              maxlines: 5,
            ),
            Gap(30),
            ListenableBuilder(
              listenable: Listenable.merge([emailController, phoneController]),
              builder: (context, _) {
                return AppPrimaryButton(
                  isDisabled:
                      validateEmail(emailController.text) != null &&
                      validateNigerianPhoneNumber(phoneController.text) != null,
                  child: Text('Continue', style: AppText.buttonText),
                  onTap: () {
                    if (emailController.text.trim().isEmpty) return;
                    if (validateEmail(emailController.text) != null &&
                        validateNigerianPhoneNumber(emailController.text) !=
                            null) {
                      return;
                    }

                    SelectPlanRoute(
                      email: emailController.text,
                      giftMessage: customMessageController.text,
                      isGift: true,
                      recipientName: firstNameController.text,
                      phoneNumber: phoneController.text,
                    ).push(context);
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

/// Returning gifter: counts, previous recipients (gift again) and history.
class _GiftHistorySummary extends StatelessWidget {
  final GiftOverviewModel overview;
  final void Function(PreviousRecipient) onGiftAgain;
  final VoidCallback onRefresh;

  const _GiftHistorySummary({
    required this.overview,
    required this.onGiftAgain,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    final stats = overview.stats;
    final date = DateFormat('dd MMM yyyy');
    return Material(
      color: const Color(0xffFFF7F3),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: Color(0xffFFE1D7)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _Stat(label: 'Sent', value: stats.sent),
                _Stat(label: 'Received', value: stats.received),
                _Stat(label: 'Used', value: stats.used),
              ],
            ),
            if (overview.couponBalance > 0) ...[
              const Gap(10),
              Text(
                'Coupon balance: ₦${NumberFormat('#,##0').format(overview.couponBalance)} — applied automatically to your next gift.',
                style: AppText.tinyText.copyWith(color: AppColors.neutrals),
              ),
            ],
            if (overview.previousRecipients.isNotEmpty)
              Theme(
                data: Theme.of(
                  context,
                ).copyWith(dividerColor: Colors.transparent),
                child: ExpansionTile(
                  tilePadding: EdgeInsets.zero,
                  title: Text(
                    'Gift someone again',
                    style: AppText.bodyBase.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  children: overview.previousRecipients
                      .map(
                        (r) => Material(
                          color: Colors.transparent,
                          child: ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: const CircleAvatar(
                              backgroundColor: Color(0xffFFE1D7),
                              child: Icon(
                                Icons.person,
                                color: AppColors.accent,
                              ),
                            ),
                            title: Text(r.displayName),
                            subtitle: Text(
                              [
                                if (r.email != null) r.email!,
                                'Gifted ${r.timesGifted}×',
                                if (r.lastGiftedAt != null)
                                  'last ${date.format(r.lastGiftedAt!.toLocal())}',
                              ].join(' · '),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            trailing: TextButton(
                              onPressed: () => onGiftAgain(r),
                              child: const Text('Gift again'),
                            ),
                          ),
                        ),
                      )
                      .toList(),
                ),
              ),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                style: TextButton.styleFrom(padding: EdgeInsets.zero),
                onPressed: () async {
                  await Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => GiftHistoryScreen(overview: overview),
                    ),
                  );
                  if (context.mounted) onRefresh();
                },
                icon: const Icon(Icons.history, size: 18),
                label: const Text('View gift history'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  final String label;
  final int value;
  const _Stat({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text('$value', style: AppText.bodyLarge),
          Text(
            label,
            style: AppText.tinyText.copyWith(color: AppColors.neutrals),
          ),
        ],
      ),
    );
  }
}
