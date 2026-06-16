import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:spring_slumber_app/src/shared/adaptive/adaptive_platform.dart';
import 'package:spring_slumber_app/src/shared/theme/app_theme.dart';

class AdaptiveDatePicker {
  static Future<DateTime?> show({
    required BuildContext context,
    DateTime? initialDate,
    DateTime? firstDate,
    DateTime? lastDate,
    DateTime? currentDate,
    DatePickerMode initialDatePickerMode = DatePickerMode.day,
    String? helpText,
    String? cancelText,
    String? confirmText,
    String? fieldHintText,
    String? fieldLabelText,
    bool useRootNavigator = true,
    RouteSettings? routeSettings,
    TransitionBuilder? builder,
    DateTime? restrictedDates,
    DatePickerEntryMode initialEntryMode = DatePickerEntryMode.calendar,
    String? errorInvalidText,
    String? errorFormatText,
    SelectableDayPredicate? selectableDayPredicate,
    Locale? locale,
  }) {
    final platform = currentAdaptivePlatform();
    final now = DateTime.now();
    final effectiveFirstDate = firstDate ?? DateTime(now.year - 100);
    final effectiveLastDate = lastDate ?? DateTime(now.year + 100);
    final effectiveInitialDate = initialDate ?? now;

    if (platform.isApple) {
      DateTime selected = effectiveInitialDate;
      return showCupertinoModalPopup<DateTime>(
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
                    onPressed: () => Navigator.pop(context, selected),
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
                  mode: CupertinoDatePickerMode.date,
                  initialDateTime: effectiveInitialDate,
                  minimumDate: effectiveFirstDate,
                  maximumDate: effectiveLastDate,
                  onDateTimeChanged: (date) => selected = date,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return showDatePicker(
      context: context,
      initialDate: effectiveInitialDate,
      firstDate: effectiveFirstDate,
      lastDate: effectiveLastDate,
      currentDate: currentDate,
      initialDatePickerMode: initialDatePickerMode,
      helpText: helpText,
      cancelText: cancelText,
      confirmText: confirmText,
      fieldHintText: fieldHintText,
      fieldLabelText: fieldLabelText,
      useRootNavigator: useRootNavigator,
      routeSettings: routeSettings,
      builder: builder,
      initialEntryMode: initialEntryMode,
      errorInvalidText: errorInvalidText,
      errorFormatText: errorFormatText,
      selectableDayPredicate: selectableDayPredicate,
      locale: locale,
    );
  }

  static Future<DateTimeRange?> showRange({
    required BuildContext context,
    DateTimeRange? initialDateRange,
    DateTime? firstDate,
    DateTime? lastDate,
    DateTime? currentDate,
    String? helpText,
    String? cancelText,
    String? confirmText,
    String? saveText,
    bool useRootNavigator = true,
    RouteSettings? routeSettings,
    TransitionBuilder? builder,
  }) {
    final now = DateTime.now();
    return showDateRangePicker(
      context: context,
      initialDateRange: initialDateRange,
      firstDate: firstDate ?? DateTime(now.year - 100),
      lastDate: lastDate ?? DateTime(now.year + 100),
      currentDate: currentDate,
      helpText: helpText,
      cancelText: cancelText,
      confirmText: confirmText,
      saveText: saveText,
      useRootNavigator: useRootNavigator,
      routeSettings: routeSettings,
      builder: builder,
    );
  }
}
