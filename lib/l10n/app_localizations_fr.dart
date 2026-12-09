// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Aperçu du renommage';

  @override
  String get appDescription =>
      'Prévisualisez les changements de noms et détectez les doublons sans accéder aux fichiers.';

  @override
  String get languageMenuTooltip => 'Choisir la langue';

  @override
  String get privacyPolicy => 'Politique de confidentialité';

  @override
  String get appearanceTooltip => 'Choisir l’apparence';

  @override
  String get appearanceMaterial => 'Material';

  @override
  String get appearanceFlat => 'Plate';

  @override
  String get appearanceSoft => 'Douce';

  @override
  String get purpose =>
      'Prévisualisez les changements sans accéder aux fichiers ni les renommer. Saisissez un nom par ligne non vide.';

  @override
  String get currentFilenames => 'Noms de fichiers actuels';

  @override
  String get filenamesHint => 'photo 1.jpg\nphoto 2.jpg';

  @override
  String get findText => 'Texte à rechercher';

  @override
  String get replaceWith => 'Remplacer par';

  @override
  String get prefix => 'Préfixe';

  @override
  String get suffix => 'Suffixe';

  @override
  String get stemOnly => 'Appliquer uniquement au nom sans extension';

  @override
  String get previewChanges => 'Prévisualiser';

  @override
  String get clearInput => 'Effacer la saisie';

  @override
  String get previewResults => 'Résultats de l’aperçu';

  @override
  String changedCount(int count) {
    return 'Modifiés : $count';
  }

  @override
  String unchangedCount(int count) {
    return 'Inchangés : $count';
  }

  @override
  String collisionsCount(int count) {
    return 'Doublons : $count';
  }

  @override
  String rowNumber(int row) {
    return 'Ligne $row';
  }

  @override
  String duplicateRows(String rows) {
    return 'Nom proposé en double aux lignes $rows';
  }

  @override
  String get errorNoFilenames => 'Saisissez au moins un nom de fichier.';

  @override
  String get errorTooManyCharacters =>
      'La saisie ne peut pas dépasser 50 000 caractères.';

  @override
  String get errorTooManyFilenames =>
      'Saisissez au maximum 500 noms de fichiers.';

  @override
  String get errorNoRule => 'Ajoutez au moins une règle de changement.';

  @override
  String get errorForbiddenCharacter =>
      'Les noms et règles ne peuvent pas contenir de caractères de contrôle, / ou \\.';

  @override
  String get errorEmptyProposedName =>
      'Une règle produit un nom de fichier vide.';

  @override
  String get errorProposedNameTooLong =>
      'Un nom proposé dépasse 255 caractères Unicode.';

  @override
  String get helpTooltip => 'Aide et guide';

  @override
  String get helpTitle => 'Guide de prévisualisation de renommage';

  @override
  String get helpProblemSolvedTitle => 'Problème résolu';

  @override
  String get helpProblemSolvedContent =>
      'Montre à quoi ressemblerait une liste de noms de fichiers après un rechercher-remplacer, un préfixe et un suffixe, et signale les noms proposés qui deviendraient identiques, sans ouvrir, renommer ni accéder à aucun fichier.';

  @override
  String get helpHowToUseTitle => 'Mode d\'emploi';

  @override
  String get helpHowToUseContent =>
      '1. Saisissez ou collez les noms dans Noms de fichiers actuels, un par ligne. Les lignes vides sont ignorées et les espaces en début et fin sont supprimés.\n2. Remplissez au besoin Texte à rechercher, Remplacer par, Préfixe et Suffixe. La recherche respecte la casse ; laissez-la vide pour seulement ajouter un préfixe ou un suffixe.\n3. Avec Appliquer uniquement au nom sans extension activé, l\'extension après le dernier point reste inchangée ; désactivez-le pour modifier le nom entier.\n4. Touchez Prévisualiser. Effacer la saisie vide tous les champs et retire l\'aperçu.';

  @override
  String get helpReadingResultsTitle => 'Lecture des résultats';

  @override
  String get helpReadingResultsContent =>
      'Modifiés, Inchangés et Doublons résument la liste. Chaque ligne affiche son numéro, le nom d\'origine et, après la flèche, le nom proposé. Les règles s\'appliquent dans cet ordre : toutes les occurrences du texte recherché sont remplacées, puis le préfixe est ajouté, puis le suffixe. Lorsque des noms proposés sont strictement identiques, chacun est signalé par Nom proposé en double aux lignes suivi des numéros de ligne.';

  @override
  String get helpExampleTitle => 'Exemple';

  @override
  String get helpExampleContent =>
      'Noms de fichiers actuels : photo 1.jpg, photo 2.jpg, photo 3.jpg\nTexte à rechercher : photo · Remplacer par : trip · Suffixe : _web · Appliquer uniquement au nom sans extension : activé\ntrip 1_web.jpg\ntrip 2_web.jpg\ntrip 3_web.jpg\nModifiés : 3 · Inchangés : 0 · Doublons : 0';

  @override
  String get helpLimitsTitle => 'Validations et limites';

  @override
  String get helpLimitsContent =>
      'Saisissez de 1 à 500 noms de fichiers et au plus 50 000 caractères, et définissez au moins une règle : un texte à rechercher différent de Remplacer par, un préfixe ou un suffixe. Les noms et règles ne peuvent pas contenir de caractères de contrôle, / ou \\. Une règle ne peut pas produire un nom vide ni un nom de plus de 255 caractères Unicode. En mode nom sans extension, un point placé en premier ou en dernier n\'est pas considéré comme séparateur d\'extension. Les doublons sont des correspondances exactes sensibles à la casse ; l\'application ne vérifie les règles de nommage d\'aucun système d\'exploitation. Après une erreur, le dernier aperçu valide reste à l\'écran.';

  @override
  String get helpDataAndPrivacyTitle => 'Données locales et publicités';

  @override
  String get helpDataAndPrivacyContent =>
      'Les derniers noms de fichiers, règles et aperçu sont enregistrés uniquement sur cet appareil et restaurés à la prochaine ouverture de l\'application ; Effacer la saisie les supprime. L\'application ne lit, ne renomme ni n\'enregistre aucun fichier, ne lit pas le presse-papiers d\'elle-même et ne demande ni autorisation de stockage ni compte ; l\'application elle-même n\'envoie rien à un serveur. L\'aperçu ne quitte l\'application que lorsque vous touchez Copier le résultat, qui place son texte dans le presse-papiers, ou Partager le résultat, qui transmet son texte, noms de fichiers compris, à l\'application choisie dans le menu de partage du système ; cette application décide ensuite où va le texte.La langue et l\'apparence choisies sont aussi enregistrées sur cet appareil. La bannière AdMob standard en bas de l\'écran est la seule partie de l\'application qui utilise le réseau.';

  @override
  String get adPrivacyOptions => 'Confidentialité des publicités';

  @override
  String get adPrivacyError =>
      'Les options de confidentialité sont indisponibles. Réessayez plus tard.';

  @override
  String get copyResultTooltip => 'Copier le résultat';

  @override
  String get shareResultTooltip => 'Partager le résultat';

  @override
  String get resultCopied => 'Résultat copié';

  @override
  String get tryExample => 'Essayer l’exemple';
}
