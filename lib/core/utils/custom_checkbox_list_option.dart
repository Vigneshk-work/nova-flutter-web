// import 'package:flutter/material.dart';
// import 'package:novo_app/core/themes/app_font_size.dart';
//
// class CustomCheckBoxListOption extends StatelessWidget {
//   final String title;
//   final bool value;
//   final ValueChanged<bool?> onChanged;
//   final String? subtitle;
//   final Color? activeColor;
//   final ListTileControlAffinity controlAffinity;
//   final double letterSpacing;
//
//   const CustomCheckBoxListOption({
//     super.key,
//     required this.title,
//     required this.value,
//     required this.onChanged,
//     this.letterSpacing = 0.0,
//     this.subtitle,
//     this.activeColor,
//     this.controlAffinity = ListTileControlAffinity.leading,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return CheckboxListTile(
//       title: Text(
//         title,
//         style: Theme.of(context)
//             .textTheme
//             .displaySmall!
//             .copyWith(fontSize: AppFontSize.s14, letterSpacing: letterSpacing),
//       ),
//       subtitle: subtitle != null
//           ? Text(
//               subtitle!,
//               style: const TextStyle(fontSize: AppFontSize.s12),
//             )
//           : null,
//       value: value,
//       onChanged: onChanged,
//       activeColor: activeColor,
//       controlAffinity: controlAffinity,
//       contentPadding: const EdgeInsets.all(0),
//       checkColor: Theme.of(context).primaryColor,
//       fillColor: const WidgetStatePropertyAll(Colors.white),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:novo_website/core/themes/app_font_size.dart';

import '../themes/theme_bloc.dart';
import '../themes/themes.dart';

class CustomCheckBoxListOption extends StatelessWidget {
  final RichText? richTitle;
  final String? title;
  final bool value;
  final ValueChanged<bool?> onChanged;
  final String? subtitle;
  final Color? activeColor;
  final ListTileControlAffinity controlAffinity;
  final double letterSpacing;
  final bool signup;

  const CustomCheckBoxListOption({
    super.key,
    this.richTitle,
    this.title,
    required this.value,
    required this.onChanged,
    this.letterSpacing = 0.0,
    this.subtitle,
    this.activeColor,
    this.signup = false,
    this.controlAffinity = ListTileControlAffinity.leading,
  }) : assert(richTitle != null || title != null,
            'Either richTitle or title must be provided');

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (context, themeState) {
        final isDarkMode =
            signup ? false : themeState.themeData == AppThemes.darkTheme;

        return CheckboxListTile(
          title: richTitle ??
              Text(
                title!,
                style: Theme.of(context).textTheme.displaySmall!.copyWith(
                    fontSize: AppFontSize.s14,
                    letterSpacing: letterSpacing,
                    color: isDarkMode ? Colors.white : Colors.black45),
              ),
          subtitle: subtitle != null
              ? Text(
                  subtitle!,
                  style: const TextStyle(fontSize: AppFontSize.s12),
                )
              : null,
          value: value,
          onChanged: onChanged,
          activeColor: activeColor,
          controlAffinity: controlAffinity,
          contentPadding: const EdgeInsets.all(0),
          checkColor: Theme.of(context).primaryColor,
          fillColor: const WidgetStatePropertyAll(Colors.white),
        );
      },
    );
  }
}
