part of '../../modern_form_date_range.dart';

/// Ponto único dos textos de tela do pacote.
///
/// O pacote NÃO tem l10n próprio: quem traduz é o app host, que sobrescreve
/// estes campos uma vez (no boot, e de novo quando o usuário troca de idioma).
/// É a mesma forma de configuração que o `ModernFormTexts` do core já usa,
/// agrupada num lugar só, em vez de um parâmetro por texto repassado widget a
/// widget.
///
/// Regras que valem para TODO campo daqui:
///
/// - O default é IDÊNTICO ao texto que o pacote sempre mostrou. App que não
///   configura nada não muda de comportamento: o pacote é consumido por vários
///   apps da casa, e mudar texto sem configuração seria regressão para eles.
/// - Onde o widget já tem um parâmetro opcional para o mesmo texto
///   ([DateRangePicker.label], [DateRangePicker.customSaveText],
///   [DateRangePicker.customDateRangeTypeToElegant] e companhia), o PARÂMETRO
///   continua ganhando: a ordem é
///   `parametro ?? ModernFormDateRangeTexts.campo`.
/// - Nome de mês e de dia da semana NÃO são campos daqui: eles vêm da
///   FORMATAÇÃO de data, que o host já configura no core
///   (`ModernFormUtils.dateTimeLocale`). Um campo de texto competindo com ela
///   deixaria a tela meio traduzida. O idioma do calendário nativo segue o
///   mesmo caminho, pelo [DateRangePicker.customLocale].
class ModernFormDateRangeTexts {
  // ------------------------------------------------- seletor de intervalo

  /// Rótulo do campo que mostra o intervalo de datas escolhido, usado quando
  /// [DateRangePicker.label] não é passado.
  static String dateRangeFieldLabel = "Intervalo de datas";

  /// Rótulo do seletor de tipo de intervalo, usado quando
  /// [DateRangePicker.labelType] não é passado.
  static String typeFieldLabel = "Tipo de intervalo";

  /// Botão de confirmar do calendário nativo, usado quando
  /// [DateRangePicker.customSaveText] não é passado. Só aparece no calendário
  /// interno, isto é, quando o host não passa
  /// [DateRangePicker.customShowDateRangePicker].
  static String calendarSaveButton = "Selecionar";

  /// Título do cabeçalho do calendário nativo, usado quando
  /// [DateRangePicker.customHelpText] não é passado. Vale a mesma ressalva do
  /// [calendarSaveButton].
  static String calendarHelpText = "Selecionar intervalo";

  // --------------------------------------------------- tipos de intervalo

  /// Nome do tipo "intervalo de datas" na lista de tipos. É texto próprio, e
  /// não o mesmo campo do [dateRangeFieldLabel]: um é o nome da opção, o outro
  /// é o rótulo do campo, e os dois podem divergir em outro idioma.
  static String typeDateTimeRangeLabel = "Intervalo de datas";

  /// Nome do tipo "dias" na lista de tipos.
  static String typeDaysLabel = "Dias";

  /// Nome do tipo "semanas" na lista de tipos.
  static String typeWeeksLabel = "Semanas";

  /// Nome do tipo "meses" na lista de tipos.
  static String typeMonthsLabel = "Meses";

  // ------------------------------------------------ unidades de duração

  /// Unidade do tipo "dias" no SINGULAR, usada quando a duração vale 1
  /// ("1 dia").
  static String daysUnitSingular = "dia";

  /// Unidade do tipo "dias" no PLURAL ("30 dias").
  static String daysUnitPlural = "dias";

  /// Unidade do tipo "semanas" no SINGULAR ("1 semana").
  static String weeksUnitSingular = "semana";

  /// Unidade do tipo "semanas" no PLURAL ("4 semanas").
  static String weeksUnitPlural = "semanas";

  /// Unidade do tipo "meses" no SINGULAR ("1 mês").
  static String monthsUnitSingular = "mês";

  /// Unidade do tipo "meses" no PLURAL ("6 meses").
  static String monthsUnitPlural = "meses";
}
