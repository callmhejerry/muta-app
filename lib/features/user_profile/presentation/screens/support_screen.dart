import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/features/customer_support/presentation/bloc/customer_support_bloc/customer_support_bloc.dart';
import 'package:muta_app/features/user_profile/presentation/widget/profile_tile_widget.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../customer_support/presentation/bloc/customer_support_bloc/customer_support_state.dart';

class SupportScreen extends StatefulWidget {
  static const name = 'support';
  static const path = 'support';

  static const coachPath = 'coach/support';
  static const coachName = 'coach-support';
  const SupportScreen({super.key});

  @override
  State<SupportScreen> createState() => _SupportScreenState();
}

class _SupportScreenState extends State<SupportScreen> {
  @override
  void initState() {
    super.initState();
    context.read<CustomerSupportBloc>().loadCustomerSupportInfo();
  }

  final Uri privacyPolicyUri = Uri.parse(
    "https://muta-7076.onrender.com/privacy-policy",
  );
  final Uri termsAndConditionsUri = Uri.parse(
    "https://muta-7076.onrender.com/terms-and-conditions",
  );

  Uri createWhatsAppUri(String number) {
    final cleanNumber = number.replaceFirst('+', '');
    return Uri.https('wa.me', cleanNumber);
  }

  Uri createCallUri(String number) {
    return Uri.parse('tel:$number');
  }

  Uri createEmailUri(String email) {
    const defaultSubject = "Support Request for Muta App";
    // Using Uri.encodeComponent is safest for subject/body text
    final encodedSubject = Uri.encodeComponent(defaultSubject);
    return Uri.parse('mailto:$email?subject=$encodedSubject');
  }

  // --- Launcher Function ---

  /// Attempts to launch the given URI.
  Future<void> _launchUrl(Uri url) async {
    if (await canLaunchUrl(url)) {
      try {
        await launchUrl(url);
      } catch (e) {
        showErrorMessage('Could not launch $url', stackTrace: null, error: e);
        debugPrint('Could not launch $url: $e');
      }
    } else {
      showErrorMessage('Could not launch $url', stackTrace: null, error: null);
      debugPrint('Could not launch $url');
    }
  }

  Future<void> _launchWebUrl(Uri url) async {
    if (await canLaunchUrl(url)) {
      try {
        await launchUrl(url, mode: LaunchMode.externalApplication);
      } catch (e) {
        showErrorMessage(
          'Could not launch web URL: $url',
          stackTrace: null,
          error: null,
        );
      }
    } else {
      showErrorMessage(
        'Could not launch web URL: $url',
        stackTrace: null,
        error: null,
      );
      debugPrint('Could not launch web URL: $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Support & Legal')),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Color(0xffEDEDED)),
          ),
          child: Column(
            children: [
              BlocBuilder<CustomerSupportBloc, CustomerSupportState>(
                builder: (context, state) {
                  if (state.customerSupportModel == null) return SizedBox();
                  return ProfileTile(
                    icon: SvgPicture.asset('assets/svgs/support.svg'),
                    title: 'Contact Support',
                    showTrailingIcon: false,
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        backgroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(45),
                            topRight: Radius.circular(45),
                          ),
                        ),
                        builder: (context) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Gap(10),
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: IconButton(
                                    onPressed: () {
                                      context.pop();
                                    },
                                    icon: Icon(Icons.close),
                                  ),
                                ),
                                Align(
                                  child: Text(
                                    'Contact Support',
                                    style: AppText.bodyLarge,
                                  ),
                                ),
                                Gap(33),
                                ContactSupportCard(
                                  subTitle: 'Chat with us on WhatsApp',
                                  title: 'WhatsApp',
                                  onTap:
                                      () => _launchUrl(
                                        createWhatsAppUri(
                                          state
                                              .customerSupportModel!
                                              .whatsAppNumber,
                                        ),
                                      ),
                                  icon: SvgPicture.asset(
                                    'assets/svgs/whatsapp.svg',
                                  ),
                                ),
                                Gap(16),
                                ContactSupportCard(
                                  subTitle:
                                      'Send an email to us ${state.customerSupportModel!.supportEmail}',
                                  title: 'Email us',
                                  onTap:
                                      () => _launchUrl(
                                        createEmailUri(
                                          state
                                              .customerSupportModel!
                                              .supportEmail,
                                        ),
                                      ),
                                  icon: SvgPicture.asset(
                                    'assets/svgs/email.svg',
                                  ),
                                ),
                                Gap(16),
                                ContactSupportCard(
                                  subTitle:
                                      'Call us at ${state.customerSupportModel!.supportPhoneNumber}',
                                  title: 'Call us',
                                  onTap:
                                      () => _launchUrl(
                                        createCallUri(
                                          state
                                              .customerSupportModel!
                                              .supportPhoneNumber,
                                        ),
                                      ),
                                  icon: SvgPicture.asset(
                                    'assets/svgs/phone.svg',
                                  ),
                                ),
                                Gap(22),
                              ],
                            ),
                          );
                        },
                      );
                    },
                  );
                },
              ),
              Divider(color: Color(0xffEDEDED), height: 0),
              ProfileTile(
                icon: SvgPicture.asset('assets/svgs/tos.svg'),
                title: 'Terms of Service',
                trailingIcon: SvgPicture.asset('assets/svgs/arrow.svg'),
                onTap: () {
                  _launchWebUrl(termsAndConditionsUri);
                },
              ),
              Divider(color: Color(0xffEDEDED), height: 0),
              ProfileTile(
                icon: SvgPicture.asset('assets/svgs/padlock.svg'),
                title: 'Privacy Policy',
                trailingIcon: SvgPicture.asset('assets/svgs/arrow.svg'),
                onTap: () {
                  _launchWebUrl(privacyPolicyUri);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ContactSupportCard extends StatelessWidget {
  final Widget icon;
  final String title;
  final String subTitle;
  final VoidCallback onTap;

  const ContactSupportCard({
    super.key,
    required this.icon,
    required this.onTap,
    required this.subTitle,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 23),
        decoration: BoxDecoration(
          border: Border.all(color: Color(0xffD1D5DB)),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          spacing: 17,
          children: [
            icon,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 2,
                children: [
                  Text(
                    title,
                    style: AppText.smallText.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    subTitle,
                    style: AppText.smallText.copyWith(color: Color(0xff737373)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
