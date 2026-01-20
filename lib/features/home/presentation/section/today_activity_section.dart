// import 'package:flutter/material.dart';
// import 'package:gap/gap.dart';
// import 'package:muta_app/core/enums/state_status.dart';
// import 'package:muta_app/core/theme/app_text.dart';
// import 'package:muta_app/features/coach/bloc/coach_overview_bloc/coach_overview_bloc_state.dart';
// import 'package:provider/provider.dart';
// import 'package:shimmer/shimmer.dart';

// import '../../../../core/theme/app_colors.dart';
// import '../../blocs/coach_bottom_navigation_bloc/coach_navigation_bloc.dart';

// class TodayActivitySection extends StatelessWidget {
//   final CoachOverviewBlocState state;
//   const TodayActivitySection({super.key, required this.state});

//   @override
//   Widget build(BuildContext context) {
//     if (state.todaysActivity == null &&
//         state.stateStatus == StateStatus.loading) {
//       return Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 20.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Shimmer.fromColors(
//               baseColor: Colors.grey[300]!,
//               highlightColor: Colors.grey[100]!,
//               child: Container(
//                 height: 130,
//                 width: double.infinity,
//                 clipBehavior: Clip.antiAlias,
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(7),
//                 ),
//               ),
//             ),
//             // Gap(24),
//           ],
//         ),
//       );
//     }

//     if (state.todaysActivity == null) {
//       return SizedBox();
//     }

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 20.0),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 "Today's Activity",
//                 style: AppText.smallText.copyWith(fontWeight: FontWeight.w600),
//               ),
//               InkWell(
//                 onTap: () {
//                   context.read<CoachNavigationBloc>().onTap(
//                     context: context,
//                     index: 1,
//                   );
//                 },
//                 child: Text(
//                   "Go to Chat",
//                   style: AppText.smallText.copyWith(
//                     fontWeight: FontWeight.w600,
//                     color: AppColors.primaryColor,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//         Gap(8),
//         Container(
//           padding: EdgeInsets.symmetric(horizontal: 20, vertical: 17),
//           margin: EdgeInsets.symmetric(horizontal: 20.0),
//           decoration: BoxDecoration(
//             color: Color(0xffF5FAFF),
//             borderRadius: BorderRadius.circular(7),
//             border: Border.all(color: AppColors.primaryColor30),
//           ),
//           child: Column(
//             spacing: 16,
//             children: [
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text(
//                     'New Chats Today',
//                     style: AppText.smallText.copyWith(
//                       color: AppColors.neutrals,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                   Text(
//                     state.todaysActivity!.newChats.toString(),
//                     style: AppText.h4.copyWith(
//                       fontSize: 20,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                 ],
//               ),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text(
//                     'Unread Messages',
//                     style: AppText.smallText.copyWith(
//                       color: AppColors.neutrals,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                   Text(
//                     state.todaysActivity!.unreadMessages.toString(),
//                     style: AppText.h4.copyWith(
//                       fontSize: 20,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                 ],
//               ),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text(
//                     'Engagements',
//                     style: AppText.smallText.copyWith(
//                       color: AppColors.neutrals,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),

//                   Text(
//                     '${state.todaysActivity!.calls} calls, ${state.todaysActivity!.chats} chats',
//                     style: AppText.h4.copyWith(
//                       fontSize: 20,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }
