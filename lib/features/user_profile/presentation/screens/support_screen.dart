import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/features/user_profile/presentation/widget/profile_tile_widget.dart';

class SupportScreen extends StatelessWidget {
  static const name = 'support';
  static const path = 'support';

  static const coachPath = 'coach/support';
  static const coachName = 'coach-support';
  const SupportScreen({super.key});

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
              ProfileTile(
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
                              onTap: () {},
                              icon: SvgPicture.asset(
                                'assets/svgs/whatsapp.svg',
                              ),
                            ),
                            Gap(16),
                            ContactSupportCard(
                              subTitle: 'Send an email to us help@mutafit.com',
                              title: 'Email us',
                              onTap: () {},
                              icon: SvgPicture.asset('assets/svgs/email.svg'),
                            ),
                            Gap(16),
                            ContactSupportCard(
                              subTitle: 'Call us at +234 900 000 000',
                              title: 'Call us',
                              onTap: () {},
                              icon: SvgPicture.asset('assets/svgs/phone.svg'),
                            ),
                            Gap(22),
                          ],
                        ),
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
                onTap: () {},
              ),
              Divider(color: Color(0xffEDEDED), height: 0),
              ProfileTile(
                icon: SvgPicture.asset('assets/svgs/padlock.svg'),
                title: 'Privacy Policy',
                trailingIcon: SvgPicture.asset('assets/svgs/arrow.svg'),
                onTap: () {},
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
            Column(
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
          ],
        ),
      ),
    );
  }
}
