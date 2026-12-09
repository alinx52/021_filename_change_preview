// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'Anteprima nomi file';

  @override
  String get appDescription =>
      'Visualizza le modifiche ai nomi e rileva i duplicati senza accedere ai file.';

  @override
  String get languageMenuTooltip => 'Scegli lingua';

  @override
  String get privacyPolicy => 'Informativa sulla privacy';

  @override
  String get appearanceTooltip => 'Scegli aspetto';

  @override
  String get appearanceMaterial => 'Material';

  @override
  String get appearanceFlat => 'Piatto';

  @override
  String get appearanceSoft => 'Morbido';

  @override
  String get purpose =>
      'Visualizza le modifiche senza accedere ai file o rinominarli. Inserisci un nome per ogni riga non vuota.';

  @override
  String get currentFilenames => 'Nomi file attuali';

  @override
  String get filenamesHint => 'foto 1.jpg\nfoto 2.jpg';

  @override
  String get findText => 'Testo da trovare';

  @override
  String get replaceWith => 'Sostituisci con';

  @override
  String get prefix => 'Prefisso';

  @override
  String get suffix => 'Suffisso';

  @override
  String get stemOnly => 'Applica solo al nome senza estensione';

  @override
  String get previewChanges => 'Visualizza modifiche';

  @override
  String get clearInput => 'Cancella input';

  @override
  String get previewResults => 'Risultati anteprima';

  @override
  String changedCount(int count) {
    return 'Modificati: $count';
  }

  @override
  String unchangedCount(int count) {
    return 'Invariati: $count';
  }

  @override
  String collisionsCount(int count) {
    return 'Duplicati: $count';
  }

  @override
  String rowNumber(int row) {
    return 'Riga $row';
  }

  @override
  String duplicateRows(String rows) {
    return 'Nome proposto duplicato nelle righe $rows';
  }

  @override
  String get errorNoFilenames => 'Inserisci almeno un nome file.';

  @override
  String get errorTooManyCharacters =>
      'L’input non può superare 50.000 caratteri.';

  @override
  String get errorTooManyFilenames => 'Inserisci al massimo 500 nomi file.';

  @override
  String get errorNoRule => 'Aggiungi almeno una regola di modifica.';

  @override
  String get errorForbiddenCharacter =>
      'Nomi e regole non possono contenere caratteri di controllo, / o \\.';

  @override
  String get errorEmptyProposedName => 'Una regola produce un nome file vuoto.';

  @override
  String get errorProposedNameTooLong =>
      'Un nome proposto supera 255 caratteri Unicode.';

  @override
  String get helpTooltip => 'Guida e aiuto';

  @override
  String get helpTitle => 'Guida all\'anteprima rinomina file';

  @override
  String get helpProblemSolvedTitle => 'Problema risolto';

  @override
  String get helpProblemSolvedContent =>
      'Mostra come apparirebbe un elenco di nomi file dopo un trova e sostituisci, un prefisso e un suffisso, e segnala i nomi proposti che diventerebbero identici, senza aprire, rinominare o accedere in alcun modo ai file.';

  @override
  String get helpHowToUseTitle => 'Come usare';

  @override
  String get helpHowToUseContent =>
      '1. Digita o incolla i nomi in Nomi file attuali, uno per riga. Le righe vuote vengono ignorate e gli spazi iniziali e finali rimossi.\n2. Compila a piacere Testo da trovare, Sostituisci con, Prefisso e Suffisso. La ricerca distingue maiuscole e minuscole; lasciala vuota per aggiungere solo prefisso o suffisso.\n3. Con Applica solo al nome senza estensione attivo, l\'estensione dopo l\'ultimo punto resta invariata; disattivalo per modificare l\'intero nome.\n4. Tocca Visualizza modifiche. Cancella input svuota tutti i campi e rimuove l\'anteprima.';

  @override
  String get helpReadingResultsTitle => 'Lettura dei risultati';

  @override
  String get helpReadingResultsContent =>
      'Modificati, Invariati e Duplicati riassumono l\'elenco. Ogni riga mostra il suo numero, il nome originale e, dopo la freccia, il nome proposto. Le regole si applicano in questo ordine: ogni occorrenza del testo da trovare viene sostituita, poi si aggiunge il prefisso e infine il suffisso. Quando più nomi proposti sono esattamente uguali, ciascuno viene segnalato con Nome proposto duplicato nelle righe e i numeri di riga.';

  @override
  String get helpExampleTitle => 'Esempio';

  @override
  String get helpExampleContent =>
      'Nomi file attuali: photo 1.jpg, photo 2.jpg, photo 3.jpg\nTesto da trovare: photo · Sostituisci con: trip · Suffisso: _web · Applica solo al nome senza estensione: attivo\ntrip 1_web.jpg\ntrip 2_web.jpg\ntrip 3_web.jpg\nModificati: 3 · Invariati: 0 · Duplicati: 0';

  @override
  String get helpLimitsTitle => 'Validazione e limitazioni';

  @override
  String get helpLimitsContent =>
      'Inserisci da 1 a 500 nomi file e non più di 50.000 caratteri, e imposta almeno una regola: un testo da trovare diverso da Sostituisci con, un prefisso o un suffisso. Nomi e regole non possono contenere caratteri di controllo, / o \\. Una regola non può produrre un nome vuoto o più lungo di 255 caratteri Unicode. Nella modalità solo nome, un punto che sia il primo o l\'ultimo carattere non viene considerato separatore di estensione. I duplicati sono corrispondenze esatte che distinguono maiuscole e minuscole; l\'app non verifica le regole sui nomi file di alcun sistema operativo. Dopo un errore l\'ultima anteprima valida resta sullo schermo.';

  @override
  String get helpDataAndPrivacyTitle => 'Dati locali e annunci';

  @override
  String get helpDataAndPrivacyContent =>
      'Gli ultimi nomi file, regole e anteprima vengono salvati solo su questo dispositivo e ripristinati alla successiva apertura dell\'app; Cancella input li rimuove. L\'app non legge, rinomina né salva file, non legge gli appunti di sua iniziativa e non richiede permessi di archiviazione né account; l\'app stessa non invia nulla a un server. L\'anteprima esce dall\'app solo quando tocchi Copia risultato, che mette il testo negli appunti, oppure Condividi risultato, che passa il testo, nomi file inclusi, all\'app che scegli nel menu di condivisione del sistema; sarà poi quell\'app a decidere dove finisce il testo.Anche la lingua e l\'aspetto scelti vengono salvati su questo dispositivo. Il banner AdMob standard in fondo allo schermo è l\'unica parte dell\'app che usa la rete.';

  @override
  String get adPrivacyOptions => 'Privacy degli annunci';

  @override
  String get adPrivacyError =>
      'Le opzioni sulla privacy non sono disponibili. Riprova più tardi.';

  @override
  String get copyResultTooltip => 'Copia risultato';

  @override
  String get shareResultTooltip => 'Condividi risultato';

  @override
  String get resultCopied => 'Risultato copiato';

  @override
  String get tryExample => 'Prova esempio';
}
