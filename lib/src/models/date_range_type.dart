part of '../../modern_form_date_range.dart';

enum DateRangeType {
  dateTimeRange,
  days,
  weeks,
  months,
}

extension DateRangeTypeExtension on DateRangeType? {
  bool get isDurationType {
    switch (this) {
      case DateRangeType.days:
        return true;
      case DateRangeType.weeks:
        return true;
      case DateRangeType.months:
        return true;
      default:
        return false;
    }
  }

  bool get isDateTimeRangeType {
    switch (this) {
      case DateRangeType.dateTimeRange:
        return true;
      default:
        return false;
    }
  }

  /// Nome do tipo na lista de tipos. O texto vem de
  /// [ModernFormDateRangeTexts]; dentro do widget, quem tem a última palavra
  /// continua sendo [DateRangePicker.customDateRangeTypeToElegant].
  String get toElegantString {
    switch (this) {
      case DateRangeType.dateTimeRange:
        return ModernFormDateRangeTexts.typeDateTimeRangeLabel;
      case DateRangeType.days:
        return ModernFormDateRangeTexts.typeDaysLabel;
      case DateRangeType.weeks:
        return ModernFormDateRangeTexts.typeWeeksLabel;
      case DateRangeType.months:
        return ModernFormDateRangeTexts.typeMonthsLabel;
      default:
        return "";
    }
  }

  String get toValueString {
    switch (this) {
      case DateRangeType.dateTimeRange:
        return "dateTimeRange";
      case DateRangeType.days:
        return "days";
      case DateRangeType.weeks:
        return "weeks";
      case DateRangeType.months:
        return "months";
      default:
        return "";
    }
  }

  /// Unidade da duração no SINGULAR ("1 dia"). O texto vem de
  /// [ModernFormDateRangeTexts]; dentro do widget, quem tem a última palavra
  /// continua sendo [DateRangePicker.customDurationToElegantSingular].
  String get toElegantSingular {
    switch (this) {
      case DateRangeType.days:
        return ModernFormDateRangeTexts.daysUnitSingular;
      case DateRangeType.weeks:
        return ModernFormDateRangeTexts.weeksUnitSingular;
      case DateRangeType.months:
        return ModernFormDateRangeTexts.monthsUnitSingular;
      default:
        return "";
    }
  }

  /// Unidade da duração no PLURAL ("30 dias"). O texto vem de
  /// [ModernFormDateRangeTexts]; dentro do widget, quem tem a última palavra
  /// continua sendo [DateRangePicker.customDurationToElegantPlural].
  String get toElegantPlural {
    switch (this) {
      case DateRangeType.days:
        return ModernFormDateRangeTexts.daysUnitPlural;
      case DateRangeType.weeks:
        return ModernFormDateRangeTexts.weeksUnitPlural;
      case DateRangeType.months:
        return ModernFormDateRangeTexts.monthsUnitPlural;
      default:
        return "";
    }
  }
}

extension StringToDateRangeType on String {
  DateRangeType get toDateRangeType {
    switch (this) {
      case "dateTimeRange":
        return DateRangeType.dateTimeRange;
      case "days":
        return DateRangeType.days;
      case "weeks":
        return DateRangeType.weeks;
      case "months":
        return DateRangeType.months;
      default:
        return DateRangeType.dateTimeRange;
    }
  }
}
