import 'package:flutter/widgets.dart';
import 'package:flutter_svg/svg.dart';
import 'package:muta_app/core/theme/app_colors.dart';

class UploadBox extends StatelessWidget {
  final String title;
  const UploadBox({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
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
          SvgPicture.asset('assets/svgs/upload.svg'),
        ],
      ),
    );
  }
}
