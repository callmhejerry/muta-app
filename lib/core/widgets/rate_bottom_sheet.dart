import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/widgets/app_button.dart';

class RateBottomSheet extends StatefulWidget {
  final String type;
  final Future<dynamic> Function({String? review, required double rating})
  onSubmit;
  final TextEditingController? controller;
  const RateBottomSheet({
    super.key,
    required this.type,
    this.controller,
    required this.onSubmit,
  });

  @override
  State<RateBottomSheet> createState() => _RateBottomSheetState();
}

class _RateBottomSheetState extends State<RateBottomSheet> {
  late final TextEditingController _controller;
  late final ValueNotifier<double?> rating;

  Future? _onSubmitFuture;

  @override
  void initState() {
    super.initState();
    rating = ValueNotifier(null);
    _controller = widget.controller ?? TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    rating.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(45),
          topRight: Radius.circular(45),
        ),
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Spacer(flex: 42),
            Text(
              'Rate ${widget.type}',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Spacer(flex: 11),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Text(
                'Please let\'s know yout honest review about this ${widget.type}',
                textAlign: TextAlign.center,
                style: AppText.bodyBase.copyWith(color: AppColors.neutrals),
              ),
            ),
            Spacer(flex: 23),
            RatingBar(
              initialRating: 0,
              minRating: 0,
              direction: Axis.horizontal,
              allowHalfRating: false,
              itemCount: 5,
              itemPadding: EdgeInsets.symmetric(horizontal: 4.0),
              ratingWidget: RatingWidget(
                full: SvgPicture.asset('assets/svgs/star-filled.svg'),
                half: SvgPicture.asset('assets/svgs/star-filled.svg'),
                empty: SvgPicture.asset('assets/svgs/star-outline.svg'),
              ),
              onRatingUpdate: (rating) {
                this.rating.value = rating;
              },
            ),
            Spacer(flex: 42),
            ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(8),
              child: TextFormField(
                minLines: 3,
                maxLines: 3,
                controller: widget.controller,
                onTapOutside: (event) {
                  FocusManager.instance.primaryFocus?.unfocus();
                },
                style: AppText.bodyBase,
                decoration: InputDecoration(
                  hintStyle: AppText.bodyBase.copyWith(
                    color: Color(0xff9CA3AF),
                  ),
                  hintText: 'Add a note (Optional)',
                  border: InputBorder.none,
                  fillColor: Color(0xffF3F4F6),
                  filled: true,
                ),
              ),
            ),
            Spacer(flex: 41),
            ValueListenableBuilder(
              valueListenable: rating,
              builder: (context, rating, _) {
                return FutureBuilder(
                  future: _onSubmitFuture,
                  builder: (context, asyncSnapshot) {
                    return AppPrimaryButton(
                      showLoading:
                          asyncSnapshot.connectionState ==
                          ConnectionState.waiting,
                      isDisabled: rating == null,
                      onTap: () {
                        if (rating != null) {
                          setState(() {
                            _onSubmitFuture = widget.onSubmit(
                              rating: rating,
                              review: _controller.text,
                            );
                          });
                        }
                      },
                      child: Text("Submit", style: AppText.buttonText),
                    );
                  },
                );
              },
            ),
            Spacer(flex: 4),
          ],
        ),
      ),
    );
  }
}
