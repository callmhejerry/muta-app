import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';

class FitnessInfoTextField extends StatelessWidget {
  final TextEditingController controller;
  final String? title;
  final String hintText;
  final bool isOptional;
  final List<TextInputFormatter>? inputFormatters;
  final TextInputType? keyboardType;
  const FitnessInfoTextField({
    super.key,
    required this.controller,
    required this.hintText,
    required this.title,
    required this.isOptional,
    this.inputFormatters,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: double.infinity,
          alignment: Alignment.center,
          padding: EdgeInsets.symmetric(horizontal: 20),
          height: 61,
          decoration: BoxDecoration(
            color: Color(0xffE7F2FE),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            spacing: 20,
            children: [
              if (title != null)
                Text(
                  title!,
                  style: AppText.bodyBase.copyWith(color: Color(0xff4B5563)),
                ),
              Expanded(
                child: TextField(
                  onTapOutside: (event) {
                    FocusManager.instance.primaryFocus?.unfocus();
                  },
                  inputFormatters: inputFormatters,
                  keyboardType: keyboardType,
                  controller: controller,
                  textAlign: TextAlign.right,
                  style: AppText.bodyLarge.copyWith(color: Colors.black),
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: hintText,
                    hintTextDirection: TextDirection.rtl,
                    hintStyle: AppText.bodyLarge.copyWith(
                      color: Colors.black.withValues(alpha: .16),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        if (isOptional)
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 2),
            decoration: BoxDecoration(
              color: Color(0xffD1D5DB),
              borderRadius: BorderRadius.only(
                bottomRight: Radius.circular(7),
                topLeft: Radius.circular(7),
              ),
            ),
            child: Text(
              'Optional',
              style: TextStyle(
                fontSize: 10,
                color: AppColors.brandBlack,
                fontFamily: 'Inter',
              ),
            ),
          ),
      ],
    );
  }
}

class FitnessInfoDropDownField extends StatefulWidget {
  final List<String> items;
  final String? title;
  final String hintText;
  final bool isOptional;
  final String? value;
  final Function(String value) onSelected;
  const FitnessInfoDropDownField({
    super.key,
    required this.items,
    required this.hintText,
    required this.title,
    required this.isOptional,
    required this.value,
    required this.onSelected,
  });

  @override
  State<FitnessInfoDropDownField> createState() =>
      _FitnessInfoDropDownFieldState();
}

class _FitnessInfoDropDownFieldState extends State<FitnessInfoDropDownField> {
  String? selectedValue;

  @override
  void initState() {
    super.initState();
    selectedValue = widget.value;
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        InkWell(
          onTap: () {
            showDialog(
              context: context,
              builder: (context) {
                return Dialog(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(7),
                  ),
                  backgroundColor: AppColors.primaryColor10,
                  child: ListView.builder(
                    padding: EdgeInsets.symmetric(vertical: 10),
                    itemBuilder:
                        (context, index) => InkWell(
                          onTap: () {
                            setState(() {
                              selectedValue = widget.items[index];
                            });
                            widget.onSelected(selectedValue!);
                            context.pop();
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 12,
                            ),
                            child: Text(
                              widget.items[index],
                              style: AppText.bodyLarge.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),

                    itemCount: widget.items.length,
                  ),
                );
              },
            );
          },
          child: Container(
            width: double.infinity,
            alignment: Alignment.center,
            padding: EdgeInsets.symmetric(horizontal: 20),
            height: 61,
            decoration: BoxDecoration(
              color: Color(0xffE7F2FE),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                if (widget.title != null)
                  Text(
                    widget.title!,
                    style: AppText.bodyBase.copyWith(color: Color(0xff4B5563)),
                  ),
                Gap(10),
                Icon(Icons.keyboard_arrow_down),
                Gap(20),
                Expanded(
                  child:
                      selectedValue != null
                          ? Text(
                            selectedValue!,
                            textAlign: TextAlign.right,
                            style: AppText.bodyLarge.copyWith(
                              color: Colors.black,
                            ),
                          )
                          : Text(
                            widget.hintText,
                            textAlign: TextAlign.right,
                            style: AppText.bodyLarge.copyWith(
                              color: Colors.black.withValues(alpha: .16),
                            ),
                          ),
                ),
              ],
            ),
          ),
        ),
        if (widget.isOptional)
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 2),
            decoration: BoxDecoration(
              color: Color(0xffD1D5DB),
              borderRadius: BorderRadius.only(
                bottomRight: Radius.circular(7),
                topLeft: Radius.circular(7),
              ),
            ),
            child: Text(
              'Optional',
              style: TextStyle(
                fontSize: 10,
                color: AppColors.brandBlack,
                fontFamily: 'Inter',
              ),
            ),
          ),
      ],
    );
  }
}
