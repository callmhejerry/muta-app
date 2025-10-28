import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/form_validation_mixin.dart';
import 'package:muta_app/features/user_profile/bloc/personal_overview_bloc/personal_overview_bloc.dart';
import 'package:muta_app/features/user_profile/bloc/personal_overview_bloc/personal_overview_bloc_state.dart';
import 'package:muta_app/features/user_profile/entites/user_profile_entity.dart';
import 'package:muta_app/features/user_profile/presentation/screens/personal_overview_screen.dart';
import 'package:muta_app/features/user_profile/presentation/widget/focus_goals_bottom_sheet.dart';
import 'package:muta_app/features/user_profile/presentation/widget/specialty_bottom_sheet.dart';

class CoachPersonalOverviewScreen extends StatefulWidget {
  static const name = 'coach-personal-overview-screen';
  static const path = 'coach-personal-overview';
  const CoachPersonalOverviewScreen({super.key});

  @override
  State<CoachPersonalOverviewScreen> createState() =>
      _CoachPersonalOverviewScreenState();
}

class _CoachPersonalOverviewScreenState
    extends State<CoachPersonalOverviewScreen>
    with FormValidationMixin {
  late String? fullName;
  late String? gender;
  late String? yearsOfExperience;
  late String? location;
  late List<String> specialty;
  late final PersonalOverviewBloc personalOverviewBloc;

  final GlobalKey<FormState> _formKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    personalOverviewBloc = context.read<PersonalOverviewBloc>();

    final user = personalOverviewBloc.state.userEntity;

    fullName = '${user?.firstName} ${user?.lastName}';
    gender = (user?.profileEntity as CoachProfileEntity).gender;
    yearsOfExperience =
        (user?.profileEntity as CoachProfileEntity).yearsOfExperience;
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
              child: Form(
                key: _formKey,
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
                                  image = AssetImage(
                                    'assets/images/avatar.png',
                                  );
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
                      validator: validateFullName,
                      isInEditMode: state.inEditMode,
                      toggleEdit: personalOverviewBloc.toggleEditMode,
                      value: '${user.firstName} ${user.lastName}',
                    ),
                    Gap(24),
                    PersonalTile(
                      title: 'Gender',
                      validator: validateGender,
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
                        yearsOfExperience = value;
                      },
                      validator: validateAge,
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
                      value:
                          (user.profileEntity as CoachProfileEntity).location,
                    ),

                    Gap(24),
                    Text(
                      'Specialties',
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
                                specialty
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
                          onTap: () async {
                            personalOverviewBloc.toggleEditMode();
                            final selectedSpecialty =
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

                            if (selectedSpecialty != null) {
                              setState(() {
                                specialty = selectedSpecialty;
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
                              _formKey.currentState!.save();
                              if (_formKey.currentState!.validate()) {
                                personalOverviewBloc.saveCoach(
                                  name: fullName,
                                  gender: gender,
                                  location: location,
                                  specialty: specialty,
                                  yearsOfExp: int.tryParse(
                                    yearsOfExperience ?? '',
                                  ),
                                );
                              }
                            },
                            child: Container(
                              height: 38,
                              width: 207,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: Color(0xffC2DBF8).withValues(alpha: .5),
                              ),
                              child:
                                  state.stateStatus == StateStatus.loading
                                      ? SpinKitFadingCircle(
                                        color: AppColors.primaryColor,
                                        size: 24,
                                      )
                                      : Text(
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
              ),
            );
          },
        ),
      ),
    );
  }
}
