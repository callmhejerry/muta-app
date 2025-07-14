import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/core/utils/get_bmi_pointer_position.dart';
import 'package:muta_app/features/user_profile/entites/user_profile_entity.dart';
import 'package:muta_app/features/user_profile/presentation/bloc/personal_overview_bloc/personal_overview_bloc.dart';
import 'package:muta_app/features/user_profile/presentation/bloc/personal_overview_bloc/personal_overview_bloc_state.dart';
import 'package:muta_app/features/user_profile/presentation/widget/focus_goals_bottom_sheet.dart';

class PersonalOverviewScreen extends StatelessWidget {
  static const name = 'personal-overview';
  static const path = 'personal-overview';
  const PersonalOverviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final personalOverviewBloc = context.read<PersonalOverviewBloc>();

    return Scaffold(
      appBar: AppBar(title: Text('Personal Overview')),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: BlocBuilder<PersonalOverviewBloc, PersonalOverviewBlocState>(
          builder: (context, state) {
            final user = state.userEntity;

            if (user == null) return SizedBox();
            final bmi = (user.profileEntity as UserProfileEntity).bmi();
            return Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 25, vertical: 20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Color(0xffEDEDED)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Align(
                    child: Column(
                      children: [
                        TextButton(
                          onPressed: () {},
                          child: Text(
                            'Update photo',
                            style: AppText.bodyBase.copyWith(
                              color: AppColors.primaryColor,
                            ),
                          ),
                        ),
                        CircleAvatar(
                          radius: 100 / 2,
                          backgroundImage:
                              user.image?.imageUrl != null
                                  ? CachedNetworkImageProvider(
                                    user.image!.imageUrl!,
                                  )
                                  : AssetImage('assets/images/avatar.png'),
                        ),
                        Gap(12),
                        Text(
                          '${user.firstName} ${user.lastName}',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Gap(8),
                        if (user.userType == UserType.user)
                          Text(
                            'Body Mass Index: ${bmi ?? 'nill'} (${bmi == null ? 'nill' : getBMIPointerPosition(double.parse(bmi)).status})',
                            style: AppText.smallText.copyWith(
                              color: Color(0xff737373),
                            ),
                          ),
                      ],
                    ),
                  ),
                  Gap(24),
                  PersonalTile(
                    title: 'Name',
                    isInEditMode: state.inEditMode,
                    toggleEdit: personalOverviewBloc.toggleEditMode,
                    value: '${user.firstName} ${user.lastName}',
                  ),
                  Gap(24),
                  PersonalTile(
                    title: 'Gender',
                    isInEditMode: state.inEditMode,
                    toggleEdit: personalOverviewBloc.toggleEditMode,
                    value: user.profileEntity.gender,
                  ),
                  if (user.userType == UserType.user) ...[
                    Gap(24),
                    PersonalTile(
                      title: 'Age',
                      toggleEdit: personalOverviewBloc.toggleEditMode,
                      isInEditMode: state.inEditMode,
                      value: (user.profileEntity as UserProfileEntity).age,
                    ),
                    Gap(24),
                    PersonalTile(
                      title: 'Weight(kg)',
                      isInEditMode: state.inEditMode,
                      toggleEdit: personalOverviewBloc.toggleEditMode,
                      value:
                          (user.profileEntity as UserProfileEntity).weight ??
                          "nill",
                    ),
                    Gap(24),
                    PersonalTile(
                      toggleEdit: personalOverviewBloc.toggleEditMode,
                      title: 'Height(ft • in)',
                      isInEditMode: state.inEditMode,
                      value:
                          (user.profileEntity as UserProfileEntity).height
                              ?.replaceAll("\"", "") ??
                          "nill",
                    ),
                    Gap(24),
                    Text(
                      'Main goal(s)',
                      style: AppText.smallText.copyWith(
                        color: Color(0xff737373),
                      ),
                    ),
                    Gap(8),
                    Row(
                      spacing: 8,
                      children: [
                        Expanded(
                          child: Wrap(
                            runSpacing: 16,
                            spacing: 21,
                            children:
                                (user.profileEntity as UserProfileEntity)
                                    .fitnessGoal
                                    .map(
                                      (goals) => Container(
                                        padding: EdgeInsets.symmetric(
                                          vertical: 6,
                                          horizontal: 20,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Color(0xffEBEDF0),
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                        ),
                                        child: Text(
                                          goals,
                                          style: AppText.tinyText.copyWith(
                                            color: AppColors.neutrals,
                                          ),
                                        ),
                                      ),
                                    )
                                    .toList(),
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            personalOverviewBloc.toggleEditMode();
                            showModalBottomSheet(
                              context: context,
                              backgroundColor: Colors.white,
                              useSafeArea: true,
                              isScrollControlled: true,
                              constraints: BoxConstraints(
                                maxHeight:
                                    MediaQuery.sizeOf(context).height * .8,
                                maxWidth: MediaQuery.sizeOf(context).width,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(45),
                                  topRight: Radius.circular(45),
                                ),
                              ),
                              builder: (context) {
                                return FocusGoalsBottomSheet();
                              },
                            );
                          },
                          child: SvgPicture.asset('assets/svgs/pencil.svg'),
                        ),
                      ],
                    ),
                  ],

                  if (state.inEditMode) ...[
                    Gap(41),
                    Align(
                      child: Container(
                        height: 38,
                        width: 207,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: Color(0xffC2DBF8).withValues(alpha: .5),
                          borderRadius: BorderRadius.circular(43),
                        ),
                        child: Text(
                          'Save',
                          style: AppText.smallText.copyWith(
                            color: Color(0xff0753AC),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class PersonalTile extends StatefulWidget {
  final String title;
  final bool isInEditMode;
  final String value;
  final VoidCallback toggleEdit;
  const PersonalTile({
    super.key,
    required this.isInEditMode,
    required this.title,
    required this.value,
    required this.toggleEdit,
  });

  @override
  State<PersonalTile> createState() => _PersonalTileState();
}

class _PersonalTileState extends State<PersonalTile> {
  late final TextEditingController textEditingController;

  @override
  void initState() {
    super.initState();
    textEditingController = TextEditingController(text: widget.value);
  }

  @override
  void dispose() {
    textEditingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        Text(
          widget.title,
          style: AppText.smallText.copyWith(color: Color(0xff737373)),
        ),
        if (widget.isInEditMode)
          TextField(
            style: AppText.bodyBase.copyWith(color: Color(0xff262626)),
            controller: textEditingController,
            decoration: InputDecoration(
              // constraints: BoxConstraints(maxHeight: 30),
              // contentPadding: EdgeInsets.symmetric(vertical: 0),
              suffixIcon: InkWell(
                onTap: widget.toggleEdit,
                child: Icon(Icons.close),
              ),
              focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Color(0xff737373), width: .82),
              ),
              enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Color(0xff737373), width: .82),
              ),
              border: UnderlineInputBorder(
                borderSide: BorderSide(color: Color(0xff737373), width: .82),
              ),
            ),
          )
        else
          Row(
            children: [
              Expanded(
                child: Text(
                  widget.value,
                  style: AppText.bodyBase.copyWith(color: Color(0xff262626)),
                ),
              ),
              Gap(10),
              InkWell(
                onTap: widget.toggleEdit,
                child: SvgPicture.asset('assets/svgs/pencil.svg'),
              ),
            ],
          ),
      ],
    );
  }
}
