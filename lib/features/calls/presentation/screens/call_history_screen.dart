import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/features/calls/bloc/call_history_bloc/call_history_bloc.dart';
import 'package:muta_app/features/calls/bloc/call_history_bloc/call_history_bloc_state.dart';
import 'package:muta_app/features/calls/bloc/schedule_call_bloc/schedule_call_bloc.dart';
import 'package:muta_app/features/calls/bloc/schedule_call_bloc/schedule_call_bloc_state.dart';
import 'package:muta_app/features/calls/domain/entity/call_user_entity.dart';
import 'package:muta_app/features/calls/presentation/widgets/call_history_tile.dart';
import 'package:muta_app/features/user_profile/entites/user_entity.dart';
import 'package:muta_app/features/user_profile/model/repository/user_repository.dart';
import 'package:muta_app/locator.dart';

import '../widgets/scheduled_call_widget.dart';

class CallHistoryScreen extends StatefulWidget {
  static const name = "call-history-screen";
  static const path = "/call-history";
  static const coachPath = '/coach/call-history';
  static const coachName = 'coach-call-history-screen';

  const CallHistoryScreen({super.key});

  @override
  State<CallHistoryScreen> createState() => _CallHistoryScreenState();
}

class _CallHistoryScreenState extends State<CallHistoryScreen> {
  late final CallHistoryBloc callHistoryBloc;
  late final UserEntity? currentUser;

  @override
  void initState() {
    super.initState();
    callHistoryBloc = context.read<CallHistoryBloc>();
    callHistoryBloc.getCallHistory();
    currentUser = sl<UserRepository>().user;
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ScheduleCallBloc(callRepository: sl()),
      child: Builder(
        builder: (context) {
          return DefaultTabController(
            length: 2,
            initialIndex: 0,
            animationDuration: Durations.medium1,
            child: Scaffold(
              appBar: AppBar(
                title: Text("Calls"),
                bottom: TabBar(
                  onTap: (value) {
                    if (value == 1) {
                      context.read<ScheduleCallBloc>().getScheduledCalls();
                    }
                  },
                  indicatorColor: AppColors.primaryColor,
                  labelColor: AppColors.primaryColor,
                  labelStyle: AppText.smallText,
                  tabs: [
                    Tab(text: "All Calls"),
                    Tab(text: 'Scheduled Calls'),
                  ],
                ),
              ),
              body: TabBarView(
                children: [
                  AllCallsView(
                    currentUser: currentUser,
                    callHistoryBloc: callHistoryBloc,
                  ),
                  AllScheduledCallsView(),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class AllScheduledCallsView extends StatelessWidget {
  const AllScheduledCallsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ScheduleCallBloc, ScheduleCallBlocState>(
      builder: (context, state) {
        if (state.scheduledCalls.isNotEmpty) {
          return ListView.separated(
            padding: const EdgeInsets.all(20.0),
            itemBuilder: (context, index) {
              final scheduledCall = state.scheduledCalls[index];
              return ScheduleCallWidget(scheduledCallEntity: scheduledCall);
            },
            separatorBuilder: (context, index) => Gap(10),
            itemCount: state.scheduledCalls.length,
          );
        }

        if (state.getScheduledCallsStatus == .success &&
            state.scheduledCalls.isEmpty) {
          return Center(
            child: Padding(
              padding: .symmetric(horizontal: 20),
              child: Text(
                "No scheduled calls yet",
                textAlign: .center,
                style: AppText.smallText,
              ),
            ),
          );
        }

        if (state.getScheduledCallsStatus == .loading) {
          return Center(
            child: SpinKitFadingCircle(color: AppColors.primaryColor, size: 25),
          );
        }

        if (state.getScheduledCallsStatus == .error) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                mainAxisAlignment: .center,
                children: [
                  Text(
                    state.errorMessage ?? "Opps something went wrong",
                    textAlign: .center,
                    style: AppText.smallText,
                  ),
                  TextButton(
                    onPressed: () {
                      context.read<ScheduleCallBloc>().getScheduledCalls();
                    },
                    child: Text("Retry"),
                  ),
                ],
              ),
            ),
          );
        }

        return SizedBox();
      },
    );
  }
}

class AllCallsView extends StatelessWidget {
  const AllCallsView({
    super.key,
    required this.currentUser,
    required this.callHistoryBloc,
  });

  final UserEntity? currentUser;
  final CallHistoryBloc callHistoryBloc;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CallHistoryBloc, CallHistoryBlocState>(
      builder: (context, state) {
        if (state.callHistories != null) {
          if (state.callHistories!.isEmpty) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Center(
                child: Column(
                  spacing: 10,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset('assets/svgs/no-notification.svg'),
                    Text("No call history"),
                  ],
                ),
              ),
            );
          }
          return ListView.builder(
            itemCount: state.callHistories!.length,
            itemBuilder: (context, index) {
              final CallUserEntity caller;
              final callHistory = state.callHistories![index];
              if (currentUser?.id == callHistory.caller.userId) {
                caller = callHistory.receiver;
              } else {
                caller = callHistory.caller;
              }

              return CallHistoryTile(
                caller: caller,
                callHistoryEntity: callHistory,
              );
            },
          );
        }

        if (state.stateStatus == StateStatus.loading) {
          return Padding(
            padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
            child: SpinKitCircle(color: AppColors.primaryColor, size: 25),
          );
        }

        if (state.stateStatus == StateStatus.error) {
          return Center(
            child: Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 16,
                children: [
                  Text(
                    state.errorMessage ?? "Opps something went wrong",
                    textAlign: TextAlign.center,
                  ),
                  FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.primaryColor,
                    ),
                    onPressed: () {
                      callHistoryBloc.getCallHistory();
                    },
                    child: Text("Try again"),
                  ),
                ],
              ),
            ),
          );
        }

        return SizedBox();
      },
    );
  }
}
