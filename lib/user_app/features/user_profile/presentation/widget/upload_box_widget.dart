import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/utils/string_extension.dart';
import 'package:muta_app/shared_features/shared/service/file_picker_service.dart';

class UploadBox extends StatelessWidget {
  final String title;
  final PickedFile? file;
  final void Function()? onTap;
  final ValueNotifier<double>? uploadProgress;
  final bool isPicking;
  const UploadBox({
    super.key,
    required this.title,
    required this.file,
    this.onTap,
    this.isPicking = true,
    this.uploadProgress,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 148,
        padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
        width: double.infinity,
        foregroundDecoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Color(0xffD1D5DB), width: 1.5),
        ),
        decoration: BoxDecoration(
          color: Color(0xffF3F4F6),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          spacing: 9,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.w500,
                color: AppColors.neutrals,
                fontSize: 12,
              ),
            ),
            if (isPicking)
              Center(
                child: SpinKitFadingCircle(
                  color: AppColors.primaryColor,
                  size: 24,
                ),
              )
            else if (file != null)
              Column(
                spacing: 4,
                children: [
                  Icon(Icons.file_open_rounded, size: 40),
                  Row(
                    spacing: 10,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        file!.name.truncateFileName(),
                        style: TextStyle(fontSize: 12),
                      ),
                      if (uploadProgress != null)
                        SizedBox.square(
                          dimension: 12,
                          child: ValueListenableBuilder(
                            valueListenable: uploadProgress!,
                            builder: (context, value, child) {
                              return CircularProgressIndicator(
                                value: value,
                                color: AppColors.primaryColor,
                                strokeWidth: 3,
                              );
                            },
                          ),
                        ),
                    ],
                  ),
                ],
              )
            else
              SvgPicture.asset('assets/svgs/upload.svg'),
          ],
        ),
      ),
    );
  }
}
