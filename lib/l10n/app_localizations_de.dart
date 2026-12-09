// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Dateinamen-Vorschau';

  @override
  String get appDescription =>
      'Dateinamenänderungen und Duplikate ohne Dateizugriff vorab prüfen.';

  @override
  String get languageMenuTooltip => 'Sprache auswählen';

  @override
  String get privacyPolicy => 'Datenschutzerklärung';

  @override
  String get appearanceTooltip => 'Darstellung auswählen';

  @override
  String get appearanceMaterial => 'Material';

  @override
  String get appearanceFlat => 'Flach';

  @override
  String get appearanceSoft => 'Weich';

  @override
  String get purpose =>
      'Änderungen ohne Dateizugriff oder Umbenennen prüfen. Pro nicht leerer Zeile einen Dateinamen eingeben.';

  @override
  String get currentFilenames => 'Aktuelle Dateinamen';

  @override
  String get filenamesHint => 'Foto 1.jpg\nFoto 2.jpg';

  @override
  String get findText => 'Suchtext';

  @override
  String get replaceWith => 'Ersetzen durch';

  @override
  String get prefix => 'Präfix';

  @override
  String get suffix => 'Suffix';

  @override
  String get stemOnly => 'Nur auf den Namen ohne Erweiterung anwenden';

  @override
  String get previewChanges => 'Änderungen prüfen';

  @override
  String get clearInput => 'Eingabe löschen';

  @override
  String get previewResults => 'Vorschauergebnisse';

  @override
  String changedCount(int count) {
    return 'Geändert: $count';
  }

  @override
  String unchangedCount(int count) {
    return 'Unverändert: $count';
  }

  @override
  String collisionsCount(int count) {
    return 'Duplikate: $count';
  }

  @override
  String rowNumber(int row) {
    return 'Zeile $row';
  }

  @override
  String duplicateRows(String rows) {
    return 'Vorgeschlagener Name ist in den Zeilen $rows doppelt';
  }

  @override
  String get errorNoFilenames => 'Mindestens einen Dateinamen eingeben.';

  @override
  String get errorTooManyCharacters =>
      'Die Eingabe darf höchstens 50.000 Zeichen enthalten.';

  @override
  String get errorTooManyFilenames => 'Höchstens 500 Dateinamen eingeben.';

  @override
  String get errorNoRule => 'Mindestens eine Änderungsregel hinzufügen.';

  @override
  String get errorForbiddenCharacter =>
      'Namen und Regeln dürfen keine Steuerzeichen, / oder \\ enthalten.';

  @override
  String get errorEmptyProposedName =>
      'Eine Regel erzeugt einen leeren Dateinamen.';

  @override
  String get errorProposedNameTooLong =>
      'Ein vorgeschlagener Dateiname überschreitet 255 Unicode-Zeichen.';

  @override
  String get helpTooltip => 'Hilfe & Anleitung';

  @override
  String get helpTitle => 'Dateinamen-Vorschau-Leitfaden';

  @override
  String get helpProblemSolvedTitle => 'Gelöstes Problem';

  @override
  String get helpProblemSolvedContent =>
      'Zeigt, wie eine Liste von Dateinamen nach Suchen und Ersetzen, einem Präfix und einem Suffix aussehen würde, und markiert vorgeschlagene Namen, die identisch würden, ohne Dateien zu öffnen, umzubenennen oder anderweitig darauf zuzugreifen.';

  @override
  String get helpHowToUseTitle => 'Bedienung';

  @override
  String get helpHowToUseContent =>
      '1. Geben Sie unter Aktuelle Dateinamen einen Namen pro Zeile ein oder fügen Sie ihn ein. Leere Zeilen werden ignoriert, Leerzeichen am Anfang und Ende entfernt.\n2. Füllen Sie nach Bedarf Suchtext, Ersetzen durch, Präfix und Suffix aus. Die Suche beachtet Groß- und Kleinschreibung; leer gelassen wird nur ein Präfix oder Suffix ergänzt.\n3. Ist Nur auf den Namen ohne Erweiterung anwenden aktiv, bleibt die Erweiterung nach dem letzten Punkt unverändert; deaktivieren Sie es, um den ganzen Namen zu ändern.\n4. Tippen Sie auf Änderungen prüfen. Eingabe löschen leert alle Felder und entfernt die Vorschau.';

  @override
  String get helpReadingResultsTitle => 'Ergebnisse verstehen';

  @override
  String get helpReadingResultsContent =>
      'Geändert, Unverändert und Duplikate fassen die Liste zusammen. Jede Zeile zeigt ihre Nummer, den ursprünglichen Namen und nach dem Pfeil den vorgeschlagenen Namen. Die Regeln werden in dieser Reihenfolge angewendet: Jedes Vorkommen des Suchtexts wird ersetzt, dann das Präfix und danach das Suffix ergänzt. Sind vorgeschlagene Namen exakt gleich, wird jeder mit Vorgeschlagener Name ist in den Zeilen … doppelt und den Zeilennummern markiert.';

  @override
  String get helpExampleTitle => 'Beispiel';

  @override
  String get helpExampleContent =>
      'Aktuelle Dateinamen: photo 1.jpg, photo 2.jpg, photo 3.jpg\nSuchtext: photo · Ersetzen durch: trip · Suffix: _web · Nur auf den Namen ohne Erweiterung anwenden: ein\ntrip 1_web.jpg\ntrip 2_web.jpg\ntrip 3_web.jpg\nGeändert: 3 · Unverändert: 0 · Duplikate: 0';

  @override
  String get helpLimitsTitle => 'Validierung & Grenzen';

  @override
  String get helpLimitsContent =>
      'Geben Sie 1 bis 500 Dateinamen mit höchstens 50.000 Zeichen ein und legen Sie mindestens eine Regel fest: einen Suchtext, der sich von Ersetzen durch unterscheidet, ein Präfix oder ein Suffix. Namen und Regeln dürfen keine Steuerzeichen, / oder \\ enthalten. Eine Regel darf keinen leeren Namen und keinen Namen mit mehr als 255 Unicode-Zeichen erzeugen. Im Modus ohne Erweiterung gilt ein Punkt am Anfang oder Ende nicht als Trennzeichen für die Erweiterung. Duplikate sind exakte Übereinstimmungen unter Beachtung der Groß- und Kleinschreibung; Dateinamenregeln von Betriebssystemen werden nicht geprüft. Nach einem Fehler bleibt die letzte gültige Vorschau sichtbar.';

  @override
  String get helpDataAndPrivacyTitle => 'Lokale Daten & Werbung';

  @override
  String get helpDataAndPrivacyContent =>
      'Die zuletzt eingegebenen Dateinamen, Regeln und die Vorschau werden nur auf diesem Gerät gespeichert und beim nächsten Öffnen der App wiederhergestellt; Eingabe löschen entfernt sie. Die App liest, benennt oder speichert keine Dateien, liest die Zwischenablage nicht selbstständig aus und benötigt weder Speicherberechtigung noch Konto; die App selbst sendet nichts an einen Server. Die Vorschau verlässt die App nur, wenn du auf Ergebnis kopieren tippst, wodurch ihr Text in die Zwischenablage gelangt, oder auf Ergebnis teilen, wodurch ihr Text samt Dateinamen an die App übergeben wird, die du im System-Teilen-Menü auswählst; diese App bestimmt dann, wohin der Text gelangt.Die gewählte Sprache und Darstellung werden ebenfalls auf diesem Gerät gespeichert. Das Standard-AdMob-Banner unten auf dem Bildschirm ist der einzige Teil der App, der das Netzwerk nutzt.';

  @override
  String get adPrivacyOptions => 'Datenschutz für Werbung';

  @override
  String get adPrivacyError =>
      'Datenschutzoptionen sind nicht verfügbar. Bitte später erneut versuchen.';

  @override
  String get copyResultTooltip => 'Ergebnis kopieren';

  @override
  String get shareResultTooltip => 'Ergebnis teilen';

  @override
  String get resultCopied => 'Ergebnis kopiert';

  @override
  String get tryExample => 'Beispiel testen';
}
