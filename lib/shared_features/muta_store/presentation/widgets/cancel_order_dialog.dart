import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_colors.dart';

class CancelOrderDialog extends StatelessWidget {
  final VoidCallback no;
  final VoidCallback yes;
  const CancelOrderDialog({super.key, required this.no, required this.yes});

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
            'Are you sure you want to\ncancel this order?',
            textAlign: TextAlign.center,
            style: TextStyle(fontWeight: FontWeight.w500, fontSize: 17),
          ),
          Gap(30),
          Row(
            children: [
              Expanded(
                child: InkWell(
                  onTap: no, // was `yes`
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
                      'No',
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
                  onTap: yes,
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
                      'Yes, cancel',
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
