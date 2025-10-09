import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/features/user_profile/entites/user_profile_entity.dart';
import 'package:muta_app/features/user_profile/bloc/personal_overview_bloc/personal_overview_bloc.dart';
import 'package:muta_app/features/user_profile/bloc/personal_overview_bloc/personal_overview_bloc_state.dart';
import 'package:muta_app/features/user_profile/presentation/widget/specialty_bottom_sheet.dart';

class CoachPersonalOverviewScreen extends StatefulWidget {
  static const name = 'coach-personal-overview';
  static const path = 'coach-personal-overview';
  const CoachPersonalOverviewScreen({super.key});

  @override
  State<CoachPersonalOverviewScreen> createState() =>
      _CoachPersonalOverviewScreenState();
}

class _CoachPersonalOverviewScreenState
    extends State<CoachPersonalOverviewScreen> {
  late String? fullName;
  late String? gender;
  late String? yearsOfExp;
  late String? location;
  late List<String> specialty;
  late final PersonalOverviewBloc personalOverviewBloc;

  @override
  void initState() {
    super.initState();
    personalOverviewBloc = context.read<PersonalOverviewBloc>();

    final user = personalOverviewBloc.state.userEntity;

    fullName = '${user?.firstName} ${user?.lastName}';
    gender = (user?.profileEntity as CoachProfileEntity).gender;
    location = (user?.profileEntity as CoachProfileEntity).location;
    specialty = (user?.profileEntity as CoachProfileEntity).specialty;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Personal Overview'),
        actions: [
          BlocBuilder<PersonalOverviewBloc, PersonalOverviewBlocState>(
            builder: (context, state) {
              if (state.inEditMode) {
                return TextButton(
                  onPressed: () {
                    personalOverviewBloc.toggleEditMode();
                  },
                  child: Text("Cancel"),
                );
              }
              return SizedBox();
            },
          ),
          Gap(10),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: BlocBuilder<PersonalOverviewBloc, PersonalOverviewBlocState>(
          builder: (context, state) {
            final user = state.userEntity;

            if (user == null) return SizedBox();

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
                          onPressed: () {
                            personalOverviewBloc.uploadImage();
                          },
                          child: Text(
                            'Update photo',
                            style: AppText.bodyBase.copyWith(
                              color: AppColors.primaryColor,
                            ),
                          ),
                        ),
                        ValueListenableBuilder(
                          valueListenable:
                              personalOverviewBloc.selectedImageNotifier,
                          builder: (context, value, child) {
                            ImageProvider<Object>? image;

                            if (value != null) {
                              image = FileImage(value);
                            } else {
                              if (user.image?.imageUrl != null) {
                                image = CachedNetworkImageProvider(
                                  user.image!.imageUrl!,
                                );
                              } else {
                                image = AssetImage('assets/images/avatar.png');
                              }
                            }

                            return CircleAvatar(
                              radius: 100 / 2,
                              backgroundImage: image,
                            );
                          },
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
                      ],
                    ),
                  ),
                  Gap(24),
                  PersonalTile(
                    onChanged: (value) {
                      fullName = value;
                    },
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
                    onChanged: (value) {
                      gender = value;
                    },
                  ),

                  Gap(24),
                  PersonalTile(
                    title: 'Experience',
                    onChanged: (value) {
                      yearsOfExp = value;
                    },
                    toggleEdit: personalOverviewBloc.toggleEditMode,
                    isInEditMode: state.inEditMode,
                    value:
                        (user.profileEntity as CoachProfileEntity)
                            .yearsOfExperience,
                  ),
                  Gap(24),
                  PersonalTile(
                    title: 'Location',
                    onChanged: (value) {
                      location = value;
                    },
                    isInEditMode: state.inEditMode,
                    toggleEdit: personalOverviewBloc.toggleEditMode,
                    value: (user.profileEntity as CoachProfileEntity).location,
                  ),

                  Gap(24),
                  Text(
                    'Specialty',
                    style: AppText.smallText.copyWith(color: Color(0xff737373)),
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
                              specialty
                                  .map(
                                    (goals) => Container(
                                      padding: EdgeInsets.symmetric(
                                        vertical: 6,
                                        horizontal: 20,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Color(0xffEBEDF0),
                                        borderRadius: BorderRadius.circular(8),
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
                        onTap: () async {
                          personalOverviewBloc.toggleEditMode();
                          final selectedFitnessGoals =
                              await showModalBottomSheet<List<String>?>(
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
                                  return SpecialtyBottomSheet(
                                    initialSpecialty:
                                        (state.userEntity?.profileEntity
                                                as CoachProfileEntity?)
                                            ?.specialty ??
                                        [],
                                  );
                                },
                              );

                          if (selectedFitnessGoals != null) {
                            setState(() {
                              specialty = selectedFitnessGoals;
                            });
                          }
                        },
                        child: SvgPicture.asset('assets/svgs/pencil.svg'),
                      ),
                    ],
                  ),

                  if (state.inEditMode) ...[
                    Gap(41),
                    Align(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(43),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(43),
                          onTap: () {
                            personalOverviewBloc.saveCoach(
                              name: fullName,
                              gender: gender,
                              location: location,
                              specialty: specialty,
                              yearsOfExp: yearsOfExp,
                            );
                          },
                          child: Container(
                            height: 38,
                            width: 207,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: Color(0xffC2DBF8).withValues(alpha: .5),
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
  final Function(String) onChanged;

  const PersonalTile({
    super.key,
    required this.isInEditMode,
    required this.title,
    required this.value,
    required this.toggleEdit,
    required this.onChanged,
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
            onChanged: widget.onChanged,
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
