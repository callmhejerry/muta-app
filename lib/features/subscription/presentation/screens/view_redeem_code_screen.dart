import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/app_logger.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/features/subscription/bloc/view_gift_code_bloc/view_gift_code_bloc.dart';

import '../../../home/blocs/user_bottom_navigation_bloc/user_bottom_navigation_bloc.dart';
import '../../bloc/view_gift_code_bloc/view_gift_code_bloc_state.dart';

class ViewRedeemCodeScreen extends StatefulWidget {
  static const name = 'view-redeem-code-screen';
  static const path = '/view-redeem-code-screen';

  final String paystackReferenceCode;

  const ViewRedeemCodeScreen({super.key, required this.paystackReferenceCode});

  @override
  State<ViewRedeemCodeScreen> createState() => _ViewRedeemCodeScreenState();
}

class _ViewRedeemCodeScreenState extends State<ViewRedeemCodeScreen> {
  ViewGiftCodeBloc get bloc => context.read();

  @override
  void initState() {
    super.initState();
    if (widget.paystackReferenceCode.isNotEmpty) {
      bloc.verifyGiftPayment(paystackReference: widget.paystackReferenceCode);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Gift code"),
        leading: IconButton(
          onPressed: () {
            if (bloc.state.stateStatus == .success) {
              context.read<UserBottomNavigationBloc>().onTap(
                context: context,
                index: 0,
              );
            } else {
              context.pop();
            }
          },
          icon: Icon(Icons.arrow_back),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: BlocBuilder<ViewGiftCodeBloc, ViewGiftCodeBlocState>(
          builder: (context, state) {
            switch (state.stateStatus) {
              case .loading:
                return Center(
                  child: SpinKitFadingCircle(
                    color: AppColors.primaryColor,
                    size: 30,
                  ),
                );
              case .success:
                return Column(
                  children: [
                    Spacer(flex: 37),
                    Text(
                      "Your gift is ready!",
                      textAlign: .center,
                      style: AppText.bodyLarge,
                    ),
                    Spacer(flex: 16),
                    Text(
                      'Your MutaFit gift voucher is ready to be shared. Copy the code below and send it directly to your recipient to unlock their premium fitness journey.',
                      textAlign: .center,
                      style: AppText.smallText,
                    ),
                    Spacer(flex: 10),
                    Image.asset('assets/images/gift-box.png'),
                    Spacer(flex: 40),
                    Text(
                      state.data!.giftCode,
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: AppColors.neutrals,
                        height: 1.5,
                      ),
                    ),
                    Spacer(flex: 40),
                    AppSecondaryButton(
                      child: Text("Copy", style: AppText.secButtonText),
                      onTap: () async {
                        try {
                          await Clipboard.setData(
                            ClipboardData(text: state.data!.giftCode),
                          );
                          showInfoMessage("Gift code as been copied!!!");
                        } catch (e) {
                          AppLogger.e(
                            "Failed to add voucher code to clip board",
                          );
                        }
                      },
                    ),
                    Spacer(flex: 10),
                    AppPrimaryButton(
                      child: Text("Go Home", style: AppText.buttonText),
                      onTap: () {
                        context.read<UserBottomNavigationBloc>().onTap(
                          context: context,
                          index: 0,
                        );
                      },
                    ),
                    Spacer(flex: 54),
                  ],
                );
              case .error:
                return Center(
                  child: Column(
                    mainAxisAlignment: .center,
                    mainAxisSize: .min,
                    spacing: 10,
                    children: [
                      Text(
                        state.errorMessage ?? "Something went wrong",
                        textAlign: .center,
                      ),
                      FilledButton(
                        onPressed: () {
                          bloc.verifyGiftPayment(
                            paystackReference: widget.paystackReferenceCode,
                          );
                        },
                        child: Text('Try again'),
                      ),
                    ],
                  ),
                );
              default:
                return SizedBox();
            }
          },
        ),
      ),
    );
  }
}
