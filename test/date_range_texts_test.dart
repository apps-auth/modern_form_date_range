import 'package:flutter_test/flutter_test.dart';
import 'package:modern_form_date_range/modern_form_date_range.dart';

/// Os textos fixos do seletor passaram a ter ponto único
/// ([ModernFormDateRangeTexts]), para a tela que está em outro idioma não
/// mostrar rótulo em português. Estes testes fixam as duas metades desse
/// contrato:
///
/// 1. SEM nada configurado, o pacote entrega EXATAMENTE os textos que sempre
///    entregou: é o que todo app que consome o pacote continua vendo.
/// 2. COM o campo configurado pelo host, o texto troca em todos os pontos que
///    o leem, e os parâmetros do widget continuam ganhando do campo.
void main() {
  tearDown(() {
    ModernFormDateRangeTexts.dateRangeFieldLabel = "Intervalo de datas";
    ModernFormDateRangeTexts.typeFieldLabel = "Tipo de intervalo";
    ModernFormDateRangeTexts.calendarSaveButton = "Selecionar";
    ModernFormDateRangeTexts.calendarHelpText = "Selecionar intervalo";
    ModernFormDateRangeTexts.typeDateTimeRangeLabel = "Intervalo de datas";
    ModernFormDateRangeTexts.typeDaysLabel = "Dias";
    ModernFormDateRangeTexts.typeWeeksLabel = "Semanas";
    ModernFormDateRangeTexts.typeMonthsLabel = "Meses";
    ModernFormDateRangeTexts.daysUnitSingular = "dia";
    ModernFormDateRangeTexts.daysUnitPlural = "dias";
    ModernFormDateRangeTexts.weeksUnitSingular = "semana";
    ModernFormDateRangeTexts.weeksUnitPlural = "semanas";
    ModernFormDateRangeTexts.monthsUnitSingular = "mês";
    ModernFormDateRangeTexts.monthsUnitPlural = "meses";
  });

  group("sem nada configurado, os defaults são os textos de sempre", () {
    test("rótulos dos campos e do calendário interno", () {
      expect(
        ModernFormDateRangeTexts.dateRangeFieldLabel,
        "Intervalo de datas",
      );
      expect(ModernFormDateRangeTexts.typeFieldLabel, "Tipo de intervalo");
      expect(ModernFormDateRangeTexts.calendarSaveButton, "Selecionar");
      expect(
        ModernFormDateRangeTexts.calendarHelpText,
        "Selecionar intervalo",
      );
    });

    test("nomes dos tipos de intervalo", () {
      expect(DateRangeType.dateTimeRange.toElegantString, "Intervalo de datas");
      expect(DateRangeType.days.toElegantString, "Dias");
      expect(DateRangeType.weeks.toElegantString, "Semanas");
      expect(DateRangeType.months.toElegantString, "Meses");
    });

    test("unidades de duração no singular e no plural", () {
      expect(DateRangeType.days.toElegantSingular, "dia");
      expect(DateRangeType.weeks.toElegantSingular, "semana");
      expect(DateRangeType.months.toElegantSingular, "mês");
      expect(DateRangeType.days.toElegantPlural, "dias");
      expect(DateRangeType.weeks.toElegantPlural, "semanas");
      expect(DateRangeType.months.toElegantPlural, "meses");
    });
  });

  group("com o campo configurado pelo host, o texto troca", () {
    test("o nome do tipo sai do campo, não do literal antigo", () {
      ModernFormDateRangeTexts.typeDaysLabel = "Days";

      expect(DateRangeType.days.toElegantString, "Days");
      // O valor técnico é serializado e NÃO acompanha o idioma.
      expect(DateRangeType.days.toValueString, "days");
    });

    test("a unidade de duração sai do campo, no singular e no plural", () {
      ModernFormDateRangeTexts.monthsUnitSingular = "month";
      ModernFormDateRangeTexts.monthsUnitPlural = "months";

      expect(DateRangeType.months.toElegantSingular, "month");
      expect(DateRangeType.months.toElegantPlural, "months");
    });

    test("o widget lê o campo quando não recebe o builder", () {
      ModernFormDateRangeTexts.typeWeeksLabel = "Weeks";
      ModernFormDateRangeTexts.weeksUnitPlural = "weeks";
      final DateRangePicker picker = DateRangePicker(onSelected: (_) {});

      expect(picker.dateRangeTypeToElegant(DateRangeType.weeks), "Weeks");
      expect(picker.durationToElegantPlural(DateRangeType.weeks), "weeks");
    });
  });

  group("precedência", () {
    test("o builder do widget ganha do campo", () {
      ModernFormDateRangeTexts.typeDaysLabel = "Days";
      final DateRangePicker picker = DateRangePicker(
        onSelected: (_) {},
        customDateRangeTypeToElegant: (_) => "Dias do chamador",
        customDurationToElegantSingular: (_) => "dia do chamador",
        customDurationToElegantPlural: (_) => "dias do chamador",
      );

      expect(
        picker.dateRangeTypeToElegant(DateRangeType.days),
        "Dias do chamador",
      );
      expect(
        picker.durationToElegantSingular(DateRangeType.days),
        "dia do chamador",
      );
      expect(
        picker.durationToElegantPlural(DateRangeType.days),
        "dias do chamador",
      );
    });

    test("sem tipo escolhido, o rótulo do tipo continua nulo", () {
      final DateRangePicker picker = DateRangePicker(onSelected: (_) {});

      expect(picker.valueTypeToElegant, isNull);
    });

    test("com tipo escolhido, o rótulo do tipo passa pelo helper", () {
      ModernFormDateRangeTexts.typeMonthsLabel = "Months";
      final DateRangePicker picker = DateRangePicker(
        onSelected: (_) {},
        value: DateRange(type: DateRangeType.months, value: 3),
      );

      expect(picker.valueTypeToElegant, "Months");
    });
  });
}
