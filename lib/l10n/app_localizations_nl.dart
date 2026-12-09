// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appTitle => 'Voorbeeld bestandsnamen';

  @override
  String get appDescription =>
      'Bekijk wijzigingen in bestandsnamen en vind dubbele resultaten zonder bestanden te openen.';

  @override
  String get languageMenuTooltip => 'Taal kiezen';

  @override
  String get privacyPolicy => 'Privacybeleid';

  @override
  String get appearanceTooltip => 'Weergave kiezen';

  @override
  String get appearanceMaterial => 'Materiaal';

  @override
  String get appearanceFlat => 'Vlak';

  @override
  String get appearanceSoft => 'Zacht';

  @override
  String get purpose =>
      'Bekijk wijzigingen zonder bestanden te openen of te hernoemen. Voer per niet-lege regel één bestandsnaam in.';

  @override
  String get currentFilenames => 'Huidige bestandsnamen';

  @override
  String get filenamesHint => 'foto 1.jpg\nfoto 2.jpg';

  @override
  String get findText => 'Tekst zoeken';

  @override
  String get replaceWith => 'Vervangen door';

  @override
  String get prefix => 'Voorvoegsel';

  @override
  String get suffix => 'Achtervoegsel';

  @override
  String get stemOnly => 'Alleen toepassen op naam zonder extensie';

  @override
  String get previewChanges => 'Wijzigingen bekijken';

  @override
  String get clearInput => 'Invoer wissen';

  @override
  String get previewResults => 'Voorbeeldresultaten';

  @override
  String changedCount(int count) {
    return 'Gewijzigd: $count';
  }

  @override
  String unchangedCount(int count) {
    return 'Ongewijzigd: $count';
  }

  @override
  String collisionsCount(int count) {
    return 'Dubbele namen: $count';
  }

  @override
  String rowNumber(int row) {
    return 'Rij $row';
  }

  @override
  String duplicateRows(String rows) {
    return 'Voorgestelde naam is dubbel in rijen $rows';
  }

  @override
  String get errorNoFilenames => 'Voer minstens één bestandsnaam in.';

  @override
  String get errorTooManyCharacters =>
      'De invoer mag niet langer zijn dan 50.000 tekens.';

  @override
  String get errorTooManyFilenames => 'Voer maximaal 500 bestandsnamen in.';

  @override
  String get errorNoRule => 'Voeg minstens één wijzigingsregel toe.';

  @override
  String get errorForbiddenCharacter =>
      'Namen en regels mogen geen besturingstekens, / of \\ bevatten.';

  @override
  String get errorEmptyProposedName =>
      'Een regel levert een lege bestandsnaam op.';

  @override
  String get errorProposedNameTooLong =>
      'Een voorgestelde naam is langer dan 255 Unicode-tekens.';

  @override
  String get helpTooltip => 'Hulp en gids';

  @override
  String get helpTitle => 'Gids voor bestandsnaamwijziging';

  @override
  String get helpProblemSolvedTitle => 'Opgelost probleem';

  @override
  String get helpProblemSolvedContent =>
      'Toont hoe een lijst bestandsnamen eruit zou zien na zoeken en vervangen, een voorvoegsel en een achtervoegsel, en markeert voorgestelde namen die identiek zouden worden, zonder bestanden te openen, te hernoemen of op een andere manier te benaderen.';

  @override
  String get helpHowToUseTitle => 'Gebruiksaanwijzing';

  @override
  String get helpHowToUseContent =>
      '1. Typ of plak de namen in Huidige bestandsnamen, één per regel. Lege regels worden genegeerd en spaties aan begin en eind verwijderd.\n2. Vul naar wens Tekst zoeken, Vervangen door, Voorvoegsel en Achtervoegsel in. Zoeken is hoofdlettergevoelig; laat het leeg om alleen een voor- of achtervoegsel toe te voegen.\n3. Met Alleen toepassen op naam zonder extensie aan blijft de extensie na de laatste punt ongewijzigd; zet het uit om de hele naam te wijzigen.\n4. Tik op Wijzigingen bekijken. Invoer wissen maakt alle velden leeg en verwijdert het voorbeeld.';

  @override
  String get helpReadingResultsTitle => 'Resultaten aflezen';

  @override
  String get helpReadingResultsContent =>
      'Gewijzigd, Ongewijzigd en Dubbele namen vatten de lijst samen. Elke rij toont het rijnummer, de oorspronkelijke naam en na de pijl de voorgestelde naam. De regels worden in deze volgorde toegepast: elke keer dat de zoektekst voorkomt, wordt die vervangen, daarna komt het voorvoegsel en dan het achtervoegsel. Zijn voorgestelde namen precies gelijk, dan krijgt elk ervan Voorgestelde naam is dubbel in rijen met de rijnummers.';

  @override
  String get helpExampleTitle => 'Voorbeeld';

  @override
  String get helpExampleContent =>
      'Huidige bestandsnamen: photo 1.jpg, photo 2.jpg, photo 3.jpg\nTekst zoeken: photo · Vervangen door: trip · Achtervoegsel: _web · Alleen toepassen op naam zonder extensie: aan\ntrip 1_web.jpg\ntrip 2_web.jpg\ntrip 3_web.jpg\nGewijzigd: 3 · Ongewijzigd: 0 · Dubbele namen: 0';

  @override
  String get helpLimitsTitle => 'Validatie & Beperkingen';

  @override
  String get helpLimitsContent =>
      'Voer 1 tot 500 bestandsnamen en maximaal 50.000 tekens in, en stel minstens één regel in: een zoektekst die verschilt van Vervangen door, een voorvoegsel of een achtervoegsel. Namen en regels mogen geen besturingstekens, / of \\ bevatten. Een regel mag geen lege naam of een naam langer dan 255 Unicode-tekens opleveren. In de modus zonder extensie geldt een punt als eerste of laatste teken niet als scheidingsteken voor de extensie. Dubbele namen zijn exacte, hoofdlettergevoelige overeenkomsten; de app controleert de bestandsnaamregels van geen enkel besturingssysteem. Na een fout blijft het laatste geldige voorbeeld zichtbaar.';

  @override
  String get helpDataAndPrivacyTitle => 'Lokale gegevens & Advertenties';

  @override
  String get helpDataAndPrivacyContent =>
      'De laatste bestandsnamen, regels en het voorbeeld worden alleen op dit apparaat bewaard en hersteld wanneer je de app opnieuw opent; Invoer wissen verwijdert ze. De app leest, hernoemt of bewaart nooit bestanden, leest het klembord niet uit zichzelf en heeft geen opslagtoestemming of account nodig; de app zelf verzendt niets naar een server. Het voorbeeld verlaat de app alleen wanneer je op Resultaat kopiëren tikt, waarmee de tekst op het klembord komt, of op Resultaat delen, waarmee de tekst, inclusief bestandsnamen, wordt doorgegeven aan de app die je in het deelmenu van het systeem kiest; die app bepaalt daarna waar de tekst heen gaat.De gekozen taal en weergave worden ook op dit apparaat bewaard. De standaard AdMob-banner onderaan het scherm is het enige deel van de app dat het netwerk gebruikt.';

  @override
  String get adPrivacyOptions => 'Privacyopties voor advertenties';

  @override
  String get adPrivacyError =>
      'De privacyopties zijn niet beschikbaar. Probeer het later opnieuw.';

  @override
  String get copyResultTooltip => 'Resultaat kopiëren';

  @override
  String get shareResultTooltip => 'Resultaat delen';

  @override
  String get resultCopied => 'Resultaat gekopieerd';

  @override
  String get tryExample => 'Voorbeeld proberen';
}
