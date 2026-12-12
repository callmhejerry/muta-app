import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:muta_app/core/utils/goal_options.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/app_config.dart';
import 'package:muta_app/core/utils/convert_feet_inches_to_feet.dart';
import 'package:muta_app/core/utils/form_validation_mixin.dart';
import 'package:muta_app/core/utils/get_bmi_pointer_position.dart';
import 'package:muta_app/user_app/features/user_profile/domain/entities/user_profile_entity.dart';
import 'package:muta_app/user_app/features/user_profile/bloc/personal_overview_bloc/personal_overview_bloc.dart';
import 'package:muta_app/user_app/features/user_profile/bloc/personal_overview_bloc/personal_overview_bloc_state.dart';
import 'package:muta_app/user_app/features/user_profile/presentation/widget/focus_goals_bottom_sheet.dart';

class PersonalOverviewScreen extends StatefulWidget {
  const PersonalOverviewScreen({super.key});

  @override
  State<PersonalOverviewScreen> createState() => _PersonalOverviewScreenState();
}

class _PersonalOverviewScreenState extends State<PersonalOverviewScreen>
    with FormValidationMixin {
  late String? fullName;
  late String? gender;
  late String? age;
  late String? weight;
  late String? height;
  late List<String> fitnessGoals;
  late final PersonalOverviewBloc personalOverviewBloc;

  final GlobalKey<FormState> _formKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    personalOverviewBloc = context.read<PersonalOverviewBloc>();

    final user = personalOverviewBloc.state.userEntity;

    fullName = '${user?.firstName} ${user?.lastName}';
    gender = (user?.profileEntity as UserProfileEntity).gender;
    age = (user?.profileEntity as UserProfileEntity).age;
    weight = (user?.profileEntity as UserProfileEntity).weight?['value']
        .toString();
    height = (user?.profileEntity as UserProfileEntity).height?['value']
        .toString();
    fitnessGoals = normalizeGoals(
      (user?.profileEntity as UserProfileEntity).fitnessGoal,
    );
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
            final bmi = (user.profileEntity as UserProfileEntity).bmi();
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
                            '${user.firstName ?? ""} ${user.lastName ?? ""}',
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
                      onChanged: (value) {
                        fullName = value;
                      },
                      title: 'Name',
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return "This field cannot be empty";
                        }
                        return null;
                      },
                      isInEditMode: state.inEditMode,
                      toggleEdit: personalOverviewBloc.toggleEditMode,
                      value: '${user.firstName ?? ""} ${user.lastName ?? ""}',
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
                    if (user.userType == UserType.user) ...[
                      Gap(24),
                      PersonalTile(
                        title: 'Age',
                        onChanged: (value) {
                          age = value;
                        },
                        validator: validateAge,
                        toggleEdit: personalOverviewBloc.toggleEditMode,
                        isInEditMode: state.inEditMode,
                        value:
                            (user.profileEntity as UserProfileEntity).age ??
                            "nil",
                      ),
                      Gap(24),
                      PersonalTile(
                        title: 'Weight(kg)',

                        onChanged: (value) {
                          weight = value;
                        },
                        isInEditMode: state.inEditMode,
                        toggleEdit: personalOverviewBloc.toggleEditMode,
                        value:
                            (user.profileEntity as UserProfileEntity)
                                .weight?['value']
                                .toString() ??
                            "nil",
                      ),
                      Gap(24),
                      PersonalTile(
                        onChanged: (value) {
                          height = value;
                        },
                        toggleEdit: personalOverviewBloc.toggleEditMode,
                        title: 'Height(ft • in)',
                        isInEditMode: state.inEditMode,
                        value:
                            feetToFeetInches(
                              (user.profileEntity as UserProfileEntity)
                                  .height?['value'],
                            ) ??
                            "nil",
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
                              children: fitnessGoals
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
                              // Was toggleEditMode(): opening the sheet a
                              // second time switched edit mode OFF and hid
                              // the Save button, so goals were never saved.
                              personalOverviewBloc.enterEditMode();
                              final selectedFitnessGoals =
                                  await showModalBottomSheet<List<String>?>(
                                    context: context,
                                    backgroundColor: Colors.white,
                                    useSafeArea: true,
                                    isScrollControlled: true,
                                    constraints: BoxConstraints(
                                      maxHeight:
                                          MediaQuery.sizeOf(context).height *
                                          .8,
                                      maxWidth: MediaQuery.sizeOf(
                                        context,
                                      ).width,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.only(
                                        topLeft: Radius.circular(45),
                                        topRight: Radius.circular(45),
                                      ),
                                    ),
                                    builder: (context) {
                                      return FocusGoalsBottomSheet(
                                        // what's on screen, incl. unsaved picks
                                        initialFitnessGoals: fitnessGoals,
                                      );
                                    },
                                  );

                              if (selectedFitnessGoals != null) {
                                setState(() {
                                  fitnessGoals = selectedFitnessGoals;
                                });
                              }
                            },
                            child: SvgPicture.asset('assets/svgs/pencil.svg'),
                          ),
                        ],
                      ),
                    ],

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
                                personalOverviewBloc.save(
                                  name: fullName,
                                  gender: gender,
                                  age: int.tryParse(age ?? ''),
                                  weight: weight,
                                  height: height,
                                  fitnessGoals: fitnessGoals,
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
                              child: state.stateStatus == StateStatus.loading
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

class PersonalTile extends StatefulWidget {
  final String title;
  final bool isInEditMode;
  final String value;
  final VoidCallback toggleEdit;
  final Function(String) onChanged;
  final String? Function(String?)? validator;

  const PersonalTile({
    super.key,
    required this.isInEditMode,
    required this.title,
    required this.value,
    required this.toggleEdit,
    this.validator,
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
          TextFormField(
            validator: widget.validator,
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
