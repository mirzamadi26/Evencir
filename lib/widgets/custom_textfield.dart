import 'package:evencir_task/utils/app_colors.dart';
import 'package:evencir_task/utils/app_text_styles.dart';
import 'package:evencir_task/utils/ui_gaps.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomSearchField extends StatelessWidget {
  CustomSearchField({
    super.key,
    this.alignment,
    this.width,
    this.margin,
    this.controller,
    this.backgroundColor = AppColors.whiteColor,

    this.autofocus = false,
    this.showEditIcon = false,
    this.onEditTap,
    this.onTap,
    this.textStyle,
    this.labelStyle,
    this.maxLength,
    this.obscureText = false,
    this.labelFieldSpace = 10,
    this.textInputAction = TextInputAction.next,
    this.textInputType = TextInputType.text,
    this.maxLines,
    this.hintText,
    this.hintStyle,
    this.prefix,
    this.prefixConstraints,
    this.suffix,
    this.suffixConstraints,
    this.contentPadding,
    this.borderDecoration,
    this.fillColor,
    this.borderColor = AppColors.primaryColor,
    this.filled = true,
    this.inputFormatters,
    this.validator,
    this.isViewMode = false,
    this.onChanged,
  });

  final Alignment? alignment;

  final double? width;

  final EdgeInsetsGeometry? margin;

  final TextEditingController? controller;

  final void Function()? onEditTap;
  final double labelFieldSpace;

  final bool? autofocus;
  final void Function()? onTap;
  final TextStyle? textStyle;

  final bool? obscureText;
  final bool showEditIcon;

  final TextInputAction? textInputAction;

  final TextInputType? textInputType;

  final int? maxLines;
  final int? maxLength;
  final Color borderColor;

  final String? hintText;

  final TextStyle? hintStyle;
  final TextStyle? labelStyle;

  final Widget? prefix;

  final BoxConstraints? prefixConstraints;

  final Widget? suffix;

  final BoxConstraints? suffixConstraints;

  final EdgeInsets? contentPadding;
  final Color? backgroundColor;

  final InputBorder? borderDecoration;

  final Color? fillColor;

  final bool? filled;

  final FormFieldValidator<String>? validator;

  final bool isViewMode;
  List<TextInputFormatter>? inputFormatters;
  final void Function(String)? onChanged;

  @override
  Widget build(BuildContext context) {
    return alignment != null
        ? Align(
          alignment: alignment ?? Alignment.center,
          child: textFormFieldWidget,
        )
        : textFormFieldWidget;
  }

  Widget get textFormFieldWidget => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Container(
        decoration: BoxDecoration(
          color: AppColors.whiteColor,

          borderRadius: BorderRadius.circular(5),
        ),
        child: TextFormField(
          readOnly: isViewMode,
          autovalidateMode: AutovalidateMode.disabled,
          controller: controller,

          maxLength: maxLength,
          onTap: onTap,
          style: textStyle ?? AppTextStyles.getPoppins(12.sp, 4.weight),
          obscureText: obscureText!,
          obscuringCharacter: '*',
          inputFormatters: inputFormatters,
          textInputAction: textInputAction,
          keyboardType: textInputType,
          maxLines: maxLines ?? 1,
          cursorColor: AppColors.primaryColor,
          decoration: decoration,
          onChanged: onChanged,
          validator: validator,
        ),
      ),
    ],
  );

  InputDecoration get decoration => InputDecoration(
    floatingLabelBehavior: FloatingLabelBehavior.always,
    floatingLabelAlignment: FloatingLabelAlignment.start,
    hintText: hintText ?? "",

    hintStyle:
        hintStyle ??
        AppTextStyles.getPoppins(
          12.sp,
          4.weight,
          AppColors.primaryColor.withOpacity(0.6),
        ),
    prefixIcon: prefix,

    prefixIconConstraints: prefixConstraints,

    suffixIcon: suffix,
    suffixIconConstraints: suffixConstraints,
    isDense: true,

    contentPadding:
        contentPadding ??
        EdgeInsets.only(top: 8, right: 15, bottom: 8, left: 12),
    filled: true,
    fillColor: fillColor ?? AppColors.whiteColor,
    // filled: filled,
    // border: InputBorder.none,
    border:
        borderDecoration ??
        OutlineInputBorder(
          borderSide: BorderSide(color: borderColor, width: 1.0),
          borderRadius: BorderRadius.circular(5),
        ),
    enabledBorder:
        borderDecoration ??
        OutlineInputBorder(
          borderSide: BorderSide(color: borderColor, width: 1.0),
          borderRadius: BorderRadius.circular(5),
        ),
    focusedBorder:
        borderDecoration ??
        OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: BorderSide(color: borderColor, width: 1.0),
        ),
  );
}
