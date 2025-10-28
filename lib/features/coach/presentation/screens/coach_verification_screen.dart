import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/form_validation_mixin.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/core/widgets/app_text_field.dart';
import 'package:muta_app/features/coach/bloc/coach_verification_bloc/coach_verification_bloc.dart';
import 'package:muta_app/features/coach/bloc/coach_verification_bloc/coach_verification_bloc_state.dart';
import 'package:muta_app/features/user_profile/presentation/widget/application_submitted_bottom_sheet.dart';
import 'package:muta_app/features/user_profile/presentation/widget/upload_box_widget.dart';
import 'package:muta_app/features/user_profile/presentation/widget/why_get_verified_bottom_sheet.dart';

class CoachVerificationScreen extends StatefulWidget {
  static const name = 'coach-verification-screen';
  static const path = 'coach-verification-screen';
  const CoachVerificationScreen({super.key});

  @override
  State<CoachVerificationScreen> createState() =>
      _CoachVerificationScreenState();
}

class _CoachVerificationScreenState extends State<CoachVerificationScreen>
    with FormValidationMixin {
  ValueNotifier<bool> hasAcceptedTC = ValueNotifier(false);
  late final TextEditingController fullNameController;
  late final TextEditingController yearExpController;
  late final CoachVerificationBloc coachVerificationBloc;
  late GlobalKey<FormState> formKey;

  @override
  void initState() {
    super.initState();
    fullNameController = TextEditingController();
    yearExpController = TextEditingController();
    coachVerificationBloc = context.read<CoachVerificationBloc>();
    formKey = GlobalKey();
  }

  @override
  void dispose() {
    hasAcceptedTC.dispose();
    fullNameController.dispose();
    yearExpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actionsPadding: EdgeInsets.symmetric(horizontal: 10),
        title: Text("Coach Verification"),
        actions: [
          IconButton(
            onPressed: () {
              showModalBottomSheet(
                context: context,
                builder: (context) {
                  return WhyGetVerifiedBottomSheet();
                },
              );
            },
            icon: Icon(Icons.info_outline),
          ),
        ],
      ),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          child: BlocConsumer<
            CoachVerificationBloc,
            CoachVerificationBlocState
          >(
            listener: (context, state) {
              if (state.stateStatus == StateStatus.success) {
                showModalBottomSheet(
                  context: context,
                  builder: (context) {
                    return ApplicationSubmittedBottomSheet();
                  },
                );
              }
            },
            builder: (context, state) {
              return Form(
                key: formKey,
                child: Column(
                  children: [
                    Padding(
                      padding: EdgeInsetsGeometry.all(35),
                      child: Column(
                        spacing: 12,
                        children: [
                          Text(
                            "Apply for Verification Badge",
                            textAlign: TextAlign.center,
                            style: AppText.bodyLarge,
                          ),
                          Text(
                            'Stand out with a verified badge and build trust with new clients.',
                            textAlign: TextAlign.center,
                            style: AppText.smallText,
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppTextField(
                            validator: validateFullName,
                            controller: fullNameController,
                            hintText: "Chinedu Jeremiah",
                            title: Text("Full name", style: AppText.smallText),
                          ),
                          Gap(20),
                          Text(
                            'Upload a Valid ID (Government-issued)',
                            style: AppText.smallText,
                          ),
                          Gap(7),
                          UploadBox(
                            title: "Upload file (PNG, JPG)",
                            file: state.id,
                            isPicking: state.isPickingId,
                            onTap: () {
                              coachVerificationBloc.pickId();
                            },
                            uploadProgress: state.idUploadProgress,
                          ),
                          Gap(20),
                          Text(
                            'Upload Coaching Certification',
                            style: AppText.smallText,
                          ),
                          Gap(7),
                          UploadBox(
                            title: "Attach Certificate",
                            file: state.cert,
                            isPicking: state.isPickingCert,
                            uploadProgress: state.certUploadProgress,
                            onTap: () {
                              coachVerificationBloc.pickCert();
                            },
                          ),
                          Gap(7),
                          Text(
                            'Upload any document related to coaching experience (e.g., ACE, NASM, ISSA, etc.)',
                            style: AppText.tinyText.copyWith(
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                          Gap(20),
                          AppTextField(
                            hintText: "5",
                            controller: yearExpController,
                            validator: validateYearsOfExp,
                            keyboardType: TextInputType.number,
                            title: Text(
                              "Years of Experience",
                              style: AppText.smallText,
                            ),
                          ),
                          Gap(29),
                          Row(
                            spacing: 8,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ValueListenableBuilder(
                                valueListenable: hasAcceptedTC,
                                builder: (context, value, child) {
                                  return RadioGroup(
                                    groupValue: value,
                                    onChanged: (val) {
                                      hasAcceptedTC.value = val ?? false;
                                    },
                                    child: Radio.adaptive(
                                      activeColor: AppColors.primaryColor,
                                      value: true,
                                      visualDensity: VisualDensity.compact,
                                      materialTapTargetSize:
                                          MaterialTapTargetSize.shrinkWrap,
                                      toggleable: true,
                                    ),
                                  );
                                },
                              ),
                              Expanded(
                                child: Text(
                                  "I confirm that the information provided is accurate and may be used for verification purposes.",
                                  style: AppText.smallText,
                                ),
                              ),
                            ],
                          ),
                          Gap(48),
                          ValueListenableBuilder(
                            valueListenable: hasAcceptedTC,
                            builder: (context, value, child) {
                              return AppPrimaryButton(
                                isDisabled: !value,
                                showLoading:
                                    state.stateStatus == StateStatus.loading,
                                onTap: () {
                                  formKey.currentState?.save();
                                  if (formKey.currentState!.validate()) {
                                    if (hasAcceptedTC.value) {
                                      coachVerificationBloc.upload(
                                        yearsOfExperience: int.parse(
                                          yearExpController.text,
                                        ),
                                        fullName: fullNameController.text,
                                      );
                                    }
                                  }
                                },
                                child: Text(
                                  "Submit Application",
                                  style: AppText.buttonText,
                                ),
                              );
                            },
                          ),
                          Gap(20),
                          Text(
                            'Our team will review your application within 48–72 hours. You’ll be notified once approved.',
                            textAlign: TextAlign.center,
                            style: AppText.tinyText.copyWith(
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                          Gap(20),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
