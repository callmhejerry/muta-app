import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../bloc/manage_subcription_bloc/manage_subcription_bloc.dart';
import '../../bloc/manage_subcription_bloc/manage_subscription_bloc_state.dart';
import '../../data/models/subscription_stat_response_model.dart';
import 'gift_sent_screen.dart';

class GiftReceivedScreen extends StatelessWidget {
  const GiftReceivedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Gifts Received"),
        leading: IconButton(
          onPressed: () {
            context.pop();
          },
          icon: Icon(Icons.arrow_back),
        ),
      ),
      body:
          BlocSelector<
            ManageSubcriptionBloc,
            ManageSubscriptionBlocState,
            SubscriptionStatResponseModel?
          >(
            selector: (state) {
              return state.subscriptionStatResponseModel;
            },
            builder: (context, model) {
              if (model == null || model.coupons.giftReceived.isEmpty) {
                return const Center(child: Text("No gifts received yet"));
              }
              return ListView.separated(
                padding: .all(20),
                itemBuilder: (context, index) {
                  final gift = model.coupons.giftReceived[index];

                  return GiftCard(
                    couponCode: gift.code,
                    giftedTo:
                        "${gift.giftedByUserId.firstName} ${gift.giftedByUserId.lastName}",
                    giftedToEmail: gift.recipientEmail,
                    giftedToPhone: gift.phoneNumber,
                    expiresAt: gift.expiresAt,
                    used: gift.used,
                    date: DateFormat(
                      "MMM dd, yyyy",
                    ).format(DateTime.parse(gift.createdAt!)),
                  );
                },
                separatorBuilder: (context, index) => Gap(16),
                itemCount: model.coupons.giftReceived.length,
              );
            },
          ),
    );
  }
}
