import 'package:flutter/material.dart';
import 'package:scorey/theme/app_spacing.dart';

class DialogHelper {
  static const String adminPassword = '2002';
  static const String contactNumber = '01285436145';

  static ButtonStyle get _primaryButtonStyle => ElevatedButton.styleFrom(
    backgroundColor: Colors.black,
    foregroundColor: Colors.white,
  );

  static ElevatedButton _primaryAction({
    required String label,
    required VoidCallback onPressed,
  }) {
    return ElevatedButton(
      style: _primaryButtonStyle,
      onPressed: onPressed,
      child: Text(label),
    );
  }

  static Future<T?> _showStyledDialog<T>({
    required BuildContext context,
    required Widget content,
    required List<Widget> actions,
  }) {
    return showDialog<T>(
      context: context,
      barrierDismissible: true,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        contentPadding: AppSpacing.dialogContent,
        actionsPadding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          0,
          AppSpacing.lg,
          AppSpacing.lg,
        ),
        content: content,
        actions: actions,
      ),
    );
  }

  static Future<String?> showPasswordDialog(
    BuildContext context, {
    String? errorMessage,
  }) {
    final controller = TextEditingController();

    return _showStyledDialog<String>(
      context: context,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: controller,
            autofocus: true,
            obscureText: true,
            decoration: const InputDecoration(
              labelText: 'Password',
              border: OutlineInputBorder(),
            ),
          ),
          if (errorMessage != null) ...[
            const SizedBox(height: AppSpacing.sm),
            Text(
              errorMessage,
              style: const TextStyle(color: Colors.red, fontSize: 12),
            ),
            Text(
              'Contact Amir - $contactNumber',
              style: const TextStyle(color: Colors.red, fontSize: 12),
            ),
          ],
        ],
      ),
      actions: [
        _primaryAction(
          label: 'Enter',
          onPressed: () => Navigator.of(context).pop(controller.text),
        ),
      ],
    );
  }

  static Future<bool> validatePassword(BuildContext context) async {
    String? errorMessage;

    while (true) {
      final password = await showPasswordDialog(
        context,
        errorMessage: errorMessage,
      );

      if (password == null) {
        return false;
      }
      if (password == adminPassword) {
        return true;
      }

      errorMessage = 'Incorrect password';
    }
  }

  static Future<String?> showTextInputDialog(
    BuildContext context, {
    required String label,
    String? initialValue,
    TextInputType? keyboardType,
  }) {
    final controller = TextEditingController(text: initialValue);

    return _showStyledDialog<String>(
      context: context,
      content: TextField(
        controller: controller,
        autofocus: true,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
      actions: [
        _primaryAction(
          label: 'Save',
          onPressed: () => Navigator.of(context).pop(controller.text),
        ),
      ],
    );
  }

  static Future<(int increment, int decrement)?> showScoreStepDialog(
    BuildContext context, {
    required int initialIncrement,
    required int initialDecrement,
  }) {
    final incrementController = TextEditingController(
      text: initialIncrement.toString(),
    );
    final decrementController = TextEditingController(
      text: initialDecrement.toString(),
    );

    return _showStyledDialog<(int, int)>(
      context: context,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: incrementController,
            autofocus: true,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Increment'),
          ),
          const SizedBox(height: AppSpacing.md),
          TextField(
            controller: decrementController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Decrement'),
          ),
        ],
      ),
      actions: [
        _primaryAction(
          label: 'Save',
          onPressed: () {
            final increment = int.tryParse(incrementController.text.trim());
            final decrement = int.tryParse(decrementController.text.trim());
            if (increment == null || decrement == null) {
              return;
            }
            if (increment <= 0 || decrement <= 0) {
              return;
            }
            Navigator.of(context).pop((increment, decrement));
          },
        ),
      ],
    );
  }

  static Future<bool> showConfirmationDialog(
    BuildContext context, {
    required String message,
  }) async {
    final result = await _showStyledDialog<bool>(
      context: context,
      content: Text(message),
      actions: [
        _primaryAction(
          label: 'Confirm',
          onPressed: () => Navigator.of(context).pop(true),
        ),
      ],
    );

    return result ?? false;
  }

  static void showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }
}
