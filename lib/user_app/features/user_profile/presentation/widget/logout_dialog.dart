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

/// Confirms and permanently deletes the account (#5).
/// Previously "Delete account" opened the logout dialog.
class DeleteAccountDialog extends StatefulWidget {
  const DeleteAccountDialog({super.key});

  @override
  State<DeleteAccountDialog> createState() => _DeleteAccountDialogState();
}

class _DeleteAccountDialogState extends State<DeleteAccountDialog> {
  bool _loading = false;
  String? _error;

  Future<void> _delete() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final navigator = Navigator.of(context);
      await sl<DeleteAccountUseCase>().call();
      if (navigator.mounted && navigator.canPop()) navigator.pop();
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = e.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(19)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Gap(30),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              'Delete your account?',
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 17),
            ),
          ),
          const Gap(10),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              'This permanently removes your profile, progress, plans and '
              'history. Any active subscription will stop renewing. '
              'This cannot be undone.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: Color(0xff6B7280)),
            ),
          ),
          if (_error != null) ...[
            const Gap(10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                _error!,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 13, color: Color(0xffE50606)),
              ),
            ),
          ],
          const Gap(24),
          Row(
            children: [
              Expanded(
                child: InkWell(
                  onTap: _loading ? null : () => Navigator.of(context).pop(),
                  child: Container(
                    height: 48,
                    alignment: Alignment.center,
                    child: const Text(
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
                  onTap: _loading ? null : _delete,
                  child: Container(
                    height: 48,
                    alignment: Alignment.center,
                    child: _loading
                        ? const SizedBox.square(
                            dimension: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Color(0xffE50606),
                            ),
                          )
                        : const Text(
                            'Yes, delete',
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
          const Gap(10),
        ],
      ),
    );
  }
}
