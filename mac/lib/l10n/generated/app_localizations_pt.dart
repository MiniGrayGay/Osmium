import 'app_localizations.dart';

class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get serverPlanCert => 'Certificado não confiável';

  @override
  String get serverPlanHostMismatch =>
      'O domínio não corresponde ao certificado';

  @override
  String get serverPlanCertHelp =>
      'Não foi possível verificar o certificado do servidor (erro -5). A rede da escola, do trabalho ou de Wi-Fi público pode ter substituído o certificado. Entre na rede e confira a hora do sistema e as configurações do proxy ou use uma rede confiável.';

  @override
  String get serverPlanMismatchHelp =>
      'O certificado do servidor não corresponde ao domínio (erro -5). Uma página de acesso à rede, como a de um campus, pode ter interceptado a conexão. Entre na rede e confira as configurações de DNS e do proxy ou use uma rede confiável.';

  @override
  String get serverPlanPortalHelp =>
      'Entre nesta rede pelas configurações de rede do sistema e tente novamente.';

  @override
  String get serverPlanNetworkHelp =>
      'Não foi possível conectar ao servidor. Tente novamente ou troque de rota.';

  @override
  String get serverPlanTryAgain => 'Tentar novamente';

  @override
  String get serverPlanRestricted => 'Esta rede pode ter restrições';

  @override
  String get serverPlanRestrictedBody =>
      'A aceleração internacional pode estar indisponível nesta rede. Entre na rede ou consulte o administrador.';

  @override
  String get serverPlanUnsafe =>
      'Não foi possível confirmar se a conexão é segura. Verifique a hora do sistema e as configurações de certificados ou use uma rede confiável.';

  @override
  String get serverPlanVerify =>
      'Não foi possível verificar a resposta do servidor';

  @override
  String get serverPlanRegionMismatch =>
      'As saídas de rede IPv4 e IPv6 ficam em regiões diferentes.';

  @override
  String get serverPlanLimited => 'Modo de rede restrita';

  @override
  String get serverPlanRules => 'Copiar domínio da conexão direta';

  @override
  String get serverPlanClosed => 'Fechar';

  @override
  String get serverPlanUnknownDelay => 'Sem dados';

  @override
  String get networkTestOpen => 'Iniciar diagnóstico';

  @override
  String get networkTestTesting => 'Diagnosticando a rede';

  @override
  String get networkTestComplete => 'Diagnóstico concluído';

  @override
  String get networkTestRelaysRunning => 'Testando nós de retransmissão';

  @override
  String get networkTestChecks => 'Itens de diagnóstico';

  @override
  String get networkTestRetry => 'Repetir diagnóstico';

  @override
  String get networkTestCopy => 'Copiar registro';

  @override
  String get networkTestCopied => 'Copiado';

  @override
  String get networkTestCopyFailed =>
      'Falha ao copiar. Selecione o registro e copie-o manualmente.';

  @override
  String get networkTestExpandAll => 'Expandir tudo';

  @override
  String get networkTestCollapseAll => 'Recolher tudo';

  @override
  String get networkTestExpand => 'Expandir registro';

  @override
  String get networkTestCollapse => 'Recolher registro';

  @override
  String get networkTestProblems => 'Alguns testes indicaram problemas';

  @override
  String get networkTestHelp =>
      'Expanda os testes que falharam para ver os detalhes. Confira as configurações de rede ou do proxy e tente novamente.';

  @override
  String get networkTestRelayHelp =>
      'A conexão com alguns nós de retransmissão está instável. Expanda um nó para ver os detalhes.';

  @override
  String get networkTestAccess => 'Acesso à rede e permissões';

  @override
  String get networkTestSignal => 'Intensidade do sinal';

  @override
  String get networkTestDns => 'Resolução de DNS';

  @override
  String get networkTestSecurity => 'Conexão segura';

  @override
  String get networkTestMainlandLatency =>
      'Aceleração na China continental - Latência';

  @override
  String get networkTestInternationalLatency =>
      'Aceleração internacional - Latência';

  @override
  String get networkTestMainlandHealth =>
      'Aceleração na China continental - Status do serviço';

  @override
  String get networkTestInternationalHealth =>
      'Aceleração internacional - Status do serviço';

  @override
  String get networkTestRelays => 'Nós de retransmissão candidatos';

  @override
  String get networkTestAllRelays => 'Nós de retransmissão globais';

  @override
  String get networkTestRunGlobal => 'Testar nós globais';

  @override
  String get networkTestRunCandidates => 'Testar só os nós candidatos';

  @override
  String get networkTestCandidate => 'Candidato';

  @override
  String get networkTestStop => 'Parar teste';

  @override
  String get networkTestStopped => 'Interrompido';

  @override
  String get networkTestConnected => 'Conectado';

  @override
  String get networkTestOffline => 'Sem internet';

  @override
  String get networkTestPortal => 'A rede exige autenticação';

  @override
  String get networkTestDenied => 'Sem permissão de acesso à rede';

  @override
  String get networkTestUnknown => 'Não informado pelo sistema';

  @override
  String get networkTestUnknownRegion => 'Região desconhecida';

  @override
  String get networkTestWired => 'Não se aplica';

  @override
  String get networkTestPassed => 'Normal';

  @override
  String get networkTestPartial => 'Aprovação parcial';

  @override
  String get networkTestFailed => 'Falha';

  @override
  String get networkTestCertificate => 'Erro de certificado (-5)';

  @override
  String get networkTestAvailable => 'Disponível';

  @override
  String get networkTestUnavailable => 'Indisponível';

  @override
  String get networkTestNoReport => 'Status não recebido';

  @override
  String get networkTestRunning => 'Testando';

  @override
  String get networkTestDisconnected => 'Sem conexão com o servidor';

  @override
  String get networkTestLogin => 'Entre primeiro.';

  @override
  String get networkTestBusy => 'Tente novamente mais tarde.';

  @override
  String get networkTestTimeout => 'Tempo esgotado';

  @override
  String get networkTestNoNodes => 'Nenhum nó disponível para testar.';

  @override
  String get networkTestNodeOffline => 'Offline';

  @override
  String get networkTestIneligible => 'Teste indisponível no momento';

  @override
  String get networkTestPaused => 'Em pausa';

  @override
  String get networkTestLatency => 'ms';

  @override
  String get networkTestDbm => 'dBm';

  @override
  String get networkTestBars => 'barras';

  @override
  String get networkTestReachable => 'Acessível';

  @override
  String get networkTestLoginHelp => 'Entre antes de testar os nós globais.';

  @override
  String get networkTestDisconnectedHelp =>
      'Não foi possível obter os nós de retransmissão. Conecte-se ao servidor e tente novamente.';

  @override
  String get networkTestTestingLog => 'Waiting for results...';

  @override
  String get serverPlanTitle => 'Escolher rota do serviço';

  @override
  String get serverPlanSubtitle =>
      'As duas rotas usam a mesma conta e lista de dispositivos. Você pode trocar de rota em Configurações.';

  @override
  String get serverPlanOptimized => 'Aceleração na China continental';

  @override
  String get serverPlanInternational => 'Aceleração internacional';

  @override
  String get serverPlanOptimizedDetail =>
      'Disponível no mundo todo e otimizada para a China continental, Hong Kong e Macau.';

  @override
  String get serverPlanInternationalDetail =>
      'Otimizada para Taiwan e outras áreas da Ásia-Pacífico, o oeste dos EUA e a Europa.';

  @override
  String get serverPlanSelect => 'Usar esta rota';

  @override
  String get serverPlanCurrent => 'Em uso';

  @override
  String get serverPlanChange => 'Trocar de rota';

  @override
  String get serverPlanCustom => 'Endereço personalizado';

  @override
  String get serverPlanCustomTitle => 'Servidor personalizado';

  @override
  String get serverPlanPrivateWarning =>
      'Este servidor é operado por terceiros. Use uma conta separada e não use a senha da sua conta oficial.';

  @override
  String get serverPlanIdentityError =>
      'Não foi possível confirmar a identidade do servidor. Confira o endereço e a hora do sistema ou fale com o administrador para verificar a versão e a chave do servidor.';

  @override
  String get serverPlanUseHttps => 'Usar HTTPS';

  @override
  String get serverPlanHttpWarning =>
      'O HTTP não criptografa os dados de login. Outras pessoas na rede podem ler ou alterar a senha, os códigos de verificação e os dados do dispositivo. Use apenas em redes confiáveis e nunca use a senha da conta oficial.';

  @override
  String get serverPlanCustomHint =>
      'Digite o domínio ou endereço do seu servidor. Você também pode indicar a porta.';

  @override
  String get serverPlanInvalidAddress =>
      'Confira o endereço e a porta do servidor. Os servidores oficiais só aceitam HTTPS.';

  @override
  String get serverPlanTcpPing => 'TCPing';

  @override
  String get serverPlanPing => 'Ping';

  @override
  String get serverPlanEdgeRegion => 'Região de acesso à CDN';

  @override
  String get serverPlanEdgeCandidate => 'Nós candidatos da CDN';

  @override
  String get serverPlanEdgeIndirect =>
      'A rota atual não fornece endereços públicos dos nós.';

  @override
  String get serverPlanEdgeUnverified =>
      'Falha ao verificar os nós da CDN. Tente novamente.';

  @override
  String get serverPlanPingNoReply => 'Sem resposta';

  @override
  String get serverPlanMetricUnavailable => 'Sem medição';

  @override
  String get serverPlanResponse => 'Resposta da API';

  @override
  String get serverPlanChecking => 'Comparando rotas';

  @override
  String get serverPlanCheckingShort => 'Conectando';

  @override
  String get serverPlanRetry => 'Comparar novamente';

  @override
  String get serverPlanDetails => 'Diagnóstico de rede';

  @override
  String get serverPlanHide => 'Recolher diagnóstico';

  @override
  String get serverPlanCopy => 'Copiar resultados';

  @override
  String get serverPlanCopied => 'Copiado';

  @override
  String get serverPlanSamples => 'Solicitações bem-sucedidas';

  @override
  String get serverPlanFirst => 'Primeira resposta';

  @override
  String get serverPlanLocal => 'Região da rede atual';

  @override
  String get serverPlanGateway => 'Região de saída da rota';

  @override
  String get serverPlanMainland => 'China continental';

  @override
  String get serverPlanHongKongMacau => 'Hong Kong ou Macau';

  @override
  String get serverPlanTaiwan => 'Taiwan';

  @override
  String get serverPlanOther => 'Outras regiões';

  @override
  String get serverPlanUnknown => 'Desconhecido';

  @override
  String get serverPlanDns => 'Falha na resolução do domínio';

  @override
  String get serverPlanTimeout => 'Tempo de conexão esgotado';

  @override
  String get serverPlanTls => 'Problema no certificado ou na conexão segura';

  @override
  String get serverPlanRedirect => 'Pode ser necessário fazer login na rede';

  @override
  String get serverPlanDenied => 'Solicitação restrita';

  @override
  String get serverPlanService => 'Serviço temporariamente indisponível';

  @override
  String get serverPlanNetwork => 'Falha na conexão';

  @override
  String get serverPlanInvalid => 'Resposta inesperada';

  @override
  String get serverPlanOffline =>
      'Nenhuma das duas rotas permite conexão. Você pode tentar novamente ou salvar sua escolha por enquanto.';

  @override
  String get serverPlanSplit =>
      'As rotas saem por regiões diferentes. O proxy pode estar dividindo o tráfego.';

  @override
  String get serverPlanWarnIntl =>
      'Usar a aceleração internacional mesmo assim?';

  @override
  String get serverPlanWarnIntlBody =>
      'Ao usar a aceleração internacional na China continental, o login pode demorar mais e a conexão pode ficar instável.';

  @override
  String get serverPlanWarnProxy => 'A conexão pode seguir uma rota indireta';

  @override
  String get serverPlanWarnProxyBody =>
      'Esta rota pode passar pelo exterior. Se você usa um proxy com roteamento seletivo, configure uma conexão direta para api.osmium.org.cn e tente novamente.';

  @override
  String get serverPlanWarnSlow => 'Esta rota demora para responder';

  @override
  String get serverPlanWarnSlowBody =>
      'O login ou o carregamento da lista de dispositivos pode demorar mais.';

  @override
  String get serverPlanWarnUnavailable =>
      'Conexão temporariamente indisponível';

  @override
  String get serverPlanWarnUnavailableBody =>
      'Você pode trocar de rota ou salvar sua escolha e tentar novamente mais tarde.';

  @override
  String get serverPlanProceed => 'Continuar com esta rota';

  @override
  String get serverPlanBack => 'Voltar à seleção';

  @override
  String get serverPlanCancel => 'Cancelar';

  @override
  String get serverPlanSaveError =>
      'Erro ao salvar as configurações da rota. Tente novamente.';

  @override
  String get serverPlanBusy =>
      'Encerre o controle remoto antes de trocar de rota.';

  @override
  String get serverPlanSummary => 'Rota do serviço';

  @override
  String get serverPlanMs => 'ms';

  @override
  String get sessionSignOut => 'Sair da conta do sistema ao terminar';

  @override
  String get sessionSignOutConfirm =>
      'A partir desta sessão, o Osmium tentará sair da conta do sistema neste computador sempre que o controle remoto terminar. Os programas abertos serão fechados e você poderá perder alterações não salvas. Ativar esta opção?';

  @override
  String get sessionSignOutUnavailable =>
      'Esta conexão não permite sair da conta do sistema ao terminar.';

  @override
  String get sessionSignOutPending =>
      'Aguarde a confirmação do computador remoto antes de desconectar.';

  @override
  String get sessionSignOutFailed =>
      'Não foi possível sair da conta do sistema. Confira as permissões do sistema neste computador.';

  @override
  String get allowSessionClipboard =>
      'Permitir compartilhar a área de transferência no controle remoto';

  @override
  String get sessionClipboardScope =>
      'Vale tanto ao controlar outro dispositivo quanto ao receber controle remoto. Desativar interrompe a sincronização de texto, imagens e colagem de arquivos. As preferências de cada dispositivo são mantidas e a transferência independente de arquivos não é afetada.';

  @override
  String get sessionClipboardLocked =>
      'Enquanto este dispositivo estiver sob controle remoto, só será possível desativar o compartilhamento. Você poderá reativá-lo ao fim da sessão.';

  @override
  String get cloudProviderLabel => 'Serviços em nuvem fornecidos por';

  @override
  String get cloudProviderLambda => 'Λ Lambda';

  @override
  String get cloudProviderAnd => 'e';

  @override
  String get cloudProviderAliyun => 'Aliyun';

  @override
  String get hardwareKeyTitle => 'Chave de segurança física';

  @override
  String get hardwareKeyCreate => 'Adicionar chave de segurança física';

  @override
  String get hardwareKeySignIn => 'Entrar com chave de segurança física';

  @override
  String get hardwareKeyPick => 'Escolher chave de segurança física';

  @override
  String get hardwareKeyLabel => 'Nome da chave';

  @override
  String get hardwareKeyCreateHelp =>
      'Digite a senha de login e siga as instruções do sistema para criar uma chave neste dispositivo.';

  @override
  String get hardwareKeyNoLocal =>
      'Não há chaves disponíveis neste dispositivo. Entre de outra forma e adicione uma chave de segurança física em Conta e segurança.';

  @override
  String get hardwareKeyFailed =>
      'Verificação com chave física incompleta. Verifique se o dispositivo é compatível e tem bloqueio de tela configurado ou entre de outra forma.';

  @override
  String get hardwareKeyAdded =>
      'Chave de segurança física adicionada. Você já pode usá-la no login rápido.';

  @override
  String get hardwareKeyNameLimit =>
      'Digite um nome de até 40 caracteres para a chave.';

  @override
  String get termAdmin => 'Solicitar permissões de administrador';

  @override
  String get termAdminHost =>
      'Solicitar permissões de administrador no terminal atual';

  @override
  String get termAdminPrompt =>
      'Quem controla este computador está solicitando permissões de administrador no terminal atual. Autorize apenas se confiar nessa pessoa. A autorização do sistema também é necessária. Digite exit para voltar ao terminal comum.';

  @override
  String get termAdminInfo =>
      'Após a autorização, você continuará no mesmo terminal. No Windows, confirme a permissão do sistema no computador remoto. No macOS e no Linux, siga as instruções do terminal. Digite exit para voltar ao terminal comum.';

  @override
  String get termAdminDenied =>
      'O sistema não concedeu permissão ou o outro dispositivo não aceita esta operação.';

  @override
  String get termAdminRequested =>
      'Autorização solicitada. Siga as instruções do sistema.';

  @override
  String get termLeftKey => '←';

  @override
  String get termRightKey => '→';

  @override
  String get termUpKey => '↑';

  @override
  String get termDownKey => '↓';

  @override
  String get termTitle => 'Terminal';

  @override
  String get termList => 'Lista de terminais';

  @override
  String get termLocal => 'Terminal local';

  @override
  String get termNew => 'Novo terminal';

  @override
  String get termRefresh => 'Atualizar';

  @override
  String get termOpen => 'Abrir';

  @override
  String get termDetach => 'Manter aberto e voltar';

  @override
  String get termTerminate => 'Encerrar';

  @override
  String get termEndConfirm =>
      'O terminal e as tarefas em execução serão encerrados imediatamente. Não será possível recuperá-los.';

  @override
  String get termCancel => 'Cancelar';

  @override
  String get termOK => 'OK';

  @override
  String get termEmpty => 'Nenhum terminal';

  @override
  String get termLoading => 'Obtendo lista de terminais';

  @override
  String get termDefault => 'Terminal padrão';

  @override
  String get termPowerShell => 'PowerShell';

  @override
  String get termCmd => 'Prompt de Comando';

  @override
  String get termShell => 'Shell do sistema';

  @override
  String get termGit => 'Terminal do Git';

  @override
  String get termGitBash => 'Git Bash';

  @override
  String get termAttached => 'Em uso';

  @override
  String get termIdle => 'Mantido em segundo plano';

  @override
  String get termUnavailable =>
      'Terminal indisponível. Verifique se a criptografia e o controle de entrada estão ativados.';

  @override
  String get termDenied =>
      'O dispositivo remoto não autorizou esta operação no terminal.';

  @override
  String get termBusy =>
      'O terminal está em uso ou o limite de terminais foi atingido.';

  @override
  String get termWait => 'Aguardando confirmação do dispositivo remoto';

  @override
  String get termEnded => 'Este terminal foi desconectado.';

  @override
  String get termTimeout => 'Tempo de confirmação esgotado. Tente novamente.';

  @override
  String get termOld =>
      'A versão remota permite apenas uma conexão por terminal. Fechar a janela encerrará este terminal.';

  @override
  String get termIdleTime => 'Tempo de inatividade do terminal';

  @override
  String get termIdleInfo =>
      'Após desconectar, por quanto tempo o terminal pode ficar inativo antes de fechar? Escolha entre 1 e 10080 minutos. O padrão é 1440.';

  @override
  String get termMinutes => 'minutos';

  @override
  String get termHours => 'horas';

  @override
  String get termSeconds => 'segundos';

  @override
  String get termRetained =>
      'Tempo de inatividade para encerrar após desconectar';

  @override
  String get termElapsed => 'Tempo em execução';

  @override
  String get termLeft => 'Restante';

  @override
  String get termManage => 'Gerenciar terminais';

  @override
  String get termBack => 'Voltar à lista';

  @override
  String get termKeys => 'Ações rápidas';

  @override
  String get termCopy => 'Copiar seleção';

  @override
  String get termPaste => 'Colar';

  @override
  String get termPasteConfirm =>
      'A área de transferência contém quebras de linha ou caracteres de controle. Colar pode executar comandos imediatamente. Continuar?';

  @override
  String get termClear => 'Limpar tela';

  @override
  String get termInterrupt => 'Interromper';

  @override
  String get termUp => 'Comando anterior';

  @override
  String get termDown => 'Próximo comando';

  @override
  String get termFind => 'Buscar';

  @override
  String get termZoomIn => 'Aumentar fonte';

  @override
  String get termZoomOut => 'Diminuir fonte';

  @override
  String get termResetFont => 'Restaurar tamanho da fonte';

  @override
  String get termKeyboard => 'Teclado';

  @override
  String get termExpired => 'Este terminal foi encerrado. Atualize a lista.';

  @override
  String get termDefaultInfo =>
      'Usar o PowerShell de preferência e o cmd se ele não estiver disponível.';

  @override
  String get termQuick => 'Teclas frequentes';

  @override
  String get termAuth =>
      'Permitir que a outra pessoa gerencie os terminais deste computador? Após a desconexão, eles continuarão em execução até o limite de inatividade. Só dispositivos autenticados da mesma conta poderão se reconectar sem nova confirmação.';

  @override
  String get termLocalInfo =>
      'Gerencie os terminais mantidos neste computador. Encerrar um terminal interrompe as tarefas em execução nele.';

  @override
  String get termMore => 'Mais ações';

  @override
  String get termCtrl => 'Ctrl';

  @override
  String get termAlt => 'Alt';

  @override
  String get termTab => 'Tab';

  @override
  String get termEsc => 'Esc';

  @override
  String get termHome => 'Home';

  @override
  String get termEnd => 'End';

  @override
  String get termEnter => 'Enter';

  @override
  String get termSwitch => 'Alternar terminal';

  @override
  String get termTooLong => 'O conteúdo excede 128 KiB. Cole em partes.';

  @override
  String get termSession => 'Sessões de terminal';

  @override
  String get termLocalOnly => 'Gerencie os terminais neste computador.';

  @override
  String get inkMode => 'Anotações';

  @override
  String get inkPencil => 'Lápis';

  @override
  String get inkWatercolor => 'Pincel de aquarela';

  @override
  String get inkCrayon => 'Giz de cera';

  @override
  String get inkArrow => 'Seta';

  @override
  String get inkRectangle => 'Retângulo';

  @override
  String get inkOval => 'Elipse';

  @override
  String get inkErase => 'Borracha';

  @override
  String get inkUndo => 'Desfazer';

  @override
  String get inkRedo => 'Refazer';

  @override
  String get inkColor => 'Cor';

  @override
  String get inkWidth => 'Espessura';

  @override
  String get inkClear => 'Limpar anotações';

  @override
  String get inkClose => 'Encerrar anotações';

  @override
  String get inkShared => 'Visíveis no dispositivo remoto';

  @override
  String get inkPrivate => 'Visíveis só para mim';

  @override
  String get inkThrough => 'Permitir cliques através das anotações';

  @override
  String get inkDraw => 'Continuar desenhando';

  @override
  String get inkMove => 'Mover barra de ferramentas';

  @override
  String get inkTools => 'Pincéis e formas';

  @override
  String get inkLocalOnly =>
      'Por enquanto, as anotações só aparecem neste dispositivo.';

  @override
  String get steamAccount => 'Entrar ou trocar de conta da Steam';

  @override
  String get steamSwitch => 'Escolher conta e iniciar';

  @override
  String get steamGuest =>
      'O seletor de contas da Steam será aberto no computador de destino. Se necessário, a Steam será reiniciada quando estiver ociosa. Entre temporariamente apenas em computadores confiáveis. Escolha “Adicionar conta”, desmarque “Lembrar de mim” e leia o código QR com o aplicativo da Steam no celular. Encerrar o controle remoto não encerra a sessão da Steam. Saia da conta manualmente antes de terminar.';

  @override
  String get steamLibrary => 'Biblioteca Steam';

  @override
  String get steamLibraryHint =>
      'Ver jogos e programas da Steam instalados em dispositivos Windows';

  @override
  String get steamSearch => 'Buscar por nome ou ID do aplicativo Steam';

  @override
  String get steamRefresh => 'Verificar novamente';

  @override
  String get steamInstalled => 'Instalado';

  @override
  String get steamAdded => 'Adicionado';

  @override
  String get steamSelect => 'Escolher aplicativo';

  @override
  String get steamAdd => 'Adicionar ao início rápido';

  @override
  String get steamEmpty => 'Nenhum aplicativo instalado corresponde à busca.';

  @override
  String get steamPartial =>
      'Algumas bibliotecas estão inacessíveis. Os demais aplicativos são exibidos.';

  @override
  String get steamMissing =>
      'A Steam não foi encontrada. Instale-a primeiro no computador de destino.';

  @override
  String get steamGameMissing =>
      'Aplicativo não encontrado no computador de destino. Verifique a biblioteca Steam novamente.';

  @override
  String get steamOfflineHost =>
      'O dispositivo está offline. Não foi possível ler a biblioteca Steam.';

  @override
  String get steamNotSupported =>
      'Atualize o Osmium no computador Windows de destino para uma versão compatível com a biblioteca Steam.';

  @override
  String get steamUnavailable =>
      'Não foi possível ler os dados da Steam. Tente novamente mais tarde.';

  @override
  String get steamDisabled =>
      'Ative o início rápido no computador Windows de destino e confirme que a mesma conta está conectada.';

  @override
  String get steamBusy =>
      'Há um programa em execução ou em atualização na Steam. Feche-o ou aguarde o fim da atualização no computador de destino antes de mudar de modo.';

  @override
  String get steamRestart =>
      'Não é possível mudar o modo da Steam com segurança. Saia da Steam normalmente no computador de destino e tente novamente.';

  @override
  String get accountPickerTitle => 'Trocar de conta';

  @override
  String get accountPickerAdd => 'Adicionar conta';

  @override
  String get accountPickerCurrent => 'Conta atual';

  @override
  String get accountPickerSwitch => 'Trocar';

  @override
  String get accountPickerRemove => 'Remover deste dispositivo';

  @override
  String get accountPickerForget =>
      'Se remover esta conta do dispositivo, será preciso entrar de novo. A conta e os dados na nuvem serão mantidos.';

  @override
  String get accountPickerFailed =>
      'Não foi possível verificar a conta ou salvar os dados de login. Tente novamente mais tarde.';

  @override
  String get accountPickerBusy =>
      'Encerre primeiro o controle remoto ou a operação em andamento na conta.';

  @override
  String get accountPickerExpired =>
      'A sessão não é mais válida. Entre novamente.';

  @override
  String get accountPickerNoEmail => 'Nenhum e-mail vinculado';

  @override
  String get accountPickerEmpty =>
      'Nenhuma outra conta salva neste dispositivo.';

  @override
  String get steamOfflineUnavailable =>
      'Não foi possível confirmar se a Steam entrou no modo offline. Entre no computador de destino e conclua as atualizações do jogo.';

  @override
  String get steamInvalidClient =>
      'Não foi possível verificar a assinatura da Valve no cliente Steam. A inicialização foi cancelada.';

  @override
  String get steamTitle => 'Modo de inicialização da Steam';

  @override
  String get steamGlobal => 'Modo de inicialização global';

  @override
  String get steamSpecific => 'Modo de inicialização deste aplicativo';

  @override
  String get steamInherit => 'Usar configurações globais';

  @override
  String get steamAsk => 'Perguntar sempre';

  @override
  String get steamOnline => 'Iniciar online';

  @override
  String get steamOffline => 'Iniciar offline';

  @override
  String get steamRemember => 'Lembrar a escolha para este aplicativo';

  @override
  String get steamNote =>
      'Mudar de modo pode exigir a reinicialização da Steam. Para iniciar offline, entre na conta e conclua as atualizações antes. Alguns aplicativos ainda exigem verificação online.';

  @override
  String get steamPolicyHint =>
      'Compartilhado entre todos os dispositivos da conta. As configurações de cada aplicativo têm prioridade sobre as globais.';

  @override
  String get steamSettings => 'Configurações de inicialização da Steam';

  @override
  String get steamOverrides => 'Aplicativos com configurações próprias';

  @override
  String get steamSaveFailed =>
      'Não foi possível sincronizar as configurações de inicialização da Steam. Tente novamente mais tarde.';

  @override
  String get steamChoose => 'Escolher modo de inicialização';

  @override
  String get steamConfirm => 'Confirmar';

  @override
  String get steamCancel => 'Cancelar';

  @override
  String get steamBack => 'Voltar';

  @override
  String get steamNext => 'Próxima página';

  @override
  String get steamPrevious => 'Página anterior';

  @override
  String get steamManage => 'Gerenciar';

  @override
  String get steamLaunch => 'Iniciar';

  @override
  String get steamPublisher => 'Distribuidora';

  @override
  String get steamVersion => 'Versão do arquivo';

  @override
  String get steamBuild => 'Número da compilação da Steam';

  @override
  String get steamSize => 'Tamanho da instalação';

  @override
  String get steamId => 'ID do aplicativo';

  @override
  String get steamAbout => 'Descrição';

  @override
  String get steamCommunity => 'Central da comunidade';

  @override
  String get steamWorkshop => 'Oficina';

  @override
  String get steamOpenWorkshop => 'Abrir Oficina na Steam';

  @override
  String get steamNoWorkshop =>
      'Este aplicativo não é compatível com a Oficina Steam.';

  @override
  String get steamNoDescription =>
      'A descrição da loja está indisponível. Você ainda pode tentar iniciar o aplicativo.';

  @override
  String get steamUnknown => 'Sem dados';

  @override
  String get steamAuthHint =>
      'Se precisar entrar ou escolher uma opção de inicialização, faça isso na janela da Steam no computador de destino.';

  @override
  String get steamTarget => 'Computador de destino';

  @override
  String get steamNoHost =>
      'Nenhum computador Windows online com início rápido ativado.';

  @override
  String get steamLoading => 'Lendo a biblioteca Steam';

  @override
  String get steamOpenError =>
      'Não foi possível abrir o link. Tente novamente mais tarde.';

  @override
  String get steamDetails => 'Ver detalhes';

  @override
  String get steamAlreadyAdded =>
      'Este aplicativo já está no início rápido deste computador.';

  @override
  String get steamSaved => 'Salvo';

  @override
  String get crashReporting => 'Enviar relatórios de erros e falhas';

  @override
  String get crashReportingHint =>
      'Após o login, o administrador recebe o UID da conta, o método de login, o texto original da exceção, a pilha de chamadas e o ambiente de execução. Desativar esta opção exclui os relatórios pendentes.';

  @override
  String get crashReportingFailed =>
      'Não foi possível salvar as configurações de relatórios. Confira as permissões de armazenamento local.';

  @override
  String get factorPassword => 'Senha de login';

  @override
  String get factorOtp => 'Código de 6 dígitos do app autenticador';

  @override
  String get factorFailed =>
      'Verificação incompleta. Tente novamente mais tarde.';

  @override
  String get factorPhoneTitle => 'Confirmar login no celular';

  @override
  String get factorPhoneDenied => 'Login recusado.';

  @override
  String get factorPhoneExpired =>
      'A solicitação de confirmação expirou. Entre novamente.';

  @override
  String get factorPhoneDisable => 'Desativar confirmação no celular';

  @override
  String get factorPhoneDisabled => 'Confirmação no celular desativada.';

  @override
  String get factorPhoneConfirm => 'Confirmar';

  @override
  String get factorPhoneSeconds => 'Tempo restante';

  @override
  String get factorPhoneUseCode => 'Usar app autenticador';

  @override
  String get hardwareKeyCancel => 'Cancelar';

  @override
  String get hardwareKeyLinuxHint =>
      'Conecte uma chave de segurança compatível com FIDO2. Se solicitado, digite o PIN e toque na chave. Se a chave tiver leitor de impressão digital integrado, deixe o PIN em branco.';

  @override
  String get hardwareKeyLinuxPin => 'PIN da chave de segurança (opcional)';

  @override
  String get hardwareKeyLinuxFailed =>
      'Não foi possível usar a chave de segurança. Verifique se o libfido2 está instalado e conecte apenas uma chave FIDO2 compatível com verificação de usuário. Tente novamente.';

  @override
  String get factorPhoneSend => 'Enviar para confirmação no celular';

  @override
  String get factorPhoneInstructions =>
      'Abra o Osmium no celular vinculado, confira o dispositivo que quer entrar, digite os números abaixo e confirme.';

  @override
  String get factorPhoneWaiting => 'Aguardando confirmação no celular';

  @override
  String get factorEmailSend => 'Receber código por e-mail';

  @override
  String get factorEmailCode => 'Código de verificação por e-mail';

  @override
  String get factorEmailSent => 'Digite o código de 6 dígitos do e-mail abaixo';

  @override
  String get factorEmailRetry => 'Reenviar código por e-mail';

  @override
  String get factorEmailWrong => 'O código do e-mail é inválido ou expirou.';

  @override
  String get factorEmailExisting => 'Usar o código que já recebi por e-mail';

  @override
  String get factorPhoneSetupOnMobile =>
      'Vincule um celular em Conta e segurança no aplicativo para celular.';

  @override
  String get factorPhoneManage => 'Gerenciar confirmação no celular';

  @override
  String get feedbackTitle => 'Relatar um problema';

  @override
  String get feedbackSuggest => 'Sugerir um recurso';

  @override
  String get feedbackNew => 'Escrever feedback';

  @override
  String get feedbackMine => 'Meu feedback';

  @override
  String get feedbackUpdate => 'Complementar publicação original';

  @override
  String get feedbackUpload => 'Enviar e continuar';

  @override
  String get feedbackLatest => 'Enviar o último registro';

  @override
  String get feedbackLocal =>
      'Registros locais de controle remoto (até 6, 10 MB no total)';

  @override
  String get feedbackHint =>
      'Ao continuar, os registros completos das sessões selecionadas serão enviados. Só você e os administradores poderão vê-los. Os IPs públicos serão ocultados e os IPs privados e o restante do conteúdo serão mantidos. Na página de feedback, você poderá conferir os registros antes de anexá-los a uma publicação nova ou existente.';

  @override
  String get feedbackSizeExceeded =>
      'Os registros selecionados excedem 10 MB. Selecione menos registros e tente novamente.';

  @override
  String get feedbackLegacy => 'Registro antigo, conta não verificada';

  @override
  String get feedbackHost => 'Dispositivo controlado';

  @override
  String get feedbackController => 'Dispositivo controlador';

  @override
  String get feedbackEmpty =>
      'Não há registros de controle remoto disponíveis neste dispositivo. Você pode escrever seu feedback diretamente.';

  @override
  String get feedbackManual =>
      'Entre na conta do Osmium pela página de feedback. Para anexar registros locais, entre primeiro no servidor oficial pelo aplicativo.';

  @override
  String get feedbackOpenFailed =>
      'Não foi possível abrir a página de feedback. Tente novamente ou entre manualmente para enviar feedback sem registros.';

  @override
  String get feedbackWeb => 'Entrar manualmente';

  @override
  String get feedbackReadFailed =>
      'Não foi possível ler os registros locais. Você ainda pode escrever seu feedback diretamente.';

  @override
  String get superScreen => 'Supertela';

  @override
  String get superScreenStart => 'Ativar Supertela';

  @override
  String get superScreenAdjust => 'Ajustar Supertela';

  @override
  String get superScreenExit => 'Sair da Supertela';

  @override
  String get superScreenHint =>
      'Só a tela virtual será usada. A tela física do computador remoto ficará preta e poderá acender brevemente durante os ajustes. Ao sair ou desconectar, a disposição original será restaurada. Apenas para dispositivos da mesma conta. Aceita de 30 a 240 Hz e até 144 Hz em 4K.';

  @override
  String get superScreenLocal => 'Tela deste dispositivo';

  @override
  String get superScreenPreset =>
      'Escolha uma predefinição ou personalize abaixo';

  @override
  String get superScreenInvalid =>
      'Informe dimensões pares de 320 a 3840 pixels. O lado menor aceita até 2160. Use de 30 a 240 Hz sem exceder a taxa de pixels de 4K a 144 Hz.';

  @override
  String get aBXYFaceSwapActive => 'Troca dos botões A/B e X/Y ativada';

  @override
  String get about => 'Sobre';

  @override
  String get absoluteMouseMode => 'Modo absoluto do mouse';

  @override
  String get accessCode => 'Digite o código de controle remoto';

  @override
  String get accessCodeLabel => 'Código de controle remoto';

  @override
  String get accessDeniedWhileReadingTheTargetFolder =>
      'Você não tem permissão para acessar essa pasta no computador de destino.';

  @override
  String get accessSecurity => 'Acesso e segurança';

  @override
  String get accessibility => 'Acessibilidade';

  @override
  String get accessibilityPermissionHint =>
      'Em Ajustes do Sistema → Acessibilidade, permita que o Osmium controle o teclado e o mouse.';

  @override
  String accessibleFoldersHint(Object folders) {
    return 'Acesso a $folders e suas subpastas.';
  }

  @override
  String get accessibleRootHint =>
      'O acesso inclui o diretório raiz e os discos externos montados, exceto alguns diretórios virtuais do sistema.';

  @override
  String get account => 'Gerenciamento da conta';

  @override
  String accountActionPrompt(Object action) {
    return '$action a conta?';
  }

  @override
  String get accountEmail => 'E-mail da conta';

  @override
  String get accountLinkedElsewhere =>
      'Esta conta já está vinculada a outra conta do Osmium.';

  @override
  String get accountLockedHint =>
      'O bloqueio de segurança da conta está ativo. Desbloqueie a conta primeiro.';

  @override
  String get accountRequiredForSession =>
      'Para iniciar o controle remoto, entre em uma conta ativa e sem restrições. Não é necessário entrar no dispositivo controlado.';

  @override
  String get accountSecurity => 'Conta e segurança';

  @override
  String get accountSecurityLock => 'Bloqueio de segurança da conta';

  @override
  String get accountServiceUnavailable =>
      'Não foi possível conectar ao serviço de contas';

  @override
  String get actionCancel => 'Cancelar';

  @override
  String get actionConfirm => 'OK';

  @override
  String get actionContinue => 'Continuar';

  @override
  String get actionDelete => 'Excluir';

  @override
  String get actionFailedTryAgain => 'Falha na operação. Tente novamente.';

  @override
  String get actionOk => 'OK';

  @override
  String get actionRemove => 'Remover';

  @override
  String get actionRetry => 'Tentar novamente';

  @override
  String get actionSave => 'Salvar';

  @override
  String get active => ' (Em vigor)';

  @override
  String get activeLabel => 'Status normal';

  @override
  String get activityMonitor => 'Monitor de Atividade';

  @override
  String get add => 'Adicionar';

  @override
  String get addAndManage => 'Adicionar e gerenciar';

  @override
  String get addApp => 'Adicionar programa';

  @override
  String get addDisplay => 'Adicionar tela estendida';

  @override
  String get addFolder => 'Adicionar pasta';

  @override
  String get addMapping => 'Adicionar mapeamento de portas';

  @override
  String get addPermissionHint =>
      'Clique em + abaixo da lista de permissões para adicionar o aplicativo. Reinicie o Osmium para aplicar a permissão de gravação de tela.';

  @override
  String get addQuickLaunchApp => 'Adicionar programa ao início rápido';

  @override
  String get addRule => 'Adicionar regra';

  @override
  String get advancedOptions => 'Opções avançadas';

  @override
  String get afterEachSession => 'Renovar ao fim de cada sessão';

  @override
  String get allComputers => 'Todos os computadores';

  @override
  String get allow => 'Permitir';

  @override
  String get allowCaptureSettingsDuringSession =>
      'Permitir alterações na captura durante o controle remoto';

  @override
  String get allowControllerFileTransfers =>
      'Permitir transferência de arquivos pelo dispositivo controlador';

  @override
  String get allowFileTransfersBetweenMyDevices =>
      'Permitir transferência de arquivos entre dispositivos da mesma conta';

  @override
  String get allowKeyboardAndMouseControl =>
      'Autorizar controle por teclado e mouse';

  @override
  String get allowScreenRecording => 'Autorizar gravação de tela';

  @override
  String get macPermissionHelp => 'Já ativou e ainda não funciona?';

  @override
  String get macPermissionRepairHint =>
      'Em Ajustes do Sistema → Privacidade e Segurança, selecione “Gravação da Tela e Áudio do Sistema” para gravar a tela e “Acessibilidade” para controlar o teclado e o mouse.\n\nAs permissões já ativadas podem pertencer a outra cópia. Se você modificou ou assinou novamente o aplicativo, instale primeiro a versão com a assinatura original em Aplicativos. Clique em “-” para remover a entrada antiga do Osmium. Clique em “+” para adicionar o aplicativo atual e ative as permissões. Encerre todas as cópias e reabra a que acabou de autorizar.';

  @override
  String get macPermissionInstallHint =>
      'Copie o Osmium para Aplicativos e encerre a cópia atual. Abra o Osmium em Aplicativos e conceda as permissões.';

  @override
  String get revealCurrentApp => 'Mostrar este aplicativo no Finder';

  @override
  String get allowLabel => 'Permitir acesso';

  @override
  String get allowMapping => 'Permitir mapeamento';

  @override
  String get allowMyDevicesToAccessThisFolder =>
      'Permitir que dispositivos da mesma conta acessem esta pasta';

  @override
  String get allowOpenAtLoginInSystemSettings =>
      'Permita a abertura ao iniciar sessão nos Ajustes do Sistema.';

  @override
  String get allowPortMapping => 'Permitir mapeamento de portas?';

  @override
  String get allowPrivacyScreen => 'Permitir tela de privacidade';

  @override
  String get allowQuickLaunch => 'Permitir início rápido de programas';

  @override
  String get allowRemoteAssist =>
      'Permitir que outras pessoas prestem assistência remota';

  @override
  String get allowRemoteInputControl =>
      'Permitir controle remoto por teclado, mouse e controle de jogo';

  @override
  String get allowRemotePowerControlFromSameAccount =>
      'Permitir que dispositivos da mesma conta liguem, desliguem ou reiniciem este computador remotamente';

  @override
  String get allowRemoteShellAssistance =>
      'Permitir assistência remota por shell?';

  @override
  String get allowViewingOnly => 'Permitir somente visualização';

  @override
  String get alternateSignInHint =>
      'Você pode continuar usando e-mail, código QR ou chave de acesso à conta.';

  @override
  String get appReadyForRemoteControl =>
      'Programa em primeiro plano. Iniciando controle remoto…';

  @override
  String get appUpgradeRequired =>
      'Esta versão do cliente foi desativada. Atualize para a versão mais recente.';

  @override
  String get appearance => 'Tema';

  @override
  String get audio => 'Som';

  @override
  String get audioInput => 'Áudio e entrada';

  @override
  String get audioOn => 'Som ativado';

  @override
  String get audioPermissions => 'Som e permissões';

  @override
  String get authenticatingFileChannel => 'Autenticando canal de arquivos';

  @override
  String get authorizationExpired => 'A autorização expirou';

  @override
  String get authorizationTimedOutPleaseTryAgain =>
      'O tempo para autorizar o login se esgotou. Tente novamente.';

  @override
  String get authorizationWasnTCompletedPleaseTryAgain =>
      'Autorização incompleta. Tente novamente.';

  @override
  String get authorizeRemoteAccess => 'Autorizar conexão remota';

  @override
  String get authorizeRemoteAccess1PermissionNeeded =>
      'Autorizar conexão remota (falta 1 permissão)';

  @override
  String get authorizeRemoteAccess2PermissionsNeeded =>
      'Autorizar conexão remota (faltam 2 permissões)';

  @override
  String get auto => 'Automático';

  @override
  String get autoAdjustBitrate =>
      'Usar a taxa de bits recomendada automaticamente';

  @override
  String get autoGeneratedOrCustomUsername => 'Gere um nome ou digite o seu';

  @override
  String get autoLabel => 'Seleção automática';

  @override
  String automaticOrByteRange(Object min, Object max) {
    return '0 para automático ou de $min a $max bytes';
  }

  @override
  String get automationPermissionHint =>
      'Nas permissões de Automação dos Ajustes do Sistema, permita que o Osmium controle o System Events.';

  @override
  String get av1HardwareUnsupported =>
      'Este Mac não aceita decodificação AV1 por hardware. Altere o formato de codificação em Configurações.';

  @override
  String get av1Unavailable => 'AV1 (indisponível)';

  @override
  String get avatar => 'Foto de perfil';

  @override
  String get avatarChangeCooldown =>
      'Você acabou de trocar a foto de perfil. Tente novamente mais tarde.';

  @override
  String avatarRetry(Object remaining) {
    return 'Aguarde $remaining para trocar a foto de perfil novamente.';
  }

  @override
  String get avatarReviewApproved => 'Foto de perfil aprovada e atualizada.';

  @override
  String get avatarReviewRejected =>
      'A foto de perfil não foi aprovada. Consulte a central de mensagens.';

  @override
  String get avatarReviewRejectedBody =>
      'A foto de perfil enviada não foi aprovada. Sua foto anterior foi mantida. Escolha uma imagem estática nítida que siga as regras da comunidade e envie nas configurações da conta.';

  @override
  String get avatarReviewRejectedTitle => 'Foto de perfil não aprovada';

  @override
  String get avatarReviewUnavailable =>
      'A análise da foto de perfil está indisponível. Envie a foto novamente mais tarde.';

  @override
  String get avatarSizeOrFormatError =>
      'A foto de perfil é inválida ou excede o tamanho máximo.';

  @override
  String get avatarZoom => 'Zoom da foto de perfil';

  @override
  String get back => 'Voltar';

  @override
  String get beingControlled => 'Dispositivo local sob controle remoto';

  @override
  String get blacklistedByHost =>
      'A conta do dispositivo remoto bloqueou você. Não é possível iniciar o controle remoto.';

  @override
  String blankUsesDefault(Object defaultValue) {
    return 'Deixe em branco para usar o padrão ($defaultValue)';
  }

  @override
  String get block => 'Bloquear';

  @override
  String get blockController => 'Bloquear quem controla o dispositivo…';

  @override
  String get blockTheCurrentController =>
      'Bloquear quem está controlando o dispositivo?';

  @override
  String get blocklist => 'Usuários bloqueados';

  @override
  String get blocklistIsEmpty => 'Nenhum usuário bloqueado';

  @override
  String get bossKey => 'Atalho para ocultar a janela';

  @override
  String get bossKeyCaptureHint => 'Pressione a combinação de teclas…';

  @override
  String get bossKeyConflict => 'Conflito com um atalho interno da sessão';

  @override
  String get bossKeyInvalid =>
      'Use uma tecla modificadora com A-Z, 0-9 ou F1-F24.';

  @override
  String get bossKeyRegisterFailed =>
      'Não foi possível registrar o atalho. Escolha outra combinação.';

  @override
  String get bossKeyResetDefault => 'Restaurar padrões';

  @override
  String get bossKeyShortcutTitle => 'Configurar atalho para ocultar a janela';

  @override
  String get bounceDockIconOnConnection => 'Avisar no Dock ao conectar';

  @override
  String get browserVerificationHint =>
      'O Osmium continuará o login quando você concluir a verificação no navegador.';

  @override
  String get buttonA => 'Botão A';

  @override
  String get buttonB => 'Botão B';

  @override
  String get buttonX => 'Botão X';

  @override
  String get buttonY => 'Botão Y';

  @override
  String get bypassLocalProxy => 'Ignorar o proxy local';

  @override
  String byteCount(Object count) {
    return '$count bytes';
  }

  @override
  String get canTFindOsmiumInTheList => 'Não encontrou o Osmium na lista?';

  @override
  String get canTStartTheMicrophone => 'Não foi possível iniciar o microfone.';

  @override
  String get cancel => 'Cancelar detecção';

  @override
  String get cancelLabel => 'Cancelar conexão';

  @override
  String get cannotAccessThisFolderChooseAnotherFolder =>
      'Não foi possível acessar esta pasta. Escolha outra.';

  @override
  String get cannotConnectToThisDeviceItself =>
      'Não é possível conectar este dispositivo a ele mesmo.';

  @override
  String get cannotEstablishAnEncryptedFileChannel =>
      'Não foi possível estabelecer um canal de arquivos criptografado.';

  @override
  String get cannotReadFolder => 'Não foi possível ler esta pasta.';

  @override
  String get captureEncoding => 'Captura e codificação';

  @override
  String get captureGamepadInBackground =>
      'Manter o controle de jogo ativo quando a janela perder o foco';

  @override
  String get captureLocalCursor => 'Capturar ponteiro do mouse local';

  @override
  String get capturePolicy => 'Parâmetros de captura';

  @override
  String get captureSecurity => 'Captura e segurança';

  @override
  String get captureSystemKeys => 'Capturar atalhos do sistema';

  @override
  String get change => 'Alterar';

  @override
  String get changeAvatar => 'Trocar foto de perfil';

  @override
  String get changeEmail => 'Alterar e-mail';

  @override
  String get changeImage => 'Trocar imagem';

  @override
  String characterLimit(Object max) {
    return 'Até $max caracteres';
  }

  @override
  String get checkForUpdates => 'Verificar atualizações';

  @override
  String get checkRemoteAccessAgain => 'Verificar a conexão remota novamente';

  @override
  String get checkTheSignInDetailsBeforeConfirming =>
      'Confira os dados de login antes de confirmar.';

  @override
  String get checking => 'Verificando…';

  @override
  String get chooseADeviceToUseAsADisplay =>
      'Escolha o dispositivo para usar como tela estendida.';

  @override
  String get chooseAJpgPngOrBmpImageUp =>
      'Não foi possível importar a imagem. Escolha um arquivo JPG, PNG ou BMP de até 64 MB.';

  @override
  String get chooseAppOrFolder =>
      'Primeiro, selecione ou digite a pasta de destino e o caminho do programa.';

  @override
  String get chooseFolder => 'Escolher pasta';

  @override
  String get chooseImage => 'Escolher imagem';

  @override
  String get chooseSaveLocation => 'Escolher onde salvar';

  @override
  String get clear => 'Limpar registro';

  @override
  String get clearBinding => 'Limpar associação';

  @override
  String get clearRecentConnections =>
      'Limpar o histórico de conexões recentes?';

  @override
  String get clientUpdateRequired => 'Atualize o cliente';

  @override
  String get clipboard => 'Área de transferência';

  @override
  String get clipboardFileDirection =>
      'Direção da transferência de arquivos pela área de transferência';

  @override
  String get clipboardLimitMib =>
      'Tamanho máximo da área de transferência (MiB)';

  @override
  String clipboardReadyToPaste(Object name) {
    return 'Arquivo pronto para colar: $name';
  }

  @override
  String get clipboardSizeLimit => 'Tamanho máximo da área de transferência';

  @override
  String get clipboardSync =>
      'Status da sincronização da área de transferência';

  @override
  String get clipboardSyncCanceled =>
      'Sincronização da área de transferência cancelada';

  @override
  String get clipboardSyncDenied =>
      'O dispositivo remoto não permite sincronizar a área de transferência.';

  @override
  String get clipboardSyncDisabled => 'Área de transferência desativada';

  @override
  String get clipboardSyncEnabled =>
      'Sincronização da área de transferência ativada';

  @override
  String get clipboardSyncFailed =>
      'Falha ao sincronizar a área de transferência';

  @override
  String get clipboardSyncHint =>
      'Textos, imagens e outros conteúdos que não sejam arquivos não podem ser colados se ultrapassarem o limite.';

  @override
  String get clipboardSyncPaused =>
      'Sincronização da área de transferência pausada';

  @override
  String get clipboardSyncPending =>
      'Ativada aqui, aguardando confirmação remota';

  @override
  String clipboardSyncStatusLabel(Object prefix) {
    return '${prefix}Mostrar status da sincronização da área de transferência';
  }

  @override
  String get clipboardSyncedFromHost =>
      'Área de transferência sincronizada a partir do dispositivo remoto';

  @override
  String get clipboardSyncedToHost =>
      'Área de transferência sincronizada com o dispositivo remoto';

  @override
  String get clipboardTooLargeToPaste =>
      'O conteúdo da área de transferência é grande demais para colar.';

  @override
  String get clipboardTransferFailed =>
      'Área de transferência não sincronizada';

  @override
  String get closeAndDisconnect => 'Fechar e desconectar';

  @override
  String get closeRemoteWindowPrompt =>
      'Fechar a janela encerrará esta conexão remota.';

  @override
  String get closeTheFileTransferWindowAndTryAgain =>
      'Não foi possível abrir a janela de transferência de arquivos. Feche-a e tente novamente.';

  @override
  String get closeTheRemoteWindow => 'Fechar a janela de controle remoto?';

  @override
  String get cloudRelayConnectionTimedOut =>
      'Tempo esgotado ao conectar à retransmissão na nuvem';

  @override
  String get cloudRelayOnly => 'Usar apenas retransmissão na nuvem';

  @override
  String get code => 'Código de verificação:';

  @override
  String get codeConfirmation => 'Código e confirmação neste dispositivo';

  @override
  String get commandKeyMapping => 'Mapeamento da tecla Command';

  @override
  String get compact => 'Resumido';

  @override
  String get completeYourAccountSecuritySetup =>
      'Complete os dados de segurança da conta';

  @override
  String get confirm => 'Confirmar adição';

  @override
  String get confirmBeforeClosingARemoteWindow =>
      'Confirmar antes de fechar a janela de controle remoto';

  @override
  String get confirmPassword => 'Confirmar senha';

  @override
  String get confirmPasswordLabel => 'Confirmar senha da conta';

  @override
  String get confirmRecoveryEmail => 'Confirmar e-mail de recuperação';

  @override
  String get confirmSignInOnYourPhone => 'Confirme o login no celular.';

  @override
  String get confirmUpload => 'Confirmar e enviar';

  @override
  String get confirmationTimedOut => 'Tempo de confirmação esgotado.';

  @override
  String get connect => 'Conectar';

  @override
  String get connectADeviceToAddAMapping =>
      'Conecte-se ao dispositivo para adicionar regras de mapeamento de portas.';

  @override
  String get connectAsDisplay => 'Conectar como tela estendida';

  @override
  String get connectDevice => 'Iniciar assistência';

  @override
  String get connectToADeviceToEnableMappings =>
      'Conecte-se ao dispositivo antes de ativar o mapeamento.';

  @override
  String get connected => 'Conectado';

  @override
  String connectedCount(Object count) {
    return 'Telas conectadas: $count';
  }

  @override
  String get connecting => ' - Conectando…';

  @override
  String get connectingLabel => 'Conectando…';

  @override
  String connectingTo(Object device) {
    return 'Conectando - $device';
  }

  @override
  String get connectingToTheCloudRelay =>
      'Conectando ao servidor de retransmissão na nuvem';

  @override
  String connectionException(Object error) {
    return 'Problema de conexão: $error';
  }

  @override
  String get connectionFailed => 'Falha na conexão';

  @override
  String get connectionLost => 'Conexão interrompida';

  @override
  String get connectionPromptsOff =>
      'Janela de confirmação de acesso desativada';

  @override
  String get connectionPromptsOn => 'Janela de confirmação de acesso ativada';

  @override
  String connectionRejectedReason(Object reason) {
    return 'Conexão recusada - $reason';
  }

  @override
  String get ipv6Direct => 'Conexão direta via IPv6';

  @override
  String get ipv6DirectHint =>
      'Para usar IPv6 em novas conexões diretas, ative a opção nos dois dispositivos. O padrão é P2P via IPv4. A rede local sempre usa IPv4.';

  @override
  String get conservativeNatPunch => 'Modo conservador de hole punching';

  @override
  String get constantFrameRateHint =>
      'Mantém a taxa de quadros escolhida mesmo com a imagem parada.';

  @override
  String get contactingTheHost => 'Contatando o computador de destino';

  @override
  String get continueLabel => 'Avançar';

  @override
  String get controlling => 'Controlando';

  @override
  String get controlCenter => 'Central de controle';

  @override
  String get controlPartnerDevice => 'Controlar outro dispositivo remotamente';

  @override
  String get controlThisDevice => 'Controlar este computador remotamente';

  @override
  String get controller => 'Escolher controle';

  @override
  String controllerAndHost(Object controller, Object host) {
    return '$controller controla $host remotamente';
  }

  @override
  String get controllerBehavior => 'Comportamento do controle';

  @override
  String get controllerHostOnly => 'Apenas controlador → controlado';

  @override
  String get copied => 'Copiado ✓';

  @override
  String get copyAndPasteBothWays => 'Copiar e colar nos dois sentidos';

  @override
  String get copyClose => 'Copiar e fechar';

  @override
  String get copyDeviceId => 'Copiar código de identificação';

  @override
  String get copySetupKey => 'Copiar chave de configuração';

  @override
  String get copyShare => 'Copiar e compartilhar';

  @override
  String get couldNotChangeThisMacosSetting =>
      'Não foi possível alterar este ajuste do macOS.';

  @override
  String get couldNotCheckForUpdates =>
      'Não foi possível verificar atualizações.';

  @override
  String get couldNotConnectToCloudRelay =>
      'Falha na conexão com a retransmissão na nuvem';

  @override
  String get couldNotConnectToTheRemoteDevice =>
      'Não foi possível estabelecer uma conexão de controle remoto.';

  @override
  String get couldNotGenerateQrCode => 'Não foi possível gerar o código QR.';

  @override
  String get couldNotGetTheTwoStepVerificationKey =>
      'Não foi possível obter a chave da verificação em duas etapas.';

  @override
  String get couldNotLoadHistory => 'Não foi possível obter os registros.';

  @override
  String get couldNotLoadTheNativeEngine =>
      'Não foi possível carregar o componente de controle remoto. Reabra o Osmium e tente novamente.';

  @override
  String get couldNotOpenBrowser => 'Não foi possível abrir o navegador.';

  @override
  String get couldNotOpenFileTransfer =>
      'Não foi possível abrir a janela de transferência de arquivos.';

  @override
  String get couldNotOpenSessionWindow =>
      'Não foi possível abrir a janela de controle remoto.';

  @override
  String get couldNotOpenSystemSettings =>
      'Não foi possível abrir os ajustes do sistema.';

  @override
  String get couldNotOpenTheFolderPicker =>
      'Não foi possível abrir a janela de seleção de pasta.';

  @override
  String get couldNotOpenTheLink => 'Não foi possível abrir o link.';

  @override
  String get couldNotReadAppVersion =>
      'Não foi possível ler a versão do software.';

  @override
  String get couldNotReadHostPermissionsTryAgain =>
      'Não foi possível consultar as permissões de controle remoto. Tente novamente.';

  @override
  String get couldNotReadImage => 'Não foi possível ler a imagem.';

  @override
  String get couldNotReadImageChooseADifferentImage =>
      'Não foi possível ler a imagem selecionada. Escolha outra e tente novamente.';

  @override
  String get couldNotSignOutThisDevice =>
      'Falha ao encerrar a sessão do dispositivo';

  @override
  String get couldNotStartLinking => 'Não foi possível iniciar a vinculação.';

  @override
  String get couldNotStartTheExtendedDisplayStream =>
      'O computador remoto não conseguiu iniciar a transmissão da tela estendida.';

  @override
  String get couldnTCreateTheLoginKey =>
      'Falha ao criar a chave de acesso à conta';

  @override
  String get couldnTFindTheAccount => 'Falha ao buscar a conta';

  @override
  String get couldnTGetTheLoginKey =>
      'Falha ao obter a chave de acesso à conta';

  @override
  String get couldnTLoadLinkedPlatformAccounts =>
      'Falha ao obter os dados das contas de terceiros vinculadas';

  @override
  String get couldnTLoadQuickLaunchApps =>
      'Falha ao obter a lista de início rápido';

  @override
  String get couldnTLoadTheAccount => 'Falha ao obter dados da conta';

  @override
  String get couldnTLoadTheDeviceList =>
      'Falha ao obter a lista de dispositivos';

  @override
  String get couldnTRemoveTheLoginKey =>
      'Falha ao remover a chave de acesso à conta';

  @override
  String get couldnTRemoveTheRecoveryEmail =>
      'Falha ao remover o e-mail de recuperação';

  @override
  String get couldnTSend => 'Falha no envio';

  @override
  String get couldnTSendTheCode => 'Falha ao enviar o código de verificação';

  @override
  String get couldnTSetThePassword => 'Falha ao definir a senha';

  @override
  String get couldnTStartLinkingPleaseTryAgain =>
      'Falha ao iniciar a vinculação. Tente novamente.';

  @override
  String get couldnTStartTheSignInPleaseTryAgain =>
      'Falha ao iniciar o login. Tente novamente.';

  @override
  String get couldnTUnlinkPleaseTryAgain =>
      'Falha ao desvincular. Tente novamente.';

  @override
  String get couldnTUpdateTheEmail => 'Falha ao atualizar o e-mail';

  @override
  String get couldnTUpdateTheProfile => 'Falha ao atualizar o perfil';

  @override
  String get couldnTUpdateTheRecoveryEmail =>
      'Falha ao atualizar o e-mail de recuperação';

  @override
  String get create => 'Criar';

  @override
  String get createAccount => 'Criar conta';

  @override
  String get cropAvatar => 'Recortar foto de perfil';

  @override
  String get cropAvatarReset => 'Redefinir';

  @override
  String get cropAvatarRotate => 'Girar';

  @override
  String get currentEmail => 'E-mail atual';

  @override
  String get custom => 'Personalizado';

  @override
  String get customFrameRate => 'Taxa de quadros personalizada';

  @override
  String get customResolution => 'Resolução personalizada';

  @override
  String customResolutionLabel(Object width, Object height) {
    return 'Personalizada - $width×$height';
  }

  @override
  String get dPadDown => 'Direcional ↓';

  @override
  String get dPadLeft => 'Direcional ←';

  @override
  String get dPadRight => 'Direcional →';

  @override
  String get dPadUp => 'Direcional ↑';

  @override
  String get dailySessionLimit =>
      'Devido ao número de sessões remotas de hoje, confirme que você é uma pessoa antes de continuar.';

  @override
  String get dark => 'Escuro';

  @override
  String defaultServerName(Object server) {
    return 'Servidor oficial padrão ($server)';
  }

  @override
  String get deleteAccount => 'Excluir conta';

  @override
  String deleteItemPrompt(Object name) {
    return 'Excluir “$name”?';
  }

  @override
  String get deny => 'Recusar';

  @override
  String get destinationExistsOrFolderChanged =>
      'O arquivo de destino já existe ou a pasta mudou.';

  @override
  String get destinationFolderChanged => 'A pasta de destino mudou.';

  @override
  String get detailsMode => 'Detalhado';

  @override
  String get detectedNetworkAdapter => 'Adaptador de rede físico detectado';

  @override
  String get device => 'Dispositivos';

  @override
  String get deviceAnnotationsSaveFailed =>
      'Falha ao salvar. Tente novamente mais tarde.';

  @override
  String get deviceConfirmationTimedOut =>
      'Tempo esgotado ao aguardar a confirmação do dispositivo de destino';

  @override
  String get deviceDisplayName => 'Nome de exibição deste dispositivo';

  @override
  String deviceFingerprint(Object fingerprint) {
    return 'Impressão digital do dispositivo: $fingerprint';
  }

  @override
  String get deviceId => 'ID deste dispositivo';

  @override
  String get deviceIdConflictPleaseTryAgain =>
      'Conflito de ID do dispositivo. Tente novamente.';

  @override
  String get deviceNameUpdated => 'Nome do dispositivo atualizado';

  @override
  String get deviceNote => 'Nota do dispositivo';

  @override
  String get deviceOperationFailed =>
      'Operação incompleta. Verifique a rede e o estado do computador de destino e tente novamente.';

  @override
  String get deviceRemoved => 'Dispositivo removido';

  @override
  String get deviceSignedOut => 'Sessão encerrada no dispositivo';

  @override
  String get deviceStatusChangedRefreshAndTryAgain =>
      'O status do dispositivo mudou. Atualize e tente novamente.';

  @override
  String get deviceTagBlue => 'Azul';

  @override
  String get deviceTagColor => 'Cor da etiqueta';

  @override
  String get deviceTagGreen => 'Verde';

  @override
  String get deviceTagNone => 'Cor padrão';

  @override
  String get deviceTagOrange => 'Laranja';

  @override
  String get deviceTagPurple => 'Roxo';

  @override
  String get deviceTagRed => 'Vermelho';

  @override
  String get deviceUnavailable => 'Dispositivo indisponível';

  @override
  String get devices => 'Gerenciamento de dispositivos';

  @override
  String directAndRelayFailed(Object directError, Object relayError) {
    return 'Falha na conexão ($directError, $relayError)';
  }

  @override
  String directConnectionRetry(Object attempt, Object total) {
    return 'Tentando conexão direta novamente ($attempt de $total)...';
  }

  @override
  String get directP2PConnectionFailed =>
      'Falha na tentativa de conexão direta ou P2P';

  @override
  String get directVideoUdpPacketSize =>
      'Tamanho dos pacotes UDP de vídeo na conexão direta';

  @override
  String get directoryListingExpired =>
      'A pasta remota mudou ou a lista está desatualizada. Atualize-a.';

  @override
  String get disablePrivacyScreen => 'Desativar tela de privacidade';

  @override
  String get disabled => 'Desativada';

  @override
  String get disconnect => 'Desconectar';

  @override
  String get disconnectAndBlockHint =>
      'A sessão remota será encerrada e a outra conta não poderá controlar os dispositivos da sua conta.';

  @override
  String get disconnectDisplay => 'Desconectar tela estendida';

  @override
  String get disconnectLabel => 'Desconectar sessão remota';

  @override
  String get disconnectRemoteControl => 'Desconectar controle remoto';

  @override
  String get displayAlreadyConnected =>
      'Este dispositivo já está conectado como tela estendida.';

  @override
  String displayAlreadyConnectedLabel(Object device) {
    return '“$device” está conectado como tela estendida.';
  }

  @override
  String get displayDeviceBusy =>
      'O dispositivo de destino está ocupado e não pode ser usado como tela estendida.';

  @override
  String get displayInvitationDeclined =>
      'O outro dispositivo recusou a conexão como tela estendida.';

  @override
  String displayInviteAccepted(Object device) {
    return '“$device” aceitou. Configurando tela estendida…';
  }

  @override
  String displayInviteFailed(Object error) {
    return 'Falha ao enviar o convite: $error';
  }

  @override
  String displayInviteSent(Object device) {
    return 'Convite de tela estendida enviado a “$device”. Confirme no dispositivo de destino…';
  }

  @override
  String get displayMenu => 'Monitor';

  @override
  String get displayName => 'Nome de exibição';

  @override
  String get displayNameChangeCooldown =>
      'Você acabou de alterar o nome. Tente novamente mais tarde.';

  @override
  String displayNameRetry(Object remaining) {
    return 'Aguarde $remaining para alterar o nome novamente.';
  }

  @override
  String get displaySettings => 'Ajustes de tela do sistema';

  @override
  String get download => 'Baixar';

  @override
  String get downloadComplete => 'Download concluído';

  @override
  String get downloadIncompleteOrFileAlreadyExists =>
      'Download incompleto ou arquivo de destino já existente';

  @override
  String get dragToRepositionScrollOrSlideToZoom =>
      'Arraste para ajustar a posição. Use a roda do mouse ou o controle deslizante para ajustar o zoom.';

  @override
  String get drives => 'Lista de unidades';

  @override
  String get duplicateFilename => 'Nome de arquivo duplicado';

  @override
  String durationHours(Object hours) {
    return '$hours h';
  }

  @override
  String durationHoursMinutes(Object hours, Object minutes) {
    return '$hours h $minutes min';
  }

  @override
  String durationMinutes(Object minutes) {
    return '$minutes min';
  }

  @override
  String durationMinutesSeconds(Object minutes, Object seconds) {
    return '$minutes min $seconds s';
  }

  @override
  String durationSeconds(Object seconds) {
    return '$seconds s';
  }

  @override
  String get edit => 'Editar';

  @override
  String get editDeviceAnnotations => 'Notas e etiquetas coloridas';

  @override
  String get editMapping => 'Editar mapeamento de portas';

  @override
  String get editMappingText => 'Editar texto de mapeamento';

  @override
  String get editText => 'Editar texto';

  @override
  String get email => 'E-mail';

  @override
  String get emailAddress => 'E-mail';

  @override
  String get emailAddressDoesNotMatch =>
      'Os endereços de e-mail não coincidem.';

  @override
  String emailChangeCooldown(Object remaining) {
    return 'Só é possível alterar o e-mail uma vez a cada 24 horas. Tente novamente em $remaining.';
  }

  @override
  String get emailChangeLimit =>
      'Só é possível alterar o e-mail uma vez a cada 24 horas. Tente novamente mais tarde.';

  @override
  String get emailNotLinked => 'Nenhum e-mail vinculado';

  @override
  String get emailVerificationCode => 'Código de verificação por e-mail';

  @override
  String get emailCodeSpamHint =>
      'Se solicitou o código e não recebeu o e-mail, confira a pasta de spam.';

  @override
  String get enable2Fa => 'Ativar 2FA';

  @override
  String get enableClipboardFilePastingByDefault =>
      'Ativar colagem de arquivos da área de transferência por padrão';

  @override
  String get enableFixedSecurityCode => 'Ativar código de segurança fixo';

  @override
  String enableGamepadMapping(Object mapping) {
    return 'Ativar mapeamento $mapping';
  }

  @override
  String get enableInput => 'Ativar entrada';

  @override
  String get enableMicrophoneMayPlayOnHost =>
      'Ativar microfone (o som pode ser reproduzido no dispositivo remoto)';

  @override
  String get enablePrivacyScreen => 'Ativar tela de privacidade';

  @override
  String get enableSharedClipboardByDefault =>
      'Compartilhar área de transferência por padrão';

  @override
  String get enableTargetFileTransfer =>
      'Ative a transferência independente de arquivos no dispositivo de destino. Se já estiver ativa, confira se o dispositivo e o servidor permitem transferir arquivos com o controle remoto desativado.';

  @override
  String get enableWindowsFileTransfer =>
      'A transferência independente de arquivos está desativada. No dispositivo Windows de destino, ative-a em “Configurações → Transferência independente de arquivos”.';

  @override
  String get encoderMode => 'Modo de codificação';

  @override
  String get encodingScaleHint =>
      'Limita apenas a resolução do vídeo codificado. Acima desse limite, a imagem é reduzida proporcionalmente sem alterar a resolução física do monitor.';

  @override
  String get encodingSizeHint =>
      'Limita a resolução do vídeo codificado. Acima desse limite, a imagem é reduzida proporcionalmente sem alterar a resolução do monitor remoto.';

  @override
  String get encryptedTransport => 'Transmissão criptografada';

  @override
  String get encryptionScopeHint =>
      'Se o servidor exigir criptografia, a conexão continuará criptografada mesmo com esta opção desativada.';

  @override
  String get engineIsnTReady => 'Mecanismo ainda não está pronto';

  @override
  String get enter065535 => 'Digite um valor entre 0 e 65535';

  @override
  String get enter6DigitCode => 'Digite o código de 6 dígitos.';

  @override
  String get enterAFolderOrApplicationPathExeApp =>
      'Digite o caminho da pasta ou do aplicativo (.exe, .app)';

  @override
  String get enterANameAValidHostAndPorts =>
      'Informe um nome, um endereço de destino válido e portas entre 1 e 65535.';

  @override
  String get enterAValidEmailAddress => 'Digite um e-mail válido.';

  @override
  String get enterAnAbsoluteLocalFolderPath =>
      'Digite o caminho absoluto da pasta local.';

  @override
  String get enterAnotherDeviceS9DigitId =>
      'Digite o ID de 9 dígitos de outro dispositivo.';

  @override
  String get enterAtLeast8Characters =>
      'Digite uma senha de pelo menos 8 caracteres';

  @override
  String get enterDeviceId => 'Digite o ID do dispositivo';

  @override
  String get enterEmailAddress => 'Digite seu endereço de e-mail';

  @override
  String enterFpsRange(Object min, Object max) {
    return 'Digite um valor de $min a $max FPS';
  }

  @override
  String get enterLoginKeyStartingWithOsmk =>
      'Digite a chave que começa com osmk_';

  @override
  String get enterPassword => 'Digite a senha.';

  @override
  String enterRangeFromOne(Object max) {
    return 'Digite um valor entre 1 e $max';
  }

  @override
  String get enterRecoveryEmail => 'Digite o e-mail de recuperação.';

  @override
  String get enterText => 'Digitar texto';

  @override
  String get enterTextLabel => 'Digite o texto…';

  @override
  String get enterThe6DigitEmailCode =>
      'Digite o código de 6 dígitos do e-mail.';

  @override
  String get enterTheCodeFromYourAuthenticator =>
      'Digite o código exibido no app autenticador.';

  @override
  String get enterYourLoginKey => 'Digite a chave de acesso à conta.';

  @override
  String get escReleasesTheMouse => 'Esc para liberar o mouse';

  @override
  String get establishingADirectConnection => 'Estabelecendo conexão direta';

  @override
  String get exitFullscreen => 'Sair da tela cheia';

  @override
  String get exitPrivacyModeShortcut =>
      'Pressione ⌃⌥⇧P neste computador para sair da tela de privacidade e desconectar.';

  @override
  String get extendThisScreen => 'Usar como tela estendida deste computador';

  @override
  String get extendedDisplay => 'Tela estendida';

  @override
  String get extendedDisplayChange => 'Alterar';

  @override
  String get extendedDisplaySameAccount =>
      'A tela estendida sem fio só está disponível para dispositivos da mesma conta.';

  @override
  String get externalQr => ' - Ler com outro aplicativo';

  @override
  String get failedToInitializeTheTransport =>
      'Falha ao iniciar a transmissão pela rede';

  @override
  String get failedToInitializeTheVideoCanvas =>
      'Não foi possível exibir a tela remota. Reconecte-se.';

  @override
  String get failedToStartTheDecoder =>
      'Falha ao iniciar a sessão de decodificação';

  @override
  String get fileAccess => 'Acesso a arquivos';

  @override
  String get fileAccessRevoked =>
      'Autorização de transferência de arquivos revogada';

  @override
  String get fileAlreadyExistsChooseAnotherLocalFolder =>
      'Já existe um arquivo com esse nome neste computador. Escolha outra pasta.';

  @override
  String get fileChangedBeforeTransfer =>
      'O arquivo mudou antes da transferência.';

  @override
  String get fileChannelConnected => 'Canal de arquivos conectado';

  @override
  String get fileChannelDisconnected => 'Canal de arquivos desconectado';

  @override
  String get fileDirectConnectionFailed =>
      'Não foi possível estabelecer uma conexão P2P direta. A transferência de arquivos só funciona por P2P.';

  @override
  String get fileOperationTimedOut => 'Tempo esgotado na operação de arquivo';

  @override
  String get fileProviderSettingsHint =>
      'Ative o provedor de arquivos do Osmium em “Itens de Início e Extensões” para ver o progresso das transferências no Finder.';

  @override
  String get fileReadyToPaste => 'Arquivos prontos para colar';

  @override
  String get fileSaveConflict =>
      'Não foi possível salvar o arquivo. O destino já existe ou o disco está indisponível.';

  @override
  String get fileTooLarge => 'Arquivo grande demais';

  @override
  String get fileTransfer => 'Transferência de arquivos';

  @override
  String get fileTransferComplete => 'Transferência de arquivos concluída';

  @override
  String get fileTransferDisconnected =>
      'Conexão de transferência de arquivos interrompida';

  @override
  String get fileTransferFailed => 'Falha na transferência de arquivos';

  @override
  String fileTransferTitle(Object device) {
    return 'Transferência de arquivos - $device';
  }

  @override
  String get fixedCodeLengthHint =>
      'O código de segurança fixo deve ter pelo menos 4 caracteres.';

  @override
  String get fixedFrameRate => 'Transmitir com taxa de quadros fixa';

  @override
  String get fixedSecurityCode => 'Usar código de segurança fixo';

  @override
  String get fixedSecurityCodeLabel => 'Código de segurança fixo';

  @override
  String get folderPath => 'Caminho da pasta';

  @override
  String get folderUnavailable => 'Pasta indisponível';

  @override
  String get frameRateLimit => 'Limite de FPS';

  @override
  String get fullControl => 'Controle por teclado e mouse';

  @override
  String get fullscreen => 'Tela cheia';

  @override
  String get fullscreenLabel => 'Exibição em tela cheia';

  @override
  String gamepadBindingAssigned(Object button, Object target) {
    return '[$button] associado a $target';
  }

  @override
  String gamepadBindingCleared(Object button) {
    return 'Associação de [$button] removida';
  }

  @override
  String gamepadListening(Object button) {
    return 'Aguardando [$button] - Pressione um botão ou mova um analógico do controle físico...';
  }

  @override
  String get gamepadMapper => 'Mapeamento de controles';

  @override
  String get gamepadTestHint =>
      'Clique em um botão ou analógico na imagem do controle para personalizar o mapeamento.';

  @override
  String get general => 'Geral';

  @override
  String get generate => 'Gerar aleatoriamente';

  @override
  String get generatedMapping => 'Prévia do mapeamento';

  @override
  String get grantAccess => 'Autorizar';

  @override
  String get grantFileAccess => 'Autorizar acesso a arquivos';

  @override
  String get grantMicrophoneAccess => 'Permita o acesso ao microfone.';

  @override
  String get granted => 'Autorizado';

  @override
  String get guide => 'Guide - Início';

  @override
  String get hardwareEncoderUnavailable =>
      'A codificação por hardware está indisponível no dispositivo remoto. Use a codificação automática ou verifique o driver da placa de vídeo.';

  @override
  String get hardwareEncoding => 'Codificação por hardware';

  @override
  String get hdrStreaming => 'Transmissão HDR';

  @override
  String get hdrStreamingHint =>
      'Quando o HDR estiver ativo no dispositivo remoto, use transmissão PQ de 10 bits e mapeamento automático de tons.';

  @override
  String get hideCode => 'Ocultar código de verificação';

  @override
  String get hidePerformanceStats => 'Ocultar estatísticas de desempenho';

  @override
  String get holdStartForGamepadMouse =>
      'Segurar Start para usar o controle como mouse';

  @override
  String hostCodecUnsupported(Object codec) {
    return 'O dispositivo remoto não aceita o modo de codificação $codec atual.';
  }

  @override
  String get hostControllerOnly => 'Apenas controlado → controlador';

  @override
  String get hostDirectVideoUdpPacketSize =>
      'Tamanho dos pacotes UDP de vídeo na conexão direta do dispositivo remoto';

  @override
  String hostEncoderInitFailed(Object codec) {
    return 'Falha ao iniciar o codificador de vídeo $codec do dispositivo remoto';
  }

  @override
  String get hostEncoderStopped =>
      'O codificador de vídeo remoto parou de responder e a conexão foi encerrada. Reconecte-se.';

  @override
  String hostEncoderUnavailable(Object codec) {
    return 'O dispositivo remoto não oferece suporte à codificação $codec por hardware ou não consegue iniciá-la. Troque o formato ou use a codificação automática.';
  }

  @override
  String get hostEncryptionMismatch =>
      'As configurações de criptografia não coincidem. Ative ou desative a transmissão criptografada nos dois dispositivos.';

  @override
  String get hostEndedTheSession => 'O dispositivo remoto encerrou a conexão.';

  @override
  String get hostEngineUnavailable =>
      'Mecanismo de controle remoto de entrada indisponível.';

  @override
  String get hostPermissionsExpired =>
      'As permissões de controle remoto perderam a validade. Clique em “Autorizar conexão remota”.';

  @override
  String get hostScreenCaptureInitializationFailed =>
      'Falha ao iniciar a captura de tela no dispositivo remoto';

  @override
  String get hostTimedOut => 'Tempo de resposta do computador remoto esgotado';

  @override
  String get hostTransferPermissionHint =>
      'A transferência independente de arquivos está desativada no dispositivo de destino. Confira as permissões nas configurações dele.';

  @override
  String get hostVideoEncoderInitializationFailed =>
      'Falha ao iniciar o codificador de vídeo do dispositivo remoto';

  @override
  String get hostVirtualAudioDriverIsUnavailable =>
      'Não é possível ativar porque o driver de áudio virtual remoto não está pronto.';

  @override
  String get hostingRequiresMacos123OrLater =>
      'O controle remoto deste Mac exige o macOS 12.3 ou posterior.';

  @override
  String get imagesMustBe20MbOrSmaller => 'A imagem não pode exceder 20 MB.';

  @override
  String get inProgress => 'Em andamento';

  @override
  String get inReview => 'Em análise';

  @override
  String get inUse => 'Sob controle remoto';

  @override
  String get incoming => 'Controlado';

  @override
  String get incomingConnectionAlerts =>
      'Aviso de conexão de controle remoto recebida';

  @override
  String incomingConnectionPrompt(
    Object device,
    Object deviceId,
    Object action,
    Object ip,
  ) {
    return 'O dispositivo “$device” - $deviceId solicita $action.\nIP de origem: $ip\n\nPermitir conexão?';
  }

  @override
  String get incomingRemoteControlRequest => 'Solicitação de controle remoto';

  @override
  String get incompatibleRemoteVersions =>
      'As versões do Osmium dos dois dispositivos são incompatíveis. Atualize o Osmium nos dois e tente novamente.';

  @override
  String get incorrect2FaCodePleaseTryAgain =>
      'Código de uso único incorreto. Tente novamente.';

  @override
  String get incorrectAccessCode =>
      'Código de controle remoto incorreto. A outra pessoa recusou o acesso.';

  @override
  String get incorrectCode => 'Código de verificação incorreto';

  @override
  String get incorrectEmailOrPassword => 'E-mail ou senha incorretos.';

  @override
  String get inputControlNotAllowed =>
      'O dispositivo de destino ainda não autorizou o controle por teclado e mouse.';

  @override
  String get interfaceLanguage => 'Idioma da interface';

  @override
  String get invalidAccessCode => 'Código de acesso inválido';

  @override
  String get invalidAuthorizationSession => 'Sessão de autorização inválida';

  @override
  String get invalidDeviceId =>
      'Código de identificação do dispositivo de destino inválido';

  @override
  String get invalidOrRevokedLoginKey =>
      'A chave de acesso à conta é inválida ou foi removida.';

  @override
  String get invalidQrSession => 'Sessão de leitura inválida';

  @override
  String get invalidResumeRequest => 'Solicitação de retomada inválida';

  @override
  String get invalidServerAddress =>
      'Digite um endereço de servidor válido ou deixe em branco para usar o servidor oficial padrão.';

  @override
  String get invalidSessionOrAccessDenied =>
      'Sessão inválida ou sem permissão para controlar este dispositivo.';

  @override
  String get invalidSignInQrCode =>
      'O código QR de login não existe ou perdeu a validade.';

  @override
  String invertedAxis(Object axis) {
    return '$axis (sentido inverso)';
  }

  @override
  String get inviting => 'Enviando convite…';

  @override
  String itemCount(Object count) {
    return '$count itens';
  }

  @override
  String get keyGenerationFailed => 'Falha ao gerar a chave';

  @override
  String get keyNegotiationFailed => 'Falha na negociação de chaves';

  @override
  String get keyboardAndMouse => 'Controle por teclado e mouse';

  @override
  String get keyboardMousePermissionHint =>
      'Permita o controle do teclado e do mouse na janela do sistema.';

  @override
  String get lanAddress => 'Endereço IPv4 local do computador';

  @override
  String get lanAllow => 'Os códigos coincidem, permitir pareamento';

  @override
  String get lanAllowControl =>
      'Permitir que dispositivos da rede local controlem este computador';

  @override
  String get lanAuthorized => 'Dispositivos controladores autorizados';

  @override
  String get lanBusy => 'Dispositivo ocupado. Tente novamente mais tarde.';

  @override
  String get lanPairingRateLimited =>
      'Muitas solicitações de pareamento. Tente novamente mais tarde.';

  @override
  String get lanInvalidPairingCode =>
      'O código QR de pareamento perdeu a validade. Leia o código exibido no computador.';

  @override
  String get lanConnected => 'Conectado à rede local';

  @override
  String get lanConnecting => 'Estabelecendo conexão direta pela rede local';

  @override
  String get lanControlHint =>
      'Ao ativar, dispositivos próximos poderão pedir pareamento. Só poderão se conectar após você conferir o código e autorizar.';

  @override
  String get lanDenied => 'Pareamento ou conexão cancelada.';

  @override
  String get lanDirectHint => 'Não encontrado. Tente a conexão direta.';

  @override
  String get lanDisconnected => 'Conexão pela rede local interrompida';

  @override
  String get lanEnableHostFirst =>
      'Ative o controle remoto neste computador e conceda as permissões do sistema.';

  @override
  String get lanForgetHint =>
      'Será preciso parear novamente na próxima conexão.';

  @override
  String get lanFull =>
      'Lista de pareamento cheia. Remova os dispositivos que não usa mais.';

  @override
  String get lanHostOnly => 'Permitir apenas o controle deste computador';

  @override
  String get lanShowPairingQr => 'Parear pelo código QR no celular';

  @override
  String get lanHidePairingQr => 'Ocultar código QR';

  @override
  String get lanPairingQrHint =>
      'Abra o leitor de código QR do Osmium em um celular na mesma rede local. A leitura autoriza o pareamento. Mostre o código apenas a dispositivos confiáveis. Ele muda a cada minuto e perde a validade ao ser usado ou ocultado.';

  @override
  String get lanPairingQrNoNetwork =>
      'Nenhum endereço IPv4 local disponível. Conecte-se à rede local.';

  @override
  String get lanIdentityMismatch =>
      'O certificado do dispositivo não confere. Verifique a identidade do outro dispositivo.';

  @override
  String get lanIncoming => 'Solicitação de pareamento pela rede local';

  @override
  String get lanIncomingHint =>
      'Após o pareamento, este dispositivo poderá acessar o computador pela rede local. Autorize apenas se o dispositivo controlador exibir o mesmo código.';

  @override
  String get lanInvalidAddress =>
      'Use um endereço IPv4 da mesma rede local e uma porta entre 1024 e 65535.';

  @override
  String get lanMedia =>
      'Não foi possível estabelecer uma transmissão criptografada pela rede local.';

  @override
  String get lanNearbyAndPaired => 'Computadores próximos e pareados';

  @override
  String get lanNoPeers =>
      'Nenhum computador encontrado. Ative o controle pela rede local no outro computador ou digite manualmente o endereço local dele.';

  @override
  String get lanNotPaired => 'Não pareado';

  @override
  String get lanPair => 'Parear';

  @override
  String get lanPairClosed =>
      'Permita parear novos dispositivos no computador remoto com a versão antiga ou atualize o cliente.';

  @override
  String get lanPort => 'Porta';

  @override
  String get lanProbe => 'Detectar';

  @override
  String get lanReject => 'Desfazer pareamento';

  @override
  String get lanRevoke => 'Revogar autorização';

  @override
  String get lanRevoked =>
      'Dispositivo não autorizado. Desfaça o pareamento anterior e pareie novamente.';

  @override
  String get lanSaved => 'Pareado';

  @override
  String get lanScanning => 'Detectando';

  @override
  String get lanSearch => 'Detectar de novo';

  @override
  String get lanSearchFailed =>
      'Falha na busca. Confira as permissões de rede local e a conexão.';

  @override
  String get lanStorage =>
      'Não foi possível ler ou salvar os dados de pareamento. Confira o armazenamento de chaves do sistema.';

  @override
  String get lanSuccess => 'Pareamento concluído';

  @override
  String get lanTimeout => 'Tempo esgotado na solicitação de rede local.';

  @override
  String get lanUnavailable =>
      'Falha na conexão. Confira a permissão de rede local e as configurações de rede local do outro dispositivo.';

  @override
  String get lanVerify => 'Aguardando confirmação do pareamento no computador';

  @override
  String get lanVerifyHint =>
      'Confira o código no computador remoto e permita o pareamento. Cancele se os códigos não coincidirem.';

  @override
  String get lanVerifying => 'Verificando dispositivo da rede local';

  @override
  String get lanWaiting =>
      'Aguardando o dispositivo pareado voltar à rede local…';

  @override
  String get languageName => 'Português (Brasil)';

  @override
  String get languageSystem => 'Seguir o sistema';

  @override
  String largeFolderLimit(Object count) {
    return 'Pasta grande. São exibidos até $count itens.';
  }

  @override
  String get lastActiveTime => 'Última atividade';

  @override
  String get lastLoginIp => 'IP do último login';

  @override
  String get launchAtStartup => 'Iniciar automaticamente ao ligar o computador';

  @override
  String get launchAtStartupDescription =>
      'Iniciar o Osmium automaticamente ao entrar no sistema.';

  @override
  String get launchExitedEarly =>
      'O programa foi encerrado antes de abrir a janela.';

  @override
  String get launchLocally => 'Iniciar neste computador';

  @override
  String get launchRemoteControl => 'Iniciar e controlar remotamente';

  @override
  String get launchTargetNotFound =>
      'Nenhum executável válido encontrado na pasta de destino.';

  @override
  String get launchVerifying =>
      'Verificando a conexão do dispositivo de destino, as permissões e a pasta do programa…';

  @override
  String get launchWaitingForWindow =>
      'Verificação concluída. Iniciando o programa e aguardando a janela vir para o primeiro plano…';

  @override
  String get launchWindowTimeout =>
      'O tempo de espera pela janela em primeiro plano se esgotou. Verifique o estado do computador de destino.';

  @override
  String launchingApp(Object app) {
    return 'Iniciando $app';
  }

  @override
  String get layoutExchangeMore => 'Próxima página';

  @override
  String get layoutExchangePrevious => 'Página anterior';

  @override
  String get layoutIconRejectedBody =>
      'O ícone enviado para a configuração de controles não foi aprovado e as alterações não foram publicadas. No histórico de publicações, escolha um ícone que siga as regras da comunidade e envie de novo.';

  @override
  String get layoutIconRejectedTitle =>
      'Ícone da configuração de controles não aprovado';

  @override
  String get layoutShareMessageTitle =>
      'Nova configuração de controles recebida';

  @override
  String get layoutShareSender => 'Compartilhado por';

  @override
  String get leftBumperLb => 'LB - Botão superior esquerdo';

  @override
  String get leftStickClickL3 => 'L3 - Pressionar analógico esquerdo';

  @override
  String get leftStickXAxis => 'Analógico esquerdo - Eixo X';

  @override
  String get leftStickYAxis => 'Analógico esquerdo - Eixo Y';

  @override
  String get leftTriggerLt => 'LT - Gatilho esquerdo';

  @override
  String get light => 'Claro';

  @override
  String get limitFrameRateAndBitrate =>
      'Limitar taxa de quadros e taxa de bits';

  @override
  String get link => 'Vincular';

  @override
  String get linkEmail => 'Vincular e-mail';

  @override
  String get linkEmailAndPasswordHint =>
      'Antes de continuar, vincule seu e-mail e crie uma senha de login.';

  @override
  String get linked => 'Vinculada';

  @override
  String get linkedAccountsLoadFailed =>
      'Não foi possível consultar o status das contas vinculadas. Tente novamente mais tarde.';

  @override
  String get linkingIncomplete => 'Vinculação incompleta';

  @override
  String linuxDecoderResolutionLimit(Object width, Object height) {
    return 'A resolução original excede o limite de decodificação do Linux. Foi solicitada uma transmissão em $width×$height.';
  }

  @override
  String get linuxDisplayRequirements =>
      'Esta área de trabalho não oferece suporte ao controle remoto. Use X11 ou um ambiente Wayland com suporte ao portal de controle remoto.';

  @override
  String loadMoreCount(Object count) {
    return 'Carregar mais ($count itens exibidos)';
  }

  @override
  String get loadingApps => 'Carregando lista de programas…';

  @override
  String get loadingLinkedAccounts =>
      'Verificando o status das contas vinculadas…';

  @override
  String get local => 'Local';

  @override
  String localDeviceLabel(Object device) {
    return '$device (local)';
  }

  @override
  String get localListenerClosed => 'Escuta local desativada.';

  @override
  String get localListenerFailed => 'Falha na escuta local.';

  @override
  String get localNetworkDevices => 'Dispositivos da rede local';

  @override
  String get localPort => 'Porta local';

  @override
  String get localPortListenFailed =>
      'Não foi possível escutar na porta local. Verifique se está em uso.';

  @override
  String get lock => 'Bloquear';

  @override
  String get lockAccount => 'Bloquear conta';

  @override
  String get lockAppWindowWhileControlled =>
      'Bloquear a janela do aplicativo durante o controle remoto';

  @override
  String get lockLabel => 'Bloquear tela';

  @override
  String get lockMouse => 'Bloquear mouse';

  @override
  String get lockOnDisconnectHint =>
      'Bloqueia a tela local ao fim da transmissão de controle remoto. O Osmium precisa de permissão de acessibilidade.';

  @override
  String get lockScreenAfterAnIncomingStreamEnds =>
      'Bloquear a tela ao encerrar a transmissão';

  @override
  String get locked => 'Bloqueada';

  @override
  String get loggedInDevices => 'Dispositivos conectados à conta';

  @override
  String get loginHistoryPastYear => 'Histórico de logins do último ano';

  @override
  String get loginKey => 'Chave de acesso à conta';

  @override
  String get loginPassword => 'Senha de login';

  @override
  String get loginPasswordAlreadySet => 'Esta conta já tem uma senha de login.';

  @override
  String get manageBlacklist => 'Gerenciar bloqueios';

  @override
  String get manageKeys => 'Gerenciar chaves';

  @override
  String get manualOnly => 'Somente manual';

  @override
  String get mappingPairHint =>
      'Separe os pares “saída:entrada” com vírgulas. Não repita as saídas.';

  @override
  String get maximumCaptureFrameRate => 'Taxa máxima de quadros da captura';

  @override
  String get maximumCaptureResolution => 'Resolução máxima de captura';

  @override
  String get maximumLimitOf10LoginKeysReached =>
      'Você atingiu o limite de 10 chaves de acesso à conta.';

  @override
  String get maximumQuickLaunchAppLimitReached100Apps =>
      'Você atingiu o limite de 100 programas de início rápido.';

  @override
  String get maximumVideoBitrate => 'Taxa máxima de bits do vídeo';

  @override
  String get menuStart => 'Menu - Menu';

  @override
  String get messageCenter => 'Central de mensagens';

  @override
  String get messageCenterDelete => 'Excluir mensagem';

  @override
  String get messageCenterDeleteBody =>
      'A mensagem será removida da central de mensagens na nuvem e de todos os dispositivos conectados à conta. Não será possível recuperá-la.';

  @override
  String get messageCenterDeleteFailed =>
      'Não foi possível excluir a mensagem. Atualize e tente novamente.';

  @override
  String get messageCenterDeleteSignIn => 'Entre antes de excluir mensagens.';

  @override
  String get messageCenterDeleteTitle =>
      'Excluir esta mensagem permanentemente?';

  @override
  String get messageCenterEmpty => 'Nenhuma mensagem.';

  @override
  String get messageCenterLoadFailed =>
      'Falha ao carregar as mensagens. Tente novamente.';

  @override
  String get messageCenterMarkAllRead => 'Marcar tudo como lido';

  @override
  String get messageCenterMore => 'Carregar mais';

  @override
  String get messageNoEmail => 'Nenhum e-mail vinculado';

  @override
  String get microphone => 'Microfone';

  @override
  String get microphonePassthrough => 'Encaminhamento do microfone';

  @override
  String get min4Characters => 'Pelo menos 4 caracteres';

  @override
  String get missingLoginCredentials => 'Credenciais de login ausentes';

  @override
  String get missingSignInCredentialsPleaseTryAgain =>
      'Faltam as credenciais de login. Tente novamente.';

  @override
  String get more => 'Mais';

  @override
  String get mouseInput => 'Mouse e controles';

  @override
  String get multiControllerSupport => 'Permitir vários controles de jogo';

  @override
  String get muteHostFailed =>
      'Falha ao alterar o modo silencioso do dispositivo remoto. Tente novamente.';

  @override
  String get muteHostSpeakers =>
      'Silenciar alto-falantes do dispositivo remoto';

  @override
  String get muteHostSpeakersOnConnection =>
      'Silenciar os alto-falantes do dispositivo remoto ao conectar';

  @override
  String get muteWhenUnfocused => 'Silenciar ao perder o foco';

  @override
  String get muted => 'Som desativado';

  @override
  String get mutedLabel => 'Silenciar';

  @override
  String get myDevice => 'Este dispositivo';

  @override
  String get myDevices => 'Meus dispositivos';

  @override
  String get name => 'Nome';

  @override
  String get navigationBack => 'Voltar';

  @override
  String get network => 'Rede';

  @override
  String get networkOsd => 'Painel flutuante de monitoramento da rede';

  @override
  String get networkOsdLarge => 'Grande';

  @override
  String get networkOsdMedium => 'Médio';

  @override
  String get networkOsdSize => 'Tamanho do painel de rede';

  @override
  String get networkOsdSmall => 'Pequeno';

  @override
  String osdSignalProtocol(String protocol) {
    return 'Sinalização $protocol';
  }

  @override
  String osdRelayProtocol(String protocol) {
    return 'Retransmissão $protocol';
  }

  @override
  String get networkOsdTitle => 'Rede';

  @override
  String osdLossPercent(Object percent) {
    return 'Perda: $percent%';
  }

  @override
  String get osdPositionLocked => 'Bloquear posição do painel';

  @override
  String get osdPositionReset => 'Redefinir posição do painel';

  @override
  String get performanceOverlay => 'Painel flutuante de desempenho';

  @override
  String get networkAdapterWakeEnvironment =>
      'Adaptador de rede e condições de ativação';

  @override
  String networkException(Object error) {
    return 'Falha na conexão de rede: $error';
  }

  @override
  String get networkInterrupted => 'Conexão de rede interrompida';

  @override
  String get networkReconnecting =>
      'Conexão de rede interrompida. Reconectando…';

  @override
  String get newLoginKey => 'Nova chave de acesso à conta';

  @override
  String get newPassword => 'Nova senha';

  @override
  String get newPasswordLabel => 'Definir nova senha';

  @override
  String newVersionAvailable(Object version) {
    return 'Nova versão disponível: $version';
  }

  @override
  String get noAccountFoundForThisEmailAddress =>
      'Nenhuma conta associada a este e-mail.';

  @override
  String get noAppsAddedYet => 'Você ainda não adicionou programas.';

  @override
  String get noControllerDetected => 'Nenhum controle conectado';

  @override
  String get noDisplaysAvailable =>
      'Nenhum dispositivo disponível para tela estendida.';

  @override
  String get noDownloadLinkAvailable => 'Nenhum link de download disponível.';

  @override
  String get noFoldersAvailable => 'Nenhuma pasta disponível.';

  @override
  String get noLoginKeys => 'Nenhuma chave de acesso à conta.';

  @override
  String get noLoginRecordsInThePastYear =>
      'Não há registros de login no último ano.';

  @override
  String get noRecentConnections => 'Ainda não há conexões no histórico.';

  @override
  String get noRecoveryEmailSet => 'Nenhum e-mail de recuperação configurado.';

  @override
  String get noRemoteControlRecordsInThePastYear =>
      'Não há registros de controle remoto no último ano.';

  @override
  String get noVideoReceived =>
      'Nenhuma imagem recebida. Verifique a rede ou mude a codificação de vídeo e tente novamente.';

  @override
  String get notConnectedToSignalingYetTryAgainShortly =>
      'Não foi possível conectar ao servidor no momento. Tente novamente mais tarde.';

  @override
  String get notGranted => 'Sem autorização';

  @override
  String get notLinked => 'Não vinculada';

  @override
  String get notSet => 'Não configurado';

  @override
  String get notSignedIn => 'Você ainda não entrou na conta';

  @override
  String get notSignedInLabel => 'Não conectado à conta';

  @override
  String noteCharacterLimit(Object max) {
    return 'Até $max caracteres por nota';
  }

  @override
  String get off => 'Fechar';

  @override
  String get offLabel => 'Desativado';

  @override
  String get offline => 'Offline';

  @override
  String get onStartupAndAfterSessions =>
      'Renovar a cada inicialização e ao fim de cada sessão';

  @override
  String get onTheMacHostChooseAFolderUnder =>
      'O dispositivo de destino não autorizou a transferência independente de arquivos. No Mac de destino, escolha uma pasta em “Captura e segurança → Acesso a arquivos” e ative a transferência independente de arquivos.';

  @override
  String get online => 'Online';

  @override
  String get onlyRegularFilesCanBeUploaded =>
      'Só é possível enviar arquivos comuns.';

  @override
  String get open => 'Abrir';

  @override
  String get openLabel => 'Entrar';

  @override
  String get openRemoteAssist => 'Abrir assistência remota';

  @override
  String get openSystemSettings => 'Abrir Ajustes do Sistema';

  @override
  String get openVerificationPage => 'Abrir página de verificação';

  @override
  String get operatingSystem => 'Sistema operacional';

  @override
  String get operationFailed => 'Falha na operação';

  @override
  String get option0ForAuto => '0: automático';

  @override
  String get option2FaSessionExpiredPleaseSignInAgain =>
      'O tempo da verificação em duas etapas se esgotou. Entre novamente.';

  @override
  String get option6DigitCode => 'Código de uso único';

  @override
  String get option6DigitVerificationCode => 'Código de 6 dígitos';

  @override
  String get orContinueWith => 'Outras formas de entrar';

  @override
  String get outgoing => 'Controlador';

  @override
  String get p2PDirect => 'Conexão P2P direta';

  @override
  String get parentFolder => 'Pasta superior';

  @override
  String get partialFileExpired => 'O arquivo temporário expirou.';

  @override
  String get partnerDeviceId => 'ID do outro dispositivo';

  @override
  String get password => 'Senha da conta';

  @override
  String get passwordLabel => 'Verificar senha';

  @override
  String get passwordMatchesAccount =>
      'A senha não pode ser igual ao nome de usuário nem ao e-mail.';

  @override
  String get passwordMustBeBetween8And128Characters =>
      'A senha deve ter de 8 a 128 caracteres.';

  @override
  String passwordResetCooldown(Object remaining) {
    return 'Só é possível redefinir a senha uma vez a cada 24 horas. Tente novamente em $remaining.';
  }

  @override
  String get passwordResetFailed => 'Falha ao redefinir a senha';

  @override
  String get passwordResetLimit =>
      'Só é possível redefinir a senha uma vez a cada 24 horas. Tente novamente mais tarde.';

  @override
  String get passwordResetSuccess =>
      'Senha redefinida. Entre com a nova senha.';

  @override
  String get passwordsDoNotMatch => 'As senhas não coincidem.';

  @override
  String get passwordsDoNotMatchLabel => 'As senhas não coincidem.';

  @override
  String get pasteFilesInFinder => 'Colar arquivos no Finder';

  @override
  String get peerResponseTimeout =>
      'Tempo esgotado ao aguardar a confirmação do dispositivo remoto';

  @override
  String get permanentlyDeleteAccount => 'Excluir a conta permanentemente?';

  @override
  String get physicalKeyboardShortcutsEnabled => 'Ativada';

  @override
  String get pickExecutable =>
      'Esta pasta contém vários executáveis. Escolha o programa que deseja iniciar.';

  @override
  String get playHostAudio => 'Reproduzir áudio do dispositivo remoto';

  @override
  String get playMicrophoneAudioOnHost =>
      'Reproduzir áudio do microfone no dispositivo remoto';

  @override
  String get pleaseEnterAValidEmailAddress =>
      'Digite um endereço de e-mail válido.';

  @override
  String get pleaseEnterAValidUsername => 'Digite um nome de usuário válido.';

  @override
  String get pleaseEnterThe6DigitAuthenticatorCode =>
      'Digite o código de uso único de 6 dígitos.';

  @override
  String get pleaseLinkAnEmailAddressFirst => 'Vincule seu e-mail primeiro';

  @override
  String portAccessPrompt(Object device, Object target) {
    return 'O dispositivo “$device” quer acessar $target por meio deste computador.';
  }

  @override
  String get portEnabled => 'Ativado';

  @override
  String get portMapping => 'Mapeamento de portas';

  @override
  String get portMappingRequirements =>
      'O mapeamento exige uma sessão remota criptografada com controle habilitado.';

  @override
  String get portMappingUnavailable =>
      'O dispositivo remoto não pode ativar este mapeamento no momento.';

  @override
  String get portMappingUnsupported =>
      'O outro dispositivo não aceita mapeamento de portas ou o canal de transmissão está indisponível.';

  @override
  String get portPending => 'Aguardando confirmação';

  @override
  String get portRuleAlreadyExists =>
      'Já existe uma regra que usa essa porta local neste dispositivo.';

  @override
  String get powerCommandRateLimit =>
      'Muitos comandos de energia. Aguarde alguns segundos e tente novamente.';

  @override
  String get powerRestart => 'Reiniciar remotamente';

  @override
  String get powerTargetOffline =>
      'O computador de destino está offline. Não é possível desligar nem reiniciar.';

  @override
  String get preferredDisplay => 'Monitor preferencial';

  @override
  String get preparingFileTransfer => 'Preparando transferência de arquivos…';

  @override
  String get preparingRemoteConnection => 'Preparando conexão remota…';

  @override
  String get preventSleepWhileStreaming =>
      'Impedir suspensão durante a transmissão';

  @override
  String nativeDisplayResolution(
    Object width,
    Object height,
    Object refreshRate,
  ) {
    return 'Nativa $width×$height a $refreshRate Hz';
  }

  @override
  String get primary => ' (Principal)';

  @override
  String get primaryDisplay => 'Monitor principal';

  @override
  String get privacyScreen => 'Tela de privacidade';

  @override
  String get privacyScreenWallpaper => 'Papel de parede da tela de privacidade';

  @override
  String get probingForADirectConnection => 'Verificando a conexão direta';

  @override
  String get profileSecurity => 'Perfil e segurança';

  @override
  String get profileUpdated => 'Perfil atualizado';

  @override
  String get qr => ' - Ler código QR';

  @override
  String get qrCodeExpired => 'O código QR não é mais válido.';

  @override
  String get qrCodeExpiredLabel =>
      'O código QR expirou. Atualize-o no computador e leia de novo.';

  @override
  String get qrCodeSignIn => 'Entrar com código QR';

  @override
  String get qrCodeSignatureCheckFailed =>
      'Falha ao verificar a assinatura do código QR';

  @override
  String get qrSignInFailedRefreshTheCode =>
      'Falha ao entrar com código QR. Atualize o código.';

  @override
  String get qrSignInHint =>
      'Confira se o celular ou tablet da mesma conta está online e com o Osmium aberto.';

  @override
  String get qrSignInLocked =>
      'Conta bloqueada. Não é possível autorizar o login com código QR.';

  @override
  String get quality => 'Qualidade da imagem';

  @override
  String get quickLaunch => 'Início rápido';

  @override
  String get quickLaunchFailed =>
      'Falha ao iniciar. Confira a rede e o estado do computador de destino e tente novamente.';

  @override
  String get quickLaunchIsDisabledOnTheTargetComputer =>
      'O início rápido está desativado no computador de destino.';

  @override
  String get quickLaunchNoDevices =>
      'Nenhum computador online da mesma conta está com o início rápido ativado. Ative “Permitir início rápido de programas” acima ou nas configurações de outro computador.';

  @override
  String get quickLaunchSignIn =>
      'Entre com a mesma conta antes de usar o início rápido.';

  @override
  String get reEnterPassword => 'Digite a senha novamente';

  @override
  String get received => 'Recebido';

  @override
  String receivedFilesCount(Object count) {
    return 'Arquivos recebidos: $count';
  }

  @override
  String get receiverFailedToSaveFile =>
      'O dispositivo de destino não conseguiu salvar o arquivo.';

  @override
  String get recentConnections => 'Conexões recentes';

  @override
  String recommendedBitrate(Object mbps) {
    return 'Recomendado: $mbps Mbps';
  }

  @override
  String reconnectCooldown(Object seconds) {
    return 'Muitas tentativas. Aguarde $seconds segundos e tente novamente.';
  }

  @override
  String get reconnectDevice => 'Reconectar dispositivo';

  @override
  String get recoveryEmail => 'E-mail de recuperação';

  @override
  String get recoveryEmailChangeLimit =>
      'Só é possível alterar o e-mail de recuperação uma vez a cada 24 horas.';

  @override
  String get recoveryEmailCode => 'Código do e-mail de recuperação';

  @override
  String get recoveryEmailMustDifferFromPrimaryEmail =>
      'O e-mail de recuperação deve ser diferente do principal.';

  @override
  String recoveryEmailRetry(Object remaining) {
    return 'Aguarde $remaining para alterar o e-mail de recuperação.';
  }

  @override
  String get reduceProbeTrafficHint =>
      'Se o roteador apresentar quedas ou travamentos, ative esta opção para reduzir as sondagens P2P simultâneas.';

  @override
  String get refresh => 'Atualizar';

  @override
  String get refreshCode => 'Atualizar código de verificação';

  @override
  String get refreshDevicesAfterFailure =>
      'Falha na operação. Atualize a lista de dispositivos e tente novamente.';

  @override
  String get refreshFolder => 'Atualizar pasta';

  @override
  String get refreshLabel => 'Atualizar código QR';

  @override
  String get refreshRemoteFolderHint =>
      'A pasta remota mudou ou a lista é inválida. Atualize-a.';

  @override
  String get refreshingSignInState => 'Atualizando o status do login';

  @override
  String get registerSignIn => 'Concluir cadastro e entrar';

  @override
  String get relay => 'Retransmissão';

  @override
  String relayQueuePosition(Object position, Object total) {
    return 'Servidor de retransmissão lotado. Posição $position de $total na fila.';
  }

  @override
  String get releaseMouse => 'Liberar mouse';

  @override
  String get rememberRemoteAccessPermission =>
      'Lembrar autorização de controle remoto';

  @override
  String get remoteAccessUnavailableCheckAgain =>
      'Controle remoto indisponível no momento. Verifique novamente.';

  @override
  String get remoteAssist => 'Assistência remota';

  @override
  String get remoteClipboardUnchanged =>
      'Não enviado para a área de transferência remota';

  @override
  String remoteCommandSent(Object command) {
    return 'Comando “$command” enviado';
  }

  @override
  String get remoteControl => 'Controle remoto';

  @override
  String get remoteControlBlacklist => 'Usuários bloqueados no controle remoto';

  @override
  String get remoteControlDisabled =>
      'O computador de destino não permite controle remoto.';

  @override
  String get remoteDevice => 'Dispositivo remoto';

  @override
  String get remoteDirectoryMissing =>
      'A pasta não existe no computador de destino. Confira o caminho.';

  @override
  String get remoteFileLimitReached =>
      'Limite de exibição de arquivos remotos atingido.';

  @override
  String get remoteHistoryPastYear =>
      'Histórico de controle remoto do último ano';

  @override
  String remotePermissionsRequired(Object count, Object permissions) {
    return 'Autorizar conexão remota (permissões pendentes: $count - $permissions)';
  }

  @override
  String get remotePower => 'Ligar e desligar remotamente';

  @override
  String get remotePowerActionFailed => 'Falha no controle remoto de energia';

  @override
  String get remotePowerCanTBeAppliedToThisDevice =>
      'Não é possível controlar a energia deste dispositivo remotamente.';

  @override
  String get remotePowerDisabled =>
      'O computador de destino não está configurado para ligar ou desligar remotamente.';

  @override
  String remotePowerFailure(Object reason) {
    return 'Falha no controle remoto de energia ($reason)';
  }

  @override
  String get remotePowerLocked =>
      'Conta bloqueada. O controle remoto de energia está indisponível.';

  @override
  String get remotePowerSameAccount =>
      'O controle remoto de energia só está disponível para computadores da mesma conta.';

  @override
  String get remotePowerSignIn =>
      'Entre com a mesma conta antes de usar o controle remoto de energia.';

  @override
  String get remotePowerUnsupported =>
      'O dispositivo de destino ainda não permite ligar ou desligar remotamente ou o endereço MAC do adaptador de rede ainda não foi obtido.';

  @override
  String get remoteUpdate => 'Atualização remota';

  @override
  String get remoteUpdateBusy =>
      'O dispositivo remoto está em uso. Tente novamente quando estiver livre.';

  @override
  String get remoteUpdateCurrent =>
      'O dispositivo remoto já tem a versão mais recente.';

  @override
  String get remoteUpdateFailed =>
      'Não foi possível iniciar a atualização remota. Tente novamente mais tarde.';

  @override
  String remoteUpdatePrompt(Object device) {
    return 'Permitir que $device procure e instale a versão mais recente? O dispositivo ficará offline temporariamente durante a atualização.';
  }

  @override
  String get remoteUpdateStarted =>
      'O dispositivo remoto iniciou a atualização.';

  @override
  String get remoteUpdateUnavailable =>
      'O dispositivo está offline ou ainda não aceita atualizações remotas.';

  @override
  String get remoteUpdateUnconfirmed =>
      'O dispositivo remoto não confirmou a solicitação. Verifique o status dele mais tarde.';

  @override
  String get remoteUser => 'Usuário de controle remoto';

  @override
  String get remoteWakeNotes => 'Como ligar o computador remotamente';

  @override
  String get removalFailed => 'Falha ao remover';

  @override
  String get remove2Fa => 'Desativar 2FA';

  @override
  String get removeDevice => 'Remover dispositivo';

  @override
  String get removeFromBlocklist => 'Remover da lista de bloqueados?';

  @override
  String removeItemPrompt(Object name) {
    return 'Remover “$name”?';
  }

  @override
  String get removeQuickLaunchApp => 'Excluir item do início rápido';

  @override
  String removeQuickLaunchPrompt(Object app) {
    return 'Remover $app? Os arquivos do programa serão mantidos no computador de destino.';
  }

  @override
  String get removeRecoveryEmail => 'Remover o e-mail de recuperação?';

  @override
  String get rename => 'Renomear';

  @override
  String get renameDevice => 'Renomear dispositivo';

  @override
  String get renameFailed => 'Falha ao renomear';

  @override
  String requestFailure(Object reason) {
    return 'Falha na solicitação ($reason)';
  }

  @override
  String get requestingCloudRelay => 'Solicitando retransmissão na nuvem';

  @override
  String get resend => 'Solicitar outro código';

  @override
  String get resetPassword => 'Recuperar e redefinir a senha';

  @override
  String get resetPasswordLabel => 'Confirmar redefinição da senha';

  @override
  String get resetToBlack => 'Restaurar tela preta';

  @override
  String get resetToStandardControllerLayout =>
      'Layout padrão do controle restaurado';

  @override
  String get resolution => 'Resolução';

  @override
  String get resolutionLimitHint =>
      'Limite de decodificação do Linux excedido. Reduza o total para no máximo 16.777.216 pixels.';

  @override
  String get restart => 'Reiniciar';

  @override
  String restartCommandSent(Object device, Object seconds) {
    return 'Comando de reinicialização enviado a “$device”. O computador será reiniciado em cerca de $seconds segundos.';
  }

  @override
  String get restore => 'Restaurar';

  @override
  String get restoreAccessibilityHint =>
      'Bloqueio automático indisponível. Restaure a permissão de acessibilidade do Osmium.';

  @override
  String get restoreDefaults => 'Restaurar layout padrão';

  @override
  String get restoreHostSpeakers =>
      'Reativar alto-falantes do dispositivo remoto';

  @override
  String get restoreTheDefaultLayout => 'Restaurar o layout padrão?';

  @override
  String resumeConnectionTo(Object target) {
    return 'Retomar a última conexão interrompida - $target';
  }

  @override
  String get resumeEnterCode => 'Digite o código de controle remoto novamente.';

  @override
  String get resumeTransferFailed =>
      'Não foi possível retomar a transferência anterior.';

  @override
  String get reuseHostPermissions =>
      'Priorizar as permissões existentes ao reativar o controle remoto';

  @override
  String get reverseControlPrompt =>
      'Não é possível se conectar ao dispositivo que controla este computador. Encerre essa sessão primeiro.';

  @override
  String get reverseScrollDirection => 'Inverter a rolagem do mouse';

  @override
  String get revoke => 'Desfazer';

  @override
  String get revokeLoginKey => 'Revogar a chave de acesso à conta?';

  @override
  String get rightBumperRb => 'RB - Botão superior direito';

  @override
  String get rightStickClickR3 => 'R3 - Pressionar analógico direito';

  @override
  String get rightStickXAxis => 'Analógico direito - Eixo X';

  @override
  String get rightStickYAxis => 'Analógico direito - Eixo Y';

  @override
  String get rightTriggerRt => 'RT - Gatilho direito';

  @override
  String get sameAccount => 'Mesma conta';

  @override
  String get sameAccountControlOnly =>
      'Só dispositivos conectados à mesma conta podem controlar o computador de destino.';

  @override
  String get saveLoginKey => 'Salvar chave de acesso à conta';

  @override
  String get scanWithOsmiumMobileApp =>
      'Leia o código QR com o Osmium no celular.';

  @override
  String get scannedCompleteVerificationOnPhone =>
      'Código lido. Conclua a verificação de segurança no celular.';

  @override
  String get screenCaptureTimedOut => 'Tempo esgotado ao capturar a tela.';

  @override
  String get screenLockFailed =>
      'Falha ao bloquear a tela automaticamente. Confira a permissão de acessibilidade do Osmium.';

  @override
  String get screenLocked => 'Tela bloqueada';

  @override
  String get screenRecording => 'Gravação de tela';

  @override
  String get screenRecordingPermissionHint =>
      'Permita que o Osmium grave a tela nos Ajustes do Sistema.';

  @override
  String get screenRecordingSettingsHint =>
      'Esta cópia do Osmium não tem permissão para gravar a tela. Se “Gravação da Tela e Áudio do Sistema” já estiver ativada, encerre o Osmium por completo e reabra-o ou consulte a ajuda sobre permissões.';

  @override
  String get screenSharing => 'Compartilhamento de tela';

  @override
  String get screenSharingCancelled =>
      'Autorização de compartilhamento cancelada. Clique em “Autorizar conexão remota” para solicitar de novo.';

  @override
  String get screenSharingFailed =>
      'Não foi possível compartilhar a tela. Confira a conexão do monitor e as permissões de gravação de tela e acessibilidade.';

  @override
  String get screenSharingStopped =>
      'O compartilhamento de tela foi interrompido. Confira as permissões ou reative “Permitir controle remoto”.';

  @override
  String screenSharingWith(Object controller) {
    return 'Compartilhando tela - $controller';
  }

  @override
  String get secureAccountHint =>
      'Vincule seu e-mail e crie uma senha em “Meu perfil” para ligar e desligar dispositivos remotamente.';

  @override
  String get securityCheckCancelled => 'Verificação humana cancelada';

  @override
  String get securityVerification => 'Verificação de segurança';

  @override
  String get selectPc => 'Escolher computador';

  @override
  String get sendClipboard => 'Enviar área de transferência';

  @override
  String get sendCodeAndContinue => 'Solicitar código e continuar';

  @override
  String get sendFile => 'Enviar arquivos';

  @override
  String get sendInvite => 'Enviar convite';

  @override
  String get sent => 'Enviado';

  @override
  String get sentToRemoteClipboard => 'Enviado à área de transferência remota';

  @override
  String get serverUnreachableTitle => 'Não foi possível conectar ao servidor';

  @override
  String get serviceTemporarilyUnavailable =>
      'Serviço indisponível. Tente novamente mais tarde.';

  @override
  String get sessionAccount => 'Login e conta';

  @override
  String get sessionActionsPaused =>
      'Este computador está sob controle remoto. As ações remotas foram pausadas.';

  @override
  String sessionConnected(Object device) {
    return 'Conectado - $device';
  }

  @override
  String get sessionEncryptionMismatch =>
      'As configurações de criptografia não coincidem. Ative ou desative a transmissão criptografada no host e no controlador.';

  @override
  String get sessionEnded => 'Sessão encerrada';

  @override
  String get sessionExpiredPleaseSignInAgain =>
      'A sessão não é mais válida. Entre novamente.';

  @override
  String get sessionExpiredPleaseTryAgain =>
      'A verificação expirou. Tente novamente.';

  @override
  String get sessionLoadFailed =>
      'A janela de controle remoto não recebeu os dados de conexão. Feche-a e reconecte-se.';

  @override
  String get sessionNoLongerActive =>
      'O controle remoto terminou ou mudou de usuário. Confira a sessão atual.';

  @override
  String get sessionResponseTimeout =>
      'Nenhum resultado recebido. Confira o status da sessão atual.';

  @override
  String get sessionStartUnavailable =>
      'Este dispositivo não pode iniciar o controle remoto no momento.';

  @override
  String get sessionWindowAlreadyOpen =>
      'A janela de controle remoto deste dispositivo já está aberta.';

  @override
  String get setEmail => 'Configurar e-mail';

  @override
  String get setPassword => 'Definir senha';

  @override
  String get setRecoveryEmail => 'Configurar e-mail de recuperação';

  @override
  String get setUpTwoStepVerification =>
      'Configurar verificação em duas etapas';

  @override
  String get settings => 'Configurações';

  @override
  String shareDeviceCredentials(Object deviceId, Object accessCode) {
    return 'ID do dispositivo no Osmium: $deviceId | Código de controle remoto: $accessCode';
  }

  @override
  String get sharedFoldersHint =>
      'Dispositivos da mesma conta podem navegar pelos arquivos, enviá-los e baixá-los conforme as permissões do sistema. Ao ativar manualmente, a transferência continua disponível mesmo com o controle remoto desativado. Desativar esta opção encerra as conexões independentes de arquivos e impede novas conexões.';

  @override
  String sharedLayoutDescription(Object layout) {
    return 'Uma pessoa compartilhou a configuração de controles “$layout” com você.';
  }

  @override
  String get sharingThisPc => 'Este dispositivo está sob controle remoto';

  @override
  String get showCode => 'Mostrar código de verificação';

  @override
  String get showMenuBarIcon => 'Mostrar ícone na barra de menus';

  @override
  String get showNotificationOnConnection =>
      'Mostrar notificação do sistema ao conectar';

  @override
  String get showPerformanceHudByDefault =>
      'Mostrar painel flutuante de desempenho por padrão';

  @override
  String get showPerformanceStats => 'Mostrar estatísticas de desempenho';

  @override
  String get showSameAccountDevicesInSidebar =>
      'Mostrar dispositivos da mesma conta na barra lateral';

  @override
  String showSidebarItem(Object item) {
    return '$item Mostrar na barra lateral';
  }

  @override
  String get showThisDeviceInSidebar =>
      'Mostrar este dispositivo na barra lateral';

  @override
  String get shutDown => 'Desligar';

  @override
  String get shutDownLabel => 'Desligar remotamente';

  @override
  String shutdownCommandSent(Object device, Object seconds) {
    return 'Comando de desligamento enviado a “$device”. O computador será desligado em cerca de $seconds segundos.';
  }

  @override
  String get sidebar => 'Mostrar na barra lateral';

  @override
  String get signIn => 'Ir para o login';

  @override
  String get signInCancelled => 'Login com código QR cancelado.';

  @override
  String get signInFailed => 'Falha no login';

  @override
  String get signInLabel => 'Entrar em uma conta existente';

  @override
  String get signInMethodAlreadyLinked =>
      'Esta conta já está vinculada a essa plataforma.';

  @override
  String get signInMethodUnavailable =>
      'Método de login indisponível. Tente novamente mais tarde ou entre com seu e-mail.';

  @override
  String get signInNow => 'Entrar agora';

  @override
  String get signInRequired => 'Entre na sua conta primeiro.';

  @override
  String get signInToInitiateRemoteControl =>
      'Entre na conta antes de iniciar o controle remoto.';

  @override
  String get signInToTheSameAccountToEnable =>
      'Entre com a mesma conta antes de ativar a transferência de arquivos.';

  @override
  String get signInToTheSameAccountToUse =>
      'Entre com a mesma conta para usar a tela estendida sem fio.';

  @override
  String get signInToUseWirelessDisplays =>
      'Entre na conta antes de usar a tela estendida sem fio.';

  @override
  String get signInToYourOsmiumAccountFirst =>
      'Entre primeiro na sua conta do Osmium.';

  @override
  String get signInWasNotCompletedPleaseTryAgain =>
      'Autorização de login incompleta. Tente novamente.';

  @override
  String get signInWithLoginKey => 'Entrar com chave de acesso à conta';

  @override
  String get signInWithTheSameAccountOnMobile =>
      'Em até 30 dias, use a mesma conta e abra Meu perfil - Oficina de controles - Caixa de entrada no celular ou Modelos de controles - Gerenciar modelos - Caixa de entrada no Windows. Confira os botões e selecione Confirmar recebimento.';

  @override
  String get signOut => 'Sair';

  @override
  String get signOutLabel => 'Sair da conta no dispositivo';

  @override
  String get signOutOfThisAccount => 'Sair desta conta?';

  @override
  String signOutPrompt(Object account) {
    return 'Sair de “$account”?';
  }

  @override
  String get signalingDisconnectedPleaseTryAgain =>
      'A conexão com o servidor foi interrompida. Tente novamente.';

  @override
  String get signalingIsnTAvailableTryAgainShortly =>
      'Não foi possível conectar ao servidor no momento. Tente novamente mais tarde.';

  @override
  String get signalingServer => 'Servidor de sinalização';

  @override
  String get signalingServerDisconnected => 'Sem conexão com o servidor';

  @override
  String get signalingUnavailable =>
      'Não foi possível conectar ao servidor. Verifique a rede e tente novamente.';

  @override
  String get signalingUnavailableTryAgain =>
      'Não foi possível conectar ao servidor. Tente novamente.';

  @override
  String get signedInAccountDevices => 'Dispositivos conectados à mesma conta';

  @override
  String get signingIn => 'Entrando…';

  @override
  String get softwareEncoding => 'Codificação por software';

  @override
  String get softwareUpdate => 'Atualização de software';

  @override
  String get sourceFileChanged => 'O arquivo de origem mudou';

  @override
  String get sourceFileChangedRefreshAndTryAgain =>
      'O arquivo de origem mudou. Atualize e tente novamente.';

  @override
  String get standaloneFileTransfer => 'Transferência independente de arquivos';

  @override
  String get standaloneTransfersRequireTheSameAccount =>
      'A transferência independente de arquivos só funciona entre dispositivos da mesma conta.';

  @override
  String get standardMode => 'Padrão';

  @override
  String startFolder(Object path) {
    return 'Pasta inicial: $path';
  }

  @override
  String get startRemoteAssist => 'Iniciar assistência remota';

  @override
  String get startRemoteControl => 'Iniciar controle remoto';

  @override
  String get startViewing => 'Iniciar visualização';

  @override
  String get startingHardwareLowLatencyDecoding =>
      'Iniciando decodificação por hardware de baixa latência';

  @override
  String get startingVideoDecoder => 'Iniciando decodificação de vídeo';

  @override
  String stepProgress(Object current, Object total) {
    return 'Etapa $current de $total';
  }

  @override
  String get streamAuthenticationFailed =>
      'Falha na autenticação da transmissão';

  @override
  String streamStats(Object lossPercent, Object decodeMillis) {
    return 'Perda $lossPercent% - Decodificação $decodeMillis ms';
  }

  @override
  String get streamSystemAudio => 'Transmitir som do sistema';

  @override
  String get streamWindowMode => 'Modo da janela de transmissão';

  @override
  String get stunPort => 'Porta STUN';

  @override
  String get swapABAndXYFaceButtons => 'Trocar os botões A/B e X/Y do controle';

  @override
  String get smartMouseMode => 'Mouse inteligente';

  @override
  String get swapMouseButtons =>
      'Inverter os botões esquerdo e direito do mouse';

  @override
  String switchingDisplay(Object display) {
    return 'Mudando para o monitor $display';
  }

  @override
  String get syncThisClipboard =>
      'Permitir sincronização da área de transferência local';

  @override
  String get syncingClipboard => 'Sincronizando área de transferência';

  @override
  String get systemScreenPickerHint =>
      'Escolha na janela do sistema a tela que deseja compartilhar.';

  @override
  String get systemService => 'Serviço do sistema para acesso não assistido';

  @override
  String get systemServiceActionFailed =>
      'Falha ao atualizar o serviço do sistema';

  @override
  String get systemServiceActive => 'Instalado';

  @override
  String get systemServiceCredentialHint =>
      'Entre na conta ou ative um código de segurança fixo para se conectar antes do login no sistema.';

  @override
  String get systemServiceDescription =>
      'Ao iniciar ou encerrar a sessão, o Osmium rodará em segundo plano para permitir o acesso remoto à tela de login do macOS. Com o FileVault ativado, desbloqueie o disco primeiro.';

  @override
  String get systemServiceInactive => 'Não instalado';

  @override
  String get systemServiceInstall => 'Instalar';

  @override
  String get systemServiceInstalledToast => 'Serviço do sistema instalado';

  @override
  String get systemServiceMoveToApplications =>
      'Mova o Osmium para a pasta Aplicativos primeiro.';

  @override
  String get systemServiceNeedsRepair => 'Precisa de reparo';

  @override
  String get systemServiceNeedsRepairHint =>
      'O caminho do serviço não corresponde ao aplicativo atual. Repare o serviço.';

  @override
  String get systemServiceReinstall => 'Reinstalar';

  @override
  String get systemServiceRepair => 'Reparar';

  @override
  String get systemServiceUninstall => 'Desinstalar';

  @override
  String get systemServiceUninstallMessage =>
      'Se desinstalar o serviço, não será possível acessar este Mac remotamente antes de entrar no macOS.';

  @override
  String get systemServiceUninstallTitle => 'Desinstalar o serviço do sistema?';

  @override
  String get systemServiceUninstalledToast => 'Serviço do sistema desinstalado';

  @override
  String get systemSettings => 'Ajustes do Sistema';

  @override
  String get targetAddress => 'Endereço de destino';

  @override
  String get targetAlreadyControlled =>
      'Outro dispositivo já está controlando o dispositivo de destino remotamente.';

  @override
  String get targetComputerDoesNotBelongToYourAccount =>
      'O dispositivo de destino não pertence à conta atual. Não é possível executar esta ação.';

  @override
  String get targetComputerIsCurrentlyOffline =>
      'O computador de destino está offline. Não é possível verificar nem iniciar o programa.';

  @override
  String get targetConnectionTimeout =>
      'Tempo de conexão esgotado. Confira se o dispositivo de destino está online.';

  @override
  String get targetDeviceHasDisabledRemoteControl =>
      'O controle remoto está desativado no dispositivo de destino.';

  @override
  String get targetOffline => 'O dispositivo de destino ficou offline.';

  @override
  String get targetPort => 'Porta de destino';

  @override
  String get targetSessionBusy =>
      'Há outra sessão remota em andamento no computador de destino. Tente novamente mais tarde.';

  @override
  String get taskManager => 'Gerenciador de Tarefas';

  @override
  String get temporaryCode => 'Conexão direta com código temporário';

  @override
  String get temporaryCodeRefreshPolicy => 'Renovação do código temporário';

  @override
  String terminalAccessPrompt(Object device) {
    return 'O dispositivo $device quer abrir um terminal neste computador. Se você permitir, ele poderá executar comandos com as permissões do usuário local.';
  }

  @override
  String get theAccountIsLockedUnlockItFirst =>
      'Conta bloqueada. Desbloqueie-a primeiro.';

  @override
  String get theCodeExpiredRequestANewOne =>
      'O código expirou. Solicite outro.';

  @override
  String get theDeviceDidNotAcceptTheFileChannel =>
      'O dispositivo de destino não aceitou o canal de arquivos.';

  @override
  String get theDeviceIsBusyWithAnotherFile =>
      'O dispositivo de destino está processando outros arquivos.';

  @override
  String get theHostDeclinedTheConnection =>
      'O computador de destino recusou a conexão.';

  @override
  String get theHostRefusedTheTransfer =>
      'O computador remoto recusou o recebimento.';

  @override
  String get theMailServerTimedOutTryAgainLater =>
      'O tempo de resposta do servidor de e-mail se esgotou. Tente novamente mais tarde.';

  @override
  String get theOtherSideDeclinedThisConnection =>
      'A outra pessoa recusou a conexão.';

  @override
  String get theQrCodeChangedPleaseScanAgain =>
      'O status do código QR mudou. Leia-o novamente.';

  @override
  String get theRemoteDeviceDeclinedThisMapping =>
      'O dispositivo remoto recusou este mapeamento.';

  @override
  String get theTargetDeviceDidNotAuthorizeThisAction =>
      'O dispositivo de destino não autorizou esta operação.';

  @override
  String get theTargetDeviceIsCurrentlyOffline =>
      'O dispositivo de destino está offline.';

  @override
  String get themeColorReset => 'Restaurar padrões';

  @override
  String get thirdPartySignInAccounts => 'Contas de terceiros vinculadas';

  @override
  String get thirdPartySignInIsTemporarilyUnavailable =>
      'Os métodos de login externo não estão disponíveis no momento.';

  @override
  String get thisActionCannotBeUndone => 'Esta ação não pode ser desfeita.';

  @override
  String get thisAppIsLocatedOnTheCurrentComputer =>
      'O programa está neste computador e não é possível controlá-lo remotamente a partir dele mesmo. Use este ícone no celular ou em outro computador da mesma conta para iniciar o programa remotamente ou abra-o aqui.';

  @override
  String get thisDevice => 'Este dispositivo';

  @override
  String get thisDeviceCannotHandleTheFilePath =>
      'O dispositivo de destino não consegue processar este caminho de arquivo.';

  @override
  String thisDeviceDetails(Object name, Object deviceId) {
    return '$name - $deviceId - Local';
  }

  @override
  String get thisDeviceDoesNotSupportWirelessDisplays =>
      'O dispositivo de destino não aceita tela estendida sem fio.';

  @override
  String get thisDeviceHasNoMappings =>
      'Este dispositivo ainda não tem mapeamentos de portas.';

  @override
  String thisDeviceLabel(Object device) {
    return '$device (local)';
  }

  @override
  String get thisEmailAddressIsAlreadyRegistered =>
      'Este e-mail já está cadastrado.';

  @override
  String get thisEmailIsAlreadyInUse =>
      'Este endereço de e-mail já está em uso.';

  @override
  String get thisPcRemotePower =>
      'Ligar e desligar este computador remotamente';

  @override
  String get thisServerDoesnTAcceptSignUpsYet =>
      'Este servidor ainda não aceita cadastros.';

  @override
  String get thisServerHasnTConfiguredEmailDeliveryYet =>
      'O servidor ainda não está configurado para enviar códigos por e-mail.';

  @override
  String get thisSignInRequestWasCancelled => 'Solicitação de login cancelada';

  @override
  String timeoutCountdown(Object seconds) {
    return 'Restam $seconds s até o tempo se esgotar';
  }

  @override
  String get todaysRegistrationLimitHasBeenReached =>
      'O limite de cadastros de hoje foi atingido.';

  @override
  String get toggleConfirmationPrompt =>
      'Ativar ou desativar a janela de confirmação de acesso';

  @override
  String get tooManyAttemptsTryAgainLater =>
      'Muitas tentativas. Tente novamente mais tarde.';

  @override
  String get tooManyIncorrectAttemptsTryAgainLater =>
      'Muitas tentativas com e-mail incorreto. Tente novamente mais tarde.';

  @override
  String get tooManyIncorrectCodesRequestANewOne =>
      'Muitas tentativas com código incorreto. Solicite outro.';

  @override
  String get tooManyItemsInFolder => 'A pasta contém itens demais.';

  @override
  String get tooManyRequestsPleaseTryAgainShortly =>
      'Muitas solicitações. Tente novamente mais tarde.';

  @override
  String get tools => 'Ferramentas';

  @override
  String get transferFailed => 'Falha na transferência';

  @override
  String get transferTimedOut => 'Tempo de transferência esgotado';

  @override
  String get transferringClipboardFiles =>
      'Transferindo arquivos da área de transferência';

  @override
  String get turnOffEndToEndEncryption =>
      'Desativar a criptografia de ponta a ponta?';

  @override
  String get turnOffMicrophone => 'Desativar microfone';

  @override
  String get turnOffTwoStepVerification =>
      'Desativar a verificação em duas etapas?';

  @override
  String get twoFactorAuthentication2Fa => 'Verificação em duas etapas (2FA)';

  @override
  String get unableToOpenTheDownloadLink =>
      'Não foi possível abrir o link de download.';

  @override
  String get unexpectedVerificationDomain =>
      'Solicitação recusada por domínio de verificação inválido.';

  @override
  String get unknown => 'Desconhecido';

  @override
  String get unknownLocation => 'Localização desconhecida';

  @override
  String get unlink => 'Desvincular';

  @override
  String unlinkAccountPrompt(Object provider) {
    return 'Desvincular $provider?';
  }

  @override
  String get unlock => 'Desbloquear';

  @override
  String get unlockAccount => 'Desbloquear conta';

  @override
  String get unlockUltraBitrate => 'Liberar taxas de bits muito altas';

  @override
  String get unmute => 'Reativar som';

  @override
  String get unsafeDestinationVolume =>
      'O disco de destino não permite salvar arquivos com segurança. Escolha outro disco.';

  @override
  String get unsafeFileDestination =>
      'O disco local não permite salvar arquivos com segurança. Escolha outro disco.';

  @override
  String get unsupportedEncoderConfig =>
      'O dispositivo remoto não aceita a configuração de codificação atual.';

  @override
  String get unsupportedSignInMethod => 'Método de login incompatível';

  @override
  String get up => 'Subir um nível';

  @override
  String get upToDate => 'Você já está na versão mais recente';

  @override
  String get update => 'Atualizar';

  @override
  String get upload => 'Enviar';

  @override
  String get uploadComplete => 'Envio concluído';

  @override
  String get uploadIncomplete => 'Envio incompleto';

  @override
  String get useAsExtendedDisplay => 'Usar como tela estendida';

  @override
  String get useEvenDimensionsSuchAs19201080 =>
      'Digite uma resolução válida com dimensões pares, como 1920×1080.';

  @override
  String get username => 'Nome de usuário';

  @override
  String get verification => 'Verificação por e-mail';

  @override
  String verificationCodeSentTo(Object email) {
    return 'Digite o código de 6 dígitos de $email.';
  }

  @override
  String get verificationEmailFailed =>
      'Falha ao enviar o e-mail com o código. Tente novamente mais tarde.';

  @override
  String get mailRejected =>
      'O servidor de destino recusou a mensagem. Confira o endereço de e-mail ou escolha outro método de verificação.';

  @override
  String get errorCodeReference => 'Tabela de códigos de erro';

  @override
  String get errorCodeReferenceOpen => 'Ver tabela';

  @override
  String get errorCodeReferenceUnavailable =>
      'Não foi possível ler a tabela local de códigos de erro.';

  @override
  String get verificationExpired => 'A verificação perdeu a validade.';

  @override
  String get verificationExpiredPleaseTryAgain =>
      'A verificação perdeu a validade. Tente novamente.';

  @override
  String get verificationFailed => 'Falha na verificação';

  @override
  String get verificationLabel => 'Método de verificação:';

  @override
  String get verificationRateLimit =>
      'Muitos códigos enviados. Tente novamente mais tarde.';

  @override
  String get verifySignIn => 'Verificar e entrar';

  @override
  String get verifyingTheSecurityKey => 'Verificando a chave de segurança';

  @override
  String get version => 'Versão do software';

  @override
  String get video => 'Imagem';

  @override
  String get videoBitrate => 'Taxa de bits do vídeo';

  @override
  String get videoChangesHint =>
      'Você pode ajustar a qualidade da imagem, a taxa de quadros e a codificação para a próxima conexão. Desconecte antes de alterar permissões de acesso e configurações de segurança.';

  @override
  String get videoCodec => 'Formato de codificação de vídeo';

  @override
  String get viewBack => 'View - Exibir';

  @override
  String get viewOnly => 'Somente visualização';

  @override
  String get viewOnlyLabel => 'Somente visualização';

  @override
  String get viewOnlyMode => 'Modo de visualização';

  @override
  String get viewOnlyReconnectForInput =>
      'Somente visualização (reconecte-se para solicitar controle)';

  @override
  String get viewRequest => 'Solicitação de visualização recebida';

  @override
  String get viewThisScreen => 'Ver a tela deste computador';

  @override
  String get virtualAudioAttachFailed =>
      'Falha ao montar o dispositivo de áudio virtual remoto. Tente novamente.';

  @override
  String get virtualDisplayCreationFailed =>
      'O computador remoto não conseguiu criar a tela estendida virtual. Tente novamente.';

  @override
  String virtualDisplayDetails(
    Object width,
    Object height,
    Object refreshRate,
    Object index,
    Object suffix,
  ) {
    return '$width × $height - $refreshRate Hz - Tela virtual #$index$suffix';
  }

  @override
  String get virtualDisplayRequirements =>
      'O computador remoto não tem o driver de tela estendida virtual instalado ou não recebeu permissão para gravar a tela.';

  @override
  String get virtualDisplaysRequireMacos123OrLater =>
      'Esta versão do macOS não aceita telas estendidas virtuais. É necessário o macOS 12.3 ou posterior.';

  @override
  String get visualControllerMapperLiveTester =>
      'Mapeamento gráfico de botões e teste em tempo real';

  @override
  String waitSeconds(Object seconds) {
    return 'Aguarde $seconds s';
  }

  @override
  String get waitingForBrowserAuthorization =>
      'Aguardando autorização no navegador';

  @override
  String get waitingForRelayPeer =>
      'Aguardando o outro dispositivo na retransmissão';

  @override
  String get waitingForSystemPermission => 'Aguardando autorização do sistema…';

  @override
  String get waitingForTheOtherDeviceToPaste =>
      'Aguardando a outra pessoa colar os arquivos';

  @override
  String wakeAlreadyOnline(Object device) {
    return '“$device” já está online. Não é preciso ativá-lo.';
  }

  @override
  String get wakeOnLanRequirements =>
      'Para ativar pela rede, use uma conexão cabeada e ative “Despertar para acesso à rede” nos Ajustes do Sistema do macOS.';

  @override
  String get wakeUpWol => 'Ligar remotamente';

  @override
  String wakeViaLan(Object device) {
    return 'Sinal para ligar “$device” enviado pela rede local. Se estiver em outra rede Wi-Fi ou local, é preciso ter um computador online da mesma conta na rede de destino.';
  }

  @override
  String wakeViaPeers(Object device, Object count) {
    return 'Sinal para ligar “$device” enviado pela rede local e com a ajuda de $count dispositivos online. Aguarde de 15 a 60 segundos.';
  }

  @override
  String get waylandPortalHint =>
      'Não foi possível compartilhar a tela no Wayland. Confira o portal de controle remoto do ambiente gráfico e tente novamente.';

  @override
  String get dismissForSession => 'Não avisar de novo nesta sessão';

  @override
  String get showNetworkQualityWarnings =>
      'Mostrar avisos de qualidade da rede';

  @override
  String get weakNetworkNotice =>
      'Rede instável. Pode haver atraso na imagem e nos comandos.';

  @override
  String get wechat => ' - WeChat';

  @override
  String get wechatLabel => 'WeChat';

  @override
  String get window => 'Janela';

  @override
  String windowsFrameRateLimit(Object requested, Object limit) {
    return 'A transmissão foi configurada para $requested fps, acima do limite de $limit fps do computador Windows remoto.';
  }

  @override
  String get wirelessDisplayEligibility =>
      'Só é possível usar celulares, tablets ou dispositivos macOS da mesma conta como telas estendidas sem fio.';

  @override
  String get wirelessDisplayInvitation => 'Convite para tela estendida sem fio';

  @override
  String wirelessDisplayInvite(Object device, Object deviceId) {
    return 'O dispositivo “$device” ($deviceId) da mesma conta quer usar este Mac como tela estendida sem fio.\n\nSe aceitar, a área de trabalho estendida desse dispositivo aparecerá em tela cheia ou em uma janela. Permitir?';
  }

  @override
  String wirelessDisplayLimit(Object limit) {
    return 'Limite de $limit telas estendidas sem fio atingido.';
  }

  @override
  String get wirelessDisplayLimitHint =>
      'Usar celulares ou tablets da mesma conta como telas estendidas sem fio deste computador (até 8)';

  @override
  String get wirelessExtendedDisplayConnected =>
      'Tela estendida sem fio conectada';

  @override
  String get wirelessExtendedDisplays => 'Tela estendida sem fio';

  @override
  String get working => 'Processando…';

  @override
  String get youAcceptedThisLayout => 'Você já aceitou esta configuração.';

  @override
  String get youCanTStartARemoteSessionOnThisDevice =>
      'Não é possível controlar este dispositivo remotamente a partir daqui.';

  @override
  String get yourSignInCredentialsExpired =>
      'As credenciais de login perderam a validade.';

  @override
  String get hostDisplaySettings =>
      'Configurações de tela do Windows no dispositivo remoto';

  @override
  String get hostDisplayScale => 'Escala do sistema';

  @override
  String get hostDisplayRefreshRate => 'Taxa de atualização do monitor';

  @override
  String get hostDisplayOrientation => 'Orientação da tela remota';

  @override
  String get hostDisplayHdr => 'HDR do sistema';

  @override
  String get hostDisplayUpdated => 'Configurações de tela remota atualizadas';

  @override
  String get hostDisplayFailed =>
      'Não foi possível alterar as configurações de tela remota.';

  @override
  String get rotateDefault => 'Orientação padrão';

  @override
  String get rotateClockwise => '90° no sentido horário';

  @override
  String get rotateHalfTurn => 'Girar 180°';

  @override
  String get rotateCounterclockwise => '90° no sentido anti-horário';

  @override
  String get sessionVirtualDisplay => 'Tela virtual';

  @override
  String get createVirtualDisplay => 'Criar tela virtual';

  @override
  String get configureVirtualDisplay => 'Ajustar tela virtual';

  @override
  String get removeVirtualDisplay => 'Fechar tela virtual';

  @override
  String get virtualDisplayWidth => 'Largura (pixels)';

  @override
  String get virtualDisplayHeight => 'Altura (pixels)';

  @override
  String get virtualDisplayRefresh => 'Taxa de atualização (Hz)';

  @override
  String get virtualDisplayLimits =>
      'Até 3840×2160 e 240 Hz. A transmissão depende do desempenho do dispositivo remoto e da qualidade da conexão.';

  @override
  String get virtualDisplayAdjustHint =>
      'A tela virtual será reconectada ao fazer ajustes. O Windows poderá mover aplicativos abertos para outras telas.';

  @override
  String get virtualDisplayInvalidMode =>
      'A largura e a altura devem ser números pares de pelo menos 320 pixels. O lado maior aceita até 3840 pixels e o menor, até 2160. A taxa de atualização deve ser um número inteiro de 30 a 240 Hz.';

  @override
  String get virtualDisplayDriverRequired =>
      'Instale o driver de tela estendida virtual nas configurações do dispositivo Windows remoto e tente novamente.';

  @override
  String get virtualDisplayApplying => 'Configurando tela virtual…';

  @override
  String get virtualDisplayRemoving => 'Fechando tela virtual…';

  @override
  String virtualDisplayReady(Object width, Object height, Object refreshRate) {
    return 'Tela virtual pronta: $width×$height, $refreshRate Hz';
  }

  @override
  String get virtualDisplayRemoved => 'Tela virtual fechada';

  @override
  String get virtualDisplayFailed =>
      'O dispositivo remoto não conseguiu aplicar as alterações da tela virtual.';

  @override
  String get virtualDisplayStreamFailed =>
      'Falha ao iniciar a transmissão da tela virtual. A exibição voltou para outro monitor.';

  @override
  String get virtualDisplayRestricted =>
      'Para usar a tela virtual, os dois dispositivos devem estar conectados à mesma conta e o dispositivo Windows remoto deve estar desbloqueado.';

  @override
  String get virtualDisplayTimedOut =>
      'O dispositivo remoto ainda não confirmou as alterações da tela virtual. Confira a lista de monitores e tente novamente.';

  @override
  String get mainBackground => 'Imagem de fundo da janela principal';

  @override
  String get chooseBackground => 'Escolher imagem';

  @override
  String get changeBackground => 'Trocar imagem';

  @override
  String get backgroundFile => 'Escolher imagem local';

  @override
  String get backgroundUrl => 'Usar link da imagem';

  @override
  String get backgroundUrlHint =>
      'Digite um link direto da imagem que comece com https:// ou http://';

  @override
  String get backgroundRemove => 'Remover';

  @override
  String get backgroundError =>
      'Não foi possível carregar o fundo. Confira a imagem ou o link. O arquivo não pode exceder 64 MB.';

  @override
  String get backgroundDeleteError =>
      'Não foi possível excluir a cópia da imagem de fundo. Confira as permissões do arquivo e tente novamente.';

  @override
  String get backgroundAccent => 'Extrair cores do fundo automaticamente';

  @override
  String get backgroundAccentNeutral =>
      'Nenhuma cor predominante detectada. A cor atual do tema será mantida.';

  @override
  String get accentColor => 'Cor do tema';

  @override
  String get accentReset => 'Restaurar padrões';

  @override
  String get accentPresets => 'Cores predefinidas';

  @override
  String get accentHex => 'Código hexadecimal da cor';

  @override
  String get shellAssistance => 'Assistência por shell';

  @override
  String shellWindowTitle(Object device) {
    return 'Shell remoto - $device';
  }

  @override
  String get shellWaitingForApproval =>
      'Aguardando o dispositivo remoto confirmar a solicitação de shell remoto…';

  @override
  String shellConnected(Object device) {
    return 'Remoto - $device';
  }

  @override
  String get shellDisconnected => 'Shell remoto desconectado';

  @override
  String get shellConnectionFailed => 'Falha ao abrir o shell remoto';

  @override
  String get shellTerminalLabel => 'Terminal remoto';

  @override
  String get shellErrorSessionEnded => 'Sessão remota encerrada';

  @override
  String get shellErrorUnavailable =>
      'O outro dispositivo não aceita assistência por shell ou o canal de transmissão está indisponível.';

  @override
  String get shellErrorDenied =>
      'O dispositivo remoto recusou a assistência por shell.';

  @override
  String get shellErrorBusy =>
      'O dispositivo remoto não pode aceitar assistência por shell no momento.';

  @override
  String get shellErrorApprovalTimeout =>
      'Tempo esgotado ao aguardar a confirmação do dispositivo remoto';

  @override
  String get shellCredentials => 'Credenciais de acesso ao shell';

  @override
  String get shellManageCredentials => 'Gerenciar';

  @override
  String get shellDeleteSelectedCredential => 'Excluir registros selecionados';

  @override
  String get shellSelectedCredentialDeleted =>
      'Registros selecionados excluídos';

  @override
  String get shellCredentialDeleteFailed => 'Falha ao excluir';

  @override
  String get shellCloudCredential => 'Nuvem';

  @override
  String get shellLocalCredential => 'Local';

  @override
  String get shellCloudLoadFailed =>
      'Não foi possível carregar os registros da nuvem.';

  @override
  String get shellNoCredentials => 'Nenhum registro salvo';

  @override
  String get actionClose => 'Fechar';

  @override
  String get layoutsTitle => 'Modelos de controles';

  @override
  String get layoutsManage => 'Gerenciar modelos';

  @override
  String get layoutsMy => 'Meus modelos';

  @override
  String get layoutsInbox => 'Caixa de entrada';

  @override
  String get layoutsMarket => 'Loja de modelos';

  @override
  String get layoutsMine => 'Histórico de publicações';

  @override
  String get layoutsGame => 'Buscar jogos';

  @override
  String get layoutsAllGames => 'Todos os jogos';

  @override
  String get layoutsSearch => 'Buscar por nome ou ID';

  @override
  String get layoutsSearchButton => 'Buscar';

  @override
  String get layoutsName => 'Nome do modelo';

  @override
  String get layoutsSelectButton => 'Escolher tecla';

  @override
  String layoutsButtonChoice(Object index, Object label) {
    return '$index - $label';
  }

  @override
  String get layoutsButtonName => 'Nome da tecla';

  @override
  String get layoutsButtonNameInvalid =>
      'O nome da tecla deve ter de 1 a 32 caracteres.';

  @override
  String get layoutsButtonTextRejected =>
      'O texto da tecla não foi aprovado. Edite-o e tente novamente.';

  @override
  String get layoutsBack => 'Voltar à lista';

  @override
  String get layoutsDelete => 'Excluir modelo';

  @override
  String get layoutsDeletePrompt => 'Excluir este modelo da sua conta?';

  @override
  String get layoutsPublished => 'Publicado';

  @override
  String get layoutsRejected => 'Não aprovado';

  @override
  String get layoutsIconPending =>
      'Ícone em análise. A publicação será automática após a aprovação.';

  @override
  String get layoutsIconUnavailable =>
      'A análise de ícones está indisponível. Envie novamente mais tarde.';

  @override
  String get layoutsIconUpdateRejected =>
      'O novo ícone não foi aprovado. A configuração original foi mantida.';

  @override
  String get layoutsDeleteListing => 'Excluir publicação';

  @override
  String get layoutsDeleteListingPrompt =>
      'Excluir a configuração enviada para publicação?';

  @override
  String get layoutsListingDeleted => 'Configuração pública excluída.';

  @override
  String get layoutsAccept => 'Confirmar recebimento';

  @override
  String get layoutsAcceptPrompt =>
      'Aceitar este modelo de controles e adicioná-lo a Meus modelos?';

  @override
  String get layoutsAdd => 'Adicionar a Meus modelos';

  @override
  String get layoutsImported => 'Adicionado a Meus modelos.';

  @override
  String get layoutsEmpty => 'Nenhum modelo encontrado.';

  @override
  String get layoutsConflict =>
      'O modelo foi alterado. Atualize e tente novamente.';

  @override
  String layoutsIdentifier(Object id) {
    return 'ID do modelo - $id';
  }

  @override
  String layoutsEngagement(Object game, Object uses, Object shares) {
    return '$game - Usado por $uses pessoas - Compartilhado com $shares pessoas';
  }

  @override
  String zeroOrRange(Object min, Object max) {
    return 'Digite 0 ou um valor de $min a $max.';
  }

  @override
  String get lockPinMenu => 'PIN da tela de bloqueio…';

  @override
  String get lockPinTitle => 'PIN da tela de bloqueio do Windows';

  @override
  String get lockPinPausedHint =>
      'O último desbloqueio automático não foi concluído. O preenchimento automático foi pausado. Salve o PIN novamente para retomá-lo.';

  @override
  String get lockPinSavedHint =>
      'O PIN da tela de bloqueio do Windows deste dispositivo foi salvo com criptografia. Ele será preenchido automaticamente quando a tela estiver bloqueada.';

  @override
  String get lockPinEmptyHint =>
      'O PIN é salvo com criptografia apenas nas Chaves locais para desbloquear automaticamente um dispositivo Windows bloqueado ao conectar com a mesma conta.';

  @override
  String get lockPinPlaceholder => 'Digite um PIN de 4 a 127 dígitos';

  @override
  String get lockPinInvalid =>
      'Digite um PIN de 4 a 127 dígitos, apenas números.';

  @override
  String get lockPinRemoved =>
      'PIN da tela de bloqueio deste dispositivo excluído';

  @override
  String get lockPinSaved => 'PIN da tela de bloqueio deste dispositivo salvo';

  @override
  String get lockPinKeychainError =>
      'Não foi possível acessar as Chaves locais para salvar o PIN da tela de bloqueio.';

  @override
  String get lockPinOpenInputFailed =>
      'Não foi possível abrir o campo do PIN do Windows. Desbloqueie a tela manualmente.';

  @override
  String get lockPinAutofillFailed =>
      'Falha ao preencher o PIN da tela de bloqueio. Digite-o manualmente.';

  @override
  String get lockPinAutofillPausedNotice =>
      'O último desbloqueio automático não foi concluído. O preenchimento do PIN foi pausado. Salve-o novamente para retomar.';

  @override
  String get lockPinStateUpdateFailed =>
      'Não foi possível atualizar o status local do PIN da tela de bloqueio.';

  @override
  String get yuv444FallbackSuffix => ' (Usando 4:2:0)';

  @override
  String get yuv444FallbackToast =>
      'O decodificador não aceita YUV 4:4:4. A transmissão mudou automaticamente para YUV 4:2:0.';

  @override
  String get yuv444Hint =>
      'Preserva todos os detalhes de cor para deixar o texto e o código mais nítidos. Exige uma taxa de bits maior. Se o decodificador for incompatível, a transmissão mudará automaticamente para 4:2:0.';

  @override
  String get outputVolume => 'Volume de saída';

  @override
  String nativeResolutionOption(Object width, Object height) {
    return '$width × $height (nativa)';
  }

  @override
  String nativeFpsOption(Object fps) {
    return '$fps FPS (nativos)';
  }

  @override
  String confirmTargetAction(Object action, Object target) {
    return '$action “$target”?';
  }

  @override
  String get listSeparator => '、';

  @override
  String get loginLinkConfirm => 'Entrar pelo link de login do navegador?';

  @override
  String get uiQrExternal => 'Login com código QR externo';

  @override
  String uiQrLocation(String location) {
    return 'Localização: $location';
  }

  @override
  String uiQrDevice(String id) {
    return 'Dispositivo: $id';
  }

  @override
  String get uiTrayShow => 'Mostrar Osmium';

  @override
  String get uiTrayQuit => 'Sair do Osmium';

  @override
  String get uiShareFolder =>
      'Permitir que dispositivos da mesma conta acessem esta pasta';

  @override
  String get uiFolderAllow => 'Permitir';

  @override
  String get uiRemoteJoined => 'Conexão de controle remoto recebida';

  @override
  String uiRemoteFrom(String peer) {
    return '$peer conectou-se a este Mac.';
  }

  @override
  String get uiPasteChoose => 'Escolher onde colar';

  @override
  String get uiPasteHere => 'Colar aqui';

  @override
  String get uiPasteCancel => 'Cancelar';

  @override
  String get uiTextureFailure => 'Não foi possível criar a textura de vídeo.';
}
