import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:spring_slumber_app/src/shared/adaptive/adaptive_platform.dart';
import 'package:spring_slumber_app/src/shared/theme/app_theme.dart';

class AdaptiveTimePicker {
  static Future<TimeOfDay?> show({
    required BuildContext context,
    TimeOfDay? initialTime,
    String? helpText,
    String? cancelText,
    String? confirmText,
    String? hourLabelText,
    String? minuteLabelText,
    bool useRootNavigator = true,
    RouteSettings? routeSettings,
    TransitionBuilder? builder,
  }) {
    final platform = currentAdaptivePlatform();
    final effectiveInitialTime = initialTime ?? TimeOfDay.now();

    if (platform.isApple) {
      DateTime selected = DateTime(
        2024,
        1,
        1,
        effectiveInitialTime.hour,
        effectiveInitialTime.minute,
      );
      return showCupertinoModalPopup<TimeOfDay>(
        context: context,
        builder: (context) => Container(
          height: 300,
          color: CupertinoTheme.of(context).barBackgroundColor,
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CupertinoButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text(cancelText ?? 'Cancel'),
                  ),
                  CupertinoButton(
                    onPressed: () => Navigator.pop(
                      context,
                      TimeOfDay(hour: selected.hour, minute: selected.minute),
                    ),
                    child: Text(
                      confirmText ?? 'Done',
                      style: const TextStyle(
                        fontWeight: AppTextStyles.semibold,
                      ),
                    ),
                  ),
                ],
              ),
              Expanded(
                child: CupertinoDatePicker(
                  mode: CupertinoDatePickerMode.time,
                  initialDateTime: selected,
                  minuteInterval: 1,
                  onDateTimeChanged: (date) => selected = date,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return showTimePicker(
      context: context,
      initialTime: effectiveInitialTime,
      helpText: helpText,
      cancelText: cancelText,
      confirmText: confirmText,
      hourLabelText: hourLabelText,
      minuteLabelText: minuteLabelText,
      useRootNavigator: useRootNavigator,
      routeSettings: routeSettings,
      builder: builder,
    );
  }
}
