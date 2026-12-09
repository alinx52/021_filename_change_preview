// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'Prévia de nomes de arquivo';

  @override
  String get appDescription =>
      'Visualize alterações de nomes e detecte duplicatas sem acessar seus arquivos.';

  @override
  String get languageMenuTooltip => 'Escolher idioma';

  @override
  String get privacyPolicy => 'Política de privacidade';

  @override
  String get appearanceTooltip => 'Escolher aparência';

  @override
  String get appearanceMaterial => 'Material';

  @override
  String get appearanceFlat => 'Plana';

  @override
  String get appearanceSoft => 'Suave';

  @override
  String get purpose =>
      'Visualize alterações sem acessar ou renomear arquivos. Digite um nome por linha não vazia.';

  @override
  String get currentFilenames => 'Nomes de arquivo atuais';

  @override
  String get filenamesHint => 'foto 1.jpg\nfoto 2.jpg';

  @override
  String get findText => 'Texto a localizar';

  @override
  String get replaceWith => 'Substituir por';

  @override
  String get prefix => 'Prefixo';

  @override
  String get suffix => 'Sufixo';

  @override
  String get stemOnly => 'Aplicar somente ao nome sem extensão';

  @override
  String get previewChanges => 'Visualizar alterações';

  @override
  String get clearInput => 'Limpar entrada';

  @override
  String get previewResults => 'Resultados da prévia';

  @override
  String changedCount(int count) {
    return 'Alterados: $count';
  }

  @override
  String unchangedCount(int count) {
    return 'Inalterados: $count';
  }

  @override
  String collisionsCount(int count) {
    return 'Duplicatas: $count';
  }

  @override
  String rowNumber(int row) {
    return 'Linha $row';
  }

  @override
  String duplicateRows(String rows) {
    return 'Nome proposto duplicado nas linhas $rows';
  }

  @override
  String get errorNoFilenames => 'Digite pelo menos um nome de arquivo.';

  @override
  String get errorTooManyCharacters =>
      'A entrada não pode exceder 50.000 caracteres.';

  @override
  String get errorTooManyFilenames => 'Digite no máximo 500 nomes de arquivo.';

  @override
  String get errorNoRule => 'Adicione pelo menos uma regra de alteração.';

  @override
  String get errorForbiddenCharacter =>
      'Nomes e regras não podem conter caracteres de controle, / ou \\.';

  @override
  String get errorEmptyProposedName =>
      'Uma regra produz um nome de arquivo vazio.';

  @override
  String get errorProposedNameTooLong =>
      'Um nome proposto excede 255 caracteres Unicode.';

  @override
  String get helpTooltip => 'Ajuda e guia';

  @override
  String get helpTitle => 'Guia de Prévia de Alteração de Nomes';

  @override
  String get helpProblemSolvedTitle => 'Problema resolvido';

  @override
  String get helpProblemSolvedContent =>
      'Mostra como uma lista de nomes de arquivo ficaria após localizar e substituir, adicionar um prefixo e um sufixo, e marca os nomes propostos que ficariam idênticos, sem abrir, renomear nem acessar nenhum arquivo.';

  @override
  String get helpHowToUseTitle => 'Como usar';

  @override
  String get helpHowToUseContent =>
      '1. Digite ou cole os nomes em Nomes de arquivo atuais, um por linha. Linhas em branco são ignoradas e os espaços nas pontas são removidos.\n2. Preencha o que precisar entre Texto a localizar, Substituir por, Prefixo e Sufixo. A busca diferencia maiúsculas de minúsculas; deixe-a vazia para apenas adicionar prefixo ou sufixo.\n3. Com Aplicar somente ao nome sem extensão ativado, a extensão após o último ponto não muda; desative para alterar o nome inteiro.\n4. Toque em Visualizar alterações. Limpar entrada esvazia todos os campos e remove a prévia.';

  @override
  String get helpReadingResultsTitle => 'Leitura dos resultados';

  @override
  String get helpReadingResultsContent =>
      'Alterados, Inalterados e Duplicatas resumem a lista. Cada linha mostra seu número, o nome original e, depois da seta, o nome proposto. As regras são aplicadas nesta ordem: todas as ocorrências do texto a localizar são substituídas, depois o prefixo é adicionado e, por fim, o sufixo. Quando nomes propostos são exatamente iguais, cada um é marcado com Nome proposto duplicado nas linhas e os números das linhas.';

  @override
  String get helpExampleTitle => 'Exemplo';

  @override
  String get helpExampleContent =>
      'Nomes de arquivo atuais: photo 1.jpg, photo 2.jpg, photo 3.jpg\nTexto a localizar: photo · Substituir por: trip · Sufixo: _web · Aplicar somente ao nome sem extensão: ativado\ntrip 1_web.jpg\ntrip 2_web.jpg\ntrip 3_web.jpg\nAlterados: 3 · Inalterados: 0 · Duplicatas: 0';

  @override
  String get helpLimitsTitle => 'Validação e limites';

  @override
  String get helpLimitsContent =>
      'Digite de 1 a 500 nomes de arquivo e no máximo 50.000 caracteres, e defina pelo menos uma regra: um texto a localizar diferente de Substituir por, um prefixo ou um sufixo. Nomes e regras não podem conter caracteres de controle, / ou \\. Uma regra não pode gerar um nome vazio nem um nome com mais de 255 caracteres Unicode. No modo somente nome, um ponto que seja o primeiro ou o último caractere não é tratado como separador de extensão. Duplicatas são correspondências exatas que diferenciam maiúsculas de minúsculas; o app não verifica as regras de nomes de nenhum sistema operacional. Após um erro, a última prévia válida continua na tela.';

  @override
  String get helpDataAndPrivacyTitle => 'Dados locais e anúncios';

  @override
  String get helpDataAndPrivacyContent =>
      'Os últimos nomes de arquivo, regras e a visualização ficam salvos apenas neste dispositivo e são restaurados na próxima vez que você abrir o app; Limpar entrada os remove. O app nunca lê, renomeia nem salva arquivos, não lê a área de transferência por conta própria e não precisa de permissão de armazenamento nem de conta; o próprio app não envia nada a um servidor. A visualização só sai do app quando você toca em Copiar resultado, que coloca o texto na área de transferência, ou em Compartilhar resultado, que entrega o texto, incluindo os nomes de arquivo, ao app que você escolher na janela de compartilhamento do sistema; esse app decide então para onde o texto vai.O idioma e a aparência escolhidos também ficam salvos neste dispositivo. O banner padrão do AdMob na parte inferior da tela é a única parte do app que usa a rede.';

  @override
  String get adPrivacyOptions => 'Privacidade dos anúncios';

  @override
  String get adPrivacyError =>
      'As opções de privacidade estão indisponíveis. Tente novamente mais tarde.';

  @override
  String get copyResultTooltip => 'Copiar resultado';

  @override
  String get shareResultTooltip => 'Compartilhar resultado';

  @override
  String get resultCopied => 'Resultado copiado';

  @override
  String get tryExample => 'Testar exemplo';
}

/// The translations for Portuguese, as used in Brazil (`pt_BR`).
class AppLocalizationsPtBr extends AppLocalizationsPt {
  AppLocalizationsPtBr() : super('pt_BR');

  @override
  String get appTitle => 'Prévia de nomes de arquivo';

  @override
  String get appDescription =>
      'Visualize alterações de nomes e detecte duplicatas sem acessar seus arquivos.';

  @override
  String get languageMenuTooltip => 'Escolher idioma';

  @override
  String get privacyPolicy => 'Política de privacidade';

  @override
  String get appearanceTooltip => 'Escolher aparência';

  @override
  String get appearanceMaterial => 'Material';

  @override
  String get appearanceFlat => 'Plana';

  @override
  String get appearanceSoft => 'Suave';

  @override
  String get purpose =>
      'Visualize alterações sem acessar ou renomear arquivos. Digite um nome por linha não vazia.';

  @override
  String get currentFilenames => 'Nomes de arquivo atuais';

  @override
  String get filenamesHint => 'foto 1.jpg\nfoto 2.jpg';

  @override
  String get findText => 'Texto a localizar';

  @override
  String get replaceWith => 'Substituir por';

  @override
  String get prefix => 'Prefixo';

  @override
  String get suffix => 'Sufixo';

  @override
  String get stemOnly => 'Aplicar somente ao nome sem extensão';

  @override
  String get previewChanges => 'Visualizar alterações';

  @override
  String get clearInput => 'Limpar entrada';

  @override
  String get previewResults => 'Resultados da prévia';

  @override
  String changedCount(int count) {
    return 'Alterados: $count';
  }

  @override
  String unchangedCount(int count) {
    return 'Inalterados: $count';
  }

  @override
  String collisionsCount(int count) {
    return 'Duplicatas: $count';
  }

  @override
  String rowNumber(int row) {
    return 'Linha $row';
  }

  @override
  String duplicateRows(String rows) {
    return 'Nome proposto duplicado nas linhas $rows';
  }

  @override
  String get errorNoFilenames => 'Digite pelo menos um nome de arquivo.';

  @override
  String get errorTooManyCharacters =>
      'A entrada não pode exceder 50.000 caracteres.';

  @override
  String get errorTooManyFilenames => 'Digite no máximo 500 nomes de arquivo.';

  @override
  String get errorNoRule => 'Adicione pelo menos uma regra de alteração.';

  @override
  String get errorForbiddenCharacter =>
      'Nomes e regras não podem conter caracteres de controle, / ou \\.';

  @override
  String get errorEmptyProposedName =>
      'Uma regra produz um nome de arquivo vazio.';

  @override
  String get errorProposedNameTooLong =>
      'Um nome proposto excede 255 caracteres Unicode.';

  @override
  String get helpTooltip => 'Ajuda e guia';

  @override
  String get helpTitle => 'Guia de Prévia de Alteração de Nomes';

  @override
  String get helpProblemSolvedTitle => 'Problema resolvido';

  @override
  String get helpProblemSolvedContent =>
      'Mostra como uma lista de nomes de arquivo ficaria após localizar e substituir, adicionar um prefixo e um sufixo, e marca os nomes propostos que ficariam idênticos, sem abrir, renomear nem acessar nenhum arquivo.';

  @override
  String get helpHowToUseTitle => 'Como usar';

  @override
  String get helpHowToUseContent =>
      '1. Digite ou cole os nomes em Nomes de arquivo atuais, um por linha. Linhas em branco são ignoradas e os espaços nas pontas são removidos.\n2. Preencha o que precisar entre Texto a localizar, Substituir por, Prefixo e Sufixo. A busca diferencia maiúsculas de minúsculas; deixe-a vazia para apenas adicionar prefixo ou sufixo.\n3. Com Aplicar somente ao nome sem extensão ativado, a extensão após o último ponto não muda; desative para alterar o nome inteiro.\n4. Toque em Visualizar alterações. Limpar entrada esvazia todos os campos e remove a prévia.';

  @override
  String get helpReadingResultsTitle => 'Leitura dos resultados';

  @override
  String get helpReadingResultsContent =>
      'Alterados, Inalterados e Duplicatas resumem a lista. Cada linha mostra seu número, o nome original e, depois da seta, o nome proposto. As regras são aplicadas nesta ordem: todas as ocorrências do texto a localizar são substituídas, depois o prefixo é adicionado e, por fim, o sufixo. Quando nomes propostos são exatamente iguais, cada um é marcado com Nome proposto duplicado nas linhas e os números das linhas.';

  @override
  String get helpExampleTitle => 'Exemplo';

  @override
  String get helpExampleContent =>
      'Nomes de arquivo atuais: photo 1.jpg, photo 2.jpg, photo 3.jpg\nTexto a localizar: photo · Substituir por: trip · Sufixo: _web · Aplicar somente ao nome sem extensão: ativado\ntrip 1_web.jpg\ntrip 2_web.jpg\ntrip 3_web.jpg\nAlterados: 3 · Inalterados: 0 · Duplicatas: 0';

  @override
  String get helpLimitsTitle => 'Validação e limites';

  @override
  String get helpLimitsContent =>
      'Digite de 1 a 500 nomes de arquivo e no máximo 50.000 caracteres, e defina pelo menos uma regra: um texto a localizar diferente de Substituir por, um prefixo ou um sufixo. Nomes e regras não podem conter caracteres de controle, / ou \\. Uma regra não pode gerar um nome vazio nem um nome com mais de 255 caracteres Unicode. No modo somente nome, um ponto que seja o primeiro ou o último caractere não é tratado como separador de extensão. Duplicatas são correspondências exatas que diferenciam maiúsculas de minúsculas; o app não verifica as regras de nomes de nenhum sistema operacional. Após um erro, a última prévia válida continua na tela.';

  @override
  String get helpDataAndPrivacyTitle => 'Dados locais e anúncios';

  @override
  String get helpDataAndPrivacyContent =>
      'Os últimos nomes de arquivo, regras e a visualização ficam salvos apenas neste dispositivo e são restaurados na próxima vez que você abrir o app; Limpar entrada os remove. O app nunca lê, renomeia nem salva arquivos, não lê a área de transferência por conta própria e não precisa de permissão de armazenamento nem de conta; o próprio app não envia nada a um servidor. A visualização só sai do app quando você toca em Copiar resultado, que coloca o texto na área de transferência, ou em Compartilhar resultado, que entrega o texto, incluindo os nomes de arquivo, ao app que você escolher na janela de compartilhamento do sistema; esse app decide então para onde o texto vai.O idioma e a aparência escolhidos também ficam salvos neste dispositivo. O banner padrão do AdMob na parte inferior da tela é a única parte do app que usa a rede.';

  @override
  String get adPrivacyOptions => 'Privacidade dos anúncios';

  @override
  String get adPrivacyError =>
      'As opções de privacidade estão indisponíveis. Tente novamente mais tarde.';

  @override
  String get copyResultTooltip => 'Copiar resultado';

  @override
  String get shareResultTooltip => 'Compartilhar resultado';

  @override
  String get resultCopied => 'Resultado copiado';

  @override
  String get tryExample => 'Testar exemplo';
}
