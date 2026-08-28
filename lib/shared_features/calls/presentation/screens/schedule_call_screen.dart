import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/core/widgets/app_text_field.dart';
import 'package:muta_app/shared_features/calls/bloc/call_bloc/call_bloc_state.dart';
import 'package:muta_app/shared_features/calls/bloc/schedule_call_bloc/schedule_call_bloc.dart';
import 'package:muta_app/shared_features/calls/presentation/widgets/discard_call_dialog.dart';
import 'package:muta_app/shared_features/calls/presentation/widgets/show_successful_schedule_call_bottom_sheet.dart';

import '../../bloc/schedule_call_bloc/schedule_call_bloc_state.dart';
import '../widgets/create_schedule_call_widget.dart';

class ScheduleCallScreen extends StatefulWidget {
  final String username;
  final String userId;

  const ScheduleCallScreen({
    super.key,
    required this.userId,
    required this.username,
  });

  @override
  State<ScheduleCallScreen> createState() => _ScheduleCallScreenState();
}

class _ScheduleCallScreenState extends State<ScheduleCallScreen> {
  late TextEditingController descriptionController;
  late DateTime callDate;
  late TimeOfDay startTime;
  late TimeOfDay endTime;
  late CallType callType = .video;

  @override
  void initState() {
    super.initState();
    descriptionController = TextEditingController();
    callType = CallType.video;
    callDate = DateTime.now().add(Duration(days: 1));
    final currentTime = TimeOfDay.now();

    startTime = currentTime;
    endTime = TimeOfDay(hour: currentTime.hour + 1, minute: currentTime.minute);
  }

  @override
  void dispose() {
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Schedule Call'),
        leading: IconButton(
          onPressed: () {
            context.pop();
          },
          icon: Icon(Icons.close),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Gap(16),
            Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                Text("${widget.username} call", style: AppText.bodyBase),
                InkWell(
                  onTap: () {
                    context.pop();
                  },
                  child: Text(
                    "Go to Chat",
                    style: AppText.smallText.copyWith(
                      color: AppColors.primaryColor,
                    ),
                  ),
                ),
              ],
            ),
            Gap(8),
            CreateScheduledCallWidget(
              onCallDateChanged: (callDate) {
                this.callDate = callDate;
              },
              onCallTypeChanged: (callType) {
                this.callType = callType;
              },
              onEndTimeChanged: (endTime) {
                this.endTime = endTime;
              },
              onStartTimeChanged: (startTime) {
                this.startTime = startTime;
              },
              callDate: callDate,
              callType: callType,
              endTime: endTime,
              startTime: startTime,
            ),
            Gap(16),
            AppTextField(
              hintText: "Enter description (Optional)",
              minlines: 6,
              maxlines: 6,
              controller: descriptionController,
            ),
            Spacer(),
            SafeArea(
              child: Column(
                spacing: 22,
                children: [
                  BlocConsumer<ScheduleCallBloc, ScheduleCallBlocState>(
                    listener: (context, state) async {
                      if (state.stateStatus == .success) {
                        await showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          shape: RoundedRectangleBorder(
                            borderRadius: .only(
                              topLeft: .circular(45),
                              topRight: .circular(45),
                            ),
                          ),
                          builder: (context) {
                            return SuccessfulScheduleCallBottomSheet(
                              callDate: callDate,
                              callType: callType,
                              description: descriptionController.text,
                              endTime: endTime,
                              startTime: startTime,
                            );
                          },
                        );
                        if (context.mounted) {
                          context.pop();
                        }
                      }
                    },
                    builder: (context, state) {
                      return AppPrimaryButton(
                        onTap: () {
                          context.read<ScheduleCallBloc>().scheduleCall(
                            userId: widget.userId,
                            callDate: callDate,
                            startTime: startTime,
                            endTime: endTime,
                            callType: callType,
                            context: context,
                            description: descriptionController.text.trim(),
                          );
                        },
                        child: state.stateStatus == .loading
                            ? SpinKitFadingCircle(
                                color: AppColors.brandWhite,
                                size: 25,
                              )
                            : Text("Schedule call", style: AppText.buttonText),
                      );
                    },
                  ),
                  AppSecondaryButton(
                    onTap: () async {
                      final answer = await showDialog<bool>(
                        context: context,
                        builder: (context) {
                          return DiscardDialog();
                        },
                      );

                      if (answer == true && context.mounted) {
                        context.pop();
                      }
                    },
                    color: AppColors.error,
                    child: Text(
                      "Discard",
                      style: AppText.secButtonText.copyWith(
                        color: AppColors.error,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Gap(16),
          ],
        ),
      ),
    );
  }
}
