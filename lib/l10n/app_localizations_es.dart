// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Vista previa de nombres';

  @override
  String get appDescription =>
      'Previsualiza cambios de nombres y detecta duplicados sin acceder a tus archivos.';

  @override
  String get languageMenuTooltip => 'Elegir idioma';

  @override
  String get privacyPolicy => 'Política de privacidad';

  @override
  String get appearanceTooltip => 'Elegir apariencia';

  @override
  String get appearanceMaterial => 'Material';

  @override
  String get appearanceFlat => 'Plana';

  @override
  String get appearanceSoft => 'Suave';

  @override
  String get purpose =>
      'Previsualiza los cambios sin acceder a los archivos ni cambiarles el nombre. Escribe un nombre por cada línea no vacía.';

  @override
  String get currentFilenames => 'Nombres de archivo actuales';

  @override
  String get filenamesHint => 'foto 1.jpg\nfoto 2.jpg';

  @override
  String get findText => 'Texto que buscar';

  @override
  String get replaceWith => 'Reemplazar por';

  @override
  String get prefix => 'Prefijo';

  @override
  String get suffix => 'Sufijo';

  @override
  String get stemOnly => 'Aplicar solo al nombre sin extensión';

  @override
  String get previewChanges => 'Previsualizar cambios';

  @override
  String get clearInput => 'Borrar entrada';

  @override
  String get previewResults => 'Resultados de la vista previa';

  @override
  String changedCount(int count) {
    return 'Cambiados: $count';
  }

  @override
  String unchangedCount(int count) {
    return 'Sin cambios: $count';
  }

  @override
  String collisionsCount(int count) {
    return 'Duplicados: $count';
  }

  @override
  String rowNumber(int row) {
    return 'Fila $row';
  }

  @override
  String duplicateRows(String rows) {
    return 'Nombre propuesto duplicado en las filas $rows';
  }

  @override
  String get errorNoFilenames => 'Introduce al menos un nombre de archivo.';

  @override
  String get errorTooManyCharacters =>
      'La entrada no puede superar los 50.000 caracteres.';

  @override
  String get errorTooManyFilenames =>
      'Introduce un máximo de 500 nombres de archivo.';

  @override
  String get errorNoRule => 'Añade al menos una regla de cambio.';

  @override
  String get errorForbiddenCharacter =>
      'Los nombres y las reglas no pueden contener caracteres de control, / ni \\.';

  @override
  String get errorEmptyProposedName =>
      'Una regla produce un nombre de archivo vacío.';

  @override
  String get errorProposedNameTooLong =>
      'Un nombre propuesto supera los 255 caracteres Unicode.';

  @override
  String get helpTooltip => 'Ayuda y guía';

  @override
  String get helpTitle => 'Guía de vista previa de cambio de nombres';

  @override
  String get helpProblemSolvedTitle => 'Problema que resuelve';

  @override
  String get helpProblemSolvedContent =>
      'Muestra cómo quedaría una lista de nombres de archivo tras buscar y reemplazar, añadir un prefijo y un sufijo, y marca los nombres propuestos que resultarían idénticos, sin abrir, renombrar ni acceder a ningún archivo.';

  @override
  String get helpHowToUseTitle => 'Cómo usar';

  @override
  String get helpHowToUseContent =>
      '1. Escribe o pega los nombres en Nombres de archivo actuales, uno por línea. Las líneas en blanco se ignoran y se quitan los espacios de los extremos.\n2. Rellena lo que necesites de Texto que buscar, Reemplazar por, Prefijo y Sufijo. La búsqueda distingue mayúsculas y minúsculas; déjala vacía para añadir solo un prefijo o sufijo.\n3. Con Aplicar solo al nombre sin extensión activado, la extensión tras el último punto no cambia; desactívalo para cambiar el nombre completo.\n4. Toca Previsualizar cambios. Borrar entrada vacía todos los campos y quita la vista previa.';

  @override
  String get helpReadingResultsTitle => 'Interpretación de resultados';

  @override
  String get helpReadingResultsContent =>
      'Cambiados, Sin cambios y Duplicados resumen la lista. Cada fila muestra su número, el nombre original y, tras la flecha, el nombre propuesto. Las reglas se aplican en este orden: se reemplazan todas las apariciones del texto buscado, luego se añade el prefijo y después el sufijo. Si varios nombres propuestos son exactamente iguales, cada uno se marca con Nombre propuesto duplicado en las filas y los números de fila.';

  @override
  String get helpExampleTitle => 'Ejemplo';

  @override
  String get helpExampleContent =>
      'Nombres de archivo actuales: photo 1.jpg, photo 2.jpg, photo 3.jpg\nTexto que buscar: photo · Reemplazar por: trip · Sufijo: _web · Aplicar solo al nombre sin extensión: activado\ntrip 1_web.jpg\ntrip 2_web.jpg\ntrip 3_web.jpg\nCambiados: 3 · Sin cambios: 0 · Duplicados: 0';

  @override
  String get helpLimitsTitle => 'Validaciones y límites';

  @override
  String get helpLimitsContent =>
      'Introduce de 1 a 500 nombres de archivo y no más de 50.000 caracteres, y define al menos una regla: un Texto que buscar distinto de Reemplazar por, un prefijo o un sufijo. Los nombres y las reglas no pueden contener caracteres de control, / ni \\. Una regla no puede producir un nombre vacío ni uno de más de 255 caracteres Unicode. Con la opción de solo el nombre, un punto que sea el primer o el último carácter no se trata como separador de extensión. Los duplicados son coincidencias exactas que distinguen mayúsculas y minúsculas; la app no comprueba las reglas de nombres de ningún sistema operativo. Tras un error, la última vista previa válida sigue en pantalla.';

  @override
  String get helpDataAndPrivacyTitle => 'Datos locales y anuncios';

  @override
  String get helpDataAndPrivacyContent =>
      'Los últimos nombres de archivo, reglas y vista previa se guardan solo en este dispositivo y se restauran la próxima vez que abras la app; Borrar entrada los elimina. La app nunca lee, renombra ni guarda archivos, no lee el portapapeles por su cuenta y no necesita permiso de almacenamiento ni cuenta; la propia app no envía nada a ningún servidor. La vista previa solo sale de la app cuando tocas Copiar resultado, que pone su texto en el portapapeles, o Compartir resultado, que entrega su texto, incluidos los nombres de archivo, a la app que elijas en el menú para compartir del sistema; esa app decide entonces adónde va el texto.El idioma y la apariencia elegidos también se guardan en este dispositivo. El banner estándar de AdMob de la parte inferior es la única parte de la app que usa la red.';

  @override
  String get adPrivacyOptions => 'Opciones de privacidad publicitaria';

  @override
  String get adPrivacyError =>
      'Las opciones de privacidad no están disponibles. Inténtalo más tarde.';

  @override
  String get copyResultTooltip => 'Copiar resultado';

  @override
  String get shareResultTooltip => 'Compartir resultado';

  @override
  String get resultCopied => 'Resultado copiado';

  @override
  String get tryExample => 'Probar ejemplo';
}
