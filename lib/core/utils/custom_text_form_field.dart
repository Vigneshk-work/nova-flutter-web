import 'package:flutter/material.dart';
import 'package:novo_website/core/themes/app_font_size.dart';
import 'package:novo_website/core/utils/gap.dart';

class CustomTextFormField extends StatelessWidget {
  final String heading;
  final TextEditingController? controller;
  final double? gapSize;
  final int? maxLines;
  final ValueChanged<String>? onChanged;
  final TextInputType? keyboardType;
  const CustomTextFormField({
    super.key,
    required this.heading,
    this.controller,
    this.gapSize,
    this.maxLines,
    this.onChanged,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    final textFormFieldBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(
        color: Colors.white,
        width: 1,
        style: BorderStyle.solid,
      ),
    );

    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          cursorColor: Theme.of(context).primaryColor,
          decoration: InputDecoration(
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
            disabledBorder: textFormFieldBorder,
            enabledBorder: textFormFieldBorder,
            border: textFormFieldBorder,
            hoverColor: Theme.of(context).primaryColor,
            fillColor: const Color.fromRGBO(53, 72, 129, 0.72),
            focusColor: const Color.fromRGBO(53, 72, 129, 0.72),
            filled: true,
            hintText: heading,
            hintStyle: Theme.of(context)
                .textTheme
                .headlineSmall!
                .copyWith(fontSize: AppFontSize.s16, color: Colors.white),
          ),
          controller: controller,
          maxLines: maxLines ?? 1,
          onChanged: onChanged,
          keyboardType: keyboardType,
          style: Theme.of(context)
              .textTheme
              .headlineSmall!
              .copyWith(fontSize: AppFontSize.s16),
        ),
        Gap(H: gapSize ?? 15),
      ],
    );
  }
}
