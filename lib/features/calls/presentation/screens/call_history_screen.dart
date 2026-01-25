import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/features/calls/bloc/call_history_bloc/call_history_bloc.dart';
import 'package:muta_app/features/calls/bloc/call_history_bloc/call_history_bloc_state.dart';
import 'package:muta_app/features/calls/domain/entity/call_user_entity.dart';
import 'package:muta_app/features/calls/presentation/widgets/call_history_tile.dart';
import 'package:muta_app/features/user_profile/entites/user_entity.dart';
import 'package:muta_app/features/user_profile/model/repository/user_repository.dart';
import 'package:muta_app/locator.dart';

class CallHistoryScreen extends StatefulWidget {
  static const name = "call-history-screen";
  static const path = "call-history";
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
    return DefaultTabController(
      length: 2,
      initialIndex: 0,
      animationDuration: Durations.medium1,
      child: Scaffold(
        appBar: AppBar(
          title: Text("Calls"),
          bottom: TabBar(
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
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  Container(
                    width: .infinity,
                    padding: .symmetric(horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      borderRadius: .circular(7),
                      color: Color(0xffF5FAFF),
                      border: Border.all(color: AppColors.primaryColor30),
                    ),
                    child: Column(
                      spacing: 16,
                      crossAxisAlignment: .start,
                      children: [
                        Row(
                          crossAxisAlignment: .start,
                          spacing: 14,
                          children: [
                            CircleAvatar(),
                            Expanded(
                              child: Column(
                                spacing: 2,
                                crossAxisAlignment: .start,
                                children: [
                                  Text(
                                    "Invitation to Call",
                                    style: AppText.bodyBase.copyWith(
                                      fontSize: 15,
                                      height: 1.6,
                                    ),
                                  ),
                                  Text(
                                    'Today, 1:00 - 1:30 PM, by Coach Jimmy',
                                    style: AppText.tinyText.copyWith(
                                      height: 1.6,
                                    ),
                                  ),
                                  Text(
                                    "Video Call",
                                    style: AppText.tinyText.copyWith(
                                      height: 1.6,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        Row(
                          spacing: 11,
                          children: [
                            Expanded(
                              child: AppSecondaryButton(
                                onTap: () {},
                                height: 27,
                                color: AppColors.error,
                                child: Text(
                                  "Decline",
                                  style: AppText.tinyText.copyWith(
                                    color: AppColors.error,
                                    fontWeight: .bold,
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              child: AppSecondaryButton(
                                onTap: () {},
                                height: 27,
                                color: AppColors.primaryColor,
                                child: Text(
                                  "Accept",
                                  style: AppText.tinyText.copyWith(
                                    color: AppColors.primaryColor,
                                    fontWeight: .bold,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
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
