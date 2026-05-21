import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

enum ButtonVariant {
  primary,
  secondary,
  outlined,
  text,
}

class AppButton extends StatelessWidget {

  final String label;
  final VoidCallback? onPressed;

  final bool isLoading;
  final bool isDisabled;

  final IconData? icon;

  final ButtonVariant variant;

  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.isDisabled = false,
    this.icon,
    this.variant = ButtonVariant.primary,
  });

  @override
  Widget build(BuildContext context) {

    final bool disabled = isDisabled || isLoading;

    switch (variant) {

      case ButtonVariant.secondary:
        return _buildElevatedButton(
          backgroundColor: AppColors.secondary,
          foregroundColor: Colors.white,
          disabled: disabled,
        );

      case ButtonVariant.outlined:
        return SizedBox(
          width: double.infinity,

          child: OutlinedButton.icon(

            onPressed: disabled ? null : onPressed,

            icon: icon != null
                ? Icon(icon)
                : const SizedBox(),

            label: _buildChild(),

            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.primary,
              side: const BorderSide(
                color: AppColors.primary,
              ),
              minimumSize: const Size(double.infinity, 50),
            ),
          ),
        );

      case ButtonVariant.text:
        return TextButton.icon(

          onPressed: disabled ? null : onPressed,

          icon: icon != null
              ? Icon(icon)
              : const SizedBox(),

          label: _buildChild(),
        );

      case ButtonVariant.primary:
      default:
        return _buildElevatedButton(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          disabled: disabled,
        );
    }
  }

  Widget _buildElevatedButton({
    required Color backgroundColor,
    required Color foregroundColor,
    required bool disabled,
  }) {

    return SizedBox(

      width: double.infinity,

      child: ElevatedButton.icon(

        onPressed: disabled ? null : onPressed,

        icon: icon != null
            ? Icon(icon)
            : const SizedBox(),

        label: _buildChild(),

        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: foregroundColor,
          minimumSize: const Size(double.infinity, 50),
        ),
      ),
    );
  }

  Widget _buildChild() {

    if(isLoading) {

      return const SizedBox(
        height: 20,
        width: 20,

        child: CircularProgressIndicator(
          strokeWidth: 2,
          color: Colors.white,
        ),
      );
    }

    return Text(label);
  }
}