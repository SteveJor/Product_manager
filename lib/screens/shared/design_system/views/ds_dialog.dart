import 'package:flutter/material.dart';

import '../utils/dimens.dart';
import 'ds_button.dart';

class DSDialog extends StatelessWidget {
  const DSDialog({
    Key? key,
    this.title,
    this.description,
    this.positiveButtonText,
    this.negativeButtonText,
    this.positiveCallback,
    this.negativeCallback,
    this.backgroundColor,
    this.titleTextStyle,
    this.descriptionTextStyle,
    this.positiveButtonTextStyle,
    this.negativeButtonTextStyle,
    this.forceUpperCaseButtons = true,
    this.isPositiveButtonLoading,
    this.isNegativeButtonLoading,
  })  : assert(title != null || description != null,
            'title or description are required'),
        assert(
          (positiveButtonText != null && positiveCallback != null) ||
              (negativeButtonText != null && negativeCallback != null),
          'positiveButtonText and positiveCallback are required',
        ),
        super(key: key);
  final String? title;
  final String? description;
  final String? positiveButtonText;
  final String? negativeButtonText;
  final VoidCallback? positiveCallback;
  final VoidCallback? negativeCallback;

  final Color? backgroundColor;
  final TextStyle? titleTextStyle;
  final TextStyle? descriptionTextStyle;
  final TextStyle? positiveButtonTextStyle;
  final TextStyle? negativeButtonTextStyle;
  final bool forceUpperCaseButtons;
  final bool? isPositiveButtonLoading;
  final bool? isNegativeButtonLoading;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(Dimens.radiusMedium),
          color: backgroundColor ?? Theme.of(context).colorScheme.surface,
        ),
        child: Padding(
          padding: const EdgeInsets.all(Dimens.marginLarge),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              if (title != null) ...[
                Text(title!, style: titleTextStyle),
                const SizedBox(height: Dimens.marginMedium),
              ],
              if (description != null)
                Text(description!, style: descriptionTextStyle),
              const SizedBox(height: Dimens.marginLarge),
              if (positiveButtonText != null && positiveCallback != null) ...[
                DSPrimaryButton(
                  text: positiveButtonText!,
                  onPressed: positiveCallback,
                  forceUpperCase: forceUpperCaseButtons,
                  isLoading: isPositiveButtonLoading ?? false,
                ),
              ],
              if (negativeButtonText != null && negativeCallback != null) ...[
                const SizedBox(height: Dimens.marginSmall),
                DSTextButton(
                  text: negativeButtonText!,
                  onPressed: negativeCallback,
                  alignment: Alignment.center,
                  forceUpperCase: forceUpperCaseButtons,
                  isLoading: isNegativeButtonLoading ?? false,
                  textStyle: negativeButtonTextStyle,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
