import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/show_toast.dart';

import '../../../../core/utils/show_time_picker.dart';
import '../../../../core/utils/timeof_day_extension.dart';
import '../../bloc/call_bloc/call_bloc_state.dart';

class CreateScheduledCallWidget extends StatefulWidget {
  final CallType? callType;
  final TimeOfDay? startTime;
  final TimeOfDay? endTime;
  final DateTime? callDate;

  final Function(DateTime callDate)? onCallDateChanged;
  final Function(TimeOfDay startTime)? onStartTimeChanged;
  final Function(TimeOfDay endTime)? onEndTimeChanged;
  final Function(CallType callType)? onCallTypeChanged;

  const CreateScheduledCallWidget({
    super.key,
    this.callType,
    this.onCallTypeChanged,
    this.callDate,
    this.endTime,
    this.onCallDateChanged,
    this.onEndTimeChanged,
    this.onStartTimeChanged,
    this.startTime,
  });

  @override
  State<CreateScheduledCallWidget> createState() =>
      _CreateScheduledCallWidgetState();
}

class _CreateScheduledCallWidgetState extends State<CreateScheduledCallWidget> {
  late CallType callType;
  late DateTime callDate;

  @override
  void initState() {
    super.initState();
    callType = widget.callType ?? CallType.video;
    callDate = widget.callDate ?? DateTime.now().add(Duration(days: 1));
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: .symmetric(horizontal: 20, vertical: 17),
      decoration: BoxDecoration(
        color: Color(0xffF5FAFF),
        borderRadius: .circular(7),
        border: .all(color: Color(0xffB9D8FC)),
      ),
      child: Column(
        spacing: 24,
        crossAxisAlignment: .start,
        children: [
          InkWell(
            onTap: widget.onCallDateChanged != null
                ? () async {
                    final selectedDate = await showDatePicker(
                      context: context,
                      firstDate: DateTime.now(),
                      lastDate: DateTime(DateTime.now().year + 20),
                    );
                    if (selectedDate != null) {
                      setState(() {
                        callDate = selectedDate;
                      });
                      widget.onCallDateChanged!(callDate);
                    }
                  }
                : null,
            child: Row(
              spacing: 8,
              children: [
                Text("Call Date:"),
                SvgPicture.asset(
                  'assets/svgs/calendar.svg',
                  colorFilter: .mode(AppColors.primaryColor, .srcIn),
                ),
                Text(DateFormat("MMM dd, yyyy").format(callDate)),
              ],
            ),
          ),
          ScheduleCallTime(
            endTime: widget.endTime,
            startTime: widget.startTime,
            onEndTimeChanged: widget.onEndTimeChanged,
            onStartTimeChanged: widget.onStartTimeChanged,
          ),
          Row(
            mainAxisAlignment: .spaceBetween,
            children: [
              Text("Call Type"),
              InkWell(
                onTap: widget.onCallTypeChanged != null
                    ? () {
                        setState(() {
                          callType = callType == .audio ? .video : .audio;
                        });
                        widget.onCallTypeChanged!(callType);
                      }
                    : null,
                child: Row(
                  children: [
                    SvgPicture.asset(
                      switch (callType) {
                        .video => 'assets/svgs/video.svg',
                        .audio => 'assets/svgs/call.svg',
                        _ => 'assets/svgs/video.svg',
                      },
                      colorFilter: .mode(AppColors.primaryColor, .srcIn),
                      height: 16,
                    ),
                    Gap(8),
                    Text(switch (callType) {
                      .audio => "Voice",
                      .video => "Video",
                      _ => "Video",
                    }, style: AppText.bodyBase),
                    Gap(8),
                    SvgPicture.asset('assets/svgs/swap.svg'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ScheduleCallTime extends StatefulWidget {
  final TimeOfDay? startTime;
  final TimeOfDay? endTime;
  final Function(TimeOfDay startTime)? onStartTimeChanged;
  final Function(TimeOfDay endTime)? onEndTimeChanged;

  const ScheduleCallTime({
    super.key,
    this.endTime,
    this.startTime,
    this.onEndTimeChanged,
    this.onStartTimeChanged,
  });

  @override
  State<ScheduleCallTime> createState() => _ScheduleCallTimeState();
}

class _ScheduleCallTimeState extends State<ScheduleCallTime> {
  late TimeOfDay startTime;
  late TimeOfDay endTime;

  @override
  void initState() {
    super.initState();
    final currentTime = TimeOfDay.now();

    startTime = widget.startTime ?? currentTime;
    endTime = TimeOfDay(hour: currentTime.hour + 1, minute: currentTime.minute);
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 10,
      children: [
        Expanded(
          child: InkWell(
            onTap: widget.onStartTimeChanged != null
                ? () async {
                    final selectTime = await showAdaptiveTimePicker(
                      context: context,
                      initialTime: startTime,
                    );

                    if (selectTime != null) {
                      setState(() {
                        startTime = selectTime;
                      });
                      widget.onStartTimeChanged!(startTime);
                    }
                  }
                : null,
            child: Row(
              spacing: 8,
              children: [
                Text("Start Time:"),
                Flexible(
                  child: Text(
                    startTime.formatTimeOfDay(context),
                    style: AppText.tinyText,
                  ),
                ),
              ],
            ),
          ),
        ),
        Expanded(
          child: InkWell(
            onTap: widget.onEndTimeChanged != null
                ? () async {
                    final selectTime = await showAdaptiveTimePicker(
                      context: context,
                      initialTime: endTime,
                    );

                    if (selectTime != null) {
                      if (selectTime.isBefore(startTime)) {
                        showInfoMessage("End time cannot be before start time");
                        return;
                      }
                      setState(() {
                        endTime = selectTime;
                      });
                      widget.onEndTimeChanged!(endTime);
                    }
                  }
                : null,
            child: Row(
              mainAxisAlignment: .end,
              spacing: 8,
              children: [
                Text("End Time:"),
                Flexible(
                  child: Text(
                    endTime.formatTimeOfDay(context),
                    style: AppText.tinyText,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
