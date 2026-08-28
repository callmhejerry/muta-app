import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/enums/state_status.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/shared_features/chat_sync/bloc/private_chat_sync_bloc/private_chat_sync_bloc.dart';
import 'package:muta_app/shared_features/coach/bloc/coach_overview_bloc/coach_overview_bloc.dart';
import 'package:muta_app/shared_features/coach/bloc/coach_overview_bloc/coach_overview_bloc_state.dart';
import 'package:muta_app/shared_features/coach/bloc/coach_performance_bloc/coach_performance_bloc.dart';
import 'package:muta_app/coach_app/home/presentation/section/coach_client_view.dart';
import 'package:muta_app/user_app/features/home/presentation/widgets/health_nugget_card.dart';
import 'package:muta_app/user_app/features/user_profile/domain/entities/user_entity.dart';
import 'package:muta_app/user_app/features/user_profile/domain/repositories/user_repository.dart';
import 'package:muta_app/locator.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../shared_features/chat_sync/bloc/private_chat_sync_bloc/private_chat_sync_bloc_event.dart';
import '../section/coach_home_view.dart';
import '../section/coach_overview_header.dart';
import '../../../../user_app/features/home/presentation/widgets/coach_overview_tab_bar.dart';

class CoachOverviewScreen extends StatefulWidget {
  const CoachOverviewScreen({super.key});

  @override
  State<CoachOverviewScreen> createState() => _CoachOverviewScreenState();
}

class _CoachOverviewScreenState extends State<CoachOverviewScreen> {
  late final CoachOverviewBloc coachOverviewBloc;
  late final CoachPerformanceBloc coachPerformanceBloc;
  late final PrivateChatSyncBloc privateChatSyncBloc;
  late ValueNotifier<int> tabBarController = ValueNotifier(0);

  late final UserEntity? user;
  @override
  void initState() {
    super.initState();
    coachOverviewBloc = context.read<CoachOverviewBloc>();
    coachPerformanceBloc = context.read<CoachPerformanceBloc>();
    privateChatSyncBloc = context.read<PrivateChatSyncBloc>();
    if (privateChatSyncBloc.state.privateChatSyncStatus ==
            StateStatus.initial ||
        (privateChatSyncBloc.state.privateChatSyncStatus ==
                StateStatus.success ||
            privateChatSyncBloc.state.privateChats.isEmpty)) {
      privateChatSyncBloc.add(PrivateChatSyncBlocEventSyncPrivateChat());
    }
    if (coachOverviewBloc.state.stateStatus == StateStatus.initial) {
      coachOverviewBloc.loadHomeScreen();
    }
    if (coachPerformanceBloc.state.stateStatus == .initial) {
      coachPerformanceBloc.getPerformance();
    }
    user = sl<IUserRepository>().user;
  }

  @override
  void dispose() {
    tabBarController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<CoachOverviewBloc, CoachOverviewBlocState>(
          builder: (context, state) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CoachOverviewHeader(),
                if (state.stateStatus == StateStatus.error)
                  Center(
                    child: Column(
                      spacing: 10,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          state.errorMessage ??
                              "Something went wrong please try again",
                        ),
                        FilledButton(
                          onPressed: () {
                            coachOverviewBloc.loadHomeScreen();
                          },
                          style: FilledButton.styleFrom(
                            backgroundColor: AppColors.primaryColor,
                          ),
                          child: Text("Try again"),
                        ),
                      ],
                    ),
                  ),
                if (state.stateStatus == StateStatus.loading &&
                    state.healthNuggetEntity == null) ...[
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Shimmer.fromColors(
                          baseColor: Colors.grey[300]!,
                          highlightColor: Colors.grey[100]!,
                          child: Container(
                            height: 140,
                            width: double.infinity,
                            clipBehavior: Clip.antiAlias,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(7),
                            ),
                          ),
                        ),
                        Gap(24),
                      ],
                    ),
                  ),
                ],
                if (state.healthNuggetEntity != null) ...[
                  HealthNuggetCard(
                    healthNuggetEntity: state.healthNuggetEntity!,
                  ),
                ],
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20.0,
                    vertical: 24,
                  ),
                  child: CoachOverviewTabBar(
                    tabBarController: tabBarController,
                    tabs: ['Home', "Clients"],
                  ),
                ),

                Expanded(
                  child: BlocBuilder<CoachOverviewBloc, CoachOverviewBlocState>(
                    builder: (context, state) {
                      return RefreshIndicator(
                        onRefresh: () async {
                          await coachOverviewBloc.loadHomeScreen();
                        },
                        child: ValueListenableBuilder(
                          valueListenable: tabBarController,
                          builder: (context, value, child) {
                            switch (value) {
                              case 0:
                                return CoachHomeView();
                              case 1:
                                return CoachClientView();

                              default:
                                return SizedBox();
                            }
                          },
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
