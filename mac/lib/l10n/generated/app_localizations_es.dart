import 'app_localizations.dart';

class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get serverPlanCert => 'Certificado no fiable';

  @override
  String get serverPlanHostMismatch =>
      'El dominio no coincide con el del certificado';

  @override
  String get serverPlanCertHelp =>
      'No se puede verificar el certificado del servidor (error -5). Es posible que la red del centro educativo, de la empresa o la wifi pública lo haya sustituido. Inicia sesión en la red y comprueba la hora del sistema y los ajustes del proxy, o usa una red de confianza.';

  @override
  String get serverPlanMismatchHelp =>
      'El certificado del servidor no coincide con el dominio (error -5). Puede que una página de acceso a la red, por ejemplo la de un campus, haya interceptado la conexión. Inicia sesión en la red y comprueba los ajustes de DNS y del proxy, o usa una red de confianza.';

  @override
  String get serverPlanPortalHelp =>
      'Inicia sesión en esta red desde los ajustes de red del sistema y vuelve a intentarlo.';

  @override
  String get serverPlanNetworkHelp =>
      'No se puede conectar con el servidor. Vuelve a intentarlo o cambia de ruta.';

  @override
  String get serverPlanTryAgain => 'Reintentar';

  @override
  String get serverPlanRestricted => 'Esta red podría tener restricciones';

  @override
  String get serverPlanRestrictedBody =>
      'Es posible que la aceleración internacional no esté disponible en esta red. Inicia sesión en la red o consulta al administrador.';

  @override
  String get serverPlanUnsafe =>
      'No se puede confirmar que la conexión sea segura. Comprueba la hora del sistema y los ajustes de certificados, o usa una red de confianza.';

  @override
  String get serverPlanVerify =>
      'No se puede verificar la respuesta del servidor';

  @override
  String get serverPlanRegionMismatch =>
      'Las salidas de red de IPv4 e IPv6 están en regiones distintas.';

  @override
  String get serverPlanLimited => 'Modo de red restringida';

  @override
  String get serverPlanRules => 'Copiar dominio de conexión directa';

  @override
  String get serverPlanClosed => 'Cerrar';

  @override
  String get serverPlanUnknownDelay => 'Sin datos';

  @override
  String get networkTestOpen => 'Iniciar diagnóstico';

  @override
  String get networkTestTesting => 'Diagnosticando la red';

  @override
  String get networkTestComplete => 'Diagnóstico completado';

  @override
  String get networkTestRelaysRunning => 'Probando nodos de retransmisión';

  @override
  String get networkTestChecks => 'Pruebas de diagnóstico';

  @override
  String get networkTestRetry => 'Repetir diagnóstico';

  @override
  String get networkTestCopy => 'Copiar registro';

  @override
  String get networkTestCopied => 'Copiado';

  @override
  String get networkTestCopyFailed =>
      'Error al copiar. Selecciona el registro y cópialo manualmente.';

  @override
  String get networkTestExpandAll => 'Desplegar todo';

  @override
  String get networkTestCollapseAll => 'Contraer todo';

  @override
  String get networkTestExpand => 'Desplegar registro';

  @override
  String get networkTestCollapse => 'Contraer registro';

  @override
  String get networkTestProblems =>
      'Se han detectado problemas en algunas pruebas';

  @override
  String get networkTestHelp =>
      'Despliega las pruebas fallidas para ver los detalles. Comprueba los ajustes de red o del proxy y vuelve a intentarlo.';

  @override
  String get networkTestRelayHelp =>
      'La conexión con algunos nodos de retransmisión es inestable. Despliega un nodo para ver los detalles.';

  @override
  String get networkTestAccess => 'Acceso a la red y permisos';

  @override
  String get networkTestSignal => 'Intensidad de la señal';

  @override
  String get networkTestDns => 'Resolución DNS';

  @override
  String get networkTestSecurity => 'Conexión segura';

  @override
  String get networkTestMainlandLatency =>
      'Aceleración en China continental - Latencia';

  @override
  String get networkTestInternationalLatency =>
      'Aceleración internacional - Latencia';

  @override
  String get networkTestMainlandHealth =>
      'Aceleración en China continental - Estado del servicio';

  @override
  String get networkTestInternationalHealth =>
      'Aceleración internacional - Estado del servicio';

  @override
  String get networkTestRelays => 'Nodos de retransmisión candidatos';

  @override
  String get networkTestAllRelays => 'Nodos de retransmisión de todo el mundo';

  @override
  String get networkTestRunGlobal => 'Probar nodos de todo el mundo';

  @override
  String get networkTestRunCandidates => 'Probar solo los nodos candidatos';

  @override
  String get networkTestCandidate => 'Candidato';

  @override
  String get networkTestStop => 'Detener prueba';

  @override
  String get networkTestStopped => 'Detenido';

  @override
  String get networkTestConnected => 'Conectado';

  @override
  String get networkTestOffline => 'Sin Internet';

  @override
  String get networkTestPortal => 'La red requiere autenticación';

  @override
  String get networkTestDenied => 'Sin permiso de acceso a la red';

  @override
  String get networkTestUnknown => 'El sistema no facilita este dato';

  @override
  String get networkTestUnknownRegion => 'Región desconocida';

  @override
  String get networkTestWired => 'No procede';

  @override
  String get networkTestPassed => 'Normal';

  @override
  String get networkTestPartial => 'Superado en parte';

  @override
  String get networkTestFailed => 'Error';

  @override
  String get networkTestCertificate => 'Problema con el certificado (-5)';

  @override
  String get networkTestAvailable => 'Disponible';

  @override
  String get networkTestUnavailable => 'No disponible';

  @override
  String get networkTestNoReport => 'Estado no recibido';

  @override
  String get networkTestRunning => 'Probando';

  @override
  String get networkTestDisconnected => 'Sin conexión con el servidor';

  @override
  String get networkTestLogin => 'Inicia sesión primero.';

  @override
  String get networkTestBusy => 'Vuelve a intentarlo más tarde.';

  @override
  String get networkTestTimeout => 'Tiempo agotado';

  @override
  String get networkTestNoNodes => 'No hay nodos disponibles para la prueba.';

  @override
  String get networkTestNodeOffline => 'Sin conexión';

  @override
  String get networkTestIneligible => 'Prueba no disponible';

  @override
  String get networkTestPaused => 'En pausa';

  @override
  String get networkTestLatency => 'ms';

  @override
  String get networkTestDbm => 'dBm';

  @override
  String get networkTestBars => 'barras';

  @override
  String get networkTestReachable => 'Accesible';

  @override
  String get networkTestLoginHelp =>
      'Inicia sesión antes de probar los nodos de todo el mundo.';

  @override
  String get networkTestDisconnectedHelp =>
      'No se pueden obtener los nodos de retransmisión. Conéctate al servidor y vuelve a intentarlo.';

  @override
  String get networkTestTestingLog => 'Waiting for results...';

  @override
  String get serverPlanTitle => 'Elegir ruta de servicio';

  @override
  String get serverPlanSubtitle =>
      'Ambas rutas comparten la cuenta y la lista de dispositivos. Puedes cambiar de ruta en Ajustes.';

  @override
  String get serverPlanOptimized => 'Aceleración en China continental';

  @override
  String get serverPlanInternational => 'Aceleración internacional';

  @override
  String get serverPlanOptimizedDetail =>
      'Disponible en todo el mundo y optimizada para China continental, Hong Kong y Macao.';

  @override
  String get serverPlanInternationalDetail =>
      'Optimizada para Taiwán y otras zonas de Asia-Pacífico, el oeste de EE. UU. y Europa.';

  @override
  String get serverPlanSelect => 'Usar esta ruta';

  @override
  String get serverPlanCurrent => 'En uso';

  @override
  String get serverPlanChange => 'Cambiar de ruta';

  @override
  String get serverPlanCustom => 'Dirección personalizada';

  @override
  String get serverPlanCustomTitle => 'Servidor personalizado';

  @override
  String get serverPlanPrivateWarning =>
      'Un tercero gestiona este servidor. Usa una cuenta independiente y evita la contraseña de tu cuenta oficial.';

  @override
  String get serverPlanIdentityError =>
      'No se puede confirmar la identidad del servidor. Comprueba la dirección y la hora del sistema o contacta con el administrador para verificar la versión y la clave del servidor.';

  @override
  String get serverPlanUseHttps => 'Usar HTTPS';

  @override
  String get serverPlanHttpWarning =>
      'HTTP no cifra los datos de acceso. Otras personas de la red podrían leer o modificar la contraseña, los códigos de verificación y los datos del dispositivo. Úsalo solo en redes de confianza y nunca introduzcas la contraseña de tu cuenta oficial.';

  @override
  String get serverPlanCustomHint =>
      'Introduce el dominio o la dirección de tu servidor. También puedes indicar el puerto.';

  @override
  String get serverPlanInvalidAddress =>
      'Comprueba la dirección y el puerto del servidor. Los servidores oficiales solo admiten HTTPS.';

  @override
  String get serverPlanTcpPing => 'TCPing';

  @override
  String get serverPlanPing => 'Ping';

  @override
  String get serverPlanEdgeRegion => 'Región de acceso a la CDN';

  @override
  String get serverPlanEdgeCandidate => 'Nodos candidatos de la CDN';

  @override
  String get serverPlanEdgeIndirect =>
      'La ruta actual no proporciona direcciones públicas de nodos.';

  @override
  String get serverPlanEdgeUnverified =>
      'Error al verificar los nodos de la CDN. Vuelve a intentarlo.';

  @override
  String get serverPlanPingNoReply => 'Sin respuesta';

  @override
  String get serverPlanMetricUnavailable => 'Sin medición';

  @override
  String get serverPlanResponse => 'Respuesta de la API';

  @override
  String get serverPlanChecking => 'Comparando rutas';

  @override
  String get serverPlanCheckingShort => 'Conectando';

  @override
  String get serverPlanRetry => 'Volver a comparar';

  @override
  String get serverPlanDetails => 'Diagnóstico de red';

  @override
  String get serverPlanHide => 'Contraer diagnóstico';

  @override
  String get serverPlanCopy => 'Copiar resultados';

  @override
  String get serverPlanCopied => 'Copiado';

  @override
  String get serverPlanSamples => 'Solicitudes correctas';

  @override
  String get serverPlanFirst => 'Primera respuesta';

  @override
  String get serverPlanLocal => 'Región de la red actual';

  @override
  String get serverPlanGateway => 'Región de salida de la ruta';

  @override
  String get serverPlanMainland => 'China continental';

  @override
  String get serverPlanHongKongMacau => 'Hong Kong o Macao';

  @override
  String get serverPlanTaiwan => 'Taiwán';

  @override
  String get serverPlanOther => 'Otras regiones';

  @override
  String get serverPlanUnknown => 'Desconocido';

  @override
  String get serverPlanDns => 'Error de resolución de dominio';

  @override
  String get serverPlanTimeout => 'Tiempo de conexión agotado';

  @override
  String get serverPlanTls =>
      'Problema con el certificado o la conexión segura';

  @override
  String get serverPlanRedirect =>
      'Es posible que tengas que iniciar sesión en la red';

  @override
  String get serverPlanDenied => 'Solicitud restringida';

  @override
  String get serverPlanService => 'Servicio no disponible temporalmente';

  @override
  String get serverPlanNetwork => 'Error de conexión';

  @override
  String get serverPlanInvalid => 'Respuesta inesperada';

  @override
  String get serverPlanOffline =>
      'No se puede conectar por ninguna de las dos rutas. Puedes volver a intentarlo o guardar tu selección de momento.';

  @override
  String get serverPlanSplit =>
      'Las dos rutas salen por regiones distintas. Puede que el proxy divida el tráfico.';

  @override
  String get serverPlanWarnIntl =>
      '¿Quieres usar la aceleración internacional de todos modos?';

  @override
  String get serverPlanWarnIntlBody =>
      'Si usas la aceleración internacional en China continental, el inicio de sesión puede ser más lento y la conexión, inestable.';

  @override
  String get serverPlanWarnProxy => 'La conexión podría dar un rodeo';

  @override
  String get serverPlanWarnProxyBody =>
      'Esta ruta puede pasar por el extranjero. Si usas un proxy con enrutamiento selectivo, configura la conexión directa para api.osmium.org.cn y vuelve a intentarlo.';

  @override
  String get serverPlanWarnSlow => 'Esta ruta tarda en responder';

  @override
  String get serverPlanWarnSlowBody =>
      'Es posible que el inicio de sesión o la carga de la lista de dispositivos tarden más.';

  @override
  String get serverPlanWarnUnavailable =>
      'Conexión no disponible temporalmente';

  @override
  String get serverPlanWarnUnavailableBody =>
      'Puedes cambiar de ruta o guardar tu selección y volver a intentarlo más tarde.';

  @override
  String get serverPlanProceed => 'Seguir usando esta ruta';

  @override
  String get serverPlanBack => 'Volver a elegir';

  @override
  String get serverPlanCancel => 'Cancelar';

  @override
  String get serverPlanSaveError =>
      'Error al guardar los ajustes de ruta. Vuelve a intentarlo.';

  @override
  String get serverPlanBusy =>
      'Finaliza el control remoto antes de cambiar de ruta.';

  @override
  String get serverPlanSummary => 'Ruta de servicio';

  @override
  String get serverPlanMs => 'ms';

  @override
  String get sessionSignOut => 'Cerrar sesión en el sistema al terminar';

  @override
  String get sessionSignOutConfirm =>
      'A partir de esta sesión, Osmium intentará cerrar la sesión de la cuenta del sistema en este ordenador cada vez que finalice el control remoto. Los programas abiertos se cerrarán y podrías perder los cambios sin guardar. ¿Activar esta opción?';

  @override
  String get sessionSignOutUnavailable =>
      'Esta conexión no permite cerrar sesión en el sistema al terminar.';

  @override
  String get sessionSignOutPending =>
      'Espera la confirmación del ordenador remoto antes de desconectar.';

  @override
  String get sessionSignOutFailed =>
      'No se ha podido cerrar la sesión del sistema. Comprueba los permisos del sistema en este equipo.';

  @override
  String get allowSessionClipboard =>
      'Permitir compartir el portapapeles durante el control remoto';

  @override
  String get sessionClipboardScope =>
      'Se aplica tanto si controlas otro dispositivo como si este recibe el control. Al desactivarlo se dejan de sincronizar textos, imágenes y archivos pegados. Se conservan las preferencias de cada dispositivo y la transferencia independiente de archivos sigue disponible.';

  @override
  String get sessionClipboardLocked =>
      'Mientras este dispositivo esté bajo control remoto, solo puedes desactivar el uso compartido. Podrás volver a activarlo al finalizar la sesión.';

  @override
  String get cloudProviderLabel => 'Servicios en la nube de';

  @override
  String get cloudProviderLambda => 'Λ Lambda';

  @override
  String get cloudProviderAnd => 'y';

  @override
  String get cloudProviderAliyun => 'Aliyun';

  @override
  String get hardwareKeyTitle => 'Llave de seguridad física';

  @override
  String get hardwareKeyCreate => 'Añadir llave de seguridad física';

  @override
  String get hardwareKeySignIn =>
      'Iniciar sesión con llave de seguridad física';

  @override
  String get hardwareKeyPick => 'Elegir llave de seguridad física';

  @override
  String get hardwareKeyLabel => 'Nombre de la clave';

  @override
  String get hardwareKeyCreateHelp =>
      'Introduce la contraseña de inicio de sesión y sigue las indicaciones del sistema para crear una clave en este dispositivo.';

  @override
  String get hardwareKeyNoLocal =>
      'No hay claves disponibles en este dispositivo. Inicia sesión por otro método y añade una llave de seguridad física en Cuenta y seguridad.';

  @override
  String get hardwareKeyFailed =>
      'Verificación con llave física incompleta. Comprueba que el dispositivo sea compatible y tenga configurado el bloqueo de pantalla o usa otro método de inicio de sesión.';

  @override
  String get hardwareKeyAdded =>
      'Llave de seguridad física añadida. Ya puedes usarla para el inicio de sesión rápido.';

  @override
  String get hardwareKeyNameLimit =>
      'Introduce un nombre de clave de hasta 40 caracteres.';

  @override
  String get termAdmin => 'Solicitar permisos de administrador';

  @override
  String get termAdminHost =>
      'Solicitar permisos de administrador en el terminal actual';

  @override
  String get termAdminPrompt =>
      'Quien controla este equipo solicita permisos de administrador en el terminal actual. Permítelo solo si confías en esa persona. También se necesita autorización del sistema. Escribe exit para volver al terminal normal.';

  @override
  String get termAdminInfo =>
      'Seguirás en el mismo terminal tras la autorización. En Windows, confirma el permiso del sistema en el ordenador remoto. En macOS y Linux, sigue las indicaciones del terminal. Escribe exit para volver al terminal normal.';

  @override
  String get termAdminDenied =>
      'El sistema no ha concedido permiso o el otro dispositivo no admite esta operación.';

  @override
  String get termAdminRequested =>
      'Autorización solicitada. Sigue las indicaciones del sistema.';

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
  String get termList => 'Lista de terminales';

  @override
  String get termLocal => 'Terminal local';

  @override
  String get termNew => 'Nuevo terminal';

  @override
  String get termRefresh => 'Actualizar';

  @override
  String get termOpen => 'Abrir';

  @override
  String get termDetach => 'Mantener abierto y volver';

  @override
  String get termTerminate => 'Finalizar';

  @override
  String get termEndConfirm =>
      'Se cerrará el terminal y se detendrán de inmediato todas las tareas en ejecución. No podrás recuperarlas.';

  @override
  String get termCancel => 'Cancelar';

  @override
  String get termOK => 'Aceptar';

  @override
  String get termEmpty => 'No hay terminales';

  @override
  String get termLoading => 'Obteniendo lista de terminales';

  @override
  String get termDefault => 'Terminal predeterminado';

  @override
  String get termPowerShell => 'PowerShell';

  @override
  String get termCmd => 'Símbolo del sistema';

  @override
  String get termShell => 'Shell del sistema';

  @override
  String get termGit => 'Terminal de Git';

  @override
  String get termGitBash => 'Git Bash';

  @override
  String get termAttached => 'En uso';

  @override
  String get termIdle => 'Abierto en segundo plano';

  @override
  String get termUnavailable =>
      'Terminal no disponible. Comprueba que el cifrado y el control de entrada estén activados.';

  @override
  String get termDenied =>
      'El dispositivo remoto no ha autorizado esta operación del terminal.';

  @override
  String get termBusy =>
      'El terminal está en uso o se ha alcanzado el límite de terminales.';

  @override
  String get termWait => 'Esperando confirmación del dispositivo remoto';

  @override
  String get termEnded => 'Este terminal se ha desconectado.';

  @override
  String get termTimeout =>
      'Tiempo de confirmación agotado. Vuelve a intentarlo.';

  @override
  String get termOld =>
      'La versión remota solo admite una conexión por terminal. Al cerrar la ventana se cerrará este terminal.';

  @override
  String get termIdleTime => 'Tiempo de inactividad del terminal';

  @override
  String get termIdleInfo =>
      'Tras desconectar, ¿cuánto tiempo puede permanecer inactivo el terminal antes de cerrarse? Elige entre 1 y 10080 minutos. El valor predeterminado es 1440.';

  @override
  String get termMinutes => 'minutos';

  @override
  String get termHours => 'horas';

  @override
  String get termSeconds => 'segundos';

  @override
  String get termRetained =>
      'Inactividad antes del cierre automático tras desconectar';

  @override
  String get termElapsed => 'Tiempo en ejecución';

  @override
  String get termLeft => 'Restante';

  @override
  String get termManage => 'Gestionar terminales';

  @override
  String get termBack => 'Volver a la lista';

  @override
  String get termKeys => 'Acciones rápidas';

  @override
  String get termCopy => 'Copiar selección';

  @override
  String get termPaste => 'Pegar';

  @override
  String get termPasteConfirm =>
      'El portapapeles contiene saltos de línea o caracteres de control. Al pegar, podrían ejecutarse órdenes de inmediato. ¿Quieres continuar?';

  @override
  String get termClear => 'Limpiar pantalla';

  @override
  String get termInterrupt => 'Interrumpir';

  @override
  String get termUp => 'Orden anterior';

  @override
  String get termDown => 'Orden siguiente';

  @override
  String get termFind => 'Buscar';

  @override
  String get termZoomIn => 'Aumentar tamaño de letra';

  @override
  String get termZoomOut => 'Reducir tamaño de letra';

  @override
  String get termResetFont => 'Restablecer tamaño de letra';

  @override
  String get termKeyboard => 'Teclado';

  @override
  String get termExpired => 'El terminal se ha cerrado. Actualiza la lista.';

  @override
  String get termDefaultInfo =>
      'Usar PowerShell si está disponible y cmd en caso contrario.';

  @override
  String get termQuick => 'Teclas frecuentes';

  @override
  String get termAuth =>
      '¿Permitir que la otra persona gestione los terminales de este ordenador? Al desconectar, seguirán en ejecución hasta que se agote el tiempo de inactividad. Solo los dispositivos autenticados de la misma cuenta podrán volver a conectarse sin confirmación.';

  @override
  String get termLocalInfo =>
      'Gestiona los terminales que siguen abiertos en este ordenador. Al finalizarlos, se detendrán las tareas en ejecución.';

  @override
  String get termMore => 'Más acciones';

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
  String get termEnter => 'Intro';

  @override
  String get termSwitch => 'Cambiar de terminal';

  @override
  String get termTooLong =>
      'El contenido supera los 128 KiB. Pégalo por partes.';

  @override
  String get termSession => 'Sesiones de terminal';

  @override
  String get termLocalOnly => 'Gestiona los terminales en este ordenador.';

  @override
  String get inkMode => 'Anotaciones';

  @override
  String get inkPencil => 'Lápiz';

  @override
  String get inkWatercolor => 'Pincel de acuarela';

  @override
  String get inkCrayon => 'Cera';

  @override
  String get inkArrow => 'Flecha';

  @override
  String get inkRectangle => 'Rectángulo';

  @override
  String get inkOval => 'Elipse';

  @override
  String get inkErase => 'Goma de borrar';

  @override
  String get inkUndo => 'Deshacer';

  @override
  String get inkRedo => 'Rehacer';

  @override
  String get inkColor => 'Color';

  @override
  String get inkWidth => 'Grosor';

  @override
  String get inkClear => 'Borrar todas las anotaciones';

  @override
  String get inkClose => 'Finalizar anotaciones';

  @override
  String get inkShared => 'Visibles en el dispositivo remoto';

  @override
  String get inkPrivate => 'Solo visibles para mí';

  @override
  String get inkThrough => 'Permitir clics a través de las anotaciones';

  @override
  String get inkDraw => 'Seguir dibujando';

  @override
  String get inkMove => 'Mover barra de herramientas';

  @override
  String get inkTools => 'Pinceles y formas';

  @override
  String get inkLocalOnly =>
      'De momento, las anotaciones solo se ven en este dispositivo.';

  @override
  String get steamAccount => 'Iniciar sesión o cambiar de cuenta de Steam';

  @override
  String get steamSwitch => 'Elegir cuenta e iniciar';

  @override
  String get steamGuest =>
      'Se abrirá el selector de cuentas de Steam en el ordenador de destino. Si hace falta y Steam está inactivo, se reiniciará. Inicia sesión temporalmente solo en ordenadores de confianza. Selecciona «Añadir cuenta», desmarca «Recordarme» y escanea el código QR con la aplicación móvil de Steam. Desconectar el control remoto no cierra la sesión de Steam. Ciérrala manualmente antes de terminar.';

  @override
  String get steamLibrary => 'Biblioteca de Steam';

  @override
  String get steamLibraryHint =>
      'Ver los juegos y programas de Steam instalados en dispositivos Windows';

  @override
  String get steamSearch => 'Buscar por nombre o ID de aplicación de Steam';

  @override
  String get steamRefresh => 'Volver a buscar';

  @override
  String get steamInstalled => 'Instalado';

  @override
  String get steamAdded => 'Añadido';

  @override
  String get steamSelect => 'Elegir aplicación';

  @override
  String get steamAdd => 'Añadir al inicio rápido';

  @override
  String get steamEmpty =>
      'No se han encontrado aplicaciones instaladas que coincidan.';

  @override
  String get steamPartial =>
      'No se puede acceder a algunas bibliotecas. Se muestran las demás aplicaciones.';

  @override
  String get steamMissing =>
      'No se ha encontrado Steam. Instálalo primero en el ordenador de destino.';

  @override
  String get steamGameMissing =>
      'La aplicación no está en el ordenador de destino. Vuelve a buscar en la biblioteca de Steam.';

  @override
  String get steamOfflineHost =>
      'El dispositivo está sin conexión. No se puede leer la biblioteca de Steam.';

  @override
  String get steamNotSupported =>
      'Actualiza Osmium en el ordenador Windows de destino a una versión compatible con la biblioteca de Steam.';

  @override
  String get steamUnavailable =>
      'No se pueden leer los datos de Steam. Vuelve a intentarlo más tarde.';

  @override
  String get steamDisabled =>
      'Activa el inicio rápido en el ordenador Windows de destino y comprueba que hayas iniciado sesión con la misma cuenta.';

  @override
  String get steamBusy =>
      'Hay un programa en ejecución o actualizándose en Steam. Ciérralo o espera a que termine la actualización en el ordenador de destino antes de cambiar de modo.';

  @override
  String get steamRestart =>
      'No se puede cambiar de modo de forma segura. Sal de Steam normalmente en el ordenador de destino y vuelve a intentarlo.';

  @override
  String get accountPickerTitle => 'Cambiar de cuenta';

  @override
  String get accountPickerAdd => 'Añadir cuenta';

  @override
  String get accountPickerCurrent => 'Cuenta actual';

  @override
  String get accountPickerSwitch => 'Cambiar';

  @override
  String get accountPickerRemove => 'Quitar de este dispositivo';

  @override
  String get accountPickerForget =>
      'Si la quitas, tendrás que volver a iniciar sesión. Se conservarán la cuenta y los datos de la nube.';

  @override
  String get accountPickerFailed =>
      'No se puede verificar la cuenta o guardar los datos de inicio de sesión. Vuelve a intentarlo más tarde.';

  @override
  String get accountPickerBusy =>
      'Finaliza primero el control remoto o la operación de cuenta en curso.';

  @override
  String get accountPickerExpired =>
      'La sesión ya no es válida. Vuelve a iniciar sesión.';

  @override
  String get accountPickerNoEmail => 'Sin correo vinculado';

  @override
  String get accountPickerEmpty =>
      'No hay otras cuentas guardadas en este dispositivo.';

  @override
  String get steamOfflineUnavailable =>
      'No se ha podido confirmar que Steam esté en modo sin conexión. Inicia sesión en el ordenador de destino y completa las actualizaciones del juego.';

  @override
  String get steamInvalidClient =>
      'No se ha podido verificar la firma de Valve en el cliente de Steam. Se ha cancelado el inicio.';

  @override
  String get steamTitle => 'Modo de inicio de Steam';

  @override
  String get steamGlobal => 'Modo de inicio global';

  @override
  String get steamSpecific => 'Modo de inicio de esta aplicación';

  @override
  String get steamInherit => 'Usar los ajustes globales';

  @override
  String get steamAsk => 'Preguntar siempre';

  @override
  String get steamOnline => 'Iniciar en línea';

  @override
  String get steamOffline => 'Iniciar sin conexión';

  @override
  String get steamRemember => 'Recordar la elección para esta aplicación';

  @override
  String get steamNote =>
      'Cambiar de modo puede requerir reiniciar Steam. Para iniciar sin conexión, inicia sesión y completa las actualizaciones de antemano. Algunas aplicaciones siguen requiriendo verificación en línea.';

  @override
  String get steamPolicyHint =>
      'Se comparte entre todos los dispositivos de la cuenta. Los ajustes de cada aplicación tienen prioridad sobre los globales.';

  @override
  String get steamSettings => 'Ajustes de inicio de Steam';

  @override
  String get steamOverrides => 'Aplicaciones con ajustes propios';

  @override
  String get steamSaveFailed =>
      'No se pueden sincronizar los ajustes de inicio de Steam. Vuelve a intentarlo más tarde.';

  @override
  String get steamChoose => 'Elegir modo de inicio';

  @override
  String get steamConfirm => 'Confirmar';

  @override
  String get steamCancel => 'Cancelar';

  @override
  String get steamBack => 'Volver';

  @override
  String get steamNext => 'Página siguiente';

  @override
  String get steamPrevious => 'Página anterior';

  @override
  String get steamManage => 'Gestionar';

  @override
  String get steamLaunch => 'Iniciar';

  @override
  String get steamPublisher => 'Editor';

  @override
  String get steamVersion => 'Versión del archivo';

  @override
  String get steamBuild => 'Número de compilación de Steam';

  @override
  String get steamSize => 'Tamaño de la instalación';

  @override
  String get steamId => 'ID de la aplicación';

  @override
  String get steamAbout => 'Descripción';

  @override
  String get steamCommunity => 'Punto de encuentro';

  @override
  String get steamWorkshop => 'Workshop';

  @override
  String get steamOpenWorkshop => 'Abrir Workshop en Steam';

  @override
  String get steamNoWorkshop =>
      'Esta aplicación no es compatible con Steam Workshop.';

  @override
  String get steamNoDescription =>
      'La descripción de la tienda no está disponible. Puedes intentar iniciar la aplicación.';

  @override
  String get steamUnknown => 'Sin datos';

  @override
  String get steamAuthHint =>
      'Si tienes que iniciar sesión o elegir una opción de inicio, hazlo en la ventana de Steam del ordenador de destino.';

  @override
  String get steamTarget => 'Ordenador de destino';

  @override
  String get steamNoHost =>
      'No hay ordenadores Windows en línea con el inicio rápido activado.';

  @override
  String get steamLoading => 'Leyendo la biblioteca de Steam';

  @override
  String get steamOpenError =>
      'No se puede abrir el enlace. Vuelve a intentarlo más tarde.';

  @override
  String get steamDetails => 'Ver detalles';

  @override
  String get steamAlreadyAdded =>
      'Esta aplicación ya está en el inicio rápido de este ordenador.';

  @override
  String get steamSaved => 'Guardado';

  @override
  String get crashReporting =>
      'Enviar informes de errores y cierres inesperados';

  @override
  String get crashReportingHint =>
      'Al iniciar sesión, se envían al administrador el UID de la cuenta, el método de inicio de sesión, el texto original de la excepción, la pila de llamadas y el entorno de ejecución. Al desactivar esta opción se borran los informes pendientes.';

  @override
  String get crashReportingFailed =>
      'No se pueden guardar los ajustes de informes. Comprueba los permisos de almacenamiento local.';

  @override
  String get factorPassword => 'Contraseña de inicio de sesión';

  @override
  String get factorOtp =>
      'Código de 6 dígitos de la aplicación de autenticación';

  @override
  String get factorFailed =>
      'Verificación incompleta. Vuelve a intentarlo más tarde.';

  @override
  String get factorPhoneTitle => 'Confirmar inicio de sesión en el móvil';

  @override
  String get factorPhoneDenied => 'Inicio de sesión rechazado.';

  @override
  String get factorPhoneExpired =>
      'La solicitud de confirmación ha caducado. Vuelve a iniciar sesión.';

  @override
  String get factorPhoneDisable => 'Desactivar confirmación en el móvil';

  @override
  String get factorPhoneDisabled => 'Confirmación en el móvil desactivada.';

  @override
  String get factorPhoneConfirm => 'Confirmar';

  @override
  String get factorPhoneSeconds => 'Tiempo restante';

  @override
  String get factorPhoneUseCode => 'Usar la aplicación de autenticación';

  @override
  String get hardwareKeyCancel => 'Cancelar';

  @override
  String get hardwareKeyLinuxHint =>
      'Conecta una llave de seguridad FIDO2. Si se te pide, introduce el PIN y toca la llave. Si tiene lector de huellas integrado, puedes dejar el PIN en blanco.';

  @override
  String get hardwareKeyLinuxPin => 'PIN de la llave de seguridad (opcional)';

  @override
  String get hardwareKeyLinuxFailed =>
      'No se puede usar la llave de seguridad. Comprueba que libfido2 esté instalado y que solo haya conectada una llave FIDO2 compatible con la verificación de usuario. Vuelve a intentarlo.';

  @override
  String get factorPhoneSend => 'Enviar al móvil para confirmar';

  @override
  String get factorPhoneInstructions =>
      'Abre Osmium en el móvil vinculado, comprueba el dispositivo que solicita el acceso, introduce los siguientes dígitos y confirma.';

  @override
  String get factorPhoneWaiting => 'Esperando confirmación del móvil';

  @override
  String get factorEmailSend => 'Recibir código por correo';

  @override
  String get factorEmailCode => 'Código de verificación por correo';

  @override
  String get factorEmailSent =>
      'Introduce el código de 6 dígitos del siguiente correo';

  @override
  String get factorEmailRetry => 'Reenviar código por correo';

  @override
  String get factorEmailWrong =>
      'El código del correo no es válido o ha caducado.';

  @override
  String get factorEmailExisting =>
      'Usar el código que ya he recibido por correo';

  @override
  String get factorPhoneSetupOnMobile =>
      'Vincula un móvil desde Cuenta y seguridad en la aplicación móvil.';

  @override
  String get factorPhoneManage => 'Gestionar confirmación en el móvil';

  @override
  String get feedbackTitle => 'Informar de un problema';

  @override
  String get feedbackSuggest => 'Sugerir una función';

  @override
  String get feedbackNew => 'Escribir un comentario';

  @override
  String get feedbackMine => 'Mis comentarios';

  @override
  String get feedbackUpdate => 'Ampliar la publicación original';

  @override
  String get feedbackUpload => 'Subir y continuar';

  @override
  String get feedbackLatest => 'Subir el último registro';

  @override
  String get feedbackLocal =>
      'Registros locales de control remoto (hasta 6, 10 MB en total)';

  @override
  String get feedbackHint =>
      'Al continuar, se subirán los registros completos de las sesiones seleccionadas. Solo tú y los administradores podréis verlos. Se ocultarán las IP públicas y se conservarán las IP privadas y el resto del contenido. En la página de comentarios podrás revisarlos antes de adjuntarlos a una publicación nueva o existente.';

  @override
  String get feedbackSizeExceeded =>
      'La selección supera los 10 MB. Selecciona menos registros y vuelve a intentarlo.';

  @override
  String get feedbackLegacy => 'Registro antiguo, cuenta sin verificar';

  @override
  String get feedbackHost => 'Dispositivo controlado';

  @override
  String get feedbackController => 'Dispositivo de control';

  @override
  String get feedbackEmpty =>
      'No hay registros de control remoto disponibles en este dispositivo. Puedes escribir un comentario directamente.';

  @override
  String get feedbackManual =>
      'Puedes iniciar sesión en Osmium desde la página de comentarios. Para adjuntar registros locales, inicia sesión primero en el servidor oficial desde la aplicación.';

  @override
  String get feedbackOpenFailed =>
      'No se puede abrir la página de comentarios. Vuelve a intentarlo o inicia sesión manualmente para enviar un comentario sin registros.';

  @override
  String get feedbackWeb => 'Iniciar sesión manualmente';

  @override
  String get feedbackReadFailed =>
      'No se pueden leer los registros locales. Puedes escribir tu comentario directamente.';

  @override
  String get superScreen => 'Superpantalla';

  @override
  String get superScreenStart => 'Activar Superpantalla';

  @override
  String get superScreenAdjust => 'Ajustar Superpantalla';

  @override
  String get superScreenExit => 'Salir de Superpantalla';

  @override
  String get superScreenHint =>
      'Solo se usará la pantalla virtual. La pantalla física del ordenador remoto quedará en negro y podría encenderse brevemente al cambiar los ajustes. Al salir o desconectar se restaurará la disposición original. Solo para dispositivos de la misma cuenta. Admite de 30 a 240 Hz y hasta 144 Hz en 4K.';

  @override
  String get superScreenLocal => 'Pantalla de este dispositivo';

  @override
  String get superScreenPreset =>
      'Elige un ajuste predefinido o personalízalo a continuación';

  @override
  String get superScreenInvalid =>
      'Introduce dimensiones pares de 320 a 3840 píxeles. El lado corto admite hasta 2160. Usa de 30 a 240 Hz sin superar la tasa de píxeles de 4K a 144 Hz.';

  @override
  String get aBXYFaceSwapActive => 'Intercambio de botones A/B y X/Y activado';

  @override
  String get about => 'Acerca de';

  @override
  String get absoluteMouseMode => 'Modo de ratón absoluto';

  @override
  String get accessCode => 'Introduce el código de control remoto';

  @override
  String get accessCodeLabel => 'Código de control remoto';

  @override
  String get accessDeniedWhileReadingTheTargetFolder =>
      'No tienes permiso para acceder a esa carpeta en el ordenador de destino.';

  @override
  String get accessSecurity => 'Acceso y seguridad';

  @override
  String get accessibility => 'Accesibilidad';

  @override
  String get accessibilityPermissionHint =>
      'En Ajustes del Sistema → Accesibilidad, permite que Osmium controle el teclado y el ratón.';

  @override
  String accessibleFoldersHint(Object folders) {
    return 'Acceso a $folders y sus subcarpetas.';
  }

  @override
  String get accessibleRootHint =>
      'El acceso incluye el directorio raíz y los discos externos montados, salvo ciertos directorios virtuales del sistema.';

  @override
  String get account => 'Gestión de la cuenta';

  @override
  String accountActionPrompt(Object action) {
    return '¿$action la cuenta?';
  }

  @override
  String get accountEmail => 'Correo de la cuenta';

  @override
  String get accountLinkedElsewhere =>
      'Esta cuenta ya está vinculada a otra cuenta de Osmium.';

  @override
  String get accountLockedHint =>
      'La cuenta tiene activado el bloqueo de seguridad. Desbloquéala primero.';

  @override
  String get accountRequiredForSession =>
      'Para iniciar el control remoto debes haber iniciado sesión con una cuenta activa y sin restricciones. El dispositivo controlado no necesita iniciar sesión.';

  @override
  String get accountSecurity => 'Cuenta y seguridad';

  @override
  String get accountSecurityLock => 'Bloqueo de seguridad de la cuenta';

  @override
  String get accountServiceUnavailable =>
      'No se puede conectar con el servicio de cuentas';

  @override
  String get actionCancel => 'Cancelar';

  @override
  String get actionConfirm => 'Aceptar';

  @override
  String get actionContinue => 'Continuar';

  @override
  String get actionDelete => 'Eliminar';

  @override
  String get actionFailedTryAgain =>
      'Error en la operación. Vuelve a intentarlo.';

  @override
  String get actionOk => 'Aceptar';

  @override
  String get actionRemove => 'Eliminar';

  @override
  String get actionRetry => 'Reintentar';

  @override
  String get actionSave => 'Guardar';

  @override
  String get active => ' (En vigor)';

  @override
  String get activeLabel => 'Estado normal';

  @override
  String get activityMonitor => 'Monitor de Actividad';

  @override
  String get add => 'Añadir';

  @override
  String get addAndManage => 'Añadir y gestionar';

  @override
  String get addApp => 'Añadir programa';

  @override
  String get addDisplay => 'Añadir pantalla extendida';

  @override
  String get addFolder => 'Añadir carpeta';

  @override
  String get addMapping => 'Añadir asignación de puertos';

  @override
  String get addPermissionHint =>
      'Pulsa + debajo de la lista de permisos para añadir la aplicación. Reinicia Osmium para aplicar el permiso de grabación de pantalla.';

  @override
  String get addQuickLaunchApp => 'Añadir programa al inicio rápido';

  @override
  String get addRule => 'Añadir regla';

  @override
  String get advancedOptions => 'Opciones avanzadas';

  @override
  String get afterEachSession => 'Renovar al finalizar cada sesión';

  @override
  String get allComputers => 'Todos los ordenadores';

  @override
  String get allow => 'Permitir';

  @override
  String get allowCaptureSettingsDuringSession =>
      'Permitir cambios en los ajustes de captura durante el control remoto';

  @override
  String get allowControllerFileTransfers =>
      'Permitir que el dispositivo de control transfiera archivos';

  @override
  String get allowFileTransfersBetweenMyDevices =>
      'Permitir que los dispositivos de la misma cuenta transfieran archivos';

  @override
  String get allowKeyboardAndMouseControl =>
      'Autorizar control con teclado y ratón';

  @override
  String get allowScreenRecording => 'Autorizar grabación de pantalla';

  @override
  String get macPermissionHelp => '¿Ya lo has activado y sigue sin funcionar?';

  @override
  String get macPermissionRepairHint =>
      'En Ajustes del Sistema → Privacidad y seguridad, elige «Grabación de pantalla y del audio del sistema» para grabar la pantalla y «Accesibilidad» para controlar el teclado y el ratón.\n\nEs posible que los permisos concedidos correspondan a otra copia. Si has modificado la aplicación o has cambiado su firma, instala primero la versión con la firma original en Aplicaciones. Pulsa «-» para eliminar la entrada antigua de Osmium. Pulsa «+» para añadir la aplicación actual y activa los permisos. Cierra por completo todas las copias y abre la que acabas de autorizar.';

  @override
  String get macPermissionInstallHint =>
      'Copia Osmium en Aplicaciones y cierra la copia actual. Después, ábrelo desde Aplicaciones y concede los permisos.';

  @override
  String get revealCurrentApp => 'Mostrar esta aplicación en el Finder';

  @override
  String get allowLabel => 'Permitir acceso';

  @override
  String get allowMapping => 'Permitir asignación';

  @override
  String get allowMyDevicesToAccessThisFolder =>
      'Permitir que los dispositivos de la misma cuenta accedan a esta carpeta';

  @override
  String get allowOpenAtLoginInSystemSettings =>
      'Permite que se abra al iniciar sesión en Ajustes del Sistema.';

  @override
  String get allowPortMapping => '¿Permitir la asignación de puertos?';

  @override
  String get allowPrivacyScreen => 'Permitir pantalla de privacidad';

  @override
  String get allowQuickLaunch => 'Permitir el inicio rápido de programas';

  @override
  String get allowRemoteAssist =>
      'Permitir que otras personas presten asistencia remota';

  @override
  String get allowRemoteInputControl =>
      'Permitir control remoto con teclado, ratón y mando';

  @override
  String get allowRemotePowerControlFromSameAccount =>
      'Permitir que los dispositivos de la misma cuenta enciendan, apaguen o reinicien este equipo a distancia';

  @override
  String get allowRemoteShellAssistance =>
      '¿Permitir asistencia remota por shell?';

  @override
  String get allowViewingOnly => 'Permitir solo visualización';

  @override
  String get alternateSignInHint =>
      'Puedes seguir usando el correo, un código QR o una clave de inicio de sesión.';

  @override
  String get appReadyForRemoteControl =>
      'Programa en primer plano. Iniciando control remoto…';

  @override
  String get appUpgradeRequired =>
      'Esta versión del cliente se ha desactivado. Actualiza a la última versión.';

  @override
  String get appearance => 'Tema';

  @override
  String get audio => 'Sonido';

  @override
  String get audioInput => 'Audio y entrada';

  @override
  String get audioOn => 'Sonido activado';

  @override
  String get audioPermissions => 'Sonido y permisos';

  @override
  String get authenticatingFileChannel => 'Autenticando el canal de archivos';

  @override
  String get authorizationExpired => 'La autorización ha caducado';

  @override
  String get authorizationTimedOutPleaseTryAgain =>
      'Se ha agotado el tiempo de autorización. Vuelve a intentarlo.';

  @override
  String get authorizationWasnTCompletedPleaseTryAgain =>
      'Autorización incompleta. Vuelve a intentarlo.';

  @override
  String get authorizeRemoteAccess => 'Autorizar conexión remota';

  @override
  String get authorizeRemoteAccess1PermissionNeeded =>
      'Autorizar conexión remota (falta 1 permiso)';

  @override
  String get authorizeRemoteAccess2PermissionsNeeded =>
      'Autorizar conexión remota (faltan 2 permisos)';

  @override
  String get auto => 'Automático';

  @override
  String get autoAdjustBitrate =>
      'Usar automáticamente la tasa de bits recomendada';

  @override
  String get autoGeneratedOrCustomUsername => 'Genera un nombre o escríbelo';

  @override
  String get autoLabel => 'Selección automática';

  @override
  String automaticOrByteRange(Object min, Object max) {
    return '0 para automático o entre $min y $max bytes';
  }

  @override
  String get automationPermissionHint =>
      'En los permisos de Automatización de Ajustes del Sistema, permite que Osmium controle System Events.';

  @override
  String get av1HardwareUnsupported =>
      'Este Mac no admite descodificación AV1 por hardware. Cambia el formato de codificación en Ajustes.';

  @override
  String get av1Unavailable => 'AV1 (no disponible)';

  @override
  String get avatar => 'Foto de perfil';

  @override
  String get avatarChangeCooldown =>
      'Acabas de cambiar la foto de perfil. Vuelve a intentarlo más tarde.';

  @override
  String avatarRetry(Object remaining) {
    return 'Espera $remaining antes de volver a cambiar la foto de perfil.';
  }

  @override
  String get avatarReviewApproved => 'Foto de perfil aprobada y actualizada.';

  @override
  String get avatarReviewRejected =>
      'La foto de perfil no ha superado la revisión. Consulta el centro de mensajes.';

  @override
  String get avatarReviewRejectedBody =>
      'La foto que has enviado no se ha aprobado. Se conserva la anterior. Elige una imagen estática nítida que cumpla las normas de la comunidad y súbela desde los ajustes de la cuenta.';

  @override
  String get avatarReviewRejectedTitle => 'Foto de perfil no aprobada';

  @override
  String get avatarReviewUnavailable =>
      'La revisión de fotos de perfil no está disponible. Vuelve a subir la foto más tarde.';

  @override
  String get avatarSizeOrFormatError =>
      'La foto de perfil no es válida o supera el tamaño máximo.';

  @override
  String get avatarZoom => 'Zoom de la foto de perfil';

  @override
  String get back => 'Volver';

  @override
  String get beingControlled => 'Equipo local bajo control remoto';

  @override
  String get blacklistedByHost =>
      'La cuenta del dispositivo remoto te ha bloqueado. No puedes iniciar el control remoto.';

  @override
  String blankUsesDefault(Object defaultValue) {
    return 'Dejar en blanco para usar el valor predeterminado ($defaultValue)';
  }

  @override
  String get block => 'Bloquear';

  @override
  String get blockController => 'Bloquear a quien controla el equipo…';

  @override
  String get blockTheCurrentController =>
      '¿Bloquear a quien controla el equipo ahora?';

  @override
  String get blocklist => 'Usuarios bloqueados';

  @override
  String get blocklistIsEmpty => 'No hay usuarios bloqueados';

  @override
  String get bossKey => 'Atajo para ocultar la ventana';

  @override
  String get bossKeyCaptureHint => 'Pulsa la combinación de teclas…';

  @override
  String get bossKeyConflict => 'Coincide con un atajo de sesión integrado';

  @override
  String get bossKeyInvalid =>
      'Usa una tecla modificadora con A-Z, 0-9 o F1-F24.';

  @override
  String get bossKeyRegisterFailed =>
      'No se puede registrar el atajo. Elige otra combinación.';

  @override
  String get bossKeyResetDefault => 'Restablecer valores predeterminados';

  @override
  String get bossKeyShortcutTitle => 'Configurar atajo para ocultar la ventana';

  @override
  String get bounceDockIconOnConnection => 'Avisar en el Dock al conectar';

  @override
  String get browserVerificationHint =>
      'Osmium continuará el inicio de sesión cuando completes la verificación en el navegador.';

  @override
  String get buttonA => 'Botón A';

  @override
  String get buttonB => 'Botón B';

  @override
  String get buttonX => 'Botón X';

  @override
  String get buttonY => 'Botón Y';

  @override
  String get bypassLocalProxy => 'Omitir el proxy local';

  @override
  String byteCount(Object count) {
    return '$count bytes';
  }

  @override
  String get canTFindOsmiumInTheList => '¿No encuentras Osmium en la lista?';

  @override
  String get canTStartTheMicrophone => 'No se puede iniciar el micrófono.';

  @override
  String get cancel => 'Cancelar detección';

  @override
  String get cancelLabel => 'Cancelar conexión';

  @override
  String get cannotAccessThisFolderChooseAnotherFolder =>
      'No se puede acceder a esta carpeta. Elige otra.';

  @override
  String get cannotConnectToThisDeviceItself =>
      'No puedes conectar este dispositivo consigo mismo.';

  @override
  String get cannotEstablishAnEncryptedFileChannel =>
      'No se puede establecer un canal de archivos cifrado.';

  @override
  String get cannotReadFolder => 'No se puede leer esta carpeta.';

  @override
  String get captureEncoding => 'Captura y codificación';

  @override
  String get captureGamepadInBackground =>
      'Mantener activo el mando cuando la ventana pierda el foco';

  @override
  String get captureLocalCursor => 'Capturar el puntero del ratón local';

  @override
  String get capturePolicy => 'Parámetros de captura';

  @override
  String get captureSecurity => 'Captura y seguridad';

  @override
  String get captureSystemKeys => 'Capturar atajos del sistema';

  @override
  String get change => 'Modificar';

  @override
  String get changeAvatar => 'Cambiar foto de perfil';

  @override
  String get changeEmail => 'Cambiar correo electrónico';

  @override
  String get changeImage => 'Cambiar imagen';

  @override
  String characterLimit(Object max) {
    return 'Hasta $max caracteres';
  }

  @override
  String get checkForUpdates => 'Buscar actualizaciones';

  @override
  String get checkRemoteAccessAgain => 'Volver a comprobar la conexión remota';

  @override
  String get checkTheSignInDetailsBeforeConfirming =>
      'Comprueba los datos de inicio de sesión antes de confirmar.';

  @override
  String get checking => 'Comprobando…';

  @override
  String get chooseADeviceToUseAsADisplay =>
      'Elige el dispositivo que usarás como pantalla extendida.';

  @override
  String get chooseAJpgPngOrBmpImageUp =>
      'No se puede importar la imagen. Elige un archivo JPG, PNG o BMP de hasta 64 MB.';

  @override
  String get chooseAppOrFolder =>
      'Selecciona o introduce primero la carpeta de destino y la ruta del programa.';

  @override
  String get chooseFolder => 'Elegir carpeta';

  @override
  String get chooseImage => 'Elegir imagen';

  @override
  String get chooseSaveLocation => 'Elegir dónde guardar';

  @override
  String get clear => 'Borrar registro';

  @override
  String get clearBinding => 'Borrar asignación';

  @override
  String get clearRecentConnections =>
      '¿Borrar el historial de conexiones recientes?';

  @override
  String get clientUpdateRequired => 'Actualiza el cliente';

  @override
  String get clipboard => 'Portapapeles';

  @override
  String get clipboardFileDirection =>
      'Sentido de transferencia de archivos del portapapeles';

  @override
  String get clipboardLimitMib => 'Tamaño máximo del portapapeles (MiB)';

  @override
  String clipboardReadyToPaste(Object name) {
    return 'Archivo listo para pegar: $name';
  }

  @override
  String get clipboardSizeLimit => 'Tamaño máximo del portapapeles';

  @override
  String get clipboardSync => 'Estado de sincronización del portapapeles';

  @override
  String get clipboardSyncCanceled =>
      'Sincronización del portapapeles cancelada';

  @override
  String get clipboardSyncDenied =>
      'El dispositivo remoto no permite sincronizar el portapapeles.';

  @override
  String get clipboardSyncDisabled => 'Portapapeles desactivado';

  @override
  String get clipboardSyncEnabled => 'Sincronización del portapapeles activada';

  @override
  String get clipboardSyncFailed => 'Error al sincronizar el portapapeles';

  @override
  String get clipboardSyncHint =>
      'El texto, las imágenes y otros contenidos que no sean archivos no se podrán pegar si superan el límite.';

  @override
  String get clipboardSyncPaused => 'Sincronización del portapapeles en pausa';

  @override
  String get clipboardSyncPending =>
      'Activada aquí, pendiente de confirmación remota';

  @override
  String clipboardSyncStatusLabel(Object prefix) {
    return '${prefix}Mostrar estado de sincronización del portapapeles';
  }

  @override
  String get clipboardSyncedFromHost =>
      'Portapapeles sincronizado desde el dispositivo remoto';

  @override
  String get clipboardSyncedToHost =>
      'Portapapeles sincronizado con el dispositivo remoto';

  @override
  String get clipboardTooLargeToPaste =>
      'El contenido del portapapeles es demasiado grande para pegarlo.';

  @override
  String get clipboardTransferFailed => 'Portapapeles sin sincronizar';

  @override
  String get closeAndDisconnect => 'Cerrar y desconectar';

  @override
  String get closeRemoteWindowPrompt =>
      'Al cerrar la ventana se interrumpirá esta conexión remota.';

  @override
  String get closeTheFileTransferWindowAndTryAgain =>
      'No se puede abrir la ventana de transferencia de archivos. Ciérrala y vuelve a intentarlo.';

  @override
  String get closeTheRemoteWindow => '¿Cerrar la ventana de control remoto?';

  @override
  String get cloudRelayConnectionTimedOut =>
      'Tiempo agotado al conectar con el servidor de retransmisión en la nube';

  @override
  String get cloudRelayOnly => 'Usar solo retransmisión en la nube';

  @override
  String get code => 'Código de verificación:';

  @override
  String get codeConfirmation => 'Código y confirmación en este dispositivo';

  @override
  String get commandKeyMapping => 'Asignación de la tecla Comando';

  @override
  String get compact => 'Básico';

  @override
  String get completeYourAccountSecuritySetup =>
      'Completa los datos de seguridad de tu cuenta';

  @override
  String get confirm => 'Confirmar y añadir';

  @override
  String get confirmBeforeClosingARemoteWindow =>
      'Pedir confirmación antes de cerrar la ventana de control remoto';

  @override
  String get confirmPassword => 'Confirmar contraseña';

  @override
  String get confirmPasswordLabel => 'Confirmar contraseña de la cuenta';

  @override
  String get confirmRecoveryEmail => 'Confirmar correo de recuperación';

  @override
  String get confirmSignInOnYourPhone =>
      'Confirma el inicio de sesión en el móvil.';

  @override
  String get confirmUpload => 'Confirmar y subir';

  @override
  String get confirmationTimedOut => 'Tiempo de confirmación agotado.';

  @override
  String get connect => 'Conectar';

  @override
  String get connectADeviceToAddAMapping =>
      'Conéctate al dispositivo para añadir reglas de asignación de puertos.';

  @override
  String get connectAsDisplay => 'Conectar como pantalla extendida';

  @override
  String get connectDevice => 'Iniciar asistencia';

  @override
  String get connectToADeviceToEnableMappings =>
      'Conéctate al dispositivo antes de activar la asignación.';

  @override
  String get connected => 'Conectado';

  @override
  String connectedCount(Object count) {
    return 'Pantallas conectadas: $count';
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
      'Conectando al servidor de retransmisión en la nube';

  @override
  String connectionException(Object error) {
    return 'Problema de conexión: $error';
  }

  @override
  String get connectionFailed => 'Error de conexión';

  @override
  String get connectionLost => 'Conexión interrumpida';

  @override
  String get connectionPromptsOff =>
      'Ventana de confirmación de acceso desactivada';

  @override
  String get connectionPromptsOn =>
      'Ventana de confirmación de acceso activada';

  @override
  String connectionRejectedReason(Object reason) {
    return 'Conexión rechazada - $reason';
  }

  @override
  String get ipv6Direct => 'Conexión directa por IPv6';

  @override
  String get ipv6DirectHint =>
      'Para usar IPv6 en nuevas conexiones directas, actívalo en ambos dispositivos. Por defecto se usa P2P por IPv4. En la red local siempre se usa IPv4.';

  @override
  String get conservativeNatPunch => 'Modo conservador de perforación de NAT';

  @override
  String get constantFrameRateHint =>
      'Mantiene los FPS seleccionados aunque la imagen esté fija.';

  @override
  String get contactingTheHost => 'Contactando con el equipo de destino';

  @override
  String get continueLabel => 'Siguiente';

  @override
  String get controlling => 'Controlando';

  @override
  String get controlCenter => 'Centro de control';

  @override
  String get controlPartnerDevice => 'Controlar otro dispositivo a distancia';

  @override
  String get controlThisDevice => 'Controlar este equipo a distancia';

  @override
  String get controller => 'Elegir controlador de juego';

  @override
  String controllerAndHost(Object controller, Object host) {
    return '$controller controla $host a distancia';
  }

  @override
  String get controllerBehavior => 'Comportamiento del mando';

  @override
  String get controllerHostOnly => 'Solo de controlador → controlado';

  @override
  String get copied => 'Copiado ✓';

  @override
  String get copyAndPasteBothWays => 'Copiar y pegar en ambos sentidos';

  @override
  String get copyClose => 'Copiar y cerrar';

  @override
  String get copyDeviceId => 'Copiar código de identificación';

  @override
  String get copySetupKey => 'Copiar clave de configuración';

  @override
  String get copyShare => 'Copiar y compartir';

  @override
  String get couldNotChangeThisMacosSetting =>
      'No se puede cambiar este ajuste de macOS.';

  @override
  String get couldNotCheckForUpdates => 'No se pueden buscar actualizaciones.';

  @override
  String get couldNotConnectToCloudRelay =>
      'Error al conectar con el servidor de retransmisión en la nube';

  @override
  String get couldNotConnectToTheRemoteDevice =>
      'No se puede establecer una conexión de control remoto.';

  @override
  String get couldNotGenerateQrCode => 'No se puede generar el código QR.';

  @override
  String get couldNotGetTheTwoStepVerificationKey =>
      'No se puede obtener la clave de verificación en dos pasos.';

  @override
  String get couldNotLoadHistory => 'No se pueden obtener los registros.';

  @override
  String get couldNotLoadTheNativeEngine =>
      'No se puede cargar el componente de control remoto. Vuelve a abrir Osmium e inténtalo de nuevo.';

  @override
  String get couldNotOpenBrowser => 'No se puede abrir el navegador.';

  @override
  String get couldNotOpenFileTransfer =>
      'No se puede abrir la ventana de transferencia de archivos.';

  @override
  String get couldNotOpenSessionWindow =>
      'No se puede abrir la ventana de control remoto.';

  @override
  String get couldNotOpenSystemSettings =>
      'No se pueden abrir los ajustes del sistema.';

  @override
  String get couldNotOpenTheFolderPicker =>
      'No se puede abrir la ventana de selección de carpeta.';

  @override
  String get couldNotOpenTheLink => 'No se puede abrir el enlace.';

  @override
  String get couldNotReadAppVersion =>
      'No se puede leer la versión del programa.';

  @override
  String get couldNotReadHostPermissionsTryAgain =>
      'No se pueden consultar los permisos de control remoto. Vuelve a intentarlo.';

  @override
  String get couldNotReadImage => 'No se puede leer la imagen.';

  @override
  String get couldNotReadImageChooseADifferentImage =>
      'No se puede leer la imagen seleccionada. Elige otra y vuelve a intentarlo.';

  @override
  String get couldNotSignOutThisDevice =>
      'Error al cerrar la sesión del dispositivo';

  @override
  String get couldNotStartLinking => 'No se puede iniciar la vinculación.';

  @override
  String get couldNotStartTheExtendedDisplayStream =>
      'El equipo remoto no ha podido iniciar la transmisión de la pantalla extendida.';

  @override
  String get couldnTCreateTheLoginKey =>
      'Error al crear la clave de inicio de sesión';

  @override
  String get couldnTFindTheAccount => 'Error al buscar la cuenta';

  @override
  String get couldnTGetTheLoginKey =>
      'Error al obtener la clave de inicio de sesión';

  @override
  String get couldnTLoadLinkedPlatformAccounts =>
      'Error al obtener los datos de las cuentas externas vinculadas';

  @override
  String get couldnTLoadQuickLaunchApps =>
      'Error al obtener la lista de inicio rápido';

  @override
  String get couldnTLoadTheAccount => 'Error al obtener los datos de la cuenta';

  @override
  String get couldnTLoadTheDeviceList =>
      'Error al obtener la lista de dispositivos';

  @override
  String get couldnTRemoveTheLoginKey =>
      'Error al eliminar la clave de inicio de sesión';

  @override
  String get couldnTRemoveTheRecoveryEmail =>
      'Error al eliminar el correo de recuperación';

  @override
  String get couldnTSend => 'Error de envío';

  @override
  String get couldnTSendTheCode => 'Error al enviar el código de verificación';

  @override
  String get couldnTSetThePassword => 'Error al crear la contraseña';

  @override
  String get couldnTStartLinkingPleaseTryAgain =>
      'Error al iniciar la vinculación. Vuelve a intentarlo.';

  @override
  String get couldnTStartTheSignInPleaseTryAgain =>
      'Error al iniciar sesión. Vuelve a intentarlo.';

  @override
  String get couldnTUnlinkPleaseTryAgain =>
      'Error al desvincular. Vuelve a intentarlo.';

  @override
  String get couldnTUpdateTheEmail => 'Error al actualizar el correo';

  @override
  String get couldnTUpdateTheProfile => 'Error al actualizar el perfil';

  @override
  String get couldnTUpdateTheRecoveryEmail =>
      'Error al actualizar el correo de recuperación';

  @override
  String get create => 'Crear';

  @override
  String get createAccount => 'Crear cuenta';

  @override
  String get cropAvatar => 'Recortar foto de perfil';

  @override
  String get cropAvatarReset => 'Restablecer';

  @override
  String get cropAvatarRotate => 'Girar';

  @override
  String get currentEmail => 'Correo actual';

  @override
  String get custom => 'Personalizado';

  @override
  String get customFrameRate => 'FPS personalizados';

  @override
  String get customResolution => 'Resolución personalizada';

  @override
  String customResolutionLabel(Object width, Object height) {
    return 'Personalizada - $width×$height';
  }

  @override
  String get dPadDown => 'Cruceta ↓';

  @override
  String get dPadLeft => 'Cruceta ←';

  @override
  String get dPadRight => 'Cruceta →';

  @override
  String get dPadUp => 'Cruceta ↑';

  @override
  String get dailySessionLimit =>
      'Por el número de sesiones remotas de hoy, debes confirmar que eres una persona antes de continuar.';

  @override
  String get dark => 'Oscuro';

  @override
  String defaultServerName(Object server) {
    return 'Servidor oficial predeterminado ($server)';
  }

  @override
  String get deleteAccount => 'Eliminar cuenta';

  @override
  String deleteItemPrompt(Object name) {
    return '¿Eliminar «$name»?';
  }

  @override
  String get deny => 'Rechazar';

  @override
  String get destinationExistsOrFolderChanged =>
      'El archivo de destino ya existe o la carpeta ha cambiado.';

  @override
  String get destinationFolderChanged => 'La carpeta de destino ha cambiado.';

  @override
  String get detailsMode => 'Detallado';

  @override
  String get detectedNetworkAdapter => 'Adaptador de red físico detectado';

  @override
  String get device => 'Dispositivos';

  @override
  String get deviceAnnotationsSaveFailed =>
      'Error al guardar. Vuelve a intentarlo más tarde.';

  @override
  String get deviceConfirmationTimedOut =>
      'Tiempo agotado al esperar la confirmación del dispositivo de destino';

  @override
  String get deviceDisplayName => 'Nombre visible de este dispositivo';

  @override
  String deviceFingerprint(Object fingerprint) {
    return 'Huella del dispositivo: $fingerprint';
  }

  @override
  String get deviceId => 'ID de este dispositivo';

  @override
  String get deviceIdConflictPleaseTryAgain =>
      'Conflicto de ID de dispositivo. Vuelve a intentarlo.';

  @override
  String get deviceNameUpdated => 'Nombre del dispositivo actualizado';

  @override
  String get deviceNote => 'Nota del dispositivo';

  @override
  String get deviceOperationFailed =>
      'Operación incompleta. Comprueba la red y el estado del ordenador de destino y vuelve a intentarlo.';

  @override
  String get deviceRemoved => 'Dispositivo eliminado';

  @override
  String get deviceSignedOut => 'Sesión cerrada en el dispositivo';

  @override
  String get deviceStatusChangedRefreshAndTryAgain =>
      'El estado del dispositivo ha cambiado. Actualiza y vuelve a intentarlo.';

  @override
  String get deviceTagBlue => 'Azul';

  @override
  String get deviceTagColor => 'Color de la etiqueta';

  @override
  String get deviceTagGreen => 'Verde';

  @override
  String get deviceTagNone => 'Color predeterminado';

  @override
  String get deviceTagOrange => 'Naranja';

  @override
  String get deviceTagPurple => 'Morado';

  @override
  String get deviceTagRed => 'Rojo';

  @override
  String get deviceUnavailable => 'Dispositivo no disponible';

  @override
  String get devices => 'Gestión de dispositivos';

  @override
  String directAndRelayFailed(Object directError, Object relayError) {
    return 'Error de conexión ($directError, $relayError)';
  }

  @override
  String directConnectionRetry(Object attempt, Object total) {
    return 'Reintentando conexión directa ($attempt de $total)...';
  }

  @override
  String get directP2PConnectionFailed =>
      'Error al intentar la conexión directa o P2P';

  @override
  String get directVideoUdpPacketSize =>
      'Tamaño de los paquetes UDP de vídeo en conexión directa';

  @override
  String get directoryListingExpired =>
      'La carpeta remota ha cambiado o la lista está desactualizada. Actualízala.';

  @override
  String get disablePrivacyScreen => 'Desactivar pantalla de privacidad';

  @override
  String get disabled => 'Desactivada';

  @override
  String get disconnect => 'Desconectar';

  @override
  String get disconnectAndBlockHint =>
      'Se cerrará esta sesión remota y la otra cuenta no podrá controlar los dispositivos de tu cuenta.';

  @override
  String get disconnectDisplay => 'Desconectar pantalla extendida';

  @override
  String get disconnectLabel => 'Desconectar sesión remota';

  @override
  String get disconnectRemoteControl => 'Desconectar control remoto';

  @override
  String get displayAlreadyConnected =>
      'Este dispositivo ya está conectado como pantalla extendida.';

  @override
  String displayAlreadyConnectedLabel(Object device) {
    return '«$device» está conectado como pantalla extendida.';
  }

  @override
  String get displayDeviceBusy =>
      'El dispositivo de destino está ocupado y no se puede usar como pantalla extendida.';

  @override
  String get displayInvitationDeclined =>
      'El otro dispositivo ha rechazado la conexión como pantalla extendida.';

  @override
  String displayInviteAccepted(Object device) {
    return '«$device» ha aceptado. Configurando pantalla extendida…';
  }

  @override
  String displayInviteFailed(Object error) {
    return 'Error al enviar la invitación: $error';
  }

  @override
  String displayInviteSent(Object device) {
    return 'Invitación de pantalla extendida enviada a «$device». Confírmala en el dispositivo de destino…';
  }

  @override
  String get displayMenu => 'Monitor';

  @override
  String get displayName => 'Nombre visible';

  @override
  String get displayNameChangeCooldown =>
      'Acabas de cambiar el nombre. Vuelve a intentarlo más tarde.';

  @override
  String displayNameRetry(Object remaining) {
    return 'Espera $remaining antes de volver a cambiar el nombre.';
  }

  @override
  String get displaySettings => 'Ajustes de pantalla del sistema';

  @override
  String get download => 'Descargar';

  @override
  String get downloadComplete => 'Descarga completada';

  @override
  String get downloadIncompleteOrFileAlreadyExists =>
      'Descarga incompleta o archivo de destino ya existente';

  @override
  String get dragToRepositionScrollOrSlideToZoom =>
      'Arrastra para ajustar la posición. Usa la rueda del ratón o el control deslizante para ampliar o reducir.';

  @override
  String get drives => 'Lista de unidades';

  @override
  String get duplicateFilename => 'Nombre de archivo repetido';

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
  String get editDeviceAnnotations => 'Notas y etiquetas de color';

  @override
  String get editMapping => 'Editar asignación de puertos';

  @override
  String get editMappingText => 'Editar texto de asignación';

  @override
  String get editText => 'Editar texto';

  @override
  String get email => 'Correo';

  @override
  String get emailAddress => 'Correo electrónico';

  @override
  String get emailAddressDoesNotMatch =>
      'Las direcciones de correo no coinciden.';

  @override
  String emailChangeCooldown(Object remaining) {
    return 'Solo puedes cambiar el correo una vez cada 24 horas. Vuelve a intentarlo dentro de $remaining.';
  }

  @override
  String get emailChangeLimit =>
      'Solo puedes cambiar el correo una vez cada 24 horas. Vuelve a intentarlo más tarde.';

  @override
  String get emailNotLinked => 'Sin correo vinculado';

  @override
  String get emailVerificationCode => 'Código de verificación por correo';

  @override
  String get emailCodeSpamHint =>
      'Si has solicitado el código y no has recibido el mensaje, revisa la carpeta de correo no deseado.';

  @override
  String get enable2Fa => 'Activar 2FA';

  @override
  String get enableClipboardFilePastingByDefault =>
      'Activar por defecto el pegado de archivos del portapapeles';

  @override
  String get enableFixedSecurityCode => 'Activar código de seguridad fijo';

  @override
  String enableGamepadMapping(Object mapping) {
    return 'Activar asignación $mapping';
  }

  @override
  String get enableInput => 'Activar entrada';

  @override
  String get enableMicrophoneMayPlayOnHost =>
      'Activar micrófono (puede oírse en el dispositivo remoto)';

  @override
  String get enablePrivacyScreen => 'Activar pantalla de privacidad';

  @override
  String get enableSharedClipboardByDefault =>
      'Compartir el portapapeles por defecto';

  @override
  String get enableTargetFileTransfer =>
      'Activa la transferencia independiente de archivos en el dispositivo de destino. Si ya está activada, comprueba que el dispositivo y el servidor permitan transferir archivos con el control remoto desactivado.';

  @override
  String get enableWindowsFileTransfer =>
      'La transferencia independiente de archivos está desactivada. En el dispositivo Windows de destino, actívala en «Ajustes → Transferencia independiente de archivos».';

  @override
  String get encoderMode => 'Modo de codificación';

  @override
  String get encodingScaleHint =>
      'Solo limita la resolución del vídeo codificado. Si se supera, la imagen se reduce proporcionalmente sin cambiar la resolución física del monitor.';

  @override
  String get encodingSizeHint =>
      'Limita la resolución del vídeo codificado. Si se supera, la imagen se reduce proporcionalmente sin cambiar la resolución del monitor remoto.';

  @override
  String get encryptedTransport => 'Transmisión cifrada';

  @override
  String get encryptionScopeHint =>
      'Si el servidor exige cifrado, la conexión seguirá cifrada aunque desactives esta opción.';

  @override
  String get engineIsnTReady => 'Motor no disponible todavía';

  @override
  String get enter065535 => 'Introduce un valor entre 0 y 65535';

  @override
  String get enter6DigitCode => 'Introduce el código de 6 dígitos.';

  @override
  String get enterAFolderOrApplicationPathExeApp =>
      'Introduce la ruta de una carpeta o aplicación (.exe, .app)';

  @override
  String get enterANameAValidHostAndPorts =>
      'Introduce un nombre, una dirección de destino válida y puertos del 1 al 65535.';

  @override
  String get enterAValidEmailAddress =>
      'Introduce una dirección de correo válida.';

  @override
  String get enterAnAbsoluteLocalFolderPath =>
      'Introduce la ruta absoluta de la carpeta local.';

  @override
  String get enterAnotherDeviceS9DigitId =>
      'Introduce el ID de 9 dígitos de otro dispositivo.';

  @override
  String get enterAtLeast8Characters =>
      'Introduce una contraseña de al menos 8 caracteres';

  @override
  String get enterDeviceId => 'Introduce el ID del dispositivo';

  @override
  String get enterEmailAddress => 'Introduce tu dirección de correo';

  @override
  String enterFpsRange(Object min, Object max) {
    return 'Introduce entre $min y $max FPS';
  }

  @override
  String get enterLoginKeyStartingWithOsmk =>
      'Introduce la clave que empieza por osmk_';

  @override
  String get enterPassword => 'Introduce la contraseña.';

  @override
  String enterRangeFromOne(Object max) {
    return 'Introduce un valor entre 1 y $max';
  }

  @override
  String get enterRecoveryEmail => 'Introduce el correo de recuperación.';

  @override
  String get enterText => 'Escribir texto';

  @override
  String get enterTextLabel => 'Escribe el texto…';

  @override
  String get enterThe6DigitEmailCode =>
      'Introduce el código de 6 dígitos del correo.';

  @override
  String get enterTheCodeFromYourAuthenticator =>
      'Introduce el código de la aplicación de autenticación.';

  @override
  String get enterYourLoginKey => 'Introduce la clave de inicio de sesión.';

  @override
  String get escReleasesTheMouse => 'Esc para liberar el ratón';

  @override
  String get establishingADirectConnection => 'Estableciendo conexión directa';

  @override
  String get exitFullscreen => 'Salir de pantalla completa';

  @override
  String get exitPrivacyModeShortcut =>
      'Pulsa ⌃⌥⇧P en este equipo para salir de la pantalla de privacidad y desconectar.';

  @override
  String get extendThisScreen => 'Usar como pantalla extendida de este equipo';

  @override
  String get extendedDisplay => 'Pantalla extendida';

  @override
  String get extendedDisplayChange => 'Cambiar';

  @override
  String get extendedDisplaySameAccount =>
      'La pantalla extendida inalámbrica solo está disponible para dispositivos de la misma cuenta.';

  @override
  String get externalQr => ' - Escanear con otra aplicación';

  @override
  String get failedToInitializeTheTransport =>
      'Error al iniciar la transmisión por red';

  @override
  String get failedToInitializeTheVideoCanvas =>
      'No se puede mostrar la pantalla remota. Vuelve a conectarte.';

  @override
  String get failedToStartTheDecoder =>
      'Error al iniciar la sesión de descodificación';

  @override
  String get fileAccess => 'Acceso a archivos';

  @override
  String get fileAccessRevoked =>
      'Permiso de transferencia de archivos revocado';

  @override
  String get fileAlreadyExistsChooseAnotherLocalFolder =>
      'Ya hay un archivo con ese nombre en este equipo. Elige otra carpeta.';

  @override
  String get fileChangedBeforeTransfer =>
      'El archivo cambió antes de la transferencia.';

  @override
  String get fileChannelConnected => 'Canal de archivos conectado';

  @override
  String get fileChannelDisconnected => 'Canal de archivos desconectado';

  @override
  String get fileDirectConnectionFailed =>
      'No se puede establecer una conexión P2P directa. La transferencia de archivos solo funciona por P2P.';

  @override
  String get fileOperationTimedOut =>
      'Tiempo agotado en la operación de archivo';

  @override
  String get fileProviderSettingsHint =>
      'Activa el proveedor de archivos de Osmium en «Ítems de inicio y extensiones» para ver el progreso de las transferencias en el Finder.';

  @override
  String get fileReadyToPaste => 'Archivos listos para pegar';

  @override
  String get fileSaveConflict =>
      'No se puede guardar el archivo. El destino ya existe o el disco no está disponible.';

  @override
  String get fileTooLarge => 'Archivo demasiado grande';

  @override
  String get fileTransfer => 'Transferencia de archivos';

  @override
  String get fileTransferComplete => 'Transferencia de archivos completada';

  @override
  String get fileTransferDisconnected =>
      'Conexión de transferencia de archivos interrumpida';

  @override
  String get fileTransferFailed => 'Error en la transferencia de archivos';

  @override
  String fileTransferTitle(Object device) {
    return 'Transferencia de archivos - $device';
  }

  @override
  String get fixedCodeLengthHint =>
      'El código de seguridad fijo debe tener al menos 4 caracteres.';

  @override
  String get fixedFrameRate => 'Transmitir con FPS constantes';

  @override
  String get fixedSecurityCode => 'Usar código de seguridad fijo';

  @override
  String get fixedSecurityCodeLabel => 'Código de seguridad fijo';

  @override
  String get folderPath => 'Ruta de la carpeta';

  @override
  String get folderUnavailable => 'Carpeta no disponible';

  @override
  String get frameRateLimit => 'Límite de FPS';

  @override
  String get fullControl => 'Control con teclado y ratón';

  @override
  String get fullscreen => 'Pantalla completa';

  @override
  String get fullscreenLabel => 'Vista a pantalla completa';

  @override
  String gamepadBindingAssigned(Object button, Object target) {
    return '[$button] asignado a $target';
  }

  @override
  String gamepadBindingCleared(Object button) {
    return 'Asignación de [$button] eliminada';
  }

  @override
  String gamepadListening(Object button) {
    return 'Esperando [$button] - Pulsa un botón o mueve una palanca del mando físico...';
  }

  @override
  String get gamepadMapper => 'Asignación de mandos';

  @override
  String get gamepadTestHint =>
      'Pulsa un botón o una palanca en la imagen del mando para personalizar su asignación.';

  @override
  String get general => 'General';

  @override
  String get generate => 'Generar al azar';

  @override
  String get generatedMapping => 'Vista previa de la asignación';

  @override
  String get grantAccess => 'Autorizar';

  @override
  String get grantFileAccess => 'Autorizar acceso a archivos';

  @override
  String get grantMicrophoneAccess => 'Permite el acceso al micrófono.';

  @override
  String get granted => 'Autorizado';

  @override
  String get guide => 'Guide - Inicio';

  @override
  String get hardwareEncoderUnavailable =>
      'La codificación por hardware no está disponible en el dispositivo remoto. Usa la codificación automática o comprueba el controlador de la tarjeta gráfica.';

  @override
  String get hardwareEncoding => 'Codificación por hardware';

  @override
  String get hdrStreaming => 'Transmisión HDR';

  @override
  String get hdrStreamingHint =>
      'Si el dispositivo remoto tiene activado el HDR, usa la transmisión PQ de 10 bits y la asignación automática de tonos.';

  @override
  String get hideCode => 'Ocultar código de verificación';

  @override
  String get hidePerformanceStats => 'Ocultar estadísticas de rendimiento';

  @override
  String get holdStartForGamepadMouse =>
      'Mantener pulsado Start para usar el mando como ratón';

  @override
  String hostCodecUnsupported(Object codec) {
    return 'El dispositivo remoto no admite el modo de codificación $codec actual.';
  }

  @override
  String get hostControllerOnly => 'Solo de controlado → controlador';

  @override
  String get hostDirectVideoUdpPacketSize =>
      'Tamaño de paquete UDP de vídeo en conexión directa del dispositivo remoto';

  @override
  String hostEncoderInitFailed(Object codec) {
    return 'Error al iniciar el codificador de vídeo $codec del dispositivo remoto';
  }

  @override
  String get hostEncoderStopped =>
      'El codificador de vídeo remoto ha dejado de responder y la conexión se ha cerrado. Vuelve a conectarte.';

  @override
  String hostEncoderUnavailable(Object codec) {
    return 'El dispositivo remoto no admite la codificación $codec por hardware o no puede iniciarla. Cambia de formato o usa la codificación automática.';
  }

  @override
  String get hostEncryptionMismatch =>
      'Los ajustes de cifrado no coinciden. Activa o desactiva el cifrado de la transmisión en ambos dispositivos.';

  @override
  String get hostEndedTheSession =>
      'El dispositivo remoto ha cerrado la conexión.';

  @override
  String get hostEngineUnavailable =>
      'Motor de control remoto entrante no disponible.';

  @override
  String get hostPermissionsExpired =>
      'Los permisos de control remoto ya no son válidos. Pulsa «Autorizar conexión remota».';

  @override
  String get hostScreenCaptureInitializationFailed =>
      'Error al iniciar la captura de pantalla en el dispositivo remoto';

  @override
  String get hostTimedOut => 'Tiempo de respuesta del equipo remoto agotado';

  @override
  String get hostTransferPermissionHint =>
      'El dispositivo de destino no tiene activada la transferencia independiente de archivos. Comprueba los permisos en sus ajustes.';

  @override
  String get hostVideoEncoderInitializationFailed =>
      'Error al iniciar el codificador de vídeo del dispositivo remoto';

  @override
  String get hostVirtualAudioDriverIsUnavailable =>
      'No se puede activar porque el controlador de audio virtual remoto no está listo.';

  @override
  String get hostingRequiresMacos123OrLater =>
      'Para controlar este Mac a distancia se necesita macOS 12.3 o posterior.';

  @override
  String get imagesMustBe20MbOrSmaller =>
      'La imagen no puede superar los 20 MB.';

  @override
  String get inProgress => 'En curso';

  @override
  String get inReview => 'En revisión';

  @override
  String get inUse => 'Bajo control remoto';

  @override
  String get incoming => 'Controlado';

  @override
  String get incomingConnectionAlerts =>
      'Aviso de conexión de control remoto entrante';

  @override
  String incomingConnectionPrompt(
    Object device,
    Object deviceId,
    Object action,
    Object ip,
  ) {
    return 'El dispositivo «$device» - $deviceId solicita $action.\nIP de origen: $ip\n\n¿Permites la conexión?';
  }

  @override
  String get incomingRemoteControlRequest => 'Solicitud de control remoto';

  @override
  String get incompatibleRemoteVersions =>
      'Las versiones de Osmium de los dos dispositivos son incompatibles. Actualiza Osmium en ambos y vuelve a intentarlo.';

  @override
  String get incorrect2FaCodePleaseTryAgain =>
      'Código de un solo uso incorrecto. Vuelve a intentarlo.';

  @override
  String get incorrectAccessCode =>
      'Código de control remoto incorrecto. La otra persona ha denegado el acceso.';

  @override
  String get incorrectCode => 'Código de verificación incorrecto';

  @override
  String get incorrectEmailOrPassword => 'Correo o contraseña incorrectos.';

  @override
  String get inputControlNotAllowed =>
      'El dispositivo de destino aún no permite el control con teclado y ratón.';

  @override
  String get interfaceLanguage => 'Idioma de la interfaz';

  @override
  String get invalidAccessCode => 'Código de acceso no válido';

  @override
  String get invalidAuthorizationSession => 'Sesión de autorización no válida';

  @override
  String get invalidDeviceId =>
      'Código de identificación del dispositivo de destino no válido';

  @override
  String get invalidOrRevokedLoginKey =>
      'La clave de inicio de sesión no es válida o se ha eliminado.';

  @override
  String get invalidQrSession => 'Sesión de escaneo no válida';

  @override
  String get invalidResumeRequest => 'Solicitud de reanudación no válida';

  @override
  String get invalidServerAddress =>
      'Introduce una dirección de servidor válida o deja el campo vacío para usar el servidor oficial predeterminado.';

  @override
  String get invalidSessionOrAccessDenied =>
      'Sesión no válida o sin permiso para controlar este dispositivo.';

  @override
  String get invalidSignInQrCode =>
      'El código QR de inicio de sesión no existe o ya no es válido.';

  @override
  String invertedAxis(Object axis) {
    return '$axis (sentido inverso)';
  }

  @override
  String get inviting => 'Enviando invitación…';

  @override
  String itemCount(Object count) {
    return '$count elementos';
  }

  @override
  String get keyGenerationFailed => 'Error al generar la clave';

  @override
  String get keyNegotiationFailed => 'Error en la negociación de claves';

  @override
  String get keyboardAndMouse => 'Control con teclado y ratón';

  @override
  String get keyboardMousePermissionHint =>
      'Permite controlar tanto el teclado como el ratón en la ventana del sistema.';

  @override
  String get lanAddress => 'Dirección IPv4 local del ordenador';

  @override
  String get lanAllow => 'Los códigos coinciden, permitir vinculación';

  @override
  String get lanAllowControl =>
      'Permitir que los dispositivos de la red local controlen este equipo';

  @override
  String get lanAuthorized => 'Dispositivos de control autorizados';

  @override
  String get lanBusy => 'Dispositivo ocupado. Vuelve a intentarlo más tarde.';

  @override
  String get lanPairingRateLimited =>
      'Demasiadas solicitudes de vinculación. Vuelve a intentarlo más tarde.';

  @override
  String get lanInvalidPairingCode =>
      'El código QR de vinculación ya no es válido. Escanea el que aparece ahora en el ordenador.';

  @override
  String get lanConnected => 'Conectado a la red local';

  @override
  String get lanConnecting => 'Estableciendo conexión directa por la red local';

  @override
  String get lanControlHint =>
      'Al activar esta opción, los dispositivos cercanos podrán solicitar vincularse. Solo se conectarán cuando verifiques el código y lo permitas.';

  @override
  String get lanDenied => 'Vinculación o conexión cancelada.';

  @override
  String get lanDirectHint => 'No detectado. Prueba la conexión directa.';

  @override
  String get lanDisconnected => 'Conexión por red local interrumpida';

  @override
  String get lanEnableHostFirst =>
      'Activa el control remoto en este equipo y concede los permisos del sistema.';

  @override
  String get lanForgetHint =>
      'Tendrás que volver a vincular los dispositivos para la próxima conexión.';

  @override
  String get lanFull =>
      'Lista de dispositivos vinculados llena. Elimina los que ya no uses.';

  @override
  String get lanHostOnly => 'Permitir solo el control de este equipo';

  @override
  String get lanShowPairingQr => 'Vincular con el móvil mediante código QR';

  @override
  String get lanHidePairingQr => 'Ocultar código QR';

  @override
  String get lanPairingQrHint =>
      'Abre el escáner de Osmium en un móvil de la misma red local. Escanear el código autoriza la vinculación. Muéstralo solo a dispositivos de confianza. Se renueva cada minuto y deja de ser válido al usarlo u ocultarlo.';

  @override
  String get lanPairingQrNoNetwork =>
      'No se ha encontrado una dirección IPv4 local válida. Conéctate a la red local.';

  @override
  String get lanIdentityMismatch =>
      'El certificado del dispositivo no coincide. Verifica la identidad del otro dispositivo.';

  @override
  String get lanIncoming => 'Solicitud de vinculación por red local';

  @override
  String get lanIncomingHint =>
      'Una vez vinculado, este dispositivo podrá acceder al equipo por la red local. Permítelo solo si el dispositivo de control muestra el mismo código.';

  @override
  String get lanInvalidAddress =>
      'Usa una dirección IPv4 de la misma red local y un puerto entre 1024 y 65535.';

  @override
  String get lanMedia =>
      'No se puede establecer una transmisión cifrada por la red local.';

  @override
  String get lanNearbyAndPaired => 'Ordenadores cercanos y vinculados';

  @override
  String get lanNoPeers =>
      'No se han encontrado ordenadores. Activa el control por red local en el otro ordenador o introduce su dirección local manualmente.';

  @override
  String get lanNotPaired => 'Sin vincular';

  @override
  String get lanPair => 'Vincular';

  @override
  String get lanPairClosed =>
      'Permite vincular nuevos dispositivos en el ordenador remoto con la versión anterior o actualiza el cliente.';

  @override
  String get lanPort => 'Puerto';

  @override
  String get lanProbe => 'Detectar';

  @override
  String get lanReject => 'Desvincular';

  @override
  String get lanRevoke => 'Revocar autorización';

  @override
  String get lanRevoked =>
      'Dispositivo no autorizado. Elimina la vinculación anterior y vuelve a vincularlo.';

  @override
  String get lanSaved => 'Vinculado';

  @override
  String get lanScanning => 'Detectando';

  @override
  String get lanSearch => 'Volver a detectar';

  @override
  String get lanSearchFailed =>
      'Error de búsqueda. Comprueba los permisos de red local y la conexión.';

  @override
  String get lanStorage =>
      'No se pueden leer o guardar los datos de vinculación. Comprueba el almacén de claves del sistema.';

  @override
  String get lanSuccess => 'Vinculación completada';

  @override
  String get lanTimeout => 'Tiempo agotado en la solicitud de red local.';

  @override
  String get lanUnavailable =>
      'Error de conexión. Comprueba el permiso de red local y los ajustes de red local del otro dispositivo.';

  @override
  String get lanVerify =>
      'Esperando a que el ordenador confirme la vinculación';

  @override
  String get lanVerifyHint =>
      'Comprueba el código en el ordenador remoto y permite la vinculación. Cancela si los códigos no coinciden.';

  @override
  String get lanVerifying => 'Verificando dispositivo de red local';

  @override
  String get lanWaiting =>
      'Esperando a que el dispositivo vinculado vuelva a la red local…';

  @override
  String get languageName => 'Español (España)';

  @override
  String get languageSystem => 'Usar el ajuste del sistema';

  @override
  String largeFolderLimit(Object count) {
    return 'Carpeta grande. Se muestran hasta $count elementos.';
  }

  @override
  String get lastActiveTime => 'Última actividad';

  @override
  String get lastLoginIp => 'IP del último inicio de sesión';

  @override
  String get launchAtStartup => 'Iniciar automáticamente al arrancar';

  @override
  String get launchAtStartupDescription =>
      'Iniciar Osmium automáticamente al iniciar sesión en el sistema.';

  @override
  String get launchExitedEarly =>
      'El programa se cerró antes de que se abriera la ventana.';

  @override
  String get launchLocally => 'Iniciar en este equipo';

  @override
  String get launchRemoteControl => 'Iniciar y controlar a distancia';

  @override
  String get launchTargetNotFound =>
      'No hay ningún ejecutable válido en la carpeta de destino.';

  @override
  String get launchVerifying =>
      'Comprobando la conexión del dispositivo de destino, los permisos y la carpeta del programa…';

  @override
  String get launchWaitingForWindow =>
      'Verificación correcta. Iniciando el programa y esperando a que aparezca en primer plano…';

  @override
  String get launchWindowTimeout =>
      'Tiempo agotado al esperar a que la ventana pasara a primer plano. Comprueba el estado del ordenador de destino.';

  @override
  String launchingApp(Object app) {
    return 'Iniciando $app';
  }

  @override
  String get layoutExchangeMore => 'Página siguiente';

  @override
  String get layoutExchangePrevious => 'Página anterior';

  @override
  String get layoutIconRejectedBody =>
      'El icono que has enviado para la configuración de controles no se ha aprobado y los cambios no se han publicado. En el historial de publicaciones, elige un icono que cumpla las normas de la comunidad y vuelve a enviarlo.';

  @override
  String get layoutIconRejectedTitle =>
      'Icono de la configuración de controles no aprobado';

  @override
  String get layoutShareMessageTitle =>
      'Nueva configuración de controles recibida';

  @override
  String get layoutShareSender => 'Compartido por';

  @override
  String get leftBumperLb => 'LB - Botón superior izquierdo';

  @override
  String get leftStickClickL3 => 'L3 - Pulsar palanca izquierda';

  @override
  String get leftStickXAxis => 'Palanca izquierda - Eje X';

  @override
  String get leftStickYAxis => 'Palanca izquierda - Eje Y';

  @override
  String get leftTriggerLt => 'LT - Gatillo izquierdo';

  @override
  String get light => 'Claro';

  @override
  String get limitFrameRateAndBitrate => 'Limitar FPS y tasa de bits';

  @override
  String get link => 'Vincular';

  @override
  String get linkEmail => 'Vincular correo';

  @override
  String get linkEmailAndPasswordHint =>
      'Antes de continuar, vincula tu correo y crea una contraseña de inicio de sesión.';

  @override
  String get linked => 'Vinculada';

  @override
  String get linkedAccountsLoadFailed =>
      'No se puede consultar el estado de las cuentas vinculadas. Vuelve a intentarlo más tarde.';

  @override
  String get linkingIncomplete => 'Vinculación incompleta';

  @override
  String linuxDecoderResolutionLimit(Object width, Object height) {
    return 'La resolución original supera el límite de descodificación de Linux. Se ha solicitado una transmisión a $width×$height.';
  }

  @override
  String get linuxDisplayRequirements =>
      'Este escritorio no admite el control remoto. Usa X11 o un escritorio Wayland compatible con el portal de control remoto.';

  @override
  String loadMoreCount(Object count) {
    return 'Cargar más ($count elementos visibles)';
  }

  @override
  String get loadingApps => 'Cargando lista de programas…';

  @override
  String get loadingLinkedAccounts =>
      'Consultando el estado de las cuentas vinculadas…';

  @override
  String get local => 'Local';

  @override
  String localDeviceLabel(Object device) {
    return '$device (local)';
  }

  @override
  String get localListenerClosed => 'Escucha local desactivada.';

  @override
  String get localListenerFailed => 'Error de escucha local.';

  @override
  String get localNetworkDevices => 'Dispositivos de la red local';

  @override
  String get localPort => 'Puerto local';

  @override
  String get localPortListenFailed =>
      'No se puede escuchar en el puerto local. Comprueba si está en uso.';

  @override
  String get lock => 'Bloquear';

  @override
  String get lockAccount => 'Bloquear cuenta';

  @override
  String get lockAppWindowWhileControlled =>
      'Bloquear la ventana de la aplicación durante el control remoto';

  @override
  String get lockLabel => 'Bloquear pantalla';

  @override
  String get lockMouse => 'Bloquear ratón';

  @override
  String get lockOnDisconnectHint =>
      'Bloquea la pantalla local cuando acaba la transmisión de control remoto. Osmium necesita el permiso de accesibilidad.';

  @override
  String get lockScreenAfterAnIncomingStreamEnds =>
      'Bloquear pantalla al terminar la transmisión';

  @override
  String get locked => 'Bloqueada';

  @override
  String get loggedInDevices => 'Dispositivos con sesión iniciada';

  @override
  String get loginHistoryPastYear => 'Inicios de sesión del último año';

  @override
  String get loginKey => 'Clave de inicio de sesión';

  @override
  String get loginPassword => 'Contraseña de inicio de sesión';

  @override
  String get loginPasswordAlreadySet =>
      'Esta cuenta ya tiene una contraseña de inicio de sesión.';

  @override
  String get manageBlacklist => 'Gestionar bloqueos';

  @override
  String get manageKeys => 'Gestionar claves';

  @override
  String get manualOnly => 'Solo manualmente';

  @override
  String get mappingPairHint =>
      'Separa los pares «salida:entrada» con comas. No repitas las salidas.';

  @override
  String get maximumCaptureFrameRate => 'FPS máximos de captura';

  @override
  String get maximumCaptureResolution => 'Resolución máxima de captura';

  @override
  String get maximumLimitOf10LoginKeysReached =>
      'Has alcanzado el límite de 10 claves de inicio de sesión.';

  @override
  String get maximumQuickLaunchAppLimitReached100Apps =>
      'Has alcanzado el límite de 100 programas de inicio rápido.';

  @override
  String get maximumVideoBitrate => 'Tasa de bits máxima de vídeo';

  @override
  String get menuStart => 'Menu - Menú';

  @override
  String get messageCenter => 'Centro de mensajes';

  @override
  String get messageCenterDelete => 'Eliminar mensaje';

  @override
  String get messageCenterDeleteBody =>
      'El mensaje se eliminará del centro de mensajes en la nube y de todos los dispositivos con sesión iniciada. No podrás recuperarlo.';

  @override
  String get messageCenterDeleteFailed =>
      'No se ha podido eliminar el mensaje. Actualiza y vuelve a intentarlo.';

  @override
  String get messageCenterDeleteSignIn =>
      'Inicia sesión antes de eliminar mensajes.';

  @override
  String get messageCenterDeleteTitle =>
      '¿Eliminar este mensaje de forma permanente?';

  @override
  String get messageCenterEmpty => 'No hay mensajes.';

  @override
  String get messageCenterLoadFailed =>
      'Error al cargar los mensajes. Vuelve a intentarlo.';

  @override
  String get messageCenterMarkAllRead => 'Marcar todo como leído';

  @override
  String get messageCenterMore => 'Cargar más';

  @override
  String get messageNoEmail => 'Sin correo vinculado';

  @override
  String get microphone => 'Micrófono';

  @override
  String get microphonePassthrough => 'Transmisión del micrófono';

  @override
  String get min4Characters => 'Al menos 4 caracteres';

  @override
  String get missingLoginCredentials =>
      'Faltan credenciales de inicio de sesión';

  @override
  String get missingSignInCredentialsPleaseTryAgain =>
      'Faltan las credenciales de inicio de sesión. Vuelve a intentarlo.';

  @override
  String get more => 'Más';

  @override
  String get mouseInput => 'Ratón y controles';

  @override
  String get multiControllerSupport => 'Permitir varios mandos';

  @override
  String get muteHostFailed =>
      'Error al cambiar el estado de silencio del dispositivo remoto. Vuelve a intentarlo.';

  @override
  String get muteHostSpeakers => 'Silenciar altavoces del dispositivo remoto';

  @override
  String get muteHostSpeakersOnConnection =>
      'Silenciar los altavoces del dispositivo remoto al conectar';

  @override
  String get muteWhenUnfocused => 'Silenciar al perder el foco';

  @override
  String get muted => 'Sonido desactivado';

  @override
  String get mutedLabel => 'Silenciar';

  @override
  String get myDevice => 'Este dispositivo';

  @override
  String get myDevices => 'Mis dispositivos';

  @override
  String get name => 'Nombre';

  @override
  String get navigationBack => 'Anterior';

  @override
  String get network => 'Red';

  @override
  String get networkOsd => 'Panel flotante de red';

  @override
  String get networkOsdLarge => 'Grande';

  @override
  String get networkOsdMedium => 'Mediano';

  @override
  String get networkOsdSize => 'Tamaño del panel de red';

  @override
  String get networkOsdSmall => 'Pequeño';

  @override
  String osdSignalProtocol(String protocol) {
    return 'Señalización $protocol';
  }

  @override
  String osdRelayProtocol(String protocol) {
    return 'Retransmisión $protocol';
  }

  @override
  String get networkOsdTitle => 'Red';

  @override
  String osdLossPercent(Object percent) {
    return 'Pérdida: $percent %';
  }

  @override
  String get osdPositionLocked => 'Bloquear posición del panel';

  @override
  String get osdPositionReset => 'Restablecer posición del panel';

  @override
  String get performanceOverlay => 'Panel flotante de rendimiento';

  @override
  String get networkAdapterWakeEnvironment =>
      'Adaptador de red y condiciones de activación';

  @override
  String networkException(Object error) {
    return 'Error de conexión de red: $error';
  }

  @override
  String get networkInterrupted => 'Conexión de red interrumpida';

  @override
  String get networkReconnecting =>
      'Se ha perdido la conexión de red. Reconectando…';

  @override
  String get newLoginKey => 'Nueva clave de inicio de sesión';

  @override
  String get newPassword => 'Nueva contraseña';

  @override
  String get newPasswordLabel => 'Crear nueva contraseña';

  @override
  String newVersionAvailable(Object version) {
    return 'Nueva versión disponible: $version';
  }

  @override
  String get noAccountFoundForThisEmailAddress =>
      'No hay ninguna cuenta asociada a este correo.';

  @override
  String get noAppsAddedYet => 'Aún no has añadido ningún programa.';

  @override
  String get noControllerDetected => 'Ningún mando conectado';

  @override
  String get noDisplaysAvailable =>
      'No hay dispositivos disponibles como pantalla extendida.';

  @override
  String get noDownloadLinkAvailable =>
      'No hay enlaces de descarga disponibles.';

  @override
  String get noFoldersAvailable => 'No hay carpetas disponibles.';

  @override
  String get noLoginKeys => 'No hay claves de inicio de sesión.';

  @override
  String get noLoginRecordsInThePastYear =>
      'No hay inicios de sesión registrados en el último año.';

  @override
  String get noRecentConnections => 'Aún no hay conexiones en el historial.';

  @override
  String get noRecoveryEmailSet =>
      'No hay ningún correo de recuperación configurado.';

  @override
  String get noRemoteControlRecordsInThePastYear =>
      'No hay sesiones remotas registradas en el último año.';

  @override
  String get noVideoReceived =>
      'No se recibe imagen. Comprueba la red o cambia la codificación de vídeo y vuelve a intentarlo.';

  @override
  String get notConnectedToSignalingYetTryAgainShortly =>
      'No se puede conectar con el servidor en este momento. Vuelve a intentarlo más tarde.';

  @override
  String get notGranted => 'Sin autorización';

  @override
  String get notLinked => 'Sin vincular';

  @override
  String get notSet => 'Sin configurar';

  @override
  String get notSignedIn => 'No has iniciado sesión';

  @override
  String get notSignedInLabel => 'Sin sesión iniciada';

  @override
  String noteCharacterLimit(Object max) {
    return 'Máximo de $max caracteres por nota';
  }

  @override
  String get off => 'Cerrar';

  @override
  String get offLabel => 'Desactivado';

  @override
  String get offline => 'Sin conexión';

  @override
  String get onStartupAndAfterSessions =>
      'Renovar en cada inicio y al terminar cada sesión';

  @override
  String get onTheMacHostChooseAFolderUnder =>
      'El dispositivo de destino no permite la transferencia independiente de archivos. En el Mac de destino, elige una carpeta en «Captura y seguridad → Acceso a archivos» y activa la transferencia independiente de archivos.';

  @override
  String get online => 'En línea';

  @override
  String get onlyRegularFilesCanBeUploaded =>
      'Solo se pueden subir archivos normales.';

  @override
  String get open => 'Abrir';

  @override
  String get openLabel => 'Entrar';

  @override
  String get openRemoteAssist => 'Abrir asistencia remota';

  @override
  String get openSystemSettings => 'Abrir Ajustes del Sistema';

  @override
  String get openVerificationPage => 'Abrir página de verificación';

  @override
  String get operatingSystem => 'Sistema operativo';

  @override
  String get operationFailed => 'Error en la operación';

  @override
  String get option0ForAuto => '0: automático';

  @override
  String get option2FaSessionExpiredPleaseSignInAgain =>
      'Se ha agotado el tiempo de verificación en dos pasos. Vuelve a iniciar sesión.';

  @override
  String get option6DigitCode => 'Código de un solo uso';

  @override
  String get option6DigitVerificationCode => 'Código de 6 dígitos';

  @override
  String get orContinueWith => 'Otras formas de iniciar sesión';

  @override
  String get outgoing => 'Controlador';

  @override
  String get p2PDirect => 'Conexión P2P directa';

  @override
  String get parentFolder => 'Carpeta superior';

  @override
  String get partialFileExpired => 'El archivo temporal ha caducado.';

  @override
  String get partnerDeviceId => 'ID del otro dispositivo';

  @override
  String get password => 'Contraseña de la cuenta';

  @override
  String get passwordLabel => 'Verificar contraseña';

  @override
  String get passwordMatchesAccount =>
      'La contraseña debe ser distinta del nombre de usuario y del correo.';

  @override
  String get passwordMustBeBetween8And128Characters =>
      'La contraseña debe tener entre 8 y 128 caracteres.';

  @override
  String passwordResetCooldown(Object remaining) {
    return 'Solo puedes restablecer la contraseña una vez cada 24 horas. Vuelve a intentarlo dentro de $remaining.';
  }

  @override
  String get passwordResetFailed => 'Error al restablecer la contraseña';

  @override
  String get passwordResetLimit =>
      'Solo puedes restablecer la contraseña una vez cada 24 horas. Vuelve a intentarlo más tarde.';

  @override
  String get passwordResetSuccess =>
      'Contraseña restablecida. Inicia sesión con la nueva contraseña.';

  @override
  String get passwordsDoNotMatch => 'Las contraseñas no coinciden.';

  @override
  String get passwordsDoNotMatchLabel => 'Las contraseñas no coinciden.';

  @override
  String get pasteFilesInFinder => 'Pegar archivos en el Finder';

  @override
  String get peerResponseTimeout =>
      'Tiempo agotado al esperar la confirmación del dispositivo remoto';

  @override
  String get permanentlyDeleteAccount =>
      '¿Eliminar la cuenta de forma permanente?';

  @override
  String get physicalKeyboardShortcutsEnabled => 'Activada';

  @override
  String get pickExecutable =>
      'Hay varios ejecutables en esta carpeta. Elige el programa que quieres iniciar.';

  @override
  String get playHostAudio => 'Reproducir audio del dispositivo remoto';

  @override
  String get playMicrophoneAudioOnHost =>
      'Reproducir el micrófono en el dispositivo remoto';

  @override
  String get pleaseEnterAValidEmailAddress =>
      'Introduce una dirección de correo electrónico válida.';

  @override
  String get pleaseEnterAValidUsername =>
      'Introduce un nombre de usuario válido.';

  @override
  String get pleaseEnterThe6DigitAuthenticatorCode =>
      'Introduce el código de un solo uso de 6 dígitos.';

  @override
  String get pleaseLinkAnEmailAddressFirst => 'Primero vincula tu correo';

  @override
  String portAccessPrompt(Object device, Object target) {
    return 'El dispositivo «$device» solicita acceder a $target a través de este equipo.';
  }

  @override
  String get portEnabled => 'Activado';

  @override
  String get portMapping => 'Asignación de puertos';

  @override
  String get portMappingRequirements =>
      'La asignación requiere una sesión remota cifrada con control habilitado.';

  @override
  String get portMappingUnavailable =>
      'El dispositivo remoto no puede activar esta asignación de momento.';

  @override
  String get portMappingUnsupported =>
      'El otro dispositivo no admite la asignación de puertos o el canal de transmisión no está disponible.';

  @override
  String get portPending => 'Pendiente de confirmación';

  @override
  String get portRuleAlreadyExists =>
      'Ya hay una regla que usa ese puerto local en este dispositivo.';

  @override
  String get powerCommandRateLimit =>
      'Demasiadas operaciones de energía. Espera unos segundos y vuelve a intentarlo.';

  @override
  String get powerRestart => 'Reiniciar a distancia';

  @override
  String get powerTargetOffline =>
      'El ordenador de destino está sin conexión. No se puede apagar ni reiniciar.';

  @override
  String get preferredDisplay => 'Monitor preferido';

  @override
  String get preparingFileTransfer => 'Preparando transferencia de archivos…';

  @override
  String get preparingRemoteConnection => 'Preparando conexión remota…';

  @override
  String get preventSleepWhileStreaming =>
      'Evitar la suspensión durante la transmisión';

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
  String get privacyScreen => 'Pantalla de privacidad';

  @override
  String get privacyScreenWallpaper => 'Fondo de la pantalla de privacidad';

  @override
  String get probingForADirectConnection => 'Comprobando la conexión directa';

  @override
  String get profileSecurity => 'Perfil y seguridad';

  @override
  String get profileUpdated => 'Perfil actualizado';

  @override
  String get qr => ' - Escanear código QR';

  @override
  String get qrCodeExpired => 'El código QR ya no es válido.';

  @override
  String get qrCodeExpiredLabel =>
      'El código QR ha caducado. Actualízalo en el ordenador y vuelve a escanearlo.';

  @override
  String get qrCodeSignIn => 'Iniciar sesión con código QR';

  @override
  String get qrCodeSignatureCheckFailed =>
      'Error al verificar la firma del código QR';

  @override
  String get qrSignInFailedRefreshTheCode =>
      'Error al iniciar sesión con código QR. Actualiza el código.';

  @override
  String get qrSignInHint =>
      'Comprueba que el móvil o la tableta de la misma cuenta esté en línea y tenga Osmium abierto.';

  @override
  String get qrSignInLocked =>
      'Cuenta bloqueada. No se puede autorizar el inicio de sesión con código QR.';

  @override
  String get quality => 'Calidad de imagen';

  @override
  String get quickLaunch => 'Inicio rápido';

  @override
  String get quickLaunchFailed =>
      'Error de inicio. Comprueba la red y el estado del ordenador de destino y vuelve a intentarlo.';

  @override
  String get quickLaunchIsDisabledOnTheTargetComputer =>
      'El inicio rápido está desactivado en el ordenador de destino.';

  @override
  String get quickLaunchNoDevices =>
      'No hay ordenadores en línea de la misma cuenta con el inicio rápido activado. Activa «Permitir el inicio rápido de programas» arriba o en los ajustes de otro ordenador.';

  @override
  String get quickLaunchSignIn =>
      'Inicia sesión con la misma cuenta antes de usar el inicio rápido.';

  @override
  String get reEnterPassword => 'Vuelve a introducir la contraseña';

  @override
  String get received => 'Recibido';

  @override
  String receivedFilesCount(Object count) {
    return 'Archivos recibidos: $count';
  }

  @override
  String get receiverFailedToSaveFile =>
      'El dispositivo receptor no ha podido guardar el archivo.';

  @override
  String get recentConnections => 'Conexiones recientes';

  @override
  String recommendedBitrate(Object mbps) {
    return 'Se recomiendan $mbps Mbps';
  }

  @override
  String reconnectCooldown(Object seconds) {
    return 'Demasiados intentos. Espera $seconds segundos antes de volver a intentarlo.';
  }

  @override
  String get reconnectDevice => 'Volver a conectar el dispositivo';

  @override
  String get recoveryEmail => 'Correo de recuperación';

  @override
  String get recoveryEmailChangeLimit =>
      'Solo puedes cambiar el correo de recuperación una vez cada 24 horas.';

  @override
  String get recoveryEmailCode => 'Código del correo de recuperación';

  @override
  String get recoveryEmailMustDifferFromPrimaryEmail =>
      'El correo de recuperación debe ser distinto del principal.';

  @override
  String recoveryEmailRetry(Object remaining) {
    return 'Espera $remaining antes de cambiar el correo de recuperación.';
  }

  @override
  String get reduceProbeTrafficHint =>
      'Si el router suele sufrir cortes o tirones, activa esta opción para reducir las comprobaciones P2P simultáneas.';

  @override
  String get refresh => 'Actualizar';

  @override
  String get refreshCode => 'Actualizar código de verificación';

  @override
  String get refreshDevicesAfterFailure =>
      'Error en la operación. Actualiza la lista de dispositivos y vuelve a intentarlo.';

  @override
  String get refreshFolder => 'Actualizar carpeta';

  @override
  String get refreshLabel => 'Actualizar código QR';

  @override
  String get refreshRemoteFolderHint =>
      'La carpeta remota ha cambiado o la lista no es válida. Actualízala.';

  @override
  String get refreshingSignInState => 'Actualizando el estado de la sesión';

  @override
  String get registerSignIn => 'Completar registro e iniciar sesión';

  @override
  String get relay => 'Retransmisión';

  @override
  String relayQueuePosition(Object position, Object total) {
    return 'Servidor de retransmisión lleno. Puesto $position de $total en la cola.';
  }

  @override
  String get releaseMouse => 'Liberar ratón';

  @override
  String get rememberRemoteAccessPermission =>
      'Recordar autorización de control remoto';

  @override
  String get remoteAccessUnavailableCheckAgain =>
      'Control remoto no disponible por ahora. Vuelve a comprobarlo.';

  @override
  String get remoteAssist => 'Asistencia remota';

  @override
  String get remoteClipboardUnchanged =>
      'No se ha enviado al portapapeles remoto';

  @override
  String remoteCommandSent(Object command) {
    return 'Orden «$command» enviada';
  }

  @override
  String get remoteControl => 'Control remoto';

  @override
  String get remoteControlBlacklist =>
      'Usuarios bloqueados para el control remoto';

  @override
  String get remoteControlDisabled =>
      'El ordenador de destino no permite el control remoto.';

  @override
  String get remoteDevice => 'Dispositivo remoto';

  @override
  String get remoteDirectoryMissing =>
      'La carpeta no existe en el ordenador de destino. Comprueba la ruta.';

  @override
  String get remoteFileLimitReached =>
      'Se ha alcanzado el límite de archivos remotos visibles.';

  @override
  String get remoteHistoryPastYear =>
      'Historial de control remoto del último año';

  @override
  String remotePermissionsRequired(Object count, Object permissions) {
    return 'Autorizar conexión remota (permisos pendientes: $count - $permissions)';
  }

  @override
  String get remotePower => 'Encendido y apagado remotos';

  @override
  String get remotePowerActionFailed => 'Error en el control remoto de energía';

  @override
  String get remotePowerCanTBeAppliedToThisDevice =>
      'No se puede controlar la energía de este dispositivo a distancia.';

  @override
  String get remotePowerDisabled =>
      'El encendido y apagado remotos están desactivados en el ordenador de destino.';

  @override
  String remotePowerFailure(Object reason) {
    return 'Error en el control remoto de energía ($reason)';
  }

  @override
  String get remotePowerLocked =>
      'Cuenta bloqueada. El control remoto de energía no está disponible.';

  @override
  String get remotePowerSameAccount =>
      'El control remoto de energía solo está disponible para ordenadores de la misma cuenta.';

  @override
  String get remotePowerSignIn =>
      'Inicia sesión con la misma cuenta para usar el control remoto de energía.';

  @override
  String get remotePowerUnsupported =>
      'El dispositivo de destino aún no admite el encendido y apagado remotos o no se ha recibido la dirección MAC del adaptador de red.';

  @override
  String get remoteUpdate => 'Actualización remota';

  @override
  String get remoteUpdateBusy =>
      'El dispositivo remoto está en uso. Vuelve a intentarlo cuando esté libre.';

  @override
  String get remoteUpdateCurrent =>
      'El dispositivo remoto ya tiene la última versión disponible.';

  @override
  String get remoteUpdateFailed =>
      'No se ha podido iniciar la actualización remota. Vuelve a intentarlo más tarde.';

  @override
  String remoteUpdatePrompt(Object device) {
    return '¿Quieres que $device busque e instale la última versión disponible? El dispositivo se desconectará temporalmente durante la actualización.';
  }

  @override
  String get remoteUpdateStarted =>
      'El dispositivo remoto ha iniciado la actualización.';

  @override
  String get remoteUpdateUnavailable =>
      'El dispositivo remoto está sin conexión o aún no admite actualizaciones remotas.';

  @override
  String get remoteUpdateUnconfirmed =>
      'No se ha recibido confirmación del dispositivo remoto. Comprueba su estado más tarde.';

  @override
  String get remoteUser => 'Usuario de control remoto';

  @override
  String get remoteWakeNotes => 'Cómo encender el equipo a distancia';

  @override
  String get removalFailed => 'Error al eliminar';

  @override
  String get remove2Fa => 'Desactivar 2FA';

  @override
  String get removeDevice => 'Eliminar dispositivo';

  @override
  String get removeFromBlocklist =>
      '¿Quitar de la lista de usuarios bloqueados?';

  @override
  String removeItemPrompt(Object name) {
    return '¿Quitar «$name»?';
  }

  @override
  String get removeQuickLaunchApp => 'Eliminar acceso de inicio rápido';

  @override
  String removeQuickLaunchPrompt(Object app) {
    return '¿Quitar $app? Los archivos del programa permanecerán en el ordenador de destino.';
  }

  @override
  String get removeRecoveryEmail => '¿Quitar el correo de recuperación?';

  @override
  String get rename => 'Cambiar nombre';

  @override
  String get renameDevice => 'Cambiar nombre del dispositivo';

  @override
  String get renameFailed => 'Error al cambiar el nombre';

  @override
  String requestFailure(Object reason) {
    return 'Error de solicitud ($reason)';
  }

  @override
  String get requestingCloudRelay => 'Solicitando retransmisión en la nube';

  @override
  String get resend => 'Solicitar otro código';

  @override
  String get resetPassword => 'Recuperar y restablecer la contraseña';

  @override
  String get resetPasswordLabel => 'Confirmar restablecimiento de contraseña';

  @override
  String get resetToBlack => 'Volver a la pantalla negra';

  @override
  String get resetToStandardControllerLayout =>
      'Distribución predeterminada del mando estándar restaurada';

  @override
  String get resolution => 'Resolución';

  @override
  String get resolutionLimitHint =>
      'Se supera el límite de descodificación de Linux. Reduce el total a 16 777 216 píxeles o menos.';

  @override
  String get restart => 'Reiniciar';

  @override
  String restartCommandSent(Object device, Object seconds) {
    return 'Orden de reinicio enviada a «$device». El ordenador se reiniciará en unos $seconds segundos.';
  }

  @override
  String get restore => 'Restaurar';

  @override
  String get restoreAccessibilityHint =>
      'Bloqueo automático no disponible. Vuelve a conceder a Osmium el permiso de accesibilidad.';

  @override
  String get restoreDefaults => 'Restaurar distribución predeterminada';

  @override
  String get restoreHostSpeakers =>
      'Reactivar altavoces del dispositivo remoto';

  @override
  String get restoreTheDefaultLayout =>
      '¿Restaurar la distribución predeterminada?';

  @override
  String resumeConnectionTo(Object target) {
    return 'Recuperar la última conexión interrumpida - $target';
  }

  @override
  String get resumeEnterCode =>
      'Vuelve a introducir el código de control remoto.';

  @override
  String get resumeTransferFailed =>
      'No se puede reanudar la transferencia anterior.';

  @override
  String get reuseHostPermissions =>
      'Dar prioridad a los permisos existentes al reactivar el control remoto';

  @override
  String get reverseControlPrompt =>
      'No puedes conectarte al dispositivo que controla este equipo. Primero desconecta esa sesión.';

  @override
  String get reverseScrollDirection => 'Invertir la rueda del ratón';

  @override
  String get revoke => 'Deshacer';

  @override
  String get revokeLoginKey => '¿Revocar la clave de inicio de sesión?';

  @override
  String get rightBumperRb => 'RB - Botón superior derecho';

  @override
  String get rightStickClickR3 => 'R3 - Pulsar palanca derecha';

  @override
  String get rightStickXAxis => 'Palanca derecha - Eje X';

  @override
  String get rightStickYAxis => 'Palanca derecha - Eje Y';

  @override
  String get rightTriggerRt => 'RT - Gatillo derecho';

  @override
  String get sameAccount => 'Misma cuenta';

  @override
  String get sameAccountControlOnly =>
      'Solo los dispositivos con sesión iniciada en la misma cuenta pueden controlar el ordenador de destino.';

  @override
  String get saveLoginKey => 'Guardar clave de inicio de sesión';

  @override
  String get scanWithOsmiumMobileApp =>
      'Escanea el código QR con Osmium en el móvil.';

  @override
  String get scannedCompleteVerificationOnPhone =>
      'Código escaneado. Completa la verificación de seguridad en el móvil.';

  @override
  String get screenCaptureTimedOut => 'Tiempo agotado al capturar la pantalla.';

  @override
  String get screenLockFailed =>
      'Error al bloquear la pantalla automáticamente. Comprueba el permiso de accesibilidad de Osmium.';

  @override
  String get screenLocked => 'Pantalla bloqueada';

  @override
  String get screenRecording => 'Grabación de pantalla';

  @override
  String get screenRecordingPermissionHint =>
      'Permite que Osmium grabe la pantalla en Ajustes del Sistema.';

  @override
  String get screenRecordingSettingsHint =>
      'Esta copia de Osmium no tiene permiso para grabar la pantalla. Si «Grabación de pantalla y del audio del sistema» ya está activada, cierra Osmium por completo y vuelve a abrirlo o consulta la ayuda sobre permisos.';

  @override
  String get screenSharing => 'Compartir pantalla';

  @override
  String get screenSharingCancelled =>
      'Autorización para compartir cancelada. Pulsa «Autorizar conexión remota» para volver a solicitarla.';

  @override
  String get screenSharingFailed =>
      'No se puede compartir la pantalla. Comprueba la conexión del monitor y los permisos de grabación de pantalla y accesibilidad.';

  @override
  String get screenSharingStopped =>
      'Se ha interrumpido el uso compartido de pantalla. Comprueba los permisos o vuelve a activar «Permitir control remoto».';

  @override
  String screenSharingWith(Object controller) {
    return 'Compartiendo pantalla - $controller';
  }

  @override
  String get secureAccountHint =>
      'Vincula tu correo y crea una contraseña en «Mi perfil» para usar el encendido y apagado remotos.';

  @override
  String get securityCheckCancelled => 'Verificación humana cancelada';

  @override
  String get securityVerification => 'Verificación de seguridad';

  @override
  String get selectPc => 'Elegir ordenador';

  @override
  String get sendClipboard => 'Enviar portapapeles';

  @override
  String get sendCodeAndContinue => 'Solicitar código y continuar';

  @override
  String get sendFile => 'Enviar archivos';

  @override
  String get sendInvite => 'Enviar invitación';

  @override
  String get sent => 'Enviado';

  @override
  String get sentToRemoteClipboard => 'Enviado al portapapeles remoto';

  @override
  String get serverUnreachableTitle => 'No se puede conectar con el servidor';

  @override
  String get serviceTemporarilyUnavailable =>
      'Servicio no disponible. Vuelve a intentarlo más tarde.';

  @override
  String get sessionAccount => 'Inicio de sesión y cuenta';

  @override
  String get sessionActionsPaused =>
      'Este equipo está bajo control remoto. Las acciones remotas están en pausa.';

  @override
  String sessionConnected(Object device) {
    return 'Conectado - $device';
  }

  @override
  String get sessionEncryptionMismatch =>
      'Los ajustes de cifrado no coinciden. Activa o desactiva la transmisión cifrada tanto en el equipo remoto como en el dispositivo de control.';

  @override
  String get sessionEnded => 'Sesión finalizada';

  @override
  String get sessionExpiredPleaseSignInAgain =>
      'La sesión ya no es válida. Vuelve a iniciar sesión.';

  @override
  String get sessionExpiredPleaseTryAgain =>
      'La verificación ha caducado. Vuelve a intentarlo.';

  @override
  String get sessionLoadFailed =>
      'La ventana de control remoto no ha recibido los datos de conexión. Ciérrala y vuelve a conectarte.';

  @override
  String get sessionNoLongerActive =>
      'La sesión remota ha terminado o ha cambiado quien controla el equipo. Comprueba la sesión actual.';

  @override
  String get sessionResponseTimeout =>
      'No se ha recibido el resultado. Comprueba el estado de la sesión actual.';

  @override
  String get sessionStartUnavailable =>
      'Este dispositivo no puede iniciar el control remoto en este momento.';

  @override
  String get sessionWindowAlreadyOpen =>
      'La ventana de control remoto de este dispositivo ya está abierta.';

  @override
  String get setEmail => 'Configurar correo';

  @override
  String get setPassword => 'Crear contraseña';

  @override
  String get setRecoveryEmail => 'Configurar correo de recuperación';

  @override
  String get setUpTwoStepVerification => 'Configurar verificación en dos pasos';

  @override
  String get settings => 'Ajustes';

  @override
  String shareDeviceCredentials(Object deviceId, Object accessCode) {
    return 'ID de dispositivo de Osmium: $deviceId | Código de control remoto: $accessCode';
  }

  @override
  String get sharedFoldersHint =>
      'Los dispositivos de la misma cuenta pueden consultar, subir y descargar archivos según los permisos del sistema. Si activas esta opción manualmente, podrán transferir archivos incluso con el control remoto desactivado. Al desactivarla, se cerrarán las conexiones independientes de archivos y se impedirán otras nuevas.';

  @override
  String sharedLayoutDescription(Object layout) {
    return 'Han compartido contigo la configuración de controles «$layout».';
  }

  @override
  String get sharingThisPc => 'Este dispositivo está bajo control remoto';

  @override
  String get showCode => 'Mostrar código de verificación';

  @override
  String get showMenuBarIcon => 'Mostrar icono en la barra de menús';

  @override
  String get showNotificationOnConnection =>
      'Mostrar notificación del sistema al conectar';

  @override
  String get showPerformanceHudByDefault =>
      'Mostrar por defecto el panel flotante de rendimiento';

  @override
  String get showPerformanceStats => 'Mostrar estadísticas de rendimiento';

  @override
  String get showSameAccountDevicesInSidebar =>
      'Mostrar dispositivos de la misma cuenta en la barra lateral';

  @override
  String showSidebarItem(Object item) {
    return '$item Mostrar en la barra lateral';
  }

  @override
  String get showThisDeviceInSidebar =>
      'Mostrar este dispositivo en la barra lateral';

  @override
  String get shutDown => 'Apagar';

  @override
  String get shutDownLabel => 'Apagar a distancia';

  @override
  String shutdownCommandSent(Object device, Object seconds) {
    return 'Orden de apagado enviada a «$device». El ordenador se apagará en unos $seconds segundos.';
  }

  @override
  String get sidebar => 'Mostrar en la barra lateral';

  @override
  String get signIn => 'Ir al inicio de sesión';

  @override
  String get signInCancelled => 'Inicio de sesión con código QR cancelado.';

  @override
  String get signInFailed => 'Error de inicio de sesión';

  @override
  String get signInLabel => 'Iniciar sesión con una cuenta existente';

  @override
  String get signInMethodAlreadyLinked =>
      'Esta cuenta ya está vinculada a esa plataforma.';

  @override
  String get signInMethodUnavailable =>
      'Método de inicio de sesión no disponible. Vuelve a intentarlo más tarde o inicia sesión con tu correo.';

  @override
  String get signInNow => 'Iniciar sesión ahora';

  @override
  String get signInRequired => 'Inicia sesión en tu cuenta.';

  @override
  String get signInToInitiateRemoteControl =>
      'Inicia sesión antes de iniciar el control remoto.';

  @override
  String get signInToTheSameAccountToEnable =>
      'Inicia sesión con la misma cuenta antes de activar la transferencia de archivos.';

  @override
  String get signInToTheSameAccountToUse =>
      'Inicia sesión con la misma cuenta para usar la pantalla extendida inalámbrica.';

  @override
  String get signInToUseWirelessDisplays =>
      'Inicia sesión antes de usar la pantalla extendida inalámbrica.';

  @override
  String get signInToYourOsmiumAccountFirst =>
      'Inicia sesión en tu cuenta de Osmium.';

  @override
  String get signInWasNotCompletedPleaseTryAgain =>
      'Autorización de inicio de sesión incompleta. Vuelve a intentarlo.';

  @override
  String get signInWithLoginKey =>
      'Iniciar sesión con una clave de inicio de sesión';

  @override
  String get signInWithTheSameAccountOnMobile =>
      'En un plazo de 30 días, usa la misma cuenta y abre Mi perfil - Taller de controles - Bandeja de entrada en el móvil o Plantillas de controles - Gestionar plantillas - Bandeja de entrada en Windows. Revisa los botones y pulsa Confirmar recepción.';

  @override
  String get signOut => 'Cerrar sesión';

  @override
  String get signOutLabel => 'Cerrar sesión en el dispositivo';

  @override
  String get signOutOfThisAccount => '¿Cerrar la sesión de esta cuenta?';

  @override
  String signOutPrompt(Object account) {
    return '¿Cerrar la sesión de «$account»?';
  }

  @override
  String get signalingDisconnectedPleaseTryAgain =>
      'Se ha perdido la conexión con el servidor. Vuelve a intentarlo.';

  @override
  String get signalingIsnTAvailableTryAgainShortly =>
      'No se puede conectar con el servidor en este momento. Vuelve a intentarlo más tarde.';

  @override
  String get signalingServer => 'Servidor de señalización';

  @override
  String get signalingServerDisconnected => 'Sin conexión con el servidor';

  @override
  String get signalingUnavailable =>
      'No se puede conectar con el servidor. Comprueba la red y vuelve a intentarlo.';

  @override
  String get signalingUnavailableTryAgain =>
      'No se puede conectar con el servidor. Vuelve a intentarlo.';

  @override
  String get signedInAccountDevices =>
      'Dispositivos con sesión iniciada en la misma cuenta';

  @override
  String get signingIn => 'Iniciando sesión…';

  @override
  String get softwareEncoding => 'Codificación por software';

  @override
  String get softwareUpdate => 'Actualización de software';

  @override
  String get sourceFileChanged => 'El archivo de origen ha cambiado';

  @override
  String get sourceFileChangedRefreshAndTryAgain =>
      'El archivo de origen ha cambiado. Actualiza y vuelve a intentarlo.';

  @override
  String get standaloneFileTransfer =>
      'Transferencia independiente de archivos';

  @override
  String get standaloneTransfersRequireTheSameAccount =>
      'La transferencia independiente de archivos solo funciona entre dispositivos de la misma cuenta.';

  @override
  String get standardMode => 'Estándar';

  @override
  String startFolder(Object path) {
    return 'Carpeta inicial: $path';
  }

  @override
  String get startRemoteAssist => 'Iniciar asistencia remota';

  @override
  String get startRemoteControl => 'Iniciar control remoto';

  @override
  String get startViewing => 'Empezar a ver';

  @override
  String get startingHardwareLowLatencyDecoding =>
      'Iniciando descodificación por hardware de baja latencia';

  @override
  String get startingVideoDecoder => 'Iniciando descodificación de vídeo';

  @override
  String stepProgress(Object current, Object total) {
    return 'Paso $current de $total';
  }

  @override
  String get streamAuthenticationFailed =>
      'Error de autenticación de la transmisión';

  @override
  String streamStats(Object lossPercent, Object decodeMillis) {
    return 'Pérdida $lossPercent % - Descodificación $decodeMillis ms';
  }

  @override
  String get streamSystemAudio => 'Transmitir sonido del sistema';

  @override
  String get streamWindowMode => 'Modo de ventana de la transmisión';

  @override
  String get stunPort => 'Puerto STUN';

  @override
  String get swapABAndXYFaceButtons => 'Intercambiar A/B y X/Y en el mando';

  @override
  String get smartMouseMode => 'Ratón inteligente';

  @override
  String get swapMouseButtons =>
      'Intercambiar los botones izquierdo y derecho del ratón';

  @override
  String switchingDisplay(Object display) {
    return 'Cambiando al monitor $display';
  }

  @override
  String get syncThisClipboard => 'Permitir sincronizar el portapapeles local';

  @override
  String get syncingClipboard => 'Sincronizando portapapeles';

  @override
  String get systemScreenPickerHint =>
      'Elige la pantalla que quieres compartir en la ventana del sistema.';

  @override
  String get systemService => 'Servicio del sistema para acceso desatendido';

  @override
  String get systemServiceActionFailed =>
      'Error al actualizar el servicio del sistema';

  @override
  String get systemServiceActive => 'Instalado';

  @override
  String get systemServiceCredentialHint =>
      'Inicia sesión en tu cuenta o activa un código de seguridad fijo para poder conectarte antes del inicio de sesión del sistema.';

  @override
  String get systemServiceDescription =>
      'Tras arrancar o cerrar sesión, Osmium seguirá funcionando en segundo plano para que puedas conectarte a la pantalla de inicio de sesión de macOS. Si usas FileVault, primero tendrás que desbloquear el disco.';

  @override
  String get systemServiceInactive => 'Sin instalar';

  @override
  String get systemServiceInstall => 'Instalar';

  @override
  String get systemServiceInstalledToast => 'Servicio del sistema instalado';

  @override
  String get systemServiceMoveToApplications =>
      'Primero mueve Osmium a la carpeta Aplicaciones.';

  @override
  String get systemServiceNeedsRepair => 'Requiere reparación';

  @override
  String get systemServiceNeedsRepairHint =>
      'La ruta del servicio no coincide con la de esta aplicación. Repara el servicio.';

  @override
  String get systemServiceReinstall => 'Reinstalar';

  @override
  String get systemServiceRepair => 'Reparar';

  @override
  String get systemServiceUninstall => 'Desinstalar';

  @override
  String get systemServiceUninstallMessage =>
      'Si desinstalas el servicio, no podrás conectarte a este Mac a distancia antes de iniciar sesión en macOS.';

  @override
  String get systemServiceUninstallTitle =>
      '¿Desinstalar el servicio del sistema?';

  @override
  String get systemServiceUninstalledToast =>
      'Servicio del sistema desinstalado';

  @override
  String get systemSettings => 'Ajustes del Sistema';

  @override
  String get targetAddress => 'Dirección de destino';

  @override
  String get targetAlreadyControlled =>
      'Otro dispositivo ya controla el dispositivo de destino a distancia.';

  @override
  String get targetComputerDoesNotBelongToYourAccount =>
      'El dispositivo de destino no pertenece a tu cuenta. No puedes realizar esta acción.';

  @override
  String get targetComputerIsCurrentlyOffline =>
      'El ordenador de destino está sin conexión. No se puede verificar ni iniciar el programa.';

  @override
  String get targetConnectionTimeout =>
      'Tiempo de conexión agotado. Comprueba que el dispositivo de destino esté en línea.';

  @override
  String get targetDeviceHasDisabledRemoteControl =>
      'El control remoto está desactivado en el dispositivo de destino.';

  @override
  String get targetOffline => 'El dispositivo de destino se ha desconectado.';

  @override
  String get targetPort => 'Puerto de destino';

  @override
  String get targetSessionBusy =>
      'Hay otra sesión remota en curso en el ordenador de destino. Vuelve a intentarlo más tarde.';

  @override
  String get taskManager => 'Administrador de tareas';

  @override
  String get temporaryCode => 'Conexión directa con código temporal';

  @override
  String get temporaryCodeRefreshPolicy => 'Renovación del código temporal';

  @override
  String terminalAccessPrompt(Object device) {
    return 'El dispositivo $device solicita abrir un terminal en este equipo. Si lo permites, podrá ejecutar órdenes con los permisos del usuario local.';
  }

  @override
  String get theAccountIsLockedUnlockItFirst =>
      'Cuenta bloqueada. Desbloquéala primero.';

  @override
  String get theCodeExpiredRequestANewOne =>
      'El código ha caducado. Solicita otro.';

  @override
  String get theDeviceDidNotAcceptTheFileChannel =>
      'El dispositivo de destino no ha aceptado el canal de archivos.';

  @override
  String get theDeviceIsBusyWithAnotherFile =>
      'El dispositivo de destino está procesando otros archivos.';

  @override
  String get theHostDeclinedTheConnection =>
      'El equipo de destino ha rechazado la conexión.';

  @override
  String get theHostRefusedTheTransfer =>
      'El equipo remoto ha rechazado la recepción.';

  @override
  String get theMailServerTimedOutTryAgainLater =>
      'Tiempo de respuesta del servidor de correo agotado. Vuelve a intentarlo más tarde.';

  @override
  String get theOtherSideDeclinedThisConnection =>
      'La otra persona ha rechazado la conexión.';

  @override
  String get theQrCodeChangedPleaseScanAgain =>
      'El estado del código QR ha cambiado. Vuelve a escanearlo.';

  @override
  String get theRemoteDeviceDeclinedThisMapping =>
      'El dispositivo remoto ha rechazado esta asignación.';

  @override
  String get theTargetDeviceDidNotAuthorizeThisAction =>
      'El dispositivo de destino no ha autorizado esta operación.';

  @override
  String get theTargetDeviceIsCurrentlyOffline =>
      'El dispositivo de destino está sin conexión.';

  @override
  String get themeColorReset => 'Restablecer valores predeterminados';

  @override
  String get thirdPartySignInAccounts => 'Cuentas de terceros vinculadas';

  @override
  String get thirdPartySignInIsTemporarilyUnavailable =>
      'Los métodos de inicio de sesión externos no están disponibles ahora.';

  @override
  String get thisActionCannotBeUndone => 'Esta acción no se puede deshacer.';

  @override
  String get thisAppIsLocatedOnTheCurrentComputer =>
      'El programa está en este ordenador y no puedes controlarlo a distancia desde aquí. Pulsa este icono en un móvil u otro ordenador con la misma cuenta para iniciarlo a distancia, o ábrelo directamente en este equipo.';

  @override
  String get thisDevice => 'Este dispositivo';

  @override
  String get thisDeviceCannotHandleTheFilePath =>
      'El dispositivo de destino no puede procesar esta ruta de archivo.';

  @override
  String thisDeviceDetails(Object name, Object deviceId) {
    return '$name - $deviceId - Local';
  }

  @override
  String get thisDeviceDoesNotSupportWirelessDisplays =>
      'El dispositivo de destino no admite la pantalla extendida inalámbrica.';

  @override
  String get thisDeviceHasNoMappings =>
      'Este dispositivo aún no tiene puertos asignados.';

  @override
  String thisDeviceLabel(Object device) {
    return '$device (local)';
  }

  @override
  String get thisEmailAddressIsAlreadyRegistered =>
      'Esta dirección de correo ya está registrada.';

  @override
  String get thisEmailIsAlreadyInUse =>
      'La dirección de correo ya está en uso.';

  @override
  String get thisPcRemotePower => 'Encendido y apagado remotos de este equipo';

  @override
  String get thisServerDoesnTAcceptSignUpsYet =>
      'Este servidor aún no admite registros.';

  @override
  String get thisServerHasnTConfiguredEmailDeliveryYet =>
      'El servidor aún no tiene configurado el envío de códigos por correo.';

  @override
  String get thisSignInRequestWasCancelled =>
      'Solicitud de inicio de sesión cancelada';

  @override
  String timeoutCountdown(Object seconds) {
    return 'Quedan $seconds s para que se agote el tiempo';
  }

  @override
  String get todaysRegistrationLimitHasBeenReached =>
      'Se ha alcanzado el límite de registros de hoy.';

  @override
  String get toggleConfirmationPrompt =>
      'Activar o desactivar la confirmación de acceso';

  @override
  String get tooManyAttemptsTryAgainLater =>
      'Demasiados intentos. Vuelve a intentarlo más tarde.';

  @override
  String get tooManyIncorrectAttemptsTryAgainLater =>
      'Demasiados intentos con un correo incorrecto. Vuelve a intentarlo más tarde.';

  @override
  String get tooManyIncorrectCodesRequestANewOne =>
      'Demasiados códigos incorrectos. Solicita otro.';

  @override
  String get tooManyItemsInFolder =>
      'La carpeta contiene demasiados elementos.';

  @override
  String get tooManyRequestsPleaseTryAgainShortly =>
      'Demasiadas solicitudes. Vuelve a intentarlo más tarde.';

  @override
  String get tools => 'Herramientas';

  @override
  String get transferFailed => 'Error de transferencia';

  @override
  String get transferTimedOut => 'Tiempo de transferencia agotado';

  @override
  String get transferringClipboardFiles =>
      'Transfiriendo archivos del portapapeles';

  @override
  String get turnOffEndToEndEncryption =>
      '¿Desactivar el cifrado de extremo a extremo?';

  @override
  String get turnOffMicrophone => 'Desactivar micrófono';

  @override
  String get turnOffTwoStepVerification =>
      '¿Desactivar la verificación en dos pasos?';

  @override
  String get twoFactorAuthentication2Fa => 'Verificación en dos pasos (2FA)';

  @override
  String get unableToOpenTheDownloadLink =>
      'No se puede abrir el enlace de descarga.';

  @override
  String get unexpectedVerificationDomain =>
      'Solicitud rechazada por un dominio de verificación no válido.';

  @override
  String get unknown => 'Desconocido';

  @override
  String get unknownLocation => 'Ubicación desconocida';

  @override
  String get unlink => 'Desvincular';

  @override
  String unlinkAccountPrompt(Object provider) {
    return '¿Desvincular $provider?';
  }

  @override
  String get unlock => 'Desbloquear';

  @override
  String get unlockAccount => 'Desbloquear cuenta';

  @override
  String get unlockUltraBitrate => 'Permitir tasas de bits muy altas';

  @override
  String get unmute => 'Activar sonido';

  @override
  String get unsafeDestinationVolume =>
      'El disco de destino no permite guardar archivos de forma segura. Elige otro disco.';

  @override
  String get unsafeFileDestination =>
      'El disco local no permite guardar archivos de forma segura. Elige otro disco.';

  @override
  String get unsupportedEncoderConfig =>
      'El dispositivo remoto no admite la configuración de codificación actual.';

  @override
  String get unsupportedSignInMethod =>
      'Método de inicio de sesión no compatible';

  @override
  String get up => 'Subir un nivel';

  @override
  String get upToDate => 'Ya tienes la última versión';

  @override
  String get update => 'Actualizar';

  @override
  String get upload => 'Subir';

  @override
  String get uploadComplete => 'Subida completada';

  @override
  String get uploadIncomplete => 'Subida incompleta';

  @override
  String get useAsExtendedDisplay => 'Usar como pantalla extendida';

  @override
  String get useEvenDimensionsSuchAs19201080 =>
      'Introduce una resolución válida con dimensiones pares, como 1920×1080.';

  @override
  String get username => 'Nombre de usuario';

  @override
  String get verification => 'Verificación por correo';

  @override
  String verificationCodeSentTo(Object email) {
    return 'Introduce el código de 6 dígitos de $email.';
  }

  @override
  String get verificationEmailFailed =>
      'Error al enviar el correo con el código. Vuelve a intentarlo más tarde.';

  @override
  String get mailRejected =>
      'El servidor de destino ha rechazado el mensaje. Comprueba la dirección de correo o elige otro método de verificación.';

  @override
  String get errorCodeReference => 'Tabla de códigos de error';

  @override
  String get errorCodeReferenceOpen => 'Ver tabla';

  @override
  String get errorCodeReferenceUnavailable =>
      'No se puede leer la tabla local de códigos de error.';

  @override
  String get verificationExpired => 'La verificación ya no es válida.';

  @override
  String get verificationExpiredPleaseTryAgain =>
      'La verificación ya no es válida. Vuelve a intentarlo.';

  @override
  String get verificationFailed => 'Error de verificación';

  @override
  String get verificationLabel => 'Método de verificación:';

  @override
  String get verificationRateLimit =>
      'Se han enviado demasiados códigos. Vuelve a intentarlo más tarde.';

  @override
  String get verifySignIn => 'Verificar e iniciar sesión';

  @override
  String get verifyingTheSecurityKey => 'Verificando la clave de seguridad';

  @override
  String get version => 'Versión del programa';

  @override
  String get video => 'Imagen';

  @override
  String get videoBitrate => 'Tasa de bits de vídeo';

  @override
  String get videoChangesHint =>
      'Puedes cambiar la calidad de imagen, los FPS y la codificación para la próxima conexión. Desconecta antes de cambiar los permisos de acceso y los ajustes de seguridad.';

  @override
  String get videoCodec => 'Formato de codificación de vídeo';

  @override
  String get viewBack => 'View - Vista';

  @override
  String get viewOnly => 'Solo visualización';

  @override
  String get viewOnlyLabel => 'Solo visualización';

  @override
  String get viewOnlyMode => 'Modo de visualización';

  @override
  String get viewOnlyReconnectForInput =>
      'Solo visualización (vuelve a conectar para solicitar el control)';

  @override
  String get viewRequest => 'Solicitud de visualización recibida';

  @override
  String get viewThisScreen => 'Ver la pantalla de este equipo';

  @override
  String get virtualAudioAttachFailed =>
      'Error al montar el dispositivo de audio virtual remoto. Vuelve a intentarlo.';

  @override
  String get virtualDisplayCreationFailed =>
      'El equipo remoto no ha podido crear la pantalla extendida virtual. Vuelve a intentarlo.';

  @override
  String virtualDisplayDetails(
    Object width,
    Object height,
    Object refreshRate,
    Object index,
    Object suffix,
  ) {
    return '$width × $height - $refreshRate Hz - Pantalla virtual #$index$suffix';
  }

  @override
  String get virtualDisplayRequirements =>
      'El equipo remoto no tiene instalado el controlador de pantalla extendida virtual o no tiene permiso para grabar la pantalla.';

  @override
  String get virtualDisplaysRequireMacos123OrLater =>
      'Esta versión de macOS no admite pantallas extendidas virtuales. Se requiere macOS 12.3 o posterior.';

  @override
  String get visualControllerMapperLiveTester =>
      'Asignación gráfica de botones y prueba en tiempo real';

  @override
  String waitSeconds(Object seconds) {
    return 'Espera $seconds s';
  }

  @override
  String get waitingForBrowserAuthorization =>
      'Esperando autorización en el navegador';

  @override
  String get waitingForRelayPeer =>
      'Esperando al otro dispositivo en el servidor de retransmisión';

  @override
  String get waitingForSystemPermission =>
      'Esperando autorización del sistema…';

  @override
  String get waitingForTheOtherDeviceToPaste =>
      'Esperando a que la otra persona pegue los archivos';

  @override
  String wakeAlreadyOnline(Object device) {
    return '«$device» ya está en línea. No hace falta activarlo.';
  }

  @override
  String get wakeOnLanRequirements =>
      'Para activar el equipo por red se necesita una conexión por cable y activar «Activar el ordenador para permitir el acceso a la red» en Ajustes del Sistema de macOS.';

  @override
  String get wakeUpWol => 'Encender a distancia';

  @override
  String wakeViaLan(Object device) {
    return 'Señal de encendido enviada a «$device» por la red local. Si está en otra red wifi o local, se necesita un ordenador en línea de la misma cuenta en la red de destino.';
  }

  @override
  String wakeViaPeers(Object device, Object count) {
    return 'Señal de encendido enviada a «$device» por la red local y con ayuda de $count dispositivos en línea. Espera entre 15 y 60 segundos.';
  }

  @override
  String get waylandPortalHint =>
      'No se puede compartir la pantalla en Wayland. Comprueba el portal de control remoto del escritorio y vuelve a intentarlo.';

  @override
  String get dismissForSession => 'No volver a avisar en esta sesión';

  @override
  String get showNetworkQualityWarnings => 'Mostrar avisos de calidad de red';

  @override
  String get weakNetworkNotice =>
      'Red inestable. La imagen y los controles podrían sufrir retrasos.';

  @override
  String get wechat => ' - WeChat';

  @override
  String get wechatLabel => 'WeChat';

  @override
  String get window => 'Ventana';

  @override
  String windowsFrameRateLimit(Object requested, Object limit) {
    return 'La transmisión está configurada a $requested fps y supera el límite de $limit fps del equipo Windows remoto.';
  }

  @override
  String get wirelessDisplayEligibility =>
      'Solo puedes usar móviles, tabletas o dispositivos macOS de la misma cuenta como pantallas extendidas inalámbricas.';

  @override
  String get wirelessDisplayInvitation =>
      'Invitación para usar la pantalla extendida inalámbrica';

  @override
  String wirelessDisplayInvite(Object device, Object deviceId) {
    return 'El dispositivo «$device» ($deviceId) de tu cuenta solicita usar este Mac como pantalla extendida inalámbrica.\n\nSi aceptas, verás el escritorio extendido de ese dispositivo a pantalla completa o en una ventana. ¿Lo permites?';
  }

  @override
  String wirelessDisplayLimit(Object limit) {
    return 'Has alcanzado el límite de $limit pantallas extendidas inalámbricas.';
  }

  @override
  String get wirelessDisplayLimitHint =>
      'Usar móviles o tabletas de la misma cuenta como pantallas extendidas inalámbricas de este equipo (hasta 8)';

  @override
  String get wirelessExtendedDisplayConnected =>
      'Pantalla extendida inalámbrica conectada';

  @override
  String get wirelessExtendedDisplays => 'Pantalla extendida inalámbrica';

  @override
  String get working => 'Procesando…';

  @override
  String get youAcceptedThisLayout => 'Ya has aceptado esta configuración.';

  @override
  String get youCanTStartARemoteSessionOnThisDevice =>
      'No puedes controlar este dispositivo a distancia desde aquí.';

  @override
  String get yourSignInCredentialsExpired =>
      'Las credenciales de inicio de sesión ya no son válidas.';

  @override
  String get hostDisplaySettings =>
      'Ajustes de pantalla de Windows en el dispositivo remoto';

  @override
  String get hostDisplayScale => 'Escala del sistema';

  @override
  String get hostDisplayRefreshRate =>
      'Frecuencia de actualización del monitor';

  @override
  String get hostDisplayOrientation => 'Orientación de la pantalla remota';

  @override
  String get hostDisplayHdr => 'HDR del sistema';

  @override
  String get hostDisplayUpdated => 'Ajustes de pantalla remota actualizados';

  @override
  String get hostDisplayFailed =>
      'No se pueden cambiar los ajustes de pantalla remota.';

  @override
  String get rotateDefault => 'Orientación predeterminada';

  @override
  String get rotateClockwise => '90° a la derecha';

  @override
  String get rotateHalfTurn => 'Girar 180°';

  @override
  String get rotateCounterclockwise => '90° a la izquierda';

  @override
  String get sessionVirtualDisplay => 'Pantalla virtual';

  @override
  String get createVirtualDisplay => 'Crear pantalla virtual';

  @override
  String get configureVirtualDisplay => 'Ajustar pantalla virtual';

  @override
  String get removeVirtualDisplay => 'Cerrar pantalla virtual';

  @override
  String get virtualDisplayWidth => 'Ancho (píxeles)';

  @override
  String get virtualDisplayHeight => 'Alto (píxeles)';

  @override
  String get virtualDisplayRefresh => 'Frecuencia de actualización (Hz)';

  @override
  String get virtualDisplayLimits =>
      'Hasta 3840×2160 y 240 Hz. La transmisión depende del rendimiento del dispositivo remoto y de la calidad de la conexión.';

  @override
  String get virtualDisplayAdjustHint =>
      'Al ajustar la pantalla virtual, se volverá a conectar. Windows podría mover las aplicaciones abiertas a otras pantallas.';

  @override
  String get virtualDisplayInvalidMode =>
      'El ancho y el alto deben ser números pares de al menos 320 píxeles. El lado largo admite hasta 3840 píxeles y el corto, hasta 2160. La frecuencia debe ser un número entero entre 30 y 240 Hz.';

  @override
  String get virtualDisplayDriverRequired =>
      'Instala el controlador de pantalla extendida virtual en los ajustes del dispositivo Windows remoto y vuelve a intentarlo.';

  @override
  String get virtualDisplayApplying => 'Configurando pantalla virtual…';

  @override
  String get virtualDisplayRemoving => 'Cerrando pantalla virtual…';

  @override
  String virtualDisplayReady(Object width, Object height, Object refreshRate) {
    return 'Pantalla virtual lista: $width×$height, $refreshRate Hz';
  }

  @override
  String get virtualDisplayRemoved => 'Pantalla virtual cerrada';

  @override
  String get virtualDisplayFailed =>
      'El dispositivo remoto no ha podido aplicar los cambios de la pantalla virtual.';

  @override
  String get virtualDisplayStreamFailed =>
      'Error al iniciar la transmisión de la pantalla virtual. Se ha vuelto a otro monitor.';

  @override
  String get virtualDisplayRestricted =>
      'Para usar la pantalla virtual, ambos dispositivos deben tener iniciada la sesión en la misma cuenta y el dispositivo Windows remoto debe estar desbloqueado.';

  @override
  String get virtualDisplayTimedOut =>
      'El dispositivo remoto aún no ha confirmado los cambios de la pantalla virtual. Consulta la lista de monitores y vuelve a intentarlo.';

  @override
  String get mainBackground => 'Fondo de la ventana principal';

  @override
  String get chooseBackground => 'Elegir imagen';

  @override
  String get changeBackground => 'Cambiar imagen';

  @override
  String get backgroundFile => 'Elegir imagen local';

  @override
  String get backgroundUrl => 'Usar enlace de imagen';

  @override
  String get backgroundUrlHint =>
      'Introduce un enlace directo a la imagen que empiece por https:// o http://';

  @override
  String get backgroundRemove => 'Eliminar';

  @override
  String get backgroundError =>
      'No se puede cargar el fondo. Comprueba la imagen o el enlace. El archivo no debe superar los 64 MB.';

  @override
  String get backgroundDeleteError =>
      'No se puede borrar la copia del fondo. Comprueba los permisos del archivo y vuelve a intentarlo.';

  @override
  String get backgroundAccent => 'Extraer colores del fondo automáticamente';

  @override
  String get backgroundAccentNeutral =>
      'No se ha detectado un color dominante. Se mantendrá el color del tema actual.';

  @override
  String get accentColor => 'Color del tema';

  @override
  String get accentReset => 'Restablecer valores predeterminados';

  @override
  String get accentPresets => 'Colores predefinidos';

  @override
  String get accentHex => 'Código de color hexadecimal';

  @override
  String get shellAssistance => 'Asistencia por shell';

  @override
  String shellWindowTitle(Object device) {
    return 'Shell remoto - $device';
  }

  @override
  String get shellWaitingForApproval =>
      'Esperando a que el dispositivo remoto confirme la solicitud de shell remoto…';

  @override
  String shellConnected(Object device) {
    return 'Remoto - $device';
  }

  @override
  String get shellDisconnected => 'Shell remoto desconectado';

  @override
  String get shellConnectionFailed => 'Error al abrir el shell remoto';

  @override
  String get shellTerminalLabel => 'Terminal remoto';

  @override
  String get shellErrorSessionEnded => 'Sesión remota finalizada';

  @override
  String get shellErrorUnavailable =>
      'El otro dispositivo no admite la asistencia por shell o el canal de transmisión no está disponible.';

  @override
  String get shellErrorDenied =>
      'El dispositivo remoto ha rechazado la asistencia por shell.';

  @override
  String get shellErrorBusy =>
      'El dispositivo remoto no puede aceptar la asistencia por shell en este momento.';

  @override
  String get shellErrorApprovalTimeout =>
      'Tiempo agotado al esperar la confirmación del dispositivo remoto';

  @override
  String get shellCredentials => 'Credenciales de acceso al shell';

  @override
  String get shellManageCredentials => 'Gestionar';

  @override
  String get shellDeleteSelectedCredential =>
      'Eliminar registros seleccionados';

  @override
  String get shellSelectedCredentialDeleted =>
      'Registros seleccionados eliminados';

  @override
  String get shellCredentialDeleteFailed => 'Error al eliminar';

  @override
  String get shellCloudCredential => 'Nube';

  @override
  String get shellLocalCredential => 'Local';

  @override
  String get shellCloudLoadFailed =>
      'No se pueden cargar los registros de la nube.';

  @override
  String get shellNoCredentials => 'No hay registros guardados';

  @override
  String get actionClose => 'Cerrar';

  @override
  String get layoutsTitle => 'Plantillas de controles';

  @override
  String get layoutsManage => 'Gestionar plantillas';

  @override
  String get layoutsMy => 'Mis plantillas';

  @override
  String get layoutsInbox => 'Bandeja de entrada';

  @override
  String get layoutsMarket => 'Tienda de plantillas';

  @override
  String get layoutsMine => 'Historial de publicaciones';

  @override
  String get layoutsGame => 'Buscar juegos';

  @override
  String get layoutsAllGames => 'Todos los juegos';

  @override
  String get layoutsSearch => 'Buscar por nombre o ID';

  @override
  String get layoutsSearchButton => 'Buscar';

  @override
  String get layoutsName => 'Nombre de la plantilla';

  @override
  String get layoutsSelectButton => 'Elegir tecla';

  @override
  String layoutsButtonChoice(Object index, Object label) {
    return '$index - $label';
  }

  @override
  String get layoutsButtonName => 'Nombre de la tecla';

  @override
  String get layoutsButtonNameInvalid =>
      'El nombre de la tecla debe tener entre 1 y 32 caracteres.';

  @override
  String get layoutsButtonTextRejected =>
      'El texto de la tecla no ha superado la revisión. Modifícalo y vuelve a intentarlo.';

  @override
  String get layoutsBack => 'Volver a la lista';

  @override
  String get layoutsDelete => 'Eliminar plantilla';

  @override
  String get layoutsDeletePrompt => '¿Eliminar esta plantilla de tu cuenta?';

  @override
  String get layoutsPublished => 'Publicada';

  @override
  String get layoutsRejected => 'No aprobada';

  @override
  String get layoutsIconPending =>
      'Icono en revisión. Se publicará automáticamente cuando se apruebe.';

  @override
  String get layoutsIconUnavailable =>
      'La revisión de iconos no está disponible. Vuelve a enviarlo más tarde.';

  @override
  String get layoutsIconUpdateRejected =>
      'El nuevo icono no ha superado la revisión. Se conserva la configuración original.';

  @override
  String get layoutsDeleteListing => 'Eliminar publicación';

  @override
  String get layoutsDeleteListingPrompt =>
      '¿Eliminar la configuración enviada para su publicación?';

  @override
  String get layoutsListingDeleted => 'Configuración pública eliminada.';

  @override
  String get layoutsAccept => 'Confirmar recepción';

  @override
  String get layoutsAcceptPrompt =>
      '¿Aceptar esta plantilla de controles y añadirla a Mis plantillas?';

  @override
  String get layoutsAdd => 'Añadir a Mis plantillas';

  @override
  String get layoutsImported => 'Añadida a Mis plantillas.';

  @override
  String get layoutsEmpty => 'No hay plantillas que coincidan.';

  @override
  String get layoutsConflict =>
      'La plantilla ha cambiado. Actualiza la lista y vuelve a intentarlo.';

  @override
  String layoutsIdentifier(Object id) {
    return 'ID de plantilla - $id';
  }

  @override
  String layoutsEngagement(Object game, Object uses, Object shares) {
    return '$game - En uso por $uses personas - Compartida con $shares personas';
  }

  @override
  String zeroOrRange(Object min, Object max) {
    return 'Introduce 0 o un valor entre $min y $max.';
  }

  @override
  String get lockPinMenu => 'PIN de bloqueo…';

  @override
  String get lockPinTitle => 'PIN de bloqueo de Windows';

  @override
  String get lockPinPausedHint =>
      'El último desbloqueo automático no se completó. El autorrelleno está en pausa. Vuelve a guardar el PIN para reanudarlo.';

  @override
  String get lockPinSavedHint =>
      'PIN de bloqueo de Windows de este dispositivo guardado y cifrado. Se rellenará automáticamente cuando la pantalla esté bloqueada.';

  @override
  String get lockPinEmptyHint =>
      'Solo se guarda cifrado en el llavero local para desbloquear automáticamente un dispositivo Windows bloqueado al conectarte con la misma cuenta.';

  @override
  String get lockPinPlaceholder => 'Introduce un PIN de 4 a 127 dígitos';

  @override
  String get lockPinInvalid =>
      'Introduce un PIN de 4 a 127 dígitos, solo números.';

  @override
  String get lockPinRemoved => 'PIN de bloqueo de este dispositivo eliminado';

  @override
  String get lockPinSaved => 'PIN de bloqueo de este dispositivo guardado';

  @override
  String get lockPinKeychainError =>
      'No se puede acceder al llavero local para guardar el PIN de bloqueo.';

  @override
  String get lockPinOpenInputFailed =>
      'No se ha podido abrir el campo del PIN de Windows. Desbloquea la pantalla manualmente.';

  @override
  String get lockPinAutofillFailed =>
      'Error al rellenar el PIN de bloqueo. Introdúcelo manualmente.';

  @override
  String get lockPinAutofillPausedNotice =>
      'El último desbloqueo automático no se completó. El autorrelleno del PIN está en pausa. Vuelve a guardarlo para reanudarlo.';

  @override
  String get lockPinStateUpdateFailed =>
      'No se puede actualizar el estado del PIN de bloqueo local.';

  @override
  String get yuv444FallbackSuffix => ' (Se usa 4:2:0)';

  @override
  String get yuv444FallbackToast =>
      'El descodificador no admite YUV 4:4:4. Se ha cambiado automáticamente a YUV 4:2:0.';

  @override
  String get yuv444Hint =>
      'Conserva todo el detalle de color para que el texto y el código se vean más nítidos. Requiere una tasa de bits mayor. Si el descodificador no es compatible, se usará 4:2:0 automáticamente.';

  @override
  String get outputVolume => 'Volumen de salida';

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
  String get loginLinkConfirm => '¿Iniciar sesión con el enlace del navegador?';

  @override
  String get uiQrExternal => 'Inicio de sesión con código QR externo';

  @override
  String uiQrLocation(String location) {
    return 'Ubicación: $location';
  }

  @override
  String uiQrDevice(String id) {
    return 'Dispositivo: $id';
  }

  @override
  String get uiTrayShow => 'Mostrar Osmium';

  @override
  String get uiTrayQuit => 'Salir de Osmium';

  @override
  String get uiShareFolder =>
      'Permitir que los dispositivos de la misma cuenta accedan a esta carpeta';

  @override
  String get uiFolderAllow => 'Permitir';

  @override
  String get uiRemoteJoined => 'Conexión de control remoto recibida';

  @override
  String uiRemoteFrom(String peer) {
    return '$peer se ha conectado a este Mac.';
  }

  @override
  String get uiPasteChoose => 'Elegir dónde pegar';

  @override
  String get uiPasteHere => 'Pegar aquí';

  @override
  String get uiPasteCancel => 'Cancelar';

  @override
  String get uiTextureFailure => 'No se puede crear la textura de vídeo.';
}

class AppLocalizationsEsMx extends AppLocalizationsEs {
  AppLocalizationsEsMx() : super('es_MX');

  @override
  String get serverPlanCert => 'Certificado no confiable';

  @override
  String get serverPlanHostMismatch =>
      'El dominio no coincide con el del certificado';

  @override
  String get serverPlanCertHelp =>
      'No se puede verificar el certificado del servidor (error -5). Es posible que la red escolar, de la empresa o el wifi público lo haya reemplazado. Inicia sesión en la red y revisa la hora del sistema y la configuración del proxy, o usa una red de confianza.';

  @override
  String get serverPlanMismatchHelp =>
      'El certificado del servidor no coincide con el dominio (error -5). Es posible que una página de acceso a la red, como la de un campus, haya interceptado la conexión. Inicia sesión en la red y revisa la configuración de DNS y del proxy, o usa una red de confianza.';

  @override
  String get serverPlanPortalHelp =>
      'Inicia sesión en esta red desde la configuración de red del sistema y vuelve a intentarlo.';

  @override
  String get serverPlanNetworkHelp =>
      'No se puede conectar con el servidor. Vuelve a intentarlo o cambia de ruta.';

  @override
  String get serverPlanTryAgain => 'Volver a intentar';

  @override
  String get serverPlanRestricted => 'Esta red podría tener restricciones';

  @override
  String get serverPlanRestrictedBody =>
      'Es posible que la aceleración internacional no esté disponible en esta red. Inicia sesión en la red o consulta al administrador.';

  @override
  String get serverPlanUnsafe =>
      'No se puede confirmar que la conexión sea segura. Revisa la hora del sistema y la configuración de certificados, o usa una red de confianza.';

  @override
  String get serverPlanVerify =>
      'No se puede verificar la respuesta del servidor';

  @override
  String get serverPlanRegionMismatch =>
      'Las salidas de red de IPv4 e IPv6 están en regiones distintas.';

  @override
  String get serverPlanLimited => 'Modo de red restringida';

  @override
  String get serverPlanRules => 'Copiar dominio de conexión directa';

  @override
  String get serverPlanClosed => 'Cerrar';

  @override
  String get serverPlanUnknownDelay => 'Sin datos';

  @override
  String get networkTestOpen => 'Iniciar diagnóstico';

  @override
  String get networkTestTesting => 'Diagnosticando la red';

  @override
  String get networkTestComplete => 'Diagnóstico completado';

  @override
  String get networkTestRelaysRunning => 'Probando nodos de retransmisión';

  @override
  String get networkTestChecks => 'Pruebas de diagnóstico';

  @override
  String get networkTestRetry => 'Repetir diagnóstico';

  @override
  String get networkTestCopy => 'Copiar registro';

  @override
  String get networkTestCopied => 'Copiado';

  @override
  String get networkTestCopyFailed =>
      'Error al copiar. Selecciona el registro y cópialo manualmente.';

  @override
  String get networkTestExpandAll => 'Expandir todo';

  @override
  String get networkTestCollapseAll => 'Contraer todo';

  @override
  String get networkTestExpand => 'Expandir registro';

  @override
  String get networkTestCollapse => 'Contraer registro';

  @override
  String get networkTestProblems =>
      'Se detectaron problemas en algunas pruebas';

  @override
  String get networkTestHelp =>
      'Expande las pruebas que fallaron para ver los detalles. Revisa la configuración de red o del proxy y vuelve a intentarlo.';

  @override
  String get networkTestRelayHelp =>
      'La conexión con algunos nodos de retransmisión es inestable. Expande un nodo para ver los detalles.';

  @override
  String get networkTestAccess => 'Acceso a la red y permisos';

  @override
  String get networkTestSignal => 'Intensidad de la señal';

  @override
  String get networkTestDns => 'Resolución DNS';

  @override
  String get networkTestSecurity => 'Conexión segura';

  @override
  String get networkTestMainlandLatency =>
      'Aceleración en China continental - Latencia';

  @override
  String get networkTestInternationalLatency =>
      'Aceleración internacional - Latencia';

  @override
  String get networkTestMainlandHealth =>
      'Aceleración en China continental - Estado del servicio';

  @override
  String get networkTestInternationalHealth =>
      'Aceleración internacional - Estado del servicio';

  @override
  String get networkTestRelays => 'Nodos de retransmisión candidatos';

  @override
  String get networkTestAllRelays => 'Nodos de retransmisión de todo el mundo';

  @override
  String get networkTestRunGlobal => 'Probar nodos de todo el mundo';

  @override
  String get networkTestRunCandidates => 'Probar solo los nodos candidatos';

  @override
  String get networkTestCandidate => 'Candidato';

  @override
  String get networkTestStop => 'Detener prueba';

  @override
  String get networkTestStopped => 'Detenido';

  @override
  String get networkTestConnected => 'Conectado';

  @override
  String get networkTestOffline => 'Sin Internet';

  @override
  String get networkTestPortal => 'La red requiere autenticación';

  @override
  String get networkTestDenied => 'Sin permiso de acceso a la red';

  @override
  String get networkTestUnknown => 'El sistema no proporciona este dato';

  @override
  String get networkTestUnknownRegion => 'Región desconocida';

  @override
  String get networkTestWired => 'No aplica';

  @override
  String get networkTestPassed => 'Normal';

  @override
  String get networkTestPartial => 'Aprobado en parte';

  @override
  String get networkTestFailed => 'Error';

  @override
  String get networkTestCertificate => 'Problema con el certificado (-5)';

  @override
  String get networkTestAvailable => 'Disponible';

  @override
  String get networkTestUnavailable => 'No disponible';

  @override
  String get networkTestNoReport => 'Estado no recibido';

  @override
  String get networkTestRunning => 'Probando';

  @override
  String get networkTestDisconnected => 'Sin conexión con el servidor';

  @override
  String get networkTestLogin => 'Inicia sesión primero.';

  @override
  String get networkTestBusy => 'Vuelve a intentarlo más tarde.';

  @override
  String get networkTestTimeout => 'Tiempo agotado';

  @override
  String get networkTestNoNodes => 'No hay nodos disponibles para la prueba.';

  @override
  String get networkTestNodeOffline => 'Desconectado';

  @override
  String get networkTestIneligible => 'Prueba no disponible';

  @override
  String get networkTestPaused => 'En pausa';

  @override
  String get networkTestLatency => 'ms';

  @override
  String get networkTestDbm => 'dBm';

  @override
  String get networkTestBars => 'barras';

  @override
  String get networkTestReachable => 'Accesible';

  @override
  String get networkTestLoginHelp =>
      'Inicia sesión antes de probar los nodos de todo el mundo.';

  @override
  String get networkTestDisconnectedHelp =>
      'No se pueden obtener los nodos de retransmisión. Conéctate al servidor y vuelve a intentarlo.';

  @override
  String get networkTestTestingLog => 'Waiting for results...';

  @override
  String get serverPlanTitle => 'Elegir ruta de servicio';

  @override
  String get serverPlanSubtitle =>
      'Ambas rutas comparten la cuenta y la lista de dispositivos. Puedes cambiar de ruta en Configuración.';

  @override
  String get serverPlanOptimized => 'Aceleración en China continental';

  @override
  String get serverPlanInternational => 'Aceleración internacional';

  @override
  String get serverPlanOptimizedDetail =>
      'Disponible en todo el mundo y optimizada para China continental, Hong Kong y Macao.';

  @override
  String get serverPlanInternationalDetail =>
      'Optimizada para Taiwán y otras zonas de Asia-Pacífico, el oeste de EE. UU. y Europa.';

  @override
  String get serverPlanSelect => 'Usar esta ruta';

  @override
  String get serverPlanCurrent => 'En uso';

  @override
  String get serverPlanChange => 'Cambiar de ruta';

  @override
  String get serverPlanCustom => 'Dirección personalizada';

  @override
  String get serverPlanCustomTitle => 'Servidor personalizado';

  @override
  String get serverPlanPrivateWarning =>
      'Un tercero administra este servidor. Usa una cuenta independiente y no uses la contraseña de tu cuenta oficial.';

  @override
  String get serverPlanIdentityError =>
      'No se puede confirmar la identidad del servidor. Revisa la dirección y la hora del sistema o comunícate con el administrador para verificar la versión y la clave del servidor.';

  @override
  String get serverPlanUseHttps => 'Usar HTTPS';

  @override
  String get serverPlanHttpWarning =>
      'HTTP no cifra los datos de acceso. Otras personas de la red podrían leer o modificar la contraseña, los códigos de verificación y los datos del dispositivo. Úsalo solo en redes de confianza y nunca ingreses la contraseña de tu cuenta oficial.';

  @override
  String get serverPlanCustomHint =>
      'Ingresa el dominio o la dirección de tu servidor. También puedes indicar el puerto.';

  @override
  String get serverPlanInvalidAddress =>
      'Revisa la dirección y el puerto del servidor. Los servidores oficiales solo admiten HTTPS.';

  @override
  String get serverPlanTcpPing => 'TCPing';

  @override
  String get serverPlanPing => 'Ping';

  @override
  String get serverPlanEdgeRegion => 'Región de acceso a la CDN';

  @override
  String get serverPlanEdgeCandidate => 'Nodos candidatos de la CDN';

  @override
  String get serverPlanEdgeIndirect =>
      'La ruta actual no proporciona direcciones públicas de nodos.';

  @override
  String get serverPlanEdgeUnverified =>
      'Error al verificar los nodos de la CDN. Vuelve a intentarlo.';

  @override
  String get serverPlanPingNoReply => 'Sin respuesta';

  @override
  String get serverPlanMetricUnavailable => 'Sin medición';

  @override
  String get serverPlanResponse => 'Respuesta de la API';

  @override
  String get serverPlanChecking => 'Comparando rutas';

  @override
  String get serverPlanCheckingShort => 'Conectando';

  @override
  String get serverPlanRetry => 'Volver a comparar';

  @override
  String get serverPlanDetails => 'Diagnóstico de red';

  @override
  String get serverPlanHide => 'Contraer diagnóstico';

  @override
  String get serverPlanCopy => 'Copiar resultados';

  @override
  String get serverPlanCopied => 'Copiado';

  @override
  String get serverPlanSamples => 'Solicitudes exitosas';

  @override
  String get serverPlanFirst => 'Primera respuesta';

  @override
  String get serverPlanLocal => 'Región de la red actual';

  @override
  String get serverPlanGateway => 'Región de salida de la ruta';

  @override
  String get serverPlanMainland => 'China continental';

  @override
  String get serverPlanHongKongMacau => 'Hong Kong o Macao';

  @override
  String get serverPlanTaiwan => 'Taiwán';

  @override
  String get serverPlanOther => 'Otras regiones';

  @override
  String get serverPlanUnknown => 'Desconocido';

  @override
  String get serverPlanDns => 'Error de resolución de dominio';

  @override
  String get serverPlanTimeout => 'Tiempo de conexión agotado';

  @override
  String get serverPlanTls =>
      'Problema con el certificado o la conexión segura';

  @override
  String get serverPlanRedirect =>
      'Es posible que tengas que iniciar sesión en la red';

  @override
  String get serverPlanDenied => 'Solicitud restringida';

  @override
  String get serverPlanService => 'Servicio no disponible temporalmente';

  @override
  String get serverPlanNetwork => 'Error de conexión';

  @override
  String get serverPlanInvalid => 'Respuesta inesperada';

  @override
  String get serverPlanOffline =>
      'No se puede conectar por ninguna de las dos rutas. Puedes volver a intentarlo o guardar tu selección de momento.';

  @override
  String get serverPlanSplit =>
      'Las dos rutas salen por regiones distintas. Puede que el proxy divida el tráfico.';

  @override
  String get serverPlanWarnIntl =>
      '¿Quieres usar la aceleración internacional de todos modos?';

  @override
  String get serverPlanWarnIntlBody =>
      'Si usas la aceleración internacional en China continental, el inicio de sesión puede ser más lento y la conexión, inestable.';

  @override
  String get serverPlanWarnProxy =>
      'Es posible que la conexión use una ruta indirecta';

  @override
  String get serverPlanWarnProxyBody =>
      'Esta ruta puede pasar por el extranjero. Si usas un proxy con enrutamiento selectivo, configura la conexión directa para api.osmium.org.cn y vuelve a intentarlo.';

  @override
  String get serverPlanWarnSlow => 'Esta ruta tarda en responder';

  @override
  String get serverPlanWarnSlowBody =>
      'Es posible que el inicio de sesión o la carga de la lista de dispositivos tarden más.';

  @override
  String get serverPlanWarnUnavailable =>
      'Conexión no disponible temporalmente';

  @override
  String get serverPlanWarnUnavailableBody =>
      'Puedes cambiar de ruta o guardar tu selección y volver a intentarlo más tarde.';

  @override
  String get serverPlanProceed => 'Seguir usando esta ruta';

  @override
  String get serverPlanBack => 'Volver a elegir';

  @override
  String get serverPlanCancel => 'Cancelar';

  @override
  String get serverPlanSaveError =>
      'Error al guardar la configuración de la ruta. Vuelve a intentarlo.';

  @override
  String get serverPlanBusy =>
      'Finaliza el control remoto antes de cambiar de ruta.';

  @override
  String get serverPlanSummary => 'Ruta de servicio';

  @override
  String get serverPlanMs => 'ms';

  @override
  String get sessionSignOut => 'Cerrar sesión en el sistema al terminar';

  @override
  String get sessionSignOutConfirm =>
      'A partir de esta sesión, Osmium intentará cerrar la sesión de la cuenta del sistema en esta computadora cada vez que termine el control remoto. Los programas abiertos se cerrarán y podrías perder los cambios sin guardar. ¿Activar esta opción?';

  @override
  String get sessionSignOutUnavailable =>
      'Esta conexión no permite cerrar sesión en el sistema al terminar.';

  @override
  String get sessionSignOutPending =>
      'Espera la confirmación de la computadora remota antes de desconectarte.';

  @override
  String get sessionSignOutFailed =>
      'No se pudo cerrar la sesión del sistema. Revisa los permisos del sistema en este equipo.';

  @override
  String get allowSessionClipboard =>
      'Permitir compartir el portapapeles durante el control remoto';

  @override
  String get sessionClipboardScope =>
      'Se aplica tanto si controlas otro dispositivo como si este recibe el control. Al desactivarlo se dejan de sincronizar textos, imágenes y archivos pegados. Se conservan las preferencias de cada dispositivo y la transferencia independiente de archivos sigue disponible.';

  @override
  String get sessionClipboardLocked =>
      'Mientras este dispositivo esté bajo control remoto, solo puedes desactivar el uso compartido. Podrás volver a activarlo al finalizar la sesión.';

  @override
  String get cloudProviderLabel => 'Servicios en la nube de';

  @override
  String get cloudProviderLambda => 'Λ Lambda';

  @override
  String get cloudProviderAnd => 'y';

  @override
  String get cloudProviderAliyun => 'Aliyun';

  @override
  String get hardwareKeyTitle => 'Llave de seguridad física';

  @override
  String get hardwareKeyCreate => 'Agregar llave de seguridad física';

  @override
  String get hardwareKeySignIn =>
      'Iniciar sesión con llave de seguridad física';

  @override
  String get hardwareKeyPick => 'Elegir llave de seguridad física';

  @override
  String get hardwareKeyLabel => 'Nombre de la clave';

  @override
  String get hardwareKeyCreateHelp =>
      'Ingresa la contraseña de inicio de sesión y sigue las indicaciones del sistema para crear una clave en este dispositivo.';

  @override
  String get hardwareKeyNoLocal =>
      'No hay claves disponibles en este dispositivo. Inicia sesión con otro método y agrega una llave de seguridad física en Cuenta y seguridad.';

  @override
  String get hardwareKeyFailed =>
      'Verificación con llave física incompleta. Revisa que el dispositivo sea compatible y tenga configurado el bloqueo de pantalla o usa otro método de inicio de sesión.';

  @override
  String get hardwareKeyAdded =>
      'Llave de seguridad física agregada. Ya puedes usarla para el inicio de sesión rápido.';

  @override
  String get hardwareKeyNameLimit =>
      'Ingresa un nombre de clave de hasta 40 caracteres.';

  @override
  String get termAdmin => 'Solicitar permisos de administrador';

  @override
  String get termAdminHost =>
      'Solicitar permisos de administrador en la terminal actual';

  @override
  String get termAdminPrompt =>
      'Quien controla este equipo solicita permisos de administrador en la terminal actual. Permítelo solo si confías en esa persona. También se necesita autorización del sistema. Escribe exit para regresar a la terminal normal.';

  @override
  String get termAdminInfo =>
      'Seguirás en la misma terminal después de la autorización. En Windows, confirma el permiso del sistema en la computadora remota. En macOS y Linux, sigue las indicaciones de la terminal. Escribe exit para regresar a la terminal normal.';

  @override
  String get termAdminDenied =>
      'El sistema no concedió permiso o el otro dispositivo no admite esta operación.';

  @override
  String get termAdminRequested =>
      'Autorización solicitada. Sigue las indicaciones del sistema.';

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
  String get termList => 'Lista de terminales';

  @override
  String get termLocal => 'Terminal local';

  @override
  String get termNew => 'Nueva terminal';

  @override
  String get termRefresh => 'Actualizar';

  @override
  String get termOpen => 'Abrir';

  @override
  String get termDetach => 'Mantener abierta y regresar';

  @override
  String get termTerminate => 'Finalizar';

  @override
  String get termEndConfirm =>
      'Se cerrará la terminal y se detendrán de inmediato todas las tareas en ejecución. No podrás recuperarlas.';

  @override
  String get termCancel => 'Cancelar';

  @override
  String get termOK => 'Aceptar';

  @override
  String get termEmpty => 'No hay terminales';

  @override
  String get termLoading => 'Obteniendo lista de terminales';

  @override
  String get termDefault => 'Terminal predeterminada';

  @override
  String get termPowerShell => 'PowerShell';

  @override
  String get termCmd => 'Símbolo del sistema';

  @override
  String get termShell => 'Shell del sistema';

  @override
  String get termGit => 'Terminal de Git';

  @override
  String get termGitBash => 'Git Bash';

  @override
  String get termAttached => 'En uso';

  @override
  String get termIdle => 'Abierta en segundo plano';

  @override
  String get termUnavailable =>
      'Terminal no disponible. Verifica que el cifrado y el control de entrada estén activados.';

  @override
  String get termDenied =>
      'El dispositivo remoto no autorizó esta operación de la terminal.';

  @override
  String get termBusy =>
      'La terminal está en uso o se alcanzó el límite de terminales.';

  @override
  String get termWait => 'Esperando confirmación del dispositivo remoto';

  @override
  String get termEnded => 'Esta terminal se desconectó.';

  @override
  String get termTimeout =>
      'Tiempo de confirmación agotado. Vuelve a intentarlo.';

  @override
  String get termOld =>
      'La versión remota solo admite una conexión por terminal. Al cerrar la ventana se cerrará esta terminal.';

  @override
  String get termIdleTime => 'Tiempo de inactividad de la terminal';

  @override
  String get termIdleInfo =>
      'Después de desconectarte, ¿cuánto tiempo puede permanecer inactiva la terminal antes de cerrarse? Elige entre 1 y 10080 minutos. El valor predeterminado es 1440.';

  @override
  String get termMinutes => 'minutos';

  @override
  String get termHours => 'horas';

  @override
  String get termSeconds => 'segundos';

  @override
  String get termRetained =>
      'Tiempo de inactividad antes del cierre automático después de desconectarse';

  @override
  String get termElapsed => 'Tiempo en ejecución';

  @override
  String get termLeft => 'Restante';

  @override
  String get termManage => 'Administrar terminales';

  @override
  String get termBack => 'Volver a la lista';

  @override
  String get termKeys => 'Acciones rápidas';

  @override
  String get termCopy => 'Copiar selección';

  @override
  String get termPaste => 'Pegar';

  @override
  String get termPasteConfirm =>
      'El portapapeles contiene saltos de línea o caracteres de control. Al pegar, podrían ejecutarse comandos de inmediato. ¿Quieres continuar?';

  @override
  String get termClear => 'Limpiar pantalla';

  @override
  String get termInterrupt => 'Interrumpir';

  @override
  String get termUp => 'Comando anterior';

  @override
  String get termDown => 'Comando siguiente';

  @override
  String get termFind => 'Buscar';

  @override
  String get termZoomIn => 'Aumentar tamaño de fuente';

  @override
  String get termZoomOut => 'Reducir tamaño de fuente';

  @override
  String get termResetFont => 'Restablecer tamaño de fuente';

  @override
  String get termKeyboard => 'Teclado';

  @override
  String get termExpired => 'La terminal se cerró. Actualiza la lista.';

  @override
  String get termDefaultInfo =>
      'Usar PowerShell si está disponible y cmd en caso contrario.';

  @override
  String get termQuick => 'Teclas frecuentes';

  @override
  String get termAuth =>
      '¿Permitir que la otra persona administre las terminales de esta computadora? Al desconectarse, seguirán en ejecución hasta que se agote el tiempo de inactividad. Solo los dispositivos autenticados de la misma cuenta podrán volver a conectarse sin confirmación.';

  @override
  String get termLocalInfo =>
      'Administra las terminales que siguen abiertas en esta computadora. Al finalizarlas, se detendrán las tareas en ejecución.';

  @override
  String get termMore => 'Más acciones';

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
  String get termEnter => 'Entrar';

  @override
  String get termSwitch => 'Cambiar de terminal';

  @override
  String get termTooLong =>
      'El contenido supera los 128 KiB. Pégalo por partes.';

  @override
  String get termSession => 'Sesiones de terminal';

  @override
  String get termLocalOnly => 'Administra las terminales en esta computadora.';

  @override
  String get inkMode => 'Anotaciones';

  @override
  String get inkPencil => 'Lápiz';

  @override
  String get inkWatercolor => 'Pincel de acuarela';

  @override
  String get inkCrayon => 'Crayón';

  @override
  String get inkArrow => 'Flecha';

  @override
  String get inkRectangle => 'Rectángulo';

  @override
  String get inkOval => 'Elipse';

  @override
  String get inkErase => 'Borrador';

  @override
  String get inkUndo => 'Deshacer';

  @override
  String get inkRedo => 'Rehacer';

  @override
  String get inkColor => 'Color';

  @override
  String get inkWidth => 'Grosor';

  @override
  String get inkClear => 'Borrar todas las anotaciones';

  @override
  String get inkClose => 'Finalizar anotaciones';

  @override
  String get inkShared => 'Visibles en el dispositivo remoto';

  @override
  String get inkPrivate => 'Solo visibles para mí';

  @override
  String get inkThrough => 'Permitir clics a través de las anotaciones';

  @override
  String get inkDraw => 'Seguir dibujando';

  @override
  String get inkMove => 'Mover barra de herramientas';

  @override
  String get inkTools => 'Pinceles y formas';

  @override
  String get inkLocalOnly =>
      'Por ahora las anotaciones solo se ven en este dispositivo.';

  @override
  String get steamAccount => 'Iniciar sesión o cambiar de cuenta de Steam';

  @override
  String get steamSwitch => 'Elegir cuenta e iniciar';

  @override
  String get steamGuest =>
      'Se abrirá el selector de cuentas de Steam en la computadora de destino. Si hace falta y Steam está inactivo, se reiniciará. Inicia sesión temporalmente solo en computadoras de confianza. Selecciona “Agregar cuenta”, desmarca “Recordarme” y escanea el código QR con la app de Steam en tu celular. Desconectar el control remoto no cierra la sesión de Steam. Ciérrala manualmente antes de terminar.';

  @override
  String get steamLibrary => 'Biblioteca de Steam';

  @override
  String get steamLibraryHint =>
      'Ver los juegos y programas de Steam instalados en dispositivos Windows';

  @override
  String get steamSearch => 'Buscar por nombre o ID de app de Steam';

  @override
  String get steamRefresh => 'Volver a buscar';

  @override
  String get steamInstalled => 'Instalado';

  @override
  String get steamAdded => 'Agregado';

  @override
  String get steamSelect => 'Elegir app';

  @override
  String get steamAdd => 'Agregar al inicio rápido';

  @override
  String get steamEmpty => 'No se encontraron apps instaladas que coincidan.';

  @override
  String get steamPartial =>
      'No se puede acceder a algunas bibliotecas. Se muestran las demás apps.';

  @override
  String get steamMissing =>
      'No se encontró Steam. Instálalo primero en la computadora de destino.';

  @override
  String get steamGameMissing =>
      'La app no está en la computadora de destino. Vuelve a buscar en la biblioteca de Steam.';

  @override
  String get steamOfflineHost =>
      'El dispositivo está desconectado. No se puede leer la biblioteca de Steam.';

  @override
  String get steamNotSupported =>
      'Actualiza Osmium en la computadora Windows de destino a una versión compatible con la biblioteca de Steam.';

  @override
  String get steamUnavailable =>
      'No se pueden leer los datos de Steam. Vuelve a intentarlo más tarde.';

  @override
  String get steamDisabled =>
      'Activa el inicio rápido en la computadora Windows de destino y verifica que hayas iniciado sesión con la misma cuenta.';

  @override
  String get steamBusy =>
      'Hay un programa en ejecución o actualizándose en Steam. Ciérralo o espera a que termine la actualización en la computadora de destino antes de cambiar de modo.';

  @override
  String get steamRestart =>
      'No se puede cambiar de modo de forma segura. Sal de Steam normalmente en la computadora de destino y vuelve a intentarlo.';

  @override
  String get accountPickerTitle => 'Cambiar de cuenta';

  @override
  String get accountPickerAdd => 'Agregar cuenta';

  @override
  String get accountPickerCurrent => 'Cuenta actual';

  @override
  String get accountPickerSwitch => 'Cambiar';

  @override
  String get accountPickerRemove => 'Quitar de este dispositivo';

  @override
  String get accountPickerForget =>
      'Si la quitas, tendrás que volver a iniciar sesión. Se conservarán la cuenta y los datos de la nube.';

  @override
  String get accountPickerFailed =>
      'No se puede verificar la cuenta o guardar los datos de inicio de sesión. Vuelve a intentarlo más tarde.';

  @override
  String get accountPickerBusy =>
      'Finaliza primero el control remoto o la operación de cuenta en curso.';

  @override
  String get accountPickerExpired =>
      'La sesión ya no es válida. Vuelve a iniciar sesión.';

  @override
  String get accountPickerNoEmail => 'Sin correo vinculado';

  @override
  String get accountPickerEmpty =>
      'No hay otras cuentas guardadas en este dispositivo.';

  @override
  String get steamOfflineUnavailable =>
      'No se pudo confirmar que Steam esté en modo sin conexión. Inicia sesión en la computadora de destino y completa las actualizaciones del juego.';

  @override
  String get steamInvalidClient =>
      'No se pudo verificar la firma de Valve en el cliente de Steam. Se canceló el inicio.';

  @override
  String get steamTitle => 'Modo de inicio de Steam';

  @override
  String get steamGlobal => 'Modo de inicio global';

  @override
  String get steamSpecific => 'Modo de inicio de esta app';

  @override
  String get steamInherit => 'Usar la configuración global';

  @override
  String get steamAsk => 'Preguntar siempre';

  @override
  String get steamOnline => 'Iniciar en línea';

  @override
  String get steamOffline => 'Iniciar sin conexión';

  @override
  String get steamRemember => 'Recordar la elección para esta app';

  @override
  String get steamNote =>
      'Cambiar de modo puede requerir reiniciar Steam. Para iniciar sin conexión, inicia sesión y completa las actualizaciones antes. Algunas apps requieren verificación en línea de todos modos.';

  @override
  String get steamPolicyHint =>
      'Se comparte entre todos los dispositivos de la cuenta. La configuración de cada app tiene prioridad sobre la global.';

  @override
  String get steamSettings => 'Configuración de inicio de Steam';

  @override
  String get steamOverrides => 'Apps con configuración propia';

  @override
  String get steamSaveFailed =>
      'No se puede sincronizar la configuración de inicio de Steam. Vuelve a intentarlo más tarde.';

  @override
  String get steamChoose => 'Elegir modo de inicio';

  @override
  String get steamConfirm => 'Confirmar';

  @override
  String get steamCancel => 'Cancelar';

  @override
  String get steamBack => 'Regresar';

  @override
  String get steamNext => 'Página siguiente';

  @override
  String get steamPrevious => 'Página anterior';

  @override
  String get steamManage => 'Administrar';

  @override
  String get steamLaunch => 'Iniciar';

  @override
  String get steamPublisher => 'Distribuidor';

  @override
  String get steamVersion => 'Versión del archivo';

  @override
  String get steamBuild => 'Número de compilación de Steam';

  @override
  String get steamSize => 'Tamaño de la instalación';

  @override
  String get steamId => 'ID de la app';

  @override
  String get steamAbout => 'Descripción';

  @override
  String get steamCommunity => 'Centro de la comunidad';

  @override
  String get steamWorkshop => 'Workshop';

  @override
  String get steamOpenWorkshop => 'Abrir Workshop en Steam';

  @override
  String get steamNoWorkshop => 'Esta app no es compatible con Steam Workshop.';

  @override
  String get steamNoDescription =>
      'La descripción de la tienda no está disponible. Puedes intentar iniciar la app.';

  @override
  String get steamUnknown => 'Sin datos';

  @override
  String get steamAuthHint =>
      'Si necesitas iniciar sesión o elegir una opción de inicio, hazlo en la ventana de Steam de la computadora de destino.';

  @override
  String get steamTarget => 'Computadora de destino';

  @override
  String get steamNoHost =>
      'No hay computadoras Windows en línea con el inicio rápido activado.';

  @override
  String get steamLoading => 'Leyendo la biblioteca de Steam';

  @override
  String get steamOpenError =>
      'No se puede abrir el vínculo. Vuelve a intentarlo más tarde.';

  @override
  String get steamDetails => 'Ver detalles';

  @override
  String get steamAlreadyAdded =>
      'Esta app ya está en el inicio rápido de esta computadora.';

  @override
  String get steamSaved => 'Guardado';

  @override
  String get crashReporting =>
      'Enviar reportes de errores y cierres inesperados';

  @override
  String get crashReportingHint =>
      'Al iniciar sesión, se envían al administrador el UID de la cuenta, el método de inicio de sesión, el texto original de la excepción, la pila de llamadas y el entorno de ejecución. Al desactivar esta opción se borran los reportes pendientes.';

  @override
  String get crashReportingFailed =>
      'No se puede guardar la configuración de reportes. Revisa los permisos de almacenamiento local.';

  @override
  String get factorPassword => 'Contraseña de inicio de sesión';

  @override
  String get factorOtp => 'Código de 6 dígitos de la app de autenticación';

  @override
  String get factorFailed =>
      'Verificación incompleta. Vuelve a intentarlo más tarde.';

  @override
  String get factorPhoneTitle => 'Confirmar inicio de sesión en el celular';

  @override
  String get factorPhoneDenied => 'Inicio de sesión rechazado.';

  @override
  String get factorPhoneExpired =>
      'La solicitud de confirmación venció. Vuelve a iniciar sesión.';

  @override
  String get factorPhoneDisable => 'Desactivar confirmación en el celular';

  @override
  String get factorPhoneDisabled => 'Confirmación en el celular desactivada.';

  @override
  String get factorPhoneConfirm => 'Confirmar';

  @override
  String get factorPhoneSeconds => 'Tiempo restante';

  @override
  String get factorPhoneUseCode => 'Usar la app de autenticación';

  @override
  String get hardwareKeyCancel => 'Cancelar';

  @override
  String get hardwareKeyLinuxHint =>
      'Conecta una llave de seguridad FIDO2. Si se te solicita, ingresa el PIN y toca la llave. Si tiene lector de huellas integrado, puedes dejar el PIN en blanco.';

  @override
  String get hardwareKeyLinuxPin => 'PIN de la llave de seguridad (opcional)';

  @override
  String get hardwareKeyLinuxFailed =>
      'No se puede usar la llave de seguridad. Verifica que libfido2 esté instalado y que solo haya conectada una llave FIDO2 compatible con la verificación de usuario. Vuelve a intentarlo.';

  @override
  String get factorPhoneSend => 'Enviar al celular para confirmar';

  @override
  String get factorPhoneInstructions =>
      'Abre Osmium en el celular vinculado, revisa el dispositivo que solicita el acceso, ingresa los siguientes dígitos y confirma.';

  @override
  String get factorPhoneWaiting => 'Esperando confirmación del celular';

  @override
  String get factorEmailSend => 'Recibir código por correo';

  @override
  String get factorEmailCode => 'Código de verificación por correo';

  @override
  String get factorEmailSent =>
      'Ingresa el código de 6 dígitos del siguiente correo';

  @override
  String get factorEmailRetry => 'Reenviar código por correo';

  @override
  String get factorEmailWrong => 'El código del correo no es válido o venció.';

  @override
  String get factorEmailExisting => 'Usar el código que ya recibí por correo';

  @override
  String get factorPhoneSetupOnMobile =>
      'Vincula un celular desde Cuenta y seguridad en la app móvil.';

  @override
  String get factorPhoneManage => 'Administrar confirmación en el celular';

  @override
  String get feedbackTitle => 'Reportar un problema';

  @override
  String get feedbackSuggest => 'Sugerir una función';

  @override
  String get feedbackNew => 'Escribir un comentario';

  @override
  String get feedbackMine => 'Mis comentarios';

  @override
  String get feedbackUpdate => 'Agregar detalles a la publicación original';

  @override
  String get feedbackUpload => 'Subir y continuar';

  @override
  String get feedbackLatest => 'Subir el último registro';

  @override
  String get feedbackLocal =>
      'Registros locales de control remoto (hasta 6, 10 MB en total)';

  @override
  String get feedbackHint =>
      'Al continuar, se subirán los registros completos de las sesiones seleccionadas. Solo tú y los administradores podrán verlos. Se ocultarán las IP públicas y se conservarán las IP privadas y el resto del contenido. En la página de comentarios podrás revisarlos antes de adjuntarlos a una publicación nueva o existente.';

  @override
  String get feedbackSizeExceeded =>
      'La selección supera los 10 MB. Selecciona menos registros y vuelve a intentarlo.';

  @override
  String get feedbackLegacy => 'Registro antiguo, cuenta sin verificar';

  @override
  String get feedbackHost => 'Dispositivo controlado';

  @override
  String get feedbackController => 'Dispositivo de control';

  @override
  String get feedbackEmpty =>
      'No hay registros de control remoto disponibles en este dispositivo. Puedes escribir un comentario directamente.';

  @override
  String get feedbackManual =>
      'Puedes iniciar sesión en Osmium desde la página de comentarios. Para adjuntar registros locales, inicia sesión primero en el servidor oficial desde la app.';

  @override
  String get feedbackOpenFailed =>
      'No se puede abrir la página de comentarios. Vuelve a intentarlo o inicia sesión manualmente para enviar un comentario sin registros.';

  @override
  String get feedbackWeb => 'Iniciar sesión manualmente';

  @override
  String get feedbackReadFailed =>
      'No se pueden leer los registros locales. Puedes escribir tu comentario directamente.';

  @override
  String get superScreen => 'Superpantalla';

  @override
  String get superScreenStart => 'Activar Superpantalla';

  @override
  String get superScreenAdjust => 'Ajustar Superpantalla';

  @override
  String get superScreenExit => 'Salir de Superpantalla';

  @override
  String get superScreenHint =>
      'Solo se usará la pantalla virtual. La pantalla física de la computadora remota quedará en negro y podría encenderse brevemente al cambiar la configuración. Al salir o desconectarse se restaurará la distribución original. Solo para dispositivos de la misma cuenta. Admite de 30 a 240 Hz y hasta 144 Hz en 4K.';

  @override
  String get superScreenLocal => 'Pantalla de este dispositivo';

  @override
  String get superScreenPreset =>
      'Elige una configuración predefinida o personalízala a continuación';

  @override
  String get superScreenInvalid =>
      'Ingresa dimensiones pares de 320 a 3840 píxeles. El lado corto admite hasta 2160. Usa de 30 a 240 Hz sin superar la tasa de píxeles de 4K a 144 Hz.';

  @override
  String get aBXYFaceSwapActive => 'Intercambio de botones A/B y X/Y activado';

  @override
  String get about => 'Acerca de';

  @override
  String get absoluteMouseMode => 'Modo de mouse absoluto';

  @override
  String get accessCode => 'Ingresa el código de control remoto';

  @override
  String get accessCodeLabel => 'Código de control remoto';

  @override
  String get accessDeniedWhileReadingTheTargetFolder =>
      'No tienes permiso para acceder a esa carpeta en la computadora de destino.';

  @override
  String get accessSecurity => 'Acceso y seguridad';

  @override
  String get accessibility => 'Accesibilidad';

  @override
  String get accessibilityPermissionHint =>
      'En Configuración del Sistema → Accesibilidad, permite que Osmium controle el teclado y el mouse.';

  @override
  String accessibleFoldersHint(Object folders) {
    return 'Acceso a $folders y sus subcarpetas.';
  }

  @override
  String get accessibleRootHint =>
      'El acceso incluye el directorio raíz y los discos externos montados, salvo ciertos directorios virtuales del sistema.';

  @override
  String get account => 'Administración de la cuenta';

  @override
  String accountActionPrompt(Object action) {
    return '¿$action la cuenta?';
  }

  @override
  String get accountEmail => 'Correo de la cuenta';

  @override
  String get accountLinkedElsewhere =>
      'Esta cuenta ya está vinculada a otra cuenta de Osmium.';

  @override
  String get accountLockedHint =>
      'La cuenta tiene activado el bloqueo de seguridad. Desbloquéala primero.';

  @override
  String get accountRequiredForSession =>
      'Para iniciar el control remoto debes haber iniciado sesión con una cuenta activa y sin restricciones. El dispositivo controlado no necesita iniciar sesión.';

  @override
  String get accountSecurity => 'Cuenta y seguridad';

  @override
  String get accountSecurityLock => 'Bloqueo de seguridad de la cuenta';

  @override
  String get accountServiceUnavailable =>
      'No se puede conectar con el servicio de cuentas';

  @override
  String get actionCancel => 'Cancelar';

  @override
  String get actionConfirm => 'Aceptar';

  @override
  String get actionContinue => 'Continuar';

  @override
  String get actionDelete => 'Eliminar';

  @override
  String get actionFailedTryAgain =>
      'Error en la operación. Vuelve a intentarlo.';

  @override
  String get actionOk => 'Aceptar';

  @override
  String get actionRemove => 'Quitar';

  @override
  String get actionRetry => 'Volver a intentar';

  @override
  String get actionSave => 'Guardar';

  @override
  String get active => ' (Activo)';

  @override
  String get activeLabel => 'Estado normal';

  @override
  String get activityMonitor => 'Monitor de Actividad';

  @override
  String get add => 'Agregar';

  @override
  String get addAndManage => 'Agregar y administrar';

  @override
  String get addApp => 'Agregar programa';

  @override
  String get addDisplay => 'Agregar pantalla extendida';

  @override
  String get addFolder => 'Agregar carpeta';

  @override
  String get addMapping => 'Agregar mapeo de puertos';

  @override
  String get addPermissionHint =>
      'Haz clic en + debajo de la lista de permisos para agregar la app. Reinicia Osmium para aplicar el permiso de grabación de pantalla.';

  @override
  String get addQuickLaunchApp => 'Agregar programa al inicio rápido';

  @override
  String get addRule => 'Agregar regla';

  @override
  String get advancedOptions => 'Opciones avanzadas';

  @override
  String get afterEachSession => 'Renovar al finalizar cada sesión';

  @override
  String get allComputers => 'Todas las computadoras';

  @override
  String get allow => 'Permitir';

  @override
  String get allowCaptureSettingsDuringSession =>
      'Permitir cambios en la configuración de captura durante el control remoto';

  @override
  String get allowControllerFileTransfers =>
      'Permitir que el dispositivo de control transfiera archivos';

  @override
  String get allowFileTransfersBetweenMyDevices =>
      'Permitir que los dispositivos de la misma cuenta transfieran archivos';

  @override
  String get allowKeyboardAndMouseControl =>
      'Autorizar control con teclado y mouse';

  @override
  String get allowScreenRecording => 'Autorizar grabación de pantalla';

  @override
  String get macPermissionHelp => '¿Ya lo activaste y sigue sin funcionar?';

  @override
  String get macPermissionRepairHint =>
      'En Configuración del Sistema → Privacidad y seguridad, selecciona “Grabación de pantalla y audio del sistema” para grabar la pantalla y “Accesibilidad” para controlar el teclado y el mouse.\n\nEs posible que los permisos otorgados correspondan a otra copia. Si modificaste la app o cambiaste su firma, instala primero la versión con la firma original en Aplicaciones. Haz clic en “-” para quitar la entrada anterior de Osmium. Haz clic en “+” para agregar la app actual y activa los permisos. Cierra por completo todas las copias y abre la que acabas de autorizar.';

  @override
  String get macPermissionInstallHint =>
      'Copia Osmium en Aplicaciones y cierra la copia actual. Después, ábrelo desde Aplicaciones y concede los permisos.';

  @override
  String get revealCurrentApp => 'Mostrar esta app en el Finder';

  @override
  String get allowLabel => 'Permitir acceso';

  @override
  String get allowMapping => 'Permitir mapeo';

  @override
  String get allowMyDevicesToAccessThisFolder =>
      'Permitir que los dispositivos de la misma cuenta accedan a esta carpeta';

  @override
  String get allowOpenAtLoginInSystemSettings =>
      'Permite que se abra al iniciar sesión en Configuración del Sistema.';

  @override
  String get allowPortMapping => '¿Permitir el mapeo de puertos?';

  @override
  String get allowPrivacyScreen => 'Permitir pantalla de privacidad';

  @override
  String get allowQuickLaunch => 'Permitir el inicio rápido de programas';

  @override
  String get allowRemoteAssist =>
      'Permitir que otras personas brinden asistencia remota';

  @override
  String get allowRemoteInputControl =>
      'Permitir control remoto con teclado, mouse y control de juego';

  @override
  String get allowRemotePowerControlFromSameAccount =>
      'Permitir que los dispositivos de la misma cuenta enciendan, apaguen o reinicien este equipo de forma remota';

  @override
  String get allowRemoteShellAssistance =>
      '¿Permitir asistencia remota por shell?';

  @override
  String get allowViewingOnly => 'Permitir solo vista';

  @override
  String get alternateSignInHint =>
      'Puedes seguir usando el correo, un código QR o una clave de inicio de sesión.';

  @override
  String get appReadyForRemoteControl =>
      'Programa en primer plano. Iniciando control remoto…';

  @override
  String get appUpgradeRequired =>
      'Esta versión del cliente se desactivó. Actualiza a la última versión.';

  @override
  String get appearance => 'Tema';

  @override
  String get audio => 'Sonido';

  @override
  String get audioInput => 'Audio y entrada';

  @override
  String get audioOn => 'Sonido activado';

  @override
  String get audioPermissions => 'Sonido y permisos';

  @override
  String get authenticatingFileChannel => 'Autenticando el canal de archivos';

  @override
  String get authorizationExpired => 'La autorización venció';

  @override
  String get authorizationTimedOutPleaseTryAgain =>
      'Se agotó el tiempo para autorizar el inicio de sesión. Vuelve a intentarlo.';

  @override
  String get authorizationWasnTCompletedPleaseTryAgain =>
      'Autorización incompleta. Vuelve a intentarlo.';

  @override
  String get authorizeRemoteAccess => 'Autorizar conexión remota';

  @override
  String get authorizeRemoteAccess1PermissionNeeded =>
      'Autorizar conexión remota (falta 1 permiso)';

  @override
  String get authorizeRemoteAccess2PermissionsNeeded =>
      'Autorizar conexión remota (faltan 2 permisos)';

  @override
  String get auto => 'Automático';

  @override
  String get autoAdjustBitrate =>
      'Usar automáticamente la tasa de bits recomendada';

  @override
  String get autoGeneratedOrCustomUsername => 'Genera un nombre o escríbelo';

  @override
  String get autoLabel => 'Selección automática';

  @override
  String automaticOrByteRange(Object min, Object max) {
    return '0 para automático o entre $min y $max bytes';
  }

  @override
  String get automationPermissionHint =>
      'En los permisos de Automatización de Configuración del Sistema, permite que Osmium controle System Events.';

  @override
  String get av1HardwareUnsupported =>
      'Esta Mac no admite decodificación AV1 por hardware. Cambia el formato de codificación en Configuración.';

  @override
  String get av1Unavailable => 'AV1 (no disponible)';

  @override
  String get avatar => 'Foto de perfil';

  @override
  String get avatarChangeCooldown =>
      'Acabas de cambiar la foto de perfil. Vuelve a intentarlo más tarde.';

  @override
  String avatarRetry(Object remaining) {
    return 'Espera $remaining antes de volver a cambiar la foto de perfil.';
  }

  @override
  String get avatarReviewApproved => 'Foto de perfil aprobada y actualizada.';

  @override
  String get avatarReviewRejected =>
      'La foto de perfil no pasó la revisión. Consulta el centro de mensajes.';

  @override
  String get avatarReviewRejectedBody =>
      'La foto que enviaste no se aprobó. Se conserva la anterior. Elige una imagen estática nítida que cumpla las normas de la comunidad y súbela desde la configuración de la cuenta.';

  @override
  String get avatarReviewRejectedTitle => 'Foto de perfil no aprobada';

  @override
  String get avatarReviewUnavailable =>
      'La revisión de fotos de perfil no está disponible. Vuelve a subir la foto más tarde.';

  @override
  String get avatarSizeOrFormatError =>
      'La foto de perfil no es válida o supera el tamaño máximo.';

  @override
  String get avatarZoom => 'Zoom de la foto de perfil';

  @override
  String get back => 'Regresar';

  @override
  String get beingControlled => 'Equipo local bajo control remoto';

  @override
  String get blacklistedByHost =>
      'La cuenta del dispositivo remoto te bloqueó. No puedes iniciar el control remoto.';

  @override
  String blankUsesDefault(Object defaultValue) {
    return 'Dejar en blanco para usar el valor predeterminado ($defaultValue)';
  }

  @override
  String get block => 'Bloquear';

  @override
  String get blockController => 'Bloquear a quien controla el equipo…';

  @override
  String get blockTheCurrentController =>
      '¿Bloquear a quien controla el equipo ahora?';

  @override
  String get blocklist => 'Usuarios bloqueados';

  @override
  String get blocklistIsEmpty => 'No hay usuarios bloqueados';

  @override
  String get bossKey => 'Método abreviado para ocultar la ventana';

  @override
  String get bossKeyCaptureHint => 'Presiona la combinación de teclas…';

  @override
  String get bossKeyConflict =>
      'Coincide con un método abreviado de sesión integrado';

  @override
  String get bossKeyInvalid =>
      'Usa una tecla modificadora con A-Z, 0-9 o F1-F24.';

  @override
  String get bossKeyRegisterFailed =>
      'No se puede registrar el método abreviado. Elige otra combinación.';

  @override
  String get bossKeyResetDefault => 'Restablecer valores predeterminados';

  @override
  String get bossKeyShortcutTitle =>
      'Configurar método abreviado para ocultar la ventana';

  @override
  String get bounceDockIconOnConnection => 'Avisar en el Dock al conectar';

  @override
  String get browserVerificationHint =>
      'Osmium continuará el inicio de sesión cuando completes la verificación en el navegador.';

  @override
  String get buttonA => 'Botón A';

  @override
  String get buttonB => 'Botón B';

  @override
  String get buttonX => 'Botón X';

  @override
  String get buttonY => 'Botón Y';

  @override
  String get bypassLocalProxy => 'Omitir el proxy local';

  @override
  String byteCount(Object count) {
    return '$count bytes';
  }

  @override
  String get canTFindOsmiumInTheList => '¿No encuentras Osmium en la lista?';

  @override
  String get canTStartTheMicrophone => 'No se puede iniciar el micrófono.';

  @override
  String get cancel => 'Cancelar detección';

  @override
  String get cancelLabel => 'Cancelar conexión';

  @override
  String get cannotAccessThisFolderChooseAnotherFolder =>
      'No se puede acceder a esta carpeta. Elige otra.';

  @override
  String get cannotConnectToThisDeviceItself =>
      'No puedes conectar este dispositivo consigo mismo.';

  @override
  String get cannotEstablishAnEncryptedFileChannel =>
      'No se puede establecer un canal de archivos cifrado.';

  @override
  String get cannotReadFolder => 'No se puede leer esta carpeta.';

  @override
  String get captureEncoding => 'Captura y codificación';

  @override
  String get captureGamepadInBackground =>
      'Mantener activo el control de juego cuando la ventana pierda el foco';

  @override
  String get captureLocalCursor => 'Capturar el puntero del mouse local';

  @override
  String get capturePolicy => 'Parámetros de captura';

  @override
  String get captureSecurity => 'Captura y seguridad';

  @override
  String get captureSystemKeys => 'Capturar métodos abreviados del sistema';

  @override
  String get change => 'Modificar';

  @override
  String get changeAvatar => 'Cambiar foto de perfil';

  @override
  String get changeEmail => 'Cambiar correo electrónico';

  @override
  String get changeImage => 'Cambiar imagen';

  @override
  String characterLimit(Object max) {
    return 'Hasta $max caracteres';
  }

  @override
  String get checkForUpdates => 'Buscar actualizaciones';

  @override
  String get checkRemoteAccessAgain => 'Volver a verificar la conexión remota';

  @override
  String get checkTheSignInDetailsBeforeConfirming =>
      'Revisa los datos de inicio de sesión antes de confirmar.';

  @override
  String get checking => 'Verificando…';

  @override
  String get chooseADeviceToUseAsADisplay =>
      'Elige el dispositivo que usarás como pantalla extendida.';

  @override
  String get chooseAJpgPngOrBmpImageUp =>
      'No se puede importar la imagen. Elige un archivo JPG, PNG o BMP de hasta 64 MB.';

  @override
  String get chooseAppOrFolder =>
      'Selecciona o ingresa primero la carpeta de destino y la ruta del programa.';

  @override
  String get chooseFolder => 'Elegir carpeta';

  @override
  String get chooseImage => 'Elegir imagen';

  @override
  String get chooseSaveLocation => 'Elegir dónde guardar';

  @override
  String get clear => 'Borrar registro';

  @override
  String get clearBinding => 'Borrar asignación';

  @override
  String get clearRecentConnections =>
      '¿Borrar el historial de conexiones recientes?';

  @override
  String get clientUpdateRequired => 'Actualiza el cliente';

  @override
  String get clipboard => 'Portapapeles';

  @override
  String get clipboardFileDirection =>
      'Dirección de transferencia de archivos del portapapeles';

  @override
  String get clipboardLimitMib => 'Tamaño máximo del portapapeles (MiB)';

  @override
  String clipboardReadyToPaste(Object name) {
    return 'Archivo listo para pegar: $name';
  }

  @override
  String get clipboardSizeLimit => 'Tamaño máximo del portapapeles';

  @override
  String get clipboardSync => 'Estado de sincronización del portapapeles';

  @override
  String get clipboardSyncCanceled =>
      'Sincronización del portapapeles cancelada';

  @override
  String get clipboardSyncDenied =>
      'El dispositivo remoto no permite sincronizar el portapapeles.';

  @override
  String get clipboardSyncDisabled => 'Portapapeles desactivado';

  @override
  String get clipboardSyncEnabled => 'Sincronización del portapapeles activada';

  @override
  String get clipboardSyncFailed => 'Error al sincronizar el portapapeles';

  @override
  String get clipboardSyncHint =>
      'El texto, las imágenes y otros contenidos que no sean archivos no se podrán pegar si superan el límite.';

  @override
  String get clipboardSyncPaused => 'Sincronización del portapapeles en pausa';

  @override
  String get clipboardSyncPending =>
      'Activada aquí, pendiente de confirmación remota';

  @override
  String clipboardSyncStatusLabel(Object prefix) {
    return '${prefix}Mostrar estado de sincronización del portapapeles';
  }

  @override
  String get clipboardSyncedFromHost =>
      'Portapapeles sincronizado desde el dispositivo remoto';

  @override
  String get clipboardSyncedToHost =>
      'Portapapeles sincronizado con el dispositivo remoto';

  @override
  String get clipboardTooLargeToPaste =>
      'El contenido del portapapeles es demasiado grande para pegarlo.';

  @override
  String get clipboardTransferFailed => 'Portapapeles sin sincronizar';

  @override
  String get closeAndDisconnect => 'Cerrar y desconectar';

  @override
  String get closeRemoteWindowPrompt =>
      'Al cerrar la ventana se interrumpirá esta conexión remota.';

  @override
  String get closeTheFileTransferWindowAndTryAgain =>
      'No se puede abrir la ventana de transferencia de archivos. Ciérrala y vuelve a intentarlo.';

  @override
  String get closeTheRemoteWindow => '¿Cerrar la ventana de control remoto?';

  @override
  String get cloudRelayConnectionTimedOut =>
      'Tiempo agotado al conectar con el servidor de retransmisión en la nube';

  @override
  String get cloudRelayOnly => 'Usar solo retransmisión en la nube';

  @override
  String get code => 'Código de verificación:';

  @override
  String get codeConfirmation => 'Código y confirmación en este dispositivo';

  @override
  String get commandKeyMapping => 'Asignación de la tecla Comando';

  @override
  String get compact => 'Básico';

  @override
  String get completeYourAccountSecuritySetup =>
      'Completa los datos de seguridad de tu cuenta';

  @override
  String get confirm => 'Confirmar y agregar';

  @override
  String get confirmBeforeClosingARemoteWindow =>
      'Pedir confirmación antes de cerrar la ventana de control remoto';

  @override
  String get confirmPassword => 'Confirmar contraseña';

  @override
  String get confirmPasswordLabel => 'Confirmar contraseña de la cuenta';

  @override
  String get confirmRecoveryEmail => 'Confirmar correo de recuperación';

  @override
  String get confirmSignInOnYourPhone =>
      'Confirma el inicio de sesión en tu celular.';

  @override
  String get confirmUpload => 'Confirmar y subir';

  @override
  String get confirmationTimedOut => 'Tiempo de confirmación agotado.';

  @override
  String get connect => 'Conectar';

  @override
  String get connectADeviceToAddAMapping =>
      'Conéctate al dispositivo para agregar reglas de mapeo de puertos.';

  @override
  String get connectAsDisplay => 'Conectar como pantalla extendida';

  @override
  String get connectDevice => 'Iniciar asistencia';

  @override
  String get connectToADeviceToEnableMappings =>
      'Conéctate al dispositivo antes de activar el mapeo.';

  @override
  String get connected => 'Conectado';

  @override
  String connectedCount(Object count) {
    return 'Pantallas conectadas: $count';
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
      'Conectando al servidor de retransmisión en la nube';

  @override
  String connectionException(Object error) {
    return 'Problema de conexión: $error';
  }

  @override
  String get connectionFailed => 'Error de conexión';

  @override
  String get connectionLost => 'Conexión interrumpida';

  @override
  String get connectionPromptsOff =>
      'Ventana de confirmación de acceso desactivada';

  @override
  String get connectionPromptsOn =>
      'Ventana de confirmación de acceso activada';

  @override
  String connectionRejectedReason(Object reason) {
    return 'Conexión rechazada - $reason';
  }

  @override
  String get ipv6Direct => 'Conexión directa por IPv6';

  @override
  String get ipv6DirectHint =>
      'Para usar IPv6 en nuevas conexiones directas, actívalo en ambos dispositivos. La opción predeterminada es P2P por IPv4. En la red local siempre se usa IPv4.';

  @override
  String get conservativeNatPunch => 'Modo conservador de perforación de NAT';

  @override
  String get constantFrameRateHint =>
      'Mantiene los FPS seleccionados aunque la imagen esté fija.';

  @override
  String get contactingTheHost => 'Contactando al equipo de destino';

  @override
  String get continueLabel => 'Siguiente';

  @override
  String get controlling => 'Controlando';

  @override
  String get controlCenter => 'Centro de control';

  @override
  String get controlPartnerDevice =>
      'Controlar otro dispositivo de forma remota';

  @override
  String get controlThisDevice => 'Controlar este equipo de forma remota';

  @override
  String get controller => 'Elegir control de juego';

  @override
  String controllerAndHost(Object controller, Object host) {
    return '$controller controla $host de forma remota';
  }

  @override
  String get controllerBehavior => 'Comportamiento del control de juego';

  @override
  String get controllerHostOnly => 'Solo de controlador → controlado';

  @override
  String get copied => 'Copiado ✓';

  @override
  String get copyAndPasteBothWays => 'Copiar y pegar en ambas direcciones';

  @override
  String get copyClose => 'Copiar y cerrar';

  @override
  String get copyDeviceId => 'Copiar código de identificación';

  @override
  String get copySetupKey => 'Copiar clave de configuración';

  @override
  String get copyShare => 'Copiar y compartir';

  @override
  String get couldNotChangeThisMacosSetting =>
      'No se puede cambiar esta configuración de macOS.';

  @override
  String get couldNotCheckForUpdates => 'No se pueden buscar actualizaciones.';

  @override
  String get couldNotConnectToCloudRelay =>
      'Error al conectar con el servidor de retransmisión en la nube';

  @override
  String get couldNotConnectToTheRemoteDevice =>
      'No se puede establecer una conexión de control remoto.';

  @override
  String get couldNotGenerateQrCode => 'No se puede generar el código QR.';

  @override
  String get couldNotGetTheTwoStepVerificationKey =>
      'No se puede obtener la clave de verificación en dos pasos.';

  @override
  String get couldNotLoadHistory => 'No se pueden obtener los registros.';

  @override
  String get couldNotLoadTheNativeEngine =>
      'No se puede cargar el componente de control remoto. Vuelve a abrir Osmium e inténtalo de nuevo.';

  @override
  String get couldNotOpenBrowser => 'No se puede abrir el navegador.';

  @override
  String get couldNotOpenFileTransfer =>
      'No se puede abrir la ventana de transferencia de archivos.';

  @override
  String get couldNotOpenSessionWindow =>
      'No se puede abrir la ventana de control remoto.';

  @override
  String get couldNotOpenSystemSettings =>
      'No se puede abrir la configuración del sistema.';

  @override
  String get couldNotOpenTheFolderPicker =>
      'No se puede abrir la ventana de selección de carpeta.';

  @override
  String get couldNotOpenTheLink => 'No se puede abrir el vínculo.';

  @override
  String get couldNotReadAppVersion =>
      'No se puede leer la versión del programa.';

  @override
  String get couldNotReadHostPermissionsTryAgain =>
      'No se pueden consultar los permisos de control remoto. Vuelve a intentarlo.';

  @override
  String get couldNotReadImage => 'No se puede leer la imagen.';

  @override
  String get couldNotReadImageChooseADifferentImage =>
      'No se puede leer la imagen seleccionada. Elige otra y vuelve a intentarlo.';

  @override
  String get couldNotSignOutThisDevice =>
      'Error al cerrar la sesión del dispositivo';

  @override
  String get couldNotStartLinking => 'No se puede iniciar la vinculación.';

  @override
  String get couldNotStartTheExtendedDisplayStream =>
      'El equipo remoto no pudo iniciar la transmisión de la pantalla extendida.';

  @override
  String get couldnTCreateTheLoginKey =>
      'Error al crear la clave de inicio de sesión';

  @override
  String get couldnTFindTheAccount => 'Error al buscar la cuenta';

  @override
  String get couldnTGetTheLoginKey =>
      'Error al obtener la clave de inicio de sesión';

  @override
  String get couldnTLoadLinkedPlatformAccounts =>
      'Error al obtener los datos de las cuentas externas vinculadas';

  @override
  String get couldnTLoadQuickLaunchApps =>
      'Error al obtener la lista de inicio rápido';

  @override
  String get couldnTLoadTheAccount => 'Error al obtener los datos de la cuenta';

  @override
  String get couldnTLoadTheDeviceList =>
      'Error al obtener la lista de dispositivos';

  @override
  String get couldnTRemoveTheLoginKey =>
      'Error al quitar la clave de inicio de sesión';

  @override
  String get couldnTRemoveTheRecoveryEmail =>
      'Error al quitar el correo de recuperación';

  @override
  String get couldnTSend => 'Error de envío';

  @override
  String get couldnTSendTheCode => 'Error al enviar el código de verificación';

  @override
  String get couldnTSetThePassword => 'Error al crear la contraseña';

  @override
  String get couldnTStartLinkingPleaseTryAgain =>
      'Error al iniciar la vinculación. Vuelve a intentarlo.';

  @override
  String get couldnTStartTheSignInPleaseTryAgain =>
      'Error al iniciar sesión. Vuelve a intentarlo.';

  @override
  String get couldnTUnlinkPleaseTryAgain =>
      'Error al desvincular. Vuelve a intentarlo.';

  @override
  String get couldnTUpdateTheEmail => 'Error al actualizar el correo';

  @override
  String get couldnTUpdateTheProfile => 'Error al actualizar el perfil';

  @override
  String get couldnTUpdateTheRecoveryEmail =>
      'Error al actualizar el correo de recuperación';

  @override
  String get create => 'Crear';

  @override
  String get createAccount => 'Crear cuenta';

  @override
  String get cropAvatar => 'Recortar foto de perfil';

  @override
  String get cropAvatarReset => 'Restablecer';

  @override
  String get cropAvatarRotate => 'Girar';

  @override
  String get currentEmail => 'Correo actual';

  @override
  String get custom => 'Personalizado';

  @override
  String get customFrameRate => 'FPS personalizados';

  @override
  String get customResolution => 'Resolución personalizada';

  @override
  String customResolutionLabel(Object width, Object height) {
    return 'Personalizada - $width×$height';
  }

  @override
  String get dPadDown => 'Botón direccional ↓';

  @override
  String get dPadLeft => 'Botón direccional ←';

  @override
  String get dPadRight => 'Botón direccional →';

  @override
  String get dPadUp => 'Botón direccional ↑';

  @override
  String get dailySessionLimit =>
      'Por el número de sesiones remotas de hoy, debes confirmar que eres una persona antes de continuar.';

  @override
  String get dark => 'Oscuro';

  @override
  String defaultServerName(Object server) {
    return 'Servidor oficial predeterminado ($server)';
  }

  @override
  String get deleteAccount => 'Eliminar cuenta';

  @override
  String deleteItemPrompt(Object name) {
    return '¿Eliminar “$name”?';
  }

  @override
  String get deny => 'Rechazar';

  @override
  String get destinationExistsOrFolderChanged =>
      'El archivo de destino ya existe o la carpeta cambió.';

  @override
  String get destinationFolderChanged => 'La carpeta de destino cambió.';

  @override
  String get detailsMode => 'Detallado';

  @override
  String get detectedNetworkAdapter => 'Adaptador de red físico detectado';

  @override
  String get device => 'Dispositivos';

  @override
  String get deviceAnnotationsSaveFailed =>
      'Error al guardar. Vuelve a intentarlo más tarde.';

  @override
  String get deviceConfirmationTimedOut =>
      'Tiempo agotado al esperar la confirmación del dispositivo de destino';

  @override
  String get deviceDisplayName => 'Nombre visible de este dispositivo';

  @override
  String deviceFingerprint(Object fingerprint) {
    return 'Huella del dispositivo: $fingerprint';
  }

  @override
  String get deviceId => 'ID de este dispositivo';

  @override
  String get deviceIdConflictPleaseTryAgain =>
      'Conflicto de ID de dispositivo. Vuelve a intentarlo.';

  @override
  String get deviceNameUpdated => 'Nombre del dispositivo actualizado';

  @override
  String get deviceNote => 'Nota del dispositivo';

  @override
  String get deviceOperationFailed =>
      'Operación incompleta. Revisa la red y el estado de la computadora de destino y vuelve a intentarlo.';

  @override
  String get deviceRemoved => 'Dispositivo quitado';

  @override
  String get deviceSignedOut => 'Sesión cerrada en el dispositivo';

  @override
  String get deviceStatusChangedRefreshAndTryAgain =>
      'El estado del dispositivo cambió. Actualiza y vuelve a intentarlo.';

  @override
  String get deviceTagBlue => 'Azul';

  @override
  String get deviceTagColor => 'Color de la etiqueta';

  @override
  String get deviceTagGreen => 'Verde';

  @override
  String get deviceTagNone => 'Color predeterminado';

  @override
  String get deviceTagOrange => 'Naranja';

  @override
  String get deviceTagPurple => 'Morado';

  @override
  String get deviceTagRed => 'Rojo';

  @override
  String get deviceUnavailable => 'Dispositivo no disponible';

  @override
  String get devices => 'Administración de dispositivos';

  @override
  String directAndRelayFailed(Object directError, Object relayError) {
    return 'Error de conexión ($directError, $relayError)';
  }

  @override
  String directConnectionRetry(Object attempt, Object total) {
    return 'Volviendo a intentar la conexión directa ($attempt de $total)...';
  }

  @override
  String get directP2PConnectionFailed =>
      'Error al intentar la conexión directa o P2P';

  @override
  String get directVideoUdpPacketSize =>
      'Tamaño de los paquetes UDP de video en conexión directa';

  @override
  String get directoryListingExpired =>
      'La carpeta remota cambió o la lista está desactualizada. Actualízala.';

  @override
  String get disablePrivacyScreen => 'Desactivar pantalla de privacidad';

  @override
  String get disabled => 'Desactivada';

  @override
  String get disconnect => 'Desconectar';

  @override
  String get disconnectAndBlockHint =>
      'Se cerrará esta sesión remota y la otra cuenta no podrá controlar los dispositivos de tu cuenta.';

  @override
  String get disconnectDisplay => 'Desconectar pantalla extendida';

  @override
  String get disconnectLabel => 'Desconectar sesión remota';

  @override
  String get disconnectRemoteControl => 'Desconectar control remoto';

  @override
  String get displayAlreadyConnected =>
      'Este dispositivo ya está conectado como pantalla extendida.';

  @override
  String displayAlreadyConnectedLabel(Object device) {
    return '“$device” está conectado como pantalla extendida.';
  }

  @override
  String get displayDeviceBusy =>
      'El dispositivo de destino está ocupado y no se puede usar como pantalla extendida.';

  @override
  String get displayInvitationDeclined =>
      'El otro dispositivo rechazó la conexión como pantalla extendida.';

  @override
  String displayInviteAccepted(Object device) {
    return '“$device” aceptó. Configurando pantalla extendida…';
  }

  @override
  String displayInviteFailed(Object error) {
    return 'Error al enviar la invitación: $error';
  }

  @override
  String displayInviteSent(Object device) {
    return 'Invitación de pantalla extendida enviada a “$device”. Confírmala en el dispositivo de destino…';
  }

  @override
  String get displayMenu => 'Monitor';

  @override
  String get displayName => 'Nombre visible';

  @override
  String get displayNameChangeCooldown =>
      'Acabas de cambiar el nombre. Vuelve a intentarlo más tarde.';

  @override
  String displayNameRetry(Object remaining) {
    return 'Espera $remaining antes de volver a cambiar el nombre.';
  }

  @override
  String get displaySettings => 'Configuración de pantalla del sistema';

  @override
  String get download => 'Descargar';

  @override
  String get downloadComplete => 'Descarga completada';

  @override
  String get downloadIncompleteOrFileAlreadyExists =>
      'Descarga incompleta o archivo de destino ya existente';

  @override
  String get dragToRepositionScrollOrSlideToZoom =>
      'Arrastra para ajustar la posición. Usa la rueda del mouse o el control deslizante para acercar o alejar.';

  @override
  String get drives => 'Lista de unidades';

  @override
  String get duplicateFilename => 'Nombre de archivo repetido';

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
  String get editDeviceAnnotations => 'Notas y etiquetas de color';

  @override
  String get editMapping => 'Editar mapeo de puertos';

  @override
  String get editMappingText => 'Editar texto de mapeo';

  @override
  String get editText => 'Editar texto';

  @override
  String get email => 'Correo';

  @override
  String get emailAddress => 'Correo electrónico';

  @override
  String get emailAddressDoesNotMatch =>
      'Las direcciones de correo no coinciden.';

  @override
  String emailChangeCooldown(Object remaining) {
    return 'Solo puedes cambiar el correo una vez cada 24 horas. Vuelve a intentarlo dentro de $remaining.';
  }

  @override
  String get emailChangeLimit =>
      'Solo puedes cambiar el correo una vez cada 24 horas. Vuelve a intentarlo más tarde.';

  @override
  String get emailNotLinked => 'Sin correo vinculado';

  @override
  String get emailVerificationCode => 'Código de verificación por correo';

  @override
  String get emailCodeSpamHint =>
      'Si solicitaste el código y no recibiste el mensaje, revisa la carpeta de correo no deseado.';

  @override
  String get enable2Fa => 'Activar 2FA';

  @override
  String get enableClipboardFilePastingByDefault =>
      'Activar de forma predeterminada el pegado de archivos del portapapeles';

  @override
  String get enableFixedSecurityCode => 'Activar código de seguridad fijo';

  @override
  String enableGamepadMapping(Object mapping) {
    return 'Activar mapeo $mapping';
  }

  @override
  String get enableInput => 'Activar entrada';

  @override
  String get enableMicrophoneMayPlayOnHost =>
      'Activar micrófono (puede oírse en el dispositivo remoto)';

  @override
  String get enablePrivacyScreen => 'Activar pantalla de privacidad';

  @override
  String get enableSharedClipboardByDefault =>
      'Compartir el portapapeles de forma predeterminada';

  @override
  String get enableTargetFileTransfer =>
      'Activa la transferencia independiente de archivos en el dispositivo de destino. Si ya está activada, verifica que el dispositivo y el servidor permitan transferir archivos con el control remoto desactivado.';

  @override
  String get enableWindowsFileTransfer =>
      'La transferencia independiente de archivos está desactivada. En el dispositivo Windows de destino, actívala en “Configuración → Transferencia independiente de archivos”.';

  @override
  String get encoderMode => 'Modo de codificación';

  @override
  String get encodingScaleHint =>
      'Solo limita la resolución del video codificado. Si se supera, la imagen se reduce proporcionalmente sin cambiar la resolución física del monitor.';

  @override
  String get encodingSizeHint =>
      'Limita la resolución del video codificado. Si se supera, la imagen se reduce proporcionalmente sin cambiar la resolución del monitor remoto.';

  @override
  String get encryptedTransport => 'Transmisión cifrada';

  @override
  String get encryptionScopeHint =>
      'Si el servidor exige cifrado, la conexión seguirá cifrada aunque desactives esta opción.';

  @override
  String get engineIsnTReady => 'Motor no disponible todavía';

  @override
  String get enter065535 => 'Ingresa un valor entre 0 y 65535';

  @override
  String get enter6DigitCode => 'Ingresa el código de 6 dígitos.';

  @override
  String get enterAFolderOrApplicationPathExeApp =>
      'Ingresa la ruta de una carpeta o app (.exe, .app)';

  @override
  String get enterANameAValidHostAndPorts =>
      'Ingresa un nombre, una dirección de destino válida y puertos del 1 al 65535.';

  @override
  String get enterAValidEmailAddress =>
      'Ingresa una dirección de correo válida.';

  @override
  String get enterAnAbsoluteLocalFolderPath =>
      'Ingresa la ruta absoluta de la carpeta local.';

  @override
  String get enterAnotherDeviceS9DigitId =>
      'Ingresa el ID de 9 dígitos de otro dispositivo.';

  @override
  String get enterAtLeast8Characters =>
      'Ingresa una contraseña de al menos 8 caracteres';

  @override
  String get enterDeviceId => 'Ingresa el ID del dispositivo';

  @override
  String get enterEmailAddress => 'Ingresa tu dirección de correo';

  @override
  String enterFpsRange(Object min, Object max) {
    return 'Ingresa entre $min y $max FPS';
  }

  @override
  String get enterLoginKeyStartingWithOsmk =>
      'Ingresa la clave que empieza con osmk_';

  @override
  String get enterPassword => 'Ingresa la contraseña.';

  @override
  String enterRangeFromOne(Object max) {
    return 'Ingresa un valor entre 1 y $max';
  }

  @override
  String get enterRecoveryEmail => 'Ingresa el correo de recuperación.';

  @override
  String get enterText => 'Escribir texto';

  @override
  String get enterTextLabel => 'Escribe el texto…';

  @override
  String get enterThe6DigitEmailCode =>
      'Ingresa el código de 6 dígitos del correo.';

  @override
  String get enterTheCodeFromYourAuthenticator =>
      'Ingresa el código de la app de autenticación.';

  @override
  String get enterYourLoginKey => 'Ingresa la clave de inicio de sesión.';

  @override
  String get escReleasesTheMouse => 'Esc para liberar el mouse';

  @override
  String get establishingADirectConnection => 'Estableciendo conexión directa';

  @override
  String get exitFullscreen => 'Salir de pantalla completa';

  @override
  String get exitPrivacyModeShortcut =>
      'Presiona ⌃⌥⇧P en este equipo para salir de la pantalla de privacidad y desconectarte.';

  @override
  String get extendThisScreen => 'Usar como pantalla extendida de este equipo';

  @override
  String get extendedDisplay => 'Pantalla extendida';

  @override
  String get extendedDisplayChange => 'Cambiar';

  @override
  String get extendedDisplaySameAccount =>
      'La pantalla extendida inalámbrica solo está disponible para dispositivos de la misma cuenta.';

  @override
  String get externalQr => ' - Escanear con otra app';

  @override
  String get failedToInitializeTheTransport =>
      'Error al iniciar la transmisión por red';

  @override
  String get failedToInitializeTheVideoCanvas =>
      'No se puede mostrar la pantalla remota. Vuelve a conectarte.';

  @override
  String get failedToStartTheDecoder =>
      'Error al iniciar la sesión de decodificación';

  @override
  String get fileAccess => 'Acceso a archivos';

  @override
  String get fileAccessRevoked =>
      'Permiso de transferencia de archivos revocado';

  @override
  String get fileAlreadyExistsChooseAnotherLocalFolder =>
      'Ya hay un archivo con ese nombre en este equipo. Elige otra carpeta.';

  @override
  String get fileChangedBeforeTransfer =>
      'El archivo cambió antes de la transferencia.';

  @override
  String get fileChannelConnected => 'Canal de archivos conectado';

  @override
  String get fileChannelDisconnected => 'Canal de archivos desconectado';

  @override
  String get fileDirectConnectionFailed =>
      'No se puede establecer una conexión P2P directa. La transferencia de archivos solo funciona por P2P.';

  @override
  String get fileOperationTimedOut =>
      'Tiempo agotado en la operación de archivo';

  @override
  String get fileProviderSettingsHint =>
      'Activa el proveedor de archivos de Osmium en “Ítems de inicio y extensiones” para ver el avance de las transferencias en el Finder.';

  @override
  String get fileReadyToPaste => 'Archivos listos para pegar';

  @override
  String get fileSaveConflict =>
      'No se puede guardar el archivo. El destino ya existe o el disco no está disponible.';

  @override
  String get fileTooLarge => 'Archivo demasiado grande';

  @override
  String get fileTransfer => 'Transferencia de archivos';

  @override
  String get fileTransferComplete => 'Transferencia de archivos completada';

  @override
  String get fileTransferDisconnected =>
      'Conexión de transferencia de archivos interrumpida';

  @override
  String get fileTransferFailed => 'Error en la transferencia de archivos';

  @override
  String fileTransferTitle(Object device) {
    return 'Transferencia de archivos - $device';
  }

  @override
  String get fixedCodeLengthHint =>
      'El código de seguridad fijo debe tener al menos 4 caracteres.';

  @override
  String get fixedFrameRate => 'Transmitir con FPS constantes';

  @override
  String get fixedSecurityCode => 'Usar código de seguridad fijo';

  @override
  String get fixedSecurityCodeLabel => 'Código de seguridad fijo';

  @override
  String get folderPath => 'Ruta de la carpeta';

  @override
  String get folderUnavailable => 'Carpeta no disponible';

  @override
  String get frameRateLimit => 'Límite de FPS';

  @override
  String get fullControl => 'Control con teclado y mouse';

  @override
  String get fullscreen => 'Pantalla completa';

  @override
  String get fullscreenLabel => 'Vista en pantalla completa';

  @override
  String gamepadBindingAssigned(Object button, Object target) {
    return '[$button] asignado a $target';
  }

  @override
  String gamepadBindingCleared(Object button) {
    return 'Asignación de [$button] eliminada';
  }

  @override
  String gamepadListening(Object button) {
    return 'Esperando [$button] - Presiona un botón o mueve una palanca del control físico...';
  }

  @override
  String get gamepadMapper => 'Asignación de controles de juego';

  @override
  String get gamepadTestHint =>
      'Haz clic en un botón o una palanca en la imagen del control para personalizar su asignación.';

  @override
  String get general => 'General';

  @override
  String get generate => 'Generar al azar';

  @override
  String get generatedMapping => 'Vista previa de la asignación';

  @override
  String get grantAccess => 'Autorizar';

  @override
  String get grantFileAccess => 'Autorizar acceso a archivos';

  @override
  String get grantMicrophoneAccess => 'Permite el acceso al micrófono.';

  @override
  String get granted => 'Autorizado';

  @override
  String get guide => 'Guide - Inicio';

  @override
  String get hardwareEncoderUnavailable =>
      'La codificación por hardware no está disponible en el dispositivo remoto. Usa la codificación automática o revisa el controlador de la tarjeta gráfica.';

  @override
  String get hardwareEncoding => 'Codificación por hardware';

  @override
  String get hdrStreaming => 'Transmisión HDR';

  @override
  String get hdrStreamingHint =>
      'Si el dispositivo remoto tiene activado el HDR, usa la transmisión PQ de 10 bits y la asignación automática de tonos.';

  @override
  String get hideCode => 'Ocultar código de verificación';

  @override
  String get hidePerformanceStats => 'Ocultar estadísticas de rendimiento';

  @override
  String get holdStartForGamepadMouse =>
      'Mantener presionado Start para usar el control como mouse';

  @override
  String hostCodecUnsupported(Object codec) {
    return 'El dispositivo remoto no admite el modo de codificación $codec actual.';
  }

  @override
  String get hostControllerOnly => 'Solo de controlado → controlador';

  @override
  String get hostDirectVideoUdpPacketSize =>
      'Tamaño de paquete UDP de video en conexión directa del dispositivo remoto';

  @override
  String hostEncoderInitFailed(Object codec) {
    return 'Error al iniciar el codificador de video $codec del dispositivo remoto';
  }

  @override
  String get hostEncoderStopped =>
      'El codificador de video remoto dejó de responder y se cerró la conexión. Vuelve a conectarte.';

  @override
  String hostEncoderUnavailable(Object codec) {
    return 'El dispositivo remoto no admite la codificación $codec por hardware o no puede iniciarla. Cambia de formato o usa la codificación automática.';
  }

  @override
  String get hostEncryptionMismatch =>
      'La configuración de cifrado no coincide. Activa o desactiva el cifrado de la transmisión en ambos dispositivos.';

  @override
  String get hostEndedTheSession => 'El dispositivo remoto cerró la conexión.';

  @override
  String get hostEngineUnavailable =>
      'Motor de control remoto entrante no disponible.';

  @override
  String get hostPermissionsExpired =>
      'Los permisos de control remoto ya no son válidos. Haz clic en “Autorizar conexión remota”.';

  @override
  String get hostScreenCaptureInitializationFailed =>
      'Error al iniciar la captura de pantalla en el dispositivo remoto';

  @override
  String get hostTimedOut => 'Tiempo de respuesta del equipo remoto agotado';

  @override
  String get hostTransferPermissionHint =>
      'El dispositivo de destino no tiene activada la transferencia independiente de archivos. Revisa los permisos en su configuración.';

  @override
  String get hostVideoEncoderInitializationFailed =>
      'Error al iniciar el codificador de video del dispositivo remoto';

  @override
  String get hostVirtualAudioDriverIsUnavailable =>
      'No se puede activar porque el controlador de audio virtual remoto no está listo.';

  @override
  String get hostingRequiresMacos123OrLater =>
      'Para controlar esta Mac de forma remota se requiere macOS 12.3 o posterior.';

  @override
  String get imagesMustBe20MbOrSmaller =>
      'La imagen no puede superar los 20 MB.';

  @override
  String get inProgress => 'En curso';

  @override
  String get inReview => 'En revisión';

  @override
  String get inUse => 'Bajo control remoto';

  @override
  String get incoming => 'Controlado';

  @override
  String get incomingConnectionAlerts =>
      'Alerta de conexión de control remoto entrante';

  @override
  String incomingConnectionPrompt(
    Object device,
    Object deviceId,
    Object action,
    Object ip,
  ) {
    return 'El dispositivo “$device” - $deviceId solicita $action.\nIP de origen: $ip\n\n¿Permites la conexión?';
  }

  @override
  String get incomingRemoteControlRequest => 'Solicitud de control remoto';

  @override
  String get incompatibleRemoteVersions =>
      'Las versiones de Osmium de los dos dispositivos son incompatibles. Actualiza Osmium en ambos y vuelve a intentarlo.';

  @override
  String get incorrect2FaCodePleaseTryAgain =>
      'Código de un solo uso incorrecto. Vuelve a intentarlo.';

  @override
  String get incorrectAccessCode =>
      'Código de control remoto incorrecto. La otra persona rechazó el acceso.';

  @override
  String get incorrectCode => 'Código de verificación incorrecto';

  @override
  String get incorrectEmailOrPassword => 'Correo o contraseña incorrectos.';

  @override
  String get inputControlNotAllowed =>
      'El dispositivo de destino aún no permite el control con teclado y mouse.';

  @override
  String get interfaceLanguage => 'Idioma de la interfaz';

  @override
  String get invalidAccessCode => 'Código de acceso no válido';

  @override
  String get invalidAuthorizationSession => 'Sesión de autorización no válida';

  @override
  String get invalidDeviceId =>
      'Código de identificación del dispositivo de destino no válido';

  @override
  String get invalidOrRevokedLoginKey =>
      'La clave de inicio de sesión no es válida o se eliminó.';

  @override
  String get invalidQrSession => 'Sesión de escaneo no válida';

  @override
  String get invalidResumeRequest => 'Solicitud de reanudación no válida';

  @override
  String get invalidServerAddress =>
      'Ingresa una dirección de servidor válida o deja el campo vacío para usar el servidor oficial predeterminado.';

  @override
  String get invalidSessionOrAccessDenied =>
      'Sesión no válida o sin permiso para controlar este dispositivo.';

  @override
  String get invalidSignInQrCode =>
      'El código QR de inicio de sesión no existe o ya no es válido.';

  @override
  String invertedAxis(Object axis) {
    return '$axis (dirección inversa)';
  }

  @override
  String get inviting => 'Enviando invitación…';

  @override
  String itemCount(Object count) {
    return '$count elementos';
  }

  @override
  String get keyGenerationFailed => 'Error al generar la clave';

  @override
  String get keyNegotiationFailed => 'Error en la negociación de claves';

  @override
  String get keyboardAndMouse => 'Control con teclado y mouse';

  @override
  String get keyboardMousePermissionHint =>
      'Permite controlar tanto el teclado como el mouse en la ventana del sistema.';

  @override
  String get lanAddress => 'Dirección IPv4 local de la computadora';

  @override
  String get lanAllow => 'Los códigos coinciden, permitir vinculación';

  @override
  String get lanAllowControl =>
      'Permitir que los dispositivos de la red local controlen este equipo';

  @override
  String get lanAuthorized => 'Dispositivos de control autorizados';

  @override
  String get lanBusy => 'Dispositivo ocupado. Vuelve a intentarlo más tarde.';

  @override
  String get lanPairingRateLimited =>
      'Demasiadas solicitudes de vinculación. Vuelve a intentarlo más tarde.';

  @override
  String get lanInvalidPairingCode =>
      'El código QR de vinculación ya no es válido. Escanea el que aparece ahora en la computadora.';

  @override
  String get lanConnected => 'Conectado a la red local';

  @override
  String get lanConnecting => 'Estableciendo conexión directa por la red local';

  @override
  String get lanControlHint =>
      'Al activar esta opción, los dispositivos cercanos podrán solicitar vincularse. Solo se conectarán cuando verifiques el código y lo permitas.';

  @override
  String get lanDenied => 'Vinculación o conexión cancelada.';

  @override
  String get lanDirectHint => 'No detectado. Prueba la conexión directa.';

  @override
  String get lanDisconnected => 'Conexión por red local interrumpida';

  @override
  String get lanEnableHostFirst =>
      'Activa el control remoto en este equipo y concede los permisos del sistema.';

  @override
  String get lanForgetHint =>
      'Tendrás que volver a vincular los dispositivos para la próxima conexión.';

  @override
  String get lanFull =>
      'Lista de dispositivos vinculados llena. Quita los que ya no uses.';

  @override
  String get lanHostOnly => 'Permitir solo el control de este equipo';

  @override
  String get lanShowPairingQr => 'Vincular con el celular mediante código QR';

  @override
  String get lanHidePairingQr => 'Ocultar código QR';

  @override
  String get lanPairingQrHint =>
      'Abre el escáner de Osmium en un celular de la misma red local. Escanear el código autoriza la vinculación. Muéstralo solo a dispositivos de confianza. Se renueva cada minuto y deja de ser válido al usarlo u ocultarlo.';

  @override
  String get lanPairingQrNoNetwork =>
      'No se encontró una dirección IPv4 local válida. Conéctate a la red local.';

  @override
  String get lanIdentityMismatch =>
      'El certificado del dispositivo no coincide. Verifica la identidad del otro dispositivo.';

  @override
  String get lanIncoming => 'Solicitud de vinculación por red local';

  @override
  String get lanIncomingHint =>
      'Una vez vinculado, este dispositivo podrá acceder al equipo por la red local. Permítelo solo si el dispositivo de control muestra el mismo código.';

  @override
  String get lanInvalidAddress =>
      'Usa una dirección IPv4 de la misma red local y un puerto entre 1024 y 65535.';

  @override
  String get lanMedia =>
      'No se puede establecer una transmisión cifrada por la red local.';

  @override
  String get lanNearbyAndPaired => 'Computadoras cercanas y vinculadas';

  @override
  String get lanNoPeers =>
      'No se encontraron computadoras. Activa el control por red local en la otra computadora o ingresa su dirección local manualmente.';

  @override
  String get lanNotPaired => 'Sin vincular';

  @override
  String get lanPair => 'Vincular';

  @override
  String get lanPairClosed =>
      'Permite vincular nuevos dispositivos en la computadora remota con la versión anterior o actualiza el cliente.';

  @override
  String get lanPort => 'Puerto';

  @override
  String get lanProbe => 'Detectar';

  @override
  String get lanReject => 'Desvincular';

  @override
  String get lanRevoke => 'Revocar autorización';

  @override
  String get lanRevoked =>
      'Dispositivo no autorizado. Elimina la vinculación anterior y vuelve a vincularlo.';

  @override
  String get lanSaved => 'Vinculado';

  @override
  String get lanScanning => 'Detectando';

  @override
  String get lanSearch => 'Volver a detectar';

  @override
  String get lanSearchFailed =>
      'Error de búsqueda. Revisa los permisos de red local y la conexión.';

  @override
  String get lanStorage =>
      'No se pueden leer o guardar los datos de vinculación. Revisa el almacén de claves del sistema.';

  @override
  String get lanSuccess => 'Vinculación completada';

  @override
  String get lanTimeout => 'Tiempo agotado en la solicitud de red local.';

  @override
  String get lanUnavailable =>
      'Error de conexión. Revisa el permiso de red local y la configuración de red local del otro dispositivo.';

  @override
  String get lanVerify =>
      'Esperando a que la computadora confirme la vinculación';

  @override
  String get lanVerifyHint =>
      'Verifica el código en la computadora remota y permite la vinculación. Cancela si los códigos no coinciden.';

  @override
  String get lanVerifying => 'Verificando dispositivo de red local';

  @override
  String get lanWaiting =>
      'Esperando a que el dispositivo vinculado vuelva a la red local…';

  @override
  String get languageName => 'Español (México)';

  @override
  String get languageSystem => 'Usar la configuración del sistema';

  @override
  String largeFolderLimit(Object count) {
    return 'Carpeta grande. Se muestran hasta $count elementos.';
  }

  @override
  String get lastActiveTime => 'Última actividad';

  @override
  String get lastLoginIp => 'IP del último inicio de sesión';

  @override
  String get launchAtStartup => 'Iniciar automáticamente al encender el equipo';

  @override
  String get launchAtStartupDescription =>
      'Iniciar Osmium automáticamente al iniciar sesión en el sistema.';

  @override
  String get launchExitedEarly =>
      'El programa se cerró antes de que se abriera la ventana.';

  @override
  String get launchLocally => 'Iniciar en este equipo';

  @override
  String get launchRemoteControl => 'Iniciar y controlar de forma remota';

  @override
  String get launchTargetNotFound =>
      'No hay ningún ejecutable válido en la carpeta de destino.';

  @override
  String get launchVerifying =>
      'Verificando la conexión del dispositivo de destino, los permisos y la carpeta del programa…';

  @override
  String get launchWaitingForWindow =>
      'Verificación correcta. Iniciando el programa y esperando a que aparezca en primer plano…';

  @override
  String get launchWindowTimeout =>
      'Se agotó el tiempo de espera para que la ventana pasara al primer plano. Revisa el estado de la computadora de destino.';

  @override
  String launchingApp(Object app) {
    return 'Iniciando $app';
  }

  @override
  String get layoutExchangeMore => 'Página siguiente';

  @override
  String get layoutExchangePrevious => 'Página anterior';

  @override
  String get layoutIconRejectedBody =>
      'El icono que enviaste para la configuración de controles no se aprobó y los cambios no se publicaron. En el historial de publicaciones, elige un icono que cumpla las normas de la comunidad y vuelve a enviarlo.';

  @override
  String get layoutIconRejectedTitle =>
      'Icono de la configuración de controles no aprobado';

  @override
  String get layoutShareMessageTitle =>
      'Nueva configuración de controles recibida';

  @override
  String get layoutShareSender => 'Compartido por';

  @override
  String get leftBumperLb => 'LB - Botón superior izquierdo';

  @override
  String get leftStickClickL3 => 'L3 - Presionar palanca izquierda';

  @override
  String get leftStickXAxis => 'Palanca izquierda - Eje X';

  @override
  String get leftStickYAxis => 'Palanca izquierda - Eje Y';

  @override
  String get leftTriggerLt => 'LT - Gatillo izquierdo';

  @override
  String get light => 'Claro';

  @override
  String get limitFrameRateAndBitrate => 'Limitar FPS y tasa de bits';

  @override
  String get link => 'Vincular';

  @override
  String get linkEmail => 'Vincular correo';

  @override
  String get linkEmailAndPasswordHint =>
      'Antes de continuar, vincula tu correo y crea una contraseña de inicio de sesión.';

  @override
  String get linked => 'Vinculada';

  @override
  String get linkedAccountsLoadFailed =>
      'No se puede consultar el estado de las cuentas vinculadas. Vuelve a intentarlo más tarde.';

  @override
  String get linkingIncomplete => 'Vinculación incompleta';

  @override
  String linuxDecoderResolutionLimit(Object width, Object height) {
    return 'La resolución original supera el límite de decodificación de Linux. Se solicitó una transmisión a $width×$height.';
  }

  @override
  String get linuxDisplayRequirements =>
      'Este escritorio no admite el control remoto. Usa X11 o un escritorio Wayland compatible con el portal de control remoto.';

  @override
  String loadMoreCount(Object count) {
    return 'Cargar más ($count elementos visibles)';
  }

  @override
  String get loadingApps => 'Cargando lista de programas…';

  @override
  String get loadingLinkedAccounts =>
      'Consultando el estado de las cuentas vinculadas…';

  @override
  String get local => 'Local';

  @override
  String localDeviceLabel(Object device) {
    return '$device (local)';
  }

  @override
  String get localListenerClosed => 'Escucha local desactivada.';

  @override
  String get localListenerFailed => 'Error de escucha local.';

  @override
  String get localNetworkDevices => 'Dispositivos de la red local';

  @override
  String get localPort => 'Puerto local';

  @override
  String get localPortListenFailed =>
      'No se puede escuchar en el puerto local. Revisa si está en uso.';

  @override
  String get lock => 'Bloquear';

  @override
  String get lockAccount => 'Bloquear cuenta';

  @override
  String get lockAppWindowWhileControlled =>
      'Bloquear la ventana de la app durante el control remoto';

  @override
  String get lockLabel => 'Bloquear pantalla';

  @override
  String get lockMouse => 'Bloquear mouse';

  @override
  String get lockOnDisconnectHint =>
      'Bloquea la pantalla local cuando acaba la transmisión de control remoto. Osmium necesita el permiso de accesibilidad.';

  @override
  String get lockScreenAfterAnIncomingStreamEnds =>
      'Bloquear pantalla al terminar la transmisión';

  @override
  String get locked => 'Bloqueada';

  @override
  String get loggedInDevices => 'Dispositivos con sesión iniciada';

  @override
  String get loginHistoryPastYear => 'Inicios de sesión del último año';

  @override
  String get loginKey => 'Clave de inicio de sesión';

  @override
  String get loginPassword => 'Contraseña de inicio de sesión';

  @override
  String get loginPasswordAlreadySet =>
      'Esta cuenta ya tiene una contraseña de inicio de sesión.';

  @override
  String get manageBlacklist => 'Administrar bloqueos';

  @override
  String get manageKeys => 'Administrar claves';

  @override
  String get manualOnly => 'Solo manualmente';

  @override
  String get mappingPairHint =>
      'Separa los pares “salida:entrada” con comas. No repitas las salidas.';

  @override
  String get maximumCaptureFrameRate => 'FPS máximos de captura';

  @override
  String get maximumCaptureResolution => 'Resolución máxima de captura';

  @override
  String get maximumLimitOf10LoginKeysReached =>
      'Alcanzaste el límite de 10 claves de inicio de sesión.';

  @override
  String get maximumQuickLaunchAppLimitReached100Apps =>
      'Alcanzaste el límite de 100 programas de inicio rápido.';

  @override
  String get maximumVideoBitrate => 'Tasa de bits máxima de video';

  @override
  String get menuStart => 'Menu - Menú';

  @override
  String get messageCenter => 'Centro de mensajes';

  @override
  String get messageCenterDelete => 'Eliminar mensaje';

  @override
  String get messageCenterDeleteBody =>
      'El mensaje se eliminará del centro de mensajes en la nube y de todos los dispositivos con sesión iniciada. No podrás recuperarlo.';

  @override
  String get messageCenterDeleteFailed =>
      'No se pudo eliminar el mensaje. Actualiza y vuelve a intentarlo.';

  @override
  String get messageCenterDeleteSignIn =>
      'Inicia sesión antes de eliminar mensajes.';

  @override
  String get messageCenterDeleteTitle =>
      '¿Eliminar este mensaje de forma permanente?';

  @override
  String get messageCenterEmpty => 'No hay mensajes.';

  @override
  String get messageCenterLoadFailed =>
      'Error al cargar los mensajes. Vuelve a intentarlo.';

  @override
  String get messageCenterMarkAllRead => 'Marcar todo como leído';

  @override
  String get messageCenterMore => 'Cargar más';

  @override
  String get messageNoEmail => 'Sin correo vinculado';

  @override
  String get microphone => 'Micrófono';

  @override
  String get microphonePassthrough => 'Transmisión del micrófono';

  @override
  String get min4Characters => 'Al menos 4 caracteres';

  @override
  String get missingLoginCredentials =>
      'Faltan credenciales de inicio de sesión';

  @override
  String get missingSignInCredentialsPleaseTryAgain =>
      'Faltan las credenciales de inicio de sesión. Vuelve a intentarlo.';

  @override
  String get more => 'Más';

  @override
  String get mouseInput => 'Mouse y controles';

  @override
  String get multiControllerSupport => 'Permitir varios controles de juego';

  @override
  String get muteHostFailed =>
      'Error al cambiar el estado de silencio del dispositivo remoto. Vuelve a intentarlo.';

  @override
  String get muteHostSpeakers => 'Silenciar bocinas del dispositivo remoto';

  @override
  String get muteHostSpeakersOnConnection =>
      'Silenciar las bocinas del dispositivo remoto al conectarse';

  @override
  String get muteWhenUnfocused => 'Silenciar al perder el foco';

  @override
  String get muted => 'Sonido desactivado';

  @override
  String get mutedLabel => 'Silenciar';

  @override
  String get myDevice => 'Este dispositivo';

  @override
  String get myDevices => 'Mis dispositivos';

  @override
  String get name => 'Nombre';

  @override
  String get navigationBack => 'Atrás';

  @override
  String get network => 'Red';

  @override
  String get networkOsd => 'Panel flotante de red';

  @override
  String get networkOsdLarge => 'Grande';

  @override
  String get networkOsdMedium => 'Mediano';

  @override
  String get networkOsdSize => 'Tamaño del panel de red';

  @override
  String get networkOsdSmall => 'Pequeño';

  @override
  String osdSignalProtocol(String protocol) {
    return 'Señalización $protocol';
  }

  @override
  String osdRelayProtocol(String protocol) {
    return 'Retransmisión $protocol';
  }

  @override
  String get networkOsdTitle => 'Red';

  @override
  String osdLossPercent(Object percent) {
    return 'Pérdida: $percent%';
  }

  @override
  String get osdPositionLocked => 'Bloquear posición del panel';

  @override
  String get osdPositionReset => 'Restablecer posición del panel';

  @override
  String get performanceOverlay => 'Panel flotante de rendimiento';

  @override
  String get networkAdapterWakeEnvironment =>
      'Adaptador de red y condiciones de activación';

  @override
  String networkException(Object error) {
    return 'Error de conexión de red: $error';
  }

  @override
  String get networkInterrupted => 'Conexión de red interrumpida';

  @override
  String get networkReconnecting =>
      'Se perdió la conexión de red. Reconectando…';

  @override
  String get newLoginKey => 'Nueva clave de inicio de sesión';

  @override
  String get newPassword => 'Nueva contraseña';

  @override
  String get newPasswordLabel => 'Crear nueva contraseña';

  @override
  String newVersionAvailable(Object version) {
    return 'Nueva versión disponible: $version';
  }

  @override
  String get noAccountFoundForThisEmailAddress =>
      'No hay ninguna cuenta asociada a este correo.';

  @override
  String get noAppsAddedYet => 'Aún no has agregado ningún programa.';

  @override
  String get noControllerDetected => 'Ningún control de juego conectado';

  @override
  String get noDisplaysAvailable =>
      'No hay dispositivos disponibles como pantalla extendida.';

  @override
  String get noDownloadLinkAvailable =>
      'No hay vínculos de descarga disponibles.';

  @override
  String get noFoldersAvailable => 'No hay carpetas disponibles.';

  @override
  String get noLoginKeys => 'No hay claves de inicio de sesión.';

  @override
  String get noLoginRecordsInThePastYear =>
      'No hay inicios de sesión registrados en el último año.';

  @override
  String get noRecentConnections => 'Aún no hay conexiones en el historial.';

  @override
  String get noRecoveryEmailSet =>
      'No hay ningún correo de recuperación configurado.';

  @override
  String get noRemoteControlRecordsInThePastYear =>
      'No hay sesiones remotas registradas en el último año.';

  @override
  String get noVideoReceived =>
      'No se recibe imagen. Revisa la red o cambia la codificación de video y vuelve a intentarlo.';

  @override
  String get notConnectedToSignalingYetTryAgainShortly =>
      'No se puede conectar con el servidor en este momento. Vuelve a intentarlo más tarde.';

  @override
  String get notGranted => 'Sin autorización';

  @override
  String get notLinked => 'Sin vincular';

  @override
  String get notSet => 'Sin configurar';

  @override
  String get notSignedIn => 'No has iniciado sesión';

  @override
  String get notSignedInLabel => 'Sin sesión iniciada';

  @override
  String noteCharacterLimit(Object max) {
    return 'Máximo de $max caracteres por nota';
  }

  @override
  String get off => 'Cerrar';

  @override
  String get offLabel => 'Desactivado';

  @override
  String get offline => 'Desconectado';

  @override
  String get onStartupAndAfterSessions =>
      'Renovar en cada inicio y al terminar cada sesión';

  @override
  String get onTheMacHostChooseAFolderUnder =>
      'El dispositivo de destino no permite la transferencia independiente de archivos. En la Mac de destino, elige una carpeta en “Captura y seguridad → Acceso a archivos” y activa la transferencia independiente de archivos.';

  @override
  String get online => 'En línea';

  @override
  String get onlyRegularFilesCanBeUploaded =>
      'Solo se pueden subir archivos normales.';

  @override
  String get open => 'Abrir';

  @override
  String get openLabel => 'Entrar';

  @override
  String get openRemoteAssist => 'Abrir asistencia remota';

  @override
  String get openSystemSettings => 'Abrir Configuración del Sistema';

  @override
  String get openVerificationPage => 'Abrir página de verificación';

  @override
  String get operatingSystem => 'Sistema operativo';

  @override
  String get operationFailed => 'Error en la operación';

  @override
  String get option0ForAuto => '0: automático';

  @override
  String get option2FaSessionExpiredPleaseSignInAgain =>
      'Se agotó el tiempo de la verificación en dos pasos. Vuelve a iniciar sesión.';

  @override
  String get option6DigitCode => 'Código de un solo uso';

  @override
  String get option6DigitVerificationCode => 'Código de 6 dígitos';

  @override
  String get orContinueWith => 'Otras formas de iniciar sesión';

  @override
  String get outgoing => 'Controlador';

  @override
  String get p2PDirect => 'Conexión P2P directa';

  @override
  String get parentFolder => 'Carpeta superior';

  @override
  String get partialFileExpired => 'El archivo temporal venció.';

  @override
  String get partnerDeviceId => 'ID del otro dispositivo';

  @override
  String get password => 'Contraseña de la cuenta';

  @override
  String get passwordLabel => 'Verificar contraseña';

  @override
  String get passwordMatchesAccount =>
      'La contraseña debe ser distinta del nombre de usuario y del correo.';

  @override
  String get passwordMustBeBetween8And128Characters =>
      'La contraseña debe tener entre 8 y 128 caracteres.';

  @override
  String passwordResetCooldown(Object remaining) {
    return 'Solo puedes restablecer la contraseña una vez cada 24 horas. Vuelve a intentarlo dentro de $remaining.';
  }

  @override
  String get passwordResetFailed => 'Error al restablecer la contraseña';

  @override
  String get passwordResetLimit =>
      'Solo puedes restablecer la contraseña una vez cada 24 horas. Vuelve a intentarlo más tarde.';

  @override
  String get passwordResetSuccess =>
      'Contraseña restablecida. Inicia sesión con la nueva contraseña.';

  @override
  String get passwordsDoNotMatch => 'Las contraseñas no coinciden.';

  @override
  String get passwordsDoNotMatchLabel => 'Las contraseñas no coinciden.';

  @override
  String get pasteFilesInFinder => 'Pegar archivos en el Finder';

  @override
  String get peerResponseTimeout =>
      'Tiempo agotado al esperar la confirmación del dispositivo remoto';

  @override
  String get permanentlyDeleteAccount =>
      '¿Eliminar la cuenta de forma permanente?';

  @override
  String get physicalKeyboardShortcutsEnabled => 'Activada';

  @override
  String get pickExecutable =>
      'Hay varios ejecutables en esta carpeta. Elige el programa que quieres iniciar.';

  @override
  String get playHostAudio => 'Reproducir audio del dispositivo remoto';

  @override
  String get playMicrophoneAudioOnHost =>
      'Reproducir el micrófono en el dispositivo remoto';

  @override
  String get pleaseEnterAValidEmailAddress =>
      'Ingresa una dirección de correo electrónico válida.';

  @override
  String get pleaseEnterAValidUsername =>
      'Ingresa un nombre de usuario válido.';

  @override
  String get pleaseEnterThe6DigitAuthenticatorCode =>
      'Ingresa el código de un solo uso de 6 dígitos.';

  @override
  String get pleaseLinkAnEmailAddressFirst => 'Primero vincula tu correo';

  @override
  String portAccessPrompt(Object device, Object target) {
    return 'El dispositivo “$device” solicita acceder a $target a través de este equipo.';
  }

  @override
  String get portEnabled => 'Activado';

  @override
  String get portMapping => 'Mapeo de puertos';

  @override
  String get portMappingRequirements =>
      'El mapeo requiere una sesión remota cifrada con control habilitado.';

  @override
  String get portMappingUnavailable =>
      'El dispositivo remoto no puede activar este mapeo por ahora.';

  @override
  String get portMappingUnsupported =>
      'El otro dispositivo no admite el mapeo de puertos o el canal de transmisión no está disponible.';

  @override
  String get portPending => 'Pendiente de confirmación';

  @override
  String get portRuleAlreadyExists =>
      'Ya hay una regla que usa ese puerto local en este dispositivo.';

  @override
  String get powerCommandRateLimit =>
      'Demasiadas operaciones de energía. Espera unos segundos y vuelve a intentarlo.';

  @override
  String get powerRestart => 'Reiniciar de forma remota';

  @override
  String get powerTargetOffline =>
      'La computadora de destino está desconectada. No se puede apagar ni reiniciar.';

  @override
  String get preferredDisplay => 'Monitor preferido';

  @override
  String get preparingFileTransfer => 'Preparando transferencia de archivos…';

  @override
  String get preparingRemoteConnection => 'Preparando conexión remota…';

  @override
  String get preventSleepWhileStreaming =>
      'Evitar la suspensión durante la transmisión';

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
  String get privacyScreen => 'Pantalla de privacidad';

  @override
  String get privacyScreenWallpaper => 'Fondo de la pantalla de privacidad';

  @override
  String get probingForADirectConnection => 'Verificando la conexión directa';

  @override
  String get profileSecurity => 'Perfil y seguridad';

  @override
  String get profileUpdated => 'Perfil actualizado';

  @override
  String get qr => ' - Escanear código QR';

  @override
  String get qrCodeExpired => 'El código QR ya no es válido.';

  @override
  String get qrCodeExpiredLabel =>
      'El código QR venció. Actualízalo en la computadora y vuelve a escanearlo.';

  @override
  String get qrCodeSignIn => 'Iniciar sesión con código QR';

  @override
  String get qrCodeSignatureCheckFailed =>
      'Error al verificar la firma del código QR';

  @override
  String get qrSignInFailedRefreshTheCode =>
      'Error al iniciar sesión con código QR. Actualiza el código.';

  @override
  String get qrSignInHint =>
      'Verifica que el celular o la tableta de la misma cuenta esté en línea y tenga Osmium abierto.';

  @override
  String get qrSignInLocked =>
      'Cuenta bloqueada. No se puede autorizar el inicio de sesión con código QR.';

  @override
  String get quality => 'Calidad de imagen';

  @override
  String get quickLaunch => 'Inicio rápido';

  @override
  String get quickLaunchFailed =>
      'Error de inicio. Revisa la red y el estado de la computadora de destino y vuelve a intentarlo.';

  @override
  String get quickLaunchIsDisabledOnTheTargetComputer =>
      'El inicio rápido está desactivado en la computadora de destino.';

  @override
  String get quickLaunchNoDevices =>
      'No hay computadoras en línea de la misma cuenta con el inicio rápido activado. Activa “Permitir el inicio rápido de programas” arriba o en la configuración de otra computadora.';

  @override
  String get quickLaunchSignIn =>
      'Inicia sesión con la misma cuenta antes de usar el inicio rápido.';

  @override
  String get reEnterPassword => 'Vuelve a ingresar la contraseña';

  @override
  String get received => 'Recibido';

  @override
  String receivedFilesCount(Object count) {
    return 'Archivos recibidos: $count';
  }

  @override
  String get receiverFailedToSaveFile =>
      'El dispositivo receptor no pudo guardar el archivo.';

  @override
  String get recentConnections => 'Conexiones recientes';

  @override
  String recommendedBitrate(Object mbps) {
    return 'Se recomiendan $mbps Mbps';
  }

  @override
  String reconnectCooldown(Object seconds) {
    return 'Demasiados intentos. Espera $seconds segundos antes de volver a intentarlo.';
  }

  @override
  String get reconnectDevice => 'Volver a conectar el dispositivo';

  @override
  String get recoveryEmail => 'Correo de recuperación';

  @override
  String get recoveryEmailChangeLimit =>
      'Solo puedes cambiar el correo de recuperación una vez cada 24 horas.';

  @override
  String get recoveryEmailCode => 'Código del correo de recuperación';

  @override
  String get recoveryEmailMustDifferFromPrimaryEmail =>
      'El correo de recuperación debe ser distinto del principal.';

  @override
  String recoveryEmailRetry(Object remaining) {
    return 'Espera $remaining antes de cambiar el correo de recuperación.';
  }

  @override
  String get reduceProbeTrafficHint =>
      'Si el router suele presentar cortes o pausas, activa esta opción para reducir las comprobaciones P2P simultáneas.';

  @override
  String get refresh => 'Actualizar';

  @override
  String get refreshCode => 'Actualizar código de verificación';

  @override
  String get refreshDevicesAfterFailure =>
      'Error en la operación. Actualiza la lista de dispositivos y vuelve a intentarlo.';

  @override
  String get refreshFolder => 'Actualizar carpeta';

  @override
  String get refreshLabel => 'Actualizar código QR';

  @override
  String get refreshRemoteFolderHint =>
      'La carpeta remota cambió o la lista no es válida. Actualízala.';

  @override
  String get refreshingSignInState => 'Actualizando el estado de la sesión';

  @override
  String get registerSignIn => 'Completar registro e iniciar sesión';

  @override
  String get relay => 'Retransmisión';

  @override
  String relayQueuePosition(Object position, Object total) {
    return 'Servidor de retransmisión lleno. Lugar $position de $total en la fila.';
  }

  @override
  String get releaseMouse => 'Liberar mouse';

  @override
  String get rememberRemoteAccessPermission =>
      'Recordar autorización de control remoto';

  @override
  String get remoteAccessUnavailableCheckAgain =>
      'Control remoto no disponible por ahora. Vuelve a verificarlo.';

  @override
  String get remoteAssist => 'Asistencia remota';

  @override
  String get remoteClipboardUnchanged => 'No se envió al portapapeles remoto';

  @override
  String remoteCommandSent(Object command) {
    return 'Comando “$command” enviado';
  }

  @override
  String get remoteControl => 'Control remoto';

  @override
  String get remoteControlBlacklist =>
      'Usuarios bloqueados para el control remoto';

  @override
  String get remoteControlDisabled =>
      'La computadora de destino no permite el control remoto.';

  @override
  String get remoteDevice => 'Dispositivo remoto';

  @override
  String get remoteDirectoryMissing =>
      'La carpeta no existe en la computadora de destino. Revisa la ruta.';

  @override
  String get remoteFileLimitReached =>
      'Se alcanzó el límite de archivos remotos visibles.';

  @override
  String get remoteHistoryPastYear =>
      'Historial de control remoto del último año';

  @override
  String remotePermissionsRequired(Object count, Object permissions) {
    return 'Autorizar conexión remota (permisos pendientes: $count - $permissions)';
  }

  @override
  String get remotePower => 'Encendido y apagado remotos';

  @override
  String get remotePowerActionFailed => 'Error en el control remoto de energía';

  @override
  String get remotePowerCanTBeAppliedToThisDevice =>
      'No se puede controlar la energía de este dispositivo de forma remota.';

  @override
  String get remotePowerDisabled =>
      'El encendido y apagado remotos están desactivados en la computadora de destino.';

  @override
  String remotePowerFailure(Object reason) {
    return 'Error en el control remoto de energía ($reason)';
  }

  @override
  String get remotePowerLocked =>
      'Cuenta bloqueada. El control remoto de energía no está disponible.';

  @override
  String get remotePowerSameAccount =>
      'El control remoto de energía solo está disponible para computadoras de la misma cuenta.';

  @override
  String get remotePowerSignIn =>
      'Inicia sesión con la misma cuenta para usar el control remoto de energía.';

  @override
  String get remotePowerUnsupported =>
      'El dispositivo de destino aún no admite el encendido y apagado remotos o no se ha recibido la dirección MAC del adaptador de red.';

  @override
  String get remoteUpdate => 'Actualización remota';

  @override
  String get remoteUpdateBusy =>
      'El dispositivo remoto está en uso. Vuelve a intentarlo cuando esté libre.';

  @override
  String get remoteUpdateCurrent =>
      'El dispositivo remoto ya tiene la última versión disponible.';

  @override
  String get remoteUpdateFailed =>
      'No se pudo iniciar la actualización remota. Vuelve a intentarlo más tarde.';

  @override
  String remoteUpdatePrompt(Object device) {
    return '¿Quieres que $device busque e instale la última versión disponible? El dispositivo se desconectará temporalmente durante la actualización.';
  }

  @override
  String get remoteUpdateStarted =>
      'El dispositivo remoto inició la actualización.';

  @override
  String get remoteUpdateUnavailable =>
      'El dispositivo remoto está desconectado o aún no admite actualizaciones remotas.';

  @override
  String get remoteUpdateUnconfirmed =>
      'No se recibió confirmación del dispositivo remoto. Revisa su estado más tarde.';

  @override
  String get remoteUser => 'Usuario de control remoto';

  @override
  String get remoteWakeNotes => 'Cómo encender el equipo de forma remota';

  @override
  String get removalFailed => 'Error al quitar';

  @override
  String get remove2Fa => 'Desactivar 2FA';

  @override
  String get removeDevice => 'Quitar dispositivo';

  @override
  String get removeFromBlocklist =>
      '¿Quitar de la lista de usuarios bloqueados?';

  @override
  String removeItemPrompt(Object name) {
    return '¿Quitar “$name”?';
  }

  @override
  String get removeQuickLaunchApp => 'Eliminar acceso de inicio rápido';

  @override
  String removeQuickLaunchPrompt(Object app) {
    return '¿Quitar $app? Los archivos del programa permanecerán en la computadora de destino.';
  }

  @override
  String get removeRecoveryEmail => '¿Quitar el correo de recuperación?';

  @override
  String get rename => 'Cambiar nombre';

  @override
  String get renameDevice => 'Cambiar nombre del dispositivo';

  @override
  String get renameFailed => 'Error al cambiar el nombre';

  @override
  String requestFailure(Object reason) {
    return 'Error de solicitud ($reason)';
  }

  @override
  String get requestingCloudRelay => 'Solicitando retransmisión en la nube';

  @override
  String get resend => 'Solicitar otro código';

  @override
  String get resetPassword => 'Recuperar y restablecer la contraseña';

  @override
  String get resetPasswordLabel => 'Confirmar restablecimiento de contraseña';

  @override
  String get resetToBlack => 'Volver a la pantalla negra';

  @override
  String get resetToStandardControllerLayout =>
      'Distribución predeterminada del control estándar restaurada';

  @override
  String get resolution => 'Resolución';

  @override
  String get resolutionLimitHint =>
      'Se supera el límite de decodificación de Linux. Reduce el total a 16,777,216 píxeles o menos.';

  @override
  String get restart => 'Reiniciar';

  @override
  String restartCommandSent(Object device, Object seconds) {
    return 'Comando de reinicio enviado a “$device”. La computadora se reiniciará en unos $seconds segundos.';
  }

  @override
  String get restore => 'Restaurar';

  @override
  String get restoreAccessibilityHint =>
      'Bloqueo automático no disponible. Vuelve a conceder a Osmium el permiso de accesibilidad.';

  @override
  String get restoreDefaults => 'Restaurar distribución predeterminada';

  @override
  String get restoreHostSpeakers => 'Reactivar bocinas del dispositivo remoto';

  @override
  String get restoreTheDefaultLayout =>
      '¿Restaurar la distribución predeterminada?';

  @override
  String resumeConnectionTo(Object target) {
    return 'Recuperar la última conexión interrumpida - $target';
  }

  @override
  String get resumeEnterCode =>
      'Vuelve a ingresar el código de control remoto.';

  @override
  String get resumeTransferFailed =>
      'No se puede reanudar la transferencia anterior.';

  @override
  String get reuseHostPermissions =>
      'Dar prioridad a los permisos existentes al reactivar el control remoto';

  @override
  String get reverseControlPrompt =>
      'No puedes conectarte al dispositivo que controla este equipo. Primero desconecta esa sesión.';

  @override
  String get reverseScrollDirection => 'Invertir la rueda del mouse';

  @override
  String get revoke => 'Deshacer';

  @override
  String get revokeLoginKey => '¿Revocar la clave de inicio de sesión?';

  @override
  String get rightBumperRb => 'RB - Botón superior derecho';

  @override
  String get rightStickClickR3 => 'R3 - Presionar palanca derecha';

  @override
  String get rightStickXAxis => 'Palanca derecha - Eje X';

  @override
  String get rightStickYAxis => 'Palanca derecha - Eje Y';

  @override
  String get rightTriggerRt => 'RT - Gatillo derecho';

  @override
  String get sameAccount => 'Misma cuenta';

  @override
  String get sameAccountControlOnly =>
      'Solo los dispositivos con sesión iniciada en la misma cuenta pueden controlar la computadora de destino.';

  @override
  String get saveLoginKey => 'Guardar clave de inicio de sesión';

  @override
  String get scanWithOsmiumMobileApp =>
      'Escanea el código QR con Osmium en tu celular.';

  @override
  String get scannedCompleteVerificationOnPhone =>
      'Código escaneado. Completa la verificación de seguridad en tu celular.';

  @override
  String get screenCaptureTimedOut => 'Tiempo agotado al capturar la pantalla.';

  @override
  String get screenLockFailed =>
      'Error al bloquear la pantalla automáticamente. Revisa el permiso de accesibilidad de Osmium.';

  @override
  String get screenLocked => 'Pantalla bloqueada';

  @override
  String get screenRecording => 'Grabación de pantalla';

  @override
  String get screenRecordingPermissionHint =>
      'Permite que Osmium grabe la pantalla en Configuración del Sistema.';

  @override
  String get screenRecordingSettingsHint =>
      'Esta copia de Osmium no tiene permiso para grabar la pantalla. Si “Grabación de pantalla y audio del sistema” ya está activada, cierra Osmium por completo y vuelve a abrirlo o consulta la ayuda sobre permisos.';

  @override
  String get screenSharing => 'Compartir pantalla';

  @override
  String get screenSharingCancelled =>
      'Autorización para compartir cancelada. Haz clic en “Autorizar conexión remota” para volver a solicitarla.';

  @override
  String get screenSharingFailed =>
      'No se puede compartir la pantalla. Revisa la conexión del monitor y los permisos de grabación de pantalla y accesibilidad.';

  @override
  String get screenSharingStopped =>
      'Se interrumpió el uso compartido de pantalla. Revisa los permisos o vuelve a activar “Permitir control remoto”.';

  @override
  String screenSharingWith(Object controller) {
    return 'Compartiendo pantalla - $controller';
  }

  @override
  String get secureAccountHint =>
      'Vincula tu correo y crea una contraseña en “Mi perfil” para usar el encendido y apagado remotos.';

  @override
  String get securityCheckCancelled => 'Verificación humana cancelada';

  @override
  String get securityVerification => 'Verificación de seguridad';

  @override
  String get selectPc => 'Elegir computadora';

  @override
  String get sendClipboard => 'Enviar portapapeles';

  @override
  String get sendCodeAndContinue => 'Solicitar código y continuar';

  @override
  String get sendFile => 'Enviar archivos';

  @override
  String get sendInvite => 'Enviar invitación';

  @override
  String get sent => 'Enviado';

  @override
  String get sentToRemoteClipboard => 'Enviado al portapapeles remoto';

  @override
  String get serverUnreachableTitle => 'No se puede conectar con el servidor';

  @override
  String get serviceTemporarilyUnavailable =>
      'Servicio no disponible. Vuelve a intentarlo más tarde.';

  @override
  String get sessionAccount => 'Inicio de sesión y cuenta';

  @override
  String get sessionActionsPaused =>
      'Este equipo está bajo control remoto. Las acciones remotas están en pausa.';

  @override
  String sessionConnected(Object device) {
    return 'Conectado - $device';
  }

  @override
  String get sessionEncryptionMismatch =>
      'La configuración de cifrado no coincide. Activa o desactiva la transmisión cifrada tanto en el equipo remoto como en el dispositivo de control.';

  @override
  String get sessionEnded => 'Sesión finalizada';

  @override
  String get sessionExpiredPleaseSignInAgain =>
      'La sesión ya no es válida. Vuelve a iniciar sesión.';

  @override
  String get sessionExpiredPleaseTryAgain =>
      'La verificación venció. Vuelve a intentarlo.';

  @override
  String get sessionLoadFailed =>
      'La ventana de control remoto no recibió los datos de conexión. Ciérrala y vuelve a conectarte.';

  @override
  String get sessionNoLongerActive =>
      'La sesión remota terminó o cambió quien controla el equipo. Revisa la sesión actual.';

  @override
  String get sessionResponseTimeout =>
      'No se recibió el resultado. Revisa el estado de la sesión actual.';

  @override
  String get sessionStartUnavailable =>
      'Este dispositivo no puede iniciar el control remoto en este momento.';

  @override
  String get sessionWindowAlreadyOpen =>
      'La ventana de control remoto de este dispositivo ya está abierta.';

  @override
  String get setEmail => 'Configurar correo';

  @override
  String get setPassword => 'Crear contraseña';

  @override
  String get setRecoveryEmail => 'Configurar correo de recuperación';

  @override
  String get setUpTwoStepVerification => 'Configurar verificación en dos pasos';

  @override
  String get settings => 'Configuración';

  @override
  String shareDeviceCredentials(Object deviceId, Object accessCode) {
    return 'ID de dispositivo de Osmium: $deviceId | Código de control remoto: $accessCode';
  }

  @override
  String get sharedFoldersHint =>
      'Los dispositivos de la misma cuenta pueden consultar, subir y descargar archivos según los permisos del sistema. Si activas esta opción manualmente, podrán transferir archivos incluso con el control remoto desactivado. Al desactivarla, se cerrarán las conexiones independientes de archivos y se impedirán otras nuevas.';

  @override
  String sharedLayoutDescription(Object layout) {
    return 'Compartieron contigo la configuración de controles “$layout”.';
  }

  @override
  String get sharingThisPc => 'Este dispositivo está bajo control remoto';

  @override
  String get showCode => 'Mostrar código de verificación';

  @override
  String get showMenuBarIcon => 'Mostrar icono en la barra de menús';

  @override
  String get showNotificationOnConnection =>
      'Mostrar notificación del sistema al conectar';

  @override
  String get showPerformanceHudByDefault =>
      'Mostrar de forma predeterminada el panel flotante de rendimiento';

  @override
  String get showPerformanceStats => 'Mostrar estadísticas de rendimiento';

  @override
  String get showSameAccountDevicesInSidebar =>
      'Mostrar dispositivos de la misma cuenta en la barra lateral';

  @override
  String showSidebarItem(Object item) {
    return '$item Mostrar en la barra lateral';
  }

  @override
  String get showThisDeviceInSidebar =>
      'Mostrar este dispositivo en la barra lateral';

  @override
  String get shutDown => 'Apagar';

  @override
  String get shutDownLabel => 'Apagar de forma remota';

  @override
  String shutdownCommandSent(Object device, Object seconds) {
    return 'Comando de apagado enviado a “$device”. La computadora se apagará en unos $seconds segundos.';
  }

  @override
  String get sidebar => 'Mostrar en la barra lateral';

  @override
  String get signIn => 'Ir al inicio de sesión';

  @override
  String get signInCancelled => 'Inicio de sesión con código QR cancelado.';

  @override
  String get signInFailed => 'Error de inicio de sesión';

  @override
  String get signInLabel => 'Iniciar sesión con una cuenta existente';

  @override
  String get signInMethodAlreadyLinked =>
      'Esta cuenta ya está vinculada a esa plataforma.';

  @override
  String get signInMethodUnavailable =>
      'Método de inicio de sesión no disponible. Vuelve a intentarlo más tarde o inicia sesión con tu correo.';

  @override
  String get signInNow => 'Iniciar sesión ahora';

  @override
  String get signInRequired => 'Inicia sesión en tu cuenta.';

  @override
  String get signInToInitiateRemoteControl =>
      'Inicia sesión antes de iniciar el control remoto.';

  @override
  String get signInToTheSameAccountToEnable =>
      'Inicia sesión con la misma cuenta antes de activar la transferencia de archivos.';

  @override
  String get signInToTheSameAccountToUse =>
      'Inicia sesión con la misma cuenta para usar la pantalla extendida inalámbrica.';

  @override
  String get signInToUseWirelessDisplays =>
      'Inicia sesión antes de usar la pantalla extendida inalámbrica.';

  @override
  String get signInToYourOsmiumAccountFirst =>
      'Inicia sesión en tu cuenta de Osmium.';

  @override
  String get signInWasNotCompletedPleaseTryAgain =>
      'Autorización de inicio de sesión incompleta. Vuelve a intentarlo.';

  @override
  String get signInWithLoginKey =>
      'Iniciar sesión con una clave de inicio de sesión';

  @override
  String get signInWithTheSameAccountOnMobile =>
      'En un plazo de 30 días, usa la misma cuenta y abre Mi perfil - Taller de controles - Bandeja de entrada en el celular o Plantillas de controles - Administrar plantillas - Bandeja de entrada en Windows. Revisa los botones y selecciona Confirmar recepción.';

  @override
  String get signOut => 'Cerrar sesión';

  @override
  String get signOutLabel => 'Cerrar sesión en el dispositivo';

  @override
  String get signOutOfThisAccount => '¿Cerrar la sesión de esta cuenta?';

  @override
  String signOutPrompt(Object account) {
    return '¿Cerrar la sesión de “$account”?';
  }

  @override
  String get signalingDisconnectedPleaseTryAgain =>
      'Se perdió la conexión con el servidor. Vuelve a intentarlo.';

  @override
  String get signalingIsnTAvailableTryAgainShortly =>
      'No se puede conectar con el servidor en este momento. Vuelve a intentarlo más tarde.';

  @override
  String get signalingServer => 'Servidor de señalización';

  @override
  String get signalingServerDisconnected => 'Sin conexión con el servidor';

  @override
  String get signalingUnavailable =>
      'No se puede conectar con el servidor. Revisa la red y vuelve a intentarlo.';

  @override
  String get signalingUnavailableTryAgain =>
      'No se puede conectar con el servidor. Vuelve a intentarlo.';

  @override
  String get signedInAccountDevices =>
      'Dispositivos con sesión iniciada en la misma cuenta';

  @override
  String get signingIn => 'Iniciando sesión…';

  @override
  String get softwareEncoding => 'Codificación por software';

  @override
  String get softwareUpdate => 'Actualización de software';

  @override
  String get sourceFileChanged => 'El archivo de origen cambió';

  @override
  String get sourceFileChangedRefreshAndTryAgain =>
      'El archivo de origen cambió. Actualiza y vuelve a intentarlo.';

  @override
  String get standaloneFileTransfer =>
      'Transferencia independiente de archivos';

  @override
  String get standaloneTransfersRequireTheSameAccount =>
      'La transferencia independiente de archivos solo funciona entre dispositivos de la misma cuenta.';

  @override
  String get standardMode => 'Estándar';

  @override
  String startFolder(Object path) {
    return 'Carpeta inicial: $path';
  }

  @override
  String get startRemoteAssist => 'Iniciar asistencia remota';

  @override
  String get startRemoteControl => 'Iniciar control remoto';

  @override
  String get startViewing => 'Comenzar a ver';

  @override
  String get startingHardwareLowLatencyDecoding =>
      'Iniciando decodificación por hardware de baja latencia';

  @override
  String get startingVideoDecoder => 'Iniciando decodificación de video';

  @override
  String stepProgress(Object current, Object total) {
    return 'Paso $current de $total';
  }

  @override
  String get streamAuthenticationFailed =>
      'Error de autenticación de la transmisión';

  @override
  String streamStats(Object lossPercent, Object decodeMillis) {
    return 'Pérdida $lossPercent% - Decodificación $decodeMillis ms';
  }

  @override
  String get streamSystemAudio => 'Transmitir sonido del sistema';

  @override
  String get streamWindowMode => 'Modo de ventana de la transmisión';

  @override
  String get stunPort => 'Puerto STUN';

  @override
  String get swapABAndXYFaceButtons => 'Intercambiar A/B y X/Y en el control';

  @override
  String get smartMouseMode => 'Mouse inteligente';

  @override
  String get swapMouseButtons =>
      'Intercambiar los botones izquierdo y derecho del mouse';

  @override
  String switchingDisplay(Object display) {
    return 'Cambiando al monitor $display';
  }

  @override
  String get syncThisClipboard => 'Permitir sincronizar el portapapeles local';

  @override
  String get syncingClipboard => 'Sincronizando portapapeles';

  @override
  String get systemScreenPickerHint =>
      'Elige la pantalla que quieres compartir en la ventana del sistema.';

  @override
  String get systemService => 'Servicio del sistema para acceso desatendido';

  @override
  String get systemServiceActionFailed =>
      'Error al actualizar el servicio del sistema';

  @override
  String get systemServiceActive => 'Instalado';

  @override
  String get systemServiceCredentialHint =>
      'Inicia sesión en tu cuenta o activa un código de seguridad fijo para poder conectarte antes del inicio de sesión del sistema.';

  @override
  String get systemServiceDescription =>
      'Al encender el equipo o cerrar sesión, Osmium se ejecutará en segundo plano para que puedas conectarte a la pantalla de inicio de sesión de macOS. Si usas FileVault, primero tendrás que desbloquear el disco.';

  @override
  String get systemServiceInactive => 'No instalado';

  @override
  String get systemServiceInstall => 'Instalar';

  @override
  String get systemServiceInstalledToast => 'Servicio del sistema instalado';

  @override
  String get systemServiceMoveToApplications =>
      'Primero mueve Osmium a la carpeta Aplicaciones.';

  @override
  String get systemServiceNeedsRepair => 'Requiere reparación';

  @override
  String get systemServiceNeedsRepairHint =>
      'La ruta del servicio no coincide con la de esta app. Repara el servicio.';

  @override
  String get systemServiceReinstall => 'Reinstalar';

  @override
  String get systemServiceRepair => 'Reparar';

  @override
  String get systemServiceUninstall => 'Desinstalar';

  @override
  String get systemServiceUninstallMessage =>
      'Si desinstalas el servicio, no podrás conectarte a esta Mac de forma remota antes de iniciar sesión en macOS.';

  @override
  String get systemServiceUninstallTitle =>
      '¿Desinstalar el servicio del sistema?';

  @override
  String get systemServiceUninstalledToast =>
      'Servicio del sistema desinstalado';

  @override
  String get systemSettings => 'Configuración del Sistema';

  @override
  String get targetAddress => 'Dirección de destino';

  @override
  String get targetAlreadyControlled =>
      'Otro dispositivo ya controla el dispositivo de destino de forma remota.';

  @override
  String get targetComputerDoesNotBelongToYourAccount =>
      'El dispositivo de destino no pertenece a tu cuenta. No puedes realizar esta acción.';

  @override
  String get targetComputerIsCurrentlyOffline =>
      'La computadora de destino está desconectada. No se puede verificar ni iniciar el programa.';

  @override
  String get targetConnectionTimeout =>
      'Se agotó el tiempo de conexión. Verifica que el dispositivo de destino esté en línea.';

  @override
  String get targetDeviceHasDisabledRemoteControl =>
      'El control remoto está desactivado en el dispositivo de destino.';

  @override
  String get targetOffline => 'El dispositivo de destino se desconectó.';

  @override
  String get targetPort => 'Puerto de destino';

  @override
  String get targetSessionBusy =>
      'Hay otra sesión remota en curso en la computadora de destino. Vuelve a intentarlo más tarde.';

  @override
  String get taskManager => 'Administrador de tareas';

  @override
  String get temporaryCode => 'Conexión directa con código temporal';

  @override
  String get temporaryCodeRefreshPolicy => 'Renovación del código temporal';

  @override
  String terminalAccessPrompt(Object device) {
    return 'El dispositivo $device solicita abrir una terminal en este equipo. Si lo permites, podrá ejecutar comandos con los permisos del usuario local.';
  }

  @override
  String get theAccountIsLockedUnlockItFirst =>
      'Cuenta bloqueada. Desbloquéala primero.';

  @override
  String get theCodeExpiredRequestANewOne => 'El código venció. Solicita otro.';

  @override
  String get theDeviceDidNotAcceptTheFileChannel =>
      'El dispositivo de destino no aceptó el canal de archivos.';

  @override
  String get theDeviceIsBusyWithAnotherFile =>
      'El dispositivo de destino está procesando otros archivos.';

  @override
  String get theHostDeclinedTheConnection =>
      'El equipo de destino rechazó la conexión.';

  @override
  String get theHostRefusedTheTransfer =>
      'El equipo remoto rechazó la recepción.';

  @override
  String get theMailServerTimedOutTryAgainLater =>
      'Se agotó el tiempo de respuesta del servidor de correo. Vuelve a intentarlo más tarde.';

  @override
  String get theOtherSideDeclinedThisConnection =>
      'La otra persona rechazó la conexión.';

  @override
  String get theQrCodeChangedPleaseScanAgain =>
      'El estado del código QR cambió. Vuelve a escanearlo.';

  @override
  String get theRemoteDeviceDeclinedThisMapping =>
      'El dispositivo remoto rechazó este mapeo.';

  @override
  String get theTargetDeviceDidNotAuthorizeThisAction =>
      'El dispositivo de destino no autorizó esta operación.';

  @override
  String get theTargetDeviceIsCurrentlyOffline =>
      'El dispositivo de destino está desconectado.';

  @override
  String get themeColorReset => 'Restablecer valores predeterminados';

  @override
  String get thirdPartySignInAccounts => 'Cuentas de terceros vinculadas';

  @override
  String get thirdPartySignInIsTemporarilyUnavailable =>
      'Los métodos de inicio de sesión externos no están disponibles ahora.';

  @override
  String get thisActionCannotBeUndone => 'Esta acción no se puede deshacer.';

  @override
  String get thisAppIsLocatedOnTheCurrentComputer =>
      'El programa está en esta computadora y no puedes controlarla de forma remota desde aquí. Toca este icono en un celular o haz clic en él en otra computadora con la misma cuenta para iniciarlo de forma remota, o ábrelo directamente en este equipo.';

  @override
  String get thisDevice => 'Este dispositivo';

  @override
  String get thisDeviceCannotHandleTheFilePath =>
      'El dispositivo de destino no puede procesar esta ruta de archivo.';

  @override
  String thisDeviceDetails(Object name, Object deviceId) {
    return '$name - $deviceId - Local';
  }

  @override
  String get thisDeviceDoesNotSupportWirelessDisplays =>
      'El dispositivo de destino no admite la pantalla extendida inalámbrica.';

  @override
  String get thisDeviceHasNoMappings =>
      'Este dispositivo aún no tiene puertos mapeados.';

  @override
  String thisDeviceLabel(Object device) {
    return '$device (local)';
  }

  @override
  String get thisEmailAddressIsAlreadyRegistered =>
      'Esta dirección de correo ya está registrada.';

  @override
  String get thisEmailIsAlreadyInUse =>
      'La dirección de correo ya está en uso.';

  @override
  String get thisPcRemotePower => 'Encendido y apagado remotos de este equipo';

  @override
  String get thisServerDoesnTAcceptSignUpsYet =>
      'Este servidor aún no admite registros.';

  @override
  String get thisServerHasnTConfiguredEmailDeliveryYet =>
      'El servidor aún no tiene configurado el envío de códigos por correo.';

  @override
  String get thisSignInRequestWasCancelled =>
      'Solicitud de inicio de sesión cancelada';

  @override
  String timeoutCountdown(Object seconds) {
    return 'Faltan $seconds s para que se agote el tiempo';
  }

  @override
  String get todaysRegistrationLimitHasBeenReached =>
      'Se alcanzó el límite de registros de hoy.';

  @override
  String get toggleConfirmationPrompt =>
      'Activar o desactivar la confirmación de acceso';

  @override
  String get tooManyAttemptsTryAgainLater =>
      'Demasiados intentos. Vuelve a intentarlo más tarde.';

  @override
  String get tooManyIncorrectAttemptsTryAgainLater =>
      'Demasiados intentos con un correo incorrecto. Vuelve a intentarlo más tarde.';

  @override
  String get tooManyIncorrectCodesRequestANewOne =>
      'Demasiados códigos incorrectos. Solicita otro.';

  @override
  String get tooManyItemsInFolder =>
      'La carpeta contiene demasiados elementos.';

  @override
  String get tooManyRequestsPleaseTryAgainShortly =>
      'Demasiadas solicitudes. Vuelve a intentarlo más tarde.';

  @override
  String get tools => 'Herramientas';

  @override
  String get transferFailed => 'Error de transferencia';

  @override
  String get transferTimedOut => 'Tiempo de transferencia agotado';

  @override
  String get transferringClipboardFiles =>
      'Transfiriendo archivos del portapapeles';

  @override
  String get turnOffEndToEndEncryption =>
      '¿Desactivar el cifrado de extremo a extremo?';

  @override
  String get turnOffMicrophone => 'Desactivar micrófono';

  @override
  String get turnOffTwoStepVerification =>
      '¿Desactivar la verificación en dos pasos?';

  @override
  String get twoFactorAuthentication2Fa => 'Verificación en dos pasos (2FA)';

  @override
  String get unableToOpenTheDownloadLink =>
      'No se puede abrir el vínculo de descarga.';

  @override
  String get unexpectedVerificationDomain =>
      'Solicitud rechazada por un dominio de verificación no válido.';

  @override
  String get unknown => 'Desconocido';

  @override
  String get unknownLocation => 'Ubicación desconocida';

  @override
  String get unlink => 'Desvincular';

  @override
  String unlinkAccountPrompt(Object provider) {
    return '¿Desvincular $provider?';
  }

  @override
  String get unlock => 'Desbloquear';

  @override
  String get unlockAccount => 'Desbloquear cuenta';

  @override
  String get unlockUltraBitrate => 'Permitir tasas de bits muy altas';

  @override
  String get unmute => 'Activar sonido';

  @override
  String get unsafeDestinationVolume =>
      'El disco de destino no permite guardar archivos de forma segura. Elige otro disco.';

  @override
  String get unsafeFileDestination =>
      'El disco local no permite guardar archivos de forma segura. Elige otro disco.';

  @override
  String get unsupportedEncoderConfig =>
      'El dispositivo remoto no admite la configuración de codificación actual.';

  @override
  String get unsupportedSignInMethod =>
      'Método de inicio de sesión no compatible';

  @override
  String get up => 'Subir un nivel';

  @override
  String get upToDate => 'Ya tienes la última versión';

  @override
  String get update => 'Actualizar';

  @override
  String get upload => 'Subir';

  @override
  String get uploadComplete => 'Carga completada';

  @override
  String get uploadIncomplete => 'Carga incompleta';

  @override
  String get useAsExtendedDisplay => 'Usar como pantalla extendida';

  @override
  String get useEvenDimensionsSuchAs19201080 =>
      'Ingresa una resolución válida con dimensiones pares, como 1920×1080.';

  @override
  String get username => 'Nombre de usuario';

  @override
  String get verification => 'Verificación por correo';

  @override
  String verificationCodeSentTo(Object email) {
    return 'Ingresa el código de 6 dígitos de $email.';
  }

  @override
  String get verificationEmailFailed =>
      'Error al enviar el correo con el código. Vuelve a intentarlo más tarde.';

  @override
  String get mailRejected =>
      'El servidor de destino rechazó el mensaje. Revisa la dirección de correo o elige otro método de verificación.';

  @override
  String get errorCodeReference => 'Tabla de códigos de error';

  @override
  String get errorCodeReferenceOpen => 'Ver tabla';

  @override
  String get errorCodeReferenceUnavailable =>
      'No se puede leer la tabla local de códigos de error.';

  @override
  String get verificationExpired => 'La verificación ya no es válida.';

  @override
  String get verificationExpiredPleaseTryAgain =>
      'La verificación ya no es válida. Vuelve a intentarlo.';

  @override
  String get verificationFailed => 'Error de verificación';

  @override
  String get verificationLabel => 'Método de verificación:';

  @override
  String get verificationRateLimit =>
      'Se enviaron demasiados códigos. Vuelve a intentarlo más tarde.';

  @override
  String get verifySignIn => 'Verificar e iniciar sesión';

  @override
  String get verifyingTheSecurityKey => 'Verificando la clave de seguridad';

  @override
  String get version => 'Versión del programa';

  @override
  String get video => 'Imagen';

  @override
  String get videoBitrate => 'Tasa de bits de video';

  @override
  String get videoChangesHint =>
      'Puedes cambiar la calidad de imagen, los FPS y la codificación para la próxima conexión. Desconéctate antes de cambiar los permisos de acceso y la configuración de seguridad.';

  @override
  String get videoCodec => 'Formato de codificación de video';

  @override
  String get viewBack => 'View - Vista';

  @override
  String get viewOnly => 'Solo vista';

  @override
  String get viewOnlyLabel => 'Solo vista';

  @override
  String get viewOnlyMode => 'Modo de vista';

  @override
  String get viewOnlyReconnectForInput =>
      'Solo vista (vuelve a conectarte para solicitar el control)';

  @override
  String get viewRequest => 'Solicitud de visualización recibida';

  @override
  String get viewThisScreen => 'Ver la pantalla de este equipo';

  @override
  String get virtualAudioAttachFailed =>
      'Error al montar el dispositivo de audio virtual remoto. Vuelve a intentarlo.';

  @override
  String get virtualDisplayCreationFailed =>
      'El equipo remoto no pudo crear la pantalla extendida virtual. Vuelve a intentarlo.';

  @override
  String virtualDisplayDetails(
    Object width,
    Object height,
    Object refreshRate,
    Object index,
    Object suffix,
  ) {
    return '$width × $height - $refreshRate Hz - Pantalla virtual #$index$suffix';
  }

  @override
  String get virtualDisplayRequirements =>
      'El equipo remoto no tiene instalado el controlador de pantalla extendida virtual o no tiene permiso para grabar la pantalla.';

  @override
  String get virtualDisplaysRequireMacos123OrLater =>
      'Esta versión de macOS no admite pantallas extendidas virtuales. Se requiere macOS 12.3 o posterior.';

  @override
  String get visualControllerMapperLiveTester =>
      'Asignación gráfica de botones y prueba en tiempo real';

  @override
  String waitSeconds(Object seconds) {
    return 'Espera $seconds s';
  }

  @override
  String get waitingForBrowserAuthorization =>
      'Esperando autorización en el navegador';

  @override
  String get waitingForRelayPeer =>
      'Esperando al otro dispositivo en el servidor de retransmisión';

  @override
  String get waitingForSystemPermission =>
      'Esperando autorización del sistema…';

  @override
  String get waitingForTheOtherDeviceToPaste =>
      'Esperando a que la otra persona pegue los archivos';

  @override
  String wakeAlreadyOnline(Object device) {
    return '“$device” ya está en línea. No hace falta activarlo.';
  }

  @override
  String get wakeOnLanRequirements =>
      'Para activar el equipo por red se necesita una conexión por cable y activar “Activar para permitir el acceso a la red” en Configuración del Sistema de macOS.';

  @override
  String get wakeUpWol => 'Encender de forma remota';

  @override
  String wakeViaLan(Object device) {
    return 'Señal de encendido enviada a “$device” por la red local. Si está en otra red wifi o local, se necesita una computadora en línea de la misma cuenta en la red de destino.';
  }

  @override
  String wakeViaPeers(Object device, Object count) {
    return 'Señal de encendido enviada a “$device” por la red local y con ayuda de $count dispositivos en línea. Espera entre 15 y 60 segundos.';
  }

  @override
  String get waylandPortalHint =>
      'No se puede compartir la pantalla en Wayland. Revisa el portal de control remoto del escritorio y vuelve a intentarlo.';

  @override
  String get dismissForSession => 'No volver a avisar en esta sesión';

  @override
  String get showNetworkQualityWarnings =>
      'Mostrar advertencias de calidad de red';

  @override
  String get weakNetworkNotice =>
      'Red inestable. La imagen y los controles podrían sufrir retrasos.';

  @override
  String get wechat => ' - WeChat';

  @override
  String get wechatLabel => 'WeChat';

  @override
  String get window => 'Ventana';

  @override
  String windowsFrameRateLimit(Object requested, Object limit) {
    return 'La transmisión está configurada a $requested fps y supera el límite de $limit fps del equipo Windows remoto.';
  }

  @override
  String get wirelessDisplayEligibility =>
      'Solo puedes usar celulares, tabletas o dispositivos macOS de la misma cuenta como pantallas extendidas inalámbricas.';

  @override
  String get wirelessDisplayInvitation =>
      'Invitación para usar la pantalla extendida inalámbrica';

  @override
  String wirelessDisplayInvite(Object device, Object deviceId) {
    return 'El dispositivo “$device” ($deviceId) de tu cuenta solicita usar esta Mac como pantalla extendida inalámbrica.\n\nSi aceptas, verás el escritorio extendido de ese dispositivo en pantalla completa o en una ventana. ¿Lo permites?';
  }

  @override
  String wirelessDisplayLimit(Object limit) {
    return 'Alcanzaste el límite de $limit pantallas extendidas inalámbricas.';
  }

  @override
  String get wirelessDisplayLimitHint =>
      'Usar celulares o tabletas de la misma cuenta como pantallas extendidas inalámbricas de este equipo (hasta 8)';

  @override
  String get wirelessExtendedDisplayConnected =>
      'Pantalla extendida inalámbrica conectada';

  @override
  String get wirelessExtendedDisplays => 'Pantalla extendida inalámbrica';

  @override
  String get working => 'Procesando…';

  @override
  String get youAcceptedThisLayout => 'Ya aceptaste esta configuración.';

  @override
  String get youCanTStartARemoteSessionOnThisDevice =>
      'No puedes controlar este dispositivo de forma remota desde aquí.';

  @override
  String get yourSignInCredentialsExpired =>
      'Las credenciales de inicio de sesión ya no son válidas.';

  @override
  String get hostDisplaySettings =>
      'Configuración de pantalla de Windows en el dispositivo remoto';

  @override
  String get hostDisplayScale => 'Escala del sistema';

  @override
  String get hostDisplayRefreshRate =>
      'Frecuencia de actualización del monitor';

  @override
  String get hostDisplayOrientation => 'Orientación de la pantalla remota';

  @override
  String get hostDisplayHdr => 'HDR del sistema';

  @override
  String get hostDisplayUpdated =>
      'Configuración de pantalla remota actualizada';

  @override
  String get hostDisplayFailed =>
      'No se puede cambiar la configuración de pantalla remota.';

  @override
  String get rotateDefault => 'Orientación predeterminada';

  @override
  String get rotateClockwise => '90° a la derecha';

  @override
  String get rotateHalfTurn => 'Girar 180°';

  @override
  String get rotateCounterclockwise => '90° a la izquierda';

  @override
  String get sessionVirtualDisplay => 'Pantalla virtual';

  @override
  String get createVirtualDisplay => 'Crear pantalla virtual';

  @override
  String get configureVirtualDisplay => 'Ajustar pantalla virtual';

  @override
  String get removeVirtualDisplay => 'Cerrar pantalla virtual';

  @override
  String get virtualDisplayWidth => 'Ancho (píxeles)';

  @override
  String get virtualDisplayHeight => 'Alto (píxeles)';

  @override
  String get virtualDisplayRefresh => 'Frecuencia de actualización (Hz)';

  @override
  String get virtualDisplayLimits =>
      'Hasta 3840×2160 y 240 Hz. La transmisión depende del rendimiento del dispositivo remoto y de la calidad de la conexión.';

  @override
  String get virtualDisplayAdjustHint =>
      'Al ajustar la pantalla virtual, se volverá a conectar. Windows podría mover las apps abiertas a otras pantallas.';

  @override
  String get virtualDisplayInvalidMode =>
      'El ancho y el alto deben ser números pares de al menos 320 píxeles. El lado largo admite hasta 3840 píxeles y el corto, hasta 2160. La frecuencia debe ser un número entero entre 30 y 240 Hz.';

  @override
  String get virtualDisplayDriverRequired =>
      'Instala el controlador de pantalla extendida virtual en la configuración del dispositivo Windows remoto y vuelve a intentarlo.';

  @override
  String get virtualDisplayApplying => 'Configurando pantalla virtual…';

  @override
  String get virtualDisplayRemoving => 'Cerrando pantalla virtual…';

  @override
  String virtualDisplayReady(Object width, Object height, Object refreshRate) {
    return 'Pantalla virtual lista: $width×$height, $refreshRate Hz';
  }

  @override
  String get virtualDisplayRemoved => 'Pantalla virtual cerrada';

  @override
  String get virtualDisplayFailed =>
      'El dispositivo remoto no pudo aplicar los cambios de la pantalla virtual.';

  @override
  String get virtualDisplayStreamFailed =>
      'Error al iniciar la transmisión de la pantalla virtual. Se volvió a otro monitor.';

  @override
  String get virtualDisplayRestricted =>
      'Para usar la pantalla virtual, ambos dispositivos deben tener iniciada la sesión en la misma cuenta y el dispositivo Windows remoto debe estar desbloqueado.';

  @override
  String get virtualDisplayTimedOut =>
      'El dispositivo remoto aún no confirma los cambios de la pantalla virtual. Revisa la lista de monitores y vuelve a intentarlo.';

  @override
  String get mainBackground => 'Fondo de la ventana principal';

  @override
  String get chooseBackground => 'Elegir imagen';

  @override
  String get changeBackground => 'Cambiar imagen';

  @override
  String get backgroundFile => 'Elegir imagen local';

  @override
  String get backgroundUrl => 'Usar vínculo de imagen';

  @override
  String get backgroundUrlHint =>
      'Ingresa un vínculo directo a la imagen que empiece con https:// o http://';

  @override
  String get backgroundRemove => 'Quitar';

  @override
  String get backgroundError =>
      'No se puede cargar el fondo. Revisa la imagen o el vínculo. El archivo no debe superar los 64 MB.';

  @override
  String get backgroundDeleteError =>
      'No se puede borrar la copia del fondo. Revisa los permisos del archivo y vuelve a intentarlo.';

  @override
  String get backgroundAccent => 'Extraer colores del fondo automáticamente';

  @override
  String get backgroundAccentNeutral =>
      'No se detectó un color dominante. Se conservará el color del tema actual.';

  @override
  String get accentColor => 'Color del tema';

  @override
  String get accentReset => 'Restablecer valores predeterminados';

  @override
  String get accentPresets => 'Colores predefinidos';

  @override
  String get accentHex => 'Código de color hexadecimal';

  @override
  String get shellAssistance => 'Asistencia por shell';

  @override
  String shellWindowTitle(Object device) {
    return 'Shell remoto - $device';
  }

  @override
  String get shellWaitingForApproval =>
      'Esperando a que el dispositivo remoto confirme la solicitud de shell remoto…';

  @override
  String shellConnected(Object device) {
    return 'Remoto - $device';
  }

  @override
  String get shellDisconnected => 'Shell remoto desconectado';

  @override
  String get shellConnectionFailed => 'Error al abrir el shell remoto';

  @override
  String get shellTerminalLabel => 'Terminal remota';

  @override
  String get shellErrorSessionEnded => 'Sesión remota finalizada';

  @override
  String get shellErrorUnavailable =>
      'El otro dispositivo no admite la asistencia por shell o el canal de transmisión no está disponible.';

  @override
  String get shellErrorDenied =>
      'El dispositivo remoto rechazó la asistencia por shell.';

  @override
  String get shellErrorBusy =>
      'El dispositivo remoto no puede aceptar la asistencia por shell en este momento.';

  @override
  String get shellErrorApprovalTimeout =>
      'Tiempo agotado al esperar la confirmación del dispositivo remoto';

  @override
  String get shellCredentials => 'Credenciales de acceso al shell';

  @override
  String get shellManageCredentials => 'Administrar';

  @override
  String get shellDeleteSelectedCredential =>
      'Eliminar registros seleccionados';

  @override
  String get shellSelectedCredentialDeleted =>
      'Registros seleccionados eliminados';

  @override
  String get shellCredentialDeleteFailed => 'Error al eliminar';

  @override
  String get shellCloudCredential => 'Nube';

  @override
  String get shellLocalCredential => 'Local';

  @override
  String get shellCloudLoadFailed =>
      'No se pueden cargar los registros de la nube.';

  @override
  String get shellNoCredentials => 'No hay registros guardados';

  @override
  String get actionClose => 'Cerrar';

  @override
  String get layoutsTitle => 'Plantillas de controles';

  @override
  String get layoutsManage => 'Administrar plantillas';

  @override
  String get layoutsMy => 'Mis plantillas';

  @override
  String get layoutsInbox => 'Bandeja de entrada';

  @override
  String get layoutsMarket => 'Tienda de plantillas';

  @override
  String get layoutsMine => 'Historial de publicaciones';

  @override
  String get layoutsGame => 'Buscar juegos';

  @override
  String get layoutsAllGames => 'Todos los juegos';

  @override
  String get layoutsSearch => 'Buscar por nombre o ID';

  @override
  String get layoutsSearchButton => 'Buscar';

  @override
  String get layoutsName => 'Nombre de la plantilla';

  @override
  String get layoutsSelectButton => 'Elegir tecla';

  @override
  String layoutsButtonChoice(Object index, Object label) {
    return '$index - $label';
  }

  @override
  String get layoutsButtonName => 'Nombre de la tecla';

  @override
  String get layoutsButtonNameInvalid =>
      'El nombre de la tecla debe tener entre 1 y 32 caracteres.';

  @override
  String get layoutsButtonTextRejected =>
      'El texto de la tecla no pasó la revisión. Modifícalo y vuelve a intentarlo.';

  @override
  String get layoutsBack => 'Volver a la lista';

  @override
  String get layoutsDelete => 'Eliminar plantilla';

  @override
  String get layoutsDeletePrompt => '¿Eliminar esta plantilla de tu cuenta?';

  @override
  String get layoutsPublished => 'Publicada';

  @override
  String get layoutsRejected => 'No aprobada';

  @override
  String get layoutsIconPending =>
      'Icono en revisión. Se publicará automáticamente cuando se apruebe.';

  @override
  String get layoutsIconUnavailable =>
      'La revisión de iconos no está disponible. Vuelve a enviarlo más tarde.';

  @override
  String get layoutsIconUpdateRejected =>
      'El nuevo icono no pasó la revisión. Se conserva la configuración original.';

  @override
  String get layoutsDeleteListing => 'Eliminar publicación';

  @override
  String get layoutsDeleteListingPrompt =>
      '¿Eliminar la configuración enviada para su publicación?';

  @override
  String get layoutsListingDeleted => 'Configuración pública eliminada.';

  @override
  String get layoutsAccept => 'Confirmar recepción';

  @override
  String get layoutsAcceptPrompt =>
      '¿Aceptar esta plantilla de controles y agregarla a Mis plantillas?';

  @override
  String get layoutsAdd => 'Agregar a Mis plantillas';

  @override
  String get layoutsImported => 'Se agregó a Mis plantillas.';

  @override
  String get layoutsEmpty => 'No hay plantillas que coincidan.';

  @override
  String get layoutsConflict =>
      'La plantilla cambió. Actualiza la lista y vuelve a intentarlo.';

  @override
  String layoutsIdentifier(Object id) {
    return 'ID de plantilla - $id';
  }

  @override
  String layoutsEngagement(Object game, Object uses, Object shares) {
    return '$game - En uso por $uses personas - Compartida con $shares personas';
  }

  @override
  String zeroOrRange(Object min, Object max) {
    return 'Ingresa 0 o un valor entre $min y $max.';
  }

  @override
  String get lockPinMenu => 'PIN de bloqueo…';

  @override
  String get lockPinTitle => 'PIN de bloqueo de Windows';

  @override
  String get lockPinPausedHint =>
      'El último desbloqueo automático no se completó. El autocompletado está en pausa. Vuelve a guardar el PIN para reanudarlo.';

  @override
  String get lockPinSavedHint =>
      'PIN de bloqueo de Windows de este dispositivo guardado y cifrado. Se completará automáticamente cuando la pantalla esté bloqueada.';

  @override
  String get lockPinEmptyHint =>
      'Solo se guarda cifrado en el llavero local para desbloquear automáticamente un dispositivo Windows bloqueado al conectarte con la misma cuenta.';

  @override
  String get lockPinPlaceholder => 'Ingresa un PIN de 4 a 127 dígitos';

  @override
  String get lockPinInvalid =>
      'Ingresa un PIN de 4 a 127 dígitos, solo números.';

  @override
  String get lockPinRemoved => 'PIN de bloqueo de este dispositivo eliminado';

  @override
  String get lockPinSaved => 'PIN de bloqueo de este dispositivo guardado';

  @override
  String get lockPinKeychainError =>
      'No se puede acceder al llavero local para guardar el PIN de bloqueo.';

  @override
  String get lockPinOpenInputFailed =>
      'No se pudo abrir el campo del PIN de Windows. Desbloquea la pantalla manualmente.';

  @override
  String get lockPinAutofillFailed =>
      'Error al completar el PIN de bloqueo. Ingrésalo manualmente.';

  @override
  String get lockPinAutofillPausedNotice =>
      'El último desbloqueo automático no se completó. El autocompletado del PIN está en pausa. Vuelve a guardarlo para reanudarlo.';

  @override
  String get lockPinStateUpdateFailed =>
      'No se puede actualizar el estado del PIN de bloqueo local.';

  @override
  String get yuv444FallbackSuffix => ' (Se cambió a 4:2:0)';

  @override
  String get yuv444FallbackToast =>
      'El decodificador no admite YUV 4:4:4. Se cambió automáticamente a YUV 4:2:0.';

  @override
  String get yuv444Hint =>
      'Conserva todo el detalle de color para que el texto y el código se vean más nítidos. Requiere una tasa de bits mayor. Si el decodificador no es compatible, se usará 4:2:0 automáticamente.';

  @override
  String get outputVolume => 'Volumen de salida';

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
  String get loginLinkConfirm =>
      '¿Iniciar sesión con el vínculo del navegador?';

  @override
  String get uiQrExternal => 'Inicio de sesión con código QR externo';

  @override
  String uiQrLocation(String location) {
    return 'Ubicación: $location';
  }

  @override
  String uiQrDevice(String id) {
    return 'Dispositivo: $id';
  }

  @override
  String get uiTrayShow => 'Mostrar Osmium';

  @override
  String get uiTrayQuit => 'Salir de Osmium';

  @override
  String get uiShareFolder =>
      'Permitir que los dispositivos de la misma cuenta accedan a esta carpeta';

  @override
  String get uiFolderAllow => 'Permitir';

  @override
  String get uiRemoteJoined => 'Conexión de control remoto recibida';

  @override
  String uiRemoteFrom(String peer) {
    return '$peer se conectó a esta Mac.';
  }

  @override
  String get uiPasteChoose => 'Elegir dónde pegar';

  @override
  String get uiPasteHere => 'Pegar aquí';

  @override
  String get uiPasteCancel => 'Cancelar';

  @override
  String get uiTextureFailure => 'No se puede crear la textura de video.';
}
