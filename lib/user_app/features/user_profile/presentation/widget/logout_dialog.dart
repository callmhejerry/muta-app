import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/shared_features/authentication/domain/usecases/logout_usecase.dart';
import 'package:muta_app/shared_features/authentication/domain/usecases/delete_account_usecase.dart';
import 'package:muta_app/locator.dart';

class LogoutDialog extends StatelessWidget {
  const LogoutDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(19)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Gap(30),
          Text(
            'Are you sure you want to\nlog out?',
            textAlign: TextAlign.center,
            style: TextStyle(fontWeight: FontWeight.w500, fontSize: 17),
          ),
          Gap(30),
          Row(
            children: [
              Expanded(
                child: InkWell(
                  onTap: () {
                    context.pop();
                  },
                  child: Container(
                    height: 45,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      border: Border(
                        right: BorderSide(
                          color: AppColors.neutrals.withValues(alpha: .2),
                          width: 0.5,
                        ),
                      ),
                    ),
                    child: Text(
                      'No, cancel',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Color(0xff4D4D4D),
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: InkWell(
                  onTap: () {
                    sl<LogoutUseCase>().call();
                  },
                  child: Container(
                    height: 40,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      border: Border(
                        left: BorderSide(
                          color: AppColors.neutrals.withValues(alpha: .2),
                          width: 0.5,
                        ),
                      ),
                    ),
                    child: Text(
                      'Yes, sure',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Color(0xffE50606),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          Gap(10),
        ],
      ),
    );
  }
}

class DeleteAccountDialog extends StatelessWidget {
  const DeleteAccountDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(19)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Gap(30),
          Text(
            'Are you sure you want to\ndelete your account?',
            textAlign: TextAlign.center,
            style: TextStyle(fontWeight: FontWeight.w500, fontSize: 17),
          ),
          Gap(30),
          Row(
            children: [
              Expanded(
                child: InkWell(
                  onTap: () {
                    context.pop();
                  },
                  child: Container(
                    height: 45,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      border: Border(
                        right: BorderSide(
                          color: AppColors.neutrals.withValues(alpha: .2),
                          width: 0.5,
                        ),
                      ),
                    ),
                    child: Text(
                      'No, cancel',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Color(0xff4D4D4D),
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: InkWell(
                  onTap: () {
                    sl<DeleteAccountUseCase>().call();
                  },
                  child: Container(
                    height: 40,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      border: Border(
                        left: BorderSide(
                          color: AppColors.neutrals.withValues(alpha: .2),
                          width: 0.5,
                        ),
                      ),
                    ),
                    child: Text(
                      'Yes, sure',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Color(0xffE50606),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          Gap(10),
        ],
      ),
    );
  }
}
