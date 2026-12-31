// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'fluxer_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class FluxerLocalizationsRu extends FluxerLocalizations {
  FluxerLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get chatJumpToPresent => 'Перейти к новым сообщениям';

  @override
  String get chatViewingOlderMessages => 'Вы просматриваете старые сообщения';

  @override
  String get chatNewMessagesBarJumpToFirstUnread =>
      'Перейти к первому непрочитанному сообщению';

  @override
  String get chatNewMessagesBarMarkAsRead => 'Отметить как прочитанное';

  @override
  String get chatNewMessagesBarMarkRead => 'Отметить прочитанным';

  @override
  String chatNewMessagesBarNewMessagesSinceEstimated(
    int unreadCount,
    String compactTime,
  ) {
    final intl.NumberFormat unreadCountNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String unreadCountString = unreadCountNumberFormat.format(
      unreadCount,
    );

    return '$unreadCountString+ новых сообщений с $compactTime';
  }

  @override
  String chatNewMessagesBarNewMessagesSince(
    int unreadCount,
    String compactTime,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount нового сообщения',
      many: '$unreadCount новых сообщений',
      few: '$unreadCount новых сообщения',
      one: '$unreadCount новое сообщение',
    );
    return '$_temp0 с $compactTime';
  }

  @override
  String chatNewMessagesBarNewSinceEstimated(
    int unreadCount,
    String shortTime,
  ) {
    final intl.NumberFormat unreadCountNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String unreadCountString = unreadCountNumberFormat.format(
      unreadCount,
    );

    return '$unreadCountString+ новых с $shortTime';
  }

  @override
  String chatNewMessagesBarNewSince(int unreadCount, String shortTime) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount нового',
      many: '$unreadCount новых',
      few: '$unreadCount новых',
      one: '$unreadCount новое',
    );
    return '$_temp0 с $shortTime';
  }

  @override
  String get reconnectingBody =>
      'Что-то не так с сервером.\nПостараемся исправить в ближайшее время!';

  @override
  String instanceUnavailableTitle(String domain) {
    return 'Не удаётся подключиться к $domain';
  }

  @override
  String get instanceUnavailableBody =>
      'OpenPak продолжит попытки переподключения.';

  @override
  String get instanceMaintenanceTitle => 'Технические работы';

  @override
  String instanceMaintenanceBody(String domain) {
    return 'На $domain проводятся технические работы. OpenPak подключится автоматически, как только всё заработает.';
  }

  @override
  String instanceMaintenanceExpectedBack(String time) {
    return 'Ожидаемое время завершения: около $time.';
  }

  @override
  String get instanceMaintenanceDetails => 'Подробнее о технических работах';

  @override
  String get gatewayReconnectingToast => 'Переподключение…';

  @override
  String get gatewayReconnectTryAgain => 'Повторить';

  @override
  String get gatewayConnectedToast => 'Подключено';

  @override
  String get gatewayOfflineToast =>
      'Нет подключения к сети. OpenPak переподключится, когда вы снова будете в сети.';

  @override
  String get sessionExpiredToast =>
      'Ваша сессия истекла. Пожалуйста, войдите снова.';

  @override
  String accountDeletionScheduledNotice(String date) {
    return 'Ваш аккаунт будет удалён $date. Если вы войдёте до этой даты, удаление будет отменено.';
  }

  @override
  String get accountDeletionScheduledNoticeNoDate =>
      'Ваш аккаунт запланирован к удалению. Если вы войдёте до даты удаления, оно будет отменено.';

  @override
  String get accountDeletionImmediateNotice =>
      'Мы удаляем ваш аккаунт прямо сейчас. Если к аккаунту привязан адрес электронной почты, мы сообщим вам по почте, когда удаление завершится.';

  @override
  String get accountDeletionImmediateNoticeNoEmail =>
      'Мы удаляем ваш аккаунт прямо сейчас.';

  @override
  String get accountDisabledNotice =>
      'Ваш аккаунт отключён. Войдите снова, когда захотите им воспользоваться.';

  @override
  String splashStartupFailed(String error) {
    return 'Не удалось запустить: $error';
  }

  @override
  String get retry => 'Повторить';

  @override
  String get splashConnectionLost => 'Соединение потеряно';

  @override
  String get splashViewOnStatusPage => 'Посмотреть на странице статуса';

  @override
  String get splashConnectionIssuesPrompt => 'Проблемы с подключением?';

  @override
  String get splashStatusPageLink => 'Страница статуса';

  @override
  String get splashReadIncident => 'Подробнее об инциденте';

  @override
  String get splashIncidentHistory => 'История инцидентов';

  @override
  String get nagbarLearnMore => 'Подробнее';

  @override
  String nagbarMaintenanceScheduled(String localizedTime, String duration) {
    return 'Технические работы запланированы на $localizedTime. Ожидаемая продолжительность: $duration.';
  }

  @override
  String nagbarMaintenanceInProgress(String duration) {
    return 'Проводятся технические работы. Ожидаемая продолжительность: $duration.';
  }

  @override
  String get nagbarMaintenanceComplete => 'Технические работы завершены.';

  @override
  String nagbarUnclaimedAccountMessage(String displayName) {
    return 'Привет, $displayName! Подтвердите аккаунт, чтобы не потерять к нему доступ.';
  }

  @override
  String nagbarEmailVerificationMessage(String displayName) {
    return 'Привет, $displayName! Пожалуйста, подтвердите свой адрес электронной почты.';
  }

  @override
  String get verificationResendEmail => 'Отправить письмо повторно';

  @override
  String get verificationEmailSent =>
      'Письмо для подтверждения отправлено. Проверьте входящие.';

  @override
  String get verificationEmailRateLimited =>
      'Вы запросили слишком много писем с подтверждением. Подождите немного и попробуйте снова.';

  @override
  String get nagbarOpenSettings => 'Открыть настройки';

  @override
  String get systemPermissionSettingsTitle => 'Включить разрешение';

  @override
  String get systemPermissionSettingsOpenSettings => 'Открыть настройки';

  @override
  String systemPermissionMicrophoneMessage(String productName) {
    return 'У $productName нет доступа к вашему микрофону. Вы можете включить его в настройках конфиденциальности вашего устройства.';
  }

  @override
  String systemPermissionCameraMessage(String productName) {
    return 'У $productName нет доступа к вашей камере. Вы можете включить его в настройках конфиденциальности устройства.';
  }

  @override
  String systemPermissionPhotosMessage(String productName) {
    return 'У $productName нет доступа к вашей фотогалерее. Вы можете включить его в настройках конфиденциальности вашего устройства.';
  }

  @override
  String systemPermissionNotificationsMessage(String productName) {
    return 'У $productName нет разрешения на отправку уведомлений. Вы можете включить его в настройках устройства.';
  }

  @override
  String nagbarPremiumGracePeriod(String productName, String graceDate) {
    return 'Ваша подписка не была продлена, но у вас все еще есть доступ к преимуществам $productName до $graceDate. Примите меры сейчас, иначе вы потеряете все преимущества.';
  }

  @override
  String nagbarPremiumGracePeriodNoAction(
    String productName,
    String graceDate,
  ) {
    return 'Не удалось продлить вашу подписку на $productName. Преимущества $productName сохранятся у вас до $graceDate.';
  }

  @override
  String nagbarPremiumExpired(String productName) {
    return 'Ваша подписка на $productName истекла. Продлите её сейчас, чтобы сохранить свои преимущества.';
  }

  @override
  String nagbarPremiumExpiredNoAction(String productName) {
    return 'Ваша подписка на $productName истекла.';
  }

  @override
  String get nagbarManageSubscription => 'Управлять подпиской';

  @override
  String nagbarPremiumOnboardingDefault(
    String productFullName,
    String productName,
  ) {
    return 'Добро пожаловать в $productFullName. Изучите преимущества вашего $productName и управляйте подпиской.';
  }

  @override
  String nagbarViewPremiumFeatures(String productName) {
    return 'Посмотреть функции $productName';
  }

  @override
  String get nagbarGiftInventoryOne =>
      'У вас есть новый подарочный код в инвентаре подарков.';

  @override
  String nagbarGiftInventoryMany(int count) {
    return 'У вас $count новых подарочных кодов в инвентаре подарков.';
  }

  @override
  String get nagbarViewGiftInventory => 'Посмотреть подарки';

  @override
  String get nagbarVisionaryMfa =>
      'Включите двухфакторную аутентификацию для защиты вашей учётной записи Visionary.';

  @override
  String get nagbarEnableMfa => 'Включить двухфакторную аутентификацию';

  @override
  String nagbarGuildMfaRequirement(String communityName) {
    return 'Для действий модерации в «$communityName» требуется двухфакторная аутентификация. Включите 2FA, чтобы исключать и банить участников, выдавать таймаут или удалять сообщения.';
  }

  @override
  String get nagbarPushNotification =>
      'Включите уведомления, чтобы не пропускать сообщения и упоминания.';

  @override
  String get nagbarEnableNotifications => 'Включить уведомления';

  @override
  String get email => 'Эл. почта';

  @override
  String get emailInvalid =>
      'Пожалуйста, введите действительный адрес электронной почты.';

  @override
  String get password => 'Пароль';

  @override
  String get forgotPassword => 'Забыли пароль?';

  @override
  String get logIn => 'Войти';

  @override
  String get logInWithPasskey => 'Войти с помощью ключа доступа';

  @override
  String get signInWithBrowser => 'Войти через браузер';

  @override
  String get signInWithBrowserPasskeyHint =>
      'Чтобы использовать ключ доступа на этом сервере, войдите через браузер.';

  @override
  String get browserSignInFailed =>
      'Не удалось войти через браузер. Попробуйте ещё раз.';

  @override
  String get signInFinishInBrowser =>
      'Завершите вход в браузере. Это окно закроется автоматически.';

  @override
  String get signInBrowserOpenFailed =>
      'Не удалось открыть браузер. Выберите браузер по умолчанию и попробуйте ещё раз.';

  @override
  String loginLegalAgreement(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Входя в аккаунт, вы принимаете <terms>Условия использования</terms> и <privacy>Политику конфиденциальности</privacy>.',
      'terms':
          'Входя в аккаунт, вы принимаете <terms>Условия использования</terms>.',
      'other':
          'Входя в аккаунт, вы принимаете <privacy>Политику конфиденциальности</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String continueWithSso(String provider) {
    return 'Продолжить через $provider';
  }

  @override
  String get organizationSsoProvider =>
      'Войти через систему единого входа вашей организации.';

  @override
  String get failedToStartSso => 'Не удалось запустить SSO';

  @override
  String get ssoCancelled => 'Вход через SSO был отменен';

  @override
  String preferSso(String provider) {
    return 'Предпочитаете использовать SSO? Продолжите через $provider.';
  }

  @override
  String get needAccountPrompt => 'Нужен аккаунт? ';

  @override
  String get register => 'Регистрация';

  @override
  String loginHeading(String productName) {
    return 'Вход в $productName';
  }

  @override
  String loginNewAccountPrompt(String productName) {
    return 'Впервые в $productName? ';
  }

  @override
  String get loginCreateAccountLink => 'Создать аккаунт';

  @override
  String get orDivider => 'ИЛИ';

  @override
  String get cancel => 'Отмена';

  @override
  String get ipAuthCheckEmail => 'Проверьте почту';

  @override
  String ipAuthDescription(String email) {
    return 'Мы отправили ссылку для авторизации этого входа на $email. Пожалуйста, проверьте свой почтовый ящик.';
  }

  @override
  String get ipAuthConnectionLost => 'Соединение потеряно';

  @override
  String get ipAuthConnectionLostDescription =>
      'Мы потеряли соединение в ожидании авторизации. Пожалуйста, попробуйте снова.';

  @override
  String get ipAuthLinkExpired => 'Ссылка для входа истекла';

  @override
  String get ipAuthLinkExpiredDescription =>
      'Срок действия этой ссылки авторизации истек. Пожалуйста, войдите снова.';

  @override
  String get ipAuthResendEmail => 'Отправить письмо повторно';

  @override
  String get ipAuthResent => 'Отправлено повторно';

  @override
  String ipAuthResendCountdown(int seconds) {
    return '$secondsс';
  }

  @override
  String get back => 'Назад';

  @override
  String get next => 'Далее';

  @override
  String get create => 'Создать';

  @override
  String get mfaTitle => 'Двухфакторная аутентификация';

  @override
  String get mfaChooseMethod => 'Выберите способ проверки';

  @override
  String get mfaMethodTotp => 'Приложение-аутентификатор';

  @override
  String get mfaMethodWebauthn => 'Ключ безопасности / ключ доступа';

  @override
  String get mfaTotpDescription =>
      'Введите 6-значный код из вашего приложения-аутентификатора или один из ваших резервных кодов.';

  @override
  String get mfaCodeLabel => 'Код';

  @override
  String get mfaTryAnotherMethod => 'Попробовать другой способ';

  @override
  String get mfaPasskeyUnavailable =>
      'Ключи доступа с этого экземпляра не работают в этом приложении, а других способов проверки у вашего аккаунта нет. Войдите через веб-версию.';

  @override
  String get mfaPasskeyUnavailableOnLinux =>
      'Это приложение не поддерживает ключи доступа на Linux, а других способов подтверждения у вашего аккаунта нет. Добавьте приложение-аутентификатор на другом устройстве, а затем войдите здесь с помощью кода.';

  @override
  String get mfaUseSecurityKey =>
      'Попробовать ключ безопасности / ключ доступа';

  @override
  String get mfaUseBackupCode => 'Использовать резервный код';

  @override
  String get mfaUseAuthenticatorCode =>
      'Использовать код из приложения-аутентификатора';

  @override
  String get accountSelectorTitle => 'Выберите аккаунт';

  @override
  String get accountSelectorDescription =>
      'Выберите аккаунт или добавьте новый.';

  @override
  String get accountAdd => 'Добавить аккаунт';

  @override
  String get accountRemoveDescription =>
      'Это удалит сохраненную сессию для этого аккаунта.';

  @override
  String accountSignOutTitle(String identifier) {
    return 'Выйти из аккаунта $identifier?';
  }

  @override
  String get accountExpired => 'Истек срок действия';

  @override
  String accountSessionExpiredNotice(String name) {
    return 'Ваш сеанс для $name истек. Войдите снова.';
  }

  @override
  String get accountManageTitle => 'Управление аккаунтами';

  @override
  String get accountSwitchFailed =>
      'Не удалось сменить аккаунт. Повторите попытку.';

  @override
  String get profileTabMenuSwitchAccounts => 'Сменить аккаунт';

  @override
  String get profileTabMenuFriends => 'Друзья';

  @override
  String get statusChangeSheetTitle => 'Установить статус';

  @override
  String get statusOnlineStatusSection => 'Статус в сети';

  @override
  String get statusOnline => 'В сети';

  @override
  String get statusIdle => 'Неактивен';

  @override
  String get statusDnd => 'Не беспокоить';

  @override
  String get statusInvisible => 'Невидимый';

  @override
  String get statusOffline => 'Не в сети';

  @override
  String get statusUntilIChangeIt => 'Пока не изменю';

  @override
  String get statusDontClear => 'Не очищать';

  @override
  String get statusFor10Seconds => 'На 10 секунд';

  @override
  String get statusClearAfter10Seconds => '10 секунд';

  @override
  String get statusClearAfter15Minutes => '15 минут';

  @override
  String get statusClearAfter30Minutes => '30 минут';

  @override
  String get statusClearAfter1Hour => '1 час';

  @override
  String get statusClearAfter3Hours => '3 часа';

  @override
  String get statusClearAfter4Hours => '4 часа';

  @override
  String get statusClearAfter8Hours => '8 часов';

  @override
  String get statusClearAfter24Hours => '24 часа';

  @override
  String get statusClearAfter3Days => '3 дня';

  @override
  String get statusDndDescription =>
      'Вы не будете получать уведомления на компьютере';

  @override
  String get statusInvisibleDescription => 'Вы будете отображаться офлайн';

  @override
  String get customStatusSetTitle => 'Установить статус';

  @override
  String get customStatusCurrentHint => 'Свой статус';

  @override
  String get customStatusClear => 'Очистить статус';

  @override
  String get customStatusPlaceholder => 'Что нового?';

  @override
  String get customStatusChooseEmoji => 'Выберите эмодзи';

  @override
  String get customStatusClearAfter => 'Убрать через';

  @override
  String get customStatusSave => 'Сохранить';

  @override
  String get accountActive => 'Активный аккаунт';

  @override
  String get signOut => 'Выйти';

  @override
  String get suspendedTemporaryTitle => 'Аккаунт заблокирован';

  @override
  String get suspendedBannedTitle => 'Аккаунт заблокирован';

  @override
  String get suspendedClosedTitle => 'Аккаунт закрыт';

  @override
  String get suspendedWhatHappened => 'Что произошло';

  @override
  String get suspendedWhy => 'Почему';

  @override
  String get suspendedHowWeDecided => 'Как мы приняли решение';

  @override
  String get suspendedHowToAppeal => 'Как обжаловать решение';

  @override
  String suspendedNoteFromTeam(String statement) {
    return 'Комментарий нашей команды: $statement';
  }

  @override
  String suspendedDecisionId(String decisionId) {
    return 'ID решения: $decisionId';
  }

  @override
  String suspendedRule(String title) {
    return 'Правило: $title';
  }

  @override
  String suspendedAppealNoDeadline(String email) {
    return 'Если вы считаете, что мы ошиблись, напишите на $email и укажите своё имя пользователя.';
  }

  @override
  String suspendedAppealNoEmail(String email, String deadline) {
    return 'Если вы считаете, что мы ошиблись, напишите на $email не позднее $deadline. Укажите ID решения и своё имя пользователя. Обжалование бесплатно, и каждую апелляцию рассматривает человек.';
  }

  @override
  String suspendedAppealWithEmail(String email, String deadline) {
    return 'Если вы считаете, что мы ошиблись, напишите на $email не позднее $deadline. По возможности пишите с адреса электронной почты, привязанного к аккаунту, и укажите ID решения. Обжалование бесплатно, и каждую апелляцию рассматривает человек.';
  }

  @override
  String suspendedDeletionRequest(String email) {
    return 'Чтобы попросить нас удалить ваш аккаунт и данные, напишите на $email с адреса, привязанного к аккаунту.';
  }

  @override
  String suspendedDeletionRequestNoEmail(String email) {
    return 'Чтобы попросить нас удалить ваш аккаунт и данные, напишите на $email и укажите своё имя пользователя.';
  }

  @override
  String get suspendedBackToLogin => 'Назад к входу';

  @override
  String get forgotPasswordTitle => 'Забыли пароль?';

  @override
  String get forgotPasswordDescription =>
      'Введите адрес электронной почты, и мы отправим вам ссылку для сброса пароля.';

  @override
  String get forgotPasswordSubmit => 'Отправить ссылку для сброса';

  @override
  String get forgotPasswordSentTitle => 'Проверьте почту';

  @override
  String get forgotPasswordSentDescription =>
      'Мы отправили инструкции по сбросу пароля на ваш адрес электронной почты. Пожалуйста, проверьте папку «Входящие» и перейдите по ссылке для сброса пароля.';

  @override
  String get forgotPasswordBackToLogin => 'Вернуться ко входу';

  @override
  String get resetPasswordTitle => 'Установить новый пароль';

  @override
  String get resetPasswordDescription =>
      'Введите ваш новый пароль ниже, чтобы завершить процесс сброса.';

  @override
  String get resetPasswordNewPassword => 'Новый пароль';

  @override
  String get resetPasswordConfirm => 'Подтвердите новый пароль';

  @override
  String get resetPasswordSubmit => 'Сброс пароля';

  @override
  String get resetPasswordMismatch => 'Пароли не совпадают.';

  @override
  String get recoverAccountTitle => 'Восстановите доступ к аккаунту';

  @override
  String get recoverAccountDescription =>
      'Введите ваше имя пользователя и ключ восстановления из вашего набора для восстановления, затем выберите новый пароль.';

  @override
  String get recoverAccountNoKit =>
      'Нет набора для восстановления? Попросите администратора этого экземпляра выслать вам ссылку для сброса пароля.';

  @override
  String get recoveryKitTitle => 'Ваш комплект восстановления';

  @override
  String get recoveryKitCreatedDescription =>
      'Если вы забудете пароль, этот набор станет единственным способом восстановить доступ к своей учетной записи. Храните его в надежном месте, например, в менеджере паролей или в распечатанном виде.';

  @override
  String get recoveryKitReplacedDescription =>
      'Ваш старый комплект для восстановления больше не работает. Храните этот новый в надежном месте.';

  @override
  String get recoveryKitRecoveredDescription =>
      'Ваш пароль сброшен. Ваш старый комплект для восстановления больше не работает. Сохраните этот новый комплект в надежном месте.';

  @override
  String get recoveryKitWarning =>
      'Любой, у кого есть этот ключ, может сбросить ваш пароль. Никогда никому его не передавайте.';

  @override
  String get recoveryKitKeyLabel => 'Ключ восстановления';

  @override
  String recoveryKitDocumentTitle(String productName) {
    return 'Ключ восстановления $productName';
  }

  @override
  String get recoveryKitDocumentIntro =>
      'Сохраните эту страницу в надежном месте. Если вы забудете пароль, вы сможете использовать ее, чтобы снова войти в свою учетную запись. Любой, у кого есть этот ключ восстановления, может сбросить ваш пароль, поэтому никогда никому его не передавайте.';

  @override
  String get recoveryKitInstanceLabel => 'Экземпляр';

  @override
  String get recoveryKitCreatedAtLabel => 'Создано';

  @override
  String get recoveryKitQrCaption =>
      'Отсканируйте, чтобы открыть страницу восстановления с заполненными данными.';

  @override
  String get recoveryKitStepsTitle => 'Как восстановить аккаунт';

  @override
  String recoveryKitStepOpen(String recoverUrl) {
    return 'Перейдите по ссылке $recoverUrl или отсканируйте QR-код.';
  }

  @override
  String get recoveryKitStepEnter =>
      'Введите ваше имя пользователя и этот ключ восстановления.';

  @override
  String get recoveryKitStepPassword =>
      'Выберите новый пароль. Вы получите новый комплект для восстановления, и этот перестанет работать.';

  @override
  String get recoveryKitBackupCodesTitle =>
      'Резервные коды двухфакторной аутентификации';

  @override
  String get recoveryKitBackupCodesNote =>
      'Каждый код можно использовать один раз вместо приложения для аутентификации.';

  @override
  String get recoveryKitBackupCodesFailed =>
      'Не удалось загрузить резервные коды.';

  @override
  String get recoveryKitIncludeBackupCodes =>
      'Добавить мои резервные коды двухфакторной аутентификации в сохранённое изображение';

  @override
  String get recoveryKitCopy => 'Скопировать';

  @override
  String get recoveryKitCopied => 'Ключ восстановления скопирован';

  @override
  String get recoveryKitSaveImage => 'Сохранить изображение';

  @override
  String get recoveryKitSaved => 'Набор для восстановления сохранён';

  @override
  String get recoveryKitSavedToPhotos =>
      'Набор для восстановления сохранён в фото';

  @override
  String get recoveryKitSaveFailed =>
      'Не удалось сохранить набор для восстановления. Попробуй ещё раз или скопируй ключ.';

  @override
  String get recoveryKitAcknowledge =>
      'Я сохранил свой набор для восстановления в надежном месте';

  @override
  String get recoveryKitCreateFailed =>
      'Не удалось создать ваш комплект восстановления. Вы можете создать его позже в настройках аккаунта.';

  @override
  String get recoveryKitSectionTitle => 'Набор для восстановления';

  @override
  String get recoveryKitSectionDescription =>
      'Позволяет сбросить пароль, если вы его забудете.';

  @override
  String get recoveryKitNone => 'У вас еще нет комплекта восстановления';

  @override
  String recoveryKitCreatedRelative(String time) {
    return 'Создано $time';
  }

  @override
  String get recoveryKitCreate => 'Создать комплект восстановления';

  @override
  String get recoveryKitCreateNew => 'Создать новый набор';

  @override
  String get recoveryKitReplaceTitle =>
      'Создать новый комплект восстановления?';

  @override
  String get recoveryKitReplaceDescription =>
      'Ваш текущий комплект перестанет работать, как только будет создан новый.';

  @override
  String get recoveryKitReminderTitle => 'Сохранить резервный комплект';

  @override
  String get recoveryKitReminderBody =>
      'На вашем аккаунте нет адреса электронной почты. Если вы забудете пароль, восстановить доступ можно будет только с помощью комплекта восстановления. Это займет всего минуту.';

  @override
  String get registerUsernameSignInHint =>
      'Вы входите в систему с этим именем пользователя. Выберите то, которое запомните.';

  @override
  String get registerUsernameTaken => 'Этот никнейм уже занят';

  @override
  String get registerUsernameAvailable => 'Этот никнейм свободен';

  @override
  String get claimAccountUsernameDescription =>
      'Зарегистрируйте свою учетную запись, выбрав имя пользователя и пароль. Вы будете входить в систему с их помощью, поэтому выберите те, которые вы запомните.';

  @override
  String get unclaimedAccountDescriptionUsername =>
      'Ваша учётная запись ещё не подтверждена. Без имени пользователя и пароля вы не сможете войти с других устройств и можете потерять доступ к своей учётной записи. Подтвердите свою учётную запись сейчас, чтобы обезопасить её.';

  @override
  String get registerTitle => 'Создать аккаунт';

  @override
  String get registerDisplayName => 'Отображаемое имя (необязательно)';

  @override
  String get registerDisplayNameHint => 'Как вас называть?';

  @override
  String get registerUsername => 'Имя пользователя (необязательно)';

  @override
  String get registerUsernameHint =>
      'Оставьте пустым для случайного имени пользователя';

  @override
  String get registerUsernameTagHint =>
      '4-значный тег будет добавлен автоматически для обеспечения уникальности';

  @override
  String get registerDateOfBirth => 'Дата рождения';

  @override
  String get registerDateOfBirthDone => 'Готово';

  @override
  String get registerDateOfBirthNotSet => 'Не задано';

  @override
  String get registerMonth => 'Месяц';

  @override
  String get registerDay => 'День';

  @override
  String get registerYear => 'Год';

  @override
  String registerConsentLinks(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Я принимаю <terms>Условия использования</terms> и <privacy>Политику конфиденциальности</privacy>',
      'terms': 'Я принимаю <terms>Условия использования</terms>',
      'other': 'Я принимаю <privacy>Политику конфиденциальности</privacy>',
    });
    return '$_temp0';
  }

  @override
  String get registerConsentBuiltInRules =>
      'Я соглашаюсь с тем, что на этом экземпляре нет терпимости к неприемлемому контенту и оскорбительному поведению пользователей и что его администраторы могут удалять контент и аккаунты, нарушающие эти правила.';

  @override
  String get registerConfirmPassword => 'Подтвердите пароль';

  @override
  String get registerSubmit => 'Создать аккаунт';

  @override
  String get registerHaveAccount => 'Уже есть аккаунт? ';

  @override
  String get registerPendingApproval =>
      'Ваш запрос на создание аккаунта ожидает одобрения. Вы сможете войти после одобрения администратором.';

  @override
  String get registerClosed =>
      'Регистрация сейчас закрыта. Чтобы создать аккаунт, используйте регистрационную ссылку от администратора.';

  @override
  String get passkeyNoCredentials =>
      'Ключи доступа для этого приложения не найдены. Вместо этого войдите с помощью электронной почты и пароля.';

  @override
  String get passkeyNoCredentialsForAccount =>
      'На этом устройстве нет ключа доступа для этого аккаунта. Используйте устройство или менеджер паролей, в котором вы его сохранили.';

  @override
  String get passkeyDeviceNotSupported =>
      'Ключи доступа не поддерживаются на этом устройстве.';

  @override
  String get passkeyDomainNotAssociated =>
      'Ключи доступа не настроены для этого приложения. Вместо этого войдите с помощью электронной почты и пароля.';

  @override
  String get passkeyTimeout =>
      'Время ожидания аутентификации ключа доступа истекло. Пожалуйста, попробуйте еще раз.';

  @override
  String get passkeyFailed =>
      'Не удалось выполнить аутентификацию с помощью ключа доступа. Попробуйте еще раз.';

  @override
  String get errorUnableToCreateAccount =>
      'Не удалось создать учетную запись. Попробуйте еще раз.';

  @override
  String get errorUnableToSignIn =>
      'Не удалось войти в систему прямо сейчас. Попробуйте еще раз.';

  @override
  String get errorServiceUnavailable =>
      'Этот экземпляр временно недоступен. Попробуйте снова через мгновение.';

  @override
  String get errorInvalidEmailOrPassword =>
      'Неверный адрес электронной почты или пароль.';

  @override
  String get errorInvalidUsernameOrPassword =>
      'Неверное имя пользователя или пароль.';

  @override
  String get errorUnableToSendResetLink =>
      'Не удалось отправить ссылку для сброса. Попробуйте еще раз.';

  @override
  String get errorUnableToResetPassword =>
      'Не удалось сбросить пароль. Попробуйте еще раз.';

  @override
  String get embedInviteJoin => 'Присоединиться к сообществу';

  @override
  String get embedInviteGoTo => 'Перейти в сообщество';

  @override
  String embedInviteOnline(String count) {
    return '$count онлайн';
  }

  @override
  String embedInviteMembers(int count, String formattedCount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$formattedCount участника',
      many: '$formattedCount участников',
      few: '$formattedCount участника',
      one: '$formattedCount участник',
    );
    return '$_temp0';
  }

  @override
  String get embedInviteUnknownTitle => 'Неизвестное приглашение';

  @override
  String get embedInviteUnknownSubtitle =>
      'Попробуйте запросить новое приглашение.';

  @override
  String get embedInviteUnavailable => 'Приглашение недоступно';

  @override
  String get embedInviteJoinGroup => 'Присоединиться к группе';

  @override
  String get embedInviteAlreadyJoined => 'Уже в чате';

  @override
  String get embedInviteDisabled => 'Приглашения отключены';

  @override
  String get embedInvitePaused =>
      'Приглашения для этого сообщества приостановлены.';

  @override
  String embedInvitePausedRaid(String productName) {
    return '$productName обнаружил потенциальный рейд, поэтому новые пользователи пока не могут присоединиться.';
  }

  @override
  String get inviteAcceptInvitesPausedTryAgain =>
      'Приглашения в это сообщество приостановлены. Попробуйте позже.';

  @override
  String inviteAcceptRaidInvitesPaused(String productName) {
    return '$productName обнаружил в этом сообществе потенциальный рейд. Приглашения приостановлены, поэтому новые пользователи пока не могут присоединиться.';
  }

  @override
  String get inviteAcceptTitle => 'Вас пригласили присоединиться';

  @override
  String get inviteAcceptJoinButton => 'Присоединиться к сообществу';

  @override
  String get inviteAcceptGoToButton => 'Перейти в сообщество';

  @override
  String get inviteAcceptInvitesPaused => 'Приглашения приостановлены';

  @override
  String get inviteAcceptNotFoundTitle => 'Приглашение недействительно';

  @override
  String get inviteAcceptNotFoundDescription =>
      'Это приглашение может быть просрочено или недействительно.';

  @override
  String get invalidDeepLinkTitle => 'Не удалось открыть ссылку';

  @override
  String get invalidDeepLinkDescription =>
      'Эта ссылка может быть недействительной, доступна только в интернете или у вас нет доступа. Проверьте ссылку и попробуйте снова.';

  @override
  String get invalidDeepLinkGoHomeButton => 'На главную';

  @override
  String get inviteAcceptJoinGroupButton => 'Присоединиться к группе';

  @override
  String inviteAcceptGroupDmDescription(String inviterName) {
    return 'Вас пригласил $inviterName в групповой чат';
  }

  @override
  String get inviteAcceptSomeone => 'кто-то';

  @override
  String get mentionUnknownChannel => 'неизвестный-канал';

  @override
  String get channelAccessDeniedTitle => 'Доступ к каналу запрещён';

  @override
  String get channelAccessDeniedDescription =>
      'У вас нет доступа к каналу, в котором было отправлено это сообщение.';

  @override
  String get messageJumpLinkNoAccess => 'Нет доступа';

  @override
  String get okay => 'ОК';

  @override
  String get embedThemeTitle => 'Тема, которой поделились';

  @override
  String get embedThemeWebOnly =>
      'Темы можно импортировать только в веб-версии или на компьютере.';

  @override
  String embedGiftVisionaryLifetime(String productName) {
    return '«Визионер» (навсегда $productName)';
  }

  @override
  String embedGiftDurationDays(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дней $productName',
      one: '1 день $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationWeeks(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count недель $productName',
      one: '1 неделя $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationMonths(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count месяцев $productName',
      one: '1 месяц $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationYears(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count лет $productName',
      one: '1 год $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftFrom(String creatorTag) {
    return 'От $creatorTag';
  }

  @override
  String get embedGiftClaimHelp => 'Нажмите, чтобы забрать подарок!';

  @override
  String get embedGiftAlreadyRedeemed => 'Уже активирован';

  @override
  String get embedGiftClaimAccountHelp =>
      'Подтвердите аккаунт, чтобы получить этот подарок.';

  @override
  String get embedGiftClaim => 'Забрать подарок';

  @override
  String get embedGiftClaimAccount => 'Подтвердите аккаунт, чтобы получить';

  @override
  String get embedGiftUnknownTitle => 'Неизвестный подарок';

  @override
  String get embedGiftUnknownSubtitle =>
      'Этот подарочный код недействителен или уже использован.';

  @override
  String giftAcceptClaimSubscription(String productName) {
    return 'Получите свой подарок, чтобы активировать подписку на $productName!';
  }

  @override
  String get giftAcceptAlreadyClaimed => 'Этот подарок уже был получен.';

  @override
  String get giftAcceptLifetimeNotInApp =>
      'Этот подарок нельзя получить в приложении для iOS. Получить его можно в приложении для компьютера.';

  @override
  String get giftAcceptMaybeLater => 'Позже';

  @override
  String get giftRedeemedToast => 'Подарок активирован!';

  @override
  String get giftRedeemInvalidTitle => 'Недействительный подарочный код';

  @override
  String get giftRedeemInvalidMessage =>
      'Этот код недействителен или уже использован.';

  @override
  String get giftRedeemAlreadyRedeemedTitle => 'Подарок уже активирован';

  @override
  String get giftRedeemAlreadyRedeemedMessage =>
      'Этот код уже был активирован.';

  @override
  String get giftRedeemNotFoundTitle => 'Подарок не найден';

  @override
  String get giftRedeemNotFoundMessage => 'Такого кода не существует.';

  @override
  String get giftRedeemFailedTitle => 'Не удалось активировать подарок';

  @override
  String get giftRedeemFailedMessage =>
      'Не удалось активировать этот подарок. Попробуйте ещё раз.';

  @override
  String get giftVisionaryCannotRedeemTitle =>
      'Не удается активировать этот подарок';

  @override
  String get giftVisionaryCannotRedeemMessage =>
      'Пользователи Visionary не могут активировать подарки Plutonium. Вместо этого скопируйте ссылку, чтобы поделиться ею с другом.';

  @override
  String get giftCopyLink => 'Скопировать ссылку на подарок';

  @override
  String get privacySettings => 'Настройки конфиденциальности';

  @override
  String get privacyDirectMessages => 'Личные сообщения';

  @override
  String get privacyDirectMessagesDescription =>
      'Разрешить личные сообщения от других участников этого сообщества';

  @override
  String get privacyBotDirectMessages => 'Личные сообщения от ботов';

  @override
  String get privacyBotDirectMessagesDescription =>
      'Разрешить ботам из этого сообщества отправлять вам личные сообщения';

  @override
  String get privacyMutualDmsDisabled =>
      'Администраторы сообщества отключили получение личных сообщений только от общих участников этого сообщества.';

  @override
  String get communityDebug => 'Отладка сообщества';

  @override
  String get copiedToClipboard => 'Скопировано в буфер обмена';

  @override
  String get notificationSettings => 'Настройки уведомлений';

  @override
  String notificationMuteGuild(String guildName) {
    return 'Отключить уведомления для $guildName';
  }

  @override
  String get notificationMuteDescription =>
      'Отключение уведомлений сообщества предотвращает появление индикаторов непрочитанных сообщений и уведомлений, если только вы не упомянуты.';

  @override
  String get notificationCommunitySettings =>
      'Настройки уведомлений сообщества';

  @override
  String get notificationAllMessages => 'Все сообщения';

  @override
  String get notificationOnlyMentions => 'Только упоминания';

  @override
  String get notificationNothing => 'Ничего';

  @override
  String get notificationSuppressEveryone => 'Подавлять @everyone и @here';

  @override
  String get notificationSuppressRoles => 'Подавлять все упоминания ролей';

  @override
  String get notificationMobilePush => 'Мобильные пуш-уведомления';

  @override
  String get notificationOverrides => 'Переопределения уведомлений';

  @override
  String get notificationSelectChannel => 'Выберите канал или категорию';

  @override
  String get notificationOnlyAtMentions => 'Только @упоминания';

  @override
  String get notificationMuteChannel => 'Отключить уведомления канала';

  @override
  String get notificationUnmuteChannel => 'Включить уведомления канала';

  @override
  String get notificationUseCategoryDefault =>
      'Использовать настройки категории по умолчанию';

  @override
  String get notificationUseCommunityDefault =>
      'Использовать настройки сообщества по умолчанию';

  @override
  String get notificationNoCategory => 'Без категории';

  @override
  String get dmMarkAsRead => 'Отметить как прочитанное';

  @override
  String get dmMuteConversation => 'Отключить уведомления личного чата';

  @override
  String get dmUnmuteConversation => 'Включить уведомления личного чата';

  @override
  String get dmPinDm => 'Закрепить личный чат';

  @override
  String get dmUnpinDm => 'Открепить личный чат';

  @override
  String get dmAlwaysShowInSidebar => 'Всегда показывать в боковой панели';

  @override
  String get dmRemoveFromAlwaysShown => 'Убрать из всегда показанных';

  @override
  String get dmCloseDm => 'Закрыть личный чат';

  @override
  String get dmCloseDmConfirmTitle => 'Закрыть личный чат';

  @override
  String dmCloseDmConfirmDescription(String username) {
    return 'Вы уверены, что хотите закрыть личные сообщения с $username? Вы всегда сможете открыть их позже.';
  }

  @override
  String get dmDeleteMyMessagesTitle => 'Удалить свои сообщения в этом чате?';

  @override
  String get dmDeleteMyMessagesDescription =>
      'Это навсегда удалит все сообщения, которые вы когда-либо отправляли в этом чате. Отменить это действие будет невозможно.';

  @override
  String get dmCopyChannelId => 'Скопировать ID канала';

  @override
  String get dmChannelIdCopied => 'ID канала скопирован';

  @override
  String get dmCopyUserId => 'Скопировать ID пользователя';

  @override
  String get dmUserIdCopied => 'ID пользователя скопирован';

  @override
  String get dmViewProfile => 'Посмотреть профиль';

  @override
  String get dmVoiceCall => 'Начать голосовой звонок';

  @override
  String get incomingVoiceCallTitle => 'Входящий голосовой вызов';

  @override
  String get incomingVoiceCallSubtitle => 'Голосовой звонок';

  @override
  String get incomingVoiceCallAccept => 'Принять';

  @override
  String get incomingVoiceCallDecline => 'Отклонить';

  @override
  String get incomingVoiceCallLabel => 'Входящий звонок';

  @override
  String get incomingVoiceCallNotificationChannel => 'Входящие звонки';

  @override
  String get missedVoiceCallNotificationChannel => 'Пропущенные звонки';

  @override
  String get incomingVoiceCallIgnore => 'Игнорировать';

  @override
  String get directVoiceCallNotEligible =>
      'Этот вызов не может быть начат прямо сейчас. Попробуйте позже.';

  @override
  String get voiceJoinCallFailed =>
      'Не удалось подключиться к этому вызову. Проверьте соединение и попробуйте снова.';

  @override
  String get voiceJoinIncomingCallFailed =>
      'Не удалось присоединиться к этому вызову. Проверьте соединение и попробуйте снова.';

  @override
  String get incomingVoiceRingingUpdateFailed =>
      'Не удалось обновить этот вызов на сервере. Проверьте соединение и попробуйте снова.';

  @override
  String get dmAddNote => 'Добавить заметку';

  @override
  String get dmEditGroup => 'Изменить группу';

  @override
  String get dmInviteToCommunity => 'Пригласить в сообщество';

  @override
  String get dmBlock => 'Заблокировать';

  @override
  String get dmLeaveGroup => 'Покинуть группу';

  @override
  String dmInviteSentFor(String communityName) {
    return 'Приглашение в сообщество «$communityName» отправлено';
  }

  @override
  String get dmInviteSendFailed =>
      'Не удалось отправить приглашение. Повторите попытку.';

  @override
  String dmGroupMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count участника',
      many: '$count участников',
      few: '$count участника',
      one: '$count участник',
    );
    return '$_temp0';
  }

  @override
  String get dmMuteFor15Min => 'На 15 минут';

  @override
  String get dmMuteFor30Min => 'На 30 минут';

  @override
  String get dmMuteFor1Hour => 'На 1 час';

  @override
  String get dmMuteFor3Hours => 'На 3 часа';

  @override
  String get dmMuteFor4Hours => 'На 4 часа';

  @override
  String get dmMuteFor8Hours => 'На 8 часов';

  @override
  String get dmMuteFor24Hours => 'На 24 часа';

  @override
  String get dmMuteFor3Days => 'На 3 дня';

  @override
  String get dmMuteForever => 'Пока не включу обратно';

  @override
  String get dmPinGroupDm => 'Закрепить групповой чат';

  @override
  String get dmUnpinGroupDm => 'Открепить групповой чат';

  @override
  String get dmUnnamedGroup => 'Безымянная группа';

  @override
  String dmOwnersGroup(String resolvedName) {
    return 'Группа $resolvedName';
  }

  @override
  String get dmFavoriteDm => 'Добавить личный чат в избранное';

  @override
  String get dmUnfavoriteDm => 'Удалить личный чат из избранного';

  @override
  String get dmFavoriteGroupDm => 'Добавить групповой чат в избранное';

  @override
  String get dmUnfavoriteGroupDm => 'Удалить групповой чат из избранного';

  @override
  String get dmChangeFriendNickname => 'Изменить никнейм друга';

  @override
  String get dmRemoveFriend => 'Удалить из друзей';

  @override
  String get dmAddFriend => 'Добавить в друзья';

  @override
  String get dmAcceptFriendRequest => 'Принять запрос на добавление в друзья';

  @override
  String get dmIgnoreFriendRequest => 'Игнорировать запрос в друзья';

  @override
  String get dmFriendRequestSent => 'Запрос на добавление в друзья отправлен';

  @override
  String get dmUnblock => 'Разблокировать';

  @override
  String get dmDebugUser => 'Отладка пользователя';

  @override
  String get dmDebugChannel => 'Отладка канала';

  @override
  String get dmDebugCategory => 'Отладка категории';

  @override
  String get dmPinned => 'Закреплённый чат';

  @override
  String get dmUnpinned => 'Чат откреплен';

  @override
  String get dmMuted => 'ЛС заглушено';

  @override
  String get dmUnmuted => 'ЛС включено';

  @override
  String get dmRemoveFriendConfirmTitle => 'Удалить из друзей';

  @override
  String dmRemoveFriendConfirmDescription(String username) {
    return 'Вы уверены, что хотите удалить $username из друзей?';
  }

  @override
  String get dmBlockConfirmTitle => 'Заблокировать пользователя';

  @override
  String dmBlockConfirmDescription(String username) {
    return 'Вы уверены, что хотите заблокировать $username? Он не сможет писать вам или отправлять запросы в друзья.';
  }

  @override
  String get dmFriendRequestSentToast =>
      'Запрос на добавление в друзья отправлен';

  @override
  String get dmAddFriends => 'Добавить друзей';

  @override
  String get addFriendSheetTitle => 'Добавить в друзья';

  @override
  String get addFriendUsernameLabel => 'Имя пользователя друга';

  @override
  String get addFriendSendRequest => 'Отправить запрос';

  @override
  String get addFriendNoUserFound => 'Пользователь с таким именем не найден.';

  @override
  String get addFriendInvalidUsername =>
      'Введите корректное имя пользователя (Имя пользователя#0000).';

  @override
  String get addFriendOutgoingSuccess =>
      'Запрос на добавление в друзья отправлен';

  @override
  String get addFriendClaimTitle => 'Подтвердите аккаунт';

  @override
  String get addFriendClaimDescription =>
      'Подтвердите аккаунт, чтобы отправлять запросы на добавление в друзья.';

  @override
  String get addFriendVerifyTitle => 'Подтвердите почту';

  @override
  String get addFriendVerifyDescription =>
      'Чтобы отправлять запросы на добавление в друзья, подтвердите свой адрес электронной почты.';

  @override
  String get addFriendVerifyEmail => 'Подтвердить почту';

  @override
  String addFriendIncomingRequests(int count) {
    return 'Входящие запросы в друзья ($count)';
  }

  @override
  String addFriendOutgoingRequests(int count) {
    return 'Исходящие запросы в друзья ($count)';
  }

  @override
  String get addFriendIncomingStatus => 'Входящий запрос в друзья';

  @override
  String get addFriendOutgoingStatus =>
      'Запрос на добавление в друзья отправлен';

  @override
  String get addFriendViewProfile => 'Посмотреть профиль';

  @override
  String get addFriendAccept => 'Принять';

  @override
  String get addFriendIgnore => 'Игнорировать';

  @override
  String get addFriendAcceptTitle => 'Принять запрос на добавление в друзья';

  @override
  String get addFriendIgnoreTitle => 'Игнорировать запрос в друзья';

  @override
  String addFriendAcceptConfirmDescription(String userName) {
    return 'Принять запрос в друзья от $userName?';
  }

  @override
  String addFriendIgnoreConfirmDescription(String displayName) {
    return 'Игнорировать запрос в друзья от $displayName?';
  }

  @override
  String get addFriendCancelRequest => 'Отменить запрос';

  @override
  String get addFriendCancelRequestFailed =>
      'Не удалось отменить запрос на добавление в друзья. Повторите попытку.';

  @override
  String get addFriendNotAcceptingRequests =>
      'Этот пользователь сейчас не принимает запросы в друзья.';

  @override
  String get addFriendUnblockFirst =>
      'Сначала разблокируйте пользователя, чтобы отправить запрос на добавление в друзья.';

  @override
  String get addFriendCannotSendToSelf =>
      'Вы не можете отправить себе запрос в друзья.';

  @override
  String get addFriendAlreadyFriends => 'Вы уже друзья с этим пользователем.';

  @override
  String get addFriendClaimToSend =>
      'Завершите регистрацию, чтобы отправлять запросы на добавление в друзья.';

  @override
  String get addFriendVerifyToSend =>
      'Подтвердите почту, прежде чем отправлять запросы на добавление в друзья.';

  @override
  String get addFriendFriendsListFull =>
      'Ваш список друзей заполнен, или заполнен список другого пользователя. Удалите кого-нибудь и попробуйте снова.';

  @override
  String get addFriendSendFailedTitle =>
      'Не удалось отправить запрос на добавление в друзья';

  @override
  String get addFriendSendFailedMessage =>
      'Не удалось отправить запрос на добавление в друзья. Повторите попытку.';

  @override
  String get userTagBot => 'БОТ';

  @override
  String get userTagSystem => 'Система';

  @override
  String get userTagOp => 'ТС';

  @override
  String get emojiSearchPlaceholder => 'Найдите эмодзи своей мечты';

  @override
  String get emojiSearchEmpty => 'Эмодзи не найдены по вашему запросу';

  @override
  String get emojiAutocompleteDefaultLabel => 'Эмодзи по умолчанию';

  @override
  String get messageEmojiTooltipHint => 'Нажмите, чтобы узнать подробнее';

  @override
  String emojiInfoDefaultDescription(String productName) {
    return 'Это эмодзи по умолчанию в $productName.';
  }

  @override
  String get emojiInfoCustomGuildDescription =>
      'Этот эмодзи из этого сообщества. Вы можете использовать его везде.';

  @override
  String get emojiInfoCustomUnknownDescription => 'Это эмодзи из сообщества.';

  @override
  String get emojiInfoCustomInviteRequiredDescription =>
      'Это эмодзи из сообщества. Попросите автора пригласить вас, чтобы использовать его.';

  @override
  String get emojiInfoFromHeader => 'Этот эмодзи из';

  @override
  String get emojiInfoDiscoverableCommunity => 'В разделе «Обзор»';

  @override
  String get emojiInfoPrivateCommunity => 'Закрытое сообщество';

  @override
  String get emojiInfoVerifiedCommunity => 'Подтвержденное сообщество';

  @override
  String get emojiInfoAddToFavorites => 'Добавить в избранное';

  @override
  String get emojiInfoRemoveFromFavorites => 'Удалить из избранного';

  @override
  String get emojiFrequentlyUsed => 'Часто используемые';

  @override
  String get emojiTabGifs => 'GIF-файлы';

  @override
  String get emojiTabMedia => 'Медиа';

  @override
  String get emojiTabStickers => 'Стикеры';

  @override
  String get emojiTabEmojis => 'Эмодзи';

  @override
  String get gifPickerSearch => 'Поиск GIF';

  @override
  String get gifPickerSearchKlipy => 'Поиск Klipy';

  @override
  String get gifPickerSearchTenor => 'Поиск Tenor';

  @override
  String get gifPickerFavorites => 'Избранное';

  @override
  String get gifPickerFavoritesEmptyTitle => 'Пока нет избранных GIF';

  @override
  String get gifPickerFavoritesEmptyDescription =>
      'Добавьте GIF в избранное, чтобы увидеть его здесь.';

  @override
  String get gifPickerTrending => 'Популярные GIF-файлы';

  @override
  String get gifPickerNoResultsTitle => 'Нет результатов поиска';

  @override
  String get gifPickerNoResultsDescription => 'Попробуйте другой запрос';

  @override
  String get gifPickerLoadFailedTitle => 'Не удалось загрузить GIF-файлы';

  @override
  String get gifPickerLoadFailedBody =>
      'Проверьте подключение и повторите попытку.';

  @override
  String get emojiCategoryPeople => 'Люди';

  @override
  String get emojiCategoryNature => 'Природа';

  @override
  String get emojiCategoryFood => 'Еда и напитки';

  @override
  String get emojiCategoryActivity => 'Активности';

  @override
  String get emojiCategoryTravel => 'Путешествия и места';

  @override
  String get emojiCategoryObjects => 'Объекты';

  @override
  String get emojiCategorySymbols => 'Символы';

  @override
  String get emojiCategoryFlags => 'Флаги';

  @override
  String emojiPlutoniumUpsellText(String emojiCount, String communityCount) {
    return 'Разблокируйте $emojiCount из $communityCount с Plutonium.';
  }

  @override
  String get emojiPlutoniumUpsellDismiss => 'Больше не показывать';

  @override
  String emojiPlutoniumUpsellCustomEmoji(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count своих эмодзи',
      one: '1 свой эмодзи',
    );
    return '$_temp0';
  }

  @override
  String emojiPlutoniumUpsellCommunity(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сообществ',
      one: '1 сообщество',
    );
    return '$_temp0';
  }

  @override
  String get stickerPickerSearchHint => 'Найдите идеальный стикер';

  @override
  String get stickerPickerEmptyNoCommunitiesTitle => 'Нет доступных стикеров';

  @override
  String get stickerPickerEmptyNoCommunitiesBody =>
      'Вступите в сообщество со стикерами, чтобы использовать их здесь.';

  @override
  String get stickerPickerEmptyHereTitle => 'Нет доступных стикеров';

  @override
  String get stickerPickerEmptyHereBody =>
      'В этой беседе нет доступных стикеров.';

  @override
  String get stickerPickerNoResultsTitle => 'Стикеры не найдены';

  @override
  String get stickerPickerNoResultsBody =>
      'Попробуйте другой поисковый запрос.';

  @override
  String stickerPlutoniumUpsellText(
    String stickerCount,
    String communityCount,
  ) {
    return 'Разблокируйте $stickerCount из $communityCount с Plutonium.';
  }

  @override
  String stickerPlutoniumUpsellStickerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count стикера',
      many: '$count стикеров',
      few: '$count стикера',
      one: '$count стикер',
    );
    return '$_temp0';
  }

  @override
  String get externalLinkWarningTitle => 'Предупреждение о внешней ссылке';

  @override
  String externalLinkWarningLeaving(String productName) {
    return 'Вы собираетесь покинуть $productName';
  }

  @override
  String get externalLinkWarningDescription =>
      'Внешние ссылки могут быть опасны. Пожалуйста, будьте осторожны.';

  @override
  String get externalLinkWarningDestinationUrl => 'URL назначения:';

  @override
  String get externalLinksSectionTitle => 'Внешние ссылки';

  @override
  String get externalLinksSectionDescription =>
      'Настройте, как обрабатывать предупреждения о внешних ссылках.';

  @override
  String get externalLinkWarningTrustPrefix => 'Всегда доверять ';

  @override
  String get externalLinkWarningTrustSuffix =>
      ' — пропустить это предупреждение в следующий раз';

  @override
  String get externalLinkVisitSite => 'Перейти на сайт';

  @override
  String get externalLinkTrustAllLabel => 'Доверять всем внешним ссылкам';

  @override
  String get externalLinkStripTrackingLabel =>
      'Удалять параметры отслеживания из ссылок';

  @override
  String get externalLinkStripTrackingDescription =>
      'Автоматически удалять параметры отслеживания (например, utm_source, fbclid, gclid) из ссылок в отправляемых вами сообщениях. Ссылка очищается до того, как ее получит кто-либо другой.';

  @override
  String get externalLinkTrustAllConfirmTitle =>
      'Доверять всем внешним ссылкам?';

  @override
  String get externalLinkTrustAllConfirmDescription =>
      'Это позволит доверять всем внешним ссылкам и пропускать предупреждение для каждого домена. Ваши существующие доверенные домены будут заменены. Это менее безопасно.';

  @override
  String get externalLinkTrustAllConfirmAction => 'Доверять всем';

  @override
  String get externalLinkStopTrustingAllTitle =>
      'Перестать доверять всем ссылкам?';

  @override
  String get externalLinkStopTrustingAllDescription =>
      'Предупреждения о внешних ссылках снова будут отображаться. Доверенные домены нужно будет добавлять по отдельности.';

  @override
  String get externalLinkStopTrustingAllAction =>
      'Отключить доверие ко всем ссылкам';

  @override
  String get externalLinkTrustedAllDescription =>
      'Все внешние ссылки считаются доверенными. Предупреждения показываться не будут.';

  @override
  String externalLinkTrustedDomainsDescription(int count) {
    return 'У вас есть $count доверенных домен(ов). Добавляйте больше, отмечая галочкой при посещении внешних ссылок.';
  }

  @override
  String get externalLinkTrustAllDisabledDescription =>
      'При включении предупреждения о внешних ссылках не будут показаны. Это менее безопасно.';

  @override
  String get imageFileTooLarge =>
      'Файл изображения слишком большой. Пожалуйста, выберите файл размером менее 10 МБ.';

  @override
  String get animatedAvatarsRequirePlutonium =>
      'Анимированные аватары требуют Plutonium';

  @override
  String get animatedBannersRequirePlutonium =>
      'Анимированные баннеры требуют Plutonium';

  @override
  String get animatedAvifNotSupported => 'Анимированные AVIF не поддерживаются';

  @override
  String get animatedAvifNotSupportedBody =>
      'Обрезка и вращение анимированных файлов AVIF пока не поддерживаются. Если вы продолжите, файл будет загружен в исходном виде.';

  @override
  String get uploadAsIs => 'Загрузить как есть';

  @override
  String get croppingAnimatedNotSupported =>
      'Обрезка анимированных изображений пока не поддерживается. Будет использован исходный файл.';

  @override
  String get cropAvatar => 'Обрезать аватар';

  @override
  String get cropBanner => 'Обрезать баннер';

  @override
  String get skip => 'Пропустить';

  @override
  String get crop => 'Обрезать';

  @override
  String get cropTouchHint =>
      'Сведите пальцы для масштабирования, перетащите для перемещения';

  @override
  String get cropMouseHint =>
      'Тяните за углы, чтобы изменить размер, и внутри, чтобы переместить';

  @override
  String get changeYourFluxerTag => 'Изменить имя пользователя';

  @override
  String get fluxerTagDescriptionBase =>
      'Имена пользователей могут содержать только буквы (a-z, A-Z), цифры (0-9) и символы подчеркивания. Имена пользователей не чувствительны к регистру.';

  @override
  String get fluxerTagDescriptionVisionary =>
      'Имена пользователей могут содержать только буквы (a-z, A-Z), цифры (0-9) и подчеркивания. Имена пользователей не чувствительны к регистру. Вы можете выбрать любой доступный 4-значный тег от #0000 до #9999.';

  @override
  String get fluxerTagDescriptionPremium =>
      'Имена пользователей могут содержать только буквы (a-z, A-Z), цифры (0-9) и подчеркивания. Имена пользователей не чувствительны к регистру. Вы можете выбрать любой доступный 4-значный тег от #0001 до #9999.';

  @override
  String validationLengthRange(int min, int max) {
    return 'От $min до $max символов';
  }

  @override
  String get validationAllowedChars =>
      'Только буквы (a-z, A-Z), цифры (0-9) и знаки подчеркивания (_)';

  @override
  String get fluxerTagAlreadyTaken => 'Имя пользователя уже занято';

  @override
  String fluxerTagAlreadyTakenBody(String username, String discriminator) {
    return 'Имя пользователя $username#$discriminator уже занят. Продолжение автоматически перевыберет ваш дискриминатор.';
  }

  @override
  String get customTagIsTemporary => 'Пользовательский тег временный';

  @override
  String customTagTemporaryBodyWithDate(String date) {
    return 'Ваш пользовательский 4-значный тег будет доступен только во время действия вашей подписки Plutonium. Когда ваша подписка истечет $date, ваш тег будет заменен на случайно назначенный номер после 3-дневного льготного периода.';
  }

  @override
  String get customTagTemporaryBody =>
      'Ваш пользовательский 4-значный тег будет доступен только во время действия вашей подписки Plutonium. Когда ваша подписка истечет, ваш тег будет заменен на случайно назначенный номер после 3-дневного льготного периода.';

  @override
  String get iUnderstandContinue => 'Я понимаю, продолжить';

  @override
  String get premiumWarningPendingDiscriminator =>
      'Если вы сохраните этот Имя пользователя, ваш пользовательский 4-значный тег будет заменен на случайный номер по окончании вашей подписки Plutonium. Если ваша подписка не будет продлена, у вас будет 3-дневный льготный период до изменения тега.';

  @override
  String premiumWarningActiveDiscriminator(String discriminator) {
    return 'Ваш пользовательский 4-значный тег (#$discriminator) активен во время действия вашей подписки Plutonium. Если ваша подписка закончится или не будет продлена после 3-дневного льготного периода, ваш тег будет заменен на случайный номер.';
  }

  @override
  String get premiumUpsellCustomizeTag =>
      'Настройте свой 4-значный тег или сохраните его при изменении имени пользователя';

  @override
  String get fluxerTagUpdated => 'Имя пользователя обновлено';

  @override
  String get fluxerTagUpdateFailed =>
      'Не удалось обновить Имя пользователя. Пожалуйста, попробуйте еще раз.';

  @override
  String get continueAction => 'Продолжить';

  @override
  String get profileCustomizationTitle => 'Настройка профиля';

  @override
  String get profileCustomizationDescription =>
      'Измените свой профиль и посмотрите, как он будет выглядеть';

  @override
  String get usernameLabel => 'Имя пользователя';

  @override
  String get claimAccountToChangeFluxerTag =>
      'Подтвердите аккаунт, чтобы изменить имя пользователя';

  @override
  String get changeFluxerTag => 'Изменить имя пользователя';

  @override
  String customizeTagWithPlutoniumTooltip(String discriminator) {
    return 'Настройте свой 4-значный тег (#$discriminator) по своему вкусу с помощью Plutonium';
  }

  @override
  String get changeUsernameAndTagHint =>
      'Изменить имя пользователя и 4-значный тег';

  @override
  String customTagSubscriptionWarning(String discriminator) {
    return 'Ваш пользовательский тег (#$discriminator) привязан к вашей подписке Plutonium и будет заменен случайным тегом, если она истечет.';
  }

  @override
  String get displayNameLabel => 'Отображаемое имя';

  @override
  String get pronounsLabel => 'Местоимения';

  @override
  String get avatarLabel => 'Аватар';

  @override
  String get changeAvatar => 'Изменить аватар';

  @override
  String get removeAvatar => 'Удалить аватар';

  @override
  String get avatarDescription =>
      'PNG, JPEG, WebP, GIF. Макс. 10 МБ. Рекомендуется: 512×512px';

  @override
  String get bannerLabel => 'Баннер';

  @override
  String get changeBanner => 'Изменить баннер';

  @override
  String get removeBanner => 'Удалить баннер';

  @override
  String get bannerDescription =>
      'PNG, JPEG, WebP, GIF. Макс. 10 МБ. Минимум: 960×540px (16:9)';

  @override
  String get accentColorLabel => 'Цвет акцента';

  @override
  String get accentColorDescription =>
      'Настраивает цвет рамки и баннера в вашем профиле';

  @override
  String get aboutMeLabel => 'О себе';

  @override
  String get aboutMeHelperText =>
      'Можно использовать ссылки, эмодзи и Markdown.';

  @override
  String get aboutMePlaceholder =>
      'Док, я из будущего. Я прилетел сюда на машине времени, которую ты изобрёл. Теперь мне нужна твоя помощь, чтобы вернуться в 1985 год.';

  @override
  String get emojiPickerTitle => 'Эмодзи';

  @override
  String get profileBadgesSettingsTitle => 'Значки';

  @override
  String get profileBadgesSettingsDescription =>
      'Выберите, какие значки другие видят в вашем профиле.';

  @override
  String get profileBadgesSettingsEmpty => 'У вас пока нет значков.';

  @override
  String get profileBadgesSettingsLoadFailed =>
      'Не удалось загрузить ваши значки.';

  @override
  String profileBadgesShowOnProfile(String badgeLabel) {
    return 'Показывать $badgeLabel в вашем профиле';
  }

  @override
  String profileBadgesOverflowButton(int count) {
    return '+$count';
  }

  @override
  String get profileBadgesShowAllTooltip => 'Показать все значки';

  @override
  String profileBadgesShowAllSemantic(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ещё +$count значка, показать все',
      many: 'Ещё +$count значков, показать все',
      few: 'Ещё +$count значка, показать все',
      one: 'Ещё +$count значок, показать все',
    );
    return '$_temp0';
  }

  @override
  String get profileBadgesVisionaryNumberNote =>
      'Показывается, только когда ваш значок Visionary виден и не замаскирован под подписку.';

  @override
  String get plutoniumBadgePrivacyTitle =>
      'Конфиденциальность значка Plutonium';

  @override
  String get plutoniumBadgePrivacyDescription =>
      'Управляйте отображением вашего значка Plutonium для других';

  @override
  String get hidePlutoniumBadgeLabel => 'Полностью скрыть значок Plutonium';

  @override
  String get hidePlutoniumBadgeDescription =>
      'Полностью скройте ваш значок Plutonium от других пользователей';

  @override
  String get hidePlutoniumPurchaseDate => 'Скрыть дату покупки Plutonium';

  @override
  String hidePlutoniumPurchaseDateWithDate(String date) {
    return 'Скрыть дату покупки Plutonium ($date)';
  }

  @override
  String get hidePurchaseDateDescription =>
      'Удалить дату первой покупки Plutonium из вашего значка';

  @override
  String get maskVisionaryAsSubscription =>
      'Маскировать Visionary под подписку';

  @override
  String get maskVisionaryDescription =>
      'Показывать Visionary как обычную подписку';

  @override
  String get hideVisionaryIdBadge => 'Скрыть значок Visionary ID';

  @override
  String hideVisionaryIdBadgeWithSequence(int sequence) {
    return 'Скрыть значок ID Visionary (#$sequence)';
  }

  @override
  String get hideVisionaryIdDescription => 'Удалить значок Visionary ID';

  @override
  String get operatorPassName => 'Operator Pass';

  @override
  String operatorPassSince(String since) {
    return 'Operator Pass с $since';
  }

  @override
  String get operatorPassShowBadgeOnProfile =>
      'Показывать значок в моём профиле';

  @override
  String operatorPassHideDate(String operatorPassName) {
    return 'Скрывать, когда вы получили $operatorPassName';
  }

  @override
  String get operatorPassHideCount =>
      'Скрывать, сколько у вас пропусков Operator Pass';

  @override
  String get avatarDescriptionNonPremium =>
      'JPEG, PNG, WebP. Макс. 10 МБ. Рекомендуется: 512×512px. Анимированные аватары (GIF) требуют Plutonium.';

  @override
  String get bannerPlutoniumUpsell =>
      'Настройте свой профиль с помощью статического или анимированного баннера, чтобы он выделялся.';

  @override
  String get getPlutonium => 'Получить Plutonium';

  @override
  String get plutoniumNotAvailableTitle => 'Plutonium';

  @override
  String get plutoniumNotSoldHere =>
      'Plutonium нельзя купить в этой версии приложения.';

  @override
  String get profilePreviewLabel => 'Предпросмотр';

  @override
  String get profilePreviewMessage => 'Сообщение';

  @override
  String profilePreviewMemberSince(String productName) {
    return 'Участник $productName с';
  }

  @override
  String get unclaimedAccountTitle => 'Неподтвержденный аккаунт';

  @override
  String get unclaimedAccountDescription =>
      'Ваш аккаунт еще не востребован. Без электронной почты и пароля вы можете потерять доступ. Востребуйте свой аккаунт сейчас, чтобы обезопасить его.';

  @override
  String get claimAccount => 'Подтвердить аккаунт';

  @override
  String get profileTypeLabel => 'Тип профиля';

  @override
  String get profileTypeGlobal => 'Глобальный профиль';

  @override
  String get profileTypeGuildDescription =>
      'Вы редактируете свой профиль для этого сообщества. Он будет виден только здесь и заменит ваш глобальный профиль.';

  @override
  String get communityNicknameLabel => 'Никнейм в сообществе';

  @override
  String get perGuildPremiumUpsellText =>
      'Настройка вашего аватара, баннера, основного цвета и биографии для отдельных сообществ требует Plutonium. Никнейм и местоимения в сообществе бесплатны для всех.';

  @override
  String get avatarModeInherit => 'Использовать глобальный профиль';

  @override
  String get avatarModeCustom => 'Использовать свое изображение';

  @override
  String get avatarModeUnset => 'Не показывать';

  @override
  String get profileSavedToast => 'Профиль обновлен';

  @override
  String get sudoTitle => 'Подтвердите свою личность';

  @override
  String get sudoDescription =>
      'Для продолжения этого действия требуется подтверждение.';

  @override
  String get sudoAuthenticatorCode => 'Код аутентификатора';

  @override
  String get sudoMethodPassword => 'Пароль';

  @override
  String get sudoMethodTotp => 'Аутентификатор';

  @override
  String get sudoVerificationFailed =>
      'Не удалось подтвердить. Пожалуйста, попробуйте еще раз.';

  @override
  String get sudoWrongPassword => 'Неверный пароль. Попробуйте еще раз.';

  @override
  String get sudoEmailCodeSend => 'Отправить код на почту';

  @override
  String get sudoEmailCodeSent =>
      'Мы отправили 6-значный код на ваш адрес электронной почты.';

  @override
  String get sudoEmailCodeLabel => 'Код из письма';

  @override
  String get sudoEmailCodeResend => 'Отправить новый код';

  @override
  String get sudoSsoReauthHint =>
      'Войдите снова, чтобы подтвердить, что это вы.';

  @override
  String get sudoSsoReauthButtonGeneric => 'Войти снова';

  @override
  String sudoSsoReauthButton(String provider) {
    return 'Войти через $provider';
  }

  @override
  String get sudoSsoReauthWrongAccount =>
      'Ты вошёл в другой аккаунт. Войди в аккаунт, который используешь здесь.';

  @override
  String get sudoPasskeyUnavailable =>
      'Ключи доступа с этого экземпляра не работают в этом приложении. Используйте приложение-аутентификатор или резервный код либо подтвердите действие в веб-версии.';

  @override
  String get sudoPasskeyUnavailableOnLinux =>
      'Это приложение не поддерживает ключи доступа на Linux. Подтвердите это действие в веб-версии или на другом устройстве.';

  @override
  String get securityAccountTitle => 'Аккаунт';

  @override
  String get securityAccountDescription =>
      'Управляйте своей электронной почтой, паролем и настройками аккаунта';

  @override
  String get securitySectionTitle => 'Безопасность';

  @override
  String get securitySectionDescription =>
      'Защитите свой аккаунт с помощью двухфакторной аутентификации и парольных ключей';

  @override
  String get securitySectionDescriptionNoPasskeys =>
      'Защитите свой аккаунт с помощью двухфакторной аутентификации';

  @override
  String get securityLoginEmailSectionTitle => 'Настройки электронной почты';

  @override
  String securityLoginEmailSectionDescription(String productName) {
    return 'Управляйте адресом электронной почты, который вы используете для входа в $productName';
  }

  @override
  String get securityLoginEmailAddressLabel => 'Эл. почта';

  @override
  String get securityLoginNoEmailSet => 'Адрес эл. почты не указан';

  @override
  String get securityLoginChangeEmail => 'Изменить почту';

  @override
  String get securityLoginAddEmail => 'Добавить почту';

  @override
  String get securityLoginReveal => 'Показать';

  @override
  String get securityLoginHide => 'Скрыть';

  @override
  String get securityLoginPasswordSectionTitle => 'Пароль';

  @override
  String get securityLoginPasswordSectionDescription =>
      'Измените свой пароль, чтобы обеспечить безопасность аккаунта';

  @override
  String get securityLoginCurrentPasswordLabel => 'Текущий пароль';

  @override
  String securityLoginPasswordLastChanged(String date) {
    return 'Последнее изменение: $date';
  }

  @override
  String get securityLoginPasswordNeverChanged =>
      'Последнее изменение: Никогда';

  @override
  String get securityLoginNoPasswordSet => 'Пароль не установлен';

  @override
  String get securityLoginChangePassword => 'Сменить пароль';

  @override
  String get securityLoginSetPassword => 'Установить пароль';

  @override
  String get passwordChangeTitle => 'Сменить пароль';

  @override
  String get passwordChangeIntroDescription =>
      'Мы отправим проверочный код на ваш адрес электронной почты, чтобы подтвердить вашу личность перед изменением пароля.';

  @override
  String get passwordChangeStart => 'Начать';

  @override
  String get passwordChangeVerifyTitle => 'Подтвердите почту';

  @override
  String get passwordChangeVerifyDescription =>
      'Введите проверочный код, отправленный на ваш адрес электронной почты.';

  @override
  String get passwordChangeVerificationCode => 'Код подтверждения';

  @override
  String get passwordChangeVerify => 'Подтвердить';

  @override
  String get passwordChangeNewPasswordTitle => 'Установить новый пароль';

  @override
  String get passwordChangeNewPasswordDescription =>
      'Введите ваш новый пароль ниже.';

  @override
  String get passwordChangeNewPassword => 'Новый пароль';

  @override
  String get passwordChangeConfirmPassword => 'Подтвердите новый пароль';

  @override
  String get passwordChangeSubmit => 'Сменить пароль';

  @override
  String get passwordChangeSuccess => 'Пароль изменён';

  @override
  String get passwordChangePasswordsDoNotMatch => 'Пароли не совпадают';

  @override
  String get passwordChangeInvalidCode => 'Неверный или просроченный код';

  @override
  String get emailChangeTitle => 'Изменить почту';

  @override
  String get emailChangeIntroDescription =>
      'Мы отправим коды подтверждения для проверки вашей личности перед сменой адреса электронной почты.';

  @override
  String get emailChangeStart => 'Начать';

  @override
  String get emailChangeVerifyOriginalTitle =>
      'Подтвердите текущий адрес электронной почты';

  @override
  String get emailChangeVerifyOriginalDescription =>
      'Введите код подтверждения, отправленный на ваш текущий адрес электронной почты.';

  @override
  String get emailChangeNewEmailTitle => 'Введите новый адрес эл. почты';

  @override
  String get emailChangeNewEmailDescription =>
      'Введите новый адрес электронной почты, который вы хотите использовать.';

  @override
  String get emailChangeNewEmailLabel => 'Новый адрес эл. почты';

  @override
  String get emailChangeNewEmailSubmit => 'Отправить код подтверждения';

  @override
  String get emailChangeVerifyNewTitle =>
      'Подтвердите новый адрес электронной почты';

  @override
  String get emailChangeVerifyNewDescription =>
      'Введите код подтверждения, отправленный на ваш новый адрес электронной почты.';

  @override
  String get emailChangeSuccess => 'Эл. почта изменена';

  @override
  String get emailChangeInvalidCode => 'Неверный или просроченный код';

  @override
  String get resend => 'Отправить повторно';

  @override
  String resendCountdown(int seconds) {
    return 'Отправить повторно ($secondsс)';
  }

  @override
  String get verificationCode => 'Код подтверждения';

  @override
  String get verify => 'Подтвердить';

  @override
  String get enable => 'Включить';

  @override
  String get disable => 'Отключить';

  @override
  String get delete => 'Удалить';

  @override
  String get save => 'Сохранить';

  @override
  String get securityTfaSectionTitle => 'Двухфакторная аутентификация';

  @override
  String get securityTfaSectionDescription =>
      'Добавьте дополнительный уровень защиты аккаунта';

  @override
  String get securityTfaAuthenticatorApp => 'Приложение для аутентификации';

  @override
  String get securityTfaAuthenticatorEnabled =>
      'Двухфакторная аутентификация включена';

  @override
  String get securityTfaAuthenticatorDisabled =>
      'Используйте приложение-аутентификатор для генерации кодов двухфакторной аутентификации';

  @override
  String get securityTfaBackupCodes => 'Резервные коды';

  @override
  String get securityTfaBackupCodesDescription =>
      'Просматривайте резервные коды для восстановления аккаунта и управляйте ими';

  @override
  String get securityTfaViewCodes => 'Посмотреть коды';

  @override
  String get securityPasskeysSectionTitle => 'Ключи доступа';

  @override
  String get securityPasskeysSectionDescription =>
      'Используйте ключи доступа для входа без пароля и двухфакторной аутентификации';

  @override
  String get securityPasskeysRegistered => 'Зарегистрированные ключи доступа';

  @override
  String get securityPasskeysNone => 'Ключи доступа не зарегистрированы';

  @override
  String securityPasskeysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ключа доступа',
      one: 'ключ доступа',
    );
    return '$_temp0 зарегистрировано (макс. 10)';
  }

  @override
  String get securityPasskeysAdd => 'Добавить ключ доступа';

  @override
  String securityPasskeysAdded(String date) {
    return 'Добавлено: $date';
  }

  @override
  String securityPasskeysLastUsed(String date) {
    return 'Последнее использование: $date';
  }

  @override
  String get securityPasskeysRename => 'Переименовать';

  @override
  String get securityPasskeysDeleteTitle => 'Удалить ключ доступа';

  @override
  String securityPasskeysDeleteDescription(String name) {
    return 'Вы уверены, что хотите удалить ключ доступа «$name»?';
  }

  @override
  String get securityPasskeyNameTitle => 'Назвать ключ доступа';

  @override
  String get securityPasskeyNameLabel => 'Название ключа доступа';

  @override
  String get securityPasskeyNameHint =>
      'напр., YubiKey, iPhone, рабочий компьютер';

  @override
  String get securityClaimTitle => 'Функции безопасности';

  @override
  String get securityClaimDescription =>
      'Подтвердите аккаунт, чтобы получить доступ к функциям безопасности, таким как двухфакторная аутентификация и ключи доступа.';

  @override
  String get securityVerifyEmailRequired =>
      'Вы должны подтвердить свой адрес электронной почты, прежде чем сможете настроить двухфакторную аутентификацию или ключи доступа.';

  @override
  String get totpEnableTitle => 'Настройка приложения Authenticator';

  @override
  String get totpEnableDescription =>
      'Отсканируйте QR-код с помощью приложения Authenticator, чтобы сгенерировать коды для двухфакторной аутентификации.';

  @override
  String get totpEnableCodeLabel => 'Код';

  @override
  String get totpEnableCodeHint =>
      'Введите 6-значный код из вашего приложения Authenticator';

  @override
  String get totpEnableSuccess => 'Двухфакторная аутентификация включена';

  @override
  String get totpDisableTitle => 'Удалить приложение для аутентификации';

  @override
  String get totpDisableDescription =>
      'Введите 6-значный код из вашего приложения Authenticator, чтобы отключить двухфакторную аутентификацию.';

  @override
  String get totpDisableSuccess => 'Двухфакторная аутентификация отключена';

  @override
  String get backupCodesTitle => 'Резервные коды';

  @override
  String get backupCodesWarning =>
      'Если вы потеряете доступ к своему приложению Authenticator и у вас не будет этих кодов, вы навсегда потеряете доступ к своей учетной записи. Загрузите или скопируйте их сейчас и сохраните в надежном месте.';

  @override
  String get backupCodesCopy => 'Скопировать';

  @override
  String get backupCodesCopied => 'Резервные коды скопированы в буфер обмена';

  @override
  String get backupCodesAcknowledge =>
      'Я скачал или скопировал свои резервные коды и сохранил их в надежном месте.';

  @override
  String get backupCodesDone => 'Готово';

  @override
  String get dangerZoneSectionTitle => 'Опасная зона';

  @override
  String get dangerZoneSectionDescription =>
      'Необратимые и деструктивные действия';

  @override
  String get dangerZoneDisableTitle => 'Отключить аккаунт';

  @override
  String get dangerZoneDisableDescription =>
      'Временно отключить аккаунт. Вы сможете восстановить его позже, снова войдя в систему.';

  @override
  String get dangerZoneDeleteEntryDescription =>
      'Удалите свой аккаунт и личные данные. Сообщения тоже можно удалить.';

  @override
  String get dangerZoneDeleteIntro =>
      'Ваш аккаунт, профиль и личные данные будут удалены. Сообщения, которые вы не удалите, останутся там, где вы их отправили, но без вашего имени и профиля.';

  @override
  String get dangerZoneDeleteMessagesLabel => 'Также удалить мои сообщения';

  @override
  String get dangerZoneDeleteMessagesHint =>
      'Удаляет вместе с аккаунтом все сообщения, которые вы отправили в личных сообщениях, групповых чатах и сообществах.';

  @override
  String dangerZoneDeleteExportHint(String privacyDashboard) {
    return 'Чтобы сохранить копию своих данных, сначала запросите экспорт в разделе $privacyDashboard.';
  }

  @override
  String get dangerZoneDeleteLater => 'Удалить через 14 дней';

  @override
  String get dangerZoneDeleteLaterHint =>
      'Вы можете отменить удаление, если войдёте в аккаунт в течение этих 14 дней.';

  @override
  String get dangerZoneDeleteSchedule => 'Запланировать удаление';

  @override
  String get dangerZoneDeleteScheduleHint =>
      'Ваш аккаунт будет удалён по истечении периода ожидания этого экземпляра. Если вы войдёте раньше, удаление будет отменено.';

  @override
  String get dangerZoneDeleteNow => 'Удалить сейчас';

  @override
  String get dangerZoneDeleteNowConfirmTitle => 'Удалить аккаунт сейчас?';

  @override
  String get dangerZoneDeleteNowConfirmBody =>
      'Ваш аккаунт будет удалён сразу, и восстановить его будет нельзя.';

  @override
  String get dangerZoneDeleteAppStoreBilling =>
      'Ваша подписка Plutonium оплачивается через Apple. Удаление аккаунта не отменяет её, поэтому сначала отмените её в App Store.';

  @override
  String get dangerZoneDeleteGooglePlayBilling =>
      'Ваша подписка Plutonium оплачивается через Google Play. Удаление аккаунта не отменяет её, поэтому сначала отмените её в Google Play.';

  @override
  String get dangerZoneDisableConfirmDescription =>
      'Отключение вашей учетной записи приведет к выходу из всех сеансов. Вы можете повторно активировать свою учетную запись в любое время, войдя снова.';

  @override
  String get dangerZoneDeleteTitle => 'Удалить аккаунт';

  @override
  String get dangerZoneDeleteCannotDeleteAccount =>
      'Невозможно удалить аккаунт';

  @override
  String get dangerZoneDeleteOwnsCommunitiesList =>
      'Вы владеете этими сообществами. Прежде чем удалить аккаунт, удалите каждое из них или передайте его другому участнику.';

  @override
  String get dangerZoneDeleteOwnedCommunitiesHelp =>
      'Нажмите на сообщество, чтобы открыть его настройки. Кнопка «Удалить сообщество» находится внизу. Чтобы передать сообщество, откройте «Участники», нажмите на участника, затем на три точки в его профиле и выберите «Передать права владельца».';

  @override
  String get claimAccountTitle => 'Подтвердите аккаунт';

  @override
  String get claimAccountDescription =>
      'Подтвердите аккаунт, добавив почту и пароль. Перед завершением мы отправим код для подтверждения вашей почты.';

  @override
  String get claimAccountEmailLabel => 'Эл. почта';

  @override
  String get claimAccountPasswordLabel => 'Пароль';

  @override
  String get claimAccountSendCode => 'Отправить код';

  @override
  String get claimAccountVerifyDescription =>
      'Введите код, который мы отправили на вашу почту, чтобы подтвердить ее. Пароль будет установлен после подтверждения кода.';

  @override
  String get claimAccountSuccess => 'Аккаунт успешно подтвержден';

  @override
  String get genericError => 'Произошла ошибка';

  @override
  String get networkErrorMessage => 'Что-то пошло не так. Попробуйте ещё раз.';

  @override
  String get invalidCode => 'Неверный код';

  @override
  String relativeTimeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count лет назад',
      one: '1 год назад',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count месяцев назад',
      one: '1 месяц назад',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дней назад',
      one: '1 день назад',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count часов назад',
      one: '1 час назад',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count минут назад',
      one: '1 минуту назад',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count недель назад',
      one: '1 неделю назад',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'через $count минуты',
      one: 'через 1 минуту',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'через $count часа',
      one: 'через час',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'через $count дней',
      one: 'через 1 день',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'через $count недели',
      one: 'через 1 неделю',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'через $count месяца',
      one: 'через 1 месяц',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'через $count лет',
      one: 'через 1 год',
    );
    return '$_temp0';
  }

  @override
  String get relativeTimeJustNow => 'только что';

  @override
  String get authorizedAppsTitle => 'Авторизованные приложения';

  @override
  String authorizedAppsDescription(String productName) {
    return 'Эти приложения получили доступ к вашей учетной записи $productName.';
  }

  @override
  String get authorizedAppsEmptyTitle => 'Нет авторизованных приложений';

  @override
  String get authorizedAppsEmptyDescription =>
      'Вы пока не авторизовали ни одно приложение для доступа к вашему аккаунту.';

  @override
  String get authorizedAppsLoadError =>
      'Не удалось загрузить авторизованные приложения';

  @override
  String authorizedAppsAuthorizedOn(String date) {
    return 'Авторизовано $date';
  }

  @override
  String get authorizedAppsPermissionsGranted => 'Предоставленные разрешения';

  @override
  String get authorizedAppsRevoke => 'Отозвать';

  @override
  String get authorizedAppsRevokeTitle => 'Отозвать доступ приложения';

  @override
  String authorizedAppsRevokeDescription(String appName) {
    return 'Вы уверены, что хотите отозвать доступ для $appName? Это приложение больше не будет иметь доступа к вашей учетной записи.';
  }

  @override
  String get authorizedAppsScopeIdentify =>
      'Доступ к основной информации профиля (имя пользователя, аватар и т. д.)';

  @override
  String get authorizedAppsScopeEmail => 'Посмотреть адрес эл. почты';

  @override
  String get authorizedAppsScopeGuilds =>
      'Посмотреть сообщества, в которых вы состоите';

  @override
  String get authorizedAppsScopeConnections =>
      'Посмотреть подключенные аккаунты';

  @override
  String get authorizedAppsScopeBot =>
      'Добавить бота в сообщество с запрошенными разрешениями';

  @override
  String get authorizedAppsScopeAdmin =>
      'Доступ к административным конечным точкам';

  @override
  String get applicationsTitle => 'Приложения';

  @override
  String get applicationsCreate => 'Создать приложение';

  @override
  String get applicationsCreateSubmit => 'Создать';

  @override
  String get applicationsCreateClaimTooltip =>
      'Подтвердите аккаунт, чтобы создавать приложения.';

  @override
  String applicationsDocsLink(String domain) {
    return 'Прочитать документацию ($domain)';
  }

  @override
  String get applicationsLoadError => 'Не удалось загрузить приложения';

  @override
  String get applicationsLoadErrorDescription =>
      'Проверьте подключение и повторите попытку.';

  @override
  String get applicationsEmptyTitle => 'Пока нет приложений';

  @override
  String applicationsEmptyDescription(String apiName) {
    return 'Создайте свое первое приложение, чтобы начать работу с $apiName.';
  }

  @override
  String applicationsCreated(String date) {
    return 'Создано $date';
  }

  @override
  String get applicationsName => 'Название приложения';

  @override
  String get applicationsNameHint => 'Моё приложение';

  @override
  String get applicationsNameRequired => 'Название приложения обязательно';

  @override
  String get applicationsBackToList => 'Назад к списку';

  @override
  String get applicationsDetailLoadError =>
      'Не удалось загрузить это приложение';

  @override
  String get applicationsDetailLoadErrorDescription =>
      'Повторите попытку или вернитесь к списку приложений.';

  @override
  String get applicationsId => 'ID приложения';

  @override
  String get applicationsCopyId => 'Скопировать ID';

  @override
  String get applicationsSecretsTitle => 'Секреты и токены';

  @override
  String get applicationsSecretsDescription =>
      'Храните их в безопасности. Повторная генерация нарушит существующие интеграции.';

  @override
  String get applicationsClientSecret => 'Секрет клиента';

  @override
  String get applicationsBotToken => 'Токен бота';

  @override
  String get applicationsRegenerate => 'Сгенерировать заново';

  @override
  String get applicationsRegenerateClientSecretTitle =>
      'Сгенерировать секрет клиента заново?';

  @override
  String get applicationsRegenerateBotTokenTitle =>
      'Сгенерировать токен бота заново?';

  @override
  String get applicationsRegenerateClientSecretDescription =>
      'После повторной генерации текущий секрет станет недействительным. Обновите весь код, использующий старое значение.';

  @override
  String get applicationsRegenerateBotTokenDescription =>
      'Повторная генерация сделает текущий токен недействительным. Обновите весь код, использующий старое значение.';

  @override
  String get applicationsClientSecretRegenerated =>
      'Секрет клиента перевыпущен. Обновите код, который использует старый секрет.';

  @override
  String get applicationsBotTokenRegenerated =>
      'Токен бота сгенерирован заново. Обновите код, который использует старый токен.';

  @override
  String get applicationsRegenerateFailed => 'Не удалось обновить секрет';

  @override
  String get applicationsInfoTitle => 'Информация о приложении';

  @override
  String get applicationsInfoDescription =>
      'Основные настройки и разрешенные URI перенаправления.';

  @override
  String get applicationsPublicBot => 'Публичный бот';

  @override
  String get applicationsPublicBotDescription =>
      'Разрешить всем приглашать этого бота в свои сообщества.';

  @override
  String get applicationsRequireCodeGrant => 'Требовать код авторизации OAuth2';

  @override
  String get applicationsRequireCodeGrantDescription =>
      'Требует URI перенаправления и код авторизации при приглашении этого бота.';

  @override
  String get applicationsRedirectUris => 'URI перенаправления';

  @override
  String get applicationsAddRedirect => 'Добавить переадресацию';

  @override
  String get applicationsDeleteRedirect => 'Удалить URI перенаправления';

  @override
  String get applicationsBotProfileTitle => 'Профиль бота';

  @override
  String get applicationsBotProfileDescription =>
      'Аватар, тег и подробная информация профиля вашего бота.';

  @override
  String get applicationsBotAvatar => 'Аватар бота';

  @override
  String get applicationsUsernameRequired => 'Требуется имя пользователя';

  @override
  String get applicationsUsernameTooLong =>
      'Имя пользователя не может быть длиннее 32 символов';

  @override
  String get applicationsUsernameInvalid =>
      'Имя пользователя может содержать только буквы, цифры и символы подчеркивания';

  @override
  String get applicationsBotUsername => 'Имя пользователя бота';

  @override
  String get applicationsDiscriminator => 'Дискриминатор';

  @override
  String get applicationsBotBio => 'О боте';

  @override
  String get applicationsBotBioHint =>
      'Полезный бот, который делает удивительные вещи!';

  @override
  String get applicationsNoBotBanner => 'Без баннера бота';

  @override
  String get applicationsFriendlyBot => 'Дружелюбный бот';

  @override
  String get applicationsFriendlyBotDescription =>
      'Разрешить пользователям отправлять этому боту запросы на добавление в друзья для подтверждения вручную.';

  @override
  String get applicationsManualFriendApproval =>
      'Подтверждать запросы в друзья вручную';

  @override
  String get applicationsManualFriendApprovalDescription =>
      'Запросы на добавление в друзья к этому боту требуют подтверждения вручную.';

  @override
  String get applicationsOauthBuilderTitle => 'Конструктор URL OAuth2';

  @override
  String get applicationsOauthBuilderDescription =>
      'Создайте URL авторизации с областями действия и разрешениями.';

  @override
  String get applicationsScopes => 'Разрешения';

  @override
  String get applicationsRedirectUri => 'URI перенаправления';

  @override
  String get applicationsSelectRedirectUri => 'Выберите URI перенаправления';

  @override
  String get applicationsRedirectRequiredCodeGrant =>
      'URI перенаправления обязателен, так как этот бот требует предоставления кода OAuth2.';

  @override
  String get applicationsRedirectRequiredScopes =>
      'URI перенаправления обязателен, если используется не только область действия бота.';

  @override
  String get applicationsBotPermissions => 'Разрешения бота';

  @override
  String get applicationsAuthorizeUrl => 'URL авторизации';

  @override
  String get applicationsAuthorizeUrlPlaceholder =>
      'Выберите области доступа (и URI перенаправления, если требуется)';

  @override
  String get applicationsCopyAuthorizeUrl => 'Копировать URL авторизации';

  @override
  String get applicationsCopiedUrl => 'Ссылка скопирована в буфер обмена';

  @override
  String get applicationsDangerTitle => 'Опасная зона';

  @override
  String get applicationsDangerSubtitle =>
      'Это действие необратимо. При удалении приложения также будет удален его бот.';

  @override
  String get applicationsDangerHelper =>
      'После удаления приложение и его учетные данные будут безвозвратно удалены.';

  @override
  String get applicationsDelete => 'Удалить приложение';

  @override
  String applicationsDeleteConfirmDescription(String name) {
    return 'Вы уверены, что хотите удалить $name? Это действие необратимо. Все связанные данные, включая пользователя-бота, будут безвозвратно удалены.';
  }

  @override
  String get applicationsDeleteFailed => 'Не удалось удалить приложение';

  @override
  String get applicationsUpdated => 'Приложение обновлено';

  @override
  String get applicationsNoChanges => 'Нет изменений для сохранения';

  @override
  String get applicationsSearchBots => 'Приложения и боты';

  @override
  String get applicationsSearchBotsDescription =>
      'Создавайте приложения и ботов для своего аккаунта и управляйте ими';

  @override
  String get applicationsSearchInfoDescription =>
      'Изменить основные данные приложения и URI перенаправления';

  @override
  String get applicationsSearchBotProfileDescription =>
      'Изменить аватар, тег, описание, баннер бота и поведение запросов в друзья';

  @override
  String get applicationsSearchOauthDescription =>
      'Создать URL авторизации с областями действия, перенаправлениями и разрешениями бота';

  @override
  String get applicationsSearchSecretsDescription =>
      'Просмотр и повторная генерация секретов клиента и токенов бота';

  @override
  String get applicationsSearchBotsKeyword => 'Боты';

  @override
  String get applicationsSearchDocumentation => 'Документация';

  @override
  String get blockedUsersTitle => 'Заблокированные пользователи';

  @override
  String get blockedUsersDescription =>
      'Заблокированные пользователи не смогут отправлять вам запросы на добавление в друзья или личные сообщения.';

  @override
  String get blockedUsersEmptyTitle => 'Заблокированных пользователей нет';

  @override
  String get blockedUsersEmptyDescription => 'Вы пока никого не заблокировали.';

  @override
  String get blockedUsersLoadError =>
      'Не удалось загрузить заблокированных пользователей';

  @override
  String get blockedUsersUnblock => 'Разблокировать';

  @override
  String get blockedUsersUnblockTitle => 'Разблокировать пользователя';

  @override
  String blockedUsersUnblockDescription(String username) {
    return 'Вы уверены, что хотите разблокировать $username?';
  }

  @override
  String get blockedUsersCopyTag => 'Скопировать имя пользователя';

  @override
  String get blockedUsersCopyId => 'Скопировать ID пользователя';

  @override
  String get userProfileLoadError => 'Не удалось загрузить профиль';

  @override
  String get userProfileLoading => 'Загрузка профиля';

  @override
  String get userProfileRetry => 'Повторить';

  @override
  String get userProfileMessage => 'Сообщение';

  @override
  String get userProfileVoiceCall => 'Голосовой звонок';

  @override
  String get userProfileVideoCall => 'Видеозвонок';

  @override
  String get userProfileEditProfile => 'Изменить профиль';

  @override
  String userProfileStaffBadgeTooltip(String productName) {
    return 'Сотрудник $productName';
  }

  @override
  String userProfileCtpBadgeTooltip(String productName) {
    return 'Команда сообщества $productName';
  }

  @override
  String userProfilePartnerBadgeTooltip(String productName) {
    return 'Партнёр $productName';
  }

  @override
  String userProfileBugHunterBadgeTooltip(String productName) {
    return 'Охотник за ошибками $productName';
  }

  @override
  String userProfilePremiumSubscriberSinceTooltip(
    String premiumProductFullName,
    String date,
  ) {
    return 'Подписчик $premiumProductFullName с $date';
  }

  @override
  String userProfileVisionaryBadgeTooltip(String productName) {
    return 'Visionary $productName';
  }

  @override
  String userProfileVisionaryBadgeSinceTooltip(
    String productName,
    String date,
  ) {
    return 'Визионер $productName с $date';
  }

  @override
  String userProfileVisionaryIdTooltip(int sequence) {
    return 'ID визионера #$sequence';
  }

  @override
  String userProfileMutualFriends(int count) {
    return 'Общие друзья ($count)';
  }

  @override
  String userProfileMutualCommunities(int count) {
    return 'Общие сообщества ($count)';
  }

  @override
  String get userProfileMutualFriendsTitle => 'Общие друзья';

  @override
  String get userProfileMutualCommunitiesTitle => 'Общие сообщества';

  @override
  String get userProfileNoMutualFriends => 'Общих друзей не найдено.';

  @override
  String get userProfileNoMutualCommunities => 'Общих сообществ не найдено.';

  @override
  String userProfileMutualCommunityNickname(String nickname) {
    return 'Никнейм: $nickname';
  }

  @override
  String get userProfileOpenBlockedDmTitle => 'Открыть личный чат';

  @override
  String userProfileOpenBlockedDmDescription(String username) {
    return 'Вы заблокировали $username. Вы не сможете отправлять сообщения, пока не разблокируете его.';
  }

  @override
  String get blockedUserComposerBarrierAction => 'Разблокировать';

  @override
  String get userProfileOpenDm => 'Открыть личный чат';

  @override
  String get userProfileNoteTitle => 'Примечание';

  @override
  String get userProfileNoteVisibility => '(видно только вам)';

  @override
  String get userProfileNoteSave => 'Сохранить';

  @override
  String get userProfileNoteDelete => 'Удалить';

  @override
  String get userProfileMemberSince => 'Участник с';

  @override
  String get userProfileAboutMe => 'О себе';

  @override
  String get userProfileRoles => 'Роли';

  @override
  String get memberRoleAdd => 'Добавить роль';

  @override
  String memberRoleRemove(String roleName) {
    return 'Удалить роль «$roleName»';
  }

  @override
  String get userProfileNoRolesInCommunity =>
      'У этого пользователя нет ролей в этом сообществе.';

  @override
  String memberRolesNoRolesYet(String rolesSettingsPath) {
    return 'Ролей пока нет. Добавьте роли в $rolesSettingsPath';
  }

  @override
  String get memberRolesNoRolesAvailable => 'Нет доступных ролей';

  @override
  String memberRolesNoRolesAvailableDescription(String rolesSettingsPath) {
    return 'В этом сообществе пока нет ролей для назначения, но вы можете создать новую роль в $rolesSettingsPath.';
  }

  @override
  String get guildSettingsTitle => 'Настройки сообщества';

  @override
  String get guildSettingsRolesTab => 'Роли';

  @override
  String get memberRolesConfirmOk => 'ОК';

  @override
  String get userProfileLocalTime => 'Местное время';

  @override
  String get profileLocalTimeSettingsTitle => 'Местное время в профиле';

  @override
  String profileLocalTimeSettingsSummary(String productName) {
    return 'Укажите часовой пояс один раз, чтобы $productName обновлял ваше смещение UTC при переходе на летнее время и обратно. Другие пользователи видят только смещение UTC, а не точный идентификатор вашего часового пояса.';
  }

  @override
  String get profileLocalTimeEditButton => 'Изменить местное время в профиле';

  @override
  String get profileLocalTimeTimezoneLabel => 'Часовой пояс';

  @override
  String profileLocalTimeTimezoneHelp(String productName) {
    return 'Выберите часовой пояс, по которому $productName вычисляет ваше смещение UTC для местного времени в профиле.';
  }

  @override
  String get profileLocalTimeSearchTimezones => 'Поиск часовых поясов';

  @override
  String get profileLocalTimeNotSet => 'Не задано';

  @override
  String profileLocalTimePrivacyNote(
    String timezoneIdentifierExample,
    String productName,
  ) {
    return 'Другие пользователи видят только ваше текущее смещение относительно UTC, если вы включили показ местного времени в профиле. Точный идентификатор часового пояса, например $timezoneIdentifierExample, им не виден. $productName хранит этот идентификатор только для того, чтобы смещение автоматически обновлялось при переходе на летнее время.';
  }

  @override
  String get profileLocalTimePrivacyEveryone => 'Все';

  @override
  String get profileLocalTimePrivacyEveryoneDesc =>
      'Разрешить всем, кто может просматривать ваш полный профиль, видеть ваше местное время';

  @override
  String get profileLocalTimePrivacyFriends => 'Друзья';

  @override
  String get profileLocalTimePrivacyFriendsDesc =>
      'Разрешить друзьям видеть ваше местное время';

  @override
  String get profileLocalTimePrivacyCommunityMembers => 'Участники сообщества';

  @override
  String get profileLocalTimePrivacyCommunityMembersDesc =>
      'Разрешить участникам сообществ, в которых вы состоите, видеть ваше местное время';

  @override
  String get userProfileSameTimeAsYou => 'Время совпадает с вашим';

  @override
  String userProfileTimeAheadOfYou(String duration) {
    return 'На $duration впереди вас';
  }

  @override
  String userProfileTimeBehindYou(String duration) {
    return 'На $duration позади вас';
  }

  @override
  String userProfileTimezoneDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours часа',
      one: '1 час',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes минуты',
      one: '1 минута',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String userProfileTimezoneDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours часа',
      one: '1 час',
    );
    return '$_temp0';
  }

  @override
  String userProfileTimezoneDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes минут',
      one: '1 минута',
    );
    return '$_temp0';
  }

  @override
  String get userProfileCopyUsername => 'Скопировать имя пользователя';

  @override
  String get userProfileCopyUserId => 'Скопировать ID пользователя';

  @override
  String get userProfileViewMainProfile => 'Посмотреть основной профиль';

  @override
  String get userProfileViewCommunityProfile => 'Посмотреть профиль сообщества';

  @override
  String get userProfileBlockUser => 'Заблокировать пользователя';

  @override
  String get userProfileUnblockUser => 'Разблокировать пользователя';

  @override
  String get userProfileRemoveFriend => 'Удалить из друзей';

  @override
  String get userProfileBlockConfirmTitle => 'Заблокировать пользователя';

  @override
  String userProfileBlockConfirmDescription(String username) {
    return 'Вы уверены, что хотите заблокировать $username?';
  }

  @override
  String get userProfileUnblockConfirmTitle => 'Разблокировать пользователя';

  @override
  String userProfileUnblockConfirmDescription(String username) {
    return 'Вы уверены, что хотите разблокировать $username?';
  }

  @override
  String get userProfileRemoveFriendConfirmTitle => 'Удалить из друзей';

  @override
  String userProfileRemoveFriendConfirmDescription(String username) {
    return 'Вы уверены, что хотите удалить $username из друзей?';
  }

  @override
  String get userProfileFailedSaveNote => 'Не удалось сохранить заметку';

  @override
  String get userProfileChangeNickname => 'Изменить никнейм';

  @override
  String get userProfileKick => 'Исключить';

  @override
  String get userProfileBan => 'Забанить';

  @override
  String get userProfileTimeout => 'Тайм-аут';

  @override
  String get userProfileRemoveTimeout => 'Снять тайм-аут';

  @override
  String get userProfileTransferOwnership => 'Передать права владельца';

  @override
  String get userProfileReportMessage => 'Пожаловаться на сообщение';

  @override
  String get userProfileReportUserProfile => 'Пожаловаться на профиль';

  @override
  String userProfileKickConfirmTitle(String username) {
    return 'Исключить $username?';
  }

  @override
  String userProfileKickConfirmDescription(String username) {
    return 'Вы уверены, что хотите исключить $username? Он сможет вернуться по новому приглашению.';
  }

  @override
  String get userProfileRemoveTimeoutConfirmTitle => 'Снять ограничение?';

  @override
  String userProfileRemoveTimeoutConfirmDescription(String username) {
    return 'Снятие ограничения позволит $username снова отправлять сообщения, ставить реакции и присоединяться к голосовым каналам.';
  }

  @override
  String get userProfileTransferConfirmTitle => 'Передать владение?';

  @override
  String userProfileTransferConfirmDescription(String username) {
    return 'Передать владение этим сообществом пользователю $username? Это действие необратимо, и вы потеряете все права владельца.';
  }

  @override
  String userProfileBanSheetTitle(String username) {
    return 'Заблокировать $username';
  }

  @override
  String get userProfileBanDurationLabel => 'Длительность бана';

  @override
  String get userProfileBanCustomSecondsLabel => 'Свой срок (секунды)';

  @override
  String userProfileBanCustomSecondsHelper(int min, int max) {
    return 'Любое значение от $min до $max секунд';
  }

  @override
  String get userProfileBanDeleteHistoryLabel => 'Удалить историю сообщений';

  @override
  String get userProfileBanDeleteNone => 'Не удалять';

  @override
  String get userProfileBanDelete24h => 'За последние 24 часа';

  @override
  String get userProfileBanDelete7d => 'За последние 7 дней';

  @override
  String get userProfileBanReasonLabel => 'Причина (необязательно)';

  @override
  String get userProfileBanReasonHint => 'Укажите причину бана';

  @override
  String get userProfileBanSubmit => 'Забанить участника';

  @override
  String userProfileTimeoutSheetTitle(String username) {
    return 'Ограничить $username';
  }

  @override
  String get userProfileTimeoutDurationLabel => 'Длительность тайм-аута';

  @override
  String get userProfileTimeoutSubmit => 'Ограничить участника';

  @override
  String get userProfileNicknameLabel => 'Никнейм';

  @override
  String get userProfileNicknameHint => 'Введите никнейм';

  @override
  String get userProfileNicknameSave => 'Сохранить';

  @override
  String userProfileKickSuccess(String username) {
    return '$username исключен';
  }

  @override
  String userProfileBanSuccess(String username) {
    return '$username заблокирован';
  }

  @override
  String userProfileTimeoutSuccess(String username) {
    return 'Для $username установлено ограничение';
  }

  @override
  String userProfileRemoveTimeoutSuccess(String username) {
    return 'Ограничение для $username снято';
  }

  @override
  String get userProfileNicknameSuccess => 'Никнейм обновлен';

  @override
  String get userProfileTransferSuccess => 'Права владельца переданы';

  @override
  String get durationPermanent => 'Навсегда';

  @override
  String get duration60Seconds => '60 секунд';

  @override
  String get duration5Minutes => '5 минут';

  @override
  String get duration10Minutes => '10 минут';

  @override
  String get duration1Hour => '1 час';

  @override
  String get duration12Hours => '12 часов';

  @override
  String get duration1Day => '1 день';

  @override
  String get duration3Days => '3 дня';

  @override
  String get duration5Days => '5 дней';

  @override
  String get duration1Week => '1 неделя';

  @override
  String get duration2Weeks => '2 недели';

  @override
  String get duration1Month => '1 месяц';

  @override
  String get durationCustom => 'Другое…';

  @override
  String typingIndicatorOne(String name) {
    return '$name печатает...';
  }

  @override
  String typingIndicatorTwo(String name1, String name2) {
    return '$name1 и $name2 печатают...';
  }

  @override
  String typingIndicatorThree(String name1, String name2, String name3) {
    return '$name1, $name2 и $name3 печатают...';
  }

  @override
  String get typingIndicatorMultiple => 'Несколько человек печатают...';

  @override
  String typingIndicatorPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count человека печатают...',
      many: '$count человек печатают...',
      few: '$count человека печатают...',
      one: '$count человек печатает...',
    );
    return '$_temp0';
  }

  @override
  String get typingIndicatorHandful =>
      'Собирается горстка клавиатурных воинов...';

  @override
  String get typingIndicatorSymphony => 'Начинается симфония стука клавиш...';

  @override
  String get typingIndicatorFiesta =>
      'Здесь полным ходом идет фестиваль печатания!';

  @override
  String get typingIndicatorApocalypse => 'Ого, это апокалипсис печатающих!';

  @override
  String systemJoinGladYoureHere(String username) {
    return 'Рады, что вы здесь, $username!';
  }

  @override
  String systemJoinWelcomeMakeYourselfAtHome(String username) {
    return 'Добро пожаловать, $username! Чувствуйте себя как дома.';
  }

  @override
  String systemJoinHelloNiceToHaveYouHere(String username) {
    return 'Привет, $username! Хорошо, что вы здесь.';
  }

  @override
  String systemJoinHelloJumpInWheneverYoureReady(String username) {
    return 'Привет, $username! Подключайтесь, когда будете готовы.';
  }

  @override
  String systemJoinHeyGreatToSeeYouHere(String username) {
    return 'Привет, $username, рады видеть вас здесь!';
  }

  @override
  String systemJoinHeyThereHopeYouEnjoyYourStay(String username) {
    return 'Привет, $username! Надеемся, вам у нас понравится.';
  }

  @override
  String systemJoinHeyWelcomeAboard(String username) {
    return 'Привет, $username, добро пожаловать!';
  }

  @override
  String systemJoinGladYouMadeIt(String username) {
    return 'Рады, что вы добрались, $username!';
  }

  @override
  String systemJoinWelcomeIn(String username) {
    return 'Заходите, $username!';
  }

  @override
  String systemJoinWelcome(String username) {
    return 'Добро пожаловать, $username!';
  }

  @override
  String systemJoinWelcomeWereGladYoureHere(String username) {
    return 'Добро пожаловать, $username! Мы рады, что вы с нами.';
  }

  @override
  String systemJoinWelcomeHopeYouEnjoyYourTimeHere(String username) {
    return 'Добро пожаловать, $username! Надеемся, вам здесь понравится.';
  }

  @override
  String systemJoinWelcomeYourNextConversationStartsHere(String username) {
    return 'Добро пожаловать, $username! Ваша следующая беседа начинается здесь.';
  }

  @override
  String systemJoinWelcomeWereHappyToHaveYouHere(String username) {
    return 'Добро пожаловать, $username. Рады видеть вас здесь.';
  }

  @override
  String systemJoinGreatToSeeYouWelcomeIn(String username) {
    return 'Рады видеть вас, $username! Добро пожаловать.';
  }

  @override
  String systemJoinYoureHereGoodToHaveYouWithUs(String username) {
    return 'Вы здесь, $username! Рады, что вы с нами.';
  }

  @override
  String systemJoinYouveArrivedLetsGetStarted(String username) {
    return 'Вы на месте, $username! Начнём.';
  }

  @override
  String get relativeTimeShortNow => 'сейчас';

  @override
  String relativeTimeShortMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countм',
      one: '1м',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countч',
      one: '1ч',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countд',
      one: '1д',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countм',
      one: '1м',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countг',
      one: '1г',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesTitle => 'Мои устройства';

  @override
  String get linkedDevicesDescription =>
      'Просмотри все устройства, которые сейчас вошли в твой аккаунт. Отозови сеансы, которые ты не узнаешь.';

  @override
  String get linkedDevicesCurrentDevice => 'Текущее устройство';

  @override
  String get linkedDevicesOtherDevices => 'Другие устройства';

  @override
  String get linkedDevicesEnterSelection => 'Войти в режим выбора';

  @override
  String get linkedDevicesExitSelection => 'Выйти из режима выбора';

  @override
  String get linkedDevicesSelectAll => 'Выделить все';

  @override
  String get linkedDevicesClearSelection => 'Снять выбор';

  @override
  String get linkedDevicesRevokeTooltip => 'Отозвать устройство';

  @override
  String get linkedDevicesSignOutAll => 'Выйти со всех остальных устройств';

  @override
  String linkedDevicesSignOutN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Выйти с $count устройств',
      one: 'Выйти с 1 устройства',
    );
    return '$_temp0';
  }

  @override
  String linkedDevicesSignOutSheetTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Выйти с $count устройств',
      one: 'Выйти с 1 устройства',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetTitle =>
      'Выйти со всех остальных устройств';

  @override
  String linkedDevicesSignOutSheetDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Это приведет к выходу с выбранных устройств из твоего аккаунта. Тебе придется снова войти на этих устройствах.',
      one:
          'Это приведет к выходу с выбранного устройства из твоего аккаунта. Тебе придется снова войти на этом устройстве.',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetDescription =>
      'Это приведет к выходу с выбранных устройств из твоего аккаунта. Тебе придется снова войти на этих устройствах.';

  @override
  String get linkedDevicesSignOutConfirm => 'Продолжить';

  @override
  String get linkedDevicesLogoutDisclaimer =>
      'Тебе придется снова войти на всех устройствах, с которых выполнен выход';

  @override
  String get linkedDevicesLoadErrorTitle => 'Ошибка сети';

  @override
  String get linkedDevicesLoadErrorDescription =>
      'У нас возникли проблемы с подключением к пространственно-временному континууму. Пожалуйста, проверь свое подключение и попробуй снова.';

  @override
  String linkedDevicesRevokeSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Устройства отозваны',
      one: 'Устройство отозвано',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesRevokeError => 'Не удалось выйти. Попробуй снова.';

  @override
  String get linkedDevicesUnknownOs => 'Неизвестная ОС';

  @override
  String get linkedDevicesUnknownPlatform => 'Неизвестная платформа';

  @override
  String get linkedDevicesViewDetails => 'Посмотреть детали';

  @override
  String get linkedDevicesDetailsTitle => 'Информация об устройстве';

  @override
  String get linkedDevicesDetailsDevice => 'Устройство';

  @override
  String get linkedDevicesDetailsClient => 'Клиент';

  @override
  String get linkedDevicesDetailsLocation => 'Местоположение';

  @override
  String get linkedDevicesDetailsIp => 'IP-адрес';

  @override
  String get linkedDevicesDetailsLastUsed => 'Последнее использование';

  @override
  String get linkedDevicesCurrentSession => 'Текущая сессия';

  @override
  String get linkedDevicesUnknown => 'Неизвестно';

  @override
  String get slowmodeStatusEnabled => 'Медленный режим включен';

  @override
  String slowmodeStatusActive(String remaining) {
    return 'Медленный режим активен ($remaining)';
  }

  @override
  String slowmodeTooltipSetImmune(String durationLabel) {
    return 'Медленный режим установлен на $durationLabel, но на вас он не распространяется.';
  }

  @override
  String slowmodeTooltipSetWait(String durationLabel) {
    return 'Медленный режим установлен на $durationLabel. Подождите, прежде чем отправить следующее сообщение.';
  }

  @override
  String slowmodeTooltipSetChannel(String durationLabel) {
    return 'В этом канале установлен медленный режим: $durationLabel.';
  }

  @override
  String slowmodeDurationSeconds(int count) {
    return '$count сек';
  }

  @override
  String slowmodeDurationMinutes(int count) {
    return '$count мин';
  }

  @override
  String slowmodeDurationHours(int count) {
    return '$count ч';
  }

  @override
  String slowmodeDurationDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дня',
      many: '$count дней',
      few: '$count дня',
      one: '1 день',
    );
    return '$_temp0';
  }

  @override
  String get channelNoSendPermissionHint =>
      'Вы не можете отправлять сообщения в этом канале.';

  @override
  String systemDmComposerBarrier(String productName) {
    return 'Системные объявления от сотрудников $productName. Здесь нельзя отвечать.';
  }

  @override
  String get channelComposerBarrierGuildSendDisabled =>
      'Обмен сообщениями временно приостановлен в этом сообществе.';

  @override
  String get channelComposerBarrierTimedOut =>
      'У вас тайм-аут. Сообщения, реакции и голосовая связь приостановлены до истечения тайм-аута.';

  @override
  String get channelComposerBarrierUnclaimedAccount =>
      'Чтобы отправлять сообщения в этом сообществе, нужно подтвердить аккаунт.';

  @override
  String get channelComposerBarrierUnverifiedEmail =>
      'Чтобы отправлять сообщения в этом сообществе, подтвердите свою почту.';

  @override
  String get channelComposerBarrierAccountTooNew =>
      'Ваш аккаунт слишком новый, чтобы отправлять сообщения в этом сообществе.';

  @override
  String get channelComposerBarrierNotMemberLongEnough =>
      'Вы состоите в этом сообществе недостаточно долго, чтобы отправлять сообщения.';

  @override
  String get channelComposerBarrierVerifyEmail => 'Подтвердить почту';

  @override
  String get accountLimitedNotice =>
      'Отправка сообщений в вашем аккаунте на паузе. Загляните в почту: чтобы продолжить, нужен всего один быстрый шаг.';

  @override
  String get messagingPausedTextDidNotGoThrough => 'Моё SMS не дошло';

  @override
  String messagingPausedHelpBody(String supportEmail) {
    return 'Напишите на $supportEmail, и сотрудник проверит ваш аккаунт. Также можно ответить на письмо, которое мы вам отправили.';
  }

  @override
  String get messagingPausedHelpCountryLabel =>
      'Страна, в которой вы находитесь';

  @override
  String get messagingPausedHelpCopyDetails => 'Скопировать данные';

  @override
  String get messagingPausedHelpEmailSupport => 'Написать в поддержку';

  @override
  String messagingPausedHelpAccountIdLine(String accountId) {
    return 'ID аккаунта: $accountId';
  }

  @override
  String messagingPausedHelpUsernameLine(String username) {
    return 'Имя пользователя: $username';
  }

  @override
  String messagingPausedHelpAccountCreatedLine(String createdAt) {
    return 'Аккаунт создан: $createdAt';
  }

  @override
  String messagingPausedHelpCountryLine(String country) {
    return 'Страна: $country';
  }

  @override
  String get chatAttachmentPayloadTooLarge =>
      'Эти файлы слишком велики для отправки вместе';

  @override
  String get chatAttachmentDropToUpload => 'Перетащите файлы для загрузки';

  @override
  String get chatAttachmentDropToSend =>
      'Перетащите файлы для немедленной отправки';

  @override
  String get voiceMessageTitle => 'Голосовое сообщение';

  @override
  String get voiceMessageHoldHint =>
      'Удерживайте для записи. Перетащите в корзину, чтобы удалить, проведите вверх, чтобы заблокировать, или отпустите, чтобы отправить.';

  @override
  String get voiceMessageDiscard => 'Отменить голосовое сообщение';

  @override
  String get voiceMessageSend => 'Отправить голосовое сообщение';

  @override
  String get voiceMessageMicPermissionDenied =>
      'Не удалось начать запись. Разрешите доступ к микрофону.';

  @override
  String get voiceMessageMicInUse =>
      'Покиньте голосовой вызов, чтобы записать голосовое сообщение.';

  @override
  String get voiceMessageRecordingFailed =>
      'Не удалось записать. Повторите попытку.';

  @override
  String get voiceMessageSendFailed =>
      'Не удалось отправить голосовое сообщение. Повторите попытку.';

  @override
  String get voiceMessagePlay => 'Воспроизвести';

  @override
  String get voiceMessagePause => 'Пауза';

  @override
  String get voiceMessageSeekForward => 'Перемотать вперёд';

  @override
  String get voiceMessageSeekBackward => 'Перемотать назад';

  @override
  String get chatAttachmentEditTitle => 'Изменить вложение';

  @override
  String get chatAttachmentFilenameLabel => 'Имя файла';

  @override
  String get chatAttachmentDescriptionLabel => 'Описание';

  @override
  String get chatAttachmentDescriptionHint =>
      'Необязательный альтернативный текст';

  @override
  String get chatAttachmentSpoilerLabel => 'Отметить как спойлер';

  @override
  String get chatAttachmentRemove => 'Удалить вложение';

  @override
  String get chatAttachmentDownload => 'Скачать';

  @override
  String get chatAttachmentDownloadedToast => 'Сохранено в фото';

  @override
  String get chatAttachmentDownloadFailedToast => 'Не удалось скачать вложение';

  @override
  String chatAttachmentDownloadPhotosAccessToast(String productName) {
    return '$productName нужен доступ к вашей фотогалерее, чтобы сохранить это вложение.';
  }

  @override
  String get chatAttachmentExpiredTooltip => 'Срок действия вложения истёк';

  @override
  String chatTextualPreviewExpandLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Развернуть ($count строки)',
      one: 'Развернуть ($count строку)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Свернуть ($count строки)',
      one: 'Свернуть ($count строка)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewExpandRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Развернуть ($count строки)',
      one: 'Развернуть ($count строка)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Свернуть ($count строки)',
      many: 'Свернуть ($count строк)',
      few: 'Свернуть ($count строки)',
      one: 'Свернуть ($count строка)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... осталось $count строк)',
      one: '... (осталась $count строка)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... (осталось $count строки)',
      many: '... (осталось $count строк)',
      few: '... (осталось $count строки)',
      one: '... (осталась $count строка)',
    );
    return '$_temp0';
  }

  @override
  String get chatTextualPreviewViewWholeFile => 'Посмотреть весь файл';

  @override
  String get chatTextualPreviewChangeLanguage => 'Сменить язык';

  @override
  String get chatTextualPreviewSearchLanguage => 'Искать язык…';

  @override
  String get chatTextualPreviewSyntaxHighlighting => 'Подсветка синтаксиса';

  @override
  String get chatTextualPreviewNoLanguagesFound => 'Ничего не найдено';

  @override
  String get chatTextualPreviewMoreOptions => 'Другие действия';

  @override
  String get chatTextualPreviewWrapText => 'Переносить текст';

  @override
  String chatTextualPreviewSizeError(int previewLimitKb) {
    return 'Файл слишком большой для предпросмотра (лимит $previewLimitKb КБ).';
  }

  @override
  String get chatTextualPreviewLoadError =>
      'Не удалось загрузить предпросмотр.';

  @override
  String get chatTextualPreviewLanguagePlaintext => 'Обычный текст';

  @override
  String get chatTextualPreviewCopy => 'Скопировать';

  @override
  String get chatAttachmentSourceGallery => 'Галерея';

  @override
  String get chatAttachmentSourceCamera => 'Камера';

  @override
  String get chatAttachmentSourceBrowse => 'Обзор файлов';

  @override
  String get chatAttachmentSpoiler => 'Спойлер';

  @override
  String get chatMediaSpoilerOverlayLabel => 'СПОЙЛЕР';

  @override
  String get chatMediaSpoilerRevealLabel => 'Показать скрытое';

  @override
  String get matureMediaRevealButton => 'Показать';

  @override
  String get matureMediaRevealLabel => 'Показать деликатные медиа';

  @override
  String get matureMediaAppLockedLabel =>
      'Деликатные медиа скрыты на iPhone и iPad.';

  @override
  String get matureMediaMinorLockedLabel =>
      'Деликатные медиа скрыты для вашего аккаунта.';

  @override
  String get matureContentTitle => 'Контент для взрослых';

  @override
  String get matureCommunityTitle => 'Сообщество для взрослых';

  @override
  String get matureCategoryTitle => 'Категория для взрослых';

  @override
  String get matureChannelTitle => 'Канал для взрослых';

  @override
  String get communityContentWarningTitle =>
      'Предупреждение о контенте сообщества';

  @override
  String get categoryContentWarningTitle =>
      'Предупреждение о контенте категории';

  @override
  String get channelContentWarningTitle => 'Предупреждение о контенте канала';

  @override
  String get defaultContentWarningBody => 'Содержит деликатный контент.';

  @override
  String get matureCommunityBody =>
      'Это сообщество помечено как содержащее контент для взрослых и может содержать материалы, которые могут быть неприемлемы для некоторых пользователей.';

  @override
  String get matureCategoryBody =>
      'Эта категория помечена как содержащая контент для взрослых и может содержать материалы, неприемлемые для некоторых пользователей.';

  @override
  String get matureChannelBody =>
      'Этот канал помечен как содержащий контент для взрослых и может содержать материалы, которые могут быть неприемлемы для некоторых пользователей.';

  @override
  String get matureVoiceChannelBody =>
      'Этот голосовой канал помечен как содержащий контент для взрослых и может содержать материалы, неприемлемые для некоторых пользователей.';

  @override
  String get matureLinkChannelBody =>
      'Этот канал-ссылка помечен как содержащий контент для взрослых и может открывать материалы, которые могут быть неприемлемы для некоторых пользователей.';

  @override
  String get matureCommunityUnavailableBody =>
      'Это сообщество для взрослых недоступно для вашего аккаунта.';

  @override
  String matureContentIosWebOptInInstanceBody(String webAddress) {
    return 'Включите доступ к сообществам и каналам с возрастными ограничениями на $webAddress в браузере или в приложении для компьютера. Пока вы этого не сделаете, они будут скрыты в приложении для iOS.';
  }

  @override
  String get matureCategoryUnavailableBody =>
      'Эта категория для взрослых недоступна для вашего аккаунта.';

  @override
  String get matureChannelUnavailableBody =>
      'Этот канал для взрослых недоступен для вашего аккаунта.';

  @override
  String get matureContentAppLockedBody =>
      'Контент 18+ отключён на iPhone и iPad. Чтобы просматривать здесь сообщества и каналы с отметкой 18+, откройте OpenPak в веб-версии или на компьютере, перейдите в раздел «Конфиденциальность» в настройках и включите «Разрешить контент 18+ на iPhone и iPad».';

  @override
  String get matureMessageHiddenPreview => 'Сообщение в канале 18+';

  @override
  String get ageRangeUnderMinimumTitle =>
      'OpenPak недоступен для этого аккаунта';

  @override
  String get ageRangeUnderMinimumBody =>
      'Ваш Apple Account сообщает возрастной диапазон младше 13 лет. OpenPak предназначен только для людей от 13 лет и старше.';

  @override
  String get ageRangeUnderMinimumBodyGoogle =>
      'Возрастная категория, переданная вашим аккаунтом Google, младше 13 лет. OpenPak предназначен только для пользователей от 13 лет и старше.';

  @override
  String get ageRangeUnlockUnderAdult =>
      'Контент 18+ остаётся отключён, поскольку возрастная категория в вашем аккаунте Apple младше 18 лет. Эти данные остаются на вашем устройстве и не передаются в OpenPak.';

  @override
  String get ageRangeUnlockUnderAdultGoogle =>
      'Контент 18+ остаётся отключён, поскольку возрастная категория в вашем аккаунте Google младше 18 лет. Эти данные остаются на вашем устройстве и не передаются в OpenPak.';

  @override
  String get matureMediaBlurSkipTitle =>
      'Показывать изображения и видео в каналах 18+ без размытия';

  @override
  String get matureMediaBlurSkipBody =>
      'В некоторых странах изображения и видео в каналах 18+ изначально размыты, и чтобы увидеть их, нужно нажимать на каждый файл. Чтобы убрать размытие, можно поделиться возрастной категорией из аккаунта Apple. OpenPak получит эти данные только в том случае, если вам 18 лет или больше. Возрастная категория младше 18 лет остаётся на этом устройстве.';

  @override
  String get matureMediaBlurSkipBodyGoogle =>
      'В некоторых странах изображения и видео в каналах 18+ изначально размыты, и чтобы увидеть их, нужно нажимать на каждый файл. Чтобы убрать размытие, можно поделиться возрастной категорией из аккаунта Google. OpenPak получит эти данные только в том случае, если вам 18 лет или больше. Возрастная категория младше 18 лет остаётся на этом устройстве.';

  @override
  String get matureMediaBlurSkipHelpLink => 'Подробнее о контенте 18+';

  @override
  String get matureMediaBlurSkipButton => 'Поделиться возрастной категорией';

  @override
  String get matureMediaBlurSkipFailed =>
      'OpenPak не удалось использовать вашу возрастную категорию. Попробуйте позже.';

  @override
  String get matureMediaBlurSkipSourceNotVerified =>
      'Google не подтвердил возраст в вашем аккаунте Google, поэтому OpenPak не может убрать размытие. Вы по-прежнему можете нажимать на отдельные изображения и видео, чтобы просмотреть их.';

  @override
  String get matureMediaBlurSkipInstallFromPlayHint =>
      'Чтобы поделиться возрастной категорией из аккаунта Google, требуется версия OpenPak из Google Play.';

  @override
  String get matureMediaBlurSkipFinishInPlayHint =>
      'В Google Play требуется завершить ещё один шаг, прежде чем можно будет передать возрастную категорию. Откройте Play Store, завершите настройку, а затем вернитесь и снова нажмите «Поделиться возрастной категорией».';

  @override
  String get communityAdultsOnlyMessage =>
      'Это сообщество предназначено только для взрослых.';

  @override
  String get ageRangeUnlockDateOfBirthRequired =>
      'Чтобы OpenPak мог использовать вашу возрастную категорию, в аккаунте должна быть указана дата рождения.';

  @override
  String get matureContentProceedButton => 'Продолжить';

  @override
  String get matureContentUnderstandButton => 'Понятно';

  @override
  String get matureContentOpenLinkButton => 'Открыть ссылку';

  @override
  String get sensitiveContentFriendDmLabel => 'Личные сообщения от друзей';

  @override
  String get sensitiveContentNonFriendDmLabel =>
      'Личные сообщения от других пользователей';

  @override
  String get sensitiveContentGuildLabel => 'Сообщения в каналах сообщества';

  @override
  String get sensitiveContentFilterShow => 'Показывать';

  @override
  String get sensitiveContentFilterBlur => 'Размыть';

  @override
  String get sensitiveContentFilterBlock => 'Блокировать';

  @override
  String get sensitiveContentResetButton => 'Сбросить';

  @override
  String get sensitiveContentSaveButton => 'Сохранить';

  @override
  String get sensitiveContentAppLockedHint =>
      'Чтобы выбрать здесь «Показывать», откройте OpenPak в веб-версии или на компьютере, перейдите в раздел «Конфиденциальность» в настройках и включите «Разрешить контент 18+ на iPhone и iPad».';

  @override
  String chatUploadingAttachmentsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count файлов',
      one: '1 файла',
    );
    return 'Загрузка $_temp0';
  }

  @override
  String chatAttachmentExpiresOn(String date) {
    return 'Истекает $date';
  }

  @override
  String chatAttachmentExpiresBetween(String start, String end) {
    return 'Срок действия с $start по $end';
  }

  @override
  String get connectionsTitle => 'Подключения';

  @override
  String connectionsDescription(String productName) {
    return 'Свяжите внешние учетные записи и домены с вашим профилем $productName. Подтвержденные подключения будут отображаться в вашем профиле для других.';
  }

  @override
  String get connectionsEmptyTitle => 'Пока нет подключений';

  @override
  String get connectionsEmptyDescriptionBluesky =>
      'Свяжите свою учетную запись Bluesky или подтвердите владение доменом, чтобы отобразить их в своем профиле.';

  @override
  String get connectionsEmptyDescriptionDomainOnly =>
      'Подтвердите владение доменом, чтобы отобразить его в своем профиле.';

  @override
  String get connectionsAddBluesky => 'Bluesky';

  @override
  String get connectionsAddDomain => 'Домен';

  @override
  String get connectionsAddBlueskyAriaLabel => 'Добавить подключение Bluesky';

  @override
  String get connectionsAddDomainAriaLabel => 'Добавить доменное подключение';

  @override
  String get connectionEdit => 'Изменить';

  @override
  String get connectionRemove => 'Удалить';

  @override
  String get connectionVerifiedLabel => 'Это подключение подтверждено.';

  @override
  String get connectionUnverifiedLabel => 'Это подключение не подтверждено.';

  @override
  String get connectionAddTitle => 'Добавить подключение';

  @override
  String get connectionTypeLabel => 'Тип подключения';

  @override
  String get connectionHandleLabel => 'Имя пользователя';

  @override
  String get connectionDomainLabel => 'Домен';

  @override
  String get connectionHandlePlaceholder => 'username.bsky.social';

  @override
  String get connectionDomainPlaceholder => 'example.com';

  @override
  String get connectionAlreadyExists => 'У вас уже есть это подключение.';

  @override
  String get connectionConnectBluesky => 'Подключиться через Bluesky';

  @override
  String get connectionContinue => 'Продолжить';

  @override
  String get connectionVerifyTitle => 'Подтвердить подключение';

  @override
  String get connectionVerifyInstructions =>
      'Используйте запись ниже, чтобы подтвердить владение доменом.';

  @override
  String get connectionDnsRecordTitle => 'TXT-запись DNS';

  @override
  String get connectionDnsHostLabel => 'Хост';

  @override
  String get connectionDnsValueLabel => 'Значение';

  @override
  String get connectionCopyHost => 'Скопировать хост';

  @override
  String get connectionCopyValue => 'Скопировать значение';

  @override
  String get connectionCopied => 'Скопировано!';

  @override
  String get connectionTokenFileTitle => 'Разместите файл токена';

  @override
  String get connectionTokenFileDescription =>
      'Скачайте **fluxer-verification** и поместите его в папку **.well-known**, чтобы мы могли проверить домен.';

  @override
  String get connectionTokenFileDownload => 'Скачать fluxer-verification';

  @override
  String connectionTokenFileMeta(String dnsUrl) {
    return 'Файл содержит токен верификации, который мы получим по адресу **$dnsUrl**.';
  }

  @override
  String get connectionSaveTokenDialogTitle => 'Сохранить fluxer-verification';

  @override
  String get connectionVerifyButton => 'Подтвердить';

  @override
  String get connectionBack => 'Назад';

  @override
  String get connectionEditTitle => 'Изменить подключение';

  @override
  String get connectionEditDescription =>
      'Выберите, кто сможет видеть это подключение в вашем профиле.';

  @override
  String get connectionVisibilityEveryone => 'Все';

  @override
  String get connectionVisibilityEveryoneDesc =>
      'Разрешить всем видеть это подключение в вашем профиле';

  @override
  String get connectionVisibilityFriends => 'Друзья';

  @override
  String get connectionVisibilityFriendsDesc =>
      'Разрешить друзьям видеть это подключение';

  @override
  String get connectionVisibilityCommunityMembers => 'Участники сообщества';

  @override
  String get connectionVisibilityCommunityMembersDesc =>
      'Разрешить участникам ваших сообществ видеть это подключение';

  @override
  String get connectionRemoveTitle => 'Удалить подключение';

  @override
  String get connectionRemoveDescription =>
      'Вы уверены, что хотите удалить это подключение? Это действие нельзя отменить.';

  @override
  String get connectionRemoveConfirm => 'Удалить';

  @override
  String get connectionsLoadError => 'Не удалось загрузить подключения';

  @override
  String get connectionsReorderError => 'Не удалось обновить порядок';

  @override
  String get connectionInitiateFailed =>
      'Не удалось начать проверку. Попробуйте снова.';

  @override
  String get connectionVerifyFailed =>
      'Не удалось проверить. Проверьте запись DNS и попробуйте снова.';

  @override
  String get connectionBlueskyAuthorizeFailed =>
      'Не удалось начать авторизацию Bluesky.';

  @override
  String get connectionUpdateFailed => 'Не удалось обновить подключение';

  @override
  String get connectionRemoveFailed => 'Не удалось удалить подключение';

  @override
  String get connectionTokenSavedToast => 'fluxer-verification сохранен';

  @override
  String get connectionTokenSaveFailedToast => 'Не удалось сохранить файл';

  @override
  String get connectionEnterHandle => 'Введите имя пользователя Bluesky.';

  @override
  String get connectionEnterDomain => 'Введите домен.';

  @override
  String get connectionsEmptyDescriptionAccounts =>
      'Привяжите свои аккаунты или подтвердите владение доменом, чтобы отображать их в профиле.';

  @override
  String connectionsAddProviderAriaLabel(String providerName) {
    return 'Добавить привязку $providerName';
  }

  @override
  String connectionConnectWithProvider(String providerName) {
    return 'Подключить $providerName';
  }

  @override
  String connectionProviderInstructions(String providerName) {
    return '$providerName откроется в браузере. Войдите там, чтобы привязать свой аккаунт.';
  }

  @override
  String connectionProviderAuthorizeFailed(String providerName) {
    return 'Не удалось начать авторизацию через $providerName.';
  }

  @override
  String get connectionUnavailable => 'Больше недоступно';

  @override
  String get lookAndFeelThemeSectionTitle => 'Тема';

  @override
  String get lookAndFeelThemeSectionDescription =>
      'Выберите системное, темное, угольное или светлое оформление.';

  @override
  String get lookAndFeelHdrSectionTitle => 'Расширенный динамический диапазон';

  @override
  String get lookAndFeelHdrSectionDescription =>
      'Настройте отображение HDR-изображений на HDR-совместимых мониторах.';

  @override
  String get lookAndFeelHdrFullName => 'Полный динамический диапазон';

  @override
  String get lookAndFeelHdrFullDescription =>
      'Отображать HDR-изображения с полной яркостью и цветовым диапазоном.';

  @override
  String get lookAndFeelHdrStandardName => 'Стандартный диапазон';

  @override
  String get lookAndFeelHdrStandardDescription =>
      'Тональная компрессия HDR-изображений до стандартного диапазона, уменьшающая пиковую яркость.';

  @override
  String get lookAndFeelHdrDisplayModeLabel =>
      'Режим отображения с расширенным динамическим диапазоном';

  @override
  String get lookAndFeelThemeDark => 'Тёмная тема';

  @override
  String get lookAndFeelThemeDarkLegacy => 'Тёмная (старая) тема';

  @override
  String get lookAndFeelThemeCoal => 'Тема «Уголь»';

  @override
  String get lookAndFeelThemeLight => 'Светлая тема';

  @override
  String get lookAndFeelThemeSystem => 'Системная тема';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesLabel =>
      'Синхронизировать тему на всех устройствах';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesDescription =>
      'Когда включено, изменения темы будут синхронизироваться со всеми вашими устройствами. Когда выключено, это устройство будет использовать собственные настройки темы.';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesSystemDescription =>
      'Системная тема автоматически отключает синхронизацию, чтобы отслеживать предпочтения вашей системы на этом устройстве.';

  @override
  String get lookAndFeelUseSystemDynamicColorsLabel =>
      'Использовать цвета Material You';

  @override
  String get lookAndFeelUseSystemDynamicColorsDescription =>
      'Окрашивать тему в системные цвета вашего устройства.';

  @override
  String get lookAndFeelThemeSyncFailed =>
      'Не удалось синхронизировать тему с вашей учетной записью. Пожалуйста, попробуйте еще раз.';

  @override
  String get lookAndFeelThemeColorsTitle => 'Цвета темы';

  @override
  String get lookAndFeelThemeColorsConfigureDescription =>
      'Настройте отдельные цвета темы для этого устройства.';

  @override
  String lookAndFeelThemeColorsEditingMode(String mode) {
    return 'Редактирование: $mode';
  }

  @override
  String get lookAndFeelThemeColorsSyncSectionTitle =>
      'Синхронизация со «Студией тем»';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioLabel =>
      'Использовать цвета из «Студии тем»';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioDescription =>
      'Когда включено, изменения цветов из «Студии тем» на компьютере применяются на этом устройстве. Когда выключено, это устройство сохраняет собственные цвета.';

  @override
  String get lookAndFeelThemeColorsSyncToStudioLabel =>
      'Отправлять изменения цветов в «Студию тем»';

  @override
  String get lookAndFeelThemeColorsSyncToStudioDescription =>
      'Когда включено, цвета, которые вы меняете здесь, синхронизируются со «Студией тем» на других ваших устройствах. Когда выключено, «Студия тем» на компьютере сохраняет собственные цвета.';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioOffBanner =>
      'Изменения цветов из «Студии тем» на компьютере не будут применяться на этом устройстве.';

  @override
  String get lookAndFeelThemeColorsEssentialSectionTitle => 'Основные цвета';

  @override
  String get lookAndFeelThemeColorsChatBackgroundWallpaperNote =>
      'Если у вас установлены обои чата, этот цвет не будет виден.';

  @override
  String lookAndFeelThemeColorsResetForMode(String mode) {
    return 'Сбросить все цвета для режима $mode';
  }

  @override
  String get lookAndFeelThemeColorsResetConfirmTitle => 'Сбросить цвета темы?';

  @override
  String lookAndFeelThemeColorsResetConfirmBody(String mode) {
    return 'Ваши собственные цвета для режима $mode на этом устройстве будут удалены.';
  }

  @override
  String get lookAndFeelThemeColorsGroupBrandButtons =>
      'Фирменные цвета и кнопки';

  @override
  String get lookAndFeelThemeColorsGroupChatSurfaces => 'Чат и сообщения';

  @override
  String get lookAndFeelThemeColorsGroupSidebars =>
      'Боковые панели и навигация';

  @override
  String get lookAndFeelThemeColorsGroupText => 'Текст';

  @override
  String get lookAndFeelThemeColorsGroupHeaders => 'Заголовки';

  @override
  String get lookAndFeelThemeColorsGroupStatus => 'Статус';

  @override
  String get lookAndFeelThemeColorsGroupEmbedsMarkup =>
      'Встраивания и упоминания';

  @override
  String get lookAndFeelThemeColorsGroupAccentsAlerts => 'Акценты и оповещения';

  @override
  String get lookAndFeelThemeColorsGroupControls =>
      'Поверхности и элементы управления';

  @override
  String get lookAndFeelChatFontScalingTitle => 'Масштаб шрифта чата';

  @override
  String get lookAndFeelChatFontScalingDescription =>
      'Настройте размер шрифта в чате.';

  @override
  String get lookAndFeelChatFontSizeLabel => 'Размер шрифта чата';

  @override
  String get lookAndFeelAppZoomTitle => 'Масштаб приложения';

  @override
  String get lookAndFeelAppZoomDescription => 'Настроить масштаб приложения.';

  @override
  String get lookAndFeelChatWallpaperTitle => 'Обои чата';

  @override
  String get lookAndFeelChatWallpaperDescription =>
      'Выберите фон для чата. Он сохранится на этом устройстве.';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyTooltip =>
      'Эта настройка останется на этом устройстве';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyToast =>
      'Обои для чата сохранены только на этом устройстве и не синхронизируются с другими.';

  @override
  String get lookAndFeelChatWallpaperDefaultLabel => 'По умолчанию';

  @override
  String get lookAndFeelChatWallpaperCustomLabel => 'Собственное изображение';

  @override
  String get lookAndFeelChatWallpaperStarfieldLabel => 'Звездное поле';

  @override
  String lookAndFeelChatWallpaperColorLabel(String id) {
    return 'Цвет $id';
  }

  @override
  String lookAndFeelChatWallpaperGradientLabel(String id) {
    return 'Градиент $id';
  }

  @override
  String get lookAndFeelChatWallpaperDimLabel => 'Затемнить обои';

  @override
  String get lookAndFeelChatWallpaperPickFailed =>
      'Не удалось установить это изображение в качестве обоев.';

  @override
  String get lookAndFeelMessagesSectionTitle => 'Сообщения';

  @override
  String get lookAndFeelMessagesSectionDescription =>
      'Выберите, как будут отображаться сообщения в чатах.';

  @override
  String get lookAndFeelMessageGroupSpacingLabel =>
      'Расстояние между группами сообщений';

  @override
  String lookAndFeelMessageGroupSpacingValue(int spacing) {
    return '$spacing пкс';
  }

  @override
  String lookAndFeelPixelsAccessibleValue(int value) {
    return '$value пикс.';
  }

  @override
  String get lookAndFeelMessageDisplayModeLabel =>
      'Режим отображения сообщений';

  @override
  String get lookAndFeelMessageDisplayComfyName => 'Просторный';

  @override
  String get lookAndFeelMessageDisplayComfyDescription =>
      'Просторный макет с чётким визуальным разделением между сообщениями.';

  @override
  String get lookAndFeelMessageDisplayDenseName => 'Компактный';

  @override
  String get lookAndFeelMessageDisplayDenseDescription =>
      'Максимальное количество сообщений с минимальным интервалом.';

  @override
  String get lookAndFeelHideUserAvatarsLabel =>
      'Скрывать аватары пользователей';

  @override
  String get lookAndFeelInterfaceTitle => 'Интерфейс';

  @override
  String get lookAndFeelInterfaceDescription =>
      'Настройте элементы интерфейса и поведение.';

  @override
  String get lookAndFeelChannelTypingIndicatorsTitle =>
      'Индикаторы набора текста в списке каналов';

  @override
  String get lookAndFeelChannelTypingIndicatorsDescription =>
      'Выберите, как индикаторы набора текста отображаются в списке каналов, когда кто-то набирает сообщение в канале.';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsName =>
      'Индикатор набора текста + аватары';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsDescription =>
      'Показывать индикатор набора текста с аватарами пользователей в списке каналов';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyName =>
      'Только индикатор набора';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyDescription =>
      'Показывать только индикатор набора текста без аватаров';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenName => 'Скрыто';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenDescription =>
      'Не показывать индикаторы набора текста в списке каналов';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorLabel =>
      'Показывать набор в выбранном канале';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorDescription =>
      'Когда выключено (по умолчанию), индикаторы набора текста не будут отображаться в канале, который вы просматриваете в данный момент.';

  @override
  String get lookAndFeelTypingIndicatorPreviewChannelName => 'общий';

  @override
  String get lookAndFeelKeyboardHintsTitle => 'Подсказки клавиатуры';

  @override
  String get lookAndFeelKeyboardHintsDescription =>
      'Управляйте отображением подсказок сочетаний клавиш во всплывающих подсказках.';

  @override
  String get lookAndFeelHideKeyboardHintsLabel =>
      'Скрыть подсказки клавиатуры во всплывающих подсказках';

  @override
  String get lookAndFeelHideKeyboardHintsDescription =>
      'Когда включено, значки сочетаний клавиш скрываются во всплывающих подсказках.';

  @override
  String get lookAndFeelGuildSidebarTitle => 'Боковая панель сервера';

  @override
  String get lookAndFeelGuildSidebarDescription =>
      'Настройте отображение прямых сообщений в боковой панели сервера.';

  @override
  String guildUnavailableOutageTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count сообществ временно недоступно из-за неисправности флюктуатора.',
      one: '1 сообщество временно недоступно из-за неисправности флюктуатора.',
    );
    return '$_temp0';
  }

  @override
  String get communityTemporarilyUnavailable =>
      'Сообщество временно недоступно';

  @override
  String get guildUnavailableDescription =>
      'Что-то пошло не так. Мы уже работаем над этим.';

  @override
  String get guildNotFoundTitle => 'Это не то сообщество, которое вы ищете.';

  @override
  String get guildNotFoundDescription =>
      'Возможно, сообщество, которое вы ищете, было удалено или у вас нет к нему доступа.';

  @override
  String guildStaffOnlyAccessibleNagbar(
    String communityName,
    String productName,
  ) {
    return 'Сейчас сообщество «$communityName» доступно только сотрудникам $productName';
  }

  @override
  String get guildNavbarTemporarilyUnavailable => 'временно недоступно';

  @override
  String get lookAndFeelCollapseDMsLabel => 'Свернуть ЛС в папку';

  @override
  String lookAndFeelCollapseDMsDescription(String productName) {
    return 'Когда включено, непрочитанные ЛС в боковой панели сервера сворачиваются в папку на кнопке $productName. Нажмите кнопку $productName, находясь на странице ЛС, чтобы развернуть или свернуть папку.';
  }

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelLabel =>
      'Открывать сообщества на последнем канале';

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelDescription =>
      'При нажатии на сообщество вы сразу попадаете в последний канал, который просматривали в нем. Проведите вправо, чтобы увидеть список его каналов.';

  @override
  String get lookAndFeelChannelListSectionTitle => 'Список каналов';

  @override
  String get lookAndFeelChannelListSectionDescription =>
      'Настройте поведение индикатора непрочитанных сообщений для заглушенных каналов в списках каналов.';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsLabel =>
      'Показывать индикатор непрочитанных сообщений в каналах без уведомлений';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsDescription =>
      'Когда включено, в заглушенных каналах слева отображается бледный индикатор непрочитанных сообщений. Упоминания по-прежнему отображаются независимо от этой настройки.';

  @override
  String get lookAndFeelActiveNowSectionTitle => 'Сейчас онлайн';

  @override
  String get lookAndFeelActiveNowSectionDescription =>
      'Управляйте тем, как отображается раздел «Активные сейчас» в приложении.';

  @override
  String get lookAndFeelShowActiveNowLabel =>
      'Показывать раздел «Сейчас онлайн» на главном экране';

  @override
  String get lookAndFeelShowActiveNowDescription =>
      'Показывать раздел «Сейчас онлайн» на главном экране, чтобы видеть друзей в голосовых каналах. Вы увидите предпросмотр, в каком это канале, кто уже там и как быстро присоединиться.';

  @override
  String get lookAndFeelFavoritesSectionTitle => 'Избранное';

  @override
  String get lookAndFeelFavoritesSectionDescription =>
      'Управляйте видимостью избранного во всем приложении.';

  @override
  String get lookAndFeelEnableFavoritesLabel => 'Включить избранное';

  @override
  String get lookAndFeelEnableFavoritesDescription =>
      'Когда включено, вы можете добавлять каналы в избранное, и они будут отображаться в разделе «Избранное». Когда выключено, все элементы интерфейса, связанные с избранным (кнопки, пункты меню), будут скрыты. Ваши существующие избранные будут сохранены.';

  @override
  String get favoritesTitle => 'Избранное';

  @override
  String get favoritesEmptyTitle => 'Пока нет избранного';

  @override
  String get favoritesEmptyDescription =>
      'Отмечайте каналы звездочкой в заголовке чата, чтобы они отображались здесь.';

  @override
  String get favoritesWelcomeTitle => 'Добро пожаловать в избранное';

  @override
  String get favoritesWelcomeDescription =>
      'Ваше личное пространство для быстрого доступа к любимым каналам, личным чатам и группам. Нажмите на звёздочку в любом канале, чтобы добавить его сюда.';

  @override
  String get favoritesWelcomeTip => 'Не подходит? Отключите в любой момент.';

  @override
  String get favoritesDisableButton => 'Отключить избранное';

  @override
  String get favoritesAddedToast => 'Добавлено в избранное';

  @override
  String get favoritesRemovedToast => 'Удалено из избранного';

  @override
  String get favoritesHiddenToast => 'Избранное скрыто';

  @override
  String get favoritesMute => 'Отключить уведомления избранного';

  @override
  String get favoritesUnmute => 'Включить уведомления избранного';

  @override
  String get favoritesHeaderMenu => 'Меню избранного';

  @override
  String get favoritesCreateCategory => 'Создать категорию';

  @override
  String get favoritesCategoryNameLabel => 'Название категории';

  @override
  String get favoritesHideMutedChannels => 'Скрыть заглушенные каналы';

  @override
  String get favoritesShowMutedChannels => 'Показывать каналы без уведомлений';

  @override
  String get favoritesSetNickname => 'Установить псевдоним';

  @override
  String get favoritesNicknameLabel => 'Никнейм';

  @override
  String get favoritesSaveNickname => 'Сохранить псевдоним';

  @override
  String get favoritesMoveToCategory => 'Переместить в категорию';

  @override
  String get favoritesUncategorized => 'Без категории';

  @override
  String get favoritesOtherCategory => 'Другое';

  @override
  String get favoritesRemoveFromFavorites => 'Удалить из избранного';

  @override
  String get favoritesAddToFavorites => 'Добавить в избранное';

  @override
  String get favoritesAddToSavedMedia => 'Добавить в сохраненные медиа';

  @override
  String get favoritesRemoveFromSavedMedia => 'Удалить из сохраненных медиа';

  @override
  String get favoritesAddToUrlOnlyGifFavorites =>
      'Добавить в избранные GIF (только по URL)';

  @override
  String get favoritesRemoveFromUrlOnlyGifFavorites =>
      'Удалить из избранных GIF (только по URL)';

  @override
  String get savedMediaAddTitle => 'Добавить в сохраненные медиа';

  @override
  String get savedMediaFormNameLabel => 'Название';

  @override
  String get savedMediaFormNameHint => 'Мой классный медиафайл';

  @override
  String get savedMediaFormAltTextLabel => 'Альтернативный текст';

  @override
  String get savedMediaFormAltTextHint => 'Опишите медиафайл';

  @override
  String get savedMediaFormTagsLabel => 'Теги';

  @override
  String get savedMediaFormTagsHint => 'смешное, реакция, работа';

  @override
  String get savedMediaSaveError => 'Не удалось обновить сохранённые медиа.';

  @override
  String get savedMediaNameRequired => 'Укажите название.';

  @override
  String get savedMediaEdit => 'Изменить';

  @override
  String get savedMediaEditTitle => 'Изменить сохраненные медиа';

  @override
  String get savedMediaDeleteTitle => 'Удалить сохраненные медиа';

  @override
  String savedMediaDeleteConfirm(String name) {
    return 'Удалить «$name» из сохраненных медиа?';
  }

  @override
  String get savedMediaDeleteFailed => 'Не удалось удалить сохраненные медиа.';

  @override
  String get savedMediaSearchHint => 'Поиск сохраненных медиа';

  @override
  String get savedMediaUnavailableTitle => 'Сохраненные медиа недоступны';

  @override
  String get savedMediaUnavailableBody => 'Повторите попытку позже.';

  @override
  String get savedMediaEmptyTitle => 'Нет сохраненных медиа';

  @override
  String get savedMediaEmptyBody =>
      'Сохраняйте медиа из сообщений, чтобы видеть их здесь.';

  @override
  String get savedMediaNoResultsTitle => 'Нет результатов';

  @override
  String get savedMediaNoResultsBody =>
      'Попробуйте другой поисковый запрос или фильтр.';

  @override
  String get savedMediaFilterAll => 'Все';

  @override
  String get savedMediaFilterImages => 'Изображения';

  @override
  String get savedMediaFilterVideos => 'Видео';

  @override
  String get savedMediaFilterAudio => 'Аудио';

  @override
  String get savedMediaFilterGifs => 'GIF-файлы';

  @override
  String get savedMediaGifBadge => 'GIF';

  @override
  String get gifFavoriteFirstTimeTitle =>
      'Как сохранять ваши любимые GIF-файлы?';

  @override
  String get gifFavoriteFirstTimeDescription =>
      'Вы можете сохранять понравившиеся GIF-файлы как избранные только по URL или загружать их в сохраненные медиа. Выберите вариант, который подходит вам. Вы можете изменить его в любое время в Настройки > Дополнительно > Медиа.';

  @override
  String get gifFavoriteFirstTimeUrlOnlyDetails =>
      'Избранное только по ссылке (по умолчанию): синхронизируется между вашими устройствами, без загрузки, не учитывается в сохраненных медиа. Оригинальные медиа могут исчезнуть, если их удалит хост.';

  @override
  String get gifFavoriteFirstTimeSavedMediaDetails =>
      'Сохраненные медиа: загруженные, с тегами, доступные для поиска и постоянные, но учитываются в лимите сохраненных медиа.';

  @override
  String get gifFavoriteFirstTimeHint => 'Мы спросим только один раз.';

  @override
  String get gifFavoriteFirstTimeUseUrlOnly =>
      'Использовать только URL (рекомендуется)';

  @override
  String get gifFavoriteFirstTimeUseSavedMedia =>
      'Использовать сохранённые медиа';

  @override
  String get favoritesHideConfirmTitle => 'Скрыть избранное';

  @override
  String get favoritesHideConfirmDescription =>
      'Это скроет все элементы интерфейса, связанные с избранным, включая кнопки и пункты меню. Ваши существующие избранные каналы будут сохранены и могут быть повторно включены в любое время в разделе «Настройки» > «Дополнительно» > «Внешний вид».';

  @override
  String get favoritesDirectMessageSubtitle => 'Личное сообщение';

  @override
  String get messagesMediaDisplayGroupTitle => 'Отображение';

  @override
  String get messagesMediaDisplayGroupDescription =>
      'Настройте отображение сообщений, медиафайлов и другого контента.';

  @override
  String get messagesMediaMediaGroupTitle => 'Медиа';

  @override
  String get messagesMediaMediaGroupDescription =>
      'Настройте размер медиафайлов и кнопки.';

  @override
  String get messagesMediaInputGroupTitle => 'Ввод';

  @override
  String get messagesMediaInputGroupDescription =>
      'Настройте параметры ввода сообщений.';

  @override
  String get messagesMediaSidebarGroupTitle => 'Боковая панель';

  @override
  String get messagesMediaSidebarGroupDescription =>
      'Настройте отображение боковой панели сообщества.';

  @override
  String get messagesMediaDefaultHideMutedChannelsLabel =>
      'Скрывать заглушенные каналы по умолчанию';

  @override
  String get messagesMediaDefaultHideMutedChannelsDescription =>
      'Автоматически скрывать заглушенные каналы в боковой панели при вступлении в новые сообщества';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableTitle =>
      'Скрывать заглушенные каналы по умолчанию?';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableDescription =>
      'В новых сообществах, к которым вы присоединитесь, каналы без уведомлений будут скрываться автоматически. Хотите применить эту настройку ко всем существующим сообществам?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableTitle =>
      'Перестать скрывать заглушенные каналы по умолчанию?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableDescription =>
      'В новых сообществах, к которым вы присоединитесь, каналы без уведомлений больше не будут скрываться автоматически. Хотите также показать каналы без уведомлений во всех существующих сообществах?';

  @override
  String get messagesMediaDefaultHideMutedChannelsApplyAllAction =>
      'Применить ко всем сообществам';

  @override
  String get messagesMediaDefaultHideMutedChannelsShowAllAction =>
      'Показывать во всех сообществах';

  @override
  String get messagesMediaDefaultHideMutedChannelsNewOnlyAction =>
      'Только новые сообщества';

  @override
  String get messagesMediaDisplaySectionTitle => 'Отображение медиа';

  @override
  String get messagesMediaDisplaySectionDescription =>
      'Настройте отображение изображений, видео и других медиафайлов. Все медиафайлы изменяются в размере и конвертируются. Очень большие файлы, которые не могут быть сжаты в предварительный просмотр, не будут встраиваться независимо от этих настроек.';

  @override
  String get messagesMediaDisplayInlineEmbedLabel =>
      'При публикации в виде ссылок в чате';

  @override
  String messagesMediaDisplayInlineAttachmentLabel(String productName) {
    return 'При загрузке напрямую в $productName';
  }

  @override
  String get messagesMediaLinkPreviewsSectionTitle => 'Предпросмотр ссылок';

  @override
  String get messagesMediaLinkPreviewsSectionDescription =>
      'Настройте предварительный просмотр веб-ссылок в чате';

  @override
  String get messagesMediaLinkPreviewsToggleLabel =>
      'Показывать встроенные материалы и предпросмотр ссылок';

  @override
  String get messagesMediaReactionsSectionTitle => 'Реакции';

  @override
  String get messagesMediaReactionsSectionDescription =>
      'Настройте реакции на сообщения';

  @override
  String get messagesMediaReactionsToggleLabel =>
      'Показывать реакции-эмодзи на сообщениях';

  @override
  String get messagesMediaSpoilersSectionTitle => 'Контент со спойлером';

  @override
  String get messagesMediaSpoilersSectionDescription =>
      'Управляйте отображением скрытого контента';

  @override
  String get messagesMediaSpoilersRadioLabel => 'Показывать скрытый контент';

  @override
  String get messagesMediaSpoilersOnClickName => 'По нажатию';

  @override
  String get messagesMediaSpoilersOnClickDescription =>
      'Показывать содержимое спойлера по нажатию';

  @override
  String get messagesMediaSpoilersIfModeratorName =>
      'В каналах, которые я модерирую';

  @override
  String get messagesMediaSpoilersIfModeratorDescription =>
      'Всегда показывать скрытый контент в каналах, где у вас есть разрешение \"Управлять сообщениями\"';

  @override
  String get messagesMediaSpoilersAlwaysName => 'Всегда';

  @override
  String get messagesMediaSpoilersAlwaysDescription =>
      'Всегда показывать скрытый контент';

  @override
  String get messagesMediaSizeSectionTitle => 'Настройки размера медиа';

  @override
  String get messagesMediaSizeSectionDescription =>
      'Настройте максимальный размер отображения встроенных и прикрепленных медиа. Меньшие размеры занимают меньше места на экране, а большие показывают больше деталей.';

  @override
  String get messagesMediaSizeEmbedLabel => 'Медиа из ссылок (встроенные)';

  @override
  String get messagesMediaSizeAttachmentLabel => 'Загруженные вложения';

  @override
  String get messagesMediaSizeCompactName => 'Компактный (400x300)';

  @override
  String get messagesMediaSizeCompactDescription => 'Меньший размер медиа';

  @override
  String get messagesMediaSizeComfortableName => 'Комфортный (550x400)';

  @override
  String get messagesMediaSizeComfortableDescription =>
      'Больший размер медиа с большей детализацией';

  @override
  String get messagesMediaGifsSectionTitle => 'Поведение GIF';

  @override
  String get messagesMediaGifsSectionDescription =>
      'Управляйте вставкой GIF в чат';

  @override
  String get messagesMediaGifsAutoSendLabel =>
      'Автоматически отправлять GIF при выборе';

  @override
  String get messagesMediaCameraUploadsSectionTitle => 'Загрузка с камеры';

  @override
  String get messagesMediaCameraUploadsSectionDescription =>
      'Выберите, будут ли фотографии и видео, снятые с помощью встроенной камеры, сохраняться на вашем устройстве';

  @override
  String get messagesMediaCameraUploadsSaveToDeviceLabel =>
      'Сохранить на устройство';

  @override
  String get messagesMediaAutocompleteSectionTitle =>
      'Автозаполнение выражений (автозаполнение по двоеточию)';

  @override
  String get messagesMediaAutocompleteSectionDescription =>
      'Управляйте тем, что появляется в автозаполнении выражений при вводе двоеточия. Настройте, какие предложения отображаются, чтобы соответствовать вашим предпочтениям.';

  @override
  String get messagesMediaAutocompleteDefaultEmojisLabel =>
      'Показывать стандартные эмодзи в автозавершении выражений';

  @override
  String get messagesMediaAutocompleteCustomEmojisLabel =>
      'Показывать пользовательские эмодзи в автозавершении выражений';

  @override
  String get messagesMediaAutocompleteStickersLabel =>
      'Показывать стикеры в автозавершении выражений';

  @override
  String get messagesMediaAutocompleteSavedMediaLabel =>
      'Показывать сохраненные медиа в автозавершении выражений';

  @override
  String get accessibilitySaturationTitle => 'Насыщенность';

  @override
  String get accessibilityVisualGroupTitle => 'Отображение';

  @override
  String get accessibilityAlwaysUnderlineLinksLabel =>
      'Всегда подчеркивать ссылки';

  @override
  String get accessibilityShowAltTextOnImagesLabel =>
      'Показывать альтернативный текст на изображениях';

  @override
  String get accessibilityShowAltTextOnImagesDescription =>
      'Отображать альтернативный текст под изображениями, если он доступен.';

  @override
  String get accessibilityDimStrikethroughTextLabel =>
      'Приглушить зачеркнутый текст';

  @override
  String get accessibilityDmMessagePreviewGroupTitle =>
      'Предпросмотр сообщений в личных чатах';

  @override
  String get accessibilityDmMessagePreviewModeLabel =>
      'Режим предпросмотра личных сообщений';

  @override
  String get accessibilityDmMessagePreviewAllName => 'Все сообщения';

  @override
  String get accessibilityDmMessagePreviewAllDescription =>
      'Показывать предпросмотр сообщений для всех личных чатов';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyName =>
      'Только непрочитанные личные сообщения';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyDescription =>
      'Показывать предпросмотр сообщений только для личных чатов с непрочитанными сообщениями';

  @override
  String get accessibilityDmMessagePreviewNoneName => 'Нет';

  @override
  String get accessibilityDmMessagePreviewNoneDescription =>
      'Не показывать предпросмотр сообщений в списке личных чатов';

  @override
  String get accessibilityScreenReaderGroupTitle => 'Программа чтения с экрана';

  @override
  String accessibilityScreenReaderGroupDescription(String productName) {
    return 'Управляйте работой $productName с помощью программ чтения с экрана.';
  }

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesLabel =>
      'Объявлять о новых сообщениях';

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesDescription =>
      'Включите, чтобы программы чтения с экрана объявляли новые сообщения по мере их поступления в открытый канал. Звуки уведомлений останутся без изменений.';

  @override
  String get accessibilityTtsGroupTitle => 'Преобразование текста в речь';

  @override
  String get accessibilityTtsGroupDescription =>
      'Выберите скорость воспроизведения текста.';

  @override
  String get accessibilityTtsSpeechPlaybackSpeedLabel =>
      'Скорость воспроизведения речи';

  @override
  String get accessibilityTtsPlaySampleLabel => 'Воспроизвести образец';

  @override
  String get accessibilityTtsSilenceSampleLabel => 'Остановить образец';

  @override
  String get accessibilityPreviewButtonLabel => 'Кнопка предпросмотра';

  @override
  String accessibilityPreviewLinksMessage(String linkPreviewExampleUrl) {
    return 'Так выглядят ссылки: $linkPreviewExampleUrl';
  }

  @override
  String get accessibilityPreviewUserName =>
      'Предварительный просмотр пользователя';

  @override
  String get accessibilityKeyboardGroupTitle => 'Клавиатура';

  @override
  String get accessibilityShowTextareaFocusRingLabel =>
      'Показывать рамку фокуса в поле ввода чата';

  @override
  String get accessibilityEscapeExitsKeyboardModeLabel =>
      'Клавиша Escape отключает режим клавиатуры';

  @override
  String get accessibilityShowContextMenuShortcutsLabel =>
      'Показывать сочетания клавиш в контекстном меню';

  @override
  String get accessibilityConfirmBeforeStartingCallsLabel =>
      'Запрашивать подтверждение перед звонком';

  @override
  String get accessibilityAnimationGroupTitle => 'Анимация';

  @override
  String get accessibilityReducedMotionActiveNote =>
      'У вас включено уменьшение движения, поэтому анимация контента по умолчанию приостановлена. Вы можете включить любую из них, чтобы она воспроизводилась.';

  @override
  String get accessibilityPlayAnimatedEmojisLabel =>
      'Воспроизводить анимированные эмодзи';

  @override
  String get accessibilityAutoPlayGifsMobileLabel =>
      'Автоматически воспроизводить GIF-файлы';

  @override
  String accessibilityAutoPlayGifsDesktopLabel(String productName) {
    return 'Автоматически воспроизводить GIF-файлы, когда $productName в фокусе';
  }

  @override
  String get accessibilityPlayingDespiteReducedMotion =>
      'Воспроизводится, несмотря на уменьшение движения.';

  @override
  String get accessibilityPausedEmojiByReducedMotion =>
      'Приостановлено из-за уменьшения движения. Включите, чтобы анимированные эмодзи продолжали воспроизводиться.';

  @override
  String get accessibilityPausedGifByReducedMotion =>
      'Приостановлено из-за уменьшения движения. Включите, чтобы GIF-файлы воспроизводились.';

  @override
  String get accessibilityStickerAnimationsTitle => 'Анимация стикеров';

  @override
  String get accessibilityStickerAnimationPreferenceLabel =>
      'Настройки анимации стикеров';

  @override
  String get accessibilityStickerAlwaysAnimateName => 'Всегда анимировать';

  @override
  String get accessibilityStickerAlwaysAnimateDescription =>
      'Стикеры всегда будут анимироваться';

  @override
  String get accessibilityStickerAnimateOnInteractionName =>
      'Анимировать при взаимодействии';

  @override
  String get accessibilityStickerAnimateOnPressDescription =>
      'Стикеры будут анимироваться при нажатии';

  @override
  String get accessibilityStickerAnimateOnHoverDescription =>
      'Стикеры будут анимироваться при наведении или взаимодействии с ними';

  @override
  String get accessibilityStickerNeverAnimateName => 'Никогда не анимировать';

  @override
  String get accessibilityStickerNeverAnimateDescription =>
      'Стикеры никогда не будут анимироваться';

  @override
  String get accessibilityStickersAlwaysDespiteReducedMotion =>
      'Всегда анимируется, несмотря на уменьшение движения.';

  @override
  String get accessibilityStickersReducedMotionHint =>
      'При включенном режиме уменьшения движения стикеры анимируются только при взаимодействии. Выберите «Всегда анимировать», чтобы отменить это.';

  @override
  String get accessibilityStickersDefaultsOnMobile =>
      'По умолчанию анимация на мобильных устройствах включается при взаимодействии для экономии заряда батареи.';

  @override
  String get accessibilityMotionGroupTitle => 'Движение';

  @override
  String get accessibilitySyncReducedMotionWithSystemLabel =>
      'Синхронизировать настройки уменьшения движения с системой';

  @override
  String get accessibilitySyncReducedMotionWithSystemDescription =>
      'Используйте системные настройки устройства для уменьшения движения или настройте их ниже.';

  @override
  String get accessibilityReducedMotionOverrideLabel => 'Уменьшить движение';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedLabel =>
      'Сохранять интерактивность без фокуса';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedDescription =>
      'Оставлять эффекты наведения и кнопки действий с сообщениями активными, когда окно не в фокусе.';

  @override
  String get accessibilityReducedMotionOverrideSyncedDescription =>
      'Отключить анимации и переходы. Сейчас управляется настройками системы.';

  @override
  String get accessibilityReducedMotionOverrideManualDescription =>
      'Отключить анимации и переходы во всём приложении.';

  @override
  String get accessibilityReducedMotionAnimationTabHint =>
      'Анимированные эмодзи, GIF-файлы и стикеры остаются под вашим контролем на вкладке «Анимация».';

  @override
  String get accessibilityConfirmStartCallTitle => 'Начать звонок?';

  @override
  String get accessibilityConfirmStartCallDescription =>
      'Вы уверены, что хотите начать этот звонок?';

  @override
  String get accessibilityConfirmStartCallConfirmLabel => 'Начать звонок';

  @override
  String get accessibilityTtsSampleDescription =>
      'Прослушайте образец фразы с выбранной скоростью.';

  @override
  String get accessibilityTtsSampleText =>
      'Док, я из будущего. Я прибыл сюда на машине времени, которую вы изобрели. Теперь мне нужна ваша помощь, чтобы вернуться в 1985 год.';

  @override
  String get accessibilityTtsUnsupportedDescription =>
      'Синтез речи недоступен на этом устройстве.';

  @override
  String get accessibilityTtsPlaybackFailedDescription =>
      'Не удалось воспроизвести речь. Повторите попытку или проверьте работу аудиовыхода.';

  @override
  String get ttsSubstitutionUnknownUser => 'неизвестный пользователь';

  @override
  String get ttsSubstitutionUnknownRole => 'неизвестная роль';

  @override
  String get ttsSubstitutionUnknownChannel => 'неизвестный канал';

  @override
  String get ttsSubstitutionCodeBlock => 'блок кода';

  @override
  String get ttsSubstitutionSpoiler => 'спойлер';

  @override
  String ttsSubstitutionEmoji(String emojiName) {
    return 'эмодзи «$emojiName»';
  }

  @override
  String ttsSubstitutionSlashCommand(String commandName) {
    return 'слеш $commandName';
  }

  @override
  String ttsAuthorSaid(String authorName, String formatted) {
    return '$authorName говорит: $formatted';
  }

  @override
  String ttsReplyingToSaid(
    String replyAuthorName,
    String authorName,
    String formatted,
  ) {
    return 'В ответ на сообщение $replyAuthorName, $authorName говорит: $formatted';
  }

  @override
  String ttsAuthorDescription(String authorName, String description) {
    return '$authorName: $description';
  }

  @override
  String get ttsSentSticker => 'отправил стикер';

  @override
  String get ttsSentAttachment => 'отправил вложение';

  @override
  String ttsSentAttachments(int count) {
    return 'отправлено $count вложения';
  }

  @override
  String get ttsSentEmbed => 'отправил вложение';

  @override
  String messageScreenReaderAnnouncement(String author, String summary) {
    return '$author отправил $summary';
  }

  @override
  String get dmListSentAnAttachment => 'Отправил вложение';

  @override
  String systemPreviewPinnedMessage(String username) {
    return '$username закрепил(а) сообщение в этом канале.';
  }

  @override
  String systemPreviewAddedToGroup(String username, String userName) {
    return '$username добавил(а) $userName в группу.';
  }

  @override
  String systemPreviewAddedSomeoneToGroup(String username) {
    return '$username добавил(а) кого-то в группу.';
  }

  @override
  String systemPreviewHasLeftGroup(String username) {
    return '$username покинул(а) группу.';
  }

  @override
  String systemPreviewRemovedFromGroup(String username, String userName) {
    return '$username удалил(а) $userName из группы.';
  }

  @override
  String systemPreviewRemovedSomeoneFromGroup(String username) {
    return '$username удалил(а) кого-то из группы.';
  }

  @override
  String systemPreviewChangedChannelNameTo(String username, String newName) {
    return '$username изменил(а) название канала на «$newName».';
  }

  @override
  String systemPreviewChangedChannelName(String username) {
    return '$username изменил(а) название канала.';
  }

  @override
  String systemPreviewChangedChannelIcon(String username) {
    return '$username изменил(а) значок канала.';
  }

  @override
  String systemPreviewStartedCall(String username) {
    return '$username начал(а) звонок.';
  }

  @override
  String get systemCallJoinTheCall => 'Присоединиться к звонку';

  @override
  String systemCallStartedThatLasted(String username, String duration) {
    return '$username начал звонок, который длился $duration.';
  }

  @override
  String systemCallMissedWithDuration(String username, String duration) {
    return 'Вы пропустили звонок от $username, который длился $duration.';
  }

  @override
  String systemCallMissed(String username) {
    return 'Вы пропустили звонок от $username.';
  }

  @override
  String get systemCallDurationFewSeconds => 'несколько секунд';

  @override
  String get systemCallDurationMinute => 'минуту';

  @override
  String get systemCallDurationOneYear => '1 год';

  @override
  String get systemCallDurationOneMonth => '1 месяц';

  @override
  String get systemCallDurationOneWeek => '1 неделя';

  @override
  String get systemCallDurationOneDay => '1 день';

  @override
  String get systemCallDurationOneHour => '1 час';

  @override
  String systemCallDurationYears(int count) {
    return '$count лет';
  }

  @override
  String systemCallDurationMonths(int count) {
    return '$count мес.';
  }

  @override
  String systemCallDurationWeeks(int count) {
    return '$count недель';
  }

  @override
  String systemCallDurationDays(int count) {
    return '$count дн.';
  }

  @override
  String systemCallDurationHours(int count) {
    return '$count часа';
  }

  @override
  String systemCallDurationMinutes(int count) {
    return '$count минут';
  }

  @override
  String systemUnknownMessage(String productName) {
    return 'Обновите $productName, чтобы просмотреть это сообщение.';
  }

  @override
  String get voiceConnectionConfirmTitle =>
      'Подтверждение голосового соединения';

  @override
  String voiceConnectionConfirmDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Вы уже подключены к этому голосовому каналу с $count других устройств. Что вы хотите сделать?',
      one:
          'Вы уже подключены к этому голосовому каналу с 1 другого устройства. Что вы хотите сделать?',
    );
    return '$_temp0';
  }

  @override
  String voiceConnectionConfirmLimitDescription(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other:
          'Вы уже используете все $limit доступных подключения для этого голосового канала. Переключитесь на это устройство или отмените.',
      many:
          'Вы уже используете все $limit доступных подключений для этого голосового канала. Переключитесь на это устройство или отмените.',
      few:
          'Вы уже используете все $limit доступных подключения для этого голосового канала. Переключитесь на это устройство или отмените.',
      one:
          'Вы уже используете единственное доступное подключение для этого голосового канала. Переключитесь на это устройство или отмените.',
    );
    return '$_temp0';
  }

  @override
  String get voiceConnectionConfirmSwitch => 'Переключиться на это устройство';

  @override
  String get voiceConnectionConfirmJustJoin =>
      'Просто присоединиться (сохранить другие подключения)';

  @override
  String get voiceConnectionConfirmDoNothing =>
      'Ничего не делать, я не хочу присоединяться';

  @override
  String get voiceJoinFailedTitle =>
      'Не удалось присоединиться к голосовому каналу';

  @override
  String get voiceMultiDeviceDisconnectFailed =>
      'Не удалось отключить другие ваши устройства. Попробуйте снова через мгновение.';

  @override
  String get voiceChannelJoin => 'Присоединиться к голосовому каналу';

  @override
  String get voiceCallJoin => 'Присоединиться к звонку';

  @override
  String get voiceChannelJoinConnect => 'Подключаться к голосовым каналам';

  @override
  String get voiceChannelNoConnectPermission =>
      'У вас нет разрешения присоединиться к этому голосовому каналу';

  @override
  String get voiceChannelE2eeEncrypted =>
      'Микрофон, камера и демонстрация экрана защищены сквозным шифрованием.';

  @override
  String get voiceCallE2eeEncrypted =>
      'Микрофон, камера и демонстрация экрана защищены сквозным шифрованием.';

  @override
  String get voiceChannelE2eeBroken =>
      'Сквозное шифрование недоступно, так как в этом голосовом канале есть неподдерживаемый участник.';

  @override
  String get voiceCallE2eeBroken =>
      'Сквозное шифрование недоступно, так как в звонке участвует неподдерживаемый участник.';

  @override
  String get voiceE2eeUpdateRequired =>
      'Этот клиент должен быть обновлен перед подключением к этому зашифрованному звонку.';

  @override
  String get voiceMicPublishFailedStayConnected =>
      'Не удалось включить ваш микрофон. Вы все еще в звонке.';

  @override
  String get voiceChannelStatusConnecting => 'Подключение…';

  @override
  String get voiceParticipantTooltipMobileDevice => 'Мобильное устройство';

  @override
  String get voiceParticipantTooltipDesktopDevice => 'Компьютер';

  @override
  String get voiceParticipantTooltipCommunityMuted => 'Отключен сообществом';

  @override
  String get voiceParticipantTooltipMuted => 'Отключен';

  @override
  String get voiceParticipantTooltipCommunityDeafened => 'Заглушен сообществом';

  @override
  String get voiceParticipantTooltipDeafened => 'Звук отключён';

  @override
  String voiceParticipantTooltipConnection(String connectionId) {
    return 'Подключение: $connectionId';
  }

  @override
  String voiceChannelParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count участников',
      one: '1 участник',
    );
    return '$_temp0';
  }

  @override
  String get voiceChannelLeave => 'Выйти';

  @override
  String get voiceControlMute => 'Отключить микрофон';

  @override
  String get voiceControlUnmute => 'Включить микрофон';

  @override
  String get voiceControlDeafen => 'Отключить звук';

  @override
  String get voiceControlUndeafen => 'Включить звук';

  @override
  String get voiceControlVideo => 'Видео';

  @override
  String get voiceControlMoreOptions => 'Ещё параметры';

  @override
  String get voiceControlInputSettings => 'Настройки микрофона';

  @override
  String get voiceControlOutputSettings => 'Настройки вывода звука';

  @override
  String get voiceControlCameraSettings => 'Настройки камеры';

  @override
  String get voiceControlScreenShareSettings => 'Настройки демонстрации экрана';

  @override
  String get voiceControlStartScreenShare => 'Поделиться экраном';

  @override
  String get voiceControlStopScreenShare => 'Остановить демонстрацию';

  @override
  String get voiceControlFlipCamera => 'Переключить камеру';

  @override
  String get voiceControlScreenShare => 'Демонстрация экрана';

  @override
  String get voiceScreenShareNotificationText => 'Демонстрация вашего экрана.';

  @override
  String get voiceControlDisconnect => 'Отключиться';

  @override
  String get voiceInChat => 'В голосовом чате';

  @override
  String get voiceConnectionFailed => 'Не удалось подключиться';

  @override
  String get voiceConnectionRetry => 'Повторить';

  @override
  String get voiceConnectionDismiss => 'Закрыть';

  @override
  String get voiceCallControlsSheetLabel => 'Управление голосовым звонком';

  @override
  String get voiceCallBarOpenCallHint => 'Открывает звонок';

  @override
  String get voiceParticipantSpeaking => 'Говорит';

  @override
  String get voiceParticipantOptionsAction => 'Параметры участника';

  @override
  String voiceParticipantOtherDevicesLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Показать ещё $count устройства',
      many: 'Показать ещё $count устройств',
      few: 'Показать ещё $count устройства',
      one: 'Показать ещё 1 устройство',
    );
    return '$_temp0';
  }

  @override
  String voiceParticipantOptionsFor(String name) {
    return 'Параметры участника $name';
  }

  @override
  String get voiceParticipantCollapseDevices => 'Свернуть устройства';

  @override
  String get voiceFocusShowMembers => 'Показать участников';

  @override
  String get voiceFocusHideMembers => 'Скрыть участников';

  @override
  String get voiceFocusResizeMembersRow => 'Изменить размер строки участников';

  @override
  String get voicePipReturnToCallLabel => 'Вернуться к звонку';

  @override
  String voiceAnnounceUserJoined(String name) {
    return '$name присоединился(лась)';
  }

  @override
  String voiceAnnounceUserLeft(String name) {
    return '$name вышел(ла)';
  }

  @override
  String voiceAnnounceUsersJoined(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Присоединились $count человека',
      many: 'Присоединились $count человек',
      few: 'Присоединились $count человека',
      one: 'Присоединился 1 человек',
    );
    return '$_temp0';
  }

  @override
  String voiceAnnounceUsersLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Вышли $count человека',
      many: 'Вышли $count человек',
      few: 'Вышли $count человека',
      one: 'Вышел 1 человек',
    );
    return '$_temp0';
  }

  @override
  String get voiceAnnounceSomeone => 'Кто-то';

  @override
  String get voiceAnnounceConnected => 'Подключено к голосовому каналу';

  @override
  String get voiceAnnounceReconnecting => 'Переподключение к голосовому каналу';

  @override
  String get voiceAnnounceReconnected =>
      'Подключение к голосовому каналу восстановлено';

  @override
  String get voiceAnnounceDisconnected => 'Отключено от голосового канала';

  @override
  String get voiceAnnounceMoved => 'Теперь в другом голосовом канале';

  @override
  String get voiceAnnounceServerMuted => 'Модератор отключил вам микрофон';

  @override
  String get voiceAnnounceServerUnmuted => 'Модератор включил вам микрофон';

  @override
  String get voiceAnnounceServerDeafened => 'Модератор отключил вам звук';

  @override
  String get voiceAnnounceServerUndeafened => 'Модератор включил вам звук';

  @override
  String get voiceAnnounceMicMuted => 'Микрофон отключён';

  @override
  String get voiceAnnounceMicUnmuted => 'Микрофон включён';

  @override
  String get accessibilityAnnounceCallJoinsAndLeavesLabel =>
      'Озвучивать вход и выход участников звонка';

  @override
  String get accessibilityAnnounceCallJoinsAndLeavesDescription =>
      'Позволяет программам чтения с экрана сообщать, кто присоединяется к голосовому звонку или покидает его. Изменения соединения и действия модераторов озвучиваются всегда.';

  @override
  String get voiceConnectionDisconnected => 'Нет подключения';

  @override
  String voicePingMs(int currentLatency) {
    return 'Пинг: $currentLatency мс';
  }

  @override
  String get voiceMeasuringLatency => 'Измеряем задержку...';

  @override
  String voiceJumpToChannel(String channelSourceLabel) {
    return 'Перейти к $channelSourceLabel';
  }

  @override
  String get shellResizeSidebar => 'Изменить размер боковой панели';

  @override
  String get voiceConnectionTitle => 'Голосовое соединение';

  @override
  String get voiceConnectionAdvancedStats => 'Дополнительно';

  @override
  String get voiceShowCallAvatars => 'Показывать аватары в звонке';

  @override
  String get voiceShowConnectionId => 'Показать ID подключения';

  @override
  String get voiceAudioProcessing => 'Обработка аудио';

  @override
  String get voiceConnectionSessionSection => 'Сессия';

  @override
  String get voiceConnectionDurationLabel => 'Длительность';

  @override
  String get voiceConnectionParticipantsLabel => 'Участники';

  @override
  String get voiceConnectionNetworkSection => 'Сеть';

  @override
  String get voiceConnectionPingLabel => 'Пинг';

  @override
  String get voiceConnectionJitterLabel => 'Джиттер';

  @override
  String get voiceConnectionSendLabel => 'Отправить';

  @override
  String get voiceConnectionReceiveLabel => 'Приём';

  @override
  String get voiceConnectionUnavailable => '—';

  @override
  String voiceConnectionDuration(int minutes, int seconds) {
    return '$minutes м $seconds с';
  }

  @override
  String voiceConnectionLatencyMs(int latency) {
    return '$latency мс';
  }

  @override
  String voiceConnectionJitterMs(String jitter) {
    return '$jitter мс';
  }

  @override
  String voiceConnectionBandwidthKbps(String bandwidth) {
    return '$bandwidth Кбит/с';
  }

  @override
  String get userAreaMuteMicrophone => 'Выключить микрофон';

  @override
  String get userAreaUnmuteMicrophone => 'Включить микрофон';

  @override
  String get userAreaUserSettings => 'Настройки пользователя';

  @override
  String get voiceParticipantMenuViewProfile => 'Посмотреть профиль';

  @override
  String get voiceParticipantMenuReport => 'Пожаловаться';

  @override
  String get voiceParticipantMenuFocus => 'Сфокусироваться на этом участнике';

  @override
  String get voiceParticipantMenuUnfocus => 'Убрать фокус';

  @override
  String get voiceParticipantMenuCommunityMute =>
      'Отключить микрофон в сообществе';

  @override
  String get voiceParticipantMenuCommunityDeafen =>
      'Отключить звук в сообществе';

  @override
  String get voiceParticipantMenuUserVolume => 'Громкость пользователя';

  @override
  String get voiceParticipantMenuStreamVolume => 'Громкость трансляции';

  @override
  String get voiceParticipantMenuStopStreaming => 'Прекратить трансляцию';

  @override
  String get voiceControlChat => 'Чат';

  @override
  String get voiceCallViewModeLabel => 'Вид';

  @override
  String get voiceCallViewModeGrid => 'Сетка';

  @override
  String get voiceCallViewModeFocus => 'Фокус';

  @override
  String get voicePanelSettingsSectionTitle => 'Настройки голоса';

  @override
  String get voicePanelUseEarpieceLabel => 'Использовать динамик телефона';

  @override
  String get voiceOutputRouteSpeaker => 'Динамик';

  @override
  String get voiceOutputRouteEarpiece => 'Динамик телефона';

  @override
  String get voiceOutputRouteHeadset => 'Наушники';

  @override
  String get voiceOutputRouteBluetooth => 'Bluetooth';

  @override
  String get voiceOutputRouteBluetoothLe => 'Bluetooth LE';

  @override
  String get voiceOutputRouteHearingAid => 'Слуховой аппарат';

  @override
  String get voiceOutputRouteUsb => 'USB-гарнитура';

  @override
  String get voiceChangeAudioOutputLabel => 'Изменить устройство вывода звука';

  @override
  String get voicePanelOnlyShowVideosLabel => 'Показывать только видео';

  @override
  String get voicePanelOnlyShowVideosDescription =>
      'Показывать только участников с включенной камерой.';

  @override
  String get voicePanelShowOwnCameraLabel => 'Показывать мою камеру';

  @override
  String get voicePrioritizeSpeakersLabel => 'Приоритет говорящих';

  @override
  String get voiceTextChatShow => 'Показать чат';

  @override
  String voiceTextChatShowUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count непрочитанными сообщениями',
      one: '$count непрочитанным сообщением',
    );
    return 'Показать чат с $_temp0';
  }

  @override
  String get voiceCameraPermissionRequired =>
      'Разрешение на использование камеры требуется для видео.';

  @override
  String get voiceMicPermissionRequired =>
      'Разрешите доступ к микрофону, чтобы включить его в этом звонке.';

  @override
  String get voiceErrorScreenShareToggle =>
      'Не удалось начать демонстрацию экрана. Пожалуйста, попробуйте еще раз.';

  @override
  String get voiceErrorScreenSharePermissionDenied =>
      'Разрешение на демонстрацию экрана было отклонено.';

  @override
  String get voiceErrorScreenShareUnsupported =>
      'Демонстрация экрана недоступна на этом устройстве.';

  @override
  String get voiceWatchStream => 'Смотреть трансляцию';

  @override
  String get voiceStopWatching => 'Остановить просмотр';

  @override
  String get voiceStopWatchingCurrentStreamTooltip =>
      'Прекратить просмотр текущего потока';

  @override
  String get voiceScreenShareEnterFullscreenTooltip => 'Во весь экран';

  @override
  String get voiceScreenShareExitFullscreenTooltip =>
      'Выйти из полноэкранного режима';

  @override
  String get voiceScreenSharePickerTitle => 'Выберите, чем поделиться';

  @override
  String get voiceScreenSharePickerChangeTitle => 'Сменить источник трансляции';

  @override
  String get voiceScreenSharePickerApplicationsTab => 'Приложения';

  @override
  String get voiceScreenSharePickerEntireScreenTab => 'Весь экран';

  @override
  String get voiceScreenSharePickerShareAction => 'Поделиться экраном';

  @override
  String get voiceScreenSharePickerWindowFallback => 'Окно приложения';

  @override
  String get voiceScreenSharePickerDisplayFallback => 'Экран';

  @override
  String get voiceScreenSharePickerNoWindowsTitle =>
      'Окна приложений не найдены';

  @override
  String get voiceScreenSharePickerNoWindowsBody =>
      'Откройте окно приложения и попробуйте снова.';

  @override
  String get voiceScreenSharePickerNoDisplaysTitle => 'Экраны не найдены';

  @override
  String get voiceScreenSharePickerNoDisplaysBody =>
      'Подключите экран и попробуйте снова.';

  @override
  String get voiceScreenSharePickerLoadFailed =>
      'Не удалось загрузить источники для демонстрации.';

  @override
  String get voiceScreenSharePickerStreamSettings => 'Настройки трансляции';

  @override
  String get voiceScreenSharePickerSmootherVideo => 'Плавнее видео';

  @override
  String get voiceScreenSharePickerClearerText => 'Чётче текст';

  @override
  String get voiceScreenShareAudioEntireSystem => 'Весь системный звук';

  @override
  String get voiceScreenShareAudioNone => 'Без звука';

  @override
  String get voiceScreenSharePickerCheckingPermission =>
      'Проверка разрешения на запись экрана...';

  @override
  String get voiceScreenSharePickerPermissionRequired =>
      'Требуется разрешение на запись экрана';

  @override
  String voiceScreenSharePickerPermissionBody(String productName) {
    return 'Откройте «Системные настройки» → «Конфиденциальность и безопасность» → «Запись экрана» и разрешите доступ для $productName.';
  }

  @override
  String get voiceScreenSharePickerPermissionWaiting =>
      'Ожидание доступа к записи экрана';

  @override
  String voiceScreenSharePickerPermissionRelaunchBody(String productName) {
    return 'Разрешите $productName в разделе «Запись экрана» в Системных настройках. Если доступ уже предоставлен, перезапустите $productName, чтобы macOS применила изменение.';
  }

  @override
  String get voiceScreenShareHidePreviewThumbnail =>
      'Скрыть миниатюру предпросмотра';

  @override
  String get voiceScreenShareChangeStream => 'Сменить трансляцию';

  @override
  String get voiceScreenShareStreamQuality => 'Качество трансляции';

  @override
  String get voiceScreenShareResolution => 'Разрешение';

  @override
  String get voiceScreenShareEndTooltip => 'Завершить демонстрацию экрана';

  @override
  String get voiceScreenShareConfigureTooltip =>
      'Настроить или завершить демонстрацию экрана';

  @override
  String voiceVideoZoomLevel(String scale) {
    return 'Масштаб $scale';
  }

  @override
  String get voiceOwnScreenShareTitle => 'Вы транслируете';

  @override
  String get voiceOwnScreenShareSubtitle => 'Ваш поток доступен участникам.';

  @override
  String get voiceBlockedParticipantVideoHidden =>
      'Видео от заблокированного вами пользователя';

  @override
  String get voiceLiveBadge => 'Прямой эфир';

  @override
  String get dmVoiceViewCall => 'Посмотреть звонок';

  @override
  String get dmVoiceCallFullScreen => 'На весь экран';

  @override
  String get dmVoiceCallFullScreenTooltip => 'Открыть звонок на весь экран';

  @override
  String get dmVoiceStripStatusConnecting => 'Подключение…';

  @override
  String get dmVoiceStripStatusInCall => 'В звонке';

  @override
  String get dmVoiceEmbeddedFallbackTitle => 'Голосовой звонок';

  @override
  String get dmVoiceCallBarConnecting => 'Подключение…';

  @override
  String get dmVoiceCallBarDirectPrimary => 'Прямой звонок';

  @override
  String get dmVoiceCallBarGroupPrimary => 'Групповой звонок';

  @override
  String get dmVoiceCallBarIssueFallback => 'Проблема с голосом';

  @override
  String get dmVoiceFullscreenTitle => 'Голосовой';

  @override
  String get voiceCallBarGuildConnectedFallback => 'Голос подключен';

  @override
  String get notificationsPageTitle => 'Уведомления';

  @override
  String get notificationsFilterUnreads => 'Непрочитанные';

  @override
  String get notificationsFilterMentions => 'Упоминания';

  @override
  String get notificationsBookmarksTooltip => 'Закладки';

  @override
  String get notificationsMentionFilterTooltip => 'Фильтровать упоминания';

  @override
  String get notificationsMentionFiltersTitle => 'Фильтры упоминаний';

  @override
  String get notificationsMentionIncludeEveryone =>
      'Включить упоминания @everyone и @here';

  @override
  String get notificationsMentionIncludeRoles => 'Включить упоминания ролей';

  @override
  String get notificationsMentionIncludeGuilds =>
      'Включить все упоминания сообщества';

  @override
  String get notificationsNoUnreadTitle => 'Нет непрочитанных сообщений';

  @override
  String get notificationsNoUnreadBody => 'Вы всё прочитали.';

  @override
  String get notificationsNoMentionsTitle => 'Нет недавних упоминаний';

  @override
  String get notificationsNoMentionsBody =>
      'Все упоминания вас будут отображаться здесь в течение 7 дней.';

  @override
  String get notificationsMentionsEndTitle => 'Вы достигли конца';

  @override
  String get notificationsMentionsEndBody =>
      'Вы просмотрели все свои недавние упоминания. Не волнуйтесь, скоро появятся новые.';

  @override
  String get notificationsJump => 'Перейти';

  @override
  String get notificationsRemoveMentionTooltip => 'Удалить упоминание';

  @override
  String get notificationsViewAllUnread => 'Показать все непрочитанные';

  @override
  String get notificationsMarkAsRead => 'Отметить как прочитанное';

  @override
  String get notificationsExpand => 'Развернуть';

  @override
  String get notificationsCollapse => 'Свернуть';

  @override
  String get notificationsMessageUnavailable =>
      'Это сообщение не удалось загрузить.';

  @override
  String notificationsMentionedYouIn(String author, String place) {
    return '$author упомянул(а) вас в $place:';
  }

  @override
  String notificationsRepliedToYouIn(String author, String place) {
    return '$author ответил(а) вам в $place:';
  }

  @override
  String notificationsMentionedYou(String author) {
    return '$author упомянул(а) вас:';
  }

  @override
  String notificationsRepliedToYou(String author) {
    return '$author ответил(а) вам:';
  }

  @override
  String notificationsMentionPlace(String server, String channel) {
    return '$server – $channel';
  }

  @override
  String get notificationsSendReply => 'Ответить';

  @override
  String get notificationsRecentActivity => 'Недавняя активность';

  @override
  String get notificationsRemoveNotification => 'Удалить уведомление';

  @override
  String characterCounterRemaining(int remaining) {
    return '$remaining символов осталось';
  }

  @override
  String get characterCounterTooLong => 'Сообщение слишком длинное';

  @override
  String characterCounterTooLongToast(int maxLength) {
    final intl.NumberFormat maxLengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String maxLengthString = maxLengthNumberFormat.format(maxLength);

    return 'Сообщение может содержать не более $maxLengthString символов. Сократите его, чтобы отправить.';
  }

  @override
  String characterCounterRemainingPlutoniumUpsell(
    int remaining,
    String productName,
    int premiumMaxLength,
  ) {
    return '$remaining символов осталось. Получите $productName, чтобы писать до $premiumMaxLength символов.';
  }

  @override
  String get chatMessageFailedToSend => 'Не удалось отправить сообщение';

  @override
  String get chatMessageFailedToSendTapForOptions =>
      'Не удалось отправить сообщение. Нажмите, чтобы выбрать действие.';

  @override
  String chatSendFailureDmRestricted(String settingsPath) {
    return 'Ваше сообщение не может быть доставлено. Обычно это происходит потому, что вы не состоите в одном сообществе с получателем или получатель принимает личные сообщения только от друзей. Возможно, вам также потребуется изменить собственные настройки конфиденциальности личных сообщений в разделе $settingsPath.';
  }

  @override
  String get chatSendFailureUnclaimedDm =>
      'Ваше сообщение не удалось доставить. Чтобы отправлять личные сообщения, нужно подтвердить аккаунт.';

  @override
  String get chatSendFailureUnclaimedGeneral =>
      'Ваше сообщение не удалось доставить. Чтобы отправлять сообщения, вам нужно подтвердить аккаунт.';

  @override
  String get chatSendFailureContentBlocked =>
      'Ваше сообщение не было доставлено, так как оно было помечено нашей системой безопасности. Если вы считаете, что это ошибка, обратитесь в службу поддержки.';

  @override
  String get chatSendFailureContentBlockedSelfHosted =>
      'Ваше сообщение не было доставлено, так как оно было помечено нашей системой безопасности. Если вы считаете, что это ошибка, обратитесь к администраторам этого экземпляра.';

  @override
  String get chatSendFailureNsfwEmojiSticker =>
      'Ваше сообщение не может быть доставлено, так как оно содержит неприемлемые эмодзи или стикеры, которые не разрешены в этом контексте.';

  @override
  String get chatClientSystemOnlyYouCanSee => 'Это сообщение видите только вы.';

  @override
  String get chatClientSystemDismiss => 'Закрыть';

  @override
  String get privacyDashboardCommunicationSection => 'Общение';

  @override
  String get privacyDashboardProfilePrivacySection =>
      'Конфиденциальность профиля';

  @override
  String get privacyDashboardFriendsAndDirectMessagesSection =>
      'Друзья и личные сообщения';

  @override
  String get privacyDashboardActivitySharingSection => 'Показ активности';

  @override
  String get privacyDashboardSensitiveContentSection => 'Деликатный контент';

  @override
  String get privacyDashboardDataExportSection => 'Экспорт данных';

  @override
  String get privacyDashboardDataDeletionSection => 'Удаление данных';

  @override
  String get privacyDashboardProfilePrivacyTitle =>
      'Кто может видеть ваш полный профиль';

  @override
  String get privacyDashboardProfilePrivacyAllCommunities =>
      'Друзья и все сообщества';

  @override
  String get privacyDashboardProfilePrivacyAllCommunitiesDesc =>
      'Ваш полный профиль виден друзьям и всем участникам ваших сообществ';

  @override
  String get privacyDashboardProfilePrivacySmallCommunities =>
      'Только друзья и небольшие сообщества';

  @override
  String get privacyDashboardProfilePrivacySmallCommunitiesDesc =>
      'Ваш полный профиль виден друзьям и участникам сообществ, в которых не более 200 человек';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnly => 'Только друзья';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnlyDesc =>
      'Ваш полный профиль виден только вашим друзьям';

  @override
  String get privacyDashboardFriendRequestsTitle =>
      'Запросы на добавление в друзья';

  @override
  String get privacyDashboardFriendRequestsEveryone => 'Все';

  @override
  String get privacyDashboardFriendRequestsFriendsOfFriends => 'Друзья друзей';

  @override
  String get privacyDashboardFriendRequestsCommunityMembers =>
      'Участники сообщества';

  @override
  String get privacyDashboardDirectMessagesTitle => 'Личные сообщения';

  @override
  String get privacyDashboardDirectMessagesMembers =>
      'Разрешить личные сообщения от участников сообщества';

  @override
  String get privacyDashboardDirectMessagesBots =>
      'Разрешить личные сообщения от ботов сообществ';

  @override
  String get privacyDashboardIncomingCallsTitle => 'Входящие звонки';

  @override
  String get privacyDashboardAllowedCallers => 'Разрешенные звонки';

  @override
  String get privacyDashboardIncomingCallNobodyDesc =>
      'Блокировать все входящие звонки';

  @override
  String get privacyDashboardIncomingCallFriendsOnlyDesc =>
      'Разрешить звонки только друзьям (рекомендуется)';

  @override
  String get privacyDashboardIncomingCallCustomDesc =>
      'Разрешить друзьям и выбранным дополнительным группам';

  @override
  String get privacyDashboardIncomingCallEveryoneDesc =>
      'Разрешить всем звонить вам, даже незнакомцам';

  @override
  String get privacyDashboardAdditionalGroups => 'Дополнительные группы';

  @override
  String get privacyDashboardRingBehavior => 'Поведение звонка';

  @override
  String get privacyDashboardSilentCalls => 'Тихие звонки от всех';

  @override
  String get privacyDashboardGroupDmTitle =>
      'Кто может добавлять вас в групповые чаты';

  @override
  String get privacyDashboardAllowedInvites => 'Разрешенные приглашения';

  @override
  String get privacyDashboardGroupDmNobodyDesc =>
      'Никто не сможет добавлять вас в групповые чаты без вашего разрешения';

  @override
  String get privacyDashboardGroupDmFriendsOnlyDesc =>
      'Разрешить друзьям добавлять вас без запроса (рекомендуется)';

  @override
  String get privacyDashboardGroupDmCustomDesc =>
      'Разрешить друзьям и дополнительным группам добавлять вас';

  @override
  String get privacyDashboardGroupDmEveryoneDesc =>
      'Разрешить всем добавлять вас в групповые чаты без подтверждения';

  @override
  String get privacyDashboardVoiceActivityTitle =>
      'Голосовая активность в сети';

  @override
  String get privacyDashboardShareVoiceActivity =>
      'Делиться голосовой активностью с друзьями';

  @override
  String get privacyDashboardVoiceActivityEnableTitle =>
      'Делиться голосовой активностью со всеми друзьями?';

  @override
  String get privacyDashboardVoiceActivityDisableTitle =>
      'Прекратить делиться голосовой активностью со всеми друзьями?';

  @override
  String get privacyDashboardVoiceActivityEnableDesc =>
      'Вы собираетесь начать делиться своей голосовой активностью со всеми друзьями, включая тех, кто появится в будущем. Им будет отправлено уведомление, и это можно будет изменить только через 24 часа.';

  @override
  String get privacyDashboardVoiceActivityDisableDesc =>
      'Вы собираетесь прекратить делиться своей голосовой активностью со всеми друзьями, включая тех, кто появится в будущем. Это отправит им всем уведомление, и изменить это снова можно будет только через 24 часа.';

  @override
  String get privacyDashboardVoiceActivityEnableConfirm =>
      'Да, поделиться со всеми друзьями';

  @override
  String get privacyDashboardVoiceActivityDisableConfirm =>
      'Да, прекратить делиться';

  @override
  String privacyDashboardVoiceActivityCooldown(String time) {
    return 'Будет доступно через $time';
  }

  @override
  String get privacyDashboardVoiceActivityUpdated =>
      'Настройки голосовой активности обновлены';

  @override
  String get privacyDashboardVoiceActivityUpdateFailed =>
      'Не удалось обновить настройки голосовой активности';

  @override
  String get privacyDashboardDataExportDesc =>
      'Создайте загружаемый архив данных своего аккаунта, включая сообщения и URL-адреса вложений. Большинству пользователей нужно всё, но вы можете сузить область экспорта ниже.';

  @override
  String get privacyDashboardExportMyData => 'Экспорт моих данных';

  @override
  String get privacyDashboardDataDeletionDesc =>
      'Навсегда удалить отправленные вами сообщения в личных чатах, групповых чатах и сообществах. Процесс выполняется в фоновом режиме, и вы получите личное сообщение по его завершении.';

  @override
  String get privacyDashboardDeleteMyMessages => 'Удалить мои сообщения';

  @override
  String get privacyDashboardDmConfirmAllowMembersTitle =>
      'Разрешить личные сообщения от участников сообщества?';

  @override
  String get privacyDashboardDmConfirmBlockMembersTitle =>
      'Блокировать личные сообщения от участников сообщества?';

  @override
  String get privacyDashboardDmConfirmAllowBotsTitle =>
      'Разрешить ботам отправлять вам личные сообщения?';

  @override
  String get privacyDashboardDmConfirmBlockBotsTitle =>
      'Запретить ботам отправлять вам личные сообщения?';

  @override
  String get privacyDashboardDmConfirmAllowMembersDesc =>
      'Вы также хотите разрешить личные сообщения от участников сообществ, в которых вы уже состоите?';

  @override
  String get privacyDashboardDmConfirmBlockMembersDesc =>
      'Вы также хотите заблокировать личные сообщения от участников сообществ, в которых вы уже состоите?';

  @override
  String get privacyDashboardDmConfirmAllowBotsDesc =>
      'Вы также хотите разрешить ботам из сообществ, в которых вы уже состоите, отправлять вам личные сообщения?';

  @override
  String get privacyDashboardDmConfirmBlockBotsDesc =>
      'Вы также хотите заблокировать ботов из ваших текущих сообществ?';

  @override
  String get privacyDashboardDmConfirmPerCommunityHint =>
      'Вы также можете изменить эту настройку для каждого сообщества, нажав и удерживая название сообщества и выбрав «Настройки конфиденциальности».';

  @override
  String get privacyDashboardDmConfirmAllowAll =>
      'Разрешить для всех сообществ';

  @override
  String get privacyDashboardDmConfirmBlockAll =>
      'Заблокировать во всех сообществах';

  @override
  String get privacyDashboardDmConfirmSkip => 'Пропустить';

  @override
  String get privacyDashboardDataRequestGoBack => 'Назад';

  @override
  String get privacyDashboardDataRequestExportTitle => 'Экспорт моих данных';

  @override
  String get privacyDashboardDataRequestDeleteTitle => 'Удалить мои сообщения';

  @override
  String get privacyDashboardDataRequestExportSuccess =>
      'Мы обработаем запрос как можно скорее. Вы получите электронное письмо, когда ваш архив будет готов.';

  @override
  String get privacyDashboardDataRequestDeleteSuccess =>
      'Мы обработаем это как можно скорее. Вы получите от нас личное сообщение, когда всё будет готово.';

  @override
  String get privacyDashboardDataRequestScopeTitle => 'Что включить';

  @override
  String get privacyDashboardDataRequestExportEverything => 'Всё';

  @override
  String get privacyDashboardDataRequestExportEverythingDesc =>
      'Экспортировать все отправленные вами сообщения, а также все настройки аккаунта, участие в сообществах и метаданные.';

  @override
  String get privacyDashboardDataRequestExportCustom => 'Выборочно';

  @override
  String get privacyDashboardDataRequestExportCustomDesc =>
      'Выберите типы бесед, сообщества и временной интервал для включения в архив.';

  @override
  String get privacyDashboardDataRequestDeleteSelected =>
      'Выберите, что включить';

  @override
  String get privacyDashboardDataRequestDeleteSelectedDesc =>
      'Выберите, какие типы бесед нужно удалить.';

  @override
  String get privacyDashboardDataRequestDeleteInaccessible =>
      'Только места, к которым у меня больше нет доступа';

  @override
  String get privacyDashboardDataRequestDeleteInaccessibleDesc =>
      'Удалить сообщения только из сообществ и групповых чатов, которые вы покинули или из которых вас удалили.';

  @override
  String get privacyDashboardDataRequestKindsTitle => 'Какие чаты';

  @override
  String get privacyDashboardDataRequestKindsBody =>
      'Выберите типы бесед, которые вы хотите включить.';

  @override
  String get privacyDashboardDataRequestKindDms => 'Открытые личные чаты';

  @override
  String get privacyDashboardDataRequestKindDmsClosed => 'Закрытые личные чаты';

  @override
  String get privacyDashboardDataRequestKindGroupDms => 'Групповые чаты';

  @override
  String get privacyDashboardDataRequestKindCommunities => 'Сообщества';

  @override
  String get privacyDashboardDataRequestCommunitiesTitle => 'Какие сообщества';

  @override
  String get privacyDashboardDataRequestGuildFilterMode => 'Фильтр сообществ';

  @override
  String get privacyDashboardDataRequestGuildFilterExclude =>
      'Включить все, кроме выбранных';

  @override
  String get privacyDashboardDataRequestGuildFilterInclude =>
      'Только выбранные';

  @override
  String get privacyDashboardDataRequestCommunitiesEmpty =>
      'Вы пока не состоите ни в одном сообществе.';

  @override
  String get privacyDashboardDataRequestWhenTitle => 'Период времени';

  @override
  String get privacyDashboardDataRequestDateMode => 'Период времени';

  @override
  String get privacyDashboardDataRequestAllTime => 'За всё время';

  @override
  String get privacyDashboardDataRequestCustomRange => 'Свой период';

  @override
  String get privacyDashboardDataRequestStartDate => 'Дата начала';

  @override
  String get privacyDashboardDataRequestEndDate => 'Дата окончания';

  @override
  String get privacyDashboardDataRequestDateHelper =>
      'Оставьте одно из полей пустым, чтобы не ограничивать диапазон с этой стороны.';

  @override
  String get privacyDashboardDataRequestNeedInclusion =>
      'Выберите хотя бы один тип бесед для включения.';

  @override
  String get privacyDashboardDataRequestDateRangeError =>
      'Дата начала должна быть раньше даты окончания.';

  @override
  String get privacyDashboardDataRequestConfirmTitle =>
      'Проверьте и подтвердите';

  @override
  String get privacyDashboardDataRequestExportConfirmEverything =>
      'Мы создадим архив для скачивания со всеми сообщениями, которые вы когда-либо отправляли, и отправим вам электронное письмо, когда он будет готов. Срок действия ссылки для скачивания в этом письме истекает через 7 дней.';

  @override
  String get privacyDashboardDataRequestExportConfirmCustom =>
      'Мы создадим архив для скачивания, соответствующий указанным ниже фильтрам, и отправим вам электронное письмо, когда он будет готов. Срок действия ссылки для скачивания в этом письме истекает через 7 дней.';

  @override
  String get privacyDashboardDataRequestDeleteConfirm =>
      'Безвозвратно удалить сообщения, соответствующие фильтрам ниже. Это действие нельзя отменить.';

  @override
  String get privacyDashboardDataRequestDeleteDanger =>
      'После начала процесс нельзя будет отменить. Мы отправим вам личное сообщение, когда он завершится.';

  @override
  String get privacyDashboardDataRequestRequestExport => 'Запросить экспорт';

  @override
  String get privacyDashboardDataRequestDeleteMessages => 'Удалить сообщения';

  @override
  String get privacyDashboardDataRequestSummaryScope => 'Область';

  @override
  String get privacyDashboardDataRequestSummaryConversations => 'Беседы';

  @override
  String get privacyDashboardDataRequestSummaryCommunities => 'Сообщества';

  @override
  String get privacyDashboardDataRequestSummaryTimeRange => 'Период времени';

  @override
  String get privacyDashboardDataRequestSummaryNone => 'Нет';

  @override
  String privacyDashboardDataRequestSummaryFrom(String start) {
    return 'С $start';
  }

  @override
  String privacyDashboardDataRequestSummaryUntil(String end) {
    return 'До $end';
  }

  @override
  String privacyDashboardDataRequestSummaryBetween(String start, String end) {
    return '$start – $end';
  }

  @override
  String privacyDashboardDataRequestSummaryGuildExclude(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сообществ',
      one: '$count сообщества',
    );
    return 'Все, кроме $_temp0';
  }

  @override
  String privacyDashboardDataRequestSummaryGuildInclude(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сообщества',
      many: '$count сообществ',
      few: '$count сообщества',
      one: '$count сообщество',
    );
    return 'Только $_temp0';
  }

  @override
  String get privacyDashboardDataRequestSummaryDmsOpen =>
      'Открытые личные чаты';

  @override
  String get privacyDashboardDataRequestSummaryDmsClosed =>
      'Закрытые личные чаты';

  @override
  String get privacyDashboardDataRequestSummaryDmsBoth =>
      'Личные сообщения (открытые и закрытые)';

  @override
  String get privacyDashboardDataRequestSummaryGroupDms => 'Групповые чаты';

  @override
  String get privacyDashboardDataRequestSummaryCommunitiesIncluded =>
      'Сообщества';

  @override
  String privacyDashboardDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours часа',
      many: '$hours часов',
      few: '$hours часа',
      one: '$hours час',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes минуты',
      many: '$minutes минут',
      few: '$minutes минуты',
      one: '$minutes минута',
    );
    return '$_temp0 и $_temp1';
  }

  @override
  String privacyDashboardDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours часа',
      many: '$hours часов',
      few: '$hours часа',
      one: '$hours час',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes минуты',
      many: '$minutes минут',
      few: '$minutes минуты',
      one: '$minutes минута',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds секунд',
      many: '$seconds секунд',
      few: '$seconds секунды',
      one: '$seconds секунда',
    );
    return '$_temp0';
  }

  @override
  String get privacyDashboardLoadFailed =>
      'Не удалось загрузить настройки конфиденциальности';

  @override
  String get privacyDashboardRetry => 'Повторить';

  @override
  String get privacyDashboardSensitiveContentSaveFailed =>
      'Не удалось сохранить настройки конфиденциального контента.';

  @override
  String get privacyDashboardDataRequestFailed =>
      'Не удалось выполнить запрос.';

  @override
  String get chatMessageDeleteFailed => 'Не удалось удалить сообщение';

  @override
  String get chatMessageAddReaction => 'Добавить реакцию';

  @override
  String get chatMessageOtherReaction => 'Другая реакция…';

  @override
  String get doubleTapReactionHint => 'Дважды нажмите на сообщение, чтобы';

  @override
  String get doubleTapEditHint =>
      'Дважды нажмите на свое сообщение, чтобы изменить его';

  @override
  String get doubleTapReactionEdit => 'Изменить';

  @override
  String get doubleTapReactionEditTitle => 'Изменить по умолчанию';

  @override
  String get doubleTapReactionEditSubtitle =>
      'Выберите эмодзи для двойного касания';

  @override
  String get messagesMediaGesturesSectionTitle => 'Жесты';

  @override
  String get messagesMediaGesturesSectionDescription =>
      'Настройте двойное нажатие и смахивание по сообщениям.';

  @override
  String get messagesMediaGesturesReactionLabel => 'Эмодзи реакции';

  @override
  String get messagesMediaGesturesReactionDescription =>
      'Используется, когда двойное нажатие добавляет реакцию.';

  @override
  String get messagesMediaGesturesDoubleTapActionLabel =>
      'Действие при двойном нажатии';

  @override
  String get messagesMediaGesturesDoubleTapActionReactName =>
      'Добавить реакцию';

  @override
  String get messagesMediaGesturesDoubleTapActionReactDescription =>
      'Добавляет ваш эмодзи для двойного нажатия в качестве реакции.';

  @override
  String get messagesMediaGesturesDoubleTapActionEditName =>
      'Изменить сообщение';

  @override
  String get messagesMediaGesturesDoubleTapActionEditDescription =>
      'Открывает редактор для ваших сообщений. С другими сообщениями ничего не происходит.';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneName => 'Ничего';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneDescription =>
      'Двойное нажатие отключено.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftLabel =>
      'Смахивание справа налево';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyName =>
      'Ответ смахиванием';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyDescription =>
      'Смахните сообщение, чтобы ответить, или удерживайте свое сообщение, чтобы изменить его.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsName =>
      'Показать сведения о канале';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsDescription =>
      'Смахните сообщение или нажмите на заголовок канала, чтобы открыть сведения о канале на боковой панели.';

  @override
  String get chatMessageEdit => 'Изменить сообщение';

  @override
  String get chatMessageReply => 'Ответить';

  @override
  String get notificationReplyPlaceholder => 'Сообщение';

  @override
  String get notificationReplyFailed => 'Не удалось отправить ответ';

  @override
  String get notificationMarkReadFailed =>
      'Не удалось отметить как прочитанное';

  @override
  String get notificationChannelMessages => 'Сообщения';

  @override
  String get notificationChannelDirectMessages => 'Личные сообщения';

  @override
  String get notificationChannelForumPosts => 'Новые публикации на форуме';

  @override
  String get notificationChannelMessagesSilent => 'Сообщения без звука';

  @override
  String get notificationChannelDirectMessagesSilent =>
      'Личные сообщения без звука';

  @override
  String get notificationChannelDescription => 'Сообщения и оповещения';

  @override
  String get notificationNewMessageFallback => 'Новое сообщение';

  @override
  String get notificationLocalUserName => 'Я';

  @override
  String get notificationGroupDmTitle => 'Групповой чат';

  @override
  String get notificationUnknownSender => 'Неизвестно';

  @override
  String notificationAttachmentPreview(String filename) {
    return 'Вложение: $filename';
  }

  @override
  String notificationStickerPreview(String name) {
    return 'Стикер: $name';
  }

  @override
  String get notificationOpenAction => 'Открыть';

  @override
  String get chatMessageForward => 'Переслать';

  @override
  String get forwardMessageTitle => 'Переслать сообщение';

  @override
  String get forwardSearchHint => 'Поиск каналов или ЛС';

  @override
  String get forwardDirectMessagesSection => 'Личные сообщения';

  @override
  String get forwardCommentHint => 'Добавить комментарий (необязательно)';

  @override
  String forwardSendButton(int count, int limit) {
    return 'Отправить ($count/$limit)';
  }

  @override
  String get forwardEmptyState => 'Каналы не найдены';

  @override
  String get forwardSuccessToast => 'Сообщение переслано';

  @override
  String get forwardCommentSlowmodeDisabled =>
      'Комментарии недоступны, так как в выбранном канале включен медленный режим.';

  @override
  String get forwardSendSlowmodeBlocked =>
      'Ожидание окончания медленного режима в одном или нескольких выбранных каналах.';

  @override
  String get slowmodeRateLimitedTitle => 'Медленный режим активен';

  @override
  String slowmodeRateLimitedMessage(String duration) {
    return 'Медленный режим включен — подождите $duration, прежде чем отправить следующее сообщение.';
  }

  @override
  String get chatAttachmentDropSlowmodeDisabled =>
      'Прямая загрузка отключена во время медленного режима.';

  @override
  String get shareMediaTitle => 'Поделиться';

  @override
  String get shareMediaMessageHint => 'Добавьте сообщение (необязательно)…';

  @override
  String get shareMediaSendButton => 'Отправить';

  @override
  String get shareMediaSuccessToast => 'Медиа отправлено';

  @override
  String shareMediaPartialSuccessToast(int count) {
    return 'Отправлено в $count чатов';
  }

  @override
  String get shareMediaFailedToast => 'Не удалось поделиться медиафайлом';

  @override
  String get forwardDestinationNoSendPermission =>
      'Вы не можете отправлять сообщения здесь';

  @override
  String get forwardDestinationNoEmbedPermission =>
      'Вы не можете вставлять ссылки здесь';

  @override
  String get forwardDestinationNoAttachPermission =>
      'Вы не можете прикреплять файлы здесь';

  @override
  String get forwardDestinationGuildSendDisabled =>
      'Отправка сообщений в этом сообществе отключена';

  @override
  String get forwardDestinationTimedOut =>
      'Вы временно отключены в этом сообществе';

  @override
  String forwardDestinationSlowmodeCoolingDown(String remaining) {
    return 'Медленный режим — подождите $remaining';
  }

  @override
  String get chatMessageCopyText => 'Скопировать сообщение';

  @override
  String get chatMessageCopyEmbedText => 'Скопировать текст вложения';

  @override
  String get chatMessageTranslate => 'Перевести';

  @override
  String chatMessageTranslatedFrom(String language) {
    return 'Переведено с $language';
  }

  @override
  String get chatMessageSeeOriginal => 'Посмотреть оригинал';

  @override
  String get chatMessageSeeTranslation => 'Посмотреть перевод';

  @override
  String get chatMessageTranslating => 'Перевод…';

  @override
  String get chatMessageTranslateFailed =>
      'Не удалось перевести это сообщение.';

  @override
  String get chatMessageTranslateUnavailable =>
      'Перевод недоступен на этом устройстве.';

  @override
  String get chatMessageSpeak => 'Озвучить сообщение';

  @override
  String get chatMessageStopSpeaking => 'Остановить озвучивание';

  @override
  String get chatMessagePin => 'Закрепить сообщение';

  @override
  String get chatMessageUnpin => 'Открепить сообщение';

  @override
  String get chatMessageUnpinIt => 'Открепить';

  @override
  String get chatMessageBookmark => 'Добавить в закладки';

  @override
  String get chatMessageRemoveBookmark => 'Удалить из закладок';

  @override
  String get chatMessageMarkAsUnread => 'Отметить как непрочитанное';

  @override
  String get chatMessageCopyMessageLink => 'Скопировать ссылку на сообщение';

  @override
  String get chatMessageOpenLink => 'Открыть ссылку';

  @override
  String get chatMessageCopyLink => 'Скопировать ссылку';

  @override
  String get chatMessageCopyMessageId => 'Скопировать ID сообщения';

  @override
  String get chatMessageViewReactions => 'Посмотреть реакции';

  @override
  String get chatMessageRemoveAllReactions => 'Удалить все реакции';

  @override
  String get chatMessageDebug => 'Отладка сообщения';

  @override
  String get messageAlertNote => 'Примечание';

  @override
  String get messageAlertTip => 'Подсказка';

  @override
  String get messageAlertImportant => 'Важно';

  @override
  String get messageAlertWarning => 'Внимание';

  @override
  String get messageAlertCaution => 'Внимание';

  @override
  String get chatMessageDebugSheetTitle => 'Отладка сообщения';

  @override
  String get chatMessageDebugCopyJson => 'Копировать JSON';

  @override
  String get chatMessageDebugJsonCopiedToast =>
      'JSON сообщения скопирован в буфер обмена';

  @override
  String get chatReactionsSheetTitle => 'Реакции';

  @override
  String get chatReactionsSheetEmpty => 'Пока никто не отреагировал на это.';

  @override
  String get chatReactionAddFailed => 'Не удалось добавить реакцию';

  @override
  String get chatReactionRemoveFailed => 'Не удалось удалить реакцию';

  @override
  String get chatMessageReport => 'Пожаловаться на сообщение';

  @override
  String get reportFlowTitleMessage => 'Пожаловаться на сообщение';

  @override
  String get reportFlowTitleUserProfile => 'Пожаловаться на профиль';

  @override
  String get reportFlowTitleCommunity => 'Пожаловаться на сообщество';

  @override
  String get reportFlowSummaryTitle => 'Проверьте жалобу';

  @override
  String get reportFlowSummarySubtitle =>
      'Убедитесь, что всё выглядит правильно перед отправкой.';

  @override
  String reportFlowDisclaimer(String guidelines) {
    return 'Жалуйтесь только на то, что, по вашему искреннему убеждению, нарушает правила. Злоупотребление жалобами противоречит нашим $guidelines.';
  }

  @override
  String get reportFlowCommunityGuidelinesLink => 'правила сообщества';

  @override
  String get reportFlowDisclaimerNoLink =>
      'Жалуйтесь только на то, что, по вашему искреннему убеждению, нарушает правила, и, пожалуйста, не отправляйте одну и ту же жалобу дважды.';

  @override
  String get reportFlowReceived => 'OpenPak Community получил вашу жалобу.';

  @override
  String get reportFlowMessagePrivacy =>
      'В личном сообщении передаётся только выбранное сообщение и его вложения. В канале сообщества в жалобу могут также включаться соседние сообщения.';

  @override
  String get reportFlowSelectedMessage => 'Сообщение, на которое вы жалуетесь';

  @override
  String get reportFlowSelectedPerson => 'Человек, на которого вы жалуетесь';

  @override
  String get reportFlowSelectedCommunity =>
      'Сообщество, на которое вы жалуетесь';

  @override
  String get reportFlowReportCategory => 'Ваши ответы';

  @override
  String get reportFlowSubmit => 'Отправить жалобу';

  @override
  String get reportFlowBack => 'Назад';

  @override
  String get reportFlowNext => 'Далее';

  @override
  String get reportFlowDone => 'Готово';

  @override
  String get reportFlowThankYouTitle => 'Жалоба отправлена';

  @override
  String get reportFlowThankYouNoReportTitle => 'Спасибо, что сообщили об этом';

  @override
  String reportFlowThankYouBody(String productName) {
    return 'Команда безопасности $productName рассмотрит вашу жалобу. Мы не раскроем, что она поступила от вас.';
  }

  @override
  String get reportFlowThankYouBodySelfHosted =>
      'Администраторы этого экземпляра рассмотрят вашу жалобу. Мы не раскроем, что она поступила от вас.';

  @override
  String get reportFlowThankYouNoReportBody =>
      'Спасибо, что сообщили нам. Само по себе это не нарушает наших правил, поэтому мы не отправили жалобу. Если это направлено на кого-то или содержит оскорбления, пожалуйтесь снова и выберите «Оскорбительный или вредоносный контент».';

  @override
  String get reportFlowThankYouNoReportBodyShort =>
      'Спасибо, что сообщили нам. Само по себе это не нарушает наших правил, поэтому мы не отправили жалобу.';

  @override
  String get reportFlowMoreYouCanDo => 'Ваши варианты';

  @override
  String reportFlowBlockName(String name) {
    return 'Заблокировать $name';
  }

  @override
  String get reportFlowBlockDescription =>
      'Скрывает сообщения пользователя и запрещает писать вам в личные сообщения';

  @override
  String get reportFlowBlockButton => 'Заблокировать';

  @override
  String get reportFlowBlockedButton => 'Заблокировано';

  @override
  String get reportFlowUrgentBanner =>
      'Если кто-то находится в непосредственной опасности, сначала свяжитесь с местными экстренными службами.';

  @override
  String get reportFlowLoadFailed => 'Не удалось загрузить форму жалобы.';

  @override
  String get reportFlowTryAgain => 'Повторить';

  @override
  String get reportFlowOutdated =>
      'Форма жалобы изменилась. Пожалуйста, начните заново.';

  @override
  String get reportFlowAlreadyReported =>
      'Вы уже пожаловались на это сообщение.';

  @override
  String get reportFlowAlreadyReportedProfile =>
      'Вы уже пожаловались на этот профиль сегодня.';

  @override
  String get reportFlowAlreadyReportedCommunity =>
      'Вы уже пожаловались на это сообщество.';

  @override
  String get reportFlowRateLimited =>
      'Вы отправляете жалобы слишком часто. Попробуйте позже.';

  @override
  String get reportFlowSubmitFailed =>
      'Ваша жалоба не была отправлена. Повторите попытку.';

  @override
  String get reportFlowAccountSetupRequired =>
      'Чтобы отправлять жалобы, подтвердите аккаунт и адрес электронной почты.';

  @override
  String get chatMessageSuppressEmbeds => 'Скрыть предпросмотр';

  @override
  String get chatMessageUnsuppressEmbeds => 'Показать предпросмотр';

  @override
  String get chatMessageDelete => 'Удалить сообщение';

  @override
  String get chatMessageDeleteConfirmTitle => 'Удалить сообщение';

  @override
  String get chatMessageDeleteConfirmDescription =>
      'Вы уверены, что хотите удалить это сообщение?';

  @override
  String get chatMessageDeleteAttachment => 'Удалить вложение';

  @override
  String get chatMessageDeleteAttachmentConfirmDescription =>
      'Вы уверены, что хотите удалить это вложение?';

  @override
  String get chatMessageEditAttachmentAltText =>
      'Изменить альтернативный текст';

  @override
  String get chatMessageMore => 'Ещё';

  @override
  String get chatEditingMessage => 'Редактирование сообщения';

  @override
  String get chatReplyOriginalDeleted => 'Исходное сообщение удалено';

  @override
  String get chatReplyOriginalFailedToLoad =>
      'Не удалось загрузить исходное сообщение';

  @override
  String get chatReplyAttachedMedia => 'Сообщение содержит вложения';

  @override
  String chatBlockedMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count заблокированных сообщений',
      one: '1 заблокированное сообщение',
    );
    return '$_temp0';
  }

  @override
  String chatSpammerMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count потенциальных сообщений от спамеров',
      one: '1 потенциальное сообщение от спамера',
    );
    return '$_temp0';
  }

  @override
  String get chatReplyHiddenBlockedAuthor =>
      'Ответ скрыт, так как автор исходного сообщения заблокирован.';

  @override
  String get chatReplyHiddenSpammerAuthor =>
      'Ответ скрыт, так как автор исходного сообщения помечен как спамер.';

  @override
  String get devMarkAsSpamLocally => 'Пометить как спам (только у меня)';

  @override
  String get devIgnoreSpamFlag => 'Игнорировать пометку спама';

  @override
  String get chatMessagesLoadError => 'Не удалось загрузить сообщения.';

  @override
  String get dmEmptyStateTitle => 'Сообщений пока нет';

  @override
  String get dmEmptyStateBody => 'Отправьте сообщение, чтобы начать беседу.';

  @override
  String get chatMessagesFailedToLoad => 'Не удалось загрузить сообщения';

  @override
  String get chatReplyMentionOverrideTitle => 'Изменить настройки упоминаний?';

  @override
  String chatReplyMentionPrefersMentionBody(String authorNickname) {
    return '$authorNickname предпочитает получать упоминания в ответах. Отправить без упоминания?';
  }

  @override
  String chatReplyMentionPrefersNoMentionBody(String authorNickname) {
    return '$authorNickname предпочитает ответы без упоминания. Отправить с упоминанием?';
  }

  @override
  String get chatReplyMentionIgnorePreference => 'Игнорировать настройку';

  @override
  String get chatReplyMentionDisableTooltip =>
      'Нажмите, чтобы отключить упоминание пользователя, которому вы отвечаете.';

  @override
  String get chatReplyMentionEnableTooltip =>
      'Нажмите, чтобы включить упоминание пользователя, которому вы отвечаете.';

  @override
  String chatReplyMentionWantsMentionTooltip(String authorNickname) {
    return '$authorNickname хочет получать @упоминания в ответах.';
  }

  @override
  String chatReplyMentionWantsNoMentionTooltip(String authorNickname) {
    return '$authorNickname не хочет получать @упоминания в ответах.';
  }

  @override
  String chatReplyMentionLikesMentionTooltip(String authorNickname) {
    return '$authorNickname предпочитает @упоминания в ответах, но не против, если вы их отключите.';
  }

  @override
  String chatReplyMentionLikesNoMentionTooltip(String authorNickname) {
    return '$authorNickname предпочитает ответы без @упоминания, но не против, если вы его включите.';
  }

  @override
  String get chatReplyMentionConfirmTurnOffTooltip =>
      'Перед отключением потребуется подтверждение.';

  @override
  String get chatReplyMentionConfirmTurnOnTooltip =>
      'Перед включением потребуется подтверждение.';

  @override
  String get chatReplyMentionAccessibilityLabel =>
      'Упомянуть отвечающего пользователя';

  @override
  String get chatReplyMentionOn => 'ВКЛ';

  @override
  String get chatReplyMentionOff => 'ВЫКЛ';

  @override
  String chatReplyingTo(String authorName) {
    return 'Ответ пользователю $authorName';
  }

  @override
  String chatForwardedFrom(String source) {
    return 'Переслано из $source';
  }

  @override
  String get chatForwardedLabel => 'Переслано';

  @override
  String get chatForwardedFromLabel => 'Переслано из';

  @override
  String get chatReplyCancel => 'Отменить ответ';

  @override
  String get chatEditMessageHint => 'Изменить сообщение';

  @override
  String get chatEditNoChanges => 'Нет изменений для сохранения';

  @override
  String get chatEditFailed => 'Не удалось обновить сообщение';

  @override
  String get chatEditFailedEditAgain => 'Изменить снова';

  @override
  String get chatChannelNotReady =>
      'Этот канал еще не готов. Попробуйте через мгновение.';

  @override
  String get chatMessageEdited => '(изменено)';

  @override
  String get chatMessageSilent => 'Это было @silent сообщение.';

  @override
  String chatMessageTimestampToday(String time) {
    return 'Сегодня в $time';
  }

  @override
  String chatMessageTimestampYesterday(String time) {
    return 'Вчера в $time';
  }

  @override
  String get mediaViewerImagePreview => 'Предпросмотр изображения';

  @override
  String get mediaViewerClose => 'Закрыть просмотр медиа';

  @override
  String get mediaViewerOpenInBrowser => 'Открыть в браузере';

  @override
  String get mediaViewerOptions => 'Параметры медиа';

  @override
  String get mediaViewerCopyLink => 'Скопировать ссылку';

  @override
  String get mediaViewerForward => 'Переслать';

  @override
  String get mediaViewerZoomIn => 'Увеличить';

  @override
  String get mediaViewerZoomOut => 'Уменьшить';

  @override
  String get mediaViewerPreviousAttachment => 'Предыдущее вложение';

  @override
  String get mediaViewerNextAttachment => 'Следующее вложение';

  @override
  String mediaViewerAttachmentIndex(int current, int total) {
    return '$current/$total';
  }

  @override
  String mediaViewerAttachmentThumbnail(int index) {
    return 'Вложение $index';
  }

  @override
  String get mediaViewerDismissBackdrop => 'Закрыть';

  @override
  String get videoPlayerPlay => 'Воспроизвести';

  @override
  String get videoPlayerPause => 'Пауза';

  @override
  String get videoPlayerVolume => 'Громкость';

  @override
  String videoPlayerPlaybackSpeed(String speed) {
    return 'Скорость воспроизведения ${speed}x';
  }

  @override
  String get videoPlayerFullScreen => 'Полноэкранный режим';

  @override
  String get chatAttachmentVideoToggleControls =>
      'Показать/скрыть элементы управления видео';

  @override
  String get chatAttachmentVideoMute => 'Отключить звук видео';

  @override
  String get chatAttachmentVideoUnmute => 'Включить звук видео';

  @override
  String get chatAttachmentVideoPlay => 'Воспроизвести видео';

  @override
  String get chatAttachmentVideoPause => 'Приостановить видео';

  @override
  String get chatAttachmentVideoProgress => 'Прогресс видео';

  @override
  String get chatVideoPlaybackFailed => 'Не удалось воспроизвести это видео.';

  @override
  String get chatImageCouldNotLoad => 'Не удалось загрузить это изображение.';

  @override
  String get composerAutocompleteRoleMentionDescription =>
      'Уведомить пользователей с этой ролью, у которых есть разрешение на просмотр этого канала.';

  @override
  String get composerAutocompleteSuggestions => 'Предложения';

  @override
  String get composerAutocompleteCommandsHeading => 'Команды';

  @override
  String get composerAutocompleteChoicesHeading => 'Варианты';

  @override
  String get composerAutocompleteOptionalArgumentsHeading =>
      'Необязательные аргументы';

  @override
  String get composerAutocompleteMediaHeading => 'Медиа';

  @override
  String get composerAutocompleteStickersHeading => 'Стикеры';

  @override
  String get composerAutocompleteEmojisHeading => 'Эмодзи';

  @override
  String get composerAutocompleteGifsHeading => 'GIF-файлы';

  @override
  String get composerAutocompleteNoGifs => 'GIF не найдены';

  @override
  String get composerCommandShrugDescription =>
      'Добавляет ¯\\_(ツ)_/¯ к вашему сообщению.';

  @override
  String get composerCommandTableflipDescription =>
      'Добавляет (╯°□°)╯︵ ┻━┻ к вашему сообщению.';

  @override
  String get composerCommandUnflipDescription =>
      'Добавляет ┬─┬ ノ( ゜-゜ノ) к вашему сообщению.';

  @override
  String get composerCommandMeDescription =>
      'Отправить сообщение-действие (выделяется курсивом).';

  @override
  String get composerCommandSpoilerDescription =>
      'Отправить сообщение со спойлером (скрывает текст под спойлером).';

  @override
  String get composerCommandTtsDescription =>
      'Отправить сообщение с преобразованием текста в речь.';

  @override
  String get composerCommandNickDescription =>
      'Изменить свой никнейм в этом сообществе.';

  @override
  String get composerCommandKickDescription =>
      'Исключить участника из сообщества.';

  @override
  String get composerCommandBanDescription =>
      'Забанить участника в этом сообществе.';

  @override
  String get composerCommandMsgDescription =>
      'Отправить личное сообщение пользователю.';

  @override
  String get composerCommandSavedDescription =>
      'Отправить сохраненный медиафайл.';

  @override
  String get composerCommandStickerDescription => 'Отправить стикер.';

  @override
  String get composerCommandGifDescription => 'Найти и отправить GIF.';

  @override
  String get composerCommandMemberOption =>
      'Участник, к которому применить действие.';

  @override
  String get composerCommandReasonOption => 'Причина (необязательно).';

  @override
  String get composerCommandMessageOption => 'Сообщение для отправки.';

  @override
  String get composerCommandQueryOption => 'Что искать.';

  @override
  String get composerCommandNicknameOption =>
      'Новый никнейм. Оставьте поле пустым, чтобы сбросить его.';

  @override
  String get composerCommandDeleteMessagesOption =>
      'Какую часть недавней истории сообщений участника удалить.';

  @override
  String get composerCommandDeleteMessagesNone => 'Не удалять';

  @override
  String composerCommandDeleteMessagesDays(int count) {
    return 'Предыдущие $count дней';
  }

  @override
  String get composerCommandDeleteMessagesOneDay => 'За последние 24 часа';

  @override
  String get composerCommandOptionRequired =>
      'Этот параметр обязателен. Укажите значение.';

  @override
  String get composerCommandClear => 'Очистить команду';

  @override
  String composerCommandNicknameChanged(
    String previousNickname,
    String newNickname,
  ) {
    return 'Вы изменили свой никнейм в этом сообществе с **$previousNickname** на **$newNickname**.';
  }

  @override
  String get composerCommandUnknownUser => 'Неизвестный пользователь';

  @override
  String composerCommandMsgFailed(String username) {
    return 'Не удалось отправить сообщение **$username**. Возможно, у него отключены личные сообщения или вы заблокированы.';
  }

  @override
  String composerCommandOptionalMore(int count) {
    return '+$count ещё';
  }

  @override
  String get addGuildModalTitle => 'Добавить сообщество';

  @override
  String get addGuildModalLandingDescription =>
      'Создайте новое сообщество или присоединитесь к существующему.';

  @override
  String get addGuildCreateCommunity => 'Создать сообщество';

  @override
  String get addGuildJoinCommunity => 'Присоединиться к сообществу';

  @override
  String get addGuildImportDiscordTemplate => 'Импортировать шаблон Discord';

  @override
  String get addGuildJoinTitle => 'Присоединиться к сообществу';

  @override
  String get addGuildJoinDescription =>
      'Введите ссылку-приглашение, чтобы присоединиться к сообществу.';

  @override
  String get addGuildInviteLinkLabel => 'Ссылка-приглашение';

  @override
  String get addGuildJoinSubmit => 'Присоединиться к сообществу';

  @override
  String get addGuildInviteInvalid =>
      'Это приглашение недействительно или срок его действия истек.';

  @override
  String get addGuildCreateTitle => 'Создать сообщество';

  @override
  String get addGuildCreateDescription =>
      'Создайте сообщество для общения с друзьями.';

  @override
  String get addGuildCreateNameLabel => 'Название сообщества';

  @override
  String get addGuildCreateSubmit => 'Создать сообщество';

  @override
  String get addGuildCreateFailed =>
      'Не удалось создать сообщество. Попробуйте ещё раз.';

  @override
  String get addGuildCreateClaimTitle => 'Подтвердите аккаунт';

  @override
  String get addGuildCreateClaimDescription =>
      'Чтобы создать сообщество, нужно сначала подтвердить аккаунт.';

  @override
  String get addGuildCreateVerifyTitle => 'Подтвердите почту';

  @override
  String get addGuildCreateVerifyDescription =>
      'Чтобы создать сообщество, подтвердите адрес электронной почты.';

  @override
  String get addGuildCreateAnimatedIconUnsupported =>
      'При создании нового сообщества нельзя использовать анимированные значки. Используйте статичное изображение.';

  @override
  String get addGuildCreateGuidelinesBefore =>
      'Создавая сообщество, вы соглашаетесь соблюдать и поддерживать ';

  @override
  String addGuildCreateGuidelinesLink(String productName) {
    return 'Правила сообщества $productName';
  }

  @override
  String get addGuildCreateSingleCommunityBlocked =>
      'На этом сервере может быть только одно сообщество, поэтому дополнительные сообщества создать нельзя.';

  @override
  String get addGuildCreateChangeIcon => 'Изменить значок';

  @override
  String get addGuildCreateIconLabel => 'Значок сообщества';

  @override
  String get addGuildCreateIconHint =>
      'PNG, JPEG, WebP, AVIF, HEIC, HEIF, JXL, SVG. Макс. 10 МБ. Рекомендуется: 512×512 пикс.';

  @override
  String get addGuildImportDescription =>
      'Вставьте URL-адрес шаблона Discord, чтобы импортировать его структуру в новое сообщество.';

  @override
  String get addGuildImportUrlLabel => 'URL шаблона';

  @override
  String get addGuildImportUrlInvalid =>
      'Введите действительный URL-адрес или код шаблона Discord.';

  @override
  String get addGuildImportFetchFailed =>
      'Не удалось получить шаблон сообщества. Шаблон может не существовать или внешний сервис недоступен.';

  @override
  String get addGuildImportInvalidResponse =>
      'Это не похоже на допустимый ответ шаблона.';

  @override
  String get addGuildImportTemplateLabel => 'Шаблон';

  @override
  String addGuildImportTemplateStats(
    int textChannelCount,
    int voiceChannelCount,
    int categoryCount,
    int roleCount,
  ) {
    return '$textChannelCount текстовых, $voiceChannelCount голосовых, $categoryCount категорий, $roleCount ролей';
  }

  @override
  String get addGuildImportRemoveIcon => 'Удалить значок';

  @override
  String get addGuildImportTemplateInvalid =>
      'Данные шаблона сообщества недействительны или повреждены.';

  @override
  String get chatMessageRemoveAllReactionsConfirmTitle => 'Удалить все реакции';

  @override
  String get chatMessageRemoveAllReactionsConfirmDescription =>
      'Вы уверены, что хотите удалить все реакции из этого сообщения?';

  @override
  String get chatMessagePinConfirm => 'Закрепить';

  @override
  String get chatMessagePinConfirmDescription =>
      'Закрепить это сообщение в канале, чтобы его видели все.';

  @override
  String get chatMessageUnpinConfirmTitle => 'Открепить сообщение';

  @override
  String get chatMessageUnpinConfirmDescription =>
      'Отправить это закрепление в прошлое?';

  @override
  String systemPinMessage(
    String username,
    String messageLink,
    String allPinsLink,
  ) {
    return '$username закрепил $messageLink в этом канале. См. $allPinsLink.';
  }

  @override
  String get systemPinMessageMessageLink => 'сообщение';

  @override
  String get systemPinMessageAllPinsLink => 'все закрепленные сообщения';

  @override
  String get channelPinsEmptyTitle => 'Нет закрепленных сообщений';

  @override
  String get channelPinsEmptyDescription =>
      'Закрепленные сообщения отображаются здесь.';

  @override
  String get channelDetailsFallbackTitle => 'Подробности';

  @override
  String channelDetailsGroupDmSubtitle(int count) {
    return 'Групповой чат · $count участника';
  }

  @override
  String channelDetailsCloseDmDescription(String name) {
    return 'Закрыть беседу с $name?';
  }

  @override
  String channelDetailsLeaveGroupDescription(String name) {
    return 'Уйти из $name?';
  }

  @override
  String get channelDetailsChannelSettingsTitle => 'Настройки канала';

  @override
  String get channelDetailsGroupSettingsTitle => 'Настройки группы';

  @override
  String get channelDetailsDmSettingsTitle => 'Настройки личных сообщений';

  @override
  String get channelDetailsInvitePeople => 'Пригласить участников';

  @override
  String get channelDetailsCopyLink => 'Скопировать ссылку';

  @override
  String get channelMenuCopyChannelLink => 'Скопировать ссылку на канал';

  @override
  String get channelMenuCopyRedirectLink =>
      'Копировать ссылку для переадресации';

  @override
  String get channelDetailsAddFriendsToGroup => 'Добавить друзей в группу';

  @override
  String get channelDetailsGroupInvites => 'Приглашения в группу';

  @override
  String get channelDetailsEditChannel => 'Изменить канал';

  @override
  String get channelDetailsDeleteChannel => 'Удалить канал';

  @override
  String get channelSettingsEditCategory => 'Изменить категорию';

  @override
  String get channelSettingsTabOverview => 'Обзор';

  @override
  String get channelSettingsTabPermissions => 'Разрешения';

  @override
  String get channelSettingsTabInvites => 'Приглашения';

  @override
  String get channelSettingsTabWebhooks => 'Вебхуки';

  @override
  String get channelSettingsDeleteChannel => 'Удалить канал';

  @override
  String channelSettingsDeleteChannelConfirm(String channelName) {
    return 'Вы уверены, что хотите удалить $channelName? Это действие нельзя будет отменить.';
  }

  @override
  String channelSettingsDeleteCategoryConfirm(String categoryName) {
    return 'Вы уверены, что хотите удалить $categoryName? Это действие нельзя будет отменить.';
  }

  @override
  String get channelSettingsDeleteCategory => 'Удалить категорию';

  @override
  String get channelSettingsChannelUpdated => 'Канал обновлен';

  @override
  String get channelSettingsChannelName => 'Название канала';

  @override
  String get channelSettingsCategoryName => 'Название категории';

  @override
  String get channelSettingsMyCategory => 'Моя категория';

  @override
  String get categoryExpandCategory => 'Развернуть категорию';

  @override
  String get categoryCollapseCategory => 'Свернуть категорию';

  @override
  String get categoryExpandAllCategories => 'Развернуть все категории';

  @override
  String get categoryCollapseAllCategories => 'Свернуть все категории';

  @override
  String get categoryMuteCategory => 'Отключить уведомления категории';

  @override
  String get categoryUnmuteCategory => 'Включить уведомления категории';

  @override
  String get categoryCopyCategoryId => 'Скопировать ID категории';

  @override
  String get categoryIdCopied => 'ID категории скопирован';

  @override
  String get channelSettingsChannelNamePlaceholder => 'Общие';

  @override
  String get channelSettingsUrl => 'URL';

  @override
  String get channelSettingsUrlPlaceholder => 'https://example.com';

  @override
  String get channelSettingsTopic => 'Тема';

  @override
  String get channelSettingsTopicPlaceholder =>
      'Добавьте тему для этого канала';

  @override
  String get channelSettingsInsertEmoji => 'Вставить эмодзи';

  @override
  String get channelSettingsTopicTooLongTitle => 'Тема канала слишком длинная.';

  @override
  String get channelSettingsTopicTooLongMessage =>
      'Сократите тему и попробуйте снова.';

  @override
  String get channelSettingsSlowmode => 'Медленный режим';

  @override
  String channelSettingsSlowmodeDescription(
    String bypassSlowmodePermissionLabel,
  ) {
    return 'Интервал между сообщениями. Пользователь с правами \"$bypassSlowmodePermissionLabel\" может его обойти.';
  }

  @override
  String get channelSettingsSlowmodeOff => 'Выкл';

  @override
  String channelSettingsSlowmodeSeconds(int seconds) {
    return '$seconds секунд';
  }

  @override
  String channelSettingsSlowmodeMinutes(int minutes) {
    return '$minutes мин';
  }

  @override
  String channelSettingsSlowmodeHours(int hours) {
    return '$hours часа';
  }

  @override
  String channelSettingsSlowmodeOneMinute(int oneMinute) {
    return '$oneMinute минута';
  }

  @override
  String channelSettingsSlowmodeOneHour(int oneHour) {
    return '$oneHour час';
  }

  @override
  String get channelSettingsVoiceQuality => 'Качество голоса';

  @override
  String get channelSettingsVoiceQualityDescription =>
      'Более высокий битрейт = лучшее качество и большее использование трафика.';

  @override
  String channelSettingsVoiceQualityKbps(int kilobits) {
    return '$kilobits Кбит/с';
  }

  @override
  String get channelSettingsParticipantLimit => 'Лимит участников';

  @override
  String get channelSettingsParticipantLimitDescription =>
      'Максимальное количество участников, которые могут присоединиться одновременно. 0 означает без ограничений.';

  @override
  String channelSettingsParticipantLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count участников',
      one: '1 участник',
      zero: '∞ Без ограничений',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsConnectionLimit => 'Лимит подключений';

  @override
  String get channelSettingsConnectionLimitDescription =>
      'Максимальное количество активных подключений, которое один участник может поддерживать в этом канале.';

  @override
  String channelSettingsConnectionLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count подключений',
      one: '1 подключение',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsVoiceRegion => 'Регион для голосовых чатов';

  @override
  String get channelSettingsVoiceRegionDescription =>
      'Выберите голосовой регион для этого канала. Автоматический режим использует ближайший регион.';

  @override
  String get channelSettingsVoiceRegionAutomatic => 'Автоматически';

  @override
  String get channelSettingsVoiceRegionsLoadFailed =>
      'Не удалось загрузить голосовые регионы';

  @override
  String get channelSettingsVoiceRegionsLoadFailedDescription =>
      'Повторите попытку позже.';

  @override
  String channelSettingsMatureContentSectionDescription(String scopeLevel) {
    return 'Переопределить настройку уровня $scopeLevel для этого канала. Контент для взрослых будет отображаться за экраном перед входом.';
  }

  @override
  String get channelSettingsMatureContentInherit => 'Наследовать';

  @override
  String get channelSettingsMatureContentOn => 'Вкл';

  @override
  String get channelSettingsMatureContentOff => 'Выкл';

  @override
  String get channelSettingsMatureContentOnDescription =>
      'Помечает этот канал как содержащий материалы для взрослых.';

  @override
  String get channelSettingsMatureContentOffDescription =>
      'Оставить этот канал открытым для материалов для взрослых.';

  @override
  String channelSettingsMatureContentInheritsOn(String inheritedSourceLabel) {
    return 'Унаследовано от $inheritedSourceLabel: включено';
  }

  @override
  String channelSettingsMatureContentInheritsOff(String inheritedSourceLabel) {
    return 'Наследуется от $inheritedSourceLabel: выкл.';
  }

  @override
  String get channelSettingsMatureContentCategoryScope => 'Категория';

  @override
  String get channelSettingsMatureContentCommunityScope => 'Сообщество';

  @override
  String get channelSettingsContentWarningToggle =>
      'Показывать предупреждение о контенте в этом канале';

  @override
  String get channelSettingsContentWarningToggleDescription =>
      'Включает запрос согласия перед входом в этот канал.';

  @override
  String get channelSettingsContentWarningText =>
      'Пользовательский текст предупреждения';

  @override
  String get channelSettingsContentWarningDefault =>
      'Содержит деликатный контент.';

  @override
  String get channelSettingsUnknownRole => 'Неизвестная роль';

  @override
  String get channelSettingsUnknownUser => 'Неизвестный пользователь';

  @override
  String get channelSettingsEveryoneRole => '@everyone';

  @override
  String get channelSettingsPermissionsAccessOverrides =>
      'Переопределения доступа';

  @override
  String channelSettingsPermissionsEditAccessFor(String name) {
    return 'Изменить доступ для $name';
  }

  @override
  String get channelSettingsPermissionsBackToOverrides =>
      'Назад к переопределениям';

  @override
  String get channelSettingsPermissionsConfigureBaseAccess =>
      'Настроить базовый доступ для этого канала';

  @override
  String get channelSettingsPermissionsConfigureRoleOverrides =>
      'Настроить переопределения для этой роли';

  @override
  String get channelSettingsPermissionsConfigureMemberOverrides =>
      'Настроить переопределения для этого участника';

  @override
  String get channelSettingsPermissionsSearchPlaceholder => 'Поиск разрешений…';

  @override
  String get channelSettingsPermissionsChannelAccessUpdated =>
      'Доступ к каналу обновлён';

  @override
  String get channelSettingsPermissionsTitle => 'Управление доступом';

  @override
  String get channelSettingsPermissionsSyncedWithParentPrefix =>
      'Этот канал синхронизирован с родительской категорией ';

  @override
  String get channelSettingsPermissionsSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentPrefix =>
      'Этот канал не синхронизирован с родительской категорией ';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsSyncWithCategory =>
      'Синхронизировать с категорией';

  @override
  String get channelSettingsPermissionsSyncedWithParentToast =>
      'Канал синхронизирован с родительской категорией';

  @override
  String get channelSettingsPermissionsAddOverride =>
      'Добавить переопределение';

  @override
  String get channelSettingsPermissionsSearchRolesOrMembers =>
      'Поиск ролей или участников…';

  @override
  String get channelSettingsDeleteInvite => 'Удалить приглашение';

  @override
  String get channelSettingsDeleteInviteConfirm =>
      'Удалить это приглашение? Это действие нельзя отменить.';

  @override
  String get channelSettingsCopyInviteCode => 'Скопировать код приглашения';

  @override
  String get channelSettingsCopyInviteUrl => 'Скопировать ссылку-приглашение';

  @override
  String get channelSettingsWebhookCreated => 'Вебхук создан';

  @override
  String get channelSettingsWebhookCreateFailed => 'Не удалось создать вебхук';

  @override
  String get channelSettingsCreateWebhook => 'Создать вебхук';

  @override
  String get channelSettingsInvitesDescription =>
      'Управляйте ссылками-приглашениями для этого канала.';

  @override
  String get channelSettingsInvitesCreate => 'Создать приглашение';

  @override
  String get channelSettingsInvitesEmpty => 'Нет ссылок-приглашений';

  @override
  String get channelSettingsInvitesEmptyDescription =>
      'В этом канале пока нет ссылок-приглашений. Создайте ссылку, чтобы пригласить людей в этот канал.';

  @override
  String get channelSettingsInvitesLoadFailedDescription =>
      'Произошла ошибка при загрузке ссылок-приглашений для этого канала. Повторите попытку.';

  @override
  String get channelSettingsWebhooksDescription =>
      'Управляйте входящими вебхуками, которые могут публиковать сообщения в этот канал.';

  @override
  String get channelSettingsWebhooksEmpty => 'Вебхуков нет';

  @override
  String get channelSettingsWebhooksEmptyDescription =>
      'Для этого канала не настроены вебхуки. Создайте вебхук, чтобы внешние приложения могли публиковать сообщения.';

  @override
  String get channelSettingsWebhooksUnsupported =>
      'Этот канал не поддерживает вебхуки.';

  @override
  String channelSettingsWebhooksPermissionRequired(String permission) {
    return 'Чтобы просматривать и редактировать веб-хуки для этого канала, вам нужно разрешение \"$permission\".';
  }

  @override
  String get channelSettingsWebhooksLoadFailedTitle =>
      'Не удалось загрузить вебхуки';

  @override
  String get channelSettingsWebhooksLoadFailedDescription =>
      'Произошла ошибка при загрузке вебхуков для этого канала. Повторите попытку.';

  @override
  String channelSettingsWebhooksCreatedBy(String creator, String date) {
    return 'Создано $creator $date';
  }

  @override
  String get channelSettingsWebhooksAvatar => 'Аватар';

  @override
  String get channelSettingsWebhooksUploadImage => 'Загрузить изображение';

  @override
  String get channelSettingsWebhooksRemove => 'Удалить';

  @override
  String get channelSettingsWebhooksName => 'Название';

  @override
  String get channelSettingsWebhooksNamePlaceholder => 'Название вебхука';

  @override
  String get channelSettingsWebhooksChannel => 'Канал';

  @override
  String get channelSettingsWebhooksUrl => 'URL вебхука';

  @override
  String get channelSettingsWebhooksCopyUrl => 'Скопировать URL вебхука';

  @override
  String get channelSettingsWebhooksDelete => 'Удалить вебхук';

  @override
  String get channelSettingsWebhooksDeleteFailed =>
      'Не удалось удалить этот вебхук';

  @override
  String get channelSettingsWebhooksDeleteConfirm =>
      'Удалить этот вебхук? Отменить действие нельзя.';

  @override
  String get channelSettingsWebhookTryAgainInAMoment =>
      'Повторите попытку позже.';

  @override
  String get channelMenuOpenChat => 'Открыть чат';

  @override
  String get channelMenuDuplicateChannel => 'Дублировать канал';

  @override
  String channelDuplicateHelper(String channelName) {
    return 'Новый канал получит те же разрешения, что и $channelName.';
  }

  @override
  String channelDuplicateVoiceHelper(String channelName) {
    return 'Новый голосовой канал получит те же разрешения, лимит пользователей и битрейт, что и $channelName.';
  }

  @override
  String get channelMenuMoveToCategory => 'Переместить в категорию';

  @override
  String get channelMenuNoCategory => 'Без категории';

  @override
  String get channelMoveCategoryFullTitle => 'Категория заполнена';

  @override
  String channelMoveCategoryFullMessage(int maxChannelsPerCategory) {
    return 'В этой категории уже максимальное количество каналов: $maxChannelsPerCategory.';
  }

  @override
  String get channelMenuResetMatureContentAgreeState =>
      'Сбросить статус согласия на просмотр контента для взрослых';

  @override
  String get channelMenuDeleteMyMessagesTitle =>
      'Удалить ваши сообщения в этом канале?';

  @override
  String get channelMenuDeleteMyMessagesDescription =>
      'Это навсегда удалит все сообщения, которые вы когда-либо отправляли в этом канале. Это действие невозможно отменить.';

  @override
  String get channelMenuDeleteMyMessagesConfirm => 'Удалить мои сообщения';

  @override
  String get channelMenuDeletedYourMessages => 'Ваши сообщения удалены';

  @override
  String get channelMenuCouldNotDeleteYourMessages =>
      'Не удалось удалить ваши сообщения';

  @override
  String get channelDetailsSystemMessage => 'Системное сообщение';

  @override
  String get channelDetailsTextChannel => 'Текстовый канал';

  @override
  String get channelDetailsVoiceChannel => 'Голосовой канал';

  @override
  String get channelDetailsCategory => 'Категория';

  @override
  String get channelDetailsLinkChannel => 'Привязать канал';

  @override
  String get channelDetailsGenericChannel => 'Канал';

  @override
  String get channelDetailsMutedConversation => 'Беседа заглушена';

  @override
  String get channelDetailsUnmutedConversation => 'Беседа снова включена';

  @override
  String get channelDetailsMutedChannel => 'Канал заглушен';

  @override
  String get channelDetailsUnmutedChannel => 'Канал снова доступен';

  @override
  String get channelDetailsNotificationSettingsUpdated =>
      'Настройки уведомлений обновлены';

  @override
  String get channelDetailsTabMembers => 'Участники';

  @override
  String get channelDetailsTabPins => 'Закрепленные';

  @override
  String get channelDetailsActionMute => 'Выключить уведомления';

  @override
  String get channelDetailsActionUnmute => 'Включить уведомления';

  @override
  String get channelDetailsActionSearch => 'Поиск';

  @override
  String get channelDetailsActionMore => 'Ещё';

  @override
  String get channelDetailsMembersEmptyTitle => 'Нет участников';

  @override
  String get channelDetailsMembersEmptyBody =>
      'Участники появятся здесь после загрузки данных сообщества.';

  @override
  String get memberListPermissionDeniedTitle =>
      'Вы не можете просматривать участников';

  @override
  String get memberListPermissionDeniedBody =>
      'Вы не можете просматривать участников этого канала в этом сообществе';

  @override
  String get memberListUnavailableTitle => 'Список участников недоступен';

  @override
  String get memberListUnavailableBody =>
      'Списки участников временно недоступны в этом сообществе';

  @override
  String get channelDetailsPinsLoadFailedTitle =>
      'Не удалось загрузить закреплённые сообщения';

  @override
  String get channelDetailsPinsGuildEndHint =>
      'Участники с разрешением «Закреплять сообщения» могут закреплять сообщения, чтобы их видели все.';

  @override
  String get channelDetailsPinsDmEndHint =>
      'Вы можете закреплять сообщения в этом чате, чтобы их видели все.';

  @override
  String get channelDetailsPinsEndReached => 'Вы достигли конца';

  @override
  String get channelHeaderPinnedMessages => 'Закрепленные сообщения';

  @override
  String get channelHeaderPinnedMessagesUnread =>
      'Непрочитанные закрепленные сообщения';

  @override
  String get channelHeaderMemberList => 'Список участников';

  @override
  String get channelHeaderInbox => 'Входящие';

  @override
  String get channelHeaderNotificationSettingsMuted =>
      'Настройки уведомлений, отключено';

  @override
  String get channelHeaderOpenDetails => 'Открыть сведения о канале';

  @override
  String get channelDetailsSearchTitle => 'Поиск';

  @override
  String get channelDetailsSearchHint => 'Искать сообщения';

  @override
  String get channelDetailsSearchFilterFrom => 'От кого';

  @override
  String get channelDetailsSearchFilterHas => 'Содержит';

  @override
  String get channelDetailsSearchFilterIn => 'В канале';

  @override
  String get channelDetailsSearchFilterMentions => 'Упоминания';

  @override
  String get channelDetailsSearchFilterMore => 'Ещё';

  @override
  String get channelDetailsSearchMoreFiltersActive => 'Активна';

  @override
  String channelDetailsSearchChannelsCount(int count) {
    return '$count канала';
  }

  @override
  String channelDetailsSearchUsersCount(int count) {
    return '$count пользователя';
  }

  @override
  String get channelDetailsSearchAuthorTypeUser => 'Пользователь';

  @override
  String get channelDetailsSearchAuthorTypeBot => 'Бот';

  @override
  String get channelDetailsSearchAuthorTypeWebhook => 'Вебхук';

  @override
  String get channelDetailsSearchFilterByChannel => 'Фильтр по каналу';

  @override
  String get channelDetailsSearchChannelsHint => 'Поиск каналов';

  @override
  String get channelDetailsSearchChannelsEmpty => 'Каналы не найдены';

  @override
  String get channelDetailsSearchMoreFiltersPinned => 'Закрепленные';

  @override
  String get channelDetailsSearchPinnedTrue => 'Только закреплённые';

  @override
  String get channelDetailsSearchPinnedFalse => 'Исключить закрепленные';

  @override
  String get channelDetailsSearchClearFilter => 'Очистить';

  @override
  String get channelDetailsSearchMoreFiltersAuthorType => 'Тип автора';

  @override
  String get channelDetailsSearchMoreFiltersDate => 'Дата';

  @override
  String get channelDetailsSearchMoreFiltersDateMode => 'Режим даты';

  @override
  String get channelDetailsSearchMoreFiltersPickDate => 'Выберите дату';

  @override
  String get channelDetailsSearchMoreFiltersLink => 'Ссылка на хост';

  @override
  String get channelDetailsSearchMoreFiltersFileName => 'Имя файла содержит';

  @override
  String get channelDetailsSearchMoreFiltersFileType => 'Расширение файла';

  @override
  String get channelDetailsSearchContentPoll => 'Опрос';

  @override
  String get channelDetailsSearchContentPollDescription =>
      'Сообщения с опросом';

  @override
  String get channelDetailsSearchContentForward => 'Переслать';

  @override
  String get channelDetailsSearchContentForwardDescription =>
      'Пересланные сообщения';

  @override
  String get channelDetailsSearchFilterSort => 'Сортировка';

  @override
  String get channelHeaderSearchFiltersTitle => 'Фильтры поиска';

  @override
  String get channelHeaderSearchRecentTitle => 'Недавние запросы';

  @override
  String get channelHeaderSearchUsersTitle => 'Пользователи';

  @override
  String get channelHeaderSearchChannelsTitle => 'Каналы';

  @override
  String get channelHeaderSearchValuesTitle => 'Значения';

  @override
  String get channelHeaderSearchDatesTitle => 'Даты';

  @override
  String get channelHeaderSearchDefaultBadge => 'По умолчанию';

  @override
  String get channelHeaderSearchClearHistory => 'Очистить';

  @override
  String get channelSearchRemoveRecent => 'Удалить из недавних поисков';

  @override
  String get channelSearchFiltersButton => 'Фильтры';

  @override
  String get channelSearchFilterMenuTitle => 'Фильтр результатов';

  @override
  String get channelSearchFilterFromLabel => 'От определенного человека';

  @override
  String get channelSearchFilterMentionsLabel =>
      'Упоминает определенного человека';

  @override
  String get channelSearchFilterHasLabel =>
      'Содержит ссылку, файл или встраивание';

  @override
  String get channelSearchFilterInLabel => 'В определенном канале';

  @override
  String get channelSearchFilterDuringLabel => 'Отправлено в определенный день';

  @override
  String get channelSearchFilterBeforeLabel => 'Отправлено до даты';

  @override
  String get channelSearchFilterAfterLabel => 'Отправлено после даты';

  @override
  String get channelSearchFilterPinnedLabel => 'Закреплено или нет';

  @override
  String get channelSearchFilterAuthorTypeLabel => 'По типу автора';

  @override
  String get channelSearchDateToday => 'Сегодня';

  @override
  String get channelSearchDateYesterday => 'Вчера';

  @override
  String get channelSearchTabMessages => 'Сообщения';

  @override
  String get channelSearchTabImages => 'Изображения';

  @override
  String get channelSearchTabPins => 'Закрепленные';

  @override
  String get channelSearchTabLinks => 'Ссылки';

  @override
  String get channelSearchTabFiles => 'Файлы';

  @override
  String channelSearchTabCount(String label, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$label ($countString)';
  }

  @override
  String get channelSearchOpenFailedTitle =>
      'Не удалось открыть результат поиска';

  @override
  String get channelSearchOpenFailedBody =>
      'Это сообщение удалено или вы потеряли доступ к беседе.';

  @override
  String get channelSearchErrorTitle => 'Ошибка';

  @override
  String get channelSearchErrorFallback => 'Во время поиска произошла ошибка.';

  @override
  String get channelSearchLoadMoreFailed =>
      'Не удалось загрузить больше результатов.';

  @override
  String get channelSearchTryAgain => 'Повторить';

  @override
  String get channelSearchNothingToSearchTitle => 'Нечего искать';

  @override
  String channelSearchNothingToSearchBody(String query) {
    return 'Ни одну часть запроса $query не удалось применить. Исправьте подчёркнутое значение или добавьте текст для поиска.';
  }

  @override
  String channelSearchPageLimitNotice(int maxPages) {
    final intl.NumberFormat maxPagesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String maxPagesString = maxPagesNumberFormat.format(maxPages);

    return 'Можно показать только первые $maxPagesString страниц результатов. Попробуйте уточнить поиск.';
  }

  @override
  String uiPaginationGoToPage(int page) {
    return 'Перейти на страницу $page';
  }

  @override
  String get uiPaginationJumpToPage => 'Перейти к странице';

  @override
  String get uiPaginationPageInputLabel => 'Перейти на страницу';

  @override
  String channelSearchScopeStatus(String label) {
    return 'Область поиска: $label';
  }

  @override
  String channelSearchSortStatus(String label) {
    return 'Сортировка: $label';
  }

  @override
  String get channelHeaderSearchFilterDescFrom => 'пользователь';

  @override
  String get channelHeaderSearchFilterDescMentions => 'пользователь';

  @override
  String get channelHeaderSearchFilterDescHas =>
      'ссылка, встраивание, изображение, видео, звук, файл, стикер, …';

  @override
  String get channelHeaderSearchFilterDescBefore => 'дата или диапазон дат';

  @override
  String get channelHeaderSearchFilterDescOn => 'дата или диапазон дат';

  @override
  String get channelHeaderSearchFilterDescDuring => 'дата или диапазон дат';

  @override
  String get channelHeaderSearchFilterDescAfter => 'дата или диапазон дат';

  @override
  String get channelHeaderSearchFilterDescIn => 'канал';

  @override
  String get channelHeaderSearchFilterDescPinned => 'да или нет';

  @override
  String get channelHeaderSearchFilterDescAuthorType =>
      'пользователь, бот или вебхук';

  @override
  String get channelHeaderSearchFilterDescLinkFrom =>
      'имя узла, например example.com';

  @override
  String get channelHeaderSearchFilterDescFileName =>
      'часть имени файла вложения';

  @override
  String get channelHeaderSearchFilterDescFileType =>
      'расширение файла, например png';

  @override
  String get channelHeaderSearchFilterDescSort => 'по дате или релевантности';

  @override
  String get channelHeaderSearchFilterDescOrder =>
      'по возрастанию или по убыванию';

  @override
  String get channelHeaderSearchFilterDescExcludeUser =>
      'исключить пользователя';

  @override
  String channelHeaderSearchFilterDescExcludeHas(String values) {
    return 'исключить $values';
  }

  @override
  String get channelHeaderSearchFilterDescExcludeIn => 'исключить канал';

  @override
  String get channelHeaderSearchFilterDescExcludeLink =>
      'исключить домен, например example.com';

  @override
  String get channelHeaderSearchFilterDescExcludeFileName =>
      'исключить часть имени вложения';

  @override
  String get channelHeaderSearchFilterDescExcludeFileType =>
      'исключить расширение файла, например png';

  @override
  String channelHeaderSearchScopeButtonLabel(String label) {
    return 'Область поиска: $label';
  }

  @override
  String get channelHeaderSearchSuggestionsLabel => 'Подсказки поиска';

  @override
  String get channelHeaderSearchShortcutsHint =>
      'Стрелки просматривают подсказки. Enter выбирает, Escape очищает, Tab переходит дальше.';

  @override
  String channelHeaderSearchSuggestionsAvailable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Доступно $count подсказки',
      many: 'Доступно $count подсказок',
      few: 'Доступно $count подсказки',
      one: 'Доступна 1 подсказка',
    );
    return '$_temp0';
  }

  @override
  String channelHeaderSearchSuggestionPosition(int position, int total) {
    return 'Подсказка $position из $total';
  }

  @override
  String get channelHeaderSearchUnnamedChannel => 'Без названия';

  @override
  String get channelSearchDateNow => 'Сейчас';

  @override
  String channelDetailsSearchResultCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString результата',
      one: '1 результат',
    );
    return '$_temp0';
  }

  @override
  String get channelDetailsSearchFilterByUser => 'Фильтр по пользователю';

  @override
  String get channelDetailsSearchFilterByContent => 'Фильтр по контенту';

  @override
  String get channelDetailsSearchSortBy => 'Сортировка результатов';

  @override
  String get channelDetailsSearchIn => 'Искать в';

  @override
  String get channelDetailsSearchEmptyTitle => 'Поиск по этому чату';

  @override
  String get channelDetailsSearchEmptyBody =>
      'Введите текст, автора или фильтр контента, чтобы найти сообщения.';

  @override
  String get channelDetailsSearchIndexingTitle => 'Сообщения индексируются';

  @override
  String get channelDetailsSearchIndexingBody =>
      'Попробуйте снова чуть позже, когда поиск закончит индексацию этой области.';

  @override
  String get channelDetailsSearchNoResultsTitle => 'Нет результатов';

  @override
  String get channelDetailsSearchNoResultsBody =>
      'Попробуйте другие поисковые запросы или фильтры.';

  @override
  String get channelDetailsMembersOnline => 'В сети';

  @override
  String get channelDetailsMembersOffline => 'Не в сети';

  @override
  String get channelDetailsMemberYou => 'Вы';

  @override
  String get channelDetailsSearchUsersHint => 'Поиск пользователей';

  @override
  String get channelDetailsSearchUsersTypeToSearch =>
      'Введите имя для поиска участников';

  @override
  String get channelDetailsSearchUsersEmpty => 'Пользователи не найдены';

  @override
  String get channelDetailsSearchUsersNoAvailable =>
      'Нет доступных пользователей';

  @override
  String get channelDetailsDone => 'Готово';

  @override
  String get channelDetailsHasFilterPrompt => 'Показать сообщения, содержащие:';

  @override
  String get channelDetailsRetry => 'Повторить';

  @override
  String get channelDetailsPinnedMessageTitle => 'Закрепленное сообщение';

  @override
  String get channelDetailsSearchResultTitle => 'Результат поиска';

  @override
  String get channelDetailsJumpToMessage => 'Перейти к сообщению';

  @override
  String get channelDetailsUnpinMessage => 'Открепить сообщение';

  @override
  String get channelDetailsCopyMessageLink => 'Скопировать ссылку на сообщение';

  @override
  String get channelDetailsCopyMessageId => 'Скопировать ID сообщения';

  @override
  String get channelDetailsMessageUnpinned => 'Сообщение откреплено';

  @override
  String get channelDetailsSearchScopeCurrentCommunity => 'Текущее сообщество';

  @override
  String get channelDetailsSearchScopeCurrentDm => 'Текущий личный чат';

  @override
  String get channelDetailsSearchScopeAllCommunities => 'Все сообщества';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuild => 'Только личные чаты';

  @override
  String get channelDetailsSearchScopeAllDms => 'Все личные чаты';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuild =>
      'Только открытые личные чаты';

  @override
  String get channelDetailsSearchScopeOpenDms => 'Открытые личные чаты';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunities =>
      'Все личные чаты + сообщества';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunities =>
      'Открытые личные чаты + сообщества';

  @override
  String get channelDetailsSearchScopeCurrentCommunityDescription =>
      'Искать только в текущем сообществе';

  @override
  String get channelDetailsSearchScopeCurrentDmDescription =>
      'Искать только в текущем личном чате';

  @override
  String get channelDetailsSearchScopeAllCommunitiesDescription =>
      'Во всех сообществах, в которых вы состоите';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuildDescription =>
      'Только во всех личных чатах, в которых вы когда-либо участвовали';

  @override
  String get channelDetailsSearchScopeAllDmsDescription =>
      'Во всех личных чатах, в которых вы когда-либо участвовали';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuildDescription =>
      'Во всех открытых личных сообщениях';

  @override
  String get channelDetailsSearchScopeOpenDmsDescription =>
      'Во всех открытых личных сообщениях';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunitiesDescription =>
      'Во всех личных сообщениях и сообществах, в которых вы когда-либо участвовали';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunitiesDescription =>
      'Во всех открытых личных сообщениях и сообществах, в которых вы состоите';

  @override
  String get channelDetailsSearchSortNewest => 'Сначала новые';

  @override
  String get channelDetailsSearchSortOldest => 'Сначала старые';

  @override
  String get channelDetailsSearchSortRelevance => 'Самые релевантные';

  @override
  String get channelDetailsSearchSortNewestDescription =>
      'Сначала показывать самые новые сообщения';

  @override
  String get channelDetailsSearchSortOldestDescription =>
      'Сначала показывать самые старые сообщения';

  @override
  String get channelDetailsSearchSortRelevanceDescription =>
      'Сначала показывать самые релевантные сообщения';

  @override
  String get channelDetailsSearchContentImage => 'Загрузка изображения';

  @override
  String get channelDetailsSearchContentVideo => 'Загрузка видео';

  @override
  String get channelDetailsSearchContentAudio => 'Загрузка аудио';

  @override
  String get channelDetailsSearchContentFile => 'Загрузка файла';

  @override
  String get channelDetailsSearchContentLink => 'Ссылка';

  @override
  String get channelDetailsSearchContentEmbed =>
      'Предпросмотр ссылки или встраивание';

  @override
  String get channelDetailsSearchContentSticker => 'Стикер';

  @override
  String get channelDetailsSearchContentImageDescription =>
      'Только загруженные изображения';

  @override
  String get channelDetailsSearchContentVideoDescription =>
      'Только загруженные видео';

  @override
  String get channelDetailsSearchContentAudioDescription =>
      'Только загруженные аудиофайлы';

  @override
  String get channelDetailsSearchContentFileDescription =>
      'Любое загруженное вложение';

  @override
  String get channelDetailsSearchContentLinkDescription =>
      'URL в тексте сообщения';

  @override
  String get channelDetailsSearchContentEmbedDescription =>
      'Предпросмотры ссылок и расширенные встраиваемые элементы, а не загруженные файлы';

  @override
  String get channelDetailsSearchContentStickerDescription =>
      'Стикер прикреплен к сообщению';

  @override
  String channelDetailsSearchContentTypesCount(int count) {
    return '$count типа';
  }

  @override
  String get personalNotesTitle => 'Личные заметки';

  @override
  String get personalNotesSubtitle =>
      'Ваше личное пространство для мыслей и напоминаний';

  @override
  String groupDmWelcome(String displayName) {
    return 'Добро пожаловать в $displayName. Добавляйте друзей, чтобы начать общение.';
  }

  @override
  String get groupDmWelcomeEditGroup => 'Изменить группу';

  @override
  String get groupDmWelcomeAddFriends => 'Добавить друзей в группу';

  @override
  String get dmGroupInvites => 'Приглашения';

  @override
  String get groupDmEditTitle => 'Изменить группу';

  @override
  String get groupDmGroupName => 'Название группы';

  @override
  String get groupDmMyGroup => 'Моя группа';

  @override
  String get groupDmGroupNameMaxLength =>
      'Название группы не может превышать 100 символов';

  @override
  String get groupDmGroupIcon => 'Значок группы';

  @override
  String get groupDmUploadIcon => 'Загрузить значок';

  @override
  String get groupDmChangeIcon => 'Изменить значок';

  @override
  String get groupDmRemoveIcon => 'Удалить значок';

  @override
  String get groupDmUpdated => 'Группа обновлена';

  @override
  String get groupDmUpdateFailed =>
      'Не удалось обновить группу. Попробуйте снова.';

  @override
  String get groupDmAnimatedIconNotSupported =>
      'Анимированные значки не поддерживаются. Используйте статичное изображение.';

  @override
  String get groupDmAnimatedIconNotSupportedTitle =>
      'Анимированные значки не поддерживаются';

  @override
  String get groupDmIconFileTooLargeTitle => 'Файл значка слишком большой';

  @override
  String groupDmIconFileTooLargeBody(String maxSize) {
    return 'Файл значка слишком большой. Выберите файл размером меньше $maxSize.';
  }

  @override
  String get groupDmUnsupportedIconFormat => 'Неподдерживаемый формат значка';

  @override
  String get groupDmUnsupportedIconFormatBody => 'Неподдерживаемый тип файла.';

  @override
  String get groupDmInvalidImage => 'Недопустимое изображение';

  @override
  String get groupDmInvalidImageBody =>
      'Это изображение не подходит. Попробуйте другое.';

  @override
  String get groupDmAddFriends => 'Добавить';

  @override
  String get groupDmOrSendInvite => 'или отправьте приглашение другу:';

  @override
  String get groupDmGenerateInviteLink => 'Сгенерировать ссылку-приглашение';

  @override
  String get groupDmCreateInvite => 'Создать';

  @override
  String get groupDmInviteExpires24Hours =>
      'Срок действия приглашения истекает через 24 часа';

  @override
  String get groupDmAddFriendFailed =>
      'Не удалось добавить этого друга в группу. Повторите попытку.';

  @override
  String get groupDmGroupFull =>
      'Эта группа заполнена. Удалите кого-нибудь, прежде чем добавлять новых участников.';

  @override
  String get groupDmRateLimited =>
      'Вы слишком торопитесь. Подождите немного и попробуйте снова.';

  @override
  String get groupDmCreateInviteFailedBody =>
      'Не удалось создать ссылку-приглашение. Повторите попытку.';

  @override
  String get guildNavbarCreateInviteFailed =>
      'Не удалось создать ссылку-приглашение. Попробуйте ещё раз.';

  @override
  String get guildNavbarCreateInviteMissingPermissions =>
      'У вас нет разрешения на создание приглашения в этом канале.';

  @override
  String get guildNavbarCreateInviteMaxInvites =>
      'Этот канал достиг лимита приглашений.';

  @override
  String get groupDmCopyInviteFailed =>
      'Не удалось скопировать ссылку-приглашение';

  @override
  String get groupDmInvitesOwnerOnly =>
      'Управлять приглашениями может только владелец группы.';

  @override
  String get groupDmNoInvitesCreated => 'Приглашения не созданы';

  @override
  String get groupDmLoadingInvites => 'Загрузка приглашений...';

  @override
  String get groupDmInvitesLoadFailed =>
      'Не удалось загрузить приглашения. Повторите попытку.';

  @override
  String get groupDmInvitesRevokeConfirm =>
      'Отозвать это приглашение? Действие необратимо.';

  @override
  String get groupDmInviteRevoked => 'Приглашение отозвано';

  @override
  String get groupDmRemoveFromGroup => 'Удалить из группы';

  @override
  String groupDmRemoveFromGroupConfirm(String userName) {
    return 'Удалить $userName из группы?';
  }

  @override
  String get groupDmRemoveFromGroupAction => 'Удалить';

  @override
  String get groupDmRemovedFromGroup => 'Участник удалён из группы';

  @override
  String groupDmRemoveFromGroupFailed(String userName) {
    return '$userName всё ещё в группе. Попробуйте ещё раз чуть позже.';
  }

  @override
  String groupDmInviteCreatedByExpires(String name, String time) {
    return 'Создано $name. Истекает через $time.';
  }

  @override
  String channelWelcomeDescription(String channelName) {
    return 'Это начало $channelName.';
  }

  @override
  String get personalNotesComposerHint => 'Напишите себе';

  @override
  String channelComposerHint(String channelName) {
    return 'Написать в #$channelName';
  }

  @override
  String dmComposerHint(String recipientName) {
    return 'Написать @$recipientName';
  }

  @override
  String groupDmNamedComposerHint(String groupName) {
    return 'Написать в $groupName';
  }

  @override
  String get groupDmComposerHint => 'Группа сообщений';

  @override
  String get composerHint => 'Сообщение';

  @override
  String get composerOpenExpressionPicker => 'Открыть выбор эмодзи';

  @override
  String get composerShowKeyboard => 'Показать клавиатуру';

  @override
  String get composerCloseAttachmentPanel => 'Закрыть выбор вложений';

  @override
  String get composerSendMessage => 'Отправить сообщение';

  @override
  String get chatAttachmentPanelPhotos => 'Фотографии';

  @override
  String get chatAttachmentPanelFiles => 'Файлы';

  @override
  String get chatAttachmentLibraryPermissionTitle =>
      'Требуется доступ к фотогалерее';

  @override
  String get chatAttachmentLibraryPermissionBody =>
      'Разрешите доступ к фотогалерее, чтобы просматривать и прикреплять недавние фото и видео.';

  @override
  String get chatAttachmentLibraryPermissionSettings => 'Открыть настройки';

  @override
  String get chatAttachmentLibraryLimitedBody =>
      'Здесь показаны только фото и видео, к которым вы разрешили доступ.';

  @override
  String get chatAttachmentLibraryLimitedManage => 'Управление';

  @override
  String messageAccessibilityLabel(String author, String summary) {
    return '$author, $summary';
  }

  @override
  String get messageAccessibilitySendingSuffix => ', отправка';

  @override
  String get messageAccessibilityFailedSuffix => ', не удалось отправить';

  @override
  String get messageAccessibilityAttachmentSummary => 'вложение';

  @override
  String messageAccessibilityAttachmentsSummary(int count) {
    return '$count вложения';
  }

  @override
  String get messageAccessibilityImageSummary => 'изображение';

  @override
  String get messageAccessibilityVideoSummary => 'видео';

  @override
  String get messageAccessibilityAudioSummary => 'аудиофайл';

  @override
  String messageAccessibilityStickerSummary(String name) {
    return 'стикер $name';
  }

  @override
  String messageAccessibilityFileSummary(String filename) {
    return 'файл $filename';
  }

  @override
  String get messageAccessibilitySpoilerAttachmentSummary =>
      'вложение со спойлером';

  @override
  String get messageAccessibilityEmbedSummary => 'вложение';

  @override
  String get messageAccessibilityEmptySummary => 'сообщение';

  @override
  String get personalNotesPrivateSpace => 'Ваше личное пространство';

  @override
  String get purgePersonalNotes => 'Удалить личные заметки';

  @override
  String get purgePersonalNotesConfirmDescription =>
      'Это навсегда удалит каждое сообщение и вложение в ваших личных заметках. Это действие нельзя отменить.';

  @override
  String get purgePersonalNotesConfirmButton => 'Очистить';

  @override
  String purgePersonalNotesSuccess(int count) {
    return 'Очищено $count сообщений из личных заметок';
  }

  @override
  String get purgePersonalNotesAlreadyEmpty => 'Личные заметки уже пусты';

  @override
  String get purgePersonalNotesFailed => 'Не удалось очистить личные заметки';

  @override
  String get userSettingsGroupYourAccount => 'Ваша учетная запись';

  @override
  String get userSettingsGroupBilling => 'Оплата';

  @override
  String get userSettingsGroupApplication => 'Приложение';

  @override
  String get userSettingsGroupDeveloper => 'Разработчик';

  @override
  String get userSettingsGroupStaffOnly => 'Только для сотрудников';

  @override
  String get userSettingsSearchPlaceholder => 'Поиск настроек…';

  @override
  String get userSettingsSearchClear => 'Очистить поиск';

  @override
  String get userSettingsSearchNoResults => 'Настройки не найдены';

  @override
  String get userSettingsCopyLinkToSection => 'Скопировать ссылку на раздел';

  @override
  String get userSettingsCopyLinkToPage => 'Скопировать ссылку на страницу';

  @override
  String userSettingsJumpLinkPremiumPage(String productName) {
    return 'Страница $productName';
  }

  @override
  String get userSettingsNavProfile => 'Профиль';

  @override
  String get userSettingsNavSecurityLogin => 'Безопасность и вход';

  @override
  String get userSettingsNavFluxerPlutonium => 'OpenPak Plutonium';

  @override
  String get userSettingsNavGiftsAndCodes => 'Подарки';

  @override
  String get giftSettingsClaimAccountTitle => 'Подтвердите аккаунт';

  @override
  String get giftSettingsClaimAccountDescription =>
      'Заберите свою учетную запись, чтобы активировать или управлять подарочными кодами Plutonium.';

  @override
  String get giftSettingsRedeemTitle => 'Активировать подарок';

  @override
  String get giftSettingsRedeemDescription =>
      'Введите подарочный код, чтобы получить Plutonium для своей учетной записи.';

  @override
  String get giftSettingsRedeemPlaceholder => 'Введите подарочный код…';

  @override
  String get giftSettingsRedeemButton => 'Активировать';

  @override
  String get giftSettingsRedeemSuccess =>
      'Подарок успешно активирован. Наслаждайтесь вашим Plutonium.';

  @override
  String get giftSettingsPurchasedTitle => 'Купленные подарки';

  @override
  String get giftSettingsPurchasedDescription =>
      'Управляйте кодами подаренного Plutonium, которые вы приобрели. Поделитесь ссылкой на подарок с кем-то особенным или активируйте его для себя!';

  @override
  String get giftSettingsEmptyTitle => 'Подарков пока нет';

  @override
  String get giftSettingsEmptyDescription =>
      'Купите подарок Plutonium во вкладке Plutonium, чтобы поделиться с друзьями.';

  @override
  String get giftSettingsGoToPlutonium => 'Перейти в Plutonium';

  @override
  String get giftSettingsLoadFailedTitle =>
      'Не удалось загрузить инвентарь подарков';

  @override
  String get giftSettingsLoadFailedDescription => 'Повторите попытку позже.';

  @override
  String get giftSettingsTryAgain => 'Повторить';

  @override
  String get giftSettingsGiftUrl => 'Ссылка на подарок';

  @override
  String get giftSettingsCopy => 'Скопировать';

  @override
  String get giftSettingsCopied => 'Скопировано';

  @override
  String giftSettingsPurchasedDate(String date) {
    return 'Куплено $date';
  }

  @override
  String giftSettingsRedeemedDate(String date) {
    return 'Получено $date';
  }

  @override
  String giftSettingsRedeemedBy(String name) {
    return 'Получено от $name';
  }

  @override
  String get giftSettingsAlreadyRedeemed => 'Этот подарок уже активирован';

  @override
  String get giftSettingsRedeemForYourself => 'Активировать для себя';

  @override
  String get giftSettingsShareWithFriend => 'Поделиться с другом';

  @override
  String get giftLinkExpiredMessage =>
      'Срок действия этой подарочной ссылки истёк.';

  @override
  String get giftForSomeoneElse =>
      'Этот подарок предназначен для другого пользователя.';

  @override
  String giftCommunityMembersOnly(String communityName) {
    return 'Этот подарок могут получить только участники сообщества $communityName.';
  }

  @override
  String get giftCommunityMembersOnlyUnknown =>
      'Этот подарок могут получить только участники сообщества, для которого он предназначен.';

  @override
  String giftNonPremiumOnlyMessage(String productName) {
    return 'Этот подарок предназначен для тех, у кого ещё нет $productName.';
  }

  @override
  String giftForUser(String name) {
    return 'Для $name';
  }

  @override
  String giftForCommunityMembers(String communityName) {
    return 'Для участников $communityName';
  }

  @override
  String get giftForAnyone => 'Любой, у кого есть ссылка';

  @override
  String giftOnlyWithoutPremium(String productName) {
    return 'Только для пользователей без $productName';
  }

  @override
  String get giftBusy =>
      'Кто-то уже забирает этот подарок. Попробуйте через мгновение.';

  @override
  String get giftUpdateFailedTitle => 'Не удалось обновить подарок';

  @override
  String get giftUpdateFailedMessage => 'Попробуйте через мгновение.';

  @override
  String get giftManage => 'Управление подарком';

  @override
  String giftLinkExpiresInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ссылка перестанет работать через $count минуты',
      many: 'Ссылка перестанет работать через $count минут',
      few: 'Ссылка перестанет работать через $count минуты',
      one: 'Ссылка перестанет работать через 1 минуту',
    );
    return '$_temp0';
  }

  @override
  String giftLinkExpiresInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ссылка перестанет работать через $count часа',
      many: 'Ссылка перестанет работать через $count часов',
      few: 'Ссылка перестанет работать через $count часа',
      one: 'Ссылка перестанет работать через 1 час',
    );
    return '$_temp0';
  }

  @override
  String giftLinkExpiresInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ссылка перестанет работать через $count дня',
      many: 'Ссылка перестанет работать через $count дней',
      few: 'Ссылка перестанет работать через $count дня',
      one: 'Ссылка перестанет работать через 1 день',
    );
    return '$_temp0';
  }

  @override
  String get giftLinkExpiredShort => 'Ссылка истекла';

  @override
  String get giftNewLinkMade =>
      'Создана новая ссылка. Старая больше не работает.';

  @override
  String giftLengthDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дня',
      many: '$count дней',
      few: '$count дня',
      one: '1 день',
    );
    return '$_temp0';
  }

  @override
  String giftLengthWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count недели',
      many: '$count недель',
      few: '$count недели',
      one: '1 неделю',
    );
    return '$_temp0';
  }

  @override
  String giftLengthMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count месяца',
      many: '$count месяцев',
      few: '$count месяца',
      one: '1 месяц',
    );
    return '$_temp0';
  }

  @override
  String giftLengthYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count года',
      many: '$count лет',
      few: '$count года',
      one: '1 год',
    );
    return '$_temp0';
  }

  @override
  String get giftInventoryReadyTitle => 'Готово к отправке';

  @override
  String get giftInventoryReadyDescription =>
      'Никто не сможет забрать эти подарки, пока вы их не отправите.';

  @override
  String giftInventoryReadyCount(int count) {
    return 'Готово: $count';
  }

  @override
  String giftInventoryReadyMenuTitle(String length, int count) {
    return '$length, готово: $count';
  }

  @override
  String giftInventorySentMenuTitleForUser(String length, String name) {
    return '$length для $name';
  }

  @override
  String giftInventorySentMenuTitleForCommunity(
    String length,
    String communityName,
  ) {
    return '$length для участников $communityName';
  }

  @override
  String giftInventorySentMenuTitleForAnyone(String length) {
    return '$length, любой со ссылкой';
  }

  @override
  String get giftInventorySendOne => 'Отправить один';

  @override
  String get giftInventorySendSeveral => 'Отправить несколько';

  @override
  String get giftInventoryCopyLinks => 'Копировать ссылки';

  @override
  String get giftInventoryDownloadLinks => 'Скачать ссылки';

  @override
  String get giftInventoryLinksSaved => 'Подарочные ссылки сохранены';

  @override
  String get giftInventoryMoreActions => 'Ещё действия';

  @override
  String get giftInventoryRedeemOneForYourself => 'Активировать один для себя';

  @override
  String get giftInventoryRedeemConfirmTitle =>
      'Активировать этот подарок для себя?';

  @override
  String giftInventoryRedeemConfirmBody(String duration) {
    return 'На ваш аккаунт будет добавлено $duration, и после этого вы не сможете отправить его кому-то ещё.';
  }

  @override
  String get giftInventorySentTitle => 'Отправленные';

  @override
  String get giftInventoryClaimedTitle => 'Полученные';

  @override
  String get giftInventoryClaimedDescription =>
      'Подарки, полученные за последние 7 дней.';

  @override
  String giftInventoryClaimedBy(String name, String date) {
    return 'Получил(а) $name $date';
  }

  @override
  String giftInventoryClaimedOn(String date) {
    return 'Получено $date';
  }

  @override
  String get giftInventoryCopyLink => 'Копировать ссылку';

  @override
  String get giftInventoryEdit => 'Изменить';

  @override
  String get giftInventoryNewLink => 'Новая ссылка';

  @override
  String get giftInventoryStopLink => 'Отключить ссылку';

  @override
  String get giftInventoryLinkStopped =>
      'Ссылка отключена. Подарок снова готов к отправке.';

  @override
  String get giftInventoryCantBeClaimed =>
      'Сейчас невозможно получить. Измените подарок, чтобы выбрать другого получателя.';

  @override
  String get giftInventoryLinkCopied => 'Подарочная ссылка скопирована';

  @override
  String get giftSendTitle => 'Отправить подарок';

  @override
  String giftSendDurationTitle(String duration) {
    return 'Отправить $duration';
  }

  @override
  String get giftEditTitle => 'Изменить подарок';

  @override
  String get giftSendGiftField => 'Подарок';

  @override
  String giftSendReadyOption(String duration, int count) {
    return '$duration, готово: $count';
  }

  @override
  String get giftSendWhoCanClaim => 'Кто может получить';

  @override
  String get giftSendSpecificPerson => 'Конкретный пользователь';

  @override
  String get giftSendCommunityMembers => 'Участники сообщества';

  @override
  String get giftSendPersonField => 'Пользователь';

  @override
  String get giftSendChoosePerson => 'Выберите пользователя';

  @override
  String get giftSendSearchPeople => 'Поиск людей';

  @override
  String get giftSendNoPeople => 'Никого не найдено';

  @override
  String get giftSendCommunityField => 'Сообщество';

  @override
  String get giftSendChooseCommunity => 'Выберите сообщество';

  @override
  String get giftSendAnyoneNote =>
      'Забрать подарок сможет любой, кто увидит ссылку, даже с помощью скрипта.';

  @override
  String get giftSendLinkExpires => 'Срок действия ссылки';

  @override
  String get giftSendKeepCurrent => 'Оставить текущий';

  @override
  String get giftSendNever => 'Бессрочно';

  @override
  String get giftSendOneHour => '1 час';

  @override
  String get giftSendOneDay => '1 день';

  @override
  String get giftSendSevenDays => '7 дней';

  @override
  String get giftSendThirtyDays => '30 дней';

  @override
  String giftSendPostInChannel(String channelName) {
    return 'Опубликовать в #$channelName';
  }

  @override
  String get giftSendSend => 'Отправить';

  @override
  String get giftSendAsDm => 'Отправить в ЛС';

  @override
  String get giftSendAnother => 'Отправить ещё';

  @override
  String get giftSendBuyMore => 'Купить ещё';

  @override
  String get giftSendBuyGift => 'Купить подарок';

  @override
  String get giftSendNoGiftsReady => 'У вас нет подарков, готовых к отправке.';

  @override
  String get giftSendSentTitle => 'Подарок отправлен';

  @override
  String get giftSendLinkCopiedTitle => 'Подарочная ссылка скопирована';

  @override
  String get giftSendLinkReadyTitle => 'Подарочная ссылка готова';

  @override
  String get giftSendNotDelivered =>
      'Подарочная ссылка готова, но отправить её не удалось. Скопируйте её и отправьте вручную.';

  @override
  String get giftSendCopy => 'Копировать';

  @override
  String get giftSendUpdated => 'Подарок обновлён';

  @override
  String get giftSendSave => 'Сохранить';

  @override
  String get giftSendCancel => 'Отмена';

  @override
  String get giftSendDone => 'Готово';

  @override
  String get giftSendHowMany => 'Сколько';

  @override
  String giftSendMakeLinks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Создать $count ссылки',
      many: 'Создать $count ссылок',
      few: 'Создать $count ссылки',
      one: 'Создать 1 ссылку',
    );
    return '$_temp0';
  }

  @override
  String giftSendLinksReadyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Готово $count ссылки',
      many: 'Готово $count ссылок',
      few: 'Готовы $count ссылки',
      one: 'Готова 1 ссылка',
    );
    return '$_temp0';
  }

  @override
  String giftSendFewerReady(int requested) {
    String _temp0 = intl.Intl.pluralLogic(
      requested,
      locale: localeName,
      other: 'Вы выбрали $requested подарка, но готовых оказалось меньше.',
      many: 'Вы выбрали $requested подарков, но готовых оказалось меньше.',
      few: 'Вы выбрали $requested подарка, но готовых оказалось меньше.',
      one: 'Вы выбрали 1 подарок, но готовых оказалось меньше.',
    );
    return '$_temp0';
  }

  @override
  String get giftSendDownload => 'Скачать';

  @override
  String get giftSendPostFailedTitle => 'Не удалось опубликовать подарок';

  @override
  String get giftSendPostFailedMessage => 'Попробуйте через мгновение.';

  @override
  String get giftQuantityLabel => 'Количество';

  @override
  String get giftQuantityDecrease => 'На один подарок меньше';

  @override
  String get giftQuantityIncrease => 'На один подарок больше';

  @override
  String giftPurchaseTitle(String productName) {
    return 'Подарить $productName';
  }

  @override
  String get giftPurchaseLength => 'Срок подарка';

  @override
  String get giftPurchaseOneYear => '1 год';

  @override
  String get giftPurchaseSixMonths => '6 месяцев';

  @override
  String get giftPurchaseOneMonth => '1 месяц';

  @override
  String giftPurchaseSavePercent(int percent) {
    return 'Скидка $percent%';
  }

  @override
  String giftPurchaseBuyGifts(int count, String total) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Купить $count подарка за $total',
      many: 'Купить $count подарков за $total',
      few: 'Купить $count подарка за $total',
      one: 'Купить 1 подарок за $total',
    );
    return '$_temp0';
  }

  @override
  String get giftPurchaseUnavailable => 'Сейчас подарки недоступны.';

  @override
  String giftChatSendToPerson(int count, String length, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Отправить ваши $count подарка пользователю $name?',
      many: 'Отправить ваши $count подарков пользователю $name?',
      few: 'Отправить ваши $count подарка пользователю $name?',
      one: 'Отправить ваш подарок ($length) пользователю $name?',
    );
    return '$_temp0';
  }

  @override
  String giftChatSendHere(int count, String length) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Отправить ваши $count подарка сюда?',
      many: 'Отправить ваши $count подарков сюда?',
      few: 'Отправить ваши $count подарка сюда?',
      one: 'Отправить ваш подарок ($length) сюда?',
    );
    return '$_temp0';
  }

  @override
  String get giftChatSend => 'Отправить';

  @override
  String get giftChatNotNow => 'Не сейчас';

  @override
  String get giftCsvLength => 'Срок';

  @override
  String get giftCsvLink => 'Ссылка';

  @override
  String get giftCsvRules => 'Кто может получить';

  @override
  String get giftCsvExpires => 'Срок действия ссылки';

  @override
  String get giftCsvStatus => 'Статус';

  @override
  String get giftCsvNotClaimed => 'Ещё не получен';

  @override
  String get giftCsvClaimed => 'Получен';

  @override
  String get giftCsvReady => 'Готов к отправке';

  @override
  String get giftCsvNever => 'Бессрочно';

  @override
  String get premiumMonthly => 'Ежемесячно';

  @override
  String get premiumYearly => 'Ежегодно';

  @override
  String get premiumBuyGift => 'Купить подарок';

  @override
  String get premiumScrollPrompt =>
      'Прокрутите вниз, чтобы увидеть все преимущества Plutonium';

  @override
  String get premiumFreeVsPlutonium => 'Бесплатно или Plutonium';

  @override
  String get premiumFreeColumn => 'Бесплатно';

  @override
  String get premiumGiftBannerOne => 'У вас есть новый подарочный код!';

  @override
  String premiumGiftBannerMany(int count) {
    return 'У вас есть $count новых подарочных кодов!';
  }

  @override
  String get premiumViewGifts => 'Посмотреть подарки';

  @override
  String get premiumReadyToUpgrade => 'Готовы оформить подписку?';

  @override
  String get premiumReadyToBuyGift => 'Готовы купить подарок?';

  @override
  String get premiumManageSubscription => 'Управлять подпиской';

  @override
  String get premiumRedeemGiftCode => 'Активировать подарочный код';

  @override
  String get premiumGiftBadge => 'Подарок';

  @override
  String get premiumCancelSubscriptionTitle => 'Отменить подписку?';

  @override
  String get premiumCancelSubscriptionBody =>
      'Вы сохраните свои преимущества до следующей даты продления, а затем у вас будет 3 дня льготного периода, чтобы повторно подписаться и сохранить историю подписок.';

  @override
  String get premiumCancelSubscriptionConfirm => 'Отменить подписку';

  @override
  String get premiumPurchaseHistoryTitle => 'История покупок';

  @override
  String get premiumPurchaseHistoryDescription =>
      'Ваши последние счета. Чтобы изменить способ оплаты подписки, добавьте или выберите его на портале оплаты и сделайте его основным.';

  @override
  String get premiumManagePaymentMethods => 'Управление способами оплаты';

  @override
  String get premiumSelfServeRefundButton => 'Вернуть последний платёж';

  @override
  String premiumDisclaimerAgreement(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Совершая покупку, вы принимаете <terms>Условия использования</terms> и <privacy>Политику конфиденциальности</privacy>.',
      'terms':
          'Совершая покупку, вы принимаете <terms>Условия использования</terms>.',
      'other':
          'Совершая покупку, вы принимаете <privacy>Политику конфиденциальности</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String premiumDisclaimerAgreementPast(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Совершив покупку, вы приняли <terms>Условия использования</terms> и <privacy>Политику конфиденциальности</privacy>.',
      'terms':
          'Совершив покупку, вы приняли <terms>Условия использования</terms>.',
      'other':
          'Совершив покупку, вы приняли <privacy>Политику конфиденциальности</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String instanceLegalLinksList(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          '<terms>Условия использования</terms> и <privacy>Политика конфиденциальности</privacy>',
      'terms': '<terms>Условия использования</terms>',
      'other': '<privacy>Политика конфиденциальности</privacy>',
    });
    return '$_temp0';
  }

  @override
  String premiumActiveUntil(String date) {
    return 'Активно до $date';
  }

  @override
  String get premiumSubscriptionCanceling => 'Отмена подписки';

  @override
  String premiumCancelsOn(String date) {
    return 'Отмена произойдет $date. Бонусы останутся активны до этого времени.';
  }

  @override
  String get premiumReactivateSubscription => 'Возобновить';

  @override
  String premiumGiftedUntil(String date) {
    return 'Подарено до $date. Автоматически не продлевается.';
  }

  @override
  String get premiumGiftGraceEnded =>
      'Время вашего подарка истекло. Оформите подписку, чтобы сохранить Plutonium.';

  @override
  String get premiumGiftTimeAddedAfterSubscription =>
      'С вас спишутся средства. Оставшееся подарочное время будет добавлено после окончания оплаченного периода, так что оно не пропадет.';

  @override
  String get premiumComparisonFeatureColumn => 'Функция';

  @override
  String get premiumDisclaimerRefund =>
      'Возврат средств можно оформить самостоятельно в течение 3 дней после оплаты, но не чаще одного раза в 30 дней. Возврат средств за подписку отменяет ее. Покупатели из ЕС/ЕЭЗ отказываются от 14-дневного права на отказ при оформлении заказа, чтобы получить немедленный доступ к контенту. Используйте кнопку возврата средств в приложении вместо оспаривания платежа. Оспаривание платежа может привести к безвозвратному ограничению вашего аккаунта. Stripe безопасно обрабатывает платежи. Мы никогда не видим полный номер вашей карты.';

  @override
  String get premiumTermsOfService => 'Условия использования';

  @override
  String get premiumPrivacyPolicy => 'Политика конфиденциальности';

  @override
  String get premiumCheckoutStartFailedTitle =>
      'Не удалось начать оформление заказа';

  @override
  String get premiumCheckoutStartFailedBody =>
      'Что-то пошло не так при запуске оформления заказа. Повторите попытку через минуту.';

  @override
  String get premiumPlanUnavailable =>
      'Этот тариф недоступен. Обратитесь в поддержку.';

  @override
  String get premiumPlanUnavailableSelfHosted =>
      'Этот тариф недоступен. Обратитесь к администраторам этого экземпляра.';

  @override
  String premiumDistributionPriceNote(String percent) {
    return 'Цены в этой версии приложения немного выше, потому что $percent от каждого платежа идут на расходы на его распространение.';
  }

  @override
  String get premiumCompletePaymentTitle => 'Завершить оплату';

  @override
  String get premiumCompletePaymentBody =>
      'Теперь вы перейдете на сайт Stripe для завершения оплаты. Вернитесь в OpenPak после завершения.';

  @override
  String get premiumChoosePaymentMethodTitle => 'Выберите способ оплаты';

  @override
  String get premiumPixPaymentPromptDescription =>
      'Оплатите с помощью Pix automático, чтобы разрешить регулярные списания напрямую с вашего бразильского банковского счета. Или выберите оплату картой, чтобы ввести данные кредитной карты на следующем экране Stripe.';

  @override
  String get premiumUsePix => 'Использовать Pix';

  @override
  String get premiumUpiPaymentPromptDescription =>
      'Оплатите через UPI, чтобы настроить электронное поручение от вашего индийского банка, соответствующее требованиям RBI. Или выберите оплату картой, чтобы ввести данные кредитной карты на следующем экране Stripe.';

  @override
  String get premiumUseUpi => 'Использовать UPI';

  @override
  String get premiumUseCard => 'Использовать карту';

  @override
  String get premiumCustomerPortalOpenFailedTitle =>
      'Не удалось открыть портал оплаты';

  @override
  String get premiumCustomerPortalOpenFailedBody =>
      'Что-то пошло не так при открытии портала оплаты. Повторите попытку через минуту.';

  @override
  String get premiumAlreadyVisionaryTitle => 'Вы уже Visionary';

  @override
  String get premiumAlreadyVisionaryBody =>
      'В Visionary уже есть постоянный доступ, поэтому регулярная подписка не нужна. Вы всё ещё можете покупать подарки для других.';

  @override
  String get premiumExistingSubscriptionTitle => 'Подписка уже оформлена';

  @override
  String get premiumExistingSubscriptionBody =>
      'Мы нашли действующую подписку OpenPak Plutonium для этой учетной записи. Управляйте ею в защищенном портале оплаты, чтобы обновить платежные данные или проверить статус продления. Если вы только что оплатили, подождите минуту и откройте эту страницу снова.';

  @override
  String get premiumPurchasesDisabledTitle => 'Покупки недоступны';

  @override
  String premiumPurchasesDisabledBody(String supportEmail) {
    return 'Покупки для этой учетной записи отключены. Свяжитесь с $supportEmail, если это выглядит неправильно.';
  }

  @override
  String get premiumPurchasesDisabledBodySelfHosted =>
      'Покупки для этой учетной записи отключены. Свяжитесь с администраторами этого экземпляра, если это выглядит неправильно.';

  @override
  String get premiumClaimAccountToPurchase =>
      'Зарегистрируйте аккаунт, чтобы купить OpenPak Plutonium.';

  @override
  String get premiumVerifyEmailToPurchase =>
      'Чтобы купить OpenPak Plutonium, вам нужно подтвердить свою электронную почту.';

  @override
  String get premiumPerkCommunities => 'Сообщества';

  @override
  String get premiumPerkMessageCharacterLimit => 'Лимит символов в сообщении';

  @override
  String get premiumPerkBookmarkedMessages => 'Сообщения в закладках';

  @override
  String get premiumPerkFileUploadSize => 'Размер загружаемого файла';

  @override
  String get premiumPerkUseAnimatedEmojis =>
      'Использовать анимированные эмодзи';

  @override
  String get premiumPerkVideoQuality => 'Качество видео';

  @override
  String get premiumPerkAnimatedAvatarsBanners =>
      'Анимированные аватары и баннеры профиля';

  @override
  String get premiumPerkEarlyAccess => 'Ранний доступ к новым функциям';

  @override
  String get premiumPerkVideoQualityRestricted => '720p/30fps';

  @override
  String get premiumPerkVideoQualityStock => 'До 4K/60fps';

  @override
  String storePlutoniumPriceLine(String monthly, String yearly) {
    return '$monthly или $yearly';
  }

  @override
  String get storePlutoniumPriceOr => 'или';

  @override
  String get storePlutoniumManageHeading => 'Ваша подписка';

  @override
  String get storePlutoniumCompareProfile =>
      'Отдельный профиль для каждого сообщества';

  @override
  String get storePlutoniumCompareBadge => 'Значок подписчика в вашем профиле';

  @override
  String get storePlutoniumCompareBackgrounds =>
      'Фоны для видеозвонков, которые можно сохранить';

  @override
  String get storePlutoniumCompareCommunities =>
      'Сообщества, к которым вы можете присоединиться';

  @override
  String get storePlutoniumCompareCharacters => 'Символов в одном сообщении';

  @override
  String get storePlutoniumCompareBookmarks =>
      'Сообщения, которые можно добавить в закладки';

  @override
  String get storePlutoniumCompareUpload =>
      'Максимальный размер загружаемого файла';

  @override
  String get storePlutoniumCompareSavedMedia =>
      'Медиафайлы, которые можно сохранить на потом';

  @override
  String get storePlutoniumCompareAnimatedEmoji =>
      'Использование анимированных эмодзи в сообщениях';

  @override
  String get storePlutoniumCompareCustomEmoji =>
      'Используйте пользовательские эмодзи и стикеры в любом сообществе';

  @override
  String get storePlutoniumCompareAvatar =>
      'Анимированный аватар и баннер профиля';

  @override
  String get storePlutoniumCompareThemes =>
      'Пользовательские темы для приложения';

  @override
  String get premiumPageTagFootnoteTags =>
      'Вы можете выбрать только такой тег, которого ещё нет у другого пользователя с тем же именем. Регистр в именах пользователей не учитывается, поэтому Mina#4821 и mina#4821 считаются одинаковыми.';

  @override
  String premiumPageTagFootnoteVisionary(String productName) {
    return 'Тег #0000 зарезервирован для участников $productName Visionary.';
  }

  @override
  String get storePlutoniumLearnVisionary => 'Подробнее о Visionary.';

  @override
  String premiumPageSummaryLead(String productName) {
    return 'Подписка поддерживает $productName и открывает';
  }

  @override
  String premiumPageSummaryFiles(String size) {
    return 'Загрузку файлов до $size';
  }

  @override
  String premiumPageSummaryMessages(int count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Сообщения длиной до $countText символов',
      many: 'Сообщения длиной до $countText символов',
      few: 'Сообщения длиной до $countText символов',
      one: 'Сообщения длиной до $countText символа',
    );
    return '$_temp0';
  }

  @override
  String get storePlutoniumHighlightEmoji =>
      'Пользовательские эмодзи и стикеры в любом чате';

  @override
  String get storePlutoniumHighlightProfile =>
      'Анимированный профиль, значок и выбранный 4-значный номер';

  @override
  String get storePlutoniumHighlightCommunityProfile =>
      'Отдельный профиль для каждого сообщества';

  @override
  String get storePlutoniumHighlightsMore => 'И многое другое';

  @override
  String get storePlutoniumRenewsThroughPlay =>
      'Автоматически продлевается через Google Play, пока вы не отмените подписку.';

  @override
  String get storePlutoniumRenewsThroughAppStore =>
      'Автоматически продлевается через App Store, пока вы не отмените подписку.';

  @override
  String get storePlutoniumAppleEula =>
      'Стандартные условия использования Apple (EULA)';

  @override
  String get storePlutoniumRestorePurchases => 'Восстановить покупки';

  @override
  String get storePlutoniumRestoreDone =>
      'Ваша подписка Plutonium восстановлена.';

  @override
  String get storePlutoniumRestoreNothing =>
      'Для этого Apple Account нет подписки Plutonium, которую можно восстановить.';

  @override
  String get storePlutoniumRestoreFailed =>
      'Не удалось восстановить покупки. Попробуйте ещё раз чуть позже.';

  @override
  String get storePlutoniumAlreadySubscribed =>
      'У вас уже есть подписка OpenPak Plutonium.';

  @override
  String get storePlutoniumOwnedByOtherAccount =>
      'Apple Account на этом устройстве уже оплачивает Plutonium для другого аккаунта OpenPak.';

  @override
  String get storePlutoniumClaimFailedTitle => 'Plutonium не добавлен';

  @override
  String get storePlutoniumClaimFailedBody =>
      'App Store подтвердил вашу покупку, но добавить Plutonium к этому аккаунту не удалось. Нажмите «Восстановить покупки», чтобы попробовать снова, или обратитесь в поддержку, если это не поможет.';

  @override
  String get storePlutoniumWaiting =>
      'Покупка получена. Plutonium появится здесь после активации.';

  @override
  String get storePlutoniumApprovalPending =>
      'Ваша покупка ожидает одобрения. Plutonium будет добавлен к вашему аккаунту после одобрения.';

  @override
  String get storePlutoniumLoadFailed =>
      'Не удалось загрузить тарифы Plutonium. Проверьте подключение и попробуйте снова.';

  @override
  String get storePlutoniumRetry => 'Повторить';

  @override
  String premiumPageYearlyPrice(String price) {
    return '$price/год';
  }

  @override
  String premiumPageMonthlyPrice(String price) {
    return '$price/мес.';
  }

  @override
  String premiumPagePriceSaving(int percent) {
    return 'Годовая оплата на $percent% выгоднее помесячной.';
  }

  @override
  String premiumPagePlanSaving(int percent) {
    return 'Скидка $percent%';
  }

  @override
  String get premiumPageSubscribeYearly => 'Оформить на год';

  @override
  String get premiumPageSubscribeMonthly => 'Оформить на месяц';

  @override
  String get premiumPageRedeemGiftCode => 'Активировать подарочный код';

  @override
  String premiumPageGift(String premiumProductName) {
    return 'Подарить $premiumProductName';
  }

  @override
  String premiumPageHeroLead(String premiumProductName, String productName) {
    return '$premiumProductName — основной способ поддержать $productName. Взамен вы получаете повышенные лимиты и несколько дополнительных возможностей для своего аккаунта.';
  }

  @override
  String premiumPagePremiumInfoLink(String premiumProductName) {
    return 'Подробнее о $premiumProductName';
  }

  @override
  String premiumPageMemberThanks(String premiumProductName) {
    return 'У вас есть подписка $premiumProductName. Спасибо за поддержку независимой платформы для общения.';
  }

  @override
  String premiumPageMember(String premiumProductName) {
    return 'У вас есть подписка $premiumProductName.';
  }

  @override
  String premiumPageGiftedThanks(String premiumProductName, String date) {
    return 'Кто-то подарил вам $premiumProductName. Ваши преимущества действуют до $date.';
  }

  @override
  String premiumPageLapsed(String premiumProductName) {
    return 'Срок действия ваших преимуществ $premiumProductName истёк. Оформите подписку снова, чтобы вернуть их.';
  }

  @override
  String get premiumPageGrace =>
      'Не удалось продлить вашу подписку. Обновите способ оплаты, чтобы сохранить преимущества.';

  @override
  String premiumPageGiftGrace(String premiumProductName) {
    return 'Подаренный срок действия закончился. Оформите подписку, чтобы сохранить $premiumProductName.';
  }

  @override
  String get premiumPageAboutCompany =>
      'OpenPak создаётся OpenPak Platform AB — небольшой независимой компанией из Швеции. У нас нет венчурного капитала, и мы не планируем его привлекать. OpenPak существует благодаря людям, которые им пользуются и решают его поддержать.';

  @override
  String get premiumPageAboutFounderRole => 'Создатель OpenPak';

  @override
  String premiumPageAboutLink(String productName, String premiumProductName) {
    return 'Зачем $productName нужен $premiumProductName';
  }

  @override
  String premiumPageAddsTitle(String premiumProductName) {
    return 'Что добавляет $premiumProductName';
  }

  @override
  String premiumPageShowcaseStream(String resolution, String fps) {
    return 'Демонстрация экрана до $resolution при $fps FPS';
  }

  @override
  String premiumPageShowcaseStreamIos(String resolution, String fps) {
    return 'Демонстрация экрана до $resolution при $fps FPS в приложении для компьютера';
  }

  @override
  String premiumPageShowcaseUpload(String size) {
    return 'Отправка файлов до $size';
  }

  @override
  String premiumPageStreamBadge(String resolution, String fps) {
    return '$resolution $fps FPS';
  }

  @override
  String premiumPageVideoQualityValue(String resolution, String fps) {
    return '$resolution, $fps FPS';
  }

  @override
  String get premiumPagePerkCustomTag =>
      'Выбор 4-значного номера после имени пользователя';

  @override
  String get premiumPagePerkScreenShare => 'Качество демонстрации экрана';

  @override
  String get premiumPagePerkCamera => 'Качество камеры';

  @override
  String get premiumPagePerkEntranceSound =>
      'Звук входа, который проигрывается при подключении к голосовому каналу';

  @override
  String get premiumPageTagFootnoteMarker => 'Сноска о пользовательских тегах';

  @override
  String get premiumPageFreeTitle => 'Бесплатно для всех';

  @override
  String get premiumPageFreeAccountTitle => 'Ваш аккаунт';

  @override
  String get premiumPageFreeCommunityTitle => 'Каждое сообщество';

  @override
  String premiumPageFreeCommunities(int count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'До $countText сообществ',
      many: 'До $countText сообществ',
      few: 'До $countText сообществ',
      one: 'До $countText сообщества',
    );
    return '$_temp0';
  }

  @override
  String premiumPageFreeMessageLength(int count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Сообщения длиной до $countText символов',
      many: 'Сообщения длиной до $countText символов',
      few: 'Сообщения длиной до $countText символов',
      one: 'Сообщения длиной до $countText символа',
    );
    return '$_temp0';
  }

  @override
  String get premiumPageFreeCalls =>
      'Голосовые и видеозвонки, демонстрация экрана';

  @override
  String premiumPageFreeEmojis(int count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText пользовательских эмодзи',
      many: '$countText пользовательских эмодзи',
      few: '$countText пользовательских эмодзи',
      one: '$countText пользовательский эмодзи',
    );
    return '$_temp0';
  }

  @override
  String premiumPageFreeStickers(int count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText стикера',
      many: '$countText стикеров',
      few: '$countText стикера',
      one: '$countText стикер',
    );
    return '$_temp0';
  }

  @override
  String get premiumPageFreeRoleIcons => 'Значки ролей';

  @override
  String get premiumPageFreeAnimatedIcon => 'Анимированный значок и баннер';

  @override
  String premiumPageFreeRoles(int count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText роли',
      many: '$countText ролей',
      few: '$countText роли',
      one: '$countText роль',
    );
    return '$_temp0';
  }

  @override
  String premiumPageFreeChannels(int count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText канала',
      many: '$countText каналов',
      few: '$countText канала',
      one: '$countText канал',
    );
    return '$_temp0';
  }

  @override
  String premiumPageFreeNoBoosts(String premiumProductName) {
    return 'Никаких бустов нет. $premiumProductName влияет только на ваш собственный аккаунт.';
  }

  @override
  String premiumPageSupportTitle(String productName) {
    return 'Другие способы поддержать $productName';
  }

  @override
  String premiumPageSupportLead(String productName) {
    return 'Если для вас важнее всего открытый исходный код и самостоятельный хостинг, отличный способ поддержать $productName — это Operator Pass и пожертвования.';
  }

  @override
  String get premiumPageOperatorPassBody =>
      'Единоразовая покупка с номерным сертификатом.';

  @override
  String get premiumPageDonateTitle => 'Пожертвовать';

  @override
  String get premiumPageDonateBody =>
      'Любая сумма — разово, каждый месяц или каждый год.';

  @override
  String premiumPageClosing(String productName) {
    return 'Если вы решите поддержать $productName — спасибо вам.';
  }

  @override
  String get premiumPageClosingGift =>
      'Оставшееся подаренное время будет добавлено после оплаченного периода.';

  @override
  String get storePlutoniumVisionaryStatus =>
      'Visionary уже включает постоянный доступ, поэтому регулярная подписка не требуется.';

  @override
  String get userSettingsNavPrivacyDashboard => 'Панель конфиденциальности';

  @override
  String get userSettingsNavAuthorizedApps => 'Авторизованные приложения';

  @override
  String get userSettingsNavBlockedUsers => 'Заблокированные пользователи';

  @override
  String get userSettingsNavLinkedDevices => 'Связанные устройства';

  @override
  String get userSettingsNavConnections => 'Подключения';

  @override
  String get userSettingsNavLookAndFeel => 'Внешний вид';

  @override
  String get userSettingsNavAccessibility => 'Специальные возможности';

  @override
  String get userSettingsNavChat => 'Чат';

  @override
  String get userSettingsNavAudioAndVideo => 'Аудио и видео';

  @override
  String get userSettingsNavShortcuts => 'Быстрые клавиши';

  @override
  String get audioAndVideoAudioSectionTitle => 'Аудио';

  @override
  String get audioAndVideoAudioSectionDescription =>
      'Настройте микрофон, динамики и параметры обработки голоса.';

  @override
  String get audioAndVideoVideoSectionTitle => 'Видео';

  @override
  String get audioAndVideoVideoSectionDescription =>
      'Настройте качество камеры и демонстрации экрана.';

  @override
  String get audioAndVideoInCallBehaviorSectionTitle =>
      'Поведение во время звонка';

  @override
  String get audioAndVideoInCallBehaviorSectionDescription =>
      'Управлять запросами на подтверждение во время голосовых и видеозвонков.';

  @override
  String get audioAndVideoInputAndOutputTitle => 'Ввод и вывод';

  @override
  String get audioAndVideoInputDeviceLabel => 'Устройство ввода';

  @override
  String get audioAndVideoOutputDeviceLabel => 'Устройство вывода';

  @override
  String get audioAndVideoDefaultDeviceLabel => 'По умолчанию';

  @override
  String get audioAndVideoUseSpeakerLabel => 'Использовать динамик';

  @override
  String get audioAndVideoUseSpeakerDescription =>
      'Когда выключено, звук воспроизводится через динамик телефона или подключенные наушники.';

  @override
  String get audioAndVideoInputVolumeLabel => 'Громкость ввода';

  @override
  String get audioAndVideoOutputVolumeLabel => 'Громкость вывода';

  @override
  String get audioAndVideoVoiceProcessingSectionTitle => 'Обработка голоса';

  @override
  String get audioAndVideoFocusedVoiceLabel => 'Фокусировка на голосе';

  @override
  String get audioAndVideoFocusedVoiceDescription =>
      'Рекомендуется. Очищает звук микрофона для чёткой речи.';

  @override
  String get audioAndVideoDirectInputLabel => 'Прямой ввод';

  @override
  String get audioAndVideoDirectInputDescription =>
      'Отправляет ваш звук без изменений. Лучший вариант, если вы используете внешние аудиопрограммы.';

  @override
  String get audioAndVideoCustomProfileLabel => 'Пользовательский';

  @override
  String get audioAndVideoCustomProfileDescription =>
      'Настройте каждый параметр самостоятельно: шумоподавление, эхоподавление и усиление.';

  @override
  String get audioAndVideoNoiseSuppressionSectionTitle => 'Подавление шума';

  @override
  String get audioAndVideoNoiseSuppressionNoneLabel => 'Нет';

  @override
  String get audioAndVideoEchoCancellationLabel => 'Эхоподавление';

  @override
  String get audioAndVideoAutomaticGainControlLabel =>
      'Автоматическая регулировка усиления';

  @override
  String get audioAndVideoAutoGainControlDescription =>
      'Выравнивает громкость микрофона, чтобы вас не было слышно слишком тихо.';

  @override
  String get audioAndVideoNoiseSuppressionGateLabel => 'Шумоподавитель (порог)';

  @override
  String get audioAndVideoNoiseSuppressionNoneDescription =>
      'Сохраняет весь фоновый шум.';

  @override
  String get audioAndVideoNoiseSuppressionStandardDescription =>
      'Уменьшает постоянные шумы, например шум вентиляторов.';

  @override
  String get audioAndVideoNoiseSuppressionGateDescription =>
      'Отключает микрофон, когда вы молчите. Не убирает шум во время речи.';

  @override
  String get audioAndVideoNoiseSuppressionRnnoiseDescription =>
      'Рекомендуется. Убирает шумы вроде набора текста и вентиляторов во время речи.';

  @override
  String audioAndVideoNoiseSuppressionFallback(
    String requested,
    String effective,
  ) {
    return 'Не удалось запустить $requested. Вместо этого используется $effective.';
  }

  @override
  String get audioAndVideoEchoCancellationDescription =>
      'Предотвращает попадание звука из динамиков обратно в микрофон.';

  @override
  String get voiceAudioProcessingDirectInput =>
      'Обработка звука (прямой ввод, без обработки)';

  @override
  String get voiceAudioProcessingFocusedVoice =>
      'Обработка звука (фокус на голосе)';

  @override
  String get voiceAudioProcessingCustomEnhanced =>
      'Обработка звука (пользовательская, усиленная)';

  @override
  String get voiceAudioProcessingCustom => 'Обработка звука (пользовательская)';

  @override
  String get voiceAudioProcessingCustomNoSuppression =>
      'Обработка звука (пользовательская, без шумоподавления)';

  @override
  String audioAndVideoExternalProcessorWarning(String processor) {
    return 'Похоже, вы используете $processor. Наложение обработки OpenPak поверх него может вызывать «качку» звука или искажения. Прямой ввод передаёт звук без изменений.';
  }

  @override
  String get audioAndVideoSwitchToDirectInput => 'Переключиться на прямой ввод';

  @override
  String get audioAndVideoMicTestSectionTitle => 'Тест микрофона';

  @override
  String get audioAndVideoMicTestStartLabel => 'Начать проверку микрофона';

  @override
  String get audioAndVideoMicTestStopLabel => 'Остановить проверку микрофона';

  @override
  String get audioAndVideoCameraLabel => 'Камера';

  @override
  String get audioAndVideoMirrorCameraLabel => 'Зеркальное отображение камеры';

  @override
  String get audioAndVideoCameraQualitySectionTitle => 'Качество камеры';

  @override
  String get audioAndVideoCameraQuality480pLabel => '480p';

  @override
  String get audioAndVideoCameraQuality720pLabel => '720p';

  @override
  String get audioAndVideoCameraQuality1080pLabel => '1080p';

  @override
  String get audioAndVideoScreenShareQualitySectionTitle =>
      'Качество демонстрации экрана';

  @override
  String get audioAndVideoFrameRateSectionTitle => 'Частота кадров';

  @override
  String get audioAndVideoFrameRate15Label => '15 кадр/с';

  @override
  String get audioAndVideoFrameRate30Label => '30 кадр/с';

  @override
  String get audioAndVideoFrameRate60Label => '60 кадров/с';

  @override
  String get audioAndVideoFrameRate120Label => '120 FPS';

  @override
  String get audioAndVideoQuality1440pLabel => '1440p';

  @override
  String get audioAndVideoQualitySourceLabel => 'Исходное';

  @override
  String get audioAndVideoStreamingModeSectionTitle => 'Режим трансляции';

  @override
  String get audioAndVideoStreamingModeGaming => 'Игры';

  @override
  String get audioAndVideoStreamingModeScreenShare => 'Экран';

  @override
  String get audioAndVideoStreamingModeCustom => 'Свой';

  @override
  String audioAndVideoStreamingModeGamingDescription(
    int frameRate,
    String resolution,
  ) {
    return 'Плавные $frameRate FPS в разрешении до $resolution';
  }

  @override
  String audioAndVideoStreamingModeScreenShareDescription(
    String resolution,
    int frameRate,
  ) {
    return 'Чёткий текст до $resolution, $frameRate FPS';
  }

  @override
  String get audioAndVideoStreamingModeCustomDescription =>
      'Настройте параметры вручную';

  @override
  String audioAndVideoScreenSharePresetOwned(String preset) {
    return 'Задаётся пресетом «$preset». Выбор значения здесь переключит режим на «Свой».';
  }

  @override
  String audioAndVideoScreenShareSavedNeedsPremium(
    String savedResolution,
    int savedFrameRate,
    String premiumProductName,
    String resolution,
    int frameRate,
  ) {
    return 'Для сохранённого качества $savedResolution при $savedFrameRate FPS требуется $premiumProductName, поэтому используется $resolution при $frameRate FPS.';
  }

  @override
  String get audioAndVideoScreenShareGroupTitle => 'Демонстрация экрана';

  @override
  String audioAndVideoScreenShareUpsellTitle(String premiumProductName) {
    return 'Откройте HD-демонстрацию экрана с $premiumProductName';
  }

  @override
  String get audioAndVideoScreenShareUpsellDescription =>
      'Делитесь экраном в Full HD (1080p), Quad HD (1440p) или в исходном разрешении с частотой до 60 FPS.';

  @override
  String get audioAndVideoScreenShareUpsellDescriptionMobile =>
      'Делитесь экраном в 1080p в мобильном приложении, а в Quad HD (1440p) или исходном разрешении до 60 FPS — в приложении для компьютера.';

  @override
  String audioAndVideoGetPremium(String premiumProductName) {
    return 'Получить $premiumProductName';
  }

  @override
  String get audioAndVideoAdvancedVideoSettingsLabel =>
      'Расширенные настройки видео';

  @override
  String get audioAndVideoOpenAdvancedMediaSettings =>
      'Открыть расширенные настройки медиа';

  @override
  String audioAndVideoHighFrameRateRequiresPremium(String premiumProductName) {
    return 'Частота кадров выше 30 FPS требует $premiumProductName';
  }

  @override
  String audioAndVideoInstanceScreenShareLimit(
    String resolution,
    int frameRate,
  ) {
    return 'Этот сервер сейчас ограничивает демонстрацию экрана до $resolution при $frameRate FPS.';
  }

  @override
  String get audioAndVideoIosScreenShareLimit =>
      'Демонстрация экрана на iOS ограничена разрешением 1080p.';

  @override
  String get audioAndVideoScreenShareBitrateLabel => 'Битрейт';

  @override
  String get audioAndVideoScreenShareBitrateDescription =>
      'В режиме «Автоматически» битрейт подбирается под разрешение и частоту кадров. Более высокие значения делают быстрое движение чётче, но требуют больше исходящей скорости.';

  @override
  String get audioAndVideoScreenShareBitrateAutomatic => 'Автоматически';

  @override
  String audioAndVideoScreenShareBitrateMbps(String bitrate) {
    return '$bitrate Мбит/с';
  }

  @override
  String get audioAndVideoSkipHideOwnCameraConfirmLabel =>
      'Не спрашивать при скрытии моей камеры';

  @override
  String get audioAndVideoSkipHideOwnScreenshareConfirmLabel =>
      'Не спрашивать при скрытии моего экрана';

  @override
  String get userSettingsNavNotifications => 'Уведомления';

  @override
  String get notificationsGeneralSectionTitle => 'Общие';

  @override
  String get notificationsEnableNotificationsLabel => 'Включить уведомления';

  @override
  String notificationsEnableNotificationsDescription(String productName) {
    return 'Получайте уведомления о новых сообщениях. Возможно, вам потребуется разрешить уведомления для $productName в настройках вашего устройства. Чтобы настроить уведомления для отдельных каналов или сообществ, откройте настройки уведомлений из меню сообщества.';
  }

  @override
  String get notificationsEnableDesktopNotificationsLabel =>
      'Включить уведомления на компьютере';

  @override
  String get notificationsEnableDesktopNotificationsDescription =>
      'Использует центр уведомлений ОС. Чтобы настроить уведомления для отдельного канала или сообщества, нажмите правой кнопкой мыши на значок сообщества и откройте настройки уведомлений.';

  @override
  String get notificationsPushInactiveTimeoutLabel =>
      'Время ожидания неактивности для push-уведомлений';

  @override
  String notificationsPushInactiveTimeoutDescription(String productName) {
    return '$productName не отправляет push-уведомления на мобильные устройства, пока вы за компьютером. Выберите, сколько времени вы должны быть неактивны на компьютере, прежде чем начнёте получать push-уведомления.';
  }

  @override
  String notificationsPushInactiveTimeoutOneMinute(int oneMinute) {
    return '$oneMinute минута';
  }

  @override
  String notificationsPushInactiveTimeoutMinutes(int minutes) {
    return '$minutes мин';
  }

  @override
  String get notificationsMentionPreferenceSectionTitle =>
      'Настройка упоминаний';

  @override
  String get notificationsReplyMentionPreferenceAriaLabel =>
      'Настройки упоминаний в ответах';

  @override
  String get notificationsMentionNoPreferenceName => 'Без предпочтений';

  @override
  String get notificationsMentionNoPreferenceBody =>
      'Собеседники сами решают, @упоминать ли вас при ответе.';

  @override
  String get notificationsMentionPreferMentionName => 'С @упоминанием';

  @override
  String get notificationsMentionPreferMentionBody =>
      'В ответах по умолчанию используется @упоминание. Собеседники могут отключить его без предупреждения.';

  @override
  String get notificationsMentionPreferMentionWarnName =>
      'Предпочитать @упоминания, с предупреждением';

  @override
  String get notificationsMentionPreferMentionWarnBody =>
      'В ответах по умолчанию используется @упоминание. На кнопке @ отображается замок, а перед отключением запрашивается подтверждение.';

  @override
  String get notificationsMentionPreferNoMentionName => 'Без @упоминания';

  @override
  String get notificationsMentionPreferNoMentionBody =>
      'В ответах по умолчанию нет @упоминания. Собеседники могут включить его без предупреждения.';

  @override
  String get notificationsMentionPreferNoMentionWarnName =>
      'Предпочитать ответы без @упоминаний, с предупреждением';

  @override
  String get notificationsMentionPreferNoMentionWarnBody =>
      'В ответах по умолчанию нет @упоминания. На кнопке @ отображается замок, а перед включением запрашивается подтверждение.';

  @override
  String get notificationsMentionPreferenceSearchWarning => 'Предупреждение';

  @override
  String get notificationsMentionPreferenceSearchLock => 'Замок';

  @override
  String get notificationsTtsSectionTitle => 'Озвучивание уведомлений';

  @override
  String get notificationsTtsEnableCommandLabel =>
      'Включить воспроизведение речи /tts';

  @override
  String get notificationsTtsEnableCommandDescription =>
      'Разрешить /tts зачитывать ваши сообщения вслух. Если настройка выключена, такие команды остаются обычным текстом.';

  @override
  String get notificationsTtsAccessibilityLinkPrefix =>
      'Настройте скорость воспроизведения в ';

  @override
  String get notificationsTtsAccessibilityLinkLabel =>
      'Специальные возможности';

  @override
  String get notificationsTtsAccessibilityLinkSuffix => '.';

  @override
  String get notificationsTtsAutoNarrationTitle =>
      'Автоматическое озвучивание сообщений';

  @override
  String get notificationsTtsAutoNarrationDescription =>
      'Преобразует входящий контент в речь, независимо от того, отправлен ли он через /tts.';

  @override
  String get notificationsTtsModeAllChannelsName => 'Все каналы';

  @override
  String get notificationsTtsModeAllChannelsDescription =>
      'Озвучивать все входящие сообщения, независимо от того, какой канал открыт.';

  @override
  String get notificationsTtsModeCurrentChannelName => 'Только активный канал';

  @override
  String get notificationsTtsModeCurrentChannelDescription =>
      'Озвучивает только тот канал, который вы просматриваете. Озвучивание следует за вами при переключении между каналами.';

  @override
  String get notificationsTtsModeNeverName => 'Не озвучивать автоматически';

  @override
  String get notificationsTtsModeNeverDescription =>
      'Молчать, пока кто-нибудь не запустит /tts вручную.';

  @override
  String get notificationsTtsModeAriaLabel => 'Озвучивать все сообщения';

  @override
  String get notificationsSoundsSectionTitle => 'Звуки';

  @override
  String get notificationsMasterVolumeLabel => 'Общая громкость';

  @override
  String get notificationsMasterVolumeDescription =>
      'Устанавливает общую громкость для всех звуковых эффектов. Индивидуальные настройки звуков будут игнорировать эту опцию.';

  @override
  String get notificationsResetToDefaultVolume =>
      'Сбросить громкость до стандартной';

  @override
  String get notificationsDisableAllSoundsLabel =>
      'Отключить все звуки уведомлений';

  @override
  String get notificationsDisableAllSoundsDescription =>
      'Ваши текущие настройки звуков уведомлений будут сохранены.';

  @override
  String get notificationsSoundCooldownLabel =>
      'Тихий режим для повторных сообщений';

  @override
  String get notificationsSoundCooldownDescription =>
      'Звук проигрывается только для первого сообщения в беседе. Следующие вскоре сообщения приходят без звука, пока вы не откроете беседу. Когда приложение открыто, сообщения с вашим упоминанием всегда сопровождаются звуком.';

  @override
  String get notificationsSoundCooldownDurationLabel =>
      'Не воспроизводить звук в течение';

  @override
  String get notificationsShowMoreSoundEffects =>
      'Показать больше звуковых эффектов';

  @override
  String get notificationsShowFewerSoundEffects =>
      'Показать меньше звуковых эффектов';

  @override
  String get notificationsPreviewSound => 'Предпросмотр звука';

  @override
  String get notificationsPerSoundVolumeTitle => 'Громкость отдельных звуков';

  @override
  String get notificationsPerSoundVolumeDescription =>
      'Установите пользовательскую громкость для отдельных звуков. Звуки без индивидуальных настроек будут использовать общую громкость.';

  @override
  String notificationsPerSoundVolumeOverrideDescription(int overrideCount) {
    return 'Активных пользовательских настроек громкости звуков: $overrideCount.';
  }

  @override
  String notificationsFollowingMasterVolume(int effectiveValue) {
    return 'Как в основных настройках • $effectiveValue%';
  }

  @override
  String notificationsResetSoundToMasterVolume(String label) {
    return 'Сбросить $label до общей громкости';
  }

  @override
  String get notificationsResetAllOverrides =>
      'Сбросить все индивидуальные настройки';

  @override
  String notificationsMuteSound(String label) {
    return 'Отключить звук для $label';
  }

  @override
  String notificationsUnmuteSound(String label) {
    return 'Включить звук для $label';
  }

  @override
  String get notificationsSoundMessage =>
      'Уведомления о сообщениях в сообществах';

  @override
  String get notificationsSoundDirectMessage =>
      'Уведомления о личных сообщениях';

  @override
  String get notificationsSoundSameChannelMessage =>
      'Уведомления о сообщениях текущего канала';

  @override
  String get notificationsSoundMute => 'Отключение микрофона';

  @override
  String get notificationsSoundUnmute => 'Включение микрофона';

  @override
  String get notificationsSoundDeaf => 'Отключение звука';

  @override
  String get notificationsSoundUndeaf => 'Включение звука';

  @override
  String get notificationsSoundUserJoin =>
      'Пользователь присоединяется к каналу';

  @override
  String get notificationsSoundUserLeave => 'Пользователь покидает канал';

  @override
  String get notificationsSoundUserMove => 'Пользователь переместил канал';

  @override
  String get notificationsSoundViewerJoin =>
      'Зритель присоединяется к трансляции';

  @override
  String get notificationsSoundViewerLeave => 'Зритель покидает трансляцию';

  @override
  String get notificationsSoundVoiceDisconnect =>
      'Голосовое соединение прервано';

  @override
  String get notificationsSoundIncomingRing => 'Входящий звонок';

  @override
  String get notificationsSoundCameraOn => 'Камера включена';

  @override
  String get notificationsSoundCameraOff => 'Камера выключена';

  @override
  String get notificationsSoundScreenShareStart => 'Начало демонстрации экрана';

  @override
  String get notificationsSoundScreenShareStop =>
      'Остановка демонстрации экрана';

  @override
  String get notificationsAfkTimeoutSyncFailed =>
      'Не удалось обновить время ожидания push-уведомлений. Попробуйте снова.';

  @override
  String get notificationsMentionPreferenceSyncFailed =>
      'Не удалось обновить настройки упоминаний. Попробуйте снова.';

  @override
  String get notificationsPermissionDeniedTitle => 'Уведомления заблокированы';

  @override
  String get notificationsEnableNotificationsPermissionDenied =>
      'Не удалось включить уведомления. Разрешите доступ к уведомлениям, чтобы продолжить.';

  @override
  String get notificationsPushDeliveryProviderLabel => 'Пуш-провайдер';

  @override
  String get notificationsPushDeliveryDistributorLabel => 'Дистрибьютор';

  @override
  String get notificationsPushDeliveryDistributorNone => 'Не выбран';

  @override
  String get notificationsPushDeliveryDistributorSheetTitle =>
      'Выберите дистрибьютор';

  @override
  String get notificationsPushDeliveryDistributorPickAccessibility =>
      'Изменить пуш-дистрибьютор';

  @override
  String get notificationsPushDeliveryGatewayLabel => 'Шлюз';

  @override
  String get notificationsPushDeliveryBackgroundLabel => 'Фоновая доставка';

  @override
  String get notificationsPushDeliveryBackgroundRestricted => 'Ограничена';

  @override
  String get notificationsPushDeliveryBackgroundAllowAccessibility =>
      'Фоновая доставка ограничена. Разрешите OpenPak работу в фоне, чтобы уведомления приходили вовремя';

  @override
  String get notificationsPushDeliveryRelayLabel => 'Ретранслятор OpenPak Push';

  @override
  String get notificationsPushDeliveryRelayInUse => 'Используется';

  @override
  String get notificationsPushDeliveryRelayOff => 'Выкл';

  @override
  String get notificationsPushDeliveryRelayNotUsed => 'Не используется';

  @override
  String get notificationsPushRelaySectionTitle =>
      'Ретранслятор push-уведомлений';

  @override
  String notificationsPushRelaySectionDescription(String pushProvider) {
    return '$pushProvider доставляет push-уведомления только через свой сервис, поэтому уведомления для этого устройства идут через ретранслятор OpenPak.';
  }

  @override
  String get notificationsPushRelayConsentLabel =>
      'Использовать push-ретранслятор OpenPak';

  @override
  String get notificationsPushRelayConsentDescription =>
      'Если отключить, регистрация push для этого устройства будет удалена и устройство перестанет получать уведомления.';

  @override
  String get pushRelayConsentTitle => 'Ретранслятор push-уведомлений';

  @override
  String pushRelayConsentDescription(String pushProvider) {
    return '$pushProvider доставляет push-уведомления только через свой сервис, поэтому уведомления для этого устройства идут через ретранслятор OpenPak.';
  }

  @override
  String get pushRelayConsentNoticePrefix => 'Примите ';

  @override
  String get pushRelayConsentNoticeLink =>
      'уведомление о конфиденциальности push-ретранслятора';

  @override
  String get pushRelayConsentNoticeSuffix =>
      ', чтобы включить push-уведомления на этом устройстве. Принять нужно один раз для каждого устройства.';

  @override
  String get pushRelayConsentAgree => 'Принять и продолжить';

  @override
  String get pushRelayConsentDecline => 'Не сейчас';

  @override
  String pushRelayConsentDeclinedToast(String settingLabel) {
    return 'Push-уведомления для этого аккаунта на этом устройстве остаются отключёнными. Вы можете включить их позже с помощью параметра «$settingLabel» в настройках уведомлений.';
  }

  @override
  String get pushRelayConsentDeclinedToastAction => 'Открыть настройки';

  @override
  String get userSettingsNavLanguageAndTime => 'Язык и время';

  @override
  String get languageAndTimeLanguageSectionTitle => 'Язык интерфейса';

  @override
  String get languageAndTimeLanguageSectionDescription =>
      'Выберите язык, который будет использоваться во всем приложении';

  @override
  String get languageAndTimeTimeFormatSectionTitle => 'Формат времени';

  @override
  String get languageAndTimeTimeFormatSectionDescription =>
      'Выберите формат времени в приложении';

  @override
  String get languageAndTimeTimeFormatSelectionLabel => 'Выбор формата времени';

  @override
  String get languageAndTimeTimeFormatAuto => 'Авто';

  @override
  String get languageAndTimeTimeFormat12Hour => '12-часовой';

  @override
  String get languageAndTimeTimeFormat24Hour => '24-часовой';

  @override
  String languageAndTimeTimeFormatAppLanguage(String format) {
    return 'Формат времени языка приложения: $format';
  }

  @override
  String languageAndTimeTimeFormatSystemLocale(String format) {
    return 'Формат времени системы: $format';
  }

  @override
  String get languageAndTimeUseSystemLocaleForTimeFormat =>
      'Использовать региональные настройки системы для формата времени';

  @override
  String get languageAndTimeTimeFormatSyncFailed =>
      'Не удалось обновить формат времени';

  @override
  String get userSettingsNavDefaultApps => 'Приложения по умолчанию';

  @override
  String get defaultAppsWebBrowserSectionTitle => 'Веб-браузер';

  @override
  String get defaultAppsWebBrowserSectionDescription =>
      'Выберите браузер, который будет открывать ссылки при нажатии.';

  @override
  String get defaultAppsWebBrowserNativeAppNote =>
      'Если для сайта установлено приложение, ссылки будут открываться в нём в первую очередь.';

  @override
  String get defaultAppsWebBrowserInApp => 'Встроенный браузер';

  @override
  String get defaultAppsWebBrowserExternal => 'Внешний браузер';

  @override
  String get userSettingsNavAppIcon => 'Значок приложения';

  @override
  String get appIconSectionTitle => 'Значок приложения';

  @override
  String get appIconSectionDescription =>
      'Выберите значок, который будет отображаться на главном экране.';

  @override
  String get appIconSectionDescriptionAndroid =>
      'Выберите значок, который будет отображаться на главном экране. При смене значка приложение перезапустится.';

  @override
  String get appIconAndroidChangeTitle => 'Изменить значок приложения?';

  @override
  String get appIconAndroidChangeDescription =>
      'OpenPak перезапустится, чтобы применить новый значок на главном экране.';

  @override
  String get appIconAndroidChangeConfirm => 'Изменить значок';

  @override
  String get appIconOptionDefault => 'По умолчанию';

  @override
  String get appIconOptionStarfield => 'Звездное поле';

  @override
  String get appIconOptionSweden => 'Швеция';

  @override
  String get appIconOptionGreyscale => 'Оттенки серого';

  @override
  String get appIconOptionRainbow => 'Радуга';

  @override
  String get appIconOptionWaves => 'Волны';

  @override
  String get appIconOptionChromaticAberration => 'Хроматическая аберрация';

  @override
  String get appIconOptionDefaultBrutalist => 'Брутализм';

  @override
  String get appIconOptionGreyscaleBrutalist => 'Брутализм в оттенках серого';

  @override
  String get appIconUnsupported =>
      'Изменение значка приложения недоступно на этом устройстве.';

  @override
  String get userSettingsNavAdvanced => 'Дополнительно';

  @override
  String get advancedPerformanceReportingTitle => 'Отчеты о производительности';

  @override
  String get advancedCrashReportingSectionDescription =>
      'Помогите OpenPak исправлять ошибки в этом приложении, отправляя данные о сбоях и производительности. По умолчанию эта функция выключена.';

  @override
  String get advancedPerformanceReportingLabel =>
      'Отправлять отчеты о сбоях и производительности';

  @override
  String get advancedCrashReportingDescription =>
      'Отчеты отправляются в систему отслеживания ошибок OpenPak, даже если вы вошли в другой экземпляр. Они привязаны к случайному ID этой установки и не содержат ID вашего аккаунта, названий экземпляров и содержимого сообщений.';

  @override
  String get observabilityReportingConsentTitle => 'Помогите исправить сбои';

  @override
  String get observabilityReportingConsentSubtitle =>
      'OpenPak неожиданно закрылся. Отправка отчёта о сбое помогает нам быстрее найти и исправить проблему.';

  @override
  String get observabilityReportingConsentBody =>
      'Отчёты содержат журналы сбоев, ошибки, данные о производительности, время выполнения сетевых запросов, а также экраны и нажатия, которые привели к проблеме, и привязаны к случайному ID этой установки. Они никогда не содержат текст сообщений и отправляются только в собственную систему отслеживания ошибок OpenPak. Вы можете отключить это в любой момент.';

  @override
  String observabilityReportingConsentEnableLater(String reportingToggle) {
    return 'Чтобы включить позже, откройте Настройки → Дополнительно → $reportingToggle.';
  }

  @override
  String get observabilityReportingConsentAgree => 'Отправлять отчеты о сбоях';

  @override
  String get observabilityReportingConsentDecline => 'Больше не спрашивать';

  @override
  String get observabilityReportingConsentNotNow => 'Не сейчас';

  @override
  String get advancedSettingsConfigure => 'Настроить';

  @override
  String get advancedSettingsCategoryPrivacy => 'Конфиденциальность';

  @override
  String get advancedSettingsCategoryAppearance => 'Внешний вид';

  @override
  String get advancedSettingsCategoryAccessibility => 'Специальные возможности';

  @override
  String get advancedSettingsCategoryChat => 'Чат';

  @override
  String get advancedSettingsCategoryMedia => 'Медиа';

  @override
  String get advancedSettingsCategoryVoice => 'Голосовой';

  @override
  String get advancedSettingsCategoryDeveloper => 'Разработчик';

  @override
  String get advancedSettingEnableTextSelectionLabel =>
      'Включить выделение текста';

  @override
  String get advancedSettingEnableTextSelectionDescription =>
      'Разрешить выделение текста в приложении';

  @override
  String get advancedSettingVideoSeekThumbnailsLabel =>
      'Включить миниатюры для навигации по видео';

  @override
  String get advancedSettingVideoSeekThumbnailsDescription =>
      'Миниатюра или текущий кадр при перемотке видео';

  @override
  String get advancedSettingHapticFeedbackLabel => 'Тактильная отдача';

  @override
  String get advancedSettingHapticFeedbackDescription =>
      'Виброотклик при нажатиях и действиях. Не синхронизируется между устройствами.';

  @override
  String get advancedSettingShowNekoLabel => 'Показывать Неко';

  @override
  String get advancedSettingShowNekoDescription =>
      'Кот Неко, который гоняется за курсором';

  @override
  String get advancedSettingShowNekoDescriptionTouch =>
      'Показывать Нэко во вводе чата';

  @override
  String get advancedSettingMobileSplashZoomAnimationLabel =>
      'Анимация масштабирования при запуске';

  @override
  String get advancedSettingMobileSplashZoomAnimationDescription =>
      'Уменьшать логотип при выходе из заставки';

  @override
  String get advancedSettingSplashQuotesLabel => 'Цитаты на экране загрузки';

  @override
  String get advancedSettingSplashQuotesDescription =>
      'Показывать случайную цитату на экране загрузки. Не синхронизируется между устройствами.';

  @override
  String get advancedSettingKeyboardHintsLabel => 'Подсказки клавиатуры';

  @override
  String get advancedSettingKeyboardHintsDescription =>
      'Всплывающие подсказки для сочетаний клавиш';

  @override
  String get advancedSettingEnableFavoritesLabel => 'Включить избранное';

  @override
  String get advancedSettingEnableFavoritesDescription =>
      'Показывать избранное во всем приложении';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorLabel =>
      'Как присоединяться к голосовым каналам';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorDescription =>
      'Подтверждение или двойной щелчок для входа в голосовой канал сообщества';

  @override
  String get advancedSettingRequireDoubleClickJoinLabel =>
      'Требовать двойной щелчок для входа в голосовые каналы';

  @override
  String get advancedSettingConfirmBeforeJoiningVoiceLabel =>
      'Запрашивать подтверждение перед входом в голосовые каналы';

  @override
  String get advancedSettingAutoSendGifsLabel =>
      'Автоматически отправлять GIF при выборе';

  @override
  String get advancedSettingAutoSendGifsDescription =>
      'Автоматически отправлять GIF из панели выбора без подтверждения';

  @override
  String get advancedSettingSaveGifFavoritesLabel =>
      'Сохранять избранные GIF как сохраненные медиа';

  @override
  String get advancedSettingSaveGifFavoritesDescription =>
      'Выберите, как хранить избранные GIF-файлы';

  @override
  String get advancedSettingMediaButtonsLabel => 'Кнопки медиа';

  @override
  String get advancedSettingMediaButtonsDescription =>
      'Настройте, какие кнопки и индикаторы будут отображаться на медиафайлах и встраиваемых объектах';

  @override
  String get advancedSettingPreuploadAttachmentsLabel =>
      'Загружать вложения перед отправкой';

  @override
  String get advancedSettingPreuploadAttachmentsDescription =>
      'Начинать загрузку вложений сразу после их добавления в поле ввода сообщения';

  @override
  String get advancedSettingStripTrackingLabel =>
      'Удалять параметры отслеживания из ссылок';

  @override
  String get advancedSettingStripTrackingDescription =>
      'Автоматически удалять параметры отслеживания из URL в отправляемых сообщениях';

  @override
  String get advancedSettingTrustAllLinksLabel =>
      'Доверять всем внешним ссылкам';

  @override
  String get advancedSettingSearchEnginesLabel => 'Поисковые системы';

  @override
  String get advancedSettingSearchEnginesDescription =>
      'Настроить поисковые системы для поиска по выделенному тексту';

  @override
  String get advancedSettingTranslatorsLabel => 'Переводчики';

  @override
  String get advancedSettingTranslatorsDescription =>
      'Настроить переводчики для выделенного текста';

  @override
  String get advancedSettingReverseImageSearchLabel => 'Поиск по картинке';

  @override
  String get advancedSettingReverseImageSearchDescription =>
      'Поставщики для обратного поиска изображений';

  @override
  String get advancedSettingMessageActionBarLabel =>
      'Панель действий с сообщениями';

  @override
  String get advancedSettingMessageActionBarDescription =>
      'Настройте панель действий, которая появляется при наведении на сообщения';

  @override
  String get advancedSettingExpressionAutocompleteLabel =>
      'Автозавершение выражений';

  @override
  String get advancedSettingExpressionAutocompleteDescription =>
      'Выберите, что отображается при вводе двоеточия в поле ввода сообщения';

  @override
  String get advancedSettingInputButtonsLabel => 'Кнопки ввода сообщения';

  @override
  String get advancedSettingInputButtonsDescription =>
      'Выберите, какие кнопки отображаются в поле ввода сообщений';

  @override
  String get advancedSettingScrollToBottomOnSendLabel =>
      'Прокручивать вниз при отправке сообщения';

  @override
  String get advancedSettingScrollToBottomOnSendDescription =>
      'Выберите, как чат будет прокручиваться после отправки сообщения';

  @override
  String get advancedSettingSkipMarkAllAsReadLabel =>
      'Пропускать подтверждение «Отметить все как прочитанные»';

  @override
  String get advancedSettingSkipMarkAllAsReadDescription =>
      'Сразу помечать все непрочитанные каналы входящих как прочитанные, без запроса подтверждения';

  @override
  String get advancedSettingHideMutedChannelsLabel =>
      'Скрывать заглушенные каналы по умолчанию';

  @override
  String get advancedSettingHideMutedChannelsDescription =>
      'Скрывать заглушенные каналы из боковых панелей сообществ';

  @override
  String get advancedSettingShowGifIndicatorLabel => 'Показывать индикатор GIF';

  @override
  String get advancedSettingShowAttachmentExpiryLabel =>
      'Показывать индикатор срока действия вложений';

  @override
  String get advancedSettingShowMediaDeleteLabel =>
      'Показывать кнопку удаления';

  @override
  String get advancedSettingShowMediaDownloadLabel =>
      'Показывать кнопку загрузки';

  @override
  String get advancedSettingShowMediaFavoriteLabel =>
      'Показывать кнопку «Избранное»';

  @override
  String get advancedSettingShowSuppressEmbedsLabel =>
      'Показывать кнопку «Скрыть предпросмотр»';

  @override
  String get advancedSettingShowMessageActionBarLabel =>
      'Показывать панель действий с сообщениями';

  @override
  String get advancedSettingShowOnlyMoreButtonLabel =>
      'Показывать только кнопку \"Ещё\"';

  @override
  String get advancedSettingShowQuickReactionsLabel =>
      'Показывать быстрые реакции';

  @override
  String get advancedSettingEnableShiftToExpandLabel =>
      'Включить Shift для разворачивания';

  @override
  String get advancedSettingShowDefaultEmojisAutocompleteLabel =>
      'Показывать стандартные эмодзи в автозавершении выражений';

  @override
  String get advancedSettingShowCustomEmojisAutocompleteLabel =>
      'Показывать пользовательские эмодзи в автозавершении выражений';

  @override
  String get advancedSettingShowStickersAutocompleteLabel =>
      'Показывать стикеры в автозавершении выражений';

  @override
  String get advancedSettingShowSavedMediaAutocompleteLabel =>
      'Показывать сохраненные медиа в автозавершении выражений';

  @override
  String get advancedSettingShowGifsButtonLabel => 'Показывать кнопку GIF';

  @override
  String get advancedSettingShowMediaButtonLabel => 'Показывать кнопку медиа';

  @override
  String get advancedSettingShowStickersButtonLabel =>
      'Показывать кнопку стикеров';

  @override
  String get advancedSettingShowEmojiButtonLabel => 'Показывать кнопку эмодзи';

  @override
  String get advancedSettingShowSendButtonLabel => 'Показывать кнопку отправки';

  @override
  String get advancedSettingNewDeviceAlertsLabel =>
      'Показывать оповещения о новых устройствах';

  @override
  String get advancedSettingNewDeviceAlertsDescription =>
      'Оповещать о новых аудиоустройствах';

  @override
  String get advancedSettingConnectionVolumeControlsLabel =>
      'Регуляторы громкости подключений';

  @override
  String get advancedSettingConnectionVolumeControlsDescription =>
      'Показывать ползунки громкости участников для каждого устройства в голосовых меню';

  @override
  String get advancedSettingScreenSharePreviewBehaviorLabel =>
      'Поведение предпросмотра демонстрации экрана';

  @override
  String get advancedSettingScreenSharePreviewBehaviorDescription =>
      'Предпросмотр, открытие в отдельном окне и поведение миниатюр трансляции';

  @override
  String get advancedSettingScreenShareCodecLabel =>
      'Кодек демонстрации экрана';

  @override
  String get advancedSettingScreenShareCodecDescription =>
      'Видеокодек для демонстрации экрана';

  @override
  String get advancedSettingScreenShareCodecAuto =>
      'Автоматически (рекомендуется)';

  @override
  String get advancedSettingScreenShareCodecAv1 => 'AV1';

  @override
  String get advancedSettingScreenShareCodecH265 => 'H.265';

  @override
  String get advancedSettingScreenShareCodecVp9 => 'VP9';

  @override
  String get advancedSettingScreenShareCodecH264 => 'H.264';

  @override
  String get advancedSettingScreenShareCodecVp8 => 'VP8';

  @override
  String get advancedSettingPauseScreenSharePreviewLabel =>
      'Приостанавливать предпросмотр демонстрации экрана в фоновом режиме';

  @override
  String get advancedSettingHideStreamPreviewLabel =>
      'Скрыть миниатюру предпросмотра моей трансляции';

  @override
  String get advancedSettingDeveloperModeLabel => 'Включить режим разработчика';

  @override
  String get advancedSettingDeveloperModeDescription =>
      'Включить режим разработчика';

  @override
  String get advancedSettingDefaultSearchEngineLabel =>
      'Поисковая система по умолчанию';

  @override
  String get advancedSettingDefaultSearchEngineDescription =>
      'Выберите поисковую систему, которая будет использоваться по умолчанию при поиске выделенного текста.';

  @override
  String get advancedSettingBuiltInSearchEnginesLabel =>
      'Встроенные поисковые системы';

  @override
  String get advancedSettingBuiltInSearchEnginesDescription =>
      'Включите или отключите встроенные поисковые системы. Включенные системы будут отображаться в контекстном меню сообщения при выделении текста.';

  @override
  String get advancedSettingCustomSearchEnginesLabel =>
      'Пользовательские поисковые системы';

  @override
  String advancedSettingCustomSearchEnginesDescription(Object query) {
    return 'Добавьте свои поисковые системы с пользовательским шаблоном URL. Используйте «$query» в качестве заполнителя для текста поиска.';
  }

  @override
  String get advancedSettingAddSearchEngineLabel =>
      'Добавить поисковую систему';

  @override
  String get advancedSettingEnableAtLeastOneSearchEngineLabel =>
      'Включите хотя бы одну поисковую систему ниже.';

  @override
  String get advancedSettingRemoveSearchEngineLabel =>
      'Удалить поисковую систему';

  @override
  String get advancedSettingDefaultTranslatorLabel => 'Переводчик по умолчанию';

  @override
  String get advancedSettingDefaultTranslatorDescription =>
      'Выберите переводчик по умолчанию для перевода выделенного текста.';

  @override
  String get advancedSettingBuiltInTranslatorsLabel => 'Встроенные переводчики';

  @override
  String get advancedSettingBuiltInTranslatorsDescription =>
      'Включите или отключите встроенные переводчики. Включенные переводчики появятся в контекстном меню сообщения при выделении текста.';

  @override
  String get advancedSettingCustomTranslatorsLabel =>
      'Пользовательские переводчики';

  @override
  String advancedSettingCustomTranslatorsDescription(Object query) {
    return 'Добавьте свои переводчики с помощью пользовательского шаблона URL. Используйте «$query» в качестве заполнителя для текста, который нужно перевести.';
  }

  @override
  String get advancedSettingAddTranslatorLabel => 'Добавить переводчик';

  @override
  String get advancedSettingEnableAtLeastOneTranslatorLabel =>
      'Включите хотя бы один переводчик ниже.';

  @override
  String get advancedSettingRemoveTranslatorLabel => 'Удалить переводчик';

  @override
  String get advancedSettingDefaultReverseImageSearchLabel =>
      'Поиск по изображению по умолчанию';

  @override
  String get advancedSettingDefaultReverseImageSearchDescription =>
      'Выберите сервис, который будет использоваться по умолчанию для поиска по изображению.';

  @override
  String get advancedSettingBuiltInReverseImageSearchLabel =>
      'Встроенный поиск по изображению';

  @override
  String get advancedSettingBuiltInReverseImageSearchDescription =>
      'Включите или отключите встроенные сервисы поиска по картинке. Включённые сервисы появляются в меню изображений.';

  @override
  String get advancedSettingCustomReverseImageSearchLabel =>
      'Пользовательский поиск по изображению';

  @override
  String advancedSettingCustomReverseImageSearchDescription(Object url) {
    return 'Добавьте свои собственные провайдеры обратного поиска изображений с пользовательским шаблоном URL. Используйте «$url» в качестве заполнителя для URL-адреса изображения.';
  }

  @override
  String get advancedSettingAddReverseImageSearchLabel =>
      'Добавить обратный поиск по изображению';

  @override
  String searchProviderSearchWith(String engine) {
    return 'Искать в $engine';
  }

  @override
  String searchProviderTranslateWith(String engine) {
    return 'Перевести в $engine';
  }

  @override
  String get advancedSettingEnableAtLeastOneReverseImageSearchLabel =>
      'Включите хотя бы один сервис обратного поиска изображений ниже.';

  @override
  String get advancedSettingRemoveReverseImageSearchLabel =>
      'Удалить обратный поиск по изображению';

  @override
  String get advancedSettingAddSearchEngineTitle =>
      'Добавить поисковую систему';

  @override
  String get advancedSettingEditSearchEngineTitle =>
      'Изменить поисковую систему';

  @override
  String get advancedSettingAddTranslatorTitle => 'Добавить сервис перевода';

  @override
  String get advancedSettingEditTranslatorTitle =>
      'Изменить поставщика перевода';

  @override
  String get advancedSettingAddReverseImageSearchTitle =>
      'Добавить сервис обратного поиска по изображению';

  @override
  String get advancedSettingEditReverseImageSearchTitle =>
      'Изменить сервис обратного поиска по изображению';

  @override
  String get advancedSettingSearchProviderNameLabel => 'Название';

  @override
  String get advancedSettingSearchProviderUrlLabel => 'Шаблон URL';

  @override
  String get advancedSettingSearchProviderNameTextPlaceholder =>
      'Моя поисковая система';

  @override
  String get advancedSettingSearchProviderNameTranslatePlaceholder =>
      'Мой переводчик';

  @override
  String get advancedSettingSearchProviderNameImagePlaceholder =>
      'Мой обратный поиск по изображению';

  @override
  String advancedSettingSearchProviderUrlTextHint(Object query) {
    return 'Используйте «$query», где должен быть вставлен текст поиска.';
  }

  @override
  String advancedSettingSearchProviderUrlTranslateHint(Object query) {
    return 'Используйте «$query», где должен быть вставлен текст для перевода.';
  }

  @override
  String advancedSettingSearchProviderUrlImageHint(Object url) {
    return 'Используйте «$url», куда следует вставить URL изображения.';
  }

  @override
  String get advancedSettingSearchProviderNameRequired => 'Укажите название.';

  @override
  String get advancedSettingSearchProviderUrlRequired =>
      'Требуется шаблон URL.';

  @override
  String advancedSettingSearchProviderUrlMustContainQuery(Object query) {
    return 'URL-шаблон должен содержать плейсхолдер \"$query\".';
  }

  @override
  String advancedSettingSearchProviderUrlMustContainUrl(Object url) {
    return 'URL-шаблон должен содержать плейсхолдер \"$url\".';
  }

  @override
  String get advancedSettingSearchProviderUrlMustBeValid =>
      'Шаблон URL должен быть действительным URL-адресом.';

  @override
  String get advancedSettingAddSearchProviderAction => 'Добавить';

  @override
  String get advancedSettingEditSearchProviderAction => 'Изменить';

  @override
  String get advancedSettingRemoveSearchProviderConfirmAction => 'Удалить';

  @override
  String advancedSettingRemoveSearchProviderConfirmDescription(
    String engineName,
  ) {
    return 'Вы уверены, что хотите удалить $engineName?';
  }

  @override
  String get userSettingsNavApplications => 'Приложения';

  @override
  String get userSettingsNavAppLogs => 'Журналы приложений';

  @override
  String get userSettingsNavFluxerAppPrivacyPolicy =>
      'Политика конфиденциальности приложения OpenPak';

  @override
  String get userSettingsTitle => 'Настройки';

  @override
  String get userSettingsCopyAppInfo => 'Скопировать сведения о приложении';

  @override
  String get userSettingsNavDeveloperTools => 'Инструменты разработчика';

  @override
  String get userSettingsNavLimitsConfig => 'Настройка лимитов';

  @override
  String get userSettingsNavFeatureFlags => 'Флаги функций';

  @override
  String get userSettingsNavHelp => 'Помощь и поддержка';

  @override
  String get userSettingsNavWhatsNew => 'Что нового';

  @override
  String get userSettingsJoinFluxerLabs => 'Присоединиться к OpenPak Labs';

  @override
  String get userSettingsGiveFeedback => 'Оставить отзыв';

  @override
  String get userSettingsNavAppLicenses => 'Лицензии приложений';

  @override
  String get userSettingsAppLicensesDescription =>
      'Программное обеспечение с открытым исходным кодом, используемое в этом приложении. Это приложение создано с помощью Flutter.';

  @override
  String get userSettingsAppLicensesLoadError =>
      'Не удалось загрузить лицензии приложений.';

  @override
  String userSettingsAppLicensesPackageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count лицензий',
      one: '1 лицензия',
    );
    return '$_temp0';
  }

  @override
  String get userSettingsNavLogOut => 'Выйти';

  @override
  String get userSettingsLogOutConfirmTitle => 'Выйти?';

  @override
  String get userSettingsLogOutConfirmDescription =>
      'Вы сможете снова войти в аккаунт в любое время.';

  @override
  String get quickSwitcherTabSearch => 'Поиск';

  @override
  String get quickSwitcherTabFriends => 'Друзья';

  @override
  String get quickSwitcherSearchPlaceholder =>
      'Искать каналы, людей или сообщества';

  @override
  String get quickSwitcherSearchFriends => 'Поиск друзей';

  @override
  String get quickSwitcherNoMatchesFound => 'Совпадений не найдено';

  @override
  String get quickSwitcherEmptyHint =>
      'Попробуйте другое имя или используйте префиксы @ / # / ! / *, чтобы отфильтровать результаты.';

  @override
  String get quickSwitcherTitle => 'Быстрый переход';

  @override
  String quickSwitcherFooterPrefixHint(
    String peoplePrefix,
    String textChannelPrefix,
    String voiceChannelPrefix,
    String communityPrefix,
  ) {
    return 'Начните поиск с $peoplePrefix $textChannelPrefix $voiceChannelPrefix $communityPrefix, чтобы сузить результаты.';
  }

  @override
  String get discoverySidebarApps => 'Приложения';

  @override
  String get discoverySidebarThemes => 'Темы';

  @override
  String get discoverySidebarComingSoon => 'Скоро';

  @override
  String discoverySidebarComingSoonItem(String itemLabel) {
    return '$itemLabel, скоро';
  }

  @override
  String get quickSwitcherSectionPeople => 'Люди';

  @override
  String get quickSwitcherSectionTextChannels => 'Текстовые каналы';

  @override
  String get quickSwitcherSectionVoiceChannels => 'Голосовые каналы';

  @override
  String get quickSwitcherSectionCommunities => 'Сообщества';

  @override
  String get quickSwitcherHomeLabel => 'Главная';

  @override
  String get quickSwitcherDirectMessagesLabel => 'Личные сообщения';

  @override
  String get quickSwitcherFavoritesLabel => 'Избранное';

  @override
  String get quickSwitcherUserSettingsLabel => 'Настройки пользователя';

  @override
  String get quickSwitcherNotificationsLabel => 'Уведомления';

  @override
  String get quickSwitcherBookmarksLabel => 'Закладки';

  @override
  String get savedMessagesEmptyTitle => 'Нет закладок';

  @override
  String get savedMessagesEmptyBody =>
      'Добавляйте сообщения в закладки, чтобы сохранить их на потом.';

  @override
  String get savedMessagesEndBody => 'Здесь больше нечего смотреть.';

  @override
  String get savedMessagesRemoveTooltip => 'Удалить из закладок';

  @override
  String get savedMessagesAddedToast => 'Добавлено в закладки';

  @override
  String get savedMessagesRemovedToast => 'Удалено из закладок';

  @override
  String get quickSwitcherMentionsLabel => 'Упоминания';

  @override
  String get quickSwitcherFriendsEmptyTitle => 'Пока нет друзей';

  @override
  String get quickSwitcherFriendsEmptyHint => 'Добавьте друга, чтобы начать.';

  @override
  String get quickSwitcherFriendsNoMatchTitle =>
      'Друзья по этому запросу не найдены';

  @override
  String get quickSwitcherFriendsNoMatchHint => 'Попробуйте другое имя.';

  @override
  String get uiClose => 'Закрыть';

  @override
  String get chatJumpToBottom => 'Перейти к последнему сообщению';

  @override
  String get chatUnreadDividerNew => 'Новое';

  @override
  String get uiConfirm => 'Подтвердить';

  @override
  String get uiUnderstood => 'Понятно';

  @override
  String get uiLoading => 'Загрузка';

  @override
  String get uiSearch => 'Поиск';

  @override
  String get uiStartCall => 'Начать звонок';

  @override
  String get uiStartVideoCall => 'Начать видеозвонок';

  @override
  String get uiPlay => 'Воспроизвести';

  @override
  String get uiPause => 'Пауза';

  @override
  String get uiDownload => 'Скачать';

  @override
  String get uiMoreActions => 'Другие действия';

  @override
  String get uiUnsavedChanges => 'Несохраненные изменения';

  @override
  String get uiReset => 'Сбросить';

  @override
  String get uiUnsavedChangesCareful =>
      'Внимание — у вас есть несохранённые изменения';

  @override
  String get uiSaveChanges => 'Сохранить изменения';

  @override
  String get uiOpenColorPicker => 'Открыть палитру цветов';

  @override
  String get uiSelectPlaceholder => 'Выбрать';

  @override
  String get uiSearchPlaceholder => 'Поиск';

  @override
  String get uiNoOptionsFound => 'Опции не найдены';

  @override
  String get uiDismissNotification => 'Закрыть уведомление';

  @override
  String get uiColorPickerTitle => 'Выбор цвета';

  @override
  String get mentionConfirmTitle => 'Упомянуть всех?';

  @override
  String mentionConfirmEveryoneBody(int count) {
    return 'Это уведомит $count участников. Продолжить?';
  }

  @override
  String mentionConfirmHereBody(int count) {
    return 'Это уведомит $count онлайн-участников. Продолжить?';
  }

  @override
  String mentionConfirmRoleBody(int count, String roleName) {
    return 'Это уведомит $count участников с ролью $roleName. Продолжить?';
  }

  @override
  String get mentionConfirmButton => 'Упомянуть';

  @override
  String get composerEmojiUnavailable =>
      'Вы не можете использовать этот эмодзи здесь.';

  @override
  String get instanceUrlLabel => 'URL экземпляра';

  @override
  String get instanceUrlPlaceholder =>
      'Введите URL экземпляра (например, community.openpak.org)';

  @override
  String get instanceUrlHelper =>
      'Используйте community.openpak.org для официального экземпляра или точный URL самостоятельно размещённого экземпляра.';

  @override
  String get resetToDefaultInstance => 'Сбросить до OpenPak';

  @override
  String get instanceConnect => 'Подключиться';

  @override
  String get instanceConnecting => 'Подключение…';

  @override
  String get instanceConnectFailed => 'Не удалось подключиться к экземпляру';

  @override
  String instanceConnectFailedDomain(String domain) {
    return 'Не удалось подключиться к $domain. Повторите попытку.';
  }

  @override
  String get instanceInvalidDiscoveryResponse =>
      'Не удалось прочитать конфигурацию этого экземпляра. Проверьте адрес и попробуйте еще раз.';

  @override
  String instanceOutdatedForClient(String domain) {
    return 'Этот экземпляр устарел для этого приложения. Попросите администратора $domain обновить OpenPak.';
  }

  @override
  String instanceRequiresNewerClient(String domain) {
    return 'На $domain работает более новая версия OpenPak, чем в этом приложении. Обновите приложение и попробуйте еще раз.';
  }

  @override
  String instanceInsecureConnection(String domain) {
    return '$domain не использует защищённое соединение (https). OpenPak подключается по http только к экземплярам в вашей локальной сети.';
  }

  @override
  String get instanceCompatibilityTitle =>
      'Невозможно использовать этот экземпляр';

  @override
  String get instanceCompatibilityRetry => 'Повторить';

  @override
  String get instanceCompatibilityUpdateApp => 'Обновить приложение';

  @override
  String get instanceCompatibilityStatusPagePrompt =>
      'Следите за новостями на странице статуса.';

  @override
  String get instanceCompatibilityStatusPageLink => 'Страница статуса';

  @override
  String get recentInstances => 'Недавние экземпляры';

  @override
  String removeRecentInstance(String domain) {
    return 'Удалить $domain из недавних экземпляров';
  }

  @override
  String get instanceSheetTitle => 'Подключиться к экземпляру';

  @override
  String get changeInstance => 'Изменить';

  @override
  String get instanceConnectionRequired =>
      'Подключитесь к экземпляру для входа';

  @override
  String get guildNavbarDirectMessages => 'Личные сообщения';

  @override
  String get guildNavbarExploreDiscoverableCommunities => 'Найти сообщества';

  @override
  String get discoveryExplore => 'Обзор';

  @override
  String get discoveryExplorePublicCommunities => 'Поиск публичных сообществ';

  @override
  String get discoveryListingSubheading =>
      'Хотите добавить свое сообщество сюда? Подайте заявку, если оно соответствует требованиям в настройках вашего сообщества > Обзор.';

  @override
  String get discoverySearchCommunities => 'Поиск сообществ';

  @override
  String get discoveryFilterByLanguage => 'Фильтр по языку';

  @override
  String discoveryFilteringByLanguage(String language) {
    return 'Фильтр по языку: $language';
  }

  @override
  String discoverySearchResultsFor(String query) {
    return 'Результаты поиска по запросу «$query»';
  }

  @override
  String get discoveryAllLanguages => 'Все языки';

  @override
  String get discoveryAllCategories => 'Все';

  @override
  String get discoveryCategoryGaming => 'Игры';

  @override
  String get discoveryCategoryMusic => 'Музыка';

  @override
  String get discoveryCategoryEntertainment => 'Развлечения';

  @override
  String get discoveryCategoryEducation => 'Образование';

  @override
  String get discoveryCategoryScienceAndTechnology => 'Наука и технологии';

  @override
  String get discoveryCategoryContentCreator => 'Автор контента';

  @override
  String get discoveryCategoryAnimeAndManga => 'Аниме и манга';

  @override
  String get discoveryCategoryMoviesAndTv => 'Кино и ТВ';

  @override
  String get discoveryCategoryOther => 'Другое';

  @override
  String get discoveryNoCommunitiesMatch => 'Сообщества не найдены.';

  @override
  String get discoveryJoinCommunity => 'Присоединиться к сообществу';

  @override
  String get discoveryOpenCommunity => 'Открыть сообщество';

  @override
  String get discoveryPublicCommunity => 'Публичное сообщество';

  @override
  String discoveryPreviewCommunity(String communityName) {
    return 'Предпросмотр «$communityName»';
  }

  @override
  String get discoveryJoined => 'Присоединились';

  @override
  String discoveryOnlineCount(String count) {
    return '$count онлайн';
  }

  @override
  String discoveryMemberCount(num count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString участников',
      one: '1 участник',
    );
    return '$_temp0';
  }

  @override
  String get discoveryNoDescription => 'Без описания.';

  @override
  String get discoveryCommunities => 'Сообщества';

  @override
  String get discoveryJoinErrorGenericTitle =>
      'Не удалось присоединиться к этому сообществу';

  @override
  String get discoveryJoinErrorGenericMessage =>
      'Что-то пошло не так. Повторите попытку через минуту.';

  @override
  String get discoveryJoinErrorFullTitle => 'Это сообщество заполнено';

  @override
  String get discoveryJoinErrorFullMessage =>
      'В этом сообществе достигнут лимит участников, поэтому вы не можете присоединиться прямо сейчас.';

  @override
  String get discoveryJoinErrorMaxGuildsTitle => 'Вы достигли лимита сообществ';

  @override
  String get discoveryJoinErrorMaxGuildsMessage =>
      'Вы состоите в максимально возможном количестве сообществ. Покиньте одно из них и попробуйте снова.';

  @override
  String get discoveryJoinErrorBannedTitle =>
      'Вы не можете присоединиться к этому сообществу';

  @override
  String get discoveryJoinErrorBannedMessage =>
      'Вы забанены в этом сообществе.';

  @override
  String get discoveryJoinErrorNotAvailableTitle =>
      'Это сообщество больше недоступно';

  @override
  String get discoveryJoinErrorNotAvailableMessage =>
      'Возможно, оно покинуло раздел «Обзор» или отключило новые вступления. Обновите страницу, и вы больше его не увидите.';

  @override
  String get discoveryJoinErrorRateLimitTitle => 'Слишком быстро';

  @override
  String get discoveryJoinErrorRateLimitMessage =>
      'Пожалуйста, подождите немного и попробуйте снова.';

  @override
  String get guildNavbarAddCommunity => 'Добавить сообщество';

  @override
  String get guildNavbarHelp => 'Справка';

  @override
  String get scrollIndicatorNew => 'Новое';

  @override
  String get scrollIndicatorNewMessages => 'Новые сообщения';

  @override
  String guildNavbarCollapseFolder(String folderName) {
    return 'Свернуть «$folderName»';
  }

  @override
  String get guildNavbarGuildSelected => 'выбрано';

  @override
  String get guildNavbarGuildUnread => 'непрочитанные';

  @override
  String guildNavbarGuildMentions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count упоминаний',
      one: '1 упоминание',
    );
    return '$_temp0';
  }

  @override
  String get navigationItemMuted => 'без звука';

  @override
  String get authShowPassword => 'Показать пароль';

  @override
  String get authHidePassword => 'Скрыть пароль';

  @override
  String get authCheckStillWorking => 'Обрабатываем…';

  @override
  String get authVerificationFailed =>
      'Не удалось завершить проверку. Повторите попытку.';

  @override
  String get chatLoadingMessages => 'Загрузка сообщений';

  @override
  String get friendsMessageFriend => 'Написать';

  @override
  String get friendsFriendActions => 'Действия с другом';

  @override
  String get friendsAcceptRequest => 'Принять запрос на добавление в друзья';

  @override
  String get friendsDeclineRequest => 'Отклонить запрос в друзья';

  @override
  String get friendsCancelRequest => 'Отменить запрос в друзья';

  @override
  String get friendsOpenInbox => 'Входящие';

  @override
  String get friendsPageTitle => 'Мои друзья';

  @override
  String get friendsActiveNowTitle => 'Сейчас онлайн';

  @override
  String get friendsActiveNowEmptyTitle => 'Пока тихо...';

  @override
  String get friendsActiveNowEmptyBody =>
      'Когда друзья будут в голосовых каналах, их активность отобразится здесь.';

  @override
  String get friendsTabOnline => 'В сети';

  @override
  String get friendsTabAll => 'Все';

  @override
  String get friendsTabPending => 'В ожидании';

  @override
  String get friendsTabBlocked => 'Заблокированные';

  @override
  String get friendsSearchOnline => 'Поиск друзей онлайн';

  @override
  String get friendsSearchAll => 'Поиск друзей';

  @override
  String get friendsSearchPending => 'Поиск ожидающих запросов';

  @override
  String get friendsSearchBlocked => 'Поиск заблокированных пользователей';

  @override
  String get friendsEmptySearchTitle => 'Друзья по этому запросу не найдены';

  @override
  String get friendsEmptySearchBody =>
      'Попробуйте другое имя или проверьте правописание.';

  @override
  String get friendsEmptyOnlineTitle => 'Нет друзей в сети';

  @override
  String get friendsEmptyOnlineBody =>
      'Когда они появятся в сети, вы увидите их здесь.';

  @override
  String get friendsEmptyAllTitle => 'Пока нет друзей';

  @override
  String get friendsEmptyAllBody =>
      'Там, куда мы направляемся, нам понадобится больше друзей.';

  @override
  String get friendsEmptyPendingTitle => 'Нет ожидающих запросов';

  @override
  String get friendsEmptyPendingBody =>
      'Запросы на добавление в друзья будут отображаться здесь.';

  @override
  String get friendsEmptyBlockedBody => 'Вы никого не заблокировали.';

  @override
  String get friendsOutgoingStatus => 'Исходящий запрос в друзья';

  @override
  String get friendsBlockedStatus => 'Заблокирован';

  @override
  String get profileRemoveFriend => 'Удалить из друзей';

  @override
  String get profileUnblockUser => 'Разблокировать пользователя';

  @override
  String get profileAcceptFriendRequest =>
      'Принять запрос на добавление в друзья';

  @override
  String get profileCancelFriendRequest => 'Отменить запрос в друзья';

  @override
  String get profileSendFriendRequest => 'Добавить в друзья';

  @override
  String get accountOverflowMenu => 'Параметры аккаунта';

  @override
  String get navHome => 'Главная';

  @override
  String get navNotifications => 'Уведомления';

  @override
  String get navYou => 'Вы';

  @override
  String get guildFolderSettingsTitle => 'Настройки папки';

  @override
  String get guildFolderNameLabel => 'Название папки';

  @override
  String get guildFolderColorLabel => 'Цвет папки';

  @override
  String get guildFolderShowIconWhenCollapsed =>
      'Показывать значок, когда папка свёрнута';

  @override
  String get guildFolderIconLabel => 'Значок папки';

  @override
  String get guildFolderDelete => 'Удалить папку';

  @override
  String get guildFolderIconFolder => 'Папка';

  @override
  String get guildFolderIconStar => 'Звезда';

  @override
  String get guildFolderIconHeart => 'Сердце';

  @override
  String get guildFolderIconBookmark => 'Закладка';

  @override
  String get guildFolderIconGameController => 'Игровой контроллер';

  @override
  String get guildFolderIconShield => 'Щит';

  @override
  String get guildFolderIconMusicNote => 'Музыкальная нота';

  @override
  String get guildFolderMarkAsRead => 'Отметить папку как прочитанную';

  @override
  String get guildBulkMuteCommunities => 'Отключить уведомления сообществ';

  @override
  String get guildBulkUnmuteCommunities => 'Включить уведомления сообществ';

  @override
  String get guildBulkCommunityNotificationSettings =>
      'Настройки уведомлений сообщества';

  @override
  String get guildBulkCommunityPrivacySettings =>
      'Настройки конфиденциальности сообщества';

  @override
  String get guildBulkAllowEveryoneAndHere => 'Разрешить @everyone и @here';

  @override
  String get guildBulkAllowRoleMentions => 'Разрешить упоминания ролей';

  @override
  String get guildBulkEnableMobilePush => 'Включить мобильные push-уведомления';

  @override
  String get guildBulkDisableMobilePush =>
      'Отключить мобильные push-уведомления';

  @override
  String get guildBulkAllowDirectMessages => 'Разрешить личные сообщения';

  @override
  String get guildBulkBlockDirectMessages => 'Блокировать личные сообщения';

  @override
  String get guildBulkAllowBotDirectMessages =>
      'Разрешить личные сообщения от ботов';

  @override
  String get guildBulkBlockBotDirectMessages =>
      'Блокировать личные сообщения от ботов';

  @override
  String get guildNavbarGroupDm => 'Групповой чат';

  @override
  String get guildNavbarCreateChannel => 'Создать канал';

  @override
  String get guildNavbarChannelType => 'Тип канала';

  @override
  String get guildNavbarTextChannel => 'Текстовый канал';

  @override
  String get guildNavbarTextChannelDescription =>
      'Отправляйте сообщения, изображения, GIF-файлы и эмодзи';

  @override
  String get guildNavbarVoiceChannel => 'Голосовой канал';

  @override
  String get guildNavbarVoiceChannelDescription =>
      'Общайтесь вместе голосом, видео и с демонстрацией экрана';

  @override
  String get guildNavbarLinkChannel => 'Ссылка на канал';

  @override
  String get guildNavbarLinkChannelDescription =>
      'Быстрый доступ к внешнему веб-сайту или ресурсу';

  @override
  String get guildNavbarNameLabel => 'Название';

  @override
  String get guildNavbarNewChannelHint => 'новый-канал';

  @override
  String get guildNavbarUrlLabel => 'URL';

  @override
  String get guildNavbarUrlHint => 'https://example.com';

  @override
  String get guildNavbarChannelTypeSelection => 'Выбор типа канала';

  @override
  String get guildNavbarPrivateChannel => 'Закрытый канал';

  @override
  String get guildNavbarPrivateChannelDescription =>
      'Этот канал смогут просматривать только выбранные участники и роли.';

  @override
  String get guildNavbarAddMembersOrRoles => 'Добавить участников или роли';

  @override
  String get guildNavbarAddMembersOrRolesHint => 'Поиск участников или ролей';

  @override
  String get guildNavbarCreateCategory => 'Создать категорию';

  @override
  String get guildNavbarNewCategoryHint => 'Новая категория';

  @override
  String guildNavbarInviteFriendsTo(String communityName) {
    return 'Пригласить друзей в $communityName';
  }

  @override
  String guildNavbarInviteRecipientsChannel(String channelName) {
    return 'Получатели попадут в #$channelName';
  }

  @override
  String get guildNavbarInvitesPausedWarning =>
      'Приглашения в это сообщество приостановлены администратором. Создать приглашение можно, но принять его получится только после возобновления приглашений.';

  @override
  String get guildNavbarSearchFriends => 'Поиск друзей';

  @override
  String get guildNavbarNoFriendsYet => 'Пока нет друзей';

  @override
  String get guildNavbarNoResults => 'Нет результатов';

  @override
  String get guildNavbarInviteLinkPrompt =>
      'Или отправьте ссылку-приглашение другу:';

  @override
  String get guildNavbarInviteLink => 'Ссылка-приглашение';

  @override
  String get guildNavbarCopy => 'Скопировать';

  @override
  String get guildNavbarCopied => 'Скопировано!';

  @override
  String get guildNavbarInviteExpiresSevenDays =>
      'Ваша ссылка-приглашение истекает через 7 дней.';

  @override
  String get guildNavbarInviteNeverExpires =>
      'Эта ссылка-приглашение бессрочна.';

  @override
  String guildNavbarInviteExpiresIn(String duration) {
    return 'Ваша ссылка-приглашение истекает через $duration.';
  }

  @override
  String get guildNavbarEditInviteLink => 'Изменить ссылку-приглашение';

  @override
  String get guildNavbarInviteLinkSettings => 'Настройки ссылки-приглашения';

  @override
  String get guildNavbarExpireAfter => 'Истекает через';

  @override
  String get guildNavbarMaxUses => 'Максимальное количество использований';

  @override
  String get guildNavbarGrantTemporaryMembership =>
      'Предоставить временное членство';

  @override
  String get guildNavbarTemporaryMembershipDescription =>
      'Участники будут удалены при выходе из сети, если не назначена роль';

  @override
  String get guildNavbarCreateNewLink => 'Создать новую ссылку';

  @override
  String get guildNavbarSent => 'Отправлено';

  @override
  String get guildNavbarInvite => 'Пригласить';

  @override
  String get guildNavbarLeaveCommunityTitle => 'Покинуть сообщество';

  @override
  String get guildNavbarLeaveCommunityDescription =>
      'Вы уверены, что хотите покинуть это сообщество? Вы больше не сможете видеть сообщения.';

  @override
  String get guildNavbarLeaveCommunityConfirm => 'Покинуть сообщество';

  @override
  String get guildNavbarDeleteMyMessagesTitle =>
      'Удалить ваши сообщения в этом сообществе?';

  @override
  String get guildNavbarDeleteMyMessagesDescription =>
      'Безвозвратно удалить все отправленные вами сообщения здесь, во всех каналах. Отменить действие невозможно.';

  @override
  String get guildNavbarDeleteMyMessagesConfirm => 'Удалить мои сообщения';

  @override
  String get guildNavbarDeletedYourMessages => 'Ваши сообщения удалены';

  @override
  String get guildNavbarCouldNotDeleteYourMessages =>
      'Не удалось удалить ваши сообщения';

  @override
  String get guildNavbarRemoveOverride => 'Удалить переопределение';

  @override
  String guildNavbarMutedUntil(String formattedDate) {
    return 'Временно заглушено до $formattedDate';
  }

  @override
  String get channelMutedHint => 'Без уведомлений';

  @override
  String guildNavbarStaffOnlyAccessible(String productName) {
    return 'Доступно только сотрудникам $productName';
  }

  @override
  String get guildNavbarInvitesPaused =>
      'Приглашения в это сообщество сейчас приостановлены';

  @override
  String get guildNavbarInvitesPausedRaid =>
      'Приглашения приостановлены из-за подозрения на рейд';

  @override
  String get guildNavbarDurationNever => 'никогда';

  @override
  String get guildNavbarDuration30Minutes => '30 минут';

  @override
  String get guildNavbarDuration1Hour => '1 час';

  @override
  String get guildNavbarDuration6Hours => '6 часов';

  @override
  String get guildNavbarDuration12Hours => '12 часов';

  @override
  String get guildNavbarDuration1Day => '1 день';

  @override
  String get guildNavbarDuration7Days => '7 дней';

  @override
  String guildNavbarDurationSeconds(int count) {
    return '$count секунд';
  }

  @override
  String get guildNavbarNever => 'Никогда';

  @override
  String get guildNavbarNoLimit => 'Без ограничений';

  @override
  String get guildNavbarOneUse => '1 использование';

  @override
  String guildNavbarUses(int count) {
    return '$count использований';
  }

  @override
  String get guildMenuMarkAsRead => 'Отметить как прочитанное';

  @override
  String get guildMenuInviteMembers => 'Пригласить участников';

  @override
  String get guildMenuCommunitySettings => 'Настройки сообщества';

  @override
  String get guildMenuEditCommunityProfile => 'Изменить профиль сообщества';

  @override
  String get guildMenuUnmuteCommunity => 'Включить уведомления сообщества';

  @override
  String get guildMenuMuteCommunity => 'Отключить уведомления сообщества';

  @override
  String get guildMenuHideMutedChannels => 'Скрыть заглушенные каналы';

  @override
  String get guildMenuDebugCommunity => 'Отладка сообщества';

  @override
  String get guildMenuCopyCommunityId => 'Скопировать ID сообщества';

  @override
  String get guildMenuReportCommunity => 'Пожаловаться на сообщество';

  @override
  String guildMenuMutedUntil(String formattedTime) {
    return 'До $formattedTime';
  }

  @override
  String get guildMenuSettingsGeneral => 'Общие';

  @override
  String get guildMenuSettingsRoles => 'Роли и разрешения';

  @override
  String get guildMenuSettingsEmoji => 'Эмодзи';

  @override
  String get guildMenuSettingsStickers => 'Стикеры';

  @override
  String get guildMenuSettingsSafetyModeration => 'Безопасность и модерация';

  @override
  String get guildMenuSettingsActivityLog => 'Журнал действий';

  @override
  String get guildMenuSettingsWebhooks => 'Вебхуки';

  @override
  String get guildMenuSettingsDiscovery => 'Обзор';

  @override
  String get guildMenuSettingsMembers => 'Участники';

  @override
  String get guildMenuSettingsInviteLinks => 'Приглашения';

  @override
  String get guildMenuSettingsBans => 'Баны';

  @override
  String get guildMenuSettingsChannels => 'Каналы';

  @override
  String get guildSettingsNoPermission =>
      'У вас нет разрешения на просмотр этой вкладки настроек.';

  @override
  String get guildSettingsOverviewIconTitle => 'Значок';

  @override
  String get guildSettingsOverviewBannerTitle => 'Баннер';

  @override
  String get guildSettingsOverviewNameTitle => 'Название';

  @override
  String get guildSettingsOverviewNameHint => 'Моё классное сообщество';

  @override
  String get guildSettingsCreateRole => 'Создать роль';

  @override
  String get guildSettingsRolesListTitle => 'Роли';

  @override
  String get guildSettingsRolesNewRole => 'Новая роль';

  @override
  String get guildSettingsRolesDeleteRole => 'Удалить роль';

  @override
  String get guildSettingsRolesBackToRoles => 'Назад к ролям';

  @override
  String get guildSettingsBackToSettings => 'Назад к настройкам';

  @override
  String guildSettingsRolesEditTitle(String name) {
    return 'Редактировать \"$name\"';
  }

  @override
  String get guildSettingsRolesEditSubtitle =>
      'Настроить параметры и разрешения роли';

  @override
  String get guildSettingsRolesDisplaySection => 'Отображение';

  @override
  String get guildSettingsRolesRoleName => 'Название роли';

  @override
  String get guildSettingsRolesRoleColor => 'Цвет роли';

  @override
  String get guildSettingsRolesRoleColorHelper =>
      'Введите цвет (hex, rgb(), hsl() или название) или используйте палитру.';

  @override
  String get guildSettingsRolesShowSeparately => 'Показывать эту роль отдельно';

  @override
  String get guildSettingsRolesShowSeparatelyHelper =>
      'Показывает участников с этой ролью в отдельном разделе списка участников.';

  @override
  String get guildSettingsRolesAllowMentions =>
      'Разрешить упоминания для этой роли';

  @override
  String guildSettingsRolesAllowMentionsHelper(String permission) {
    return 'Участники с разрешением \"$permission\" всегда смогут упоминать роли, независимо от этой настройки.';
  }

  @override
  String get guildSettingsRolesRoleIcon => 'Значок роли';

  @override
  String get guildSettingsRolesRoleIconHelper =>
      'Загрузите изображение или выберите эмодзи. У участников показывается значок их самой высокой роли, у которой он есть.';

  @override
  String guildSettingsRolesRoleIconUploadHint(
    String formats,
    String minimumSize,
    String maxSize,
  ) {
    return '$formats. Не менее $minimumSize, до $maxSize.';
  }

  @override
  String get guildSettingsRolesRoleIconUploadAccessibility =>
      'Загрузить значок роли';

  @override
  String guildSettingsRolesRoleIconCurrentEmojiAccessibility(String emojiName) {
    return 'Текущий значок роли, $emojiName';
  }

  @override
  String get guildSettingsRolesRoleIconCurrentImageAccessibility =>
      'Текущий значок роли, загруженное изображение';

  @override
  String get guildSettingsRolesRoleIconChooseEmoji => 'Выбрать эмодзи';

  @override
  String get guildSettingsRolesRoleIconUploadImage => 'Загрузить изображение';

  @override
  String get guildSettingsRolesRoleIconRemove => 'Удалить значок';

  @override
  String get guildSettingsRolesRoleIconAnimatedError =>
      'Анимированные значки не поддерживаются. Используйте статичное изображение.';

  @override
  String guildSettingsRolesRoleIconUnsupportedTypeError(String formats) {
    return 'Этот тип файлов не поддерживается. Поддерживаемые типы: $formats.';
  }

  @override
  String get guildSettingsRolesRoleIconLoadError =>
      'Не удалось загрузить это изображение. Попробуйте другое.';

  @override
  String get guildSettingsRolesRoleIconUsagePreviewMessage =>
      'Так выглядят сообщения';

  @override
  String roleIconAccessibilityLabel(String roleName) {
    return 'Значок роли, $roleName';
  }

  @override
  String get roleIconCropTitle => 'Обрезать значок роли';

  @override
  String get roleIconCropSave => 'Сохранить значок';

  @override
  String get roleIconCropSkip => 'Пропустить обрезку';

  @override
  String get roleIconCropFailed =>
      'Не удалось обрезать значок. Повторите попытку.';

  @override
  String roleIconCropDescription(int minimumWidth, int minimumHeight) {
    return 'Перетащите, чтобы изменить положение значка роли, и используйте колесико прокрутки или жест масштабирования. Рекомендуемый минимальный размер: $minimumWidth×$minimumHeight пикселей.';
  }

  @override
  String get guildSettingsRolesClearPermissionsHelp =>
      'Используйте эту кнопку, чтобы быстро сбросить все разрешения.';

  @override
  String get guildSettingsRolesClearPermissions => 'Очистить разрешения';

  @override
  String get guildSettingsRolesPermissionsSection => 'Разрешения';

  @override
  String get guildSettingsRolesSearchPermissions => 'Поиск разрешений';

  @override
  String get guildSettingsRolesDenseLayout => 'Компактный вид';

  @override
  String get guildSettingsRolesComfyLayout => 'Просторный вид';

  @override
  String get guildSettingsRolesSingleColumn => 'Одна колонка';

  @override
  String get guildSettingsRolesTwoColumns => 'Две колонки';

  @override
  String get guildSettingsRolesNoPermissionsFound => 'Разрешения не найдены';

  @override
  String get guildSettingsRolesHoistOrder => 'Порядок отображения';

  @override
  String get guildSettingsRolesResetHoistOrder =>
      'Вернуть порядок по умолчанию';

  @override
  String get guildSettingsRolesHoistOrderHelp =>
      'Перетаскивайте роли, чтобы изменить порядок их отображения в списке участников.';

  @override
  String get guildSettingsRolesNoHoistedRoles =>
      'Нет отдельно отображаемых ролей. Чтобы увидеть роль здесь, включите для неё параметр «Показывать эту роль отдельно».';

  @override
  String guildSettingsRolesNeedManageRolesPermission(String permission) {
    return 'Чтобы изменить эти разрешения, вам нужно разрешение \"$permission\".';
  }

  @override
  String get guildSettingsRolesCannotEditHigherRole =>
      'Вы не можете редактировать роль, которая равна вашей высшей роли или выше неё';

  @override
  String get guildSettingsRolesCannotGrantPermission =>
      'Вы не можете предоставить разрешение, которого у вас нет';

  @override
  String get guildSettingsRolesCannotRemoveOwnPermission =>
      'Вы не можете удалить это разрешение, потому что оно будет удалено у вас';

  @override
  String get guildSettingsRolesUpdatedSuccess => 'Роли успешно обновлены';

  @override
  String get guildSettingsRolesCreatedSuccess => 'Роль успешно создана';

  @override
  String get guildSettingsRolesDeletedSuccess => 'Роль успешно удалена';

  @override
  String get guildSettingsRolesHoistResetSuccess =>
      'Порядок отображения сброшен до стандартного';

  @override
  String get guildSettingsRolesNameRequiredTitle => 'Требуется название роли';

  @override
  String get guildSettingsRolesNameRequiredBody =>
      'Присвойте роли имя, прежде чем сохранять.';

  @override
  String get guildSettingsRolesCreateFailedTitle => 'Не удалось создать роль';

  @override
  String get guildSettingsRolesUpdateFailedTitle => 'Не удалось обновить роли';

  @override
  String get guildSettingsRolesDeleteFailedTitle => 'Не удалось удалить роль';

  @override
  String guildSettingsRolesDeleteFailedBody(String name) {
    return '«$name» не удалось удалить. Попробуйте снова.';
  }

  @override
  String get guildSettingsRolesResetHoistFailedTitle =>
      'Не удалось сбросить порядок отображения';

  @override
  String get guildSettingsRolesTryAgainInAMoment => 'Повторите попытку позже.';

  @override
  String guildSettingsRolesDeleteConfirm(String name) {
    return 'Вы уверены, что хотите удалить роль $name? Участники с этой ролью больше не будут ее иметь.';
  }

  @override
  String get permissionCategoryCommunityWide => 'Всё сообщество';

  @override
  String get permissionCategoryMessagesMedia => 'Сообщения и медиа';

  @override
  String get permissionCategoryModeration => 'Модерация';

  @override
  String get permissionCategoryChannelAccess => 'Доступ к каналам';

  @override
  String get permissionCategoryChannelManagement => 'Управление каналами';

  @override
  String get permissionCategoryAudioVideo => 'Аудио и видео';

  @override
  String get permissionAdministrator => 'Администратор';

  @override
  String get permissionAdministratorDescription =>
      'Предоставляет все разрешения и обходит ограничения канала. Крайне рискованно.';

  @override
  String get permissionViewActivityLog => 'Просмотр журнала действий';

  @override
  String get permissionViewActivityLogDescription =>
      'Просмотр журнала действий сообщества, включая изменения и действия модерации.';

  @override
  String get permissionManageCommunity => 'Управление сообществом';

  @override
  String get permissionManageCommunityDescription =>
      'Изменять общие настройки: название, описание и значок.';

  @override
  String get permissionManageRoles => 'Управление ролями';

  @override
  String get permissionManageRolesDescription =>
      'Создавать, изменять или удалять роли ниже вашей высшей роли. Также позволяет изменять переопределения разрешений в каналах.';

  @override
  String get permissionManageChannels => 'Управление каналами';

  @override
  String get permissionManageChannel => 'Управление каналом';

  @override
  String get permissionManageChannelDescription =>
      'Переименовать и изменить настройки канала.';

  @override
  String get permissionManagePermissions => 'Управление разрешениями';

  @override
  String get permissionManagePermissionsDescription =>
      'Изменять переопределения разрешений для ролей и участников в этом канале.';

  @override
  String get permissionManageWebhooksChannelDescription =>
      'Создавать, изменять или удалять вебхуки для этого канала.';

  @override
  String get permissionViewChannelMembersChannelDescription =>
      'Просматривать список участников этого канала.';

  @override
  String get permissionCreateInviteLinksChannelDescription =>
      'Управляйте ссылками-приглашениями для этого канала.';

  @override
  String get permissionOverwriteDeny => 'Отклонить';

  @override
  String get permissionOverwriteInherit => 'Нейтрально (наследовать)';

  @override
  String get permissionOverwriteAllow => 'Разрешить';

  @override
  String get permissionOverwriteSetAllHelp =>
      'Используйте эти кнопки, чтобы быстро настроить все разрешения.';

  @override
  String get permissionManageChannelsDescription =>
      'Создавать, изменять или удалять каналы и категории.';

  @override
  String get permissionKickMembers => 'Исключать участников';

  @override
  String get permissionBanMembers => 'Банить участников';

  @override
  String get permissionCreateInviteLinks => 'Создавать ссылки-приглашения';

  @override
  String get permissionChangeOwnNickname => 'Изменить свой никнейм';

  @override
  String get permissionChangeOwnNicknameDescription => 'Изменить свой никнейм.';

  @override
  String get permissionManageNicknames => 'Управление никнеймами';

  @override
  String get permissionManageNicknamesDescription =>
      'Изменять никнеймы других участников.';

  @override
  String get permissionCreateEmojiStickers => 'Создавать эмодзи и стикеры';

  @override
  String get permissionCreateEmojiStickersDescription =>
      'Загружать новые эмодзи и стикеры, а также управлять своими творениями.';

  @override
  String get permissionManageEmojiStickers => 'Управление эмодзи и стикерами';

  @override
  String get permissionManageEmojiStickersDescription =>
      'Изменять или удалять эмодзи и стикеры, созданные другими участниками.';

  @override
  String get permissionManageWebhooks => 'Управление вебхуками';

  @override
  String get permissionManageWebhooksDescription =>
      'Создавать, изменять или удалять вебхуки.';

  @override
  String get permissionSendMessages => 'Отправлять сообщения';

  @override
  String get permissionSendTtsMessages => 'Отправлять сообщения TTS';

  @override
  String get permissionSendTtsMessagesDescription =>
      'Отправлять сообщения голосом.';

  @override
  String get permissionManageMessages => 'Управление сообщениями';

  @override
  String get permissionManageMessagesDescription =>
      'Удалять сообщения других участников. Закрепление настраивается отдельно.';

  @override
  String get permissionPinMessages => 'Закреплять сообщения';

  @override
  String get permissionEmbedLinks => 'Встраивать ссылки';

  @override
  String get permissionAttachFiles => 'Прикреплять файлы';

  @override
  String get permissionMentionEveryone => 'Используйте @everyone/@here и @роль';

  @override
  String get permissionMentionEveryoneDescription =>
      'Упоминать всех или любую роль (даже если роль не отмечена как «упоминаемая»).';

  @override
  String get permissionUseExternalEmoji => 'Использовать внешние эмодзи';

  @override
  String get permissionUseExternalEmojiDescription =>
      'Использовать эмодзи из других сообществ.';

  @override
  String get permissionUseExternalStickers => 'Использовать внешние стикеры';

  @override
  String get permissionAddReactions => 'Добавлять реакции';

  @override
  String get permissionAddReactionsDescription =>
      'Добавляйте новые реакции к сообщениям.';

  @override
  String get permissionBypassSlowmode => 'Обход медленного режима';

  @override
  String get permissionBypassSlowmodeDescription =>
      'Игнорировать ограничения на частоту отправки сообщений в каналах.';

  @override
  String get permissionTimeOutMembers => 'Отправлять участников в тайм-аут';

  @override
  String get permissionTimeOutMembersDescription =>
      'Запретить участникам отправлять сообщения, ставить реакции и подключаться к голосовым каналам на определённое время.';

  @override
  String get permissionViewChannel => 'Просмотр канала';

  @override
  String get permissionViewChannelMembers => 'Просмотр участников канала';

  @override
  String get permissionViewChannelMembersDescription =>
      'Просматривать список участников каналов в этом сообществе.';

  @override
  String get permissionConnect => 'Подключиться';

  @override
  String get permissionSpeak => 'Говорить';

  @override
  String get permissionStreamVideo => 'Транслировать видео';

  @override
  String get permissionUseVoiceActivity => 'Использовать активацию голосом';

  @override
  String get permissionUseVoiceActivityDescription =>
      'Без этого разрешения будет работать только режим «Нажми и говори».';

  @override
  String get permissionPrioritySpeaker => 'Приоритетный голос';

  @override
  String get permissionMuteMembers => 'Отключать микрофон участникам';

  @override
  String get permissionDeafenMembers => 'Отключать звук участникам';

  @override
  String get permissionMoveMembers => 'Перемещать участников';

  @override
  String get permissionMoveMembersDescription =>
      'Перетаскивайте участников между каналами, к которым у них есть доступ.';

  @override
  String get permissionSetVoiceRegion => 'Изменение голосового региона';

  @override
  String get permissionManageThreads => 'Управлять ветками';

  @override
  String get permissionManageThreadsDescription =>
      'Переименовывать, архивировать, блокировать и удалять ветки, настраивать в них медленный режим и просматривать приватные ветки.';

  @override
  String get permissionCreatePublicThreads => 'Создавать публичные ветки';

  @override
  String get permissionCreatePublicThreadsDescription =>
      'Создавать ветки, которые видят все, кто может просматривать канал.';

  @override
  String get permissionCreatePrivateThreads => 'Создавать приватные ветки';

  @override
  String get permissionCreatePrivateThreadsDescription =>
      'Создавать ветки только по приглашению.';

  @override
  String get permissionSendMessagesInThreads => 'Отправлять сообщения в ветках';

  @override
  String get permissionSendMessagesInThreadsDescription =>
      'Отправлять сообщения в ветках и публикациях форума.';

  @override
  String get permissionCreatePosts => 'Создавать публикации';

  @override
  String get permissionCreatePostsDescription =>
      'Позволяет участникам создавать публикации в этом канале.';

  @override
  String get permissionSendMessagesInPosts =>
      'Отправлять сообщения в публикациях';

  @override
  String get permissionSendMessagesInPostsDescription =>
      'Позволяет участникам отвечать в публикациях.';

  @override
  String get permissionManagePosts => 'Управлять публикациями';

  @override
  String get permissionManagePostsDescription =>
      'Позволяет участникам переименовывать, закрывать, блокировать, закреплять и удалять публикации, а также редактировать их теги.';

  @override
  String get threadErrorArchived => 'Эта ветка закрыта.';

  @override
  String get threadErrorLocked =>
      'Эта ветка заблокирована. Писать в ней или снова открыть ее могут только модераторы.';

  @override
  String get threadErrorAlreadyCreated => 'Для этого сообщения уже есть ветка.';

  @override
  String get threadErrorMaxActiveThreads =>
      'В этом сообществе достигнут лимит активных веток.';

  @override
  String get threadErrorMaxMembers =>
      'В этой ветке достигнут лимит участников.';

  @override
  String get threadErrorMaxPinnedPosts =>
      'В этом форуме можно закрепить только одну публикацию.';

  @override
  String get threadErrorMaxForumTags =>
      'В форуме может быть не более 20 тегов.';

  @override
  String get threadErrorTagNamesUnique =>
      'Названия тегов должны быть уникальными.';

  @override
  String get threadErrorNoTagsForEveryone =>
      'Прежде чем требовать теги, добавьте тег, который могут использовать все.';

  @override
  String get threadErrorTagRequired =>
      'Выберите хотя бы один тег для этой публикации.';

  @override
  String get threadErrorUnknownTag =>
      'Один из выбранных тегов больше не существует.';

  @override
  String get threadErrorInvalidNotificationSettings =>
      'Эти настройки уведомлений недопустимы для ветки.';

  @override
  String get threadErrorSearchIndexNotReady =>
      'Публикации ещё индексируются. Попробуйте чуть позже.';

  @override
  String get threadErrorInvalidChannelType =>
      'Это действие недоступно в этом канале.';

  @override
  String get threadCreate => 'Создать ветку';

  @override
  String get threadName => 'Название ветки';

  @override
  String get threadNameRequired => 'Укажите название ветки.';

  @override
  String get threadNewThreadPlaceholder => 'Новая ветка';

  @override
  String get threadPrivate => 'Приватная ветка';

  @override
  String get threadPrivateDescription =>
      'Эту ветку видят только приглашённые вами участники и модераторы.';

  @override
  String get threadStarterMessage => 'Сообщение';

  @override
  String get threadStarterMessagePlaceholder =>
      'Введите сообщение, чтобы начать беседу!';

  @override
  String threadCreateCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Вы сможете создать еще одну ветку через $seconds секунды.',
      many: 'Вы сможете создать еще одну ветку через $seconds секунд.',
      few: 'Вы сможете создать еще одну ветку через $seconds секунды.',
      one: 'Вы сможете создать еще одну ветку через $seconds секунду.',
    );
    return '$_temp0';
  }

  @override
  String threadCreateFailed(String detail) {
    return 'Не удалось создать ветку: $detail';
  }

  @override
  String get threadBrowserTitle => 'Ветки';

  @override
  String get threadBrowserActive => 'Активные';

  @override
  String get threadBrowserArchived => 'Закрытые';

  @override
  String get threadBrowserJoined => 'Вы участвуете';

  @override
  String get threadBrowserOtherActive => 'Другие активные ветки';

  @override
  String get threadBrowserPublic => 'Публичные ветки';

  @override
  String get threadBrowserPrivate => 'Приватные ветки';

  @override
  String get threadBrowserEmpty =>
      'Веток нет. Ветка — это временный текстовый канал, который помогает не отвлекаться от обсуждения.';

  @override
  String get threadBrowserArchivedEmpty => 'Закрытых веток нет.';

  @override
  String get threadBrowserLoadMore => 'Загрузить ещё';

  @override
  String get threadBrowserSearch => 'Поиск веток';

  @override
  String get threadBrowserSearchEmpty => 'Подходящих веток нет';

  @override
  String get threadBrowserSearchEmptyHint =>
      'Попробуйте другое название или проверьте другую вкладку.';

  @override
  String get threadBrowserSearchFailed =>
      'Не удалось выполнить поиск по веткам. Попробуйте позже.';

  @override
  String get threadBrowserSearchIndexing =>
      'Поиск в этом сообществе ещё готовится. Скоро попробуем снова...';

  @override
  String threadMessageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сообщения',
      many: '$count сообщений',
      few: '$count сообщения',
      one: '$count сообщение',
    );
    return '$_temp0';
  }

  @override
  String get threadFailedToMentionSomeRoles =>
      'Некоторые упомянутые роли не были добавлены в эту ветку.';

  @override
  String get threadMembers => 'Участники ветки';

  @override
  String threadMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count участника',
      many: '$count участников',
      few: '$count участника',
      one: '$count участник',
    );
    return '$_temp0';
  }

  @override
  String get threadMembersEmpty => 'К этой ветке пока никто не присоединился.';

  @override
  String threadRemoveMember(String name) {
    return 'Удалить $name из ветки';
  }

  @override
  String get threadJoin => 'Присоединиться к ветке';

  @override
  String get threadLeave => 'Покинуть ветку';

  @override
  String get threadJoinNotice =>
      'Присоединитесь к этой ветке, чтобы видеть её в списке каналов и получать уведомления.';

  @override
  String get threadArchivedNotice =>
      'Эта ветка закрыта. Отправка сообщения снова откроет её.';

  @override
  String get threadLockedNotice =>
      'Эта ветка заблокирована. Писать в ней могут только модераторы.';

  @override
  String get threadArchive => 'Закрыть ветку';

  @override
  String get threadUnarchive => 'Снова открыть ветку';

  @override
  String get threadLock => 'Заблокировать ветку';

  @override
  String get threadUnlock => 'Разблокировать ветку';

  @override
  String get threadDelete => 'Удалить ветку';

  @override
  String threadDeleteConfirm(String threadName) {
    return 'Вы уверены, что хотите удалить $threadName? Это действие нельзя будет отменить.';
  }

  @override
  String get threadDeleted => 'Ветка удалена';

  @override
  String get threadMarkAsRead => 'Отметить как прочитанное';

  @override
  String get threadMute => 'Отключить уведомления в ветке';

  @override
  String get threadUnmute => 'Включить уведомления в ветке';

  @override
  String get threadMuted => 'Уведомления ветки отключены';

  @override
  String get threadUnmuted => 'Уведомления ветки включены';

  @override
  String get threadNotificationSettings => 'Настройки уведомлений';

  @override
  String get threadNotificationParentDefault =>
      'Использовать настройки канала по умолчанию';

  @override
  String get threadCopyLink => 'Скопировать ссылку';

  @override
  String get threadCopyId => 'Скопировать ID ветки';

  @override
  String get threadMoreOptions => 'Другие действия';

  @override
  String get threadSettings => 'Настройки ветки';

  @override
  String get threadSettingsSaved => 'Настройки ветки сохранены';

  @override
  String get threadAutoArchive => 'Скрывать после бездействия';

  @override
  String get threadAutoArchiveDescription =>
      'Ветка перестает отображаться в списке каналов после такого периода бездействия.';

  @override
  String get threadDefaultAutoArchive =>
      'Скрывать после бездействия по умолчанию';

  @override
  String get threadDefaultAutoArchiveDescription =>
      'Новые ветки перестают отображаться в списке каналов после такого периода бездействия.';

  @override
  String get threadDefaultSlowmode => 'Медленный режим веток по умолчанию';

  @override
  String get threadAutoArchiveOneHour => '1 час';

  @override
  String get threadAutoArchiveOneDay => '24 часа';

  @override
  String get threadAutoArchiveThreeDays => '3 дня';

  @override
  String get threadAutoArchiveOneWeek => '1 неделя';

  @override
  String get threadInvitable => 'Разрешить приглашать всем';

  @override
  String get threadInvitableDescription =>
      'Участники этой приватной ветки могут добавлять других людей.';

  @override
  String threadStartedBy(String name) {
    return 'Автор: $name';
  }

  @override
  String get threadStarterDeleted => 'Исходное сообщение было удалено.';

  @override
  String systemThreadCreated(
    String username,
    String threadLink,
    String allThreadsLink,
  ) {
    return '$username создал(а) ветку: $threadLink. Смотрите $allThreadsLink.';
  }

  @override
  String get systemThreadCreatedAllThreadsLink => 'все ветки';

  @override
  String get systemThreadCreatedThreadFallback => 'ветку';

  @override
  String systemPreviewThreadCreated(String username) {
    return '$username создал(а) ветку.';
  }

  @override
  String get guildSettingsEmojiEmpty => 'Пока нет пользовательских эмодзи.';

  @override
  String get guildSettingsStickersEmpty =>
      'Пока нет пользовательских стикеров.';

  @override
  String get guildSettingsModerationVerificationTitle =>
      'Верификация участников';

  @override
  String get guildSettingsModerationVerificationDescription =>
      'Выберите, что должны иметь участники, прежде чем они смогут публиковать сообщения или писать личные сообщения другим участникам сообщества.';

  @override
  String get guildSettingsModerationVerificationRolesBypass =>
      'Участники с ролями могут обходить эти проверки. Для открытых сообществ рекомендуем включить верификацию.';

  @override
  String get guildSettingsModerationVerificationDiscoveryNote =>
      'Сообщества в разделе «Обзор» должны требовать как минимум подтвержденный адрес электронной почты. Пока ваше сообщество размещено в разделе «Обзор», выбрать «Нет» нельзя.';

  @override
  String get guildSettingsModerationMatureTitle =>
      'Контент для взрослых и предупреждения о контенте';

  @override
  String get guildSettingsModerationMatureSectionDescription =>
      'Настройте маркировку контента для взрослых и необязательные предупреждения о контенте для участников.';

  @override
  String get guildSettingsModerationMatureToggle => 'Контент для взрослых';

  @override
  String get guildSettingsModerationMatureToggleDescription =>
      'Отметьте это сообщество как содержащее контент для взрослых.';

  @override
  String get guildSettingsVerificationNone => 'Нет';

  @override
  String get guildSettingsVerificationNoneDescription =>
      'Проверка не требуется.';

  @override
  String get guildSettingsVerificationLow => 'Низкий';

  @override
  String get guildSettingsVerificationLowDescription =>
      'Требуется подтвержденный адрес электронной почты.';

  @override
  String get guildSettingsVerificationMedium => 'Средний';

  @override
  String get guildSettingsVerificationMediumDescription =>
      'Требуется подтвержденный адрес электронной почты и учетная запись возрастом не менее 5 минут.';

  @override
  String get guildSettingsVerificationHigh => 'Высокий';

  @override
  String get guildSettingsVerificationHighDescription =>
      'Всё то же, что и на среднем уровне, плюс членство в сообществе не менее 10 минут.';

  @override
  String get guildSettingsAuditLogDescription =>
      'Отслеживайте действия модераторов в сообществе.';

  @override
  String get guildSettingsAuditLogEmpty => 'Пока нет записей';

  @override
  String get guildSettingsAuditLogEmptyDescription =>
      'Здесь будут отображаться действия модерации и изменения сообщества.';

  @override
  String get guildSettingsAuditLogFilterAllUsers => 'Все пользователи';

  @override
  String get guildSettingsAuditLogFilterAllActions => 'Все действия';

  @override
  String get guildSettingsAuditLogNoReason => 'Причина не указана.';

  @override
  String get guildSettingsAuditLogUnknownUser => 'Неизвестный пользователь';

  @override
  String get guildSettingsAuditLogReason => 'Причина';

  @override
  String get guildSettingsAuditLogSomeone => 'кто-то';

  @override
  String get guildSettingsAuditLogSomething => 'что-то';

  @override
  String get guildSettingsAuditLogUnknownEntity => 'неизвестный объект';

  @override
  String get guildSettingsAuditLogNothing => 'ничего';

  @override
  String get guildSettingsAuditLogUnknownTarget => 'Неизвестный объект';

  @override
  String get auditLogActionGuildUpdate => 'Сообщество обновлено';

  @override
  String get auditLogActionChannelCreate => 'Канал создан';

  @override
  String get auditLogActionChannelUpdate => 'Канал обновлен';

  @override
  String get auditLogActionChannelDelete => 'Канал удалён';

  @override
  String get auditLogActionThreadCreate => 'Ветка создана';

  @override
  String get auditLogActionThreadUpdate => 'Ветка обновлена';

  @override
  String get auditLogActionThreadDelete => 'Ветка удалена';

  @override
  String get auditLogActionChannelOverwriteCreate =>
      'Перезапись канала добавлена';

  @override
  String get auditLogActionChannelOverwriteUpdate =>
      'Перезапись канала обновлена';

  @override
  String get auditLogActionChannelOverwriteDelete =>
      'Перезапись канала удалена';

  @override
  String get auditLogActionMemberKick => 'Участник исключен';

  @override
  String get auditLogActionMemberPrune => 'Участники удалены';

  @override
  String get auditLogActionMemberBanAdd => 'Участник забанен';

  @override
  String get auditLogActionMemberBanRemove => 'Участник разбанен';

  @override
  String get auditLogActionMemberUpdate => 'Участник изменен';

  @override
  String get auditLogActionMemberRoleUpdate => 'Роли участника обновлены';

  @override
  String get auditLogActionMemberMove => 'Участник перемещен';

  @override
  String get auditLogActionMemberDisconnect => 'Участник отключен';

  @override
  String get auditLogActionBotAdd => 'Бот добавлен';

  @override
  String get auditLogActionRoleCreate => 'Роль создана';

  @override
  String get auditLogActionRoleUpdate => 'Роль обновлена';

  @override
  String get auditLogActionRoleDelete => 'Роль удалена';

  @override
  String get auditLogActionInviteCreate => 'Приглашение создано';

  @override
  String get auditLogActionInviteUpdate => 'Приглашение обновлено';

  @override
  String get auditLogActionInviteDelete => 'Приглашение удалено';

  @override
  String get auditLogActionWebhookCreate => 'Вебхук создан';

  @override
  String get auditLogActionWebhookUpdate => 'Вебхук обновлён';

  @override
  String get auditLogActionWebhookDelete => 'Вебхук удалён';

  @override
  String get auditLogActionEmojiCreate => 'Эмодзи создан';

  @override
  String get auditLogActionEmojiUpdate => 'Эмодзи обновлён';

  @override
  String get auditLogActionEmojiDelete => 'Эмодзи удалён';

  @override
  String get auditLogActionStickerCreate => 'Стикер создан';

  @override
  String get auditLogActionStickerUpdate => 'Стикер обновлен';

  @override
  String get auditLogActionStickerDelete => 'Стикер удален';

  @override
  String get auditLogActionMessageDelete => 'Сообщение удалено';

  @override
  String get auditLogActionMessageBulkDelete => 'Сообщения удалены';

  @override
  String get auditLogActionMessagePin => 'Сообщение закреплено';

  @override
  String get auditLogActionMessageUnpin => 'Сообщение откреплено';

  @override
  String auditLogSummaryGuildUpdate(String actor) {
    return '$actor обновил(а) настройки сообщества.';
  }

  @override
  String auditLogSummaryChannelCreate(String actor, String target) {
    return '$actor создал(а) канал $target.';
  }

  @override
  String auditLogSummaryChannelUpdate(String actor, String target) {
    return '$actor обновил(а) канал $target.';
  }

  @override
  String auditLogSummaryChannelDelete(String actor, String target) {
    return '$actor удалил(а) канал $target.';
  }

  @override
  String auditLogSummaryThreadCreate(String actor, String target) {
    return '$actor создал(а) ветку $target.';
  }

  @override
  String auditLogSummaryThreadUpdate(String actor, String target) {
    return '$actor обновил(а) ветку $target.';
  }

  @override
  String auditLogSummaryThreadDelete(String actor, String target) {
    return '$actor удалил(а) ветку $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreate(String actor, String target) {
    return '$actor добавил(а) разрешения для канала $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor добавил(а) разрешения для канала $target в канале $channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdate(String actor, String target) {
    return '$actor обновил(а) разрешения для канала $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor обновил(а) разрешения для канала $target в канале $channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteDelete(String actor, String target) {
    return '$actor удалил(а) разрешения для канала $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteDeleteInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor удалил(а) разрешения для канала $target в канале $channel.';
  }

  @override
  String auditLogSummaryMemberKick(String actor, String target) {
    return '$actor исключил(а) $target.';
  }

  @override
  String auditLogSummaryMemberBanAdd(String actor, String target) {
    return '$actor заблокировал(а) $target.';
  }

  @override
  String auditLogSummaryMemberBanRemove(String actor, String target) {
    return '$actor разблокировал(а) $target.';
  }

  @override
  String auditLogSummaryMemberUpdate(String actor, String target) {
    return '$actor обновил(а) $target.';
  }

  @override
  String auditLogSummaryMemberRoleUpdate(String actor, String target) {
    return '$actor обновил(а) роли для $target.';
  }

  @override
  String auditLogSummaryMemberPrune(String actor) {
    return '$actor удалил(а) неактивных участников.';
  }

  @override
  String auditLogSummaryMemberPruneDays(String actor, int days) {
    return '$actor удалил(а) участников, неактивных в течение $days дней.';
  }

  @override
  String auditLogSummaryMemberMove(String actor, String target) {
    return '$actor переместил(а) $target в другой голосовой канал.';
  }

  @override
  String auditLogSummaryMemberMoveToChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor переместил(а) $target в канал $channel.';
  }

  @override
  String auditLogSummaryMemberDisconnect(String actor, String target) {
    return '$actor отключил(а) $target от голосового канала.';
  }

  @override
  String auditLogSummaryBotAdd(String actor, String target) {
    return '$actor добавил(а) бота $target.';
  }

  @override
  String auditLogSummaryRoleCreate(String actor, String target) {
    return '$actor создал(а) роль $target.';
  }

  @override
  String auditLogSummaryRoleUpdate(String actor, String target) {
    return '$actor обновил(а) роль $target.';
  }

  @override
  String auditLogSummaryRoleDelete(String actor, String target) {
    return '$actor удалил(а) роль $target.';
  }

  @override
  String auditLogSummaryInviteCreate(String actor, String target) {
    return '$actor создал(а) приглашение $target.';
  }

  @override
  String auditLogSummaryInviteCreateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor создал(а) приглашение $target для канала $channel.';
  }

  @override
  String auditLogSummaryInviteUpdate(String actor, String target) {
    return '$actor обновил(а) приглашение $target.';
  }

  @override
  String auditLogSummaryInviteUpdateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor обновил(а) приглашение $target для канала $channel.';
  }

  @override
  String auditLogSummaryInviteDelete(String actor, String target) {
    return '$actor удалил(а) приглашение $target.';
  }

  @override
  String auditLogSummaryInviteDeleteForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor удалил(а) приглашение $target для канала $channel.';
  }

  @override
  String auditLogSummaryWebhookCreate(String actor, String target) {
    return '$actor создал(а) вебхук $target.';
  }

  @override
  String auditLogSummaryWebhookUpdate(String actor, String target) {
    return '$actor обновил(а) вебхук $target.';
  }

  @override
  String auditLogSummaryWebhookDelete(String actor, String target) {
    return '$actor удалил(а) вебхук $target.';
  }

  @override
  String auditLogSummaryEmojiCreate(String actor, String target) {
    return '$actor добавил(а) эмодзи $target.';
  }

  @override
  String auditLogSummaryEmojiUpdate(String actor, String target) {
    return '$actor обновил(а) эмодзи $target.';
  }

  @override
  String auditLogSummaryEmojiDelete(String actor, String target) {
    return '$actor удалил(а) эмодзи $target.';
  }

  @override
  String auditLogSummaryStickerCreate(String actor, String target) {
    return '$actor добавил(а) стикер $target.';
  }

  @override
  String auditLogSummaryStickerUpdate(String actor, String target) {
    return '$actor обновил(а) стикер $target.';
  }

  @override
  String auditLogSummaryStickerDelete(String actor, String target) {
    return '$actor удалил(а) стикер $target.';
  }

  @override
  String auditLogSummaryMessageDelete(String actor) {
    return '$actor удалил(а) сообщение.';
  }

  @override
  String auditLogSummaryMessageDeleteInChannel(String actor, String channel) {
    return '$actor удалил(а) сообщение в канале $channel.';
  }

  @override
  String auditLogSummaryMessageBulkDelete(String actor) {
    return '$actor удалил(а) несколько сообщений.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCount(String actor, int count) {
    return '$actor удалил(а) $count сообщений.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteInChannel(
    String actor,
    String channel,
  ) {
    return '$actor удалил(а) несколько сообщений в канале $channel.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCountInChannel(
    String actor,
    int count,
    String channel,
  ) {
    return '$actor удалил(а) $count сообщений в канале $channel.';
  }

  @override
  String auditLogSummaryMessagePin(String actor) {
    return '$actor закрепил(а) сообщение.';
  }

  @override
  String auditLogSummaryMessagePinInChannel(String actor, String channel) {
    return '$actor закрепил(а) сообщение в канале $channel.';
  }

  @override
  String auditLogSummaryMessageUnpin(String actor) {
    return '$actor открепил(а) сообщение.';
  }

  @override
  String auditLogSummaryMessageUnpinInChannel(String actor, String channel) {
    return '$actor открепил(а) сообщение в канале $channel.';
  }

  @override
  String auditLogSummaryDefault(String actor, String target) {
    return '$actor выполнил(а) действие аудита над $target.';
  }

  @override
  String auditLogChangeUpdatedFromTo(
    String field,
    String oldValue,
    String newValue,
  ) {
    return 'Обновлено $field с $oldValue на $newValue.';
  }

  @override
  String auditLogChangeSetTo(String field, String newValue) {
    return 'Установлено значение $field: $newValue.';
  }

  @override
  String auditLogChangeCleared(String field, String oldValue) {
    return 'Очищено поле $field (было $oldValue).';
  }

  @override
  String auditLogChangeUpdated(String field) {
    return 'Обновлено поле $field.';
  }

  @override
  String auditLogChangeRenamedCommunity(String name) {
    return 'Сообщество переименовано в $name.';
  }

  @override
  String get auditLogChangeUpdatedCommunityIcon =>
      'Значок сообщества обновлен.';

  @override
  String get auditLogChangePausedInvites => 'Приглашения приостановлены.';

  @override
  String get auditLogChangeResumedInvites => 'Приглашения возобновлены.';

  @override
  String get auditLogChangeTurnedOnDetachedBanner =>
      'Откреплённый баннер включен.';

  @override
  String get auditLogChangeTurnedOffDetachedBanner =>
      'Откреплённый баннер выключен.';

  @override
  String get auditLogChangeAllowedFlexibleChannelNames =>
      'Разрешены гибкие названия текстовых каналов.';

  @override
  String get auditLogChangeDisallowedFlexibleChannelNames =>
      'Гибкие названия текстовых каналов больше не разрешены.';

  @override
  String get auditLogChangeHidOwnerCrown =>
      'Корона владельца сообщества скрыта.';

  @override
  String get auditLogChangeShowedOwnerCrown =>
      'Корона владельца сообщества больше не скрыта.';

  @override
  String get auditLogChangeAllowedEmojiCloning =>
      'Другим разрешено копировать эмодзи этого сообщества.';

  @override
  String get auditLogChangeStoppedEmojiCloning =>
      'Другим больше не разрешено копировать эмодзи этого сообщества.';

  @override
  String get auditLogChangeAllowedStickerCloning =>
      'Другим разрешено копировать стикеры этого сообщества.';

  @override
  String get auditLogChangeStoppedStickerCloning =>
      'Другим больше не разрешено копировать стикеры этого сообщества.';

  @override
  String auditLogChangeRenamedChannel(String name) {
    return 'Канал переименован в $name.';
  }

  @override
  String get auditLogChangeClearedTopic => 'Тема очищена.';

  @override
  String auditLogChangeUpdatedTopic(String topic) {
    return 'Тема обновлена: $topic.';
  }

  @override
  String get auditLogChangeEnabledMatureContent =>
      'Включен контент для взрослых.';

  @override
  String get auditLogChangeDisabledMatureContent =>
      'Контент для взрослых отключен.';

  @override
  String auditLogChangeSetNickname(String nickname) {
    return 'Установлен никнейм: $nickname.';
  }

  @override
  String auditLogChangeRemovedNickname(String nickname) {
    return 'Удален никнейм $nickname.';
  }

  @override
  String get auditLogChangeMutedMember => 'Участник заглушен.';

  @override
  String get auditLogChangeUnmutedMember => 'Участник разглушен.';

  @override
  String get auditLogChangeDeafenedMember => 'Участник отключен от звука.';

  @override
  String get auditLogChangeUndeafenedMember => 'Участник включен в звук.';

  @override
  String auditLogChangeAddedRoles(String roles) {
    return 'Добавлены роли: $roles.';
  }

  @override
  String auditLogChangeRemovedRoles(String roles) {
    return 'Удалены роли: $roles.';
  }

  @override
  String auditLogChangeRoleEmojiSet(String emoji) {
    return 'Установлен значок роли: $emoji';
  }

  @override
  String auditLogChangeRoleEmojiChanged(String oldEmoji, String newEmoji) {
    return 'Изменён значок роли с $oldEmoji на $newEmoji';
  }

  @override
  String get auditLogChangeRoleEmojiRemoved => 'Удален значок роли';

  @override
  String get auditLogChangeRoleIconSet =>
      'Установлен пользовательский значок роли';

  @override
  String get auditLogChangeRoleIconChanged =>
      'Изменён пользовательский значок роли';

  @override
  String get auditLogChangeRoleIconRemoved =>
      'Удалён пользовательский значок роли';

  @override
  String auditLogOptionChannel(String value) {
    return 'Канал: $value.';
  }

  @override
  String auditLogOptionMessage(String value) {
    return 'Сообщение: $value.';
  }

  @override
  String auditLogOptionInvitedBy(String value) {
    return 'Приглашен(а) $value.';
  }

  @override
  String auditLogOptionDeletedMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Удалено $count сообщений.',
      one: 'Удалено $count сообщение.',
    );
    return '$_temp0';
  }

  @override
  String auditLogOptionRemovedMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Удалено $count участников.',
      one: 'Удален $count участник.',
    );
    return '$_temp0';
  }

  @override
  String get auditLogOptionInviteNeverExpires =>
      'Это приглашение никогда не истечет.';

  @override
  String get auditLogOptionTemporaryMembership =>
      'Предоставляет временное членство.';

  @override
  String get auditLogOptionPermanentMembership =>
      'Предоставляет постоянное членство.';

  @override
  String get guildSettingsWebhooksDescription =>
      'Просматривайте вебхуки, настроенные для вашего сообщества, и управляйте ими.';

  @override
  String get guildSettingsWebhooksEmpty => 'Вебхуков нет';

  @override
  String guildSettingsWebhooksEmptyDescription(String channelSettingsPath) {
    return 'В этом сообществе пока нет веб-хуков. Перейдите в $channelSettingsPath, чтобы создать один.';
  }

  @override
  String guildSettingsWebhooksPermissionRequired(String permission) {
    return 'Чтобы просматривать и редактировать веб-хуки для этого сообщества, вам нужно разрешение \"$permission\".';
  }

  @override
  String get guildSettingsWebhooksLoadFailedTitle =>
      'Не удалось загрузить вебхуки';

  @override
  String get guildSettingsWebhooksLoadFailedDescription =>
      'Произошла ошибка при загрузке вебхуков. Повторите попытку.';

  @override
  String get guildSettingsWebhooksUpdated => 'Вебхуки обновлены';

  @override
  String get guildSettingsWebhooksUpdateFailed => 'Не удалось обновить вебхуки';

  @override
  String get guildSettingsUnknownChannel => 'Неизвестный канал';

  @override
  String get guildSettingsCopiedUrl => 'Ссылка скопирована в буфер обмена';

  @override
  String get guildSettingsDiscoveryDescription =>
      'Разместите сообщество в разделе «Обзор», чтобы другие могли его найти и присоединиться.';

  @override
  String get guildSettingsDiscoveryNotEnoughMembersTitle =>
      'Недостаточно участников';

  @override
  String guildSettingsDiscoveryNotEligible(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count участников',
      many: '$count участников',
      few: '$count участников',
      one: '$count участника',
    );
    return 'Чтобы разместить сообщество в разделе «Обзор», в нем должно быть не менее $_temp0.';
  }

  @override
  String get guildSettingsDiscoveryStatusLabel => 'Статус:';

  @override
  String get guildSettingsDiscoveryStatusPending => 'В ожидании';

  @override
  String get guildSettingsDiscoveryStatusApproved => 'Одобрено';

  @override
  String get guildSettingsDiscoveryStatusRejected => 'Отклонено';

  @override
  String get guildSettingsDiscoveryStatusRemoved => 'Удалено';

  @override
  String guildSettingsDiscoveryReason(String reason) {
    return 'Причина: $reason';
  }

  @override
  String get guildSettingsDiscoveryApprovedInfo =>
      'Ваше сообщество размещено в разделе «Обзор». Вы можете обновить данные карточки ниже или отозвать заявку, чтобы убрать его оттуда.';

  @override
  String get guildSettingsDiscoveryPendingInfo =>
      'Ваша заявка находится на рассмотрении. Вы можете обновить данные объявления или отозвать заявку.';

  @override
  String get guildSettingsDiscoveryCategory => 'Категория';

  @override
  String get guildSettingsDiscoveryCategoryHelp =>
      'Выберите категорию, которая лучше всего описывает ваше сообщество. Вы можете изменить ее в любое время.';

  @override
  String get guildSettingsDiscoveryPrimaryLanguage => 'Основной язык';

  @override
  String get guildSettingsDiscoveryPrimaryLanguageHelp =>
      'Язык, на котором говорит большинство участников вашего сообщества. По нему фильтруются результаты в разделе «Обзор».';

  @override
  String get guildSettingsDiscoveryDescriptionField => 'Описание';

  @override
  String get guildSettingsDiscoveryDescriptionPlaceholder =>
      'Опишите, чему посвящено ваше сообщество';

  @override
  String get guildSettingsDiscoveryDescriptionRequired => 'Требуется описание.';

  @override
  String guildSettingsDiscoveryDescriptionMinLength(int minLength) {
    return 'Описание должно быть не менее $minLength символов.';
  }

  @override
  String guildSettingsDiscoveryDescriptionMaxLength(int maxLength) {
    return 'Описание должно быть не длиннее $maxLength символов.';
  }

  @override
  String get guildSettingsDiscoveryTags => 'Пользовательские теги';

  @override
  String guildSettingsDiscoveryTagsHelp(int maxTags) {
    return 'До $maxTags тегов помогут людям найти ваше сообщество. Они показываются, когда люди ищут в разделе «Обзор».';
  }

  @override
  String get guildSettingsDiscoveryTagsHint => 'Добавьте тег и нажмите Enter';

  @override
  String get guildSettingsDiscoveryAddTag => 'Добавить';

  @override
  String guildSettingsDiscoveryRemoveTag(String tag) {
    return 'Удалить тег $tag';
  }

  @override
  String get guildSettingsDiscoveryTagErrorTitle => 'Не удалось добавить тег';

  @override
  String guildSettingsDiscoveryTagRequirements(int maxLength) {
    return 'Теги должны содержать от 2 до $maxLength буквенно-цифровых символов.';
  }

  @override
  String guildSettingsDiscoveryTagLimit(int maxTags) {
    return 'Вы можете добавить не более $maxTags тегов.';
  }

  @override
  String get guildSettingsDiscoveryApply => 'Применить';

  @override
  String get guildSettingsDiscoverySave => 'Сохранить';

  @override
  String get guildSettingsDiscoveryWithdraw => 'Отозвать';

  @override
  String get guildSettingsDiscoveryApplicationSent =>
      'Заявка в раздел «Обзор» отправлена';

  @override
  String get guildSettingsDiscoveryListingUpdated =>
      'Карточка в разделе «Обзор» обновлена';

  @override
  String get guildSettingsDiscoveryApplicationWithdrawn =>
      'Заявка в раздел «Обзор» отозвана';

  @override
  String get guildSettingsDiscoveryWithdrawErrorTitle =>
      'Не удалось отозвать заявку';

  @override
  String get guildSettingsDiscoveryWithdrawErrorDescription =>
      'Повторите попытку позже.';

  @override
  String get guildSettingsMembersSearchHint =>
      'Поиск по имени пользователя или ID';

  @override
  String guildSettingsMembersResultsTitle(int count) {
    return '$count участников';
  }

  @override
  String get guildMembersRecentTitle => 'Недавние участники';

  @override
  String guildMembersShowingCount(int displayedCount, int totalCount) {
    return 'Показано $displayedCount из $totalCount участников';
  }

  @override
  String get guildMembersSort => 'Сортировка';

  @override
  String get guildSettingsMembersSortNewest => 'Сначала новые';

  @override
  String get guildMembersSortOldest => 'Сначала старые';

  @override
  String get guildMembersColumnName => 'Название';

  @override
  String get guildMembersColumnMemberSince => 'Участник с';

  @override
  String guildMembersColumnJoinedProduct(String productName) {
    return 'В $productName с';
  }

  @override
  String get guildMembersColumnJoinMethod => 'Способ вступления';

  @override
  String get guildMembersColumnRoles => 'Роли';

  @override
  String get guildMembersFilterMemberSince => 'Фильтровать по дате вступления';

  @override
  String get guildMembersFilterJoinedProduct =>
      'Фильтровать по дате создания аккаунта';

  @override
  String get guildMembersFilterJoinMethod =>
      'Фильтровать по способу присоединения';

  @override
  String get guildMembersFilterRoles => 'Фильтровать по ролям';

  @override
  String get guildMembersFilterAll => 'Все';

  @override
  String get guildMembersFilterPast1Hour => 'Последний час';

  @override
  String get guildMembersFilterPast24Hours => 'Последние 24 часа';

  @override
  String get guildMembersFilterPast7Days => 'Последние 7 дней';

  @override
  String get guildMembersFilterPast2Weeks => 'Последние 2 недели';

  @override
  String get guildMembersFilterPast3Weeks => 'Последние 3 недели';

  @override
  String get guildMembersFilterPast4Weeks => 'Последние 4 недели';

  @override
  String get guildMembersFilterPast3Months => 'Последние 3 месяца';

  @override
  String get guildMembersFilterCustomRange => 'Свой период...';

  @override
  String get guildMembersDateRangeTitle => 'Выбрать период';

  @override
  String get guildMembersDateAfter => 'После даты';

  @override
  String get guildMembersDateBefore => 'До даты';

  @override
  String get guildMembersClearAll => 'Сбросить все';

  @override
  String get guildMembersRowsPerPage => 'Строк на странице';

  @override
  String get guildMembersEmptySearch => 'По этому запросу никого не найдено.';

  @override
  String get guildMembersLoadError =>
      'Не удалось загрузить участников. Повторите попытку позже.';

  @override
  String get guildMembersIndexing => 'Индексируем участников…';

  @override
  String get guildMembersJoinSourceCreator => 'Создатель сообщества';

  @override
  String get guildMembersJoinSourceInvite => 'Пригласить';

  @override
  String guildMembersJoinSourceInviteCode(String code) {
    return 'Приглашение ($code)';
  }

  @override
  String guildMembersJoinSourceInvitedBy(String name) {
    return 'Пригласил(а) $name';
  }

  @override
  String get guildMembersJoinSourceVanityUrl => 'Короткая ссылка';

  @override
  String get guildMembersJoinSourceBotInvite => 'Приглашение бота';

  @override
  String get guildMembersJoinSourcePlatformAdmin => 'Администратор платформы';

  @override
  String get guildMembersJoinSourceDiscovery => 'Обзор';

  @override
  String get guildMembersJoinMethodUnknown => 'Неизвестно';

  @override
  String get guildMembersCommunityOwner => 'Владелец сообщества';

  @override
  String get guildMembersViewAllRoles => 'Посмотреть все роли';

  @override
  String get guildMembersJoinedJustNow => 'Только что';

  @override
  String guildMembersJoinedMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count минут назад',
      one: '1 минуту назад',
    );
    return '$_temp0';
  }

  @override
  String guildMembersJoinedHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count часа назад',
      one: '1 час назад',
    );
    return '$_temp0';
  }

  @override
  String get guildMembersChannelListLabel => 'Участники';

  @override
  String get guildSettingsInvitesTitle => 'Приглашения';

  @override
  String get guildSettingsInvitesDescription =>
      'Посмотреть все приглашения в это сообщество. Чтобы создать новое приглашение, перейдите в канал и воспользуйтесь кнопкой приглашения.';

  @override
  String get guildSettingsInvitesEmpty => 'Нет ссылок-приглашений';

  @override
  String get guildSettingsInvitesEmptyDescription =>
      'В этом сообществе пока нет ссылок-приглашений. Перейдите в канал и создайте приглашение, чтобы пригласить людей.';

  @override
  String get guildSettingsInvitesLoadFailedTitle =>
      'Не удалось загрузить приглашения';

  @override
  String get guildSettingsInvitesLoadFailedDescription =>
      'Произошла ошибка при загрузке приглашений. Повторите попытку.';

  @override
  String get guildSettingsInvitesTryAgain => 'Повторить';

  @override
  String get guildSettingsInvitesShowCreatedDate =>
      'Показывать дату создания вместо даты истечения';

  @override
  String get guildSettingsInvitesPauseInvites => 'Приостановить приглашения';

  @override
  String get guildSettingsInvitesEnableInvites => 'Включить приглашения';

  @override
  String get guildSettingsInvitesPauseForCommunityTitle =>
      'Приостановить приглашения в это сообщество';

  @override
  String get guildSettingsInvitesEnableForCommunityTitle =>
      'Включить приглашения для этого сообщества';

  @override
  String get guildSettingsInvitesPauseConfirmDescription =>
      'Приостановить приглашения? Новые пользователи не смогут присоединиться по ссылкам-приглашениям, пока вы их снова не включите. На существующих участниках это не отразится.';

  @override
  String get guildSettingsInvitesEnableConfirmDescription =>
      'Включить приглашения? Пользователи снова смогут присоединяться к сообществу по ссылкам-приглашениям.';

  @override
  String get guildSettingsInvitesPause => 'Пауза';

  @override
  String get guildSettingsInvitesPausedForCommunity =>
      'Приглашения для этого сообщества приостановлены.';

  @override
  String guildSettingsInvitesPausedBecauseRaid(String productName) {
    return 'Приглашения приостановлены, так как $productName обнаружил возможный рейд. Новые пользователи пока не могут присоединиться.';
  }

  @override
  String get guildSettingsInvitesLabelInviter => 'Пригласивший:';

  @override
  String get guildSettingsInvitesLabelChannel => 'Канал:';

  @override
  String get guildSettingsInvitesLabelCode => 'Код:';

  @override
  String get guildSettingsInvitesLabelUses => 'Число использований:';

  @override
  String get guildSettingsInvitesLabelCreated => 'Создано:';

  @override
  String get guildSettingsInvitesLabelExpires => 'Истекает:';

  @override
  String get guildSettingsInvitesUnknown => 'Неизвестно';

  @override
  String get guildSettingsInvitesNoCategory => 'Без категории';

  @override
  String get guildSettingsInvitesExpired => 'Истек срок действия';

  @override
  String get guildSettingsInvitesNever => 'Никогда';

  @override
  String get guildSettingsInvitesCopyLink => 'Скопировать ссылку-приглашение';

  @override
  String get guildSettingsInvitesRevoke => 'Отозвать приглашение';

  @override
  String get guildSettingsInvitesRevokeFailedTitle =>
      'Не удалось отозвать приглашение';

  @override
  String get guildSettingsInvitesRevokeFailedDescription =>
      'Ссылка всё ещё может работать. Повторите попытку чуть позже.';

  @override
  String get guildSettingsBansDescription =>
      'Просматривайте забаненных пользователей и управляйте ими.';

  @override
  String get guildSettingsBansSearchHint => 'Поиск по банам';

  @override
  String get guildSettingsBansEmpty => 'Нет заблокированных пользователей.';

  @override
  String get guildSettingsBanExpiresLabel => 'Истекает';

  @override
  String get guildSettingsBansNoSearchResults =>
      'Не найдено ни одного бана по вашему запросу.';

  @override
  String get guildSettingsBanDetailsTitle => 'Подробности бана';

  @override
  String get guildSettingsBanViewDetails => 'Посмотреть детали';

  @override
  String get guildSettingsBannedOn => 'Дата бана';

  @override
  String get guildSettingsBannedBy => 'Кем забанен';

  @override
  String get guildSettingsRevokeBanTitle => 'Разбанить';

  @override
  String guildSettingsRevokeBanDescription(String displayName) {
    return 'Вы уверены, что хотите отменить блокировку для $displayName? Он сможет снова присоединиться к сообществу.';
  }

  @override
  String guildSettingsRevokeBanSuccess(String displayName) {
    return 'Блокировка для $displayName отменена';
  }

  @override
  String get guildSettingsCommunitySettings => 'Настройки сообщества';

  @override
  String get guildSettingsDeleteCommunity => 'Удалить сообщество';

  @override
  String get guildSettingsDeleteCommunityConfirm =>
      'Вы уверены, что хотите удалить это сообщество? Это действие необратимо. Все каналы, сообщения и настройки будут удалены безвозвратно.';

  @override
  String get guildSettingsCommunityDeleted => 'Сообщество удалено';

  @override
  String get guildSettingsDeleteCommunityFailed =>
      'Не удалось удалить это сообщество';

  @override
  String get guildSettingsCategoryExpressions => 'Выражения';

  @override
  String get guildSettingsCategoryCommunity => 'Сообщество';

  @override
  String get guildSettingsCategoryIntegrations => 'Интеграции';

  @override
  String get guildSettingsCategoryPeople => 'Люди';

  @override
  String get guildSettingsOverviewBrandingTitle => 'Оформление';

  @override
  String get guildSettingsOverviewBrandingDescription =>
      'Обновите значок, название, баннер и фон приглашения';

  @override
  String get guildSettingsOverviewBannerUpload => 'Загрузить баннер';

  @override
  String get guildSettingsOverviewIdleTitle => 'Настройки неактивности';

  @override
  String get guildSettingsOverviewIdleDescription =>
      'Настройте AFK-канал и время ожидания';

  @override
  String get guildSettingsOverviewSystemTitle => 'Система и приветствие';

  @override
  String get guildSettingsOverviewSystemDescription =>
      'Выберите назначение для системных и приветственных сообщений';

  @override
  String get guildSettingsOverviewNotificationsTitle =>
      'Уведомления по умолчанию';

  @override
  String get guildSettingsOverviewNotificationsLargeGuild =>
      'В сообществах, где более 250 участников, автоматически устанавливается режим уведомлений «Только упоминания». Ваши исходные настройки сохранятся и будут восстановлены, если число участников сообщества станет меньше 250.';

  @override
  String get guildSettingsOverviewFlexibleNames =>
      'Разрешить гибкие названия текстовых каналов';

  @override
  String get guildSettingsOverviewHideOwnerCrown =>
      'Скрыть корону владельца сообщества';

  @override
  String get guildSettingsOverviewDetachedBanner => 'Откреплённый баннер';

  @override
  String get guildSettingsOverviewDetachedBannerHint =>
      'Показывает баннер в отдельном разделе под заголовком сообщества.';

  @override
  String get guildSettingsOverviewUploadIcon => 'Загрузить значок';

  @override
  String get guildSettingsOverviewRemoveImage => 'Удалить';

  @override
  String get guildSettingsOverviewSplashTitle => 'Фон приглашения';

  @override
  String get guildSettingsOverviewEmbedSplashTitle => 'Фон чата';

  @override
  String get guildSettingsOverviewUploadBackground => 'Загрузить фон';

  @override
  String get guildSettingsOverviewNoCommunityBanner => 'Без баннера сообщества';

  @override
  String get guildSettingsOverviewNoInviteBackground => 'Без фона приглашения';

  @override
  String get guildSettingsOverviewInvitePreviewTitle => 'Предпросмотр';

  @override
  String get guildSettingsOverviewInvitePreviewHint =>
      'Посмотрите, как ваше приглашение выглядит для посетителей.';

  @override
  String get guildSettingsOverviewTextChannelNamesTitle =>
      'Названия текстовых каналов';

  @override
  String get guildSettingsOverviewOwnerCrownTitle =>
      'Корона владельца сообщества';

  @override
  String get guildSettingsOverviewOwnerCrownDescription =>
      'Настройте, будет ли значок короны отображаться рядом с владельцем сообщества';

  @override
  String get guildSettingsSplashCardAlignment => 'Выравнивание карточки';

  @override
  String get guildSettingsSplashAlignmentCenter => 'По центру';

  @override
  String get guildSettingsSplashAlignmentLeft => 'Слева';

  @override
  String get guildSettingsSplashAlignmentRight => 'Справа';

  @override
  String get guildSettingsSplashAlignmentHint =>
      'Применяется только на широких экранах.';

  @override
  String get permissionReadMessageHistory => 'Читать историю сообщений';

  @override
  String guildSettingsOverviewMessageHistoryTitle(String permission) {
    return 'Изменить, что могут видеть пользователи без \"$permission\"';
  }

  @override
  String guildSettingsOverviewMessageHistoryDescription(String permission) {
    return 'Используйте отдельное окно для установки даты среза истории сообщений для участников, у которых нет разрешения $permission.';
  }

  @override
  String get guildSettingsOverviewMessageHistoryOpen =>
      'Настроить порог истории сообщений';

  @override
  String get guildSettingsMessageHistoryThresholdTitle =>
      'Порог истории сообщений';

  @override
  String get guildSettingsMessageHistoryThresholdEnable =>
      'Включить порог истории сообщений';

  @override
  String get guildSettingsMessageHistoryThresholdDate => 'Дата отсчёта';

  @override
  String get guildSettingsMessageHistoryThresholdDateHint =>
      'Участники без разрешения «Читать историю сообщений» смогут просматривать сообщения, отправленные после этой даты.';

  @override
  String get guildSettingsMessageHistoryThresholdUpdated =>
      'Порог истории сообщений обновлен';

  @override
  String get guildSettingsOverviewFlexibleNamesHint =>
      'Разрешить заглавные буквы и пробелы в названиях текстовых каналов. Если отключено, названия будут только строчными с дефисами и подчеркиваниями.';

  @override
  String get guildSettingsOverviewHideOwnerCrownHint =>
      'Скрывает значок короны рядом с владельцем сообщества на всех поверхностях.';

  @override
  String get guildSettingsAnimatedIconRequiresFeature =>
      'Анимированные значки требуют функции сообщества «Анимированный значок».';

  @override
  String get guildSettingsAnimatedBannerRequiresFeature =>
      'Анимированные баннеры требуют функции сообщества «Анимированный баннер».';

  @override
  String get guildSettingsAfkChannel => 'AFK-канал';

  @override
  String get guildSettingsAfkChannelHint =>
      'Перемещать участников в этот канал, когда они неактивны.';

  @override
  String get guildSettingsNoAfkChannel => 'Нет AFK-канала';

  @override
  String get guildSettingsAfkTimeout => 'Время ожидания неактивности';

  @override
  String get guildSettingsAfkTimeout1Min => '1 минута';

  @override
  String get guildSettingsAfkTimeout5Min => '5 минут';

  @override
  String get guildSettingsAfkTimeout15Min => '15 минут';

  @override
  String get guildSettingsAfkTimeout30Min => '30 минут';

  @override
  String get guildSettingsAfkTimeout1Hour => '1 час';

  @override
  String guildSettingsAfkTimeoutSeconds(int seconds) {
    return '$seconds секунд';
  }

  @override
  String get guildSettingsSystemChannel => 'Канал назначения';

  @override
  String get guildSettingsSystemChannelHint =>
      'Приветственные и системные сообщения будут появляться здесь.';

  @override
  String get guildSettingsNoSystemChannel => 'Нет системного канала';

  @override
  String get guildSettingsHideJoinMessages =>
      'Скрыть сообщения о присоединении';

  @override
  String get guildSettingsHideJoinMessagesHint =>
      'Подавляет сообщения о входе в целевой канал.';

  @override
  String get guildSettingsDefaultNotifications =>
      'Настройки уведомлений по умолчанию';

  @override
  String get guildSettingsNotificationsAll => 'Все сообщения';

  @override
  String get guildSettingsNotificationsAllDescription =>
      'Уведомлять обо всех сообщениях';

  @override
  String get guildSettingsNotificationsMentions => 'Только упоминания';

  @override
  String get guildSettingsNotificationsMentionsDescription =>
      'Уведомлять только об упоминаниях';

  @override
  String get guildSettingsOverviewSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Макс. 10 МБ. Минимум: 960×540px (16:9)';

  @override
  String get guildSettingsOverviewEmbedSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Макс. 10 МБ. Минимум: 960×540px (16:9). Отображается во встраиваемых приглашениях в чате.';

  @override
  String get guildSettingsModerationContentFilterTitle => 'Фильтрация контента';

  @override
  String get guildSettingsModerationContentFilterDescription =>
      'Автоматически проверять сообщения на наличие откровенного контента в каналах без отметки «контент для взрослых».';

  @override
  String get guildSettingsModerationContentFilterDiscoveryNote =>
      'Сообщества в разделе «Обзор» обязаны проверять сообщения всех участников. Пока ваше сообщество размещено в разделе «Обзор», этот параметр изменить нельзя.';

  @override
  String get guildSettingsContentFilterOff => 'Выкл';

  @override
  String get guildSettingsContentFilterOffDescription =>
      'Сообщество модерирует себя само';

  @override
  String get guildSettingsContentFilterNoRole =>
      'Фильтровать участников без ролей';

  @override
  String get guildSettingsContentFilterNoRoleDescription =>
      'Рекомендуется для большинства сообществ';

  @override
  String get guildSettingsContentFilterAll => 'Фильтровать всех';

  @override
  String get guildSettingsContentFilterAllDescription =>
      'Максимальная защита для семейных чатов';

  @override
  String get guildSettingsContentWarningToggle =>
      'Показывать предупреждение о контенте';

  @override
  String get guildSettingsContentWarningToggleDescription =>
      'Включает запрос согласия перед входом в любой канал.';

  @override
  String get guildSettingsContentWarningText =>
      'Пользовательский текст предупреждения';

  @override
  String get guildSettingsContentWarningTextPlaceholder =>
      'Содержит деликатный контент.';

  @override
  String get guildSettingsModeration2faTitle => 'Требование 2FA';

  @override
  String get guildSettingsModeration2faDescription =>
      'Требовать двухфакторную аутентификацию для модераторов, прежде чем они смогут банить, исключать, временно блокировать или удалять сообщения.';

  @override
  String get guildSettingsModeration2faSwitchLabel =>
      'Требовать 2FA для действий модерации';

  @override
  String get guildSettingsModeration2faEnableFirstTooltip =>
      'Включите двухфакторную аутентификацию, чтобы изменить эту настройку';

  @override
  String get guildSettingsEmojiSearchHint => 'Поиск эмодзи';

  @override
  String get guildSettingsEmojiUploadTitle => 'Загрузить эмодзи';

  @override
  String get guildSettingsEmojiSlotsTitle => 'Слоты для эмодзи';

  @override
  String get guildSettingsEmojiDropZone => 'Перетащите файлы эмодзи сюда';

  @override
  String get guildSettingsEmojiLoadFailed =>
      'Не удалось загрузить эмодзи. Повторите попытку позже.';

  @override
  String get guildSettingsEmojiSearchEmpty =>
      'Не найдено эмодзи по вашему запросу.';

  @override
  String get guildSettingsEmojiSlotsFull =>
      'Вы достигли максимального количества эмодзи. Удалите некоторые из существующих эмодзи, чтобы освободить место.';

  @override
  String guildSettingsEmojiUploadRequirements(String maxSize) {
    return 'Названия эмодзи должны содержать как минимум 2 символа и могут использовать буквы, цифры и знаки подчеркивания. Размер эмодзи должен быть менее $maxSize. Статические изображения автоматически изменяются до размера 128x128 пикселей и сжимаются. Анимированные эмодзи и SVG должны уже соответствовать этим требованиям.';
  }

  @override
  String get guildSettingsEmojiSomeFailedTitle =>
      'Некоторые эмодзи не удалось добавить';

  @override
  String get guildSettingsEmojiRenameTitle => 'Переименовать эмодзи';

  @override
  String get guildSettingsEmojiRenameHint =>
      'От 2 до 32 символов, буквы, цифры, нижнее подчеркивание.';

  @override
  String get guildSettingsEmojiColumnName => 'Название';

  @override
  String get guildSettingsEmojiColumnUploader => 'Кем загружено';

  @override
  String get guildSettingsEmojiDeleteTitle => 'Удалить эмодзи';

  @override
  String guildSettingsEmojiDeleteBody(String name) {
    return 'Удалить эмодзи :$name:? Это действие нельзя будет отменить.';
  }

  @override
  String get guildSettingsEmojiPurgeLabel =>
      'Удалить этот эмодзи из хранилища и CDN';

  @override
  String get guildSettingsEmojiNameTooShort =>
      'Название эмодзи должно содержать не менее 2 символов';

  @override
  String get guildSettingsEmojiNameTooLong =>
      'Название эмодзи не может быть длиннее 32 символов';

  @override
  String get guildSettingsEmojiInvalidNameTitle => 'Недопустимое имя эмодзи';

  @override
  String get guildSettingsEmojiRenameFailedTitle =>
      'Не удалось переименовать эмодзи';

  @override
  String get guildSettingsEmojiDeleteFailedTitle => 'Не удалось удалить эмодзи';

  @override
  String get guildSettingsCloneEmojiTitle =>
      'Разрешить другим копировать ваши эмодзи';

  @override
  String get guildSettingsCloneEmojiDescription =>
      'Если включено, участники других сообществ смогут использовать ярлык \"Клонировать\" в приложении для ваших эмодзи. Это не помешает им сохранить изображение и загрузить его самостоятельно.';

  @override
  String get guildSettingsCloneStickerTitle =>
      'Разрешить другим клонировать ваши стикеры';

  @override
  String get guildSettingsCloneStickerDescription =>
      'Если включено, участники других сообществ смогут использовать внутриигровую кнопку \"Клонировать\" для ваших стикеров. Это не помешает им сохранить изображение и загрузить его самостоятельно.';

  @override
  String guildSettingsClonePermissionHint(String permission) {
    return 'Только участники с разрешением \"$permission\" могут это изменить.';
  }

  @override
  String get guildSettingsCloneEmojiUpdateFailed =>
      'Не удалось обновить настройку клонирования эмодзи';

  @override
  String get guildSettingsCloneStickerUpdateFailed =>
      'Не удалось обновить настройку клонирования стикеров';

  @override
  String guildSettingsNonAnimatedEmoji(int count) {
    return 'Неанимированные эмодзи ($count)';
  }

  @override
  String guildSettingsAnimatedEmoji(int count) {
    return 'Анимированные эмодзи ($count)';
  }

  @override
  String get guildSettingsStickersSearchHint => 'Поиск стикеров';

  @override
  String get guildSettingsStickerSlotsTitle => 'Слоты для стикеров';

  @override
  String get guildSettingsStickerUploadTitle => 'Загрузить стикер';

  @override
  String get guildSettingsStickerDropZone =>
      'Перетащите сюда файл стикера (по одному)';

  @override
  String get guildSettingsStickerDensity => 'Плотность стикеров';

  @override
  String get guildSettingsStickerDensityCozy => 'Уютный';

  @override
  String get guildSettingsStickerDensityCompact => 'Компактный';

  @override
  String get guildSettingsStickersLoadFailedTitle =>
      'Не удалось загрузить стикеры';

  @override
  String get guildSettingsStickersLoadFailedBody =>
      'Произошла ошибка при загрузке стикеров. Попробуйте ещё раз.';

  @override
  String get guildSettingsStickersSearchEmpty =>
      'Стикеры по вашему запросу не найдены.';

  @override
  String get guildSettingsStickerSlotsFull =>
      'Вы достигли максимального количества стикеров. Удалите некоторые из существующих стикеров, чтобы освободить место.';

  @override
  String guildSettingsStickerUploadRequirements(String maxSize) {
    return 'Стикеры сохраняются в размере 320x320 пикселей и должны быть меньше $maxSize. Статические изображения автоматически масштабируются и сжимаются. Анимированные стикеры и SVG должны сразу укладываться в этот лимит.';
  }

  @override
  String get guildSettingsStickerAddTitle => 'Добавить стикер';

  @override
  String get guildSettingsStickerEditTitle => 'Изменить стикер';

  @override
  String get guildSettingsStickerNameLabel => 'Название';

  @override
  String get guildSettingsStickerNameHint => 'Мой классный стикер';

  @override
  String get guildSettingsStickerDescriptionLabel => 'Описание';

  @override
  String get guildSettingsStickerDescriptionHint => 'Опишите стикер';

  @override
  String guildSettingsStickerTagsLabel(int count, int limit) {
    return 'Теги ($count/$limit)';
  }

  @override
  String get guildSettingsStickerTagHint => 'Добавить тег';

  @override
  String get guildSettingsStickerTagAdd => 'Добавить';

  @override
  String get guildSettingsStickerNameRequired => 'Укажите название';

  @override
  String get guildSettingsStickerNameTooShort =>
      'Название должно содержать не менее 2 символов';

  @override
  String get guildSettingsStickerNameTooLong =>
      'Имя должно быть не длиннее 30 символов';

  @override
  String get guildSettingsStickerDescriptionTooLong =>
      'Описание должно быть не более 500 символов';

  @override
  String get guildSettingsStickerCreateFailedTitle =>
      'Не удалось создать стикер';

  @override
  String get guildSettingsStickerDeleteTitle => 'Удалить стикер';

  @override
  String guildSettingsStickerDeleteBody(String name) {
    return 'Удалить «$name»? Это действие нельзя отменить.';
  }

  @override
  String get guildSettingsStickerPurgeLabel =>
      'Удалить этот стикер из хранилища и CDN';

  @override
  String get guildSettingsStickerDeleteFailedTitle =>
      'Не удалось удалить стикер';

  @override
  String guildSettingsWebhooksInfo(String channelSettingsPath) {
    return 'Чтобы создать вебхук, откройте $channelSettingsPath. Вы можете редактировать и упорядочивать все существующие вебхуки здесь.';
  }

  @override
  String get guildSettingsBannedUsersTitle => 'Забаненные пользователи';

  @override
  String get guildSettingsInvitesTableInviter => 'Пригласивший';

  @override
  String get guildSettingsInvitesTableChannel => 'Канал';

  @override
  String get guildSettingsInvitesTableCode => 'Код';

  @override
  String get guildSettingsInvitesTableUses => 'Число использований';

  @override
  String get guildSettingsInvitesTableCreated => 'Создано';

  @override
  String get guildSettingsInvitesTableExpires => 'Истекает';

  @override
  String get guildSettingsAuditLogFilterUser => 'Фильтр по пользователю';

  @override
  String get guildSettingsAuditLogFilterAction => 'Фильтр по действию';

  @override
  String get createDm => 'Создать личный чат';

  @override
  String get createGroupDm => 'Создать групповой чат';

  @override
  String get createDmNewMessage => 'Новое сообщение';

  @override
  String get createDmSelectFriends => 'Выбрать друзей';

  @override
  String get createDmChooseFriendsSubtitle => 'Выберите друзей для переписки.';

  @override
  String get createDmSearchFriends => 'Поиск друзей';

  @override
  String get createDmNoFriendsFound => 'Друзья не найдены';

  @override
  String get createDmNoFriendsYet => 'У вас пока нет друзей';

  @override
  String get createDmClaimToStartDms =>
      'Подтвердите аккаунт, чтобы начинать личные чаты.';

  @override
  String get createDmVerifyToStartDms =>
      'Подтвердите почту, чтобы начинать личные чаты.';

  @override
  String get createDmVerifyYourEmail => 'Подтвердите почту';

  @override
  String get createDmNewGroup => 'Новая группа';

  @override
  String createDmCreateGroupWithRecipient(String userName) {
    return 'Создать новую группу с $userName';
  }

  @override
  String get createDmConfirmNewGroup => 'Подтвердите новую группу';

  @override
  String get createDmCreateNewGroup => 'Создать новую группу';

  @override
  String createDmRemoveFriend(String displayName) {
    return 'Удалить $displayName';
  }

  @override
  String get createDmDuplicateGroupDescription =>
      'У вас уже есть группа с этими пользователями. Вы действительно хотите создать новую? Это тоже нормально!';

  @override
  String get createDmNoActivityYet => 'Пока нет активности';

  @override
  String get createDmSomeUsersCantBeAdded =>
      'Некоторых пользователей нельзя добавить';

  @override
  String get createDmCreateWithoutThem => 'Создать без них';

  @override
  String get createDmUnaddableIntro =>
      'Этих людей нельзя добавить в групповой чат:';

  @override
  String createDmUnaddableProceed(int count) {
    return 'Создать групповой DM с оставшимися $count участниками и пропустить остальных?';
  }

  @override
  String get createDmUnaddableNoneRemaining =>
      'Не осталось получателей для создания группового чата.';

  @override
  String get createDmUnaddableUserNotFound => 'Пользователь не найден';

  @override
  String get createDmUnaddableBlocked =>
      'Вы не можете отправить сообщение этому пользователю';

  @override
  String get createDmUnaddableNotFriends => 'Не в списке друзей';

  @override
  String get createDmUnaddableGroupDisabled =>
      'Нельзя добавить в групповые чаты';

  @override
  String get dmListMessagesTitle => 'Сообщения';

  @override
  String get dmListDirectMessagesTitle => 'Личные сообщения';

  @override
  String get dmListFriendsButton => 'Друзья';

  @override
  String get keybindsSearchShortcuts => 'Поиск сочетаний клавиш';

  @override
  String get keybindSectionDefaults => 'По умолчанию';

  @override
  String get keybindSectionMessages => 'Сообщения';

  @override
  String get keybindSectionNavigation => 'Навигация';

  @override
  String get keybindSectionDragAndDrop => 'Перетаскивание';

  @override
  String get keybindSectionChat => 'Чат';

  @override
  String get keybindSectionVoiceAndVideo => 'Аудио и видео';

  @override
  String get keybindSectionMisc => 'Разное';

  @override
  String get keybindActionShowShortcutsList => 'Показать список быстрых клавиш';

  @override
  String get keybindActionCopyText => 'Скопировать текст';

  @override
  String get keybindActionMarkUnread => 'Отметить как непрочитанное';

  @override
  String get keybindActionFocusTextarea => 'Перейти к полю ввода';

  @override
  String get keybindActionSwitchCommunities =>
      'Переключаться между сообществами';

  @override
  String get keybindActionSwitchChannels => 'Переключаться между каналами';

  @override
  String get keybindActionHistoryBack =>
      'Перейти к предыдущему каналу в истории просмотров';

  @override
  String get keybindActionHistoryForward =>
      'Перейти к следующему каналу в истории просмотров';

  @override
  String get keybindActionJumpUnreadChannels =>
      'Переключиться между непрочитанными каналами';

  @override
  String get keybindActionJumpMentionChannels =>
      'Переключиться между непрочитанными каналами с упоминаниями';

  @override
  String get keybindActionJumpCurrentCall => 'Перейти к текущему звонку';

  @override
  String get keybindActionToggleLastGuildDms =>
      'Переключиться между последним сообществом и личными сообщениями';

  @override
  String get keybindActionPreviousCommunityOrDms =>
      'Переключиться на предыдущее сообщество или личные чаты';

  @override
  String get keybindActionNextCommunityOrDms =>
      'Переключиться на следующее сообщество или личные чаты';

  @override
  String get keybindActionGoToDms => 'Перейти в личные сообщения';

  @override
  String get keybindActionGoToFirstCommunity => 'Перейти к первому сообществу';

  @override
  String get keybindActionGoToSecondCommunity =>
      'Перейти ко второму сообществу';

  @override
  String get keybindActionGoToThirdCommunity => 'Перейти к третьему сообществу';

  @override
  String get keybindActionGoToFourthCommunity =>
      'Перейти к четвёртому сообществу';

  @override
  String get keybindActionGoToFifthCommunity => 'Перейти к пятому сообществу';

  @override
  String get keybindActionGoToSixthCommunity => 'Перейти к шестому сообществу';

  @override
  String get keybindActionGoToSeventhCommunity =>
      'Перейти к седьмому сообществу';

  @override
  String get keybindActionGoToEighthCommunity =>
      'Перейти к восьмому сообществу';

  @override
  String get keybindActionToggleQuickSwitcher =>
      'Открыть/закрыть быстрый переход';

  @override
  String get keybindActionCreateOrJoinCommunity =>
      'Создать сообщество или присоединиться к нему';

  @override
  String get keybindActionStartDragAndDrop => 'Начать перетаскивание';

  @override
  String get keybindActionMove => 'Переместить';

  @override
  String get keybindActionDropItem => 'Отпустить элемент';

  @override
  String get keybindActionCancel => 'Отмена';

  @override
  String get keybindActionMarkCommunityRead =>
      'Отметить сообщество как прочитанное';

  @override
  String get keybindActionMarkChannelRead => 'Отметить канал как прочитанный';

  @override
  String get keybindActionStartGroupDm => 'Создать групповой чат';

  @override
  String get keybindActionTogglePinnedMessages =>
      'Показать/скрыть закреплённые сообщения';

  @override
  String get keybindActionToggleInbox => 'Открыть/закрыть входящие';

  @override
  String get keybindActionMarkTopInboxRead =>
      'Отметить верхний канал входящих как прочитанный';

  @override
  String get keybindActionMarkAllInboxRead =>
      'Отметить все каналы входящих как прочитанные';

  @override
  String get keybindActionToggleMemberList =>
      'Показать/скрыть список участников или голосовой чат';

  @override
  String get keybindActionToggleEmojiPicker => 'Открыть/закрыть панель эмодзи';

  @override
  String get keybindActionToggleGifPicker => 'Открыть/закрыть панель GIF';

  @override
  String get keybindActionToggleStickerPicker => 'Открыть/закрыть стикеры';

  @override
  String get keybindActionScrollChatUp => 'Прокрутить чат вверх';

  @override
  String get keybindActionScrollChatDown => 'Прокрутить чат вниз';

  @override
  String get keybindActionJumpOldestUnread =>
      'Перейти к самому старому непрочитанному сообщению';

  @override
  String get keybindActionFocusComposer => 'Перейти к полю ввода';

  @override
  String get keybindActionUploadFile => 'Загрузить файл';

  @override
  String get keybindActionCopyChannelLink => 'Скопировать ссылку на канал';

  @override
  String get keybindActionToggleSavedMedia =>
      'Показать/скрыть сохраненные медиа';

  @override
  String get keybindActionSendVoiceMessage => 'Отправить голосовое сообщение';

  @override
  String get keybindActionAnswerCall => 'Ответить на входящий звонок';

  @override
  String get keybindActionDeclineCall => 'Отклонить входящий звонок';

  @override
  String get keybindActionStartDmCall =>
      'Начать звонок в личном или групповом чате';

  @override
  String get keybindActionToggleSoundboard => 'Открыть/закрыть саундборд';

  @override
  String get keybindActionToggleCompactCallView =>
      'Развернуть или свернуть компактный вид звонка';

  @override
  String get keybindActionPushToTalkPriority => 'Нажми и говори (приоритет)';

  @override
  String get keybindActionVoiceActivityPriority =>
      'Приоритет голосовой активности';

  @override
  String get keybindActionOpenHelp => 'Открыть справку';

  @override
  String get keybindActionSearchMessages => 'Искать сообщения';

  @override
  String get keybindActionOpenContextMenu => 'Открыть контекстное меню';

  @override
  String get keybindActionOpenSettings => 'Открыть настройки';

  @override
  String get keybindActionOpenThemeStudio =>
      'Открыть всплывающее окно студии тем';

  @override
  String get keybindActionZoomIn => 'Увеличить';

  @override
  String get keybindActionZoomOut => 'Уменьшить';

  @override
  String get keybindActionZoomReset => 'Сбросить масштаб';

  @override
  String get clipboardPasteFailed =>
      'Не удалось вставить. Буфер обмена пуст или заблокирован для этого приложения.';

  @override
  String get homeQuickActionDms => 'Личные сообщения';

  @override
  String get assistantNeedsLogin =>
      'Сначала откройте OpenPak и войдите в систему.';

  @override
  String get assistantNotInVoice => 'Вы не участвуете в звонке.';

  @override
  String get assistantNotFound => 'OpenPak не удалось найти это.';

  @override
  String get assistantDmsDisabled =>
      'Личные сообщения отключены в этом экземпляре.';

  @override
  String get assistantFailed => 'OpenPak не смог выполнить это.';

  @override
  String get assistantOkMuted => 'Микрофон выключен.';

  @override
  String get assistantOkUnmuted => 'Микрофон включён.';

  @override
  String get assistantOkLeftVoice => 'Вы покинули голосовой канал.';

  @override
  String get assistantOkJoinedVoice => 'Подключаюсь к голосовому каналу.';

  @override
  String get assistantOkStartedCall => 'Начинаю звонок.';

  @override
  String assistantOkStatusSet(String status) {
    return 'Статус изменён на «$status».';
  }

  @override
  String get assistantOkOpened => 'Открываю OpenPak.';

  @override
  String get assistantOkMessageSent => 'Сообщение отправлено.';

  @override
  String get assistantOkCustomStatusSet => 'Свой статус обновлен.';

  @override
  String get assistantOkCustomStatusCleared => 'Свой статус очищен.';

  @override
  String get guildNavbarAnnouncementChannel => 'Канал объявлений';

  @override
  String get guildNavbarAnnouncementChannelDescription =>
      'Публикуйте обновления, на которые другие сообщества могут подписаться в своих каналах';

  @override
  String get channelDetailsAnnouncementChannel => 'Канал объявлений';

  @override
  String get channelSettingsAnnouncementChannel => 'Канал объявлений';

  @override
  String get channelSettingsAnnouncementChannelDescription =>
      'Позволяет другим сообществам подписаться на этот канал и получать копии ваших публикаций.';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotes =>
      'Модераторы видят анонимные голоса';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotesDescription =>
      'Участники с правом «Просматривать голоса в анонимных опросах» смогут видеть, кто проголосовал в анонимных опросах этого канала. У уже опубликованных опросов сохраняется прежняя настройка.';

  @override
  String get channelSettingsStopAnnouncementTitle =>
      'Перестать быть каналом объявлений?';

  @override
  String channelSettingsStopAnnouncementBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count канала подписаны на этот канал. Если преобразовать его в текстовый канал, эти подписки будут отменены.',
      many:
          '$count каналов подписаны на этот канал. Если преобразовать его в текстовый канал, эти подписки будут отменены.',
      few:
          '$count канала подписаны на этот канал. Если преобразовать его в текстовый канал, эти подписки будут отменены.',
      one:
          '$count канал подписан на этот канал. Если преобразовать его в текстовый канал, эта подписка будет отменена.',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsStopAnnouncementUnknown =>
      'Если преобразовать этот канал в текстовый, все подписки других каналов на него будут отменены.';

  @override
  String get channelSettingsConvertChannel => 'Преобразовать';

  @override
  String get channelSettingsConvertFailed =>
      'Не удалось преобразовать этот канал';

  @override
  String get channelSettingsChannelHasFollowers =>
      'На этот канал всё ещё подписаны другие каналы. Удалите эти подписки, прежде чем преобразовывать канал.';

  @override
  String get channelMenuFollow => 'Подписаться на канал';

  @override
  String get channelFollowTitle => 'Подписаться на этот канал';

  @override
  String get channelFollowBody =>
      'Выберите, куда будут публиковаться сообщения. Вы можете отписаться в любое время в разделе «Настройки сообщества» → «Вебхуки».';

  @override
  String get channelFollowCommunity => 'Сообщество';

  @override
  String get channelFollowChannel => 'Канал';

  @override
  String get channelFollowAgeWarning =>
      'Это канал с возрастными ограничениями. Обновления могут отправляться только в каналы с возрастными ограничениями.';

  @override
  String get channelFollowContentWarning =>
      'Этот канал содержит предупреждение о контенте. Обновления могут отправляться только в каналы с предупреждением о контенте или возрастным ограничением.';

  @override
  String get channelFollowHiddenHint =>
      'Сообщества и каналы, где вы не можете управлять вебхуками, скрыты.';

  @override
  String get channelFollowEmpty =>
      'Вы не можете управлять вебхуками ни в одном сообществе. Попросите администратора подписаться на этот канал.';

  @override
  String get channelFollowSubmit => 'Подписаться';

  @override
  String get channelFollowFailed => 'Не удалось подписаться на этот канал.';

  @override
  String get channelFollowSuccessTitle => 'Обновления уже в пути!';

  @override
  String channelFollowSuccessBody(String sourceName, String targetName) {
    return 'Сообщения, опубликованные в $sourceName, будут отображаться в #$targetName.';
  }

  @override
  String get channelFollowSuccessDismiss => 'Понятно!';

  @override
  String get channelFollowBarrier =>
      'Подпишитесь, чтобы получать эти объявления в выбранном вами канале.';

  @override
  String get channelHeaderFollow => 'Подписаться на канал';

  @override
  String get chatMessagePublish => 'Опубликовать';

  @override
  String get chatMessagePublished => 'Опубликовано';

  @override
  String get chatMessagePublishConfirmTitle => 'Опубликовать сообщение?';

  @override
  String get chatMessagePublishConfirmBody =>
      'Это отправит копию в каждый канал, который подписан на этот.';

  @override
  String get chatMessagePublishedToast => 'Сообщение опубликовано';

  @override
  String get chatMessageAlreadyPublished => 'Это сообщение уже опубликовано.';

  @override
  String get chatMessagePublishFailedTitle =>
      'Не удалось опубликовать это сообщение';

  @override
  String get chatMessagePublishFailedBody =>
      'Что-то пошло не так. Повторите попытку через несколько секунд.';

  @override
  String get chatMessagePublishLimitTitle => 'Притормозите';

  @override
  String chatMessagePublishLimitBody(String duration) {
    return 'Вы сможете опубликовать сообщение снова через $duration.';
  }

  @override
  String get chatMessagePublishLimitUnknown =>
      'Вы публикуете слишком быстро. Повторите попытку через мгновение.';

  @override
  String get chatMessageDeletePublished =>
      'Это также удалит копии, отправленные в каналы, подписанные на этот канал.';

  @override
  String get chatMessageEditPublishedTitle =>
      'Изменить опубликованное сообщение?';

  @override
  String get chatMessageEditPublishedBody =>
      'Это обновит копии, отправленные в каналы, подписанные на этот канал.';

  @override
  String get chatMessageEditPublishedSave => 'Сохранить';

  @override
  String get chatMessageEditLimitTitle => 'Притормозите';

  @override
  String chatMessageEditLimitBody(String duration) {
    return 'Вы сможете снова изменить это опубликованное сообщение через $duration.';
  }

  @override
  String get chatMessageEditLimitUnknown =>
      'Вы редактируете это опубликованное сообщение слишком быстро. Повторите попытку через некоторое время.';

  @override
  String get chatMessageOriginalDeleted => '[Исходное сообщение удалено]';

  @override
  String get userTagCommunity => 'Сообщество';

  @override
  String systemFollowAdd(String username, String source) {
    return '$username подписал(а) этот канал на $source. Сообщения, опубликованные там, будут появляться здесь.';
  }

  @override
  String systemPreviewFollowAdd(String username, String source) {
    return '$username подписал(а) этот канал на $source.';
  }

  @override
  String get publishNudgeNotSent => 'Еще не отправлено подписчикам.';

  @override
  String get publishNudgeHideForever => 'Больше не показывать';

  @override
  String get publishNudgeDismiss => 'Закрыть';

  @override
  String get channelSettingsFollowedChannels => 'Отслеживаемые каналы';

  @override
  String get channelSettingsFollowedChannelsDescription =>
      'Каналы объявлений, на которые подписан этот канал. Отпишитесь, чтобы перестать получать копии.';

  @override
  String get guildSettingsFollowedChannelsDescription =>
      'Каналы объявлений, на которые подписаны каналы этого сообщества.';

  @override
  String channelSettingsFollowedFrom(String guildName, String channelName) {
    return 'Из $guildName #$channelName';
  }

  @override
  String get channelSettingsFollowedPaused =>
      'Обновления приостановлены, так как исходный канал больше недоступен.';

  @override
  String channelSettingsUnfollowTitle(String name) {
    return 'Отписаться от $name?';
  }

  @override
  String get channelSettingsUnfollowBody =>
      'Этот канал перестанет получать копии из указанного канала объявлений.';

  @override
  String get channelSettingsUnfollow => 'Отписаться';

  @override
  String get crosspostCommunityTitle => 'Сообщество';

  @override
  String get crosspostGoToCommunity => 'Перейти в сообщество';

  @override
  String get crosspostJoinCommunity => 'Присоединиться к сообществу';

  @override
  String get crosspostSourceFailed =>
      'Не удалось загрузить это сообщество. Попробуйте еще раз через мгновение.';

  @override
  String crosspostMembers(int count) {
    return 'Участников: $count';
  }

  @override
  String crosspostOnline(int count) {
    return 'В сети: $count';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count минуты',
      many: '$count минут',
      few: '$count минуты',
      one: '$count минута',
    );
    return '$_temp0';
  }

  @override
  String durationSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count секунды',
      many: '$count секунд',
      few: '$count секунды',
      one: '$count секунда',
    );
    return '$_temp0';
  }

  @override
  String get channelUnsupportedTitle => 'Неподдерживаемый тип канала';

  @override
  String get channelUnsupportedBody =>
      'Эта версия приложения не поддерживает данный тип канала.';

  @override
  String get channelDetailsUnsupportedChannel => 'Неподдерживаемый канал';

  @override
  String get forumChannelTypeForum => 'Форум';

  @override
  String get forumChannelTypeForumDescription =>
      'Публикации, упорядоченные по темам и тегам';

  @override
  String get forumChannelTypeMedia => 'Медиа';

  @override
  String get forumChannelTypeMediaDescription =>
      'Публикации с изображениями и видео';

  @override
  String get forumNewPost => 'Новая публикация';

  @override
  String get forumNewMediaPost => 'Новая медиапубликация';

  @override
  String get forumSearchPosts => 'Поиск публикаций';

  @override
  String get forumViewOptions => 'Сортировка и вид';

  @override
  String get forumSearchIndexing =>
      'Поиск для этого сообщества ещё готовится. Публикации появятся здесь, как только он будет готов.';

  @override
  String get forumNoPosts => 'Публикаций пока нет';

  @override
  String get forumNoPostsHint => 'Начните здесь первое обсуждение.';

  @override
  String get forumNoSearchResults =>
      'Нет публикаций, соответствующих вашему запросу';

  @override
  String get forumNoSearchResultsHint =>
      'Попробуйте другие слова или очистите фильтр тегов.';

  @override
  String get forumCreateFirstPost => 'Создать первую публикацию';

  @override
  String get forumOlderPosts => 'Более старые публикации';

  @override
  String get forumPostsLoadFailed => 'Не удалось загрузить публикации.';

  @override
  String get forumRetry => 'Повторить';

  @override
  String get forumPostPinned => 'Закреплено';

  @override
  String get forumPostLocked => 'Заблокирована';

  @override
  String get forumPostArchived => 'В архиве';

  @override
  String get forumPostNewBadge => 'Новое';

  @override
  String get forumPostStarterDeleted => 'Исходное сообщение было удалено.';

  @override
  String get forumPostBlockedAuthor =>
      'Публикация заблокированного вами пользователя';

  @override
  String get threadBlockedAuthor => 'Ветка заблокированного вами пользователя';

  @override
  String forumPostSnippet(String author, String content) {
    return '$author: $content';
  }

  @override
  String forumPostNewMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count новых сообщений',
      one: '$count новое сообщение',
    );
    return '$_temp0';
  }

  @override
  String forumPostNewMessagesShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count новых',
      many: '$count новых',
      few: '$count новых',
      one: '1 новое',
    );
    return '$_temp0';
  }

  @override
  String get forumPostHasNewMessagesShort => 'Новые';

  @override
  String get forumPostHasNewMessages => 'Новые сообщения';

  @override
  String get forumPostReact => 'Добавить реакцию по умолчанию';

  @override
  String get forumOpenPost => 'Открыть публикацию';

  @override
  String get forumEditTags => 'Редактировать теги';

  @override
  String get forumSaveTags => 'Сохранить теги';

  @override
  String forumTagsLimitHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Выберите не более $count тегов.',
      one: 'Выберите не более $count тега.',
    );
    return '$_temp0';
  }

  @override
  String get forumPinPost => 'Закрепить публикацию';

  @override
  String get forumUnpinPost => 'Открепить публикацию';

  @override
  String get forumMarkPostRead => 'Отметить как прочитанное';

  @override
  String get forumReportPost => 'Пожаловаться на публикацию';

  @override
  String get forumCopyPostLink => 'Скопировать ссылку';

  @override
  String get forumPostGuidelines => 'Правила публикации';

  @override
  String get forumGuidelinesPlaceholder =>
      'Расскажите, что здесь публиковать и как это делать.';

  @override
  String get forumPostTitle => 'Заголовок';

  @override
  String get forumPostMessage => 'Сообщение';

  @override
  String get forumPostMessagePlaceholder =>
      'Напишите первое сообщение публикации';

  @override
  String get forumPostMediaPlaceholder => 'Добавьте подпись';

  @override
  String get forumPostTags => 'Теги';

  @override
  String get forumPostTagsRequired => 'Теги (обязательно)';

  @override
  String get forumPostAddMedia => 'Добавить медиа';

  @override
  String get forumPostAddFile => 'Добавить файл';

  @override
  String get forumPostRemoveAttachment => 'Удалить вложение';

  @override
  String get forumPostSubmit => 'Опубликовать';

  @override
  String get forumPostTitleRequired => 'Укажите заголовок публикации.';

  @override
  String get forumPostMediaRequired =>
      'Чтобы опубликовать здесь, добавьте хотя бы одно изображение или видео.';

  @override
  String get forumPostContentRequired =>
      'Напишите сообщение или добавьте файл.';

  @override
  String get forumSortLatestActivity => 'Недавно активные';

  @override
  String get forumSortCreationTime => 'Дата публикации';

  @override
  String get forumLayoutList => 'Список';

  @override
  String get forumLayoutGallery => 'Галерея';

  @override
  String get forumNewPostsUnread =>
      'Отмечать новые публикации как непрочитанные';

  @override
  String get forumNewPostsUnreadDescription =>
      'Помечать этот канал непрочитанным, когда кто-то создаёт публикацию.';

  @override
  String get forumPostSlowmode => 'Медленный режим для публикаций';

  @override
  String forumPostSlowmodeDescription(String bypassSlowmodePermissionLabel) {
    return 'Задержка между созданием публикаций. Участники с правом «$bypassSlowmodePermissionLabel» могут её обходить.';
  }

  @override
  String get forumMessageSlowmode => 'Медленный режим сообщений в публикациях';

  @override
  String get forumMessageSlowmodeDescription =>
      'Медленный режим для сообщений в новых публикациях.';

  @override
  String get forumDefaultAutoArchive => 'Скрывать после бездействия';

  @override
  String get forumDefaultAutoArchiveDescription =>
      'Новые публикации архивируются, если в них нет активности в течение этого времени.';

  @override
  String get forumDefaultReaction => 'Реакция по умолчанию';

  @override
  String get forumSetDefaultReaction => 'Выберите эмодзи';

  @override
  String get forumChangeDefaultReaction => 'Изменить';

  @override
  String get forumRemoveDefaultReaction => 'Удалить';

  @override
  String get forumDefaultSortOrder => 'Порядок сортировки по умолчанию';

  @override
  String get forumDefaultLayout => 'Макет по умолчанию';

  @override
  String get forumTagMatchSetting => 'Фильтр по тегам';

  @override
  String get forumTagMatchSome => 'Любой из выбранных тегов';

  @override
  String get forumTagMatchAll => 'Все выбранные теги';

  @override
  String get forumRequireTag => 'Требовать теги';

  @override
  String get forumRequireTagDescription =>
      'При создании публикации нужно выбрать хотя бы один тег.';

  @override
  String get forumHideMediaDownloads =>
      'Скрыть варианты скачивания медиафайлов';

  @override
  String get forumHideMediaDownloadsDescription =>
      'Скрыть скачивание, открытие в браузере и копирование ссылки для изображений и видео в публикациях.';

  @override
  String forumTagsTitle(int count, int max) {
    return 'Теги ($count/$max)';
  }

  @override
  String get forumTagsDescription =>
      'Теги помогают находить и фильтровать публикации. Модерируемые теги могут ставить только модераторы.';

  @override
  String get forumCreateTag => 'Создать тег';

  @override
  String get forumEditTag => 'Редактировать тег';

  @override
  String get forumSaveTag => 'Сохранить тег';

  @override
  String get forumDeleteTag => 'Удалить тег';

  @override
  String get forumTagName => 'Название тега';

  @override
  String get forumTagEmoji => 'Эмодзи';

  @override
  String get forumTagRemoveEmoji => 'Убрать эмодзи';

  @override
  String get forumTagModerated => 'Только для модераторов';

  @override
  String get forumTagModeratedDescription =>
      'Ставить и снимать этот тег могут только участники с правом управлять ветками.';

  @override
  String get forumTagModeratedBadge => 'Модерируемый';

  @override
  String forumPostCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Вы сможете снова опубликовать через $seconds секунды.',
      many: 'Вы сможете снова опубликовать через $seconds секунд.',
      few: 'Вы сможете снова опубликовать через $seconds секунды.',
      one: 'Вы сможете снова опубликовать через $seconds секунду.',
    );
    return '$_temp0';
  }

  @override
  String get voiceP2pStartTitle => 'Начать в режиме P2P?';

  @override
  String voiceP2pStartDescription(int maxParticipants) {
    return 'Аудио и видео передаются напрямую между участниками с меньшей задержкой. Другие участники могут видеть ваш IP-адрес. Участвовать могут до $maxParticipants человек. Те, кто не может подключиться напрямую, не смогут участвовать, пока кто-нибудь не переключит звонок в обычный режим.';
  }

  @override
  String get voiceP2pStartConfirm => 'Начать в режиме P2P';

  @override
  String get voiceP2pStartStandard => 'Начать обычный звонок';

  @override
  String get voiceP2pJoinTitle => 'Присоединиться к P2P-звонку?';

  @override
  String voiceP2pJoinDescription(int maxParticipants) {
    return 'В этом звонке участники подключаются напрямую. Другие участники могут видеть ваш IP-адрес. Участвовать могут до $maxParticipants человек. Если вы не можете подключиться напрямую, вы не сможете участвовать, пока кто-нибудь не переключит звонок в обычный режим.';
  }

  @override
  String voiceP2pPinnedJoinDescription(int maxParticipants) {
    return 'В этом канале разрешены только P2P-звонки. Участники подключаются напрямую и могут видеть ваш IP-адрес. Участвовать могут до $maxParticipants человек. Если вы не можете подключиться напрямую, вы не сможете участвовать.';
  }

  @override
  String get voiceP2pJoinConfirm => 'Присоединиться';

  @override
  String get voiceP2pAlwaysAgreeLabel =>
      'Больше не спрашивать, всегда соглашаться';

  @override
  String get voiceP2pAlwaysAgreeSettingLabel =>
      'Всегда соглашаться на P2P-звонки';

  @override
  String get voiceP2pAlwaysAgreeSettingDescription =>
      'Присоединяться к P2P-звонкам без подтверждения. Другие участники могут видеть ваш IP-адрес.';

  @override
  String get voiceP2pIndicatorLabel => 'P2P';

  @override
  String get voiceP2pIndicatorDescription =>
      'Прямое соединение. Медиаданные шифруются между участниками.';

  @override
  String get voiceP2pSwitchToStandard => 'Переключиться на обычный звонок';

  @override
  String get voiceP2pSwitchToStandardDescription =>
      'Все участники звонка перейдут на обычный звонок через сервер.';

  @override
  String get voiceP2pPeerFailedDescription =>
      'Не удалось установить прямое соединение. Покиньте звонок или переключите всех на обычный звонок.';

  @override
  String get voiceP2pUnavailableError => 'P2P-звонки сейчас недоступны.';

  @override
  String get voiceP2pConsentRequiredError =>
      'Это P2P-звонок, и для подключения нужно ваше согласие.';

  @override
  String get voiceChannelFullError => 'В этом звонке нет свободных мест.';

  @override
  String get voiceP2pScreenShareUnavailable =>
      'Демонстрация экрана с этого устройства недоступна в P2P-звонках.';

  @override
  String get channelMenuJoinP2p => 'Начать P2P-звонок';

  @override
  String get channelSettingsRtcP2pLabel => 'Только P2P-звонки';

  @override
  String channelSettingsRtcP2pDescription(int maxParticipants) {
    return 'Участники подключаются напрямую и видят IP-адреса друг друга. Перед подключением каждый должен дать согласие. Участвовать могут до $maxParticipants человек.';
  }

  @override
  String voiceP2pPeerFailedTitle(String name) {
    return 'Не удаётся подключиться напрямую к $name';
  }

  @override
  String get favoritesRenameCategory => 'Переименовать категорию';

  @override
  String get friendAcceptFailedTitle =>
      'Не удалось принять запрос на добавление в друзья';

  @override
  String get friendAcceptUnavailable =>
      'Этот запрос на добавление в друзья больше недоступен. Обновите данные и попробуйте снова.';

  @override
  String get friendAcceptClaimToAccept =>
      'Завершите регистрацию, чтобы принимать запросы на добавление в друзья.';

  @override
  String get friendAcceptFailedMessage =>
      'Не удалось принять запрос на добавление в друзья. Повторите попытку.';

  @override
  String get friendCancelFailedTitle =>
      'Не удалось отменить запрос на добавление в друзья';

  @override
  String get friendIgnoreFailedTitle =>
      'Не удалось проигнорировать запрос на добавление в друзья';

  @override
  String get friendIgnoreFailedMessage =>
      'Не удалось проигнорировать запрос на добавление в друзья. Попробуйте ещё раз.';

  @override
  String get friendRemoveFailedTitle => 'Не удалось удалить друга';

  @override
  String get friendRemoveFailedMessage =>
      'Не удалось удалить этого друга. Попробуйте ещё раз.';

  @override
  String get userBlockFailedTitle => 'Не удалось заблокировать пользователя';

  @override
  String get userBlockSystemAccount => 'Этот аккаунт нельзя заблокировать.';

  @override
  String get userBlockFailedMessage =>
      'Не удалось заблокировать пользователя. Повторите попытку.';

  @override
  String get userUnblockFailedTitle => 'Не удалось разблокировать пользователя';

  @override
  String get userUnblockFailedMessage =>
      'Не удалось разблокировать пользователя. Повторите попытку.';

  @override
  String friendCancelRequestConfirmDescription(String userName) {
    return 'Отменить запрос в друзья пользователю $userName?';
  }

  @override
  String get errorSomethingWentWrongTitle => 'Что-то пошло не так';

  @override
  String get errorUnexpectedTryAgain =>
      'Произошла непредвиденная ошибка. Повторите попытку.';

  @override
  String get errorTwoFactorRequiredTitle =>
      'Требуется двухфакторная аутентификация';

  @override
  String get errorTwoFactorRequiredMessage =>
      'В этом сообществе для действий модерации требуется двухфакторная аутентификация. Настройте 2FA в своём аккаунте, чтобы продолжить.';

  @override
  String get errorTwoFactorRequiredSetUp => 'Настроить 2FA';

  @override
  String get memberRolesUpdateFailed =>
      'Не удалось обновить роли этого участника. Попробуйте ещё раз.';

  @override
  String get errorMessagingPausedTitle => 'Отправка сообщений на паузе';

  @override
  String get errorMessagingPausedMessage =>
      'Отправка сообщений в вашем аккаунте на паузе. Загляните в почту: чтобы продолжить, нужен всего один быстрый шаг.';

  @override
  String get errorFeatureDisabledTitle => 'Функция временно отключена';

  @override
  String get errorFeatureDisabledMessage =>
      'Эта функция приостановлена. Повторите попытку позже.';

  @override
  String get dmErrorStartConversationTitle => 'Не удалось начать этот чат';

  @override
  String get dmErrorCannotMessageMessage =>
      'Возможно, этот пользователь не принимает от вас сообщения, или у вас больше нет общих сообществ.';

  @override
  String get dmErrorUnknownUserMessage =>
      'Этого пользователя больше нет. Обновите данные и попробуйте снова.';

  @override
  String get dmErrorClaimMessage =>
      'Чтобы начать личный чат, нужно подтвердить аккаунт.';

  @override
  String get dmErrorVerifyEmailMessage =>
      'Чтобы начать личный чат, нужно подтвердить адрес электронной почты.';

  @override
  String get dmErrorTooManyRecipientsTitle =>
      'В этой группе слишком много участников';

  @override
  String get dmErrorTooManyRecipientsMessage =>
      'Вы добавили больше людей, чем допускает групповой чат. Уберите несколько человек и попробуйте снова.';

  @override
  String get dmErrorMaxGroupDmsTitle => 'Вы достигли лимита групповых чатов';

  @override
  String get dmErrorMaxGroupDmsMessage =>
      'У вас или у кого-то из добавляемых уже открыто максимальное количество групповых чатов. Закройте один и попробуйте снова.';

  @override
  String get groupDmAddFailedTitle => 'Не удалось добавить в группу';

  @override
  String get groupDmInviteFailedTitle =>
      'Не удалось создать ссылку-приглашение';

  @override
  String get dmCloseFailedTitle => 'Не удалось закрыть личный чат';

  @override
  String get groupDmLeaveFailedTitle => 'Не удалось покинуть группу';

  @override
  String get inviteJoinFailedTitle => 'Не удалось присоединиться к сообществу';

  @override
  String get inviteErrorPausedMessage =>
      'Администраторы приостановили приглашения, сейчас присоединиться нельзя.';

  @override
  String get inviteErrorAtCapacityTitle => 'Сообщество заполнено';

  @override
  String get inviteErrorAtCapacityMessage =>
      'Это сообщество достигло максимального количества участников и сейчас не принимает новых.';

  @override
  String get inviteErrorPresenceTitle => 'Требуется подключение к шлюзу';

  @override
  String get inviteErrorPresenceMessage =>
      'Для временных приглашений требуется активное подключение. Проверьте его и попробуйте снова.';

  @override
  String get inviteErrorBannedTitle => 'Вы забанены';

  @override
  String get inviteErrorBannedMessage =>
      'Вы забанены в этом сообществе и не можете присоединиться.';

  @override
  String get inviteErrorIpBannedTitle => 'Ваш IP-адрес забанен';

  @override
  String get inviteErrorIpBannedMessage =>
      'Ваш IP-адрес забанен в этом сообществе, и вы не можете присоединиться.';

  @override
  String get inviteErrorClaimTitle => 'Требуется подтверждение аккаунта';

  @override
  String get inviteErrorClaimMessage =>
      'Сначала добавьте адрес электронной почты и пароль к своему аккаунту.';

  @override
  String get leaveCommunityFailedTitle => 'Не удалось покинуть сообщество';

  @override
  String get leaveCommunityFailedMessage =>
      'Сейчас не удалось покинуть сообщество. Повторите попытку позже.';

  @override
  String get chatSendFailedTitle => 'Сообщение не отправлено';

  @override
  String get chatSendFailedMessage => 'Попробуйте отправить сообщение ещё раз.';

  @override
  String get chatSendTooQuickTitle => 'Вы отправляете сообщения слишком быстро';

  @override
  String get chatRateLimitedMessage =>
      'Притормозите — подождите немного, прежде чем повторить попытку.';

  @override
  String get chatMatureContentTitle => 'Контент для взрослых не разрешен';

  @override
  String get chatMatureContentGuildMessage =>
      'Этот канал не помечен как содержащий контент для взрослых. Контент для взрослых можно отправлять только в каналах, помеченных соответствующим образом. Попросите модератора обновить этот канал, если это необходимо.';

  @override
  String chatMatureContentDmMessage(String settingsPath) {
    return 'Вы или ваш собеседник решили блокировать деликатные медиафайлы в личных сообщениях. Каждый из вас может изменить это в $settingsPath.';
  }

  @override
  String get chatMatureContentGroupDmMessage =>
      'Этот чат не помечен как содержащий материалы для взрослых. Владелец чата может включить материалы для взрослых в настройках чата, если всем участникам есть 18 лет или больше.';

  @override
  String get chatFileTooLargeTitle => 'Размер файла слишком большой';

  @override
  String chatFileTooLargeMessage(String maxSize) {
    return 'Один или несколько файлов, которые вы пытаетесь загрузить, превышают максимальный размер $maxSize на файл.';
  }

  @override
  String get chatHeavyTitle => 'Ого, это слишком много';

  @override
  String get chatReactionsHeavyMessage =>
      'Слишком много реакций. Удалите некоторые, чтобы добавить новые.';

  @override
  String get chatReactionTimedOut =>
      'Вы не можете добавлять новые реакции, пока у вас тайм-аут.';

  @override
  String chatTooManyAttachmentsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count файлов',
      one: '$count файла',
    );
    return 'За один раз можно загрузить не более $_temp0. Попробуйте снова с меньшим количеством файлов.';
  }

  @override
  String get chatEditTooQuickTitle =>
      'Вы слишком быстро редактируете сообщения';

  @override
  String get chatEditFailedMessage =>
      'Попробуйте отредактировать сообщение ещё раз.';

  @override
  String get chatDeleteTooQuickTitle => 'Вы слишком быстро удаляете сообщения';

  @override
  String get chatDeleteTooQuickMessage =>
      'Подождите немного, прежде чем удалять другие сообщения.';

  @override
  String get chatDeleteFailedTitle => 'Не удалось удалить сообщение';

  @override
  String get chatDeleteFailedMessage => 'Попробуйте удалить сообщение ещё раз.';

  @override
  String get chatAttachmentDeleteFailedTitle => 'Не удалось удалить вложение';

  @override
  String get chatAttachmentDeleteFailedMessage =>
      'Попробуйте удалить это вложение ещё раз.';

  @override
  String get chatAltTextFailedTitle =>
      'Не удалось обновить альтернативный текст';

  @override
  String get chatAltTextUnknownMessage => 'Этого сообщения больше нет.';

  @override
  String get chatAltTextNoPermission =>
      'Вы не можете редактировать это сообщение.';

  @override
  String get chatAltTextUnavailable =>
      'Редактирование временно недоступно. Повторите попытку позже.';

  @override
  String get chatAltTextFailedMessage =>
      'Не удалось обновить альтернативный текст. Повторите попытку.';

  @override
  String get chatPinFailedTitle => 'Не удалось закрепить сообщение';

  @override
  String get chatUnpinFailedTitle => 'Не удалось открепить сообщение';

  @override
  String get chatPinFailedMessage =>
      'Что-то пошло не так. Повторите попытку позже.';

  @override
  String get chatPinBlockedMessage =>
      'Вы не можете взаимодействовать с этим пользователем прямо сейчас.';

  @override
  String get bookmarkLimitTitle => 'Достигнут лимит закладок';

  @override
  String bookmarkLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count закладки',
      many: '$count закладок',
      few: '$count закладки',
      one: '$count закладка',
    );
    return 'У вас уже $_temp0. Удалите одну, чтобы добавить новую.';
  }

  @override
  String get savedMediaLimitTitle => 'Достигнут лимит сохраненных медиа';

  @override
  String savedMediaLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сохранённого медиафайла',
      many: '$count сохранённых медиафайлов',
      few: '$count сохранённых медиафайла',
      one: '$count сохранённый медиафайл',
    );
    return 'Достигнут лимит в $_temp0. Удалите один, чтобы добавить новый.';
  }

  @override
  String get errorContentBlockedTitle => 'Контент заблокирован';

  @override
  String get errorContentBlockedMessage =>
      'Ваше действие не удалось выполнить, так как оно было отмечено нашими системами безопасности. Если вы считаете, что это ошибка, обратитесь в поддержку.';

  @override
  String get errorContentBlockedSelfHostedMessage =>
      'Ваше действие не удалось выполнить, так как оно было отмечено нашими системами безопасности. Если вы считаете, что это ошибка, обратитесь к администраторам этого экземпляра.';

  @override
  String get channelDeletedToast => 'Канал удалён';

  @override
  String get categoryDeletedToast => 'Категория удалена';

  @override
  String get channelDeleteNoPermissionTitle => 'Вы не можете удалить это';

  @override
  String get channelDeleteNoPermissionChannel =>
      'У вас нет разрешения на удаление этого канала.';

  @override
  String get channelDeleteNoPermissionCategory =>
      'У вас нет разрешения на удаление этой категории.';

  @override
  String get channelDeleteAlreadyDeletedTitle => 'Уже удалено';

  @override
  String get channelDeleteAlreadyDeletedChannel =>
      'Этого канала больше не существует. Возможно, он уже был удален.';

  @override
  String get channelDeleteAlreadyDeletedCategory =>
      'Этой категории больше не существует. Возможно, она уже была удалена.';

  @override
  String get channelDeleteFailedChannelTitle => 'Не удалось удалить этот канал';

  @override
  String get channelDeleteFailedCategoryTitle =>
      'Не удалось удалить эту категорию';

  @override
  String get channelPermissionsUpdateFailedTitle =>
      'Не удалось обновить разрешения канала';

  @override
  String get channelSettingsSaveFailedTitle =>
      'Не удалось сохранить настройки канала';

  @override
  String get emojiSlotsFullTitle => 'Нет свободных слотов для эмодзи';

  @override
  String get stickerSlotsFullTitle => 'Нет доступных слотов для стикеров';

  @override
  String get emojiSomeFailedMessage =>
      'Проверьте эти файлы и повторите попытку с меньшими или более простыми изображениями.';

  @override
  String get emojiNameInvalidCharacters =>
      'Названия эмодзи могут содержать только буквы, цифры и подчёркивания.';

  @override
  String get emojiErrorGoneTitle => 'Этого эмодзи больше нет';

  @override
  String get emojiRenameGoneMessage =>
      'Возможно, оно было удалено. Название вернулось к прежнему.';

  @override
  String get emojiRenameNoPermissionTitle =>
      'Вы не можете переименовать этот эмодзи';

  @override
  String get emojiRenameNoPermissionMessage =>
      'У вас нет разрешения на переименование этого эмодзи. Имя было возвращено к предыдущему.';

  @override
  String get emojiRenameRateLimitedMessage =>
      'Пожалуйста, подождите немного и попробуйте переименовать ещё раз.';

  @override
  String get emojiRenameFailedMessage =>
      'Имя вернулось к прежнему. Попробуйте ещё раз чуть позже.';

  @override
  String get emojiDeleteGoneMessage => 'Похоже, оно уже было удалено.';

  @override
  String get emojiDeleteNoPermissionTitle => 'Вы не можете удалить этот эмодзи';

  @override
  String get emojiDeleteNoPermissionMessage =>
      'У вас нет разрешения на удаление этого эмодзи.';

  @override
  String get emojiDeleteRateLimitedMessage =>
      'Пожалуйста, подождите немного и попробуйте удалить снова.';

  @override
  String get stickerTooLargeTitle => 'Стикер слишком большой';

  @override
  String stickerTooLargeMessage(String maxSize) {
    return 'Сервис загрузки отклонил этот стикер, так как его размер превышает $maxSize. Попробуйте файл меньшего размера, более простое изображение или более короткую анимацию.';
  }

  @override
  String get stickerCreateFailedMessage =>
      'Что-то пошло не так при подготовке стикера. Попробуйте другой файл или повторите попытку через минуту.';

  @override
  String get stickerUpdateFailedTitle => 'Не удалось обновить этот стикер';

  @override
  String get moderationTimeoutFailed =>
      'Не удалось отправить участника в тайм-аут. Повторите попытку.';

  @override
  String get moderationRemoveTimeoutFailed =>
      'Не удалось снять тайм-аут. Повторите попытку.';

  @override
  String get moderationKickFailed =>
      'Не удалось исключить участника. Повторите попытку.';

  @override
  String get moderationBanFailed =>
      'Не удалось забанить участника. Повторите попытку.';

  @override
  String get transferOwnershipFailedTitle =>
      'Не удалось передать права владельца';

  @override
  String transferOwnershipFailedMessage(String username) {
    return 'Сейчас не удалось передать права владельца пользователю $username.';
  }

  @override
  String get revokeBanFailedTitle => 'Не удалось снять бан';

  @override
  String get voiceModerationNoPermissionTitle => 'Вы не можете это сделать';

  @override
  String get voiceModerationNoPermissionMessage =>
      'У вас нет разрешения на это действие с этим участником.';

  @override
  String get voiceModerationLeftTitle => 'Участник вышел из звонка';

  @override
  String get voiceModerationLeftMessage =>
      'Этот участник больше не подключен к голосовому каналу.';

  @override
  String get voiceModerationUnknownMemberTitle => 'Участник не найден';

  @override
  String get voiceModerationUnknownMemberMessage =>
      'Этого участника больше нет в сообществе. Обновите данные и попробуйте снова.';

  @override
  String get voiceJoinTimedOut =>
      'Вы не можете присоединиться, пока находитесь в тайм-ауте.';

  @override
  String get voiceJoinClaimAccount =>
      'Подтвердите аккаунт, чтобы присоединиться к этому голосовому каналу.';

  @override
  String get voiceJoinClaimAccountDirectCall =>
      'Подтвердите аккаунт, чтобы начать или присоединиться к звонкам 1:1.';

  @override
  String get voiceJoinUserLimit =>
      'В этом голосовом канале достигнут лимит пользователей. Попробуйте позже или присоединитесь к другому каналу.';

  @override
  String get voiceJoinConnectionLimit =>
      'Вы достигли лимита подключений для этого голосового канала.';

  @override
  String get voiceJoinChannelUnavailable =>
      'Этот голосовой канал больше недоступен.';

  @override
  String get avatarUploadFailedTitle => 'Не удалось загрузить аватар';

  @override
  String get bannerUploadFailedTitle => 'Не удалось загрузить баннер';

  @override
  String get animatedImageUseStatic => 'Загрузите статичное изображение.';

  @override
  String get passkeyDeleteFailedTitle => 'Не удалось удалить ключ доступа';

  @override
  String get premiumPaymentsUnavailableTitle => 'Платежи недоступны';

  @override
  String get premiumPaymentsUnavailableMessage =>
      'Платежи временно недоступны. Пожалуйста, попробуйте ещё раз через некоторое время.';

  @override
  String get premiumNoSubscriptionTitle => 'Нет активной подписки';

  @override
  String get premiumNoSubscriptionMessage =>
      'Нам не удалось найти активную подписку в этом аккаунте. Обновите данные и попробуйте ещё раз.';

  @override
  String get premiumAlreadyCancelingTitle => 'Отмена уже запланирована';

  @override
  String get premiumAlreadyCancelingMessage =>
      'Отмена подписки уже запланирована на конец расчётного периода.';

  @override
  String get premiumNotCancelingTitle => 'Отмена подписки не запланирована';

  @override
  String get premiumNotCancelingMessage =>
      'Отмена подписки не запланирована, поэтому возобновлять нечего.';

  @override
  String get premiumCancelFailedTitle => 'Не удалось отменить подписку';

  @override
  String get premiumCancelFailedMessage =>
      'Что-то пошло не так при отмене подписки. Повторите попытку через минуту.';

  @override
  String get premiumReactivateFailedTitle =>
      'Не удалось повторно активировать подписку';

  @override
  String get premiumReactivateFailedMessage =>
      'Что-то пошло не так при повторной активации подписки. Повторите попытку через минуту.';

  @override
  String get premiumRefundConfirmTitle =>
      'Вернуть деньги за последнюю покупку?';

  @override
  String get premiumRefundConfirmBody =>
      'Это вернет средства по последнему счету и отменит связанную с ним подписку. Вы не сможете самостоятельно вернуть средства в течение 30 дней.';

  @override
  String get premiumRefundConfirm => 'Вернуть деньги за покупку';

  @override
  String get premiumRefundIssuedToast =>
      'Возврат средств оформлен. Поступление средств может занять несколько рабочих дней.';

  @override
  String get premiumRefundOutsideWindowTitle => 'Срок возврата истёк';

  @override
  String get premiumRefundOutsideWindowMessage =>
      'С момента вашей последней покупки прошло слишком много времени, чтобы оформить возврат. Обратитесь в службу поддержки по вопросам оплаты.';

  @override
  String get premiumRefundCooldownTitle => 'Вы недавно оформляли возврат';

  @override
  String get premiumRefundCooldownMessage =>
      'Вы недавно уже использовали самостоятельный возврат средств. Вы сможете вернуть средства снова, как только закончится период ожидания.';

  @override
  String get premiumRefundNothingTitle => 'Возвращать нечего';

  @override
  String get premiumRefundNothingMessage =>
      'Нам не удалось найти недавнюю покупку для возврата на этом аккаунте.';

  @override
  String get premiumRefundFailedTitle =>
      'Не удалось вернуть средства за эту покупку';

  @override
  String get premiumRefundFailedMessage =>
      'Что-то пошло не так при оформлении возврата. Если это повторится, обратитесь в службу поддержки.';

  @override
  String get premiumVerifyEmailTitle => 'Сначала подтвердите почту';

  @override
  String premiumVerifyEmailBody(String productName) {
    return 'Чтобы приобрести $productName, вам нужно подтвердить адрес электронной почты.';
  }

  @override
  String get premiumCheckoutBlockedTitle => 'Оформление заказа недоступно';

  @override
  String premiumCheckoutBlockedBody(String supportEmail) {
    return 'Оформление заказа для этого аккаунта заблокировано. Если вам нужна помощь, свяжитесь с нами по адресу $supportEmail.';
  }

  @override
  String get premiumCheckoutBlockedBodySelfHosted =>
      'Оформление заказа для этого аккаунта заблокировано.';

  @override
  String splashGatewayUnreachable(String domain) {
    return 'Не удаётся подключиться к $domain. Проверьте подключение к интернету и повторите попытку.';
  }

  @override
  String get appLockSettingTitle => 'Блокировка приложения';

  @override
  String get appLockConfigure => 'Настроить';

  @override
  String get appLockSettingDescription =>
      'OpenPak запрашивает PIN-код после пребывания в фоне в течение выбранного вами времени. Блокировка применяется ко всем аккаунтам на этом устройстве.';

  @override
  String get appLockTimeoutLabel => 'Блокировать через';

  @override
  String get appLockTimeoutImmediately => 'Сразу';

  @override
  String get appLockTimeoutThirtySeconds => '30 секунд';

  @override
  String get appLockTimeoutOneMinute => '1 минуту';

  @override
  String get appLockTimeoutFiveMinutes => '5 минут';

  @override
  String get appLockTimeoutFifteenMinutes => '15 минут';

  @override
  String get appLockTimeoutOneHour => '1 час';

  @override
  String get appLockTurnOff => 'Отключить блокировку';

  @override
  String get appLockTurnOffConfirmTitle => 'Отключить блокировку приложения?';

  @override
  String get appLockTurnOffConfirmBody =>
      'OpenPak будет открываться без запроса PIN-кода.';

  @override
  String get appLockEnterCurrentPinTitle => 'Введите PIN-код';

  @override
  String appLockEnterCurrentPinSubtitle(int digits) {
    return 'Введите текущий $digits-значный PIN-код, чтобы продолжить.';
  }

  @override
  String get appLockSetPinTitle => 'Установите PIN-код';

  @override
  String appLockCreatePinSubtitle(int digits) {
    return 'Придумайте $digits-значный PIN-код.';
  }

  @override
  String get appLockConfirmPinSubtitle =>
      'Введите PIN-код ещё раз для подтверждения';

  @override
  String get appLockPinMismatch => 'PIN-коды не совпадают. Попробуйте ещё раз.';

  @override
  String get appLockTooManyAttemptsShort =>
      'Слишком много попыток. Подождите перед новой попыткой.';

  @override
  String get appLockUnlockTitle => 'Разблокировать OpenPak';

  @override
  String appLockUnlockSubtitlePin(int digits) {
    return 'Введите $digits-значный PIN-код';
  }

  @override
  String appLockCooldownMessage(String time) {
    return 'Слишком много попыток. Попробуйте снова через $time.';
  }

  @override
  String get appLockWrongPin => 'Неверный PIN-код';

  @override
  String get appLockForgotPin => 'Забыли PIN-код? Выйти';

  @override
  String get appLockSignOutConfirmTitle =>
      'Выйти и отключить блокировку приложения?';

  @override
  String get appLockSignOutConfirmBody =>
      'Будет выполнен выход из всех аккаунтов на этом устройстве, а блокировка приложения отключится.';

  @override
  String get appLockBiometricReason => 'Разблокировать OpenPak';

  @override
  String get appLockPinFieldLabel => 'PIN-код';

  @override
  String get appLockBiometricFailed =>
      'Не удалось распознать. Попробуйте ещё раз.';

  @override
  String get appLockBiometricFaceId => 'Face ID';

  @override
  String get appLockBiometricFaceUnlock => 'распознавание лица';

  @override
  String get appLockBiometricFingerprint => 'отпечаток пальца';

  @override
  String get appLockBiometricTouchId => 'Touch ID';

  @override
  String get appLockBiometricGeneric => 'биометрические данные';

  @override
  String appLockUseBiometric(String method) {
    return 'Использовать $method';
  }

  @override
  String appLockUnlockSubtitleWithBiometric(String method) {
    return 'Используйте $method или введите PIN-код';
  }

  @override
  String appLockBiometricSwitchLabel(String method) {
    return 'Разблокировка через $method';
  }

  @override
  String get appLockSetPinButton => 'Установить PIN-код';

  @override
  String get appLockChangePinButton => 'Изменить PIN-код';

  @override
  String get appLockRowDescription => 'Требовать PIN-код для открытия OpenPak';

  @override
  String appLockRowDescriptionEnabled(String duration) {
    return 'Вкл. Блокируется через $duration в фоне.';
  }

  @override
  String get appLockRowDescriptionEnabledImmediately =>
      'Вкл. Блокируется сразу после выхода из OpenPak.';

  @override
  String appLockRowDescriptionWithBiometric(String method) {
    return 'Требовать PIN-код или $method для открытия OpenPak';
  }

  @override
  String get appLockBiometricSwitchHint => 'PIN-код также продолжит работать';

  @override
  String appLockBiometricEither(String first, String second) {
    return '$first или $second';
  }

  @override
  String get voiceDiagnosticsCopy => 'Copy voice diagnostics';

  @override
  String get voiceDiagnosticsCopyDescription =>
      'Share with the developers to help fix call issues';

  @override
  String get voiceDiagnosticsCopied => 'Copied voice diagnostics to clipboard';

  @override
  String get voiceDiagnosticsInCallHint => 'In a call';

  @override
  String get oxygenUpdateAvailable => 'Доступно обновление';

  @override
  String get oxygenUpdating => 'Обновление…';

  @override
  String oxygenUpdatingProgress(int percent) {
    return 'Обновление… $percent%';
  }

  @override
  String get desktopDownloadsView => 'Показать загрузки';

  @override
  String desktopDownloadsViewActive(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Идут $countString загрузки',
      many: 'Идут $countString загрузок',
      few: 'Идут $countString загрузки',
      one: 'Идёт $countString загрузка',
    );
    return 'Показать загрузки. $_temp0';
  }

  @override
  String get desktopDownloadsTitle => 'Загрузки';

  @override
  String get desktopDownloadsClear => 'Очистить список';

  @override
  String get desktopDownloadsShowInFolder => 'Показать в папке';

  @override
  String get desktopDownloadsCancel => 'Отменить загрузку';

  @override
  String get desktopDownloadsRemove => 'Убрать из списка';

  @override
  String get desktopDownloadsCompleted => 'Завершено';

  @override
  String get desktopDownloadsCancelled =>
      'Отменено. Незавершённый файл удалён.';

  @override
  String get desktopDownloadsFileMissing => 'Файл был перемещён или удалён.';

  @override
  String get desktopDownloadsFailed => 'Ошибка';

  @override
  String get desktopDownloadsStarting => 'Запуск';

  @override
  String desktopDownloadsProgress(String progress, String total) {
    return '$progress из $total';
  }

  @override
  String get desktopDownloadCompleteToast => 'Загрузка завершена';

  @override
  String desktopTrayShow(String productName) {
    return 'Показать $productName';
  }

  @override
  String desktopTrayHide(String productName) {
    return 'Скрыть $productName';
  }

  @override
  String desktopBadgeUnreadMessages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Непрочитанные сообщения: $countString';
  }

  @override
  String get desktopTrayOpenSettings => 'Открыть настройки';

  @override
  String get desktopTrayStatus => 'Статус';

  @override
  String get desktopTrayAccounts => 'Аккаунты';

  @override
  String get desktopTrayMuteMic => 'Выключить микрофон';

  @override
  String get desktopTrayUnmuteMic => 'Включить микрофон';

  @override
  String get desktopTrayDeafen => 'Выключить звук';

  @override
  String get desktopTrayUndeafen => 'Включить звук';

  @override
  String desktopTrayDisconnectFrom(String channel) {
    return 'Отключиться от $channel';
  }

  @override
  String get desktopTrayDisconnectVoice => 'Отключиться от голосового канала';

  @override
  String get desktopTrayCheckForUpdates => 'Проверить обновления';

  @override
  String desktopTrayUpdateNow(String productName) {
    return 'Обновить $productName сейчас';
  }

  @override
  String get desktopTrayCopyBuildInfo => 'Скопировать данные сборки';

  @override
  String desktopTrayRestart(String productName) {
    return 'Перезапустить $productName';
  }

  @override
  String desktopTrayQuit(String productName) {
    return 'Выйти из $productName';
  }

  @override
  String get userSettingsNavDesktop => 'Приложение для ПК';

  @override
  String get desktopSettingsWindowSectionTitle => 'Окно приложения';

  @override
  String get desktopSettingsShowTrayIcon =>
      'Показывать значок в системном трее';

  @override
  String get desktopSettingsShowMenuBarIcon =>
      'Показывать значок в строке меню';

  @override
  String get desktopSettingsMinimizeToTray => 'Сворачивать в трей';

  @override
  String get desktopSettingsMinimizeToMenuBar => 'Сворачивать в строку меню';

  @override
  String get desktopSettingsCloseToTray => 'Сворачивать в трей при закрытии';

  @override
  String get desktopSettingsCloseToMenuBar =>
      'Сворачивать в строку меню при закрытии';

  @override
  String get desktopSettingsLaunchAtLogin => 'Запускать при входе в систему';

  @override
  String get desktopSettingsStartMinimized => 'Запускать свёрнутым';

  @override
  String get desktopSettingsStartMinimizedTrayDescription =>
      'При автозапуске открывать в системном трее, не показывая окно';

  @override
  String get desktopSettingsStartMinimizedMenuBarDescription =>
      'При автозапуске открывать в строке меню, не показывая окно';

  @override
  String get desktopSettingsRememberWindowState =>
      'Запоминать размер и положение окна';

  @override
  String get desktopSettingsColoredTrayIcon =>
      'Использовать цветной значок в трее';

  @override
  String get desktopSettingsColoredTrayIconDescription =>
      'Показывать цветной значок вместо монохромного под цвет панели задач.';

  @override
  String get desktopSettingsUnreadLauncherBadge =>
      'Показывать значок непрочитанных сообщений на иконке приложения';

  @override
  String get desktopSettingsUnreadLauncherBadgeDescription =>
      'Панели задач в Linux умеют показывать только число, поэтому непрочитанные сообщения без упоминаний отображаются как 1. Упоминания всегда показывают точное количество.';

  @override
  String get desktopSettingsDarkTaskbarBadge =>
      'Использовать тёмный индикатор на панели задач';

  @override
  String get desktopSettingsDarkTaskbarBadgeDescription =>
      'Отображать индикатор непрочитанных сообщений на панели задач тёмно-серым вместо красного.';

  @override
  String get desktopSettingsUseNativeTitleBar =>
      'Использовать системный заголовок окна';

  @override
  String get desktopSettingsRestartRequiredDescription =>
      'Вступает в силу после перезапуска приложения.';

  @override
  String get desktopSettingsTrayIconColorTitle => 'Цвет значка в трее';

  @override
  String get desktopSettingsTrayIconColorColoredNotice =>
      'Отключите цветной значок в трее, чтобы выбрать цвет здесь.';

  @override
  String get desktopSettingsTrayIconColorAuto => 'Под цвет панели задач';

  @override
  String get desktopSettingsTrayIconColorAutoDescription =>
      'Выбирать белый или чёрный цвет в зависимости от цвета панели задач.';

  @override
  String get desktopSettingsTrayIconColorWhite => 'Белый';

  @override
  String get desktopSettingsTrayIconColorBlack => 'Чёрный';

  @override
  String get desktopBadgeUnreadMessagesNoCount => 'Непрочитанные сообщения';

  @override
  String get notificationsInAppLabel => 'Показывать уведомления в приложении';

  @override
  String get notificationsInAppDescription =>
      'Показывать баннер в верхней части приложения при получении нового сообщения, пока вы им пользуетесь.';

  @override
  String get inAppNotificationSemanticsHint =>
      'Нажмите дважды, чтобы открыть. Проведите влево для следующего уведомления.';

  @override
  String get notificationsUnreadMessageBadgeLabel =>
      'Включить индикатор непрочитанных сообщений';

  @override
  String get keybindActionPushToTalk => 'Активация по нажатию (Push-to-talk)';

  @override
  String get keybindActionPushToMute => 'Выключение микрофона по нажатию';

  @override
  String get keybindActionToggleVoiceActivity =>
      'Переключить активацию по голосу / по нажатию';

  @override
  String get keybindRecorderSemanticLabel => 'Записать сочетание клавиш';

  @override
  String get keybindRecorderRecording =>
      'Нажмите сочетание клавиш или кнопку мыши…';

  @override
  String get keybindRecorderUnassigned => 'Не назначено';

  @override
  String get keybindMouseButtonLeft => 'Левая кнопка мыши';

  @override
  String get keybindMouseButtonMiddle => 'Средняя кнопка мыши';

  @override
  String get keybindMouseButtonRight => 'Правая кнопка мыши';

  @override
  String get keybindMouseButtonBack => 'Боковая кнопка мыши «Назад»';

  @override
  String get keybindMouseButtonForward => 'Боковая кнопка мыши «Вперёд»';

  @override
  String keybindMouseButtonNumber(int button) {
    return 'Кнопка мыши $button';
  }

  @override
  String get keybindsCustomSectionTitle => 'Пользовательские сочетания клавиш';

  @override
  String get keybindsCustomSectionDescription =>
      'Добавляйте собственные сочетания. Пользовательское сочетание заменяет встроенное для того же действия.';

  @override
  String get keybindsAddKeybind => 'Добавить сочетание';

  @override
  String get keybindsRemoveKeybind => 'Удалить сочетание';

  @override
  String get keybindsChooseAction => 'Выберите действие';

  @override
  String get keybindsDisableBuiltinLabel =>
      'Отключить встроенные сочетания клавиш';

  @override
  String get keybindsDisableBuiltinDescription =>
      'Будут работать только ваши пользовательские сочетания.';

  @override
  String get keybindsSyncAcrossDevicesLabel =>
      'Синхронизировать сочетания между устройствами';

  @override
  String get keybindsSyncAcrossDevicesDescription =>
      'Использовать одни и те же сочетания клавиш и настройки активации по нажатию на всех устройствах с этим аккаунтом.';

  @override
  String get audioAndVideoInputModeTitle => 'Режим ввода';

  @override
  String get audioAndVideoPushToTalkLabel =>
      'Активация по нажатию (Push-to-talk)';

  @override
  String get audioAndVideoPushToTalkDescription =>
      'Микрофон передаёт звук только при удержании клавиши активации, когда окно приложения в фокусе.';

  @override
  String get audioAndVideoPushToTalkKeybindLabel =>
      'Клавиша активации по нажатию';

  @override
  String get audioAndVideoReleaseDelayLabel => 'Задержка отключения';

  @override
  String get audioAndVideoReleaseDelayDescription =>
      'Как долго микрофон остаётся включённым после отпускания клавиши.';

  @override
  String audioAndVideoReleaseDelayMilliseconds(int milliseconds) {
    return '$milliseconds мс';
  }

  @override
  String audioAndVideoReleaseDelaySeconds(String seconds) {
    return '$seconds с';
  }

  @override
  String get audioAndVideoAutoActivityThresholdLabel =>
      'Автоматический порог чувствительности';

  @override
  String get audioAndVideoAutoActivityThresholdDescription =>
      'Отключите, чтобы вручную задать громкость, при которой включается микрофон.';

  @override
  String get audioAndVideoActivityThresholdLabel => 'Порог чувствительности';

  @override
  String get audioAndVideoActivityThresholdDescription =>
      'Микрофон передаёт звук, когда громкость выше этого уровня. Проверьте уровень с помощью теста микрофона.';

  @override
  String get audioAndVideoShowConnectionIdsLabel => 'Показывать ID подключений';

  @override
  String get audioAndVideoShowConnectionIdsDescription =>
      'Показывать ID подключения на панели голосового соединения — полезно при сообщении о проблемах со звонками.';

  @override
  String get advancedSettingDisableScreenSharePipLabel =>
      'Отключить «Картинку в картинке» для демонстрации экрана';

  @override
  String get advancedSettingScreenShareAv1OptInLabel =>
      'Разрешить демонстрацию экрана с кодеком AV1';

  @override
  String get advancedSettingScreenShareHevcOptInLabel =>
      'Разрешить демонстрацию экрана с кодеком H.265 (HEVC)';

  @override
  String get advancedSettingScreenShareOptInDescription =>
      'Отключено по умолчанию, так как может вызывать проблемы совместимости у зрителей.';

  @override
  String get entranceSoundSectionTitle => 'Звук входа';

  @override
  String get entranceSoundSectionDescription =>
      'Проигрывать короткий звук для всех при вашем подключении к голосовому каналу.';

  @override
  String get entranceSoundUnavailable =>
      'Пользовательские звуки входа недоступны для вашего аккаунта.';

  @override
  String get entranceSoundLoadFailed =>
      'Не удалось загрузить ваши звуки входа.';

  @override
  String get entranceSoundUploadFailed =>
      'Не удалось загрузить звук. Используйте файл MP3, OGG, M4A или WAV длиной до 5,2 секунды.';

  @override
  String get entranceSoundUpdateFailed => 'Не удалось обновить звук входа.';

  @override
  String get entranceSoundTooLarge => 'Размер файла превышает 1 МБ.';

  @override
  String get entranceSoundAppliesTo => 'Применяется к';

  @override
  String get entranceSoundScopeGlobal => 'Все сообщества и ЛС';

  @override
  String get entranceSoundScopeGlobalDescription =>
      'Используется по умолчанию, если не задан отдельный звук для сообщества или ЛС.';

  @override
  String get entranceSoundScopeGuilds => 'Все сообщества';

  @override
  String get entranceSoundScopeGuildsDescription =>
      'Используется в сообществах, для которых не задан отдельный звук.';

  @override
  String get entranceSoundScopeDms => 'Личные сообщения';

  @override
  String get entranceSoundScopeDmsDescription =>
      'Используется для всех звонков в личных сообщениях.';

  @override
  String get entranceSoundScopeGuildDescription =>
      'Используется только в этом сообществе.';

  @override
  String get entranceSoundNone => 'Без звука';

  @override
  String entranceSoundDuration(String seconds) {
    return '$seconds с';
  }

  @override
  String get entranceSoundPreview => 'Прослушать звук';

  @override
  String get entranceSoundDelete => 'Удалить из библиотеки';

  @override
  String get entranceSoundUpload => 'Загрузить новый';

  @override
  String entranceSoundLibraryCount(int count, int max) {
    return 'Библиотека: $count из $max';
  }

  @override
  String get streamerModeSectionTitle => 'Режим стримера';

  @override
  String get streamerModeSectionDescription =>
      'Скрывайте личные данные и отключайте звуки и уведомления во время трансляции или демонстрации экрана.';

  @override
  String get streamerModeEnableLabel => 'Включить режим стримера';

  @override
  String get streamerModeAutoEnableLabel =>
      'Автоматически включать режим стримера';

  @override
  String get streamerModeAutoEnableDescription =>
      'Включается при запуске OBS или XSplit.';

  @override
  String get streamerModeHidePersonalLabel => 'Скрывать личные данные';

  @override
  String get streamerModeHidePersonalDescription =>
      'Скрывает ваш адрес электронной почты, привязанные аккаунты и заметки.';

  @override
  String get streamerModeHideInviteLinksLabel => 'Скрывать ссылки-приглашения';

  @override
  String get streamerModeHideInviteLinksDescription =>
      'Ссылки-приглашения скрыты, но их по-прежнему можно скопировать.';

  @override
  String get streamerModeDisableSoundsLabel => 'Отключить все звуковые эффекты';

  @override
  String get streamerModeDisableNotificationsLabel => 'Отключить уведомления';

  @override
  String get streamerModeNagbarMessage =>
      'Режим стримера включён. Личные данные скрыты.';

  @override
  String get streamerModeNagbarDisable => 'Выключить';

  @override
  String get languageAndTimeRegionalFormatTitle => 'Региональный формат';

  @override
  String get languageAndTimeRegionalFormatDescription =>
      'Даты, время и числа отображаются в этом формате. Цены остаются в валюте страны оплаты.';

  @override
  String get languageAndTimeRegionalFormatSearch => 'Поиск форматов…';

  @override
  String get languageAndTimeRegionalFormatSameAsLanguage =>
      'Как язык приложения';

  @override
  String get languageAndTimeRegionalFormatSystem => 'Системный формат';

  @override
  String get languageAndTimeDateFormatTitle => 'Формат даты';

  @override
  String get languageAndTimeDateFormatAuto => 'Автоматически';

  @override
  String get languageAndTimeDateFormatIso => 'ISO 8601';

  @override
  String get languageAndTimeDateFormatDayFirst => 'Сначала день';

  @override
  String get languageAndTimeDateFormatMonthFirst => 'Сначала месяц';

  @override
  String get languageAndTimeFormatSyncFailed =>
      'Не удалось сохранить формат. Попробуйте ещё раз.';

  @override
  String get advancedSettingSequentialFileSendLabel =>
      'Отправлять сообщения с файлами по порядку';

  @override
  String get advancedSettingSequentialFileSendDescription =>
      'Дожидаться завершения предыдущих загрузок, чтобы сообщения с файлами приходили в порядке отправки.';

  @override
  String get advancedSettingKeepAttachmentsOnEmptyEditLabel =>
      'Сохранять вложения при очистке текста при редактировании';

  @override
  String get advancedSettingKeepAttachmentsOnEmptyEditDescription =>
      'Сохранение отредактированного сообщения без текста оставляет вложения, а не отменяет действие.';

  @override
  String get advancedSettingDoubleClickActionsLabel =>
      'Двойной щелчок по сообщению для редактирования или ответа';

  @override
  String get advancedSettingDoubleClickActionsDescription =>
      'Дважды щёлкните своё сообщение, чтобы изменить его, или чужое — чтобы ответить.';

  @override
  String get messagesMediaConvertEmoticonsLabel =>
      'Преобразовывать смайлики в эмодзи';

  @override
  String get messagesMediaConvertEmoticonsDescription =>
      'Превращает текстовые смайлики вроде :) в 🙂 при отправке сообщения.';

  @override
  String get languageAndTimeSpellcheckTitle => 'Проверка орфографии';

  @override
  String get languageAndTimeSpellcheckLabel => 'Включить проверку орфографии';

  @override
  String get languageAndTimeSpellcheckDescription =>
      'Подчёркивать слова с ошибками при вводе сообщений.';

  @override
  String get securityPasskeyTwoFactorLabel =>
      'Требовать ключ доступа в качестве второго фактора';

  @override
  String get securityPasskeyTwoFactorDescription =>
      'Запрашивать ключ доступа после ввода пароля при входе.';

  @override
  String get securityPasskeyTwoFactorFailed =>
      'Не удалось обновить настройку двухфакторной аутентификации с ключом доступа.';

  @override
  String get advancedSettingShowHelpButtonLabel =>
      'Показывать кнопку справочного центра';

  @override
  String get advancedSettingShowHelpButtonDescription =>
      'Показывать кнопку со знаком вопроса внизу списка сообществ.';

  @override
  String get advancedSettingsCategoryExperimental => 'Экспериментальные';

  @override
  String get advancedSettingHideBlockedMessagesLabel =>
      'Скрывать сообщения заблокированных пользователей';

  @override
  String get advancedSettingHideBlockedMessagesDescription =>
      'Сообщения заблокированных пользователей полностью убираются из чата вместо свёрнутой строки.';

  @override
  String get accessibilityAnimateGifPickerLabel =>
      'Воспроизводить GIF в окне выбора GIF';

  @override
  String get guildVanityUrlTitle => 'Короткая ссылка';

  @override
  String get guildVanityUrlDescription =>
      'Задайте собственную ссылку-приглашение для сообщества. Оставьте поле пустым, чтобы удалить её.';

  @override
  String get guildVanityUrlHint => 'vashe-soobshchestvo';

  @override
  String get guildVanityUrlSave => 'Сохранить';

  @override
  String guildVanityUrlUses(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count перехода',
      many: '$count переходов',
      few: '$count перехода',
      one: '1 переход',
    );
    return '$_temp0';
  }

  @override
  String get guildVanityUrlSaved => 'Короткая ссылка сохранена.';

  @override
  String get guildVanityUrlRemoved => 'Ваша короткая ссылка удалена.';

  @override
  String get guildVanityUrlSaveFailed =>
      'Не удалось сохранить короткую ссылку. Возможно, она уже занята.';

  @override
  String get guildVanityUrlLoadFailed =>
      'Не удалось загрузить короткую ссылку. Попробуйте ещё раз.';

  @override
  String get guildVanityUrlTooShort =>
      'Короткая ссылка должна содержать не менее 2 символов.';

  @override
  String get guildVanityUrlTooLong =>
      'Короткая ссылка не может быть длиннее 32 символов.';

  @override
  String get guildVanityUrlInvalidCharacters =>
      'Короткая ссылка может содержать только буквы, цифры и дефисы между ними.';

  @override
  String get operatorPassWallTitle => 'Стена операторов';

  @override
  String get operatorPassWallShowMeLabel => 'Показывать меня на стене';

  @override
  String get operatorPassWallSendChangesLabel =>
      'Отправлять изменения профиля на стену';

  @override
  String get operatorPassWallReleaseListLabel =>
      'Добавить моё имя в ежегодный список операторов';

  @override
  String get operatorPassWallReleaseListDescription =>
      'Каждый ежегодный список попадает в примечания к релизу OpenPak и в файл исходного кода. Более ранние версии и сделанные другими копии отозвать невозможно.';

  @override
  String get operatorPassLabsTitle => 'OpenPak Labs';

  @override
  String get operatorPassLabsDescription =>
      'Ваш пропуск открывает доступ к каналу #operators в OpenPak Labs, где обсуждают самостоятельный хостинг, ботов и API.';

  @override
  String get operatorPassShowOperatorsLabel => 'Показывать #operators';

  @override
  String get operatorPassShowOperatorsDescription =>
      'Отключение этой настройки закроет ваш доступ к #operators, пока вы не включите её снова.';

  @override
  String get operatorPassGreetingLabel => 'Поприветствовать меня в #operators';

  @override
  String get operatorPassGreetingDescription =>
      'Мы один раз поприветствуем вас по имени в #operators вскоре после получения пропуска или включения этой настройки.';

  @override
  String get operatorPassUpdateFailed =>
      'Не удалось обновить настройки Operator Pass.';

  @override
  String get macPermissionMicrophone => 'Микрофон';

  @override
  String get macPermissionCamera => 'Камера';

  @override
  String get macPermissionScreenRecording => 'Запись экрана';

  @override
  String get macPermissionInputMonitoring => 'Мониторинг ввода';

  @override
  String get macPermissionMicrophonePurpose =>
      'Позволяет собеседникам слышать вас в звонках.';

  @override
  String get macPermissionCameraPurpose =>
      'Позволяет собеседникам видеть вас по видео.';

  @override
  String get macPermissionScreenRecordingPurpose =>
      'Позволяет делиться экраном или окном.';

  @override
  String get macPermissionInputMonitoringPurpose =>
      'Позволяет активации по нажатию и сочетаниям клавиш работать в других приложениях.';

  @override
  String get macPermissionAllow => 'Разрешить';

  @override
  String get macPermissionOpenSystemSettings => 'Открыть «Системные настройки»';

  @override
  String macPermissionQuitPromptAdvice(String productName) {
    return 'Если macOS предложит завершить и снова открыть $productName, выберите «Позже».';
  }

  @override
  String get macPermissionAllowed => 'Разрешено';

  @override
  String get macPermissionNotAllowed => 'Не разрешено';

  @override
  String get macPermissionNotNow => 'Не сейчас';

  @override
  String get macPermissionRelaunchToApply => 'Перезапустить для применения';

  @override
  String macPermissionProgress(int current, int total) {
    return 'Шаг $current из $total';
  }

  @override
  String get macPermissionsSettingsTitle => 'Разрешения macOS';

  @override
  String macPermissionsSettingsDescription(String productName) {
    return 'Проверьте разрешения, которые $productName использует для голоса, видео, демонстрации экрана и сочетаний клавиш.';
  }

  @override
  String audioAndVideoEnablePlatformPermission(String permissionName) {
    return 'Включить разрешение «$permissionName»';
  }

  @override
  String audioAndVideoPushToTalkPermissionLimited(
    String productName,
    String permissionName,
  ) {
    return 'Активация по нажатию работает только при активном окне $productName, пока не включено разрешение «$permissionName».';
  }

  @override
  String get audioAndVideoPushToTalkGlobalDescription =>
      'Микрофон передаёт звук только пока вы удерживаете клавишу активации по нажатию.';

  @override
  String get mediaPermissionBlockedMicrophoneTitle =>
      'Требуется разрешение на доступ к микрофону';

  @override
  String get mediaPermissionBlockedCameraTitle =>
      'Требуется разрешение на доступ к камере';

  @override
  String get mediaPermissionBlockedScreenTitle =>
      'Требуется разрешение на запись экрана';

  @override
  String mediaPermissionBlockedMicrophoneBody(String productName) {
    return '$productName требуется доступ к микрофону. Разрешите доступ к микрофону в настройках конфиденциальности вашей операционной системы и перезапустите приложение.';
  }

  @override
  String mediaPermissionBlockedCameraBody(String productName) {
    return '$productName требуется доступ к камере. Разрешите доступ к камере в настройках конфиденциальности вашей операционной системы и перезапустите приложение.';
  }

  @override
  String mediaPermissionBlockedScreenBody(String productName) {
    return '$productName требуется доступ к записи экрана. Разрешите запись экрана в настройках конфиденциальности вашей операционной системы и перезапустите приложение.';
  }

  @override
  String get messageAuthorMenuMention => 'Упомянуть';

  @override
  String get messageAuthorMenuCopyWebhookId => 'Копировать ID вебхука';

  @override
  String reactionTooltipReactedBy(String emojiName, String reactors) {
    return 'Реакцию $emojiName поставили: $reactors';
  }

  @override
  String reactionTooltipOthers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ещё $count пользователя',
      many: 'ещё $count пользователей',
      few: 'ещё $count пользователя',
      one: 'ещё 1 пользователь',
    );
    return '$_temp0';
  }

  @override
  String reactionTooltipListPair(String first, String second) {
    return '$first и $second';
  }

  @override
  String reactionTooltipListMany(String items, String last) {
    return '$items и $last';
  }

  @override
  String get reactionTooltipViewAll => 'Нажмите, чтобы посмотреть все реакции';

  @override
  String get emojiMenuFavorite => 'Добавить эмодзи в избранное';

  @override
  String get emojiMenuUnfavorite => 'Убрать эмодзи из избранного';

  @override
  String get emojiMenuCopyUrl => 'Копировать ссылку на эмодзи';

  @override
  String get emojiMenuOpenInBrowser => 'Открыть эмодзи в браузере';

  @override
  String get emojiMenuCopyId => 'Копировать ID эмодзи';

  @override
  String get stickerMenuFavorite => 'Добавить стикер в избранное';

  @override
  String get stickerMenuUnfavorite => 'Убрать стикер из избранного';

  @override
  String get stickerMenuCopyId => 'Копировать ID стикера';

  @override
  String get stickerMenuCopyUrl => 'Копировать ссылку на стикер';

  @override
  String get stickerMenuOpenInBrowser => 'Открыть стикер в браузере';

  @override
  String get emojiMenuCloneTo => 'Скопировать эмодзи в…';

  @override
  String get stickerMenuCloneTo => 'Скопировать стикер в…';

  @override
  String get expressionMenuEmojiSlotsFull => 'Слоты для эмодзи заполнены';

  @override
  String get expressionMenuStickerSlotsFull => 'Слоты для стикеров заполнены';

  @override
  String emojiClonedToast(String sourceName, String targetName) {
    return 'Эмодзи :$sourceName: скопирован в «$targetName»';
  }

  @override
  String stickerClonedToast(String stickerName, String targetName) {
    return 'Стикер «$stickerName» скопирован в «$targetName»';
  }

  @override
  String get gifPickerImportFavorites => 'Импортировать GIF';

  @override
  String get gifPickerExportFavorites => 'Экспортировать ссылки на GIF';

  @override
  String get gifExportFailed => 'Не удалось экспортировать ссылки на GIF';

  @override
  String get gifImportTitle => 'Импорт избранных GIF';

  @override
  String get gifImportUrlsLabel => 'Ссылки на GIF';

  @override
  String get gifImportInstructions =>
      'Вставьте ссылки на GIF ниже, по одной на строку.';

  @override
  String get gifImportLimitReached => 'Достигнут лимит избранных GIF.';

  @override
  String get gifImportStart => 'Импортировать';

  @override
  String get gifImportCancel => 'Отменить импорт';

  @override
  String get gifImportClose => 'Закрыть';

  @override
  String get gifImportDone => 'Готово';

  @override
  String get gifImportMore => 'Импортировать ещё';

  @override
  String get gifImportBackground =>
      'Вы можете закрыть это окно. Импорт продолжится в фоновом режиме.';

  @override
  String gifImportProgress(
    int processedCount,
    int totalCount,
    int importedCount,
  ) {
    return 'Импорт… Обработано $processedCount / $totalCount, добавлено $importedCount.';
  }

  @override
  String gifImportComplete(int importedCount) {
    String _temp0 = intl.Intl.pluralLogic(
      importedCount,
      locale: localeName,
      other: 'Импорт завершён. Добавлено $importedCount GIF.',
      many: 'Импорт завершён. Добавлено $importedCount GIF.',
      few: 'Импорт завершён. Добавлено $importedCount GIF.',
      one: 'Импорт завершён. Добавлен 1 GIF.',
    );
    return '$_temp0';
  }

  @override
  String gifImportCompleteWithSkipped(int importedCount, int skippedCount) {
    String _temp0 = intl.Intl.pluralLogic(
      importedCount,
      locale: localeName,
      other:
          'Импорт завершён. Добавлено $importedCount GIF, пропущено $skippedCount (дубликаты или превышение лимита).',
      many:
          'Импорт завершён. Добавлено $importedCount GIF, пропущено $skippedCount (дубликаты или превышение лимита).',
      few:
          'Импорт завершён. Добавлено $importedCount GIF, пропущено $skippedCount (дубликаты или превышение лимита).',
      one:
          'Импорт завершён. Добавлен 1 GIF, пропущено $skippedCount (дубликаты или превышение лимита).',
    );
    return '$_temp0';
  }

  @override
  String get mediaViewerDownload => 'Скачать медиа';

  @override
  String get mediaViewerRotateClockwise => 'Повернуть по часовой стрелке';

  @override
  String get mediaViewerRotateCounterclockwise =>
      'Повернуть против часовой стрелки';

  @override
  String get mediaViewerResetPosition => 'Сбросить положение';

  @override
  String get keybindActionReplyAdjacent =>
      'Ответить на сообщение выше или ниже';

  @override
  String get keybindActionEditAdjacent =>
      'Редактировать свои сообщения выше или ниже';

  @override
  String get keybindActionToggleEmbeds =>
      'Переключить скрытие предпросмотра ссылок';

  @override
  String get chatMediaUrlCopied => 'Ссылка скопирована в буфер обмена';

  @override
  String get chatMediaMoreActions => 'Ещё действия с медиа';

  @override
  String get chatMediaReverseImageSearch => 'Обратный поиск по изображению';

  @override
  String get chatMediaCopyAttachmentId => 'Копировать ID вложения';

  @override
  String get chatMessageRemoveReactions => 'Удалить реакции';

  @override
  String get searchProviderDefaultHint => 'По умолчанию';

  @override
  String get searchProviderPickerWebSearchTitle => 'Выберите поисковую систему';

  @override
  String get searchProviderPickerReverseImageTitle =>
      'Выберите сервис обратного поиска изображений';

  @override
  String get searchProviderPickerTranslationTitle => 'Выберите сервис перевода';

  @override
  String get searchProviderPickerWebSearchLabel => 'Поисковая система';

  @override
  String get searchProviderPickerReverseImageLabel =>
      'Сервис обратного поиска изображений';

  @override
  String get searchProviderPickerTranslationLabel => 'Сервис перевода';

  @override
  String searchProviderPickerWebSearchDescription(
    String productName,
    String settingsPath,
  ) {
    return 'Выберите, где $productName будет искать выделенный текст. Мы запомним ваш выбор. Изменить его или добавить свой сервис можно позже в разделе «$settingsPath».';
  }

  @override
  String searchProviderPickerReverseImageDescription(
    String productName,
    String settingsPath,
  ) {
    return 'Выберите, куда $productName будет отправлять изображения для обратного поиска. Мы запомним ваш выбор. Изменить его или добавить свой сервис можно позже в разделе «$settingsPath».';
  }

  @override
  String searchProviderPickerTranslationDescription(
    String productName,
    String settingsPath,
  ) {
    return 'Выберите, куда $productName будет отправлять выделенный текст для перевода. Мы запомним ваш выбор. Изменить его или добавить свой сервис можно позже в разделе «$settingsPath».';
  }

  @override
  String searchProviderPickerSettingsPath(String settings, String section) {
    return '$settings > $section';
  }

  @override
  String get searchProviderPickerSearchAction => 'Искать';

  @override
  String get chatMessageCopySelection => 'Копировать';

  @override
  String get chatMessageSearchWeb => 'Искать в интернете';

  @override
  String chatMediaCopy(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'image': 'Копировать изображение',
      'gif': 'Копировать GIF',
      'gifv': 'Копировать GIF',
      'video': 'Копировать видео',
      'audio': 'Копировать аудио',
      'file': 'Копировать ссылку',
      'other': 'Копировать медиа',
    });
    return '$_temp0';
  }

  @override
  String chatMediaCopyLink(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'image': 'Копировать ссылку на изображение',
      'gif': 'Копировать ссылку на GIF',
      'gifv': 'Копировать ссылку на GIF',
      'video': 'Копировать ссылку на видео',
      'audio': 'Копировать ссылку на аудио',
      'file': 'Копировать ссылку на файл',
      'other': 'Копировать ссылку',
    });
    return '$_temp0';
  }

  @override
  String chatMediaOpenLink(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'image': 'Открыть ссылку на изображение',
      'gif': 'Открыть ссылку на GIF',
      'gifv': 'Открыть ссылку на GIF',
      'video': 'Открыть ссылку на видео',
      'audio': 'Открыть ссылку на аудио',
      'file': 'Открыть ссылку на файл',
      'other': 'Открыть ссылку',
    });
    return '$_temp0';
  }

  @override
  String chatMediaDownload(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'image': 'Скачать изображение',
      'gif': 'Скачать GIF',
      'gifv': 'Скачать GIF',
      'video': 'Скачать видео',
      'audio': 'Скачать аудио',
      'file': 'Скачать файл',
      'other': 'Скачать медиа',
    });
    return '$_temp0';
  }

  @override
  String chatMessagePressShortcutToReact(String shortcut) {
    return 'Нажмите $shortcut, чтобы поставить реакцию';
  }

  @override
  String get railMenuMarkAllDmsRead => 'Отметить все ЛС прочитанными';

  @override
  String get railMenuShowInlineDmList => 'Показывать список ЛС на панели';

  @override
  String get railMenuCollapseInlineDmList => 'Свернуть список ЛС на панели';

  @override
  String get railMenuShowUnreadDmCountWhenCollapsed =>
      'Показывать число непрочитанных ЛС в свёрнутом виде';

  @override
  String get railMenuShowIncomingFriendRequestCount =>
      'Показывать число входящих запросов в друзья';

  @override
  String get railMenuMarkAllCommunitiesRead =>
      'Отметить все сообщества прочитанными';

  @override
  String get railMenuMuteDms => 'Отключить уведомления для ЛС';

  @override
  String get railMenuUnmuteDms => 'Включить уведомления для ЛС';

  @override
  String get railMenuDmNotificationSettings => 'Настройки уведомлений ЛС';

  @override
  String get railMenuDmPrivacySettings => 'Настройки приватности ЛС';

  @override
  String get railMenuIncomingCallsNobody => 'Входящие звонки: никто';

  @override
  String get railMenuIncomingCallsFriendsOnly =>
      'Входящие звонки: только друзья';

  @override
  String get railMenuIncomingCallsEveryone => 'Входящие звонки: все';

  @override
  String get railMenuGroupChatAddsNobody =>
      'Добавление в групповые чаты: никто';

  @override
  String get railMenuGroupChatAddsFriendsOnly =>
      'Добавление в групповые чаты: только друзья';

  @override
  String get railMenuGroupChatAddsEveryone =>
      'Добавление в групповые чаты: все';

  @override
  String get railMenuHideHelpButton => 'Скрыть кнопку справочного центра';

  @override
  String get channelHeaderShowMembers => 'Показать участников';

  @override
  String get channelHeaderHideMembers => 'Скрыть участников';

  @override
  String get channelHeaderMembersUnavailable =>
      'Список участников недоступен при такой ширине экрана';

  @override
  String chatInlineEditEscapeHint(String action) {
    return 'Нажмите Escape, чтобы $action';
  }

  @override
  String chatInlineEditEnterHint(String action) {
    return 'Нажмите Enter, чтобы $action';
  }

  @override
  String get chatInlineEditCancelAction => 'отменить';

  @override
  String get chatInlineEditSaveAction => 'сохранить';

  @override
  String chatReplyJumpToMessage(String authorName) {
    return 'Перейти к сообщению от $authorName';
  }

  @override
  String get composerPlusMenuOpen => 'Открыть меню';

  @override
  String get composerPlusUploadFile => 'Загрузить файл';

  @override
  String get composerPlusUploadAsFile => 'Отправить сообщение как файл';

  @override
  String get composerPlusSendGift => 'Отправить подарок';

  @override
  String get composerPlusSendVoiceMessage => 'Отправить голосовое сообщение';

  @override
  String get composerPlusCustomize => 'Настроить';

  @override
  String get composerPlusCannotUploadFiles =>
      'Вы не можете загружать файлы в этот канал.';

  @override
  String get composerPendingStickerRemove => 'Убрать стикер';

  @override
  String uploadDropTitle(String destination) {
    return 'Загрузить в $destination';
  }

  @override
  String uploadDropDirectTitle(String destination) {
    return 'Загрузить напрямую в $destination';
  }

  @override
  String get uploadDropDescription =>
      'Вы можете добавить комментарий перед отправкой. Удерживайте Shift для прямой отправки.';

  @override
  String get uploadDropDirectDescription =>
      'Файлы будут отправлены сразу без предпросмотра.';

  @override
  String get uploadDropSlowmodeDescription =>
      'Вы можете добавить комментарий перед отправкой. Прямая отправка отключена во время медленного режима.';

  @override
  String get uploadDropDirectActive => 'Включена прямая отправка';

  @override
  String get uploadDropHoldHint => 'Удерживайте для мгновенной отправки';

  @override
  String get userMenuViewProfile => 'Открыть профиль';

  @override
  String get userMenuMention => 'Упомянуть';

  @override
  String get userMenuMessage => 'Написать сообщение';

  @override
  String get userMenuStartVoiceCall => 'Начать голосовой звонок';

  @override
  String get userMenuAddNote => 'Добавить заметку';

  @override
  String get userMenuChangeFriendNickname => 'Изменить никнейм друга';

  @override
  String get userMenuInviteToCommunity => 'Пригласить в сообщество';

  @override
  String get userMenuAddFriend => 'Добавить в друзья';

  @override
  String get userMenuFriendRequestSent => 'Запрос в друзья отправлен';

  @override
  String get userMenuAcceptFriendRequest => 'Принять запрос в друзья';

  @override
  String get userMenuIgnoreFriendRequest => 'Отклонить запрос в друзья';

  @override
  String get userMenuCancelFriendRequest => 'Отменить запрос в друзья';

  @override
  String get userMenuRemoveFriend => 'Удалить из друзей';

  @override
  String get userMenuReportMessage => 'Пожаловаться на сообщение';

  @override
  String get userMenuReportProfile => 'Пожаловаться на профиль';

  @override
  String get userMenuBlock => 'Заблокировать';

  @override
  String get userMenuUnblock => 'Разблокировать';

  @override
  String get userMenuRemoveFromThread => 'Удалить из ветки';

  @override
  String get userMenuDebugUser => 'Отладка пользователя';

  @override
  String get userMenuDebugMember => 'Отладка участника';

  @override
  String get userMenuCopyUserId => 'Копировать ID пользователя';

  @override
  String get confirmShiftSkipTipLabel => 'Совет:';

  @override
  String confirmShiftSkipTipBody(String key) {
    return 'Удерживайте $key при выборе этого действия, чтобы пропустить подтверждение.';
  }

  @override
  String get confirmShiftKeyLabel => 'Shift';

  @override
  String get roleMenuCopyId => 'Копировать ID роли';

  @override
  String get roleMenuDuplicate => 'Дублировать роль';

  @override
  String roleDuplicateName(String name) {
    return '$name (копия)';
  }

  @override
  String get userProfileEditNoteLabel => 'Редактировать заметку';

  @override
  String get userProfileLimitedNotice =>
      'Этот пользователь ограничил доступ к профилю. Часть сведений скрыта от тех, кто не в списке друзей.';

  @override
  String get userProfileVoiceInVoice => 'В голосовом канале';

  @override
  String get userProfileVoiceStreaming => 'Ведёт трансляцию';

  @override
  String get userProfileVoiceJoin => 'Присоединиться к голосу';

  @override
  String get userProfileVoiceOpen => 'Открыть голосовой канал';

  @override
  String get userProfileVoiceActivityCall => 'Звонок';

  @override
  String userProfileVoiceOtherCalls(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'И ещё $count звонка',
      many: 'И ещё $count звонков',
      few: 'И ещё $count звонка',
      one: 'И ещё 1 звонок',
    );
    return '$_temp0';
  }

  @override
  String get userProfileCopyAvatarUrl => 'Копировать ссылку на аватар';

  @override
  String get userProfileOpenAvatar => 'Открыть аватар в браузере';

  @override
  String get userProfileReverseSearchAvatar => 'Обратный поиск аватара';

  @override
  String get userProfileCopyBannerUrl => 'Копировать ссылку на баннер';

  @override
  String get userProfileOpenBanner => 'Открыть баннер в браузере';

  @override
  String get userProfileReverseSearchBanner => 'Обратный поиск баннера';

  @override
  String get userProfileTabOverview => 'Обзор';

  @override
  String userProfileTabMutualGroups(int count) {
    return 'Общие группы ($count)';
  }

  @override
  String userProfileTabMutualPlaces(int count) {
    return 'Общие места ($count)';
  }

  @override
  String userProfileGroupMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count участника',
      many: '$count участников',
      few: '$count участника',
      one: '1 участник',
    );
    return '$_temp0';
  }

  @override
  String get userProfileVoiceNoPreview => 'Предпросмотр пока недоступен';

  @override
  String get userProfileVoiceWatching => 'Просмотр';

  @override
  String get userProfileVoiceCannotJoin =>
      'Вы не можете присоединиться к этому голосовому каналу';

  @override
  String get userProfileNotePlaceholder => 'Нажмите, чтобы добавить заметку';

  @override
  String get userProfileMutualPlacesTitle => 'Общие места';

  @override
  String get userProfileMutualGroupsTitle => 'Общие группы';

  @override
  String get keybindCheatsheetTitle => 'Сочетания клавиш';

  @override
  String get keybindSectionAccounts => 'Аккаунты';

  @override
  String get keybindActionSwitchVoiceChannel => 'Переключить голосовой канал';

  @override
  String get keybindActionToggleDownloads =>
      'Показать или скрыть панель загрузок';

  @override
  String get keybindActionOpenAccountSwitcher =>
      'Открыть переключатель аккаунтов';

  @override
  String get keybindActionSwitchAccountNext =>
      'Переключиться на следующий аккаунт';

  @override
  String get keybindActionSwitchAccountPrevious =>
      'Переключиться на предыдущий аккаунт';

  @override
  String get keybindActionSwitchAccountRecent =>
      'Вернуться к последнему аккаунту';

  @override
  String get keybindActionJumpOtherAccountMention =>
      'Перейти к последнему упоминанию на другом аккаунте';

  @override
  String get keybindActionSearchOtherAccounts => 'Поиск по другим аккаунтам';

  @override
  String keybindActionSwitchAccountSlot(int slot) {
    return 'Переключиться на аккаунт $slot';
  }

  @override
  String get keybindsNoOtherAccountMentions =>
      'На других ваших аккаунтах нет новых упоминаний.';

  @override
  String get quickSwitcherSectionOtherAccounts => 'Другие аккаунты';

  @override
  String get quickSwitcherSearchingAllUsers => 'Поиск среди всех пользователей';

  @override
  String quickSwitcherSearchingCommunityUsers(String communityName) {
    return 'Поиск пользователей в «$communityName»';
  }

  @override
  String quickSwitcherAccountOnHost(String accountName, String host) {
    return '$accountName на $host';
  }

  @override
  String get quickSwitcherAccountSessionExpired => 'Сессия истекла';

  @override
  String get quickSwitcherSectionPreviousChannels => 'Недавние каналы';

  @override
  String get quickSwitcherSectionUnreadChannels => 'Непрочитанные каналы';

  @override
  String get quickSwitcherSearchingTextChannels => 'Поиск текстовых каналов';

  @override
  String get quickSwitcherSearchingVoiceChannels => 'Поиск голосовых каналов';

  @override
  String get quickSwitcherSearchingCommunities => 'Поиск сообществ';

  @override
  String get quickSwitcherGoToMessage => 'Перейти к сообщению';

  @override
  String get quickSwitcherOpenLink => 'Открыть ссылку';

  @override
  String get quickSwitcherSearchingPeople => 'Поиск людей...';

  @override
  String quickSwitcherSuggestionForQuery(
    String query,
    String label,
    int position,
    int count,
  ) {
    return 'Подсказка автодополнения для «$query»: $label, $position из $count';
  }

  @override
  String quickSwitcherSuggestion(String label, int position, int count) {
    return 'Подсказка автодополнения: $label, $position из $count';
  }

  @override
  String quickSwitcherResultPosition(int position, int count) {
    return '$position из $count';
  }

  @override
  String get quickSwitcherRecentChannelsEmpty =>
      'Здесь появятся ваши недавние каналы';

  @override
  String get quickSwitcherNoOtherAccounts => 'Другие аккаунты не добавлены';

  @override
  String get keybindsMoreOptions => 'Ещё параметры сочетания';

  @override
  String get keybindsCustomOptions => 'Параметры пользовательского сочетания';

  @override
  String get keybindsSetCustom => 'Назначить своё сочетание';

  @override
  String keybindsSetCustomFor(String label) {
    return 'Назначить своё сочетание для «$label»';
  }

  @override
  String get keybindsDisableBuiltin => 'Отключить встроенное сочетание';

  @override
  String get keybindsReEnableBuiltin => 'Снова включить встроенное сочетание';

  @override
  String get keybindsResetToBuiltin => 'Сбросить на встроенное';

  @override
  String keybindsResetActionToBuiltin(String label) {
    return 'Сбросить «$label» на встроенное';
  }

  @override
  String get keybindsAddAnotherCustom =>
      'Добавить ещё одно пользовательское сочетание';

  @override
  String get keybindsGlobalKeybind => 'Глобальное сочетание клавиш';

  @override
  String get keybindsDeleteKeybind => 'Удалить сочетание';

  @override
  String get keybindsResetToDefaults => 'Сбросить по умолчанию';

  @override
  String get keybindsResetAllTitle => 'Сбросить все сочетания клавиш?';

  @override
  String get keybindsResetAllDescription =>
      'Все пользовательские сочетания будут удалены, а встроенные снова включены. Это действие нельзя отменить.';

  @override
  String keybindsConflictsWith(String label) {
    return 'Конфликт с «$label»';
  }

  @override
  String get keybindsUnassignedAction => '(не назначено)';

  @override
  String get keybindsNoCustomYet => 'Пользовательских сочетаний пока нет.';

  @override
  String get keybindsNoCustomMatch =>
      'Подходящих пользовательских сочетаний не найдено.';

  @override
  String get keybindsNoDefaultsMatch => 'Подходящих сочетаний не найдено.';

  @override
  String get keybindsChipOverridden => 'Переопределено';

  @override
  String get keybindsChipDisabled => 'Отключено';

  @override
  String get keybindsChipUnassigned => 'Не назначено';

  @override
  String get keybindsPausedWhileRecording =>
      'Во время записи сочетания клавиш приостановлены.';

  @override
  String get keybindRecorderClear => 'Очистить сочетание';

  @override
  String get keybindsChooseActionHint => 'Выберите действие.';

  @override
  String get accountSwitcherSlotHint =>
      'Нажмите клавиши от 1 до 9 для быстрого переключения.';

  @override
  String get accountSwitcherOpenHint => 'Открыть в любой момент:';

  @override
  String get accountSwitcherManageHint =>
      'Выберите аккаунт для управления или перетащите, чтобы изменить порядок.';

  @override
  String get accountSwitcherDone => 'Готово';

  @override
  String get accountSwitcherCurrentAccount => 'Текущий аккаунт';

  @override
  String accountSwitcherSlotPosition(int slot) {
    return 'Нажмите $slot';
  }

  @override
  String get accountSwitcherMoveLeft => 'Переместить влево';

  @override
  String get accountSwitcherMoveRight => 'Переместить вправо';

  @override
  String accountSwitcherMoved(String displayName, int position, int count) {
    return 'Аккаунт $displayName перемещён на позицию $position из $count';
  }

  @override
  String get accountSwitcherSearch => 'Поиск аккаунтов';

  @override
  String accountSwitcherNoMatches(String query) {
    return 'Не найдено аккаунтов по запросу «$query».';
  }

  @override
  String userAreaPushToTalkOn(String pushToTalkHint) {
    return 'Активация по нажатию включена. Удерживайте $pushToTalkHint, чтобы говорить.';
  }

  @override
  String get userAreaPushToTalkOnNoKey =>
      'Активация по нажатию включена. Удерживайте назначенную клавишу, чтобы говорить.';

  @override
  String get voiceMutedByModerators => 'Микрофон отключён модераторами';

  @override
  String get voiceDeafenedByModerators => 'Звук отключён модераторами';

  @override
  String get voiceNoSpeakPermission => 'Вы не можете говорить в этом канале';

  @override
  String get voiceMenuInputProfile => 'Профиль микрофона';

  @override
  String get voiceMenuInputLevel => 'Уровень микрофона';

  @override
  String get voiceMenuVideoSettings => 'Настройки видео';

  @override
  String get voiceMenuPreviewCamera => 'Предпросмотр камеры';

  @override
  String get voiceMenuShowMyScreenShare => 'Показывать мою демонстрацию экрана';

  @override
  String get voiceMenuVoiceRegionFailed =>
      'Не удалось изменить голосовой регион.';

  @override
  String get voiceMenuMoveTo => 'Переместить в…';

  @override
  String get voiceMenuSwitchTo => 'Перейти в…';

  @override
  String get voiceMenuMuteEntranceSound => 'Отключить звук входа';

  @override
  String get voiceMenuEntranceSoundVolume => 'Громкость звука входа';

  @override
  String get voiceMenuDisableVideoLocally => 'Отключить видео локально';

  @override
  String get voiceMenuShowNonVideoParticipants =>
      'Показывать участников без видео';

  @override
  String voiceMenuDevices(int count) {
    return 'Устройства ($count)';
  }

  @override
  String get voiceMenuThisDevice => 'Это устройство';

  @override
  String get voiceMenuDesktopDevice => 'Компьютер';

  @override
  String get voiceMenuMobileDevice => 'Мобильное устройство';

  @override
  String get voiceMenuMuteDevice => 'Отключить микрофон устройства';

  @override
  String get voiceMenuDeafenDevice => 'Отключить звук устройства';

  @override
  String get voiceMenuTurnOffDeviceCamera => 'Выключить камеру устройства';

  @override
  String get voiceMenuTurnOffDeviceStream => 'Остановить трансляцию устройства';

  @override
  String get voiceMenuDisconnectDevice => 'Отключить устройство';

  @override
  String get voiceMenuCopyDeviceId => 'Копировать ID устройства';

  @override
  String voiceMenuExpandDevices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Развернуть ещё $count устройства',
      many: 'Развернуть ещё $count устройств',
      few: 'Развернуть ещё $count устройства',
      one: 'Развернуть ещё 1 устройство',
    );
    return '$_temp0';
  }

  @override
  String get voiceMenuCollapseDevices => 'Свернуть устройства';

  @override
  String get voiceStreamDoubleClickTip =>
      'Дважды щёлкните участника, чтобы смотреть его трансляцию.';

  @override
  String get voicePipResize => 'Изменить размер «Картинки в картинке»';

  @override
  String get voicePipDisableScreenSharePopouts =>
      'Отключить всплывающие окна демонстрации экрана';

  @override
  String get voicePipDisableScreenSharePopoutsTitle =>
      'Отключить всплывающие окна демонстрации экрана?';

  @override
  String voicePipDisableScreenSharePopoutsDescription(String settingsPath) {
    return 'Всплывающие окна «Картинки в картинке» для демонстрации экрана больше не будут открываться автоматически. Их можно включить обратно в разделе «$settingsPath».';
  }

  @override
  String get voicePipDisableScreenSharePopoutsConfirm => 'Отключить окна';

  @override
  String get voiceScreenShareShareAudio => 'Передавать звук';

  @override
  String get voiceScreenSharePreviewsEnabled =>
      'Предпросмотр демонстрации экрана включён.';

  @override
  String get voiceScreenSharePreviewsDisabled =>
      'Предпросмотр демонстрации экрана отключён.';

  @override
  String get voiceScreenSharePreviewsDisable => 'Отключить';

  @override
  String get voiceScreenSharePreviewsEnable => 'Включить';

  @override
  String get voiceScreenSharePreviewsLearnMore =>
      'Подробнее о предпросмотре демонстрации экрана';

  @override
  String get voiceScreenSharePreviewsTitle =>
      'Предпросмотр демонстрации экрана';

  @override
  String get voiceScreenSharePreviewsToggleDescription =>
      'Загружать кадры предпросмотра для демонстрации экрана.';

  @override
  String voiceScreenSharePreviewsInfoGuild(String productName) {
    return 'Когда предпросмотр включён, $productName периодически загружает JPEG-кадры вашей демонстрации экрана, чтобы участники с правом подключения к этому голосовому каналу видели миниатюру до начала просмотра.';
  }

  @override
  String voiceScreenSharePreviewsInfoGroupDm(String productName) {
    return 'Когда предпросмотр включён, $productName периодически загружает JPEG-кадры вашей демонстрации экрана, чтобы другие участники этой группы видели миниатюру до начала просмотра.';
  }

  @override
  String voiceScreenSharePreviewsInfoDm(String productName) {
    return 'Когда предпросмотр включён, $productName периодически загружает JPEG-кадры вашей демонстрации экрана, чтобы собеседник в этих ЛС видел миниатюру до начала просмотра.';
  }

  @override
  String voiceScreenSharePreviewsPrivacyGuild(String productName) {
    return 'Изображения предпросмотра временно хранятся на серверах $productName для доставки и не защищены сквозным шифрованием. Участникам всё ещё нужно право на подключение, но им не обязательно смотреть вашу трансляцию.';
  }

  @override
  String voiceScreenSharePreviewsPrivacyGroupDm(String productName) {
    return 'Изображения предпросмотра временно хранятся на серверах $productName для доставки и не защищены сквозным шифрованием. Участникам этой группы не обязательно смотреть вашу трансляцию, чтобы увидеть миниатюру.';
  }

  @override
  String voiceScreenSharePreviewsPrivacyDm(String productName) {
    return 'Изображения предпросмотра временно хранятся на серверах $productName для доставки и не защищены сквозным шифрованием. Отключите предпросмотр, если не хотите, чтобы кадры экрана загружались для миниатюр.';
  }

  @override
  String get voiceScreenSharePreviewsDisableBody =>
      'Отключение предпросмотра прекращает загрузку новых кадров. Уже загруженные миниатюры могут оставаться видимыми до завершения трансляции или обновления предпросмотра.';

  @override
  String get stageAudienceHeading => 'Слушатели';

  @override
  String get stageNotStarted => 'Трибуна ещё не началась';

  @override
  String get stageEnded => 'Трибуна завершилась';

  @override
  String get stageJoin => 'Присоединиться';

  @override
  String get stageStart => 'Начать эфир';

  @override
  String get stageEnd => 'Завершить трибуну';

  @override
  String get stageEndConfirmTitle => 'Завершить трибуну?';

  @override
  String get stageEndConfirmBody => 'Все участники трибуны будут отключены.';

  @override
  String get stageEditTopic => 'Изменить тему';

  @override
  String get stageTopicLabel => 'Тема';

  @override
  String get stageTopicPlaceholder =>
      'Задайте мне любой вопрос о следующем обновлении';

  @override
  String get stageTopicRequired => 'Тема не может быть пустой.';

  @override
  String stageTopicTooLong(int max) {
    return 'Тема не должна превышать $max символов.';
  }

  @override
  String get stageNotifyEveryone => 'Упомянуть всех в этом сообществе';

  @override
  String get stageNotifyEveryoneDescription =>
      'Они получат уведомление, когда вы начнёте эфир.';

  @override
  String get stageSaveTopic => 'Сохранить';

  @override
  String get stageRequestToSpeak => 'Поднять руку';

  @override
  String get stageCancelRequest => 'Опустить руку';

  @override
  String get stageMoveToAudience => 'Перевести в слушатели';

  @override
  String get stageInviteToSpeak => 'Пригласить на трибуну';

  @override
  String get stageCancelInvite => 'Отменить приглашение';

  @override
  String get stageDismissRequest => 'Отклонить';

  @override
  String get stageInvitedStatus => 'Приглашён(а) выступить';

  @override
  String get stageSpeakersFull => 'На трибуне нет свободных мест.';

  @override
  String get stageRequestQueueFull =>
      'Слишком много участников просят слово прямо сейчас.';

  @override
  String get stageNotLive => 'Эта трибуна сейчас не в эфире.';

  @override
  String get stageUnavailable => 'Трибуны сейчас недоступны в этом сообществе.';

  @override
  String get stageNotInStage => 'Этот участник больше не на трибуне.';

  @override
  String get stageRequestClock =>
      'Часы на вашем устройстве слишком сильно спешат. Проверьте дату и время, затем поднимите руку снова.';

  @override
  String get stageJoinFull =>
      'Эта трибуна сейчас заполнена. Попробуйте немного позже.';

  @override
  String get stageJoinClientUnsupported =>
      'К этой трибуне пока нельзя подключиться через текущее соединение. Перезапустите OpenPak и попробуйте снова.';

  @override
  String get channelTypeStage => 'Трибуна';

  @override
  String get stageChannelLabel => 'Канал-трибуна';

  @override
  String get createChannelTypeStageDescription =>
      'Проводите выступления и мероприятия для большой аудитории';

  @override
  String get channelA11yStageKind => 'канал-трибуна';

  @override
  String get channelA11yStageLive => 'в эфире';

  @override
  String duplicateChannelStageHelper(String channel) {
    return 'Новый канал-трибуна унаследует права, лимит участников и битрейт из $channel.';
  }

  @override
  String systemStageStartedWithTopic(String username, String topic) {
    return '$username запустил(а) трибуну «$topic».';
  }

  @override
  String systemStageStarted(String username) {
    return '$username запустил(а) трибуну.';
  }

  @override
  String systemStageEnded(String username) {
    return '$username завершил(а) трибуну.';
  }

  @override
  String systemStageEndedWithTopic(String username, String topic) {
    return '$username завершил(а) трибуну «$topic».';
  }

  @override
  String get systemStageEndedAutomatically => 'Трибуна завершилась.';

  @override
  String systemStageEndedAutomaticallyWithTopic(String topic) {
    return 'Трибуна «$topic» завершилась.';
  }

  @override
  String systemStageSpeaker(String username) {
    return '$username теперь на трибуне.';
  }

  @override
  String systemStageRaiseHand(String username) {
    return '$username поднял(а) руку.';
  }

  @override
  String systemStageTopic(String username, String topic) {
    return '$username изменил(а) тему трибуны на «$topic».';
  }

  @override
  String get permissionRequestToSpeak => 'Просить слово';

  @override
  String get permissionRequestToSpeakDescription =>
      'Позволяет просить слово в каналах-трибунах. Модераторы трибуны решают, кто станет выступающим.';

  @override
  String get permissionRequestToSpeakChannelDescription =>
      'Позволяет просить слово на этой трибуне. Модераторы трибуны решают, кто станет выступающим.';

  @override
  String get permissionModerateStage => 'Модерировать трибуну';

  @override
  String get permissionModerateStageDescription =>
      'Позволяет приглашать выступающих, переводить их обратно в слушатели, менять тему, а также начинать и завершать эфир в каналах-трибунах. Не даёт права редактировать или удалять каналы.';

  @override
  String get permissionModerateStageChannelDescription =>
      'Позволяет приглашать выступающих, переводить их обратно в слушатели, менять тему, а также начинать и завершать эту трибуну. Не даёт права редактировать или удалять канал.';

  @override
  String get permissionCategoryStage => 'Трибуна';

  @override
  String get auditLogActionStageInstanceCreate => 'Трибуна запущена';

  @override
  String get auditLogActionStageInstanceUpdate => 'Трибуна обновлена';

  @override
  String get auditLogActionStageInstanceDelete => 'Трибуна завершена';

  @override
  String auditLogSummaryStageInstanceCreate(String actor, String channel) {
    return '$actor запустил(а) трибуну в $channel.';
  }

  @override
  String auditLogSummaryStageInstanceUpdate(String actor, String channel) {
    return '$actor обновил(а) трибуну в $channel.';
  }

  @override
  String auditLogSummaryStageInstanceDelete(String actor, String channel) {
    return '$actor завершил(а) трибуну в $channel.';
  }

  @override
  String get stageJoinAsSpeaker => 'Войти как выступающий';

  @override
  String get stageJoinAsAudience => 'Войти как слушатель';

  @override
  String stageAudienceCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Слушают $countString',
      many: 'Слушают $countString',
      few: 'Слушают $countString',
      one: 'Слушает $countString',
      zero: 'Пока никто не слушает',
    );
    return '$_temp0';
  }

  @override
  String stageSpeakingCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString на трибуне',
      many: '$countString на трибуне',
      few: '$countString на трибуне',
      one: '$countString на трибуне',
    );
    return '$_temp0';
  }

  @override
  String get stageSpeakersHeading => 'На трибуне';

  @override
  String get stageNobodySpeaking => 'На трибуне никого нет.';

  @override
  String get stageNobodyListening => 'Пока никто не слушает';

  @override
  String get stageWaitingToStart => 'Ожидание начала трибуны.';

  @override
  String get stageEndedEmpty => 'Эта трибуна завершилась.';

  @override
  String stageOneSpeaking(String name) {
    return 'Говорит $name';
  }

  @override
  String stageTwoSpeaking(String first, String second) {
    return 'Говорят $first и $second';
  }

  @override
  String stageManySpeaking(String first, String second, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ещё $countString',
      many: 'ещё $countString',
      few: 'ещё $countString',
      one: 'ещё $countString',
    );
    return 'Говорят $first, $second и $_temp0';
  }

  @override
  String get stageSpeakOnStage => 'Выйти на трибуну';

  @override
  String get stageAcceptInvite => 'Выйти на трибуну';

  @override
  String get stageDeclineInvite => 'Остаться слушателем';

  @override
  String get stageMute => 'Отключить звук трибуны';

  @override
  String get stageUnmute => 'Включить звук трибуны';

  @override
  String get stageMoreOptions => 'Ещё параметры трибуны';

  @override
  String get stageRoleListening => 'Слушатель';

  @override
  String get stageRoleHandRaised => 'Рука поднята';

  @override
  String get stageRoleSpeaker => 'Выступающий';

  @override
  String get stageRequestsToSpeak => 'Поднятые руки';

  @override
  String get stageNoRequests => 'Запросов пока нет';

  @override
  String get stageNoRequestsDescription =>
      'Когда слушатель поднимет руку, он появится здесь.';

  @override
  String get stageAllowRequests => 'Разрешить всем поднимать руку';

  @override
  String get stageShowRequests => 'Показать запросы';

  @override
  String get stageHideRequests => 'Скрыть запросы';

  @override
  String get stageInviteSent => 'Приглашение отправлено';

  @override
  String get stageRaiseHandDisabled => 'Поднятие руки отключено';

  @override
  String get stageLeaveTheStage => 'Покинуть трибуну';

  @override
  String get stageEndForEveryone => 'Завершить трибуну для всех';

  @override
  String get stageEndConfirmStayBody =>
      'Все выступающие вернутся в слушатели, и никто не будет отключён.';

  @override
  String get stageEndTooTitle => 'Завершить также и трибуну?';

  @override
  String get stageEndTooBody => 'Вы последний модератор на трибуне.';

  @override
  String get stageJustDisconnect => 'Нет, просто отключиться';

  @override
  String get stageDisconnectAndEnd => 'Отключиться и завершить';

  @override
  String get stageInvitedNotice => 'Модератор приглашает вас на трибуну';

  @override
  String stageAudienceInvitedLabel(String name) {
    return '$name, приглашён(а) на трибуну';
  }

  @override
  String stageAudienceHandLabel(String name) {
    return '$name, поднята рука';
  }

  @override
  String get stageModeratorsOnlyLine => 'Это видят только модераторы трибуны.';

  @override
  String get stageDismissMessage => 'Скрыть сообщение';

  @override
  String stageCollapseSection(String section) {
    return 'Свернуть раздел «$section»';
  }

  @override
  String stageExpandSection(String section) {
    return 'Развернуть раздел «$section»';
  }

  @override
  String stageInvitedNotification(String channel, String topic) {
    return 'Модератор приглашает вас на трибуну в $channel, чтобы обсудить тему «$topic».';
  }

  @override
  String stageInvitedNotificationNoTopic(String channel) {
    return 'Модератор приглашает вас на трибуну в $channel.';
  }

  @override
  String get stageMovedToAudienceToast =>
      'Модератор перевёл вас обратно в слушатели.';

  @override
  String get stageStartDescription =>
      'Как только начнётся эфир, все смогут слушать.';

  @override
  String get stageJoinWithoutStarting => 'Сначала проверить микрофон';

  @override
  String get stageJoinWithoutStartingDescription => 'Войти без запуска эфира.';

  @override
  String get stageJoinAndWait => 'Вы можете присоединиться сейчас и подождать.';

  @override
  String get stageChat => 'Чат';

  @override
  String get stageFullScreen => 'На весь экран';

  @override
  String get stageExitFullScreen => 'Выйти из полноэкранного режима';

  @override
  String stageSpeakerTileLabel(String name) {
    return '$name, на трибуне';
  }

  @override
  String stageSpeakerTileMutedLabel(String name) {
    return '$name, на трибуне, микрофон выключен';
  }

  @override
  String get stageModerator => 'Модератор трибуны';

  @override
  String get stageLiveNow => 'Трибуна в эфире';

  @override
  String get stageListenIn => 'Послушать';

  @override
  String get stageLiveCardDismiss => 'Скрыть эту трибуну';

  @override
  String stageSpeakerAndOthers(String name, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ещё $countString',
      many: 'ещё $countString',
      few: 'ещё $countString',
      one: 'ещё $countString',
    );
    return '$name и $_temp0';
  }

  @override
  String stageCurrentlySpeaking(String name) {
    return '$name на трибуне.';
  }

  @override
  String stagePeopleSpeaking(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'На трибуне $countString человека.',
      many: 'На трибуне $countString человек.',
      few: 'На трибуне $countString человека.',
      one: 'На трибуне $countString человек.',
    );
    return '$_temp0';
  }

  @override
  String get stageInvite => 'Пригласить';

  @override
  String get stageInAStage => 'На трибуне';

  @override
  String get stageOpen => 'Открыть трибуну';

  @override
  String get stageCantJoin => 'Вы не можете присоединиться к этой трибуне';

  @override
  String get stageJoinConfirmBody =>
      'Присоединиться к этой трибуне как слушатель?';

  @override
  String stageOtherDevicesPrompt(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Вы уже на этой трибуне на $countString других устройствах. Что вы хотите сделать?',
      many:
          'Вы уже на этой трибуне на $countString других устройствах. Что вы хотите сделать?',
      few:
          'Вы уже на этой трибуне на $countString других устройствах. Что вы хотите сделать?',
      one:
          'Вы уже на этой трибуне на $countString другом устройстве. Что вы хотите сделать?',
    );
    return '$_temp0';
  }

  @override
  String stageOtherDevicesLimitPrompt(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other:
          'Вы уже используете все $limit доступных подключения для этой трибуны. Переключитесь на это устройство или отмените.',
      many:
          'Вы уже используете все $limit доступных подключений для этой трибуны. Переключитесь на это устройство или отмените.',
      few:
          'Вы уже используете все $limit доступных подключения для этой трибуны. Переключитесь на это устройство или отмените.',
      one:
          'Вы уже на этой трибуне на другом устройстве. Переключитесь на это устройство или отмените.',
    );
    return '$_temp0';
  }

  @override
  String get a11yRecording => 'идёт запись';

  @override
  String a11yMoreOptionsFor(String name) {
    return 'Ещё параметры для «$name»';
  }

  @override
  String get a11yMoreOptions => 'Ещё параметры';

  @override
  String get a11yOpensMenu => 'Открывает меню';

  @override
  String get channelA11yTextKind => 'текстовый канал';

  @override
  String get channelA11yVoiceKind => 'голосовой канал';

  @override
  String get channelA11yAnnouncementKind => 'канал объявлений';

  @override
  String get channelA11yForumKind => 'форум';

  @override
  String get channelA11yMediaKind => 'медиаканал';

  @override
  String get channelA11yLinkKind => 'ссылка';

  @override
  String get channelA11yThreadKind => 'ветка';

  @override
  String get channelA11yPrivateThreadKind => 'приватная ветка';

  @override
  String get channelA11yAgeRestricted => '18+';

  @override
  String get channelA11yPrivate => 'приватный';

  @override
  String get channelA11yCannotConnect => 'нет доступа к подключению';

  @override
  String get channelA11yEncrypted => 'сквозное шифрование';

  @override
  String get channelA11yTyping => 'кто-то печатает';

  @override
  String get channelA11yConnected => 'вы подключены';

  @override
  String channelA11yVoiceCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString человека в голосовом канале',
      many: '$countString человек в голосовом канале',
      few: '$countString человека в голосовом канале',
      one: '1 человек в голосовом канале',
    );
    return '$_temp0';
  }

  @override
  String channelA11yVoiceCountWithLimit(int count, int limit) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat limitNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String limitString = limitNumberFormat.format(limit);

    return '$countString из $limitString человек в голосовом канале';
  }

  @override
  String get a11yPopup => 'Всплывающее окно';

  @override
  String navA11yStageCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString человека на трибуне',
      many: '$countString человек на трибуне',
      few: '$countString человека на трибуне',
      one: '1 человек на трибуне',
    );
    return '$_temp0';
  }

  @override
  String get navA11yCameraOn => 'камера включена';

  @override
  String get messageA11yEdited => 'изменено';

  @override
  String get messageA11yPinned => 'закреплено';

  @override
  String get messageA11ySilent => 'без звука';

  @override
  String messageA11yReactions(String list) {
    return 'реакции: $list';
  }

  @override
  String messageA11yReactionItem(String emoji, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$emoji $countString';
  }

  @override
  String messageA11yOpenLink(String target) {
    return 'Открыть ссылку: $target';
  }

  @override
  String messageA11yViewProfile(String name) {
    return 'Открыть профиль $name';
  }

  @override
  String messageA11yNewMessagesLoaded(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Загружено ещё $countString сообщения',
      many: 'Загружено ещё $countString сообщений',
      few: 'Загружено ещё $countString сообщения',
      one: 'Загружено ещё 1 сообщение',
    );
    return '$_temp0';
  }

  @override
  String messageA11yDateDivider(String date) {
    return 'Сообщения за $date';
  }

  @override
  String get settingsA11yColorHue => 'Оттенок';

  @override
  String settingsA11yColorHueValue(int degrees) {
    final intl.NumberFormat degreesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String degreesString = degreesNumberFormat.format(degrees);

    return '$degreesString градусов';
  }

  @override
  String get settingsA11yColorArea => 'Насыщенность и яркость';

  @override
  String settingsA11yColorAreaValue(int saturation, int brightness) {
    final intl.NumberFormat saturationNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String saturationString = saturationNumberFormat.format(saturation);
    final intl.NumberFormat brightnessNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String brightnessString = brightnessNumberFormat.format(brightness);

    return 'Насыщенность $saturationString%, яркость $brightnessString%';
  }

  @override
  String get settingsA11yColorBrighter => 'Увеличить яркость';

  @override
  String get settingsA11yColorDarker => 'Уменьшить яркость';

  @override
  String get pickerA11ySkinToneDefault => 'Оттенок кожи по умолчанию';

  @override
  String get pickerA11ySkinToneLight => 'Светлый оттенок кожи';

  @override
  String get pickerA11ySkinToneMediumLight => 'Светло-средний оттенок кожи';

  @override
  String get pickerA11ySkinToneMedium => 'Средний оттенок кожи';

  @override
  String get pickerA11ySkinToneMediumDark => 'Тёмно-средний оттенок кожи';

  @override
  String get pickerA11ySkinToneDark => 'Тёмный оттенок кожи';

  @override
  String get pickerA11ySkinTone => 'Оттенок кожи';

  @override
  String get pickerA11yEmojiPicker => 'Выбор эмодзи';

  @override
  String pickerA11yReactWith(String emoji) {
    return 'Поставить реакцию $emoji';
  }

  @override
  String pickerA11yRemoveStickerNamed(String name) {
    return 'Убрать стикер «$name»';
  }

  @override
  String get pickerA11yExpand => 'Развернуть';

  @override
  String get pickerA11yCollapse => 'Свернуть';

  @override
  String pickerA11yFavoritedItem(String name) {
    return '$name, в избранном';
  }

  @override
  String pickerA11ySavedMediaItem(String name, String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'image': '$name, изображение',
      'gif': '$name, GIF',
      'video': '$name, видео',
      'audio': '$name, аудио',
      'other': '$name',
    });
    return '$_temp0';
  }

  @override
  String pickerA11yGalleryPhoto(int position, int total) {
    final intl.NumberFormat positionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String positionString = positionNumberFormat.format(position);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Фото, $positionString из $totalString';
  }

  @override
  String pickerA11yGalleryVideo(int position, int total) {
    final intl.NumberFormat positionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String positionString = positionNumberFormat.format(position);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Видео, $positionString из $totalString';
  }

  @override
  String pickerA11yGalleryVideoDuration(
    String duration,
    int position,
    int total,
  ) {
    final intl.NumberFormat positionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String positionString = positionNumberFormat.format(position);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Видео, $duration, $positionString из $totalString';
  }

  @override
  String get navA11yCommunityOptionsHint => 'Открывает параметры сообщества';

  @override
  String composerA11yUploading(String filename) {
    return 'Загрузка $filename';
  }

  @override
  String composerA11yUploadComplete(String filename) {
    return 'Файл $filename загружен';
  }

  @override
  String composerA11yUploadFailed(String filename) {
    return 'Ошибка загрузки: $filename';
  }

  @override
  String composerA11yReplyingTo(String name) {
    return 'Ответ пользователю $name';
  }

  @override
  String get composerA11yEditingMessage => 'Редактирование сообщения';

  @override
  String composerA11ySuggestionCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString подсказки',
      many: '$countString подсказок',
      few: '$countString подсказки',
      one: '1 подсказка',
      zero: 'Нет подсказок',
    );
    return '$_temp0';
  }

  @override
  String get composerA11yRecordVoiceMessage => 'Записать голосовое сообщение';

  @override
  String get composerA11yRecordVoiceMessageHint =>
      'Начинает запись без удержания кнопки';

  @override
  String get voiceA11yAnnounceConnecting => 'Подключение к голосовому каналу';

  @override
  String get voiceA11yAnnouncePoorConnection => 'Плохое соединение';

  @override
  String get voiceA11yAnnounceConnectionRecovered => 'Соединение улучшилось';

  @override
  String voiceA11yAnnounceCameraOn(String name) {
    return '$name включил(а) камеру';
  }

  @override
  String voiceA11yAnnounceCameraOff(String name) {
    return '$name выключил(а) камеру';
  }

  @override
  String voiceA11yAnnounceScreenShareStarted(String name) {
    return '$name начал(а) демонстрацию экрана';
  }

  @override
  String voiceA11yAnnounceScreenShareStopped(String name) {
    return '$name завершил(а) демонстрацию экрана';
  }

  @override
  String get voiceA11yAnnounceDeafened => 'Звук отключён';

  @override
  String get voiceA11yAnnounceUndeafened => 'Звук включён';

  @override
  String get stageA11yNowSpeaker => 'Теперь вы выступающий';

  @override
  String get stageA11yNowAudience => 'Теперь вы среди слушателей';

  @override
  String get stageA11yHandLowered => 'Рука опущена';

  @override
  String get stageA11yRequestDeclined => 'Ваш запрос на выступление отклонён';

  @override
  String get stageA11yInviteDeclined => 'Приглашение отклонено';

  @override
  String get stageA11yInviteWithdrawn =>
      'Ваше приглашение на выступление отозвано';

  @override
  String stageA11yLive(String topic) {
    return 'Трибуна в эфире: $topic';
  }

  @override
  String stageA11yTopicChanged(String topic) {
    return 'Тема трибуны изменена на «$topic»';
  }

  @override
  String stageA11yRaisedHand(String name) {
    return '$name поднял(а) руку';
  }

  @override
  String stageA11yRaisedHands(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString человека подняли руку',
      many: '$countString человек подняли руку',
      few: '$countString человека подняли руку',
      one: '$countString человек поднял руку',
    );
    return '$_temp0';
  }

  @override
  String stageA11yInviteSentTo(String name) {
    return 'Приглашение отправлено пользователю $name';
  }

  @override
  String stageA11yMovedToAudienceName(String name) {
    return '$name переведён(а) в слушатели';
  }

  @override
  String stageA11yInviteToSpeak(String name) {
    return 'Пригласить $name выступить';
  }

  @override
  String stageA11yMoveToAudience(String name) {
    return 'Перевести $name в слушатели';
  }

  @override
  String stageA11yCancelInvite(String name) {
    return 'Отменить приглашение для $name';
  }

  @override
  String stageA11yDismissRequest(String name) {
    return 'Отклонить запрос от $name';
  }

  @override
  String get stageA11yYou => 'вы';

  @override
  String stageA11yHeadingCount(String label, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$label, $countString';
  }

  @override
  String stageA11yTitleLive(String title) {
    return '$title, в эфире';
  }

  @override
  String stageA11yLiveStageHeading(String name) {
    return '$name, трибуна в эфире';
  }

  @override
  String get stageA11yLoadingListeners => 'Загрузка слушателей';

  @override
  String get stageA11yDismissInvite => 'Скрыть приглашение';

  @override
  String stageA11yLiveCard(String topic, String channel) {
    return 'Трибуна в эфире, $topic, $channel';
  }

  @override
  String get stageA11yNowLive => 'Трибуна в эфире';

  @override
  String settingsA11yPermissionStateButton(String permission, String state) {
    return '$permission, $state';
  }

  @override
  String get settingsA11yMoveUp => 'Переместить вверх';

  @override
  String get settingsA11yMoveDown => 'Переместить вниз';

  @override
  String get messageA11yReadSpoilers => 'Прочитать спойлеры';

  @override
  String navA11yPendingFriendRequests(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ожидающих запроса в друзья',
      many: '$countString ожидающих запросов в друзья',
      few: '$countString ожидающих запроса в друзья',
      one: '1 ожидающий запрос в друзья',
    );
    return '$_temp0';
  }

  @override
  String get navA11yPinned => 'закреплено';

  @override
  String get navA11yBotTag => 'бот';

  @override
  String get navA11yKindUser => 'пользователь';

  @override
  String get navA11yKindGroupDm => 'групповой чат';

  @override
  String get navA11yKindCommunity => 'сообщество';

  @override
  String get navA11yKindAccount => 'аккаунт';

  @override
  String navA11yQuickSwitcherResultCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString результата',
      many: '$countString результатов',
      few: '$countString результата',
      one: '1 результат',
    );
    return '$_temp0';
  }

  @override
  String get settingsA11yLocked => 'Заблокировано';

  @override
  String get settingsA11yShowPresets => 'Показать пресеты';

  @override
  String get settingsA11yLevelSilent => 'Тишина';

  @override
  String get settingsA11yLevelLow => 'Низкий';

  @override
  String get settingsA11yLevelMedium => 'Средний';

  @override
  String get settingsA11yLevelHigh => 'Высокий';

  @override
  String get voiceA11yConnectionGood => 'хорошее';

  @override
  String get voiceA11yConnectionFair => 'среднее';

  @override
  String get voiceA11yConnectionPoor => 'плохое';

  @override
  String voiceA11yConnectionQuality(String quality, int latency) {
    final intl.NumberFormat latencyNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String latencyString = latencyNumberFormat.format(latency);

    return 'Соединение: $quality, $latencyString мс';
  }

  @override
  String voiceA11yPageOf(int page, int count) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Страница $pageString из $countString';
  }

  @override
  String get voiceA11yStageMediaBlocked => 'Сейчас недоступно на этой трибуне';

  @override
  String get voiceControlVideoNoPermission =>
      'Вы не можете включить камеру в этом канале';

  @override
  String get voiceControlScreenShareNoPermission =>
      'Вы не можете делиться экраном в этом канале';

  @override
  String settingsA11yKeybindRecordFor(String action) {
    return 'Записать сочетание для «$action»';
  }

  @override
  String settingsA11yKeybindClearFor(String action) {
    return 'Очистить сочетание для «$action»';
  }

  @override
  String get settingsA11yKeybindEnabled => 'Сочетание включено';

  @override
  String settingsA11yKeybindEnabledFor(String action) {
    return 'Сочетание «$action» включено';
  }

  @override
  String get settingsA11yExpressionName => 'Название';

  @override
  String settingsA11yRename(String name) {
    return 'Переименовать «$name»';
  }

  @override
  String get voiceA11yPipMoveTopLeft => 'Переместить в верхний левый угол';

  @override
  String get voiceA11yPipMoveTopRight => 'Переместить в верхний правый угол';

  @override
  String get voiceA11yPipMoveBottomLeft => 'Переместить в нижний левый угол';

  @override
  String get voiceA11yPipMoveBottomRight => 'Переместить в нижний правый угол';

  @override
  String voiceA11yScreenOf(String name) {
    return 'Экран пользователя $name';
  }

  @override
  String settingsA11yPercent(int value) {
    final intl.NumberFormat valueNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String valueString = valueNumberFormat.format(value);

    return '$valueString%';
  }

  @override
  String settingsA11ySoundVolume(String sound) {
    return 'Громкость «$sound»';
  }

  @override
  String get voiceA11yYou => 'вы';

  @override
  String get voiceA11yCameraOn => 'камера включена';

  @override
  String get voiceA11ySharingScreen => 'демонстрирует экран';

  @override
  String get voiceA11yFocused => 'в фокусе';

  @override
  String get voiceA11yMuteStream => 'Отключить звук трансляции';

  @override
  String voiceA11yMuteStreamOf(String name) {
    return 'Отключить звук трансляции $name';
  }

  @override
  String get settingsWallpaperPresetSlate => 'Сланец';

  @override
  String get settingsWallpaperPresetNavy => 'Тёмно-синий';

  @override
  String get settingsWallpaperPresetForest => 'Лес';

  @override
  String get settingsWallpaperPresetBurgundy => 'Бордовый';

  @override
  String get settingsWallpaperPresetPlum => 'Сливовый';

  @override
  String get settingsWallpaperPresetTeal => 'Бирюзовый';

  @override
  String get settingsWallpaperPresetCharcoal => 'Угольный';

  @override
  String get settingsWallpaperPresetIndigo => 'Индиго';

  @override
  String get settingsWallpaperPresetDusk => 'Сумерки';

  @override
  String get settingsWallpaperPresetOcean => 'Океан';

  @override
  String get settingsWallpaperPresetEmber => 'Угли';

  @override
  String get settingsWallpaperPresetAurora => 'Сияние';

  @override
  String get settingsWallpaperPresetMidnight => 'Полночь';

  @override
  String get settingsWallpaperPresetGrape => 'Виноград';

  @override
  String get navA11yMoveUp => 'Переместить вверх';

  @override
  String get navA11yMoveDown => 'Переместить вниз';

  @override
  String get navA11yAddToFolder => 'Добавить в папку…';

  @override
  String get navA11yChooseFolder => 'Выберите папку';

  @override
  String get navA11yRemoveFromFolder => 'Убрать из папки';

  @override
  String get navA11yFolder => 'папка';

  @override
  String get navA11yFolderContainsCurrent => 'содержит текущее сообщество';

  @override
  String get navA11yInvitesPaused => 'приглашения приостановлены';

  @override
  String get navA11yGuildVoiceActive => 'есть участники в голосе';

  @override
  String get navA11yGuildStreaming => 'кто-то ведёт трансляцию';

  @override
  String get navA11yGuildVideoActive => 'видео включено';

  @override
  String get navA11yGuildStageLive => 'трибуна в эфире';

  @override
  String get navA11yUnreadMentions => 'упоминания';

  @override
  String get navA11yJumpToUnreadAbove => 'Переходит к непрочитанному выше';

  @override
  String get navA11yJumpToUnreadBelow => 'Переходит к непрочитанному ниже';

  @override
  String get navA11yShowChat => 'Показать чат';

  @override
  String get navA11yWindowMinimize => 'Свернуть';

  @override
  String get navA11yWindowMaximize => 'Развернуть';

  @override
  String get navA11yWindowRestore => 'Восстановить';

  @override
  String get navA11yFilterActive => 'применён фильтр';

  @override
  String navA11yPage(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Страница $pageString';
  }

  @override
  String get navA11yMorePages => 'Ещё страницы';

  @override
  String get navA11yViewFullProfile => 'Открывает полный профиль';

  @override
  String get navA11yProfileBanner => 'Баннер профиля';

  @override
  String get navA11ySignInPage => 'Страница входа';

  @override
  String get navA11yAllPermissions => 'Все права';

  @override
  String get uiA11yEightCharacterCodeHint => 'Код из 8 символов';

  @override
  String mediaA11yHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString часа',
      many: '$countString часов',
      few: '$countString часа',
      one: '1 час',
    );
    return '$_temp0';
  }

  @override
  String mediaA11yMinutes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString минуты',
      many: '$countString минут',
      few: '$countString минуты',
      one: '1 минута',
    );
    return '$_temp0';
  }

  @override
  String mediaA11ySeconds(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString секунды',
      many: '$countString секунд',
      few: '$countString секунды',
      one: '1 секунда',
    );
    return '$_temp0';
  }

  @override
  String mediaA11yPositionOfDuration(String position, String duration) {
    return '$position из $duration';
  }

  @override
  String get mediaA11ySeekBar => 'Позиция воспроизведения';

  @override
  String mediaA11yPlayVideoNamed(String name) {
    return 'Воспроизвести видео: $name';
  }

  @override
  String mediaA11yGridImage(String name, int position, int total) {
    final intl.NumberFormat positionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String positionString = positionNumberFormat.format(position);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$name, изображение $positionString из $totalString';
  }

  @override
  String mediaA11yGridVideo(String name, int position, int total) {
    final intl.NumberFormat positionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String positionString = positionNumberFormat.format(position);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$name, видео $positionString из $totalString';
  }

  @override
  String chatA11yReactionChip(String emoji, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString реакции',
      many: '$countString реакций',
      few: '$countString реакции',
      one: '1 реакция',
    );
    return '$emoji, $_temp0';
  }

  @override
  String get chatA11yShowWhoReacted => 'Показать, кто отреагировал';

  @override
  String get chatA11ySpoilerRevealed => 'Спойлер открыт';

  @override
  String get chatA11ySpoilerHidden => 'Спойлер, скрыто';

  @override
  String get mediaA11yEmbedImage => 'Изображение';

  @override
  String mediaA11yEmbedImageNamed(String title) {
    return 'Изображение: $title';
  }

  @override
  String get uiA11yShowDetails => 'Показать подробности';

  @override
  String uiA11yEmojiNamed(String name) {
    return 'эмодзи $name';
  }

  @override
  String get uiA11yRecoveryKeyHint => '32 символа в 8 группах по 4';

  @override
  String forumA11yReactionCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString реакции',
      many: '$countString реакций',
      few: '$countString реакции',
      one: '1 реакция',
    );
    return '$_temp0';
  }

  @override
  String get forumA11yYouReacted => 'Вы отреагировали';

  @override
  String get forumA11yRemoveReaction => 'Убрать реакцию по умолчанию';

  @override
  String get uiColorHexHelper =>
      'Введите HEX-код цвета или выберите его в палитре.';

  @override
  String get uiColorInvalid =>
      'Некорректный цвет. Попробуйте HEX-значение вроде #FF5733.';

  @override
  String voiceA11yStreamVolumeMuted(int value) {
    final intl.NumberFormat valueNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String valueString = valueNumberFormat.format(value);

    return 'Без звука, $valueString%';
  }

  @override
  String get voiceA11yPages => 'Страницы';

  @override
  String voiceA11yPipWidth(int width) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);

    return 'Ширина $widthString пикс.';
  }

  @override
  String get navA11yConnectionVerified => 'подтверждено';

  @override
  String get navA11yConnectionUnverified => 'не подтверждено';

  @override
  String get stageDeclineInviteToSpeak =>
      'Отклонить приглашение на выступление';

  @override
  String stageJoinChannelLabel(String channel) {
    return 'Присоединиться к $channel';
  }

  @override
  String get stageStartTitle => 'Готовы выйти в эфир?';

  @override
  String get stageStartSubtitle =>
      'Участники увидят тему в списке каналов и на трибуне.';

  @override
  String stageInvitedDialogBody(String channel) {
    return 'Все участники канала $channel смогут вас слышать.';
  }

  @override
  String get stageMusicTurnOff => 'Выключить музыку';

  @override
  String get stageMusicTurnOn => 'Включить музыку';

  @override
  String get stageMusicLive => 'Музыка отключена, пока трибуна в эфире';

  @override
  String get stageMusicDeafened => 'Музыка отключена, пока у вас выключен звук';

  @override
  String get stageMusicMicOn => 'Музыка отключена, пока включён микрофон';

  @override
  String get stageMusicStreamer => 'Музыка отключена в режиме стримера';

  @override
  String get stageMusicMenu => 'Фоновая музыка';

  @override
  String get stageShowMyOwnCamera => 'Показывать мою камеру';

  @override
  String get stageNobodyOnStageLine => 'На трибуне никого нет';

  @override
  String stageTwoSpeakers(String first, String second) {
    return '$first и $second';
  }

  @override
  String get stageLiveCardOpenStage => 'Открыть трибуну';

  @override
  String get stageLiveCardViewing => 'Вы смотрите эту трибуну';

  @override
  String get stageLiveCardListening => 'Вы слушаете';

  @override
  String get stageLiveCardOnStage => 'Вы на трибуне';

  @override
  String get stageLiveCardShowAgain => 'Показать снова';

  @override
  String stageLiveCardEndedAt(String time) {
    return 'Завершилась в $time';
  }

  @override
  String get stageLiveCardHidden => 'Скрыто из списка';

  @override
  String get stageLiveCardNoTopic => 'Тема пока не указана';

  @override
  String get stageLiveCardJoining => 'Подключение…';

  @override
  String get stageWelcomeTitle => 'Вы вошли как слушатель';

  @override
  String get stageWelcomeBody =>
      'Сейчас вы в режиме слушателя. Поднимите руку, если хотите что-то сказать, и модератор сможет пригласить вас на трибуну.';

  @override
  String get stageWelcomeConfirm => 'Начать слушать';

  @override
  String get stageInStageStatus => 'На трибуне';

  @override
  String get stagePanelVideo => 'Видео';

  @override
  String get stagePanelScreen => 'Экран';

  @override
  String get stageCameraSpeakersOnly =>
      'Включать камеру могут только участники на трибуне';

  @override
  String get stageScreenSpeakersOnly =>
      'Делиться экраном могут только участники на трибуне';

  @override
  String get stageWaitingTitle => 'Ожидание начала трибуны';

  @override
  String get stageWaitingModerator => 'Начните эфир, когда будете готовы.';

  @override
  String get stageWaitingListener => 'Модератор скоро начнёт эфир.';

  @override
  String stageWaitingOne(String name) {
    return '$name ждёт';
  }

  @override
  String stageWaitingTwo(String first, String second) {
    return '$first и $second ждут';
  }

  @override
  String stageWaitingMany(String name, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ещё $countString',
      many: 'ещё $countString',
      few: 'ещё $countString',
      one: 'ещё $countString',
    );
    return '$name и $_temp0 ждут';
  }

  @override
  String get settingsAlwaysShowCallControlsLabel =>
      'Всегда показывать элементы управления звонком';

  @override
  String get settingsAlwaysShowCallControlsDescription =>
      'Оставлять элементы управления звонком и кнопки на плитках на экране, не скрывая их при бездействии.';

  @override
  String get navA11yTyping => 'печатает';

  @override
  String get composerPlusCreatePoll => 'Создать опрос';

  @override
  String get pollCreateTitle => 'Создать опрос';

  @override
  String get pollCreatePost => 'Опубликовать';

  @override
  String get pollCreateQuestionLabel => 'Вопрос';

  @override
  String get pollCreateQuestionHint => 'О чём вы хотите спросить?';

  @override
  String get pollCreateQuestionRequired => 'Введите вопрос.';

  @override
  String get pollCreateAnswersLabel => 'Варианты ответа';

  @override
  String pollCreateAnswerHint(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Вариант $numberString';
  }

  @override
  String get pollCreateAnswerRequired =>
      'Добавьте хотя бы один вариант ответа.';

  @override
  String get pollCreateAddAnswer => 'Добавить вариант';

  @override
  String pollCreateRemoveAnswer(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Удалить вариант $numberString';
  }

  @override
  String get pollCreateAddEmoji => 'Добавить эмодзи';

  @override
  String get pollCreateAddEmojiToQuestion => 'Добавить эмодзи в вопрос';

  @override
  String get pollCreateChangeEmoji => 'Изменить эмодзи';

  @override
  String get pollCreateRemoveEmoji => 'Убрать эмодзи';

  @override
  String get pollCreateDurationLabel => 'Длительность';

  @override
  String get pollCreateAllowMultiple => 'Разрешить несколько ответов';

  @override
  String get pollCreateVotesLabel => 'Голоса';

  @override
  String get pollCreateVotesPublic => 'Открытые';

  @override
  String get pollCreateVotesAnonymous => 'Анонимные';

  @override
  String get pollCreateMoreOptions => 'Дополнительные настройки';

  @override
  String get pollCreateShowResultsLabel => 'Показывать результаты';

  @override
  String get pollCreateResultsAlways => 'Всегда';

  @override
  String get pollCreateResultsAlwaysHint =>
      'Все видят число голосов, пока опрос открыт.';

  @override
  String get pollCreateResultsAfterVoting => 'После голосования';

  @override
  String get pollCreateResultsAfterVotingHint =>
      'Участники видят результаты, как только проголосуют.';

  @override
  String get pollCreateResultsAfterEnd => 'После окончания опроса';

  @override
  String get pollCreateResultsAfterEndHint =>
      'Результаты скрыты до завершения опроса.';

  @override
  String get pollCreateResultsSummaryAlways => 'Результаты видны всегда';

  @override
  String get pollCreateResultsSummaryAfterVoting =>
      'Результаты видны после голосования';

  @override
  String get pollCreateResultsSummaryAfterEnd =>
      'Результаты видны после окончания опроса';

  @override
  String pollCreateSummaryWithMultiple(String results) {
    return '$results, можно выбрать несколько ответов';
  }

  @override
  String get pollCreateSettingsFixed =>
      'После публикации эти настройки нельзя будет изменить.';

  @override
  String pollDurationHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString часа',
      many: '$countString часов',
      few: '$countString часа',
      one: '$countString час',
    );
    return '$_temp0';
  }

  @override
  String pollDurationDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString дня',
      many: '$countString дней',
      few: '$countString дня',
      one: '$countString день',
    );
    return '$_temp0';
  }

  @override
  String pollDurationWeeks(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString недели',
      many: '$countString недель',
      few: '$countString недели',
      one: '$countString неделя',
    );
    return '$_temp0';
  }

  @override
  String get pollSelectOneAnswer => 'Выберите один вариант';

  @override
  String get pollSelectMultipleAnswers =>
      'Выберите один или несколько вариантов';

  @override
  String get pollPrivacyPublic =>
      'Открытый опрос. Все участники канала видят, как вы проголосовали.';

  @override
  String get pollPrivacyModerators =>
      'Анонимный опрос. Модераторы видят, как вы проголосовали, остальные участники — нет.';

  @override
  String get pollPrivacyAnonymous =>
      'Анонимный опрос. Другие участники и модераторы не видят, как вы проголосовали.';

  @override
  String get pollPrivacyAnonymousGroup =>
      'Анонимный опрос. Другие участники группы не видят, как вы проголосовали.';

  @override
  String get pollPrivacySmallGroup =>
      'В небольшой группе изменение счётчика голосов может выдать ваш выбор.';

  @override
  String get pollResultsAfterVoting =>
      'Результаты появятся после того, как вы проголосуете.';

  @override
  String get pollResultsAfterEnd =>
      'Результаты появятся после окончания опроса.';

  @override
  String get pollClosed => 'Опрос завершён';

  @override
  String get pollVote => 'Проголосовать';

  @override
  String get pollRemoveVote => 'Отозвать голос';

  @override
  String get pollShowResults => 'Показать результаты';

  @override
  String get pollGoBack => 'Назад';

  @override
  String pollShowVoters(String answer) {
    return 'Показать проголосовавших за «$answer»';
  }

  @override
  String get pollYourVote => 'Ваш голос';

  @override
  String get pollWinningAnswer => 'Лидирующий вариант';

  @override
  String get pollTiedForMostVotes => 'Ничья по наибольшему числу голосов';

  @override
  String pollVoteCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString голоса',
      many: '$countString голосов',
      few: '$countString голоса',
      one: '$countString голос',
    );
    return '$_temp0';
  }

  @override
  String get pollNoVotesYet => 'Голосов пока нет';

  @override
  String pollAnswerVotes(String answer, String votes) {
    return '$answer, $votes';
  }

  @override
  String get pollLessThanAMinuteLeft => 'Осталось меньше минуты';

  @override
  String pollMinutesLeft(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Осталось $countString минуты',
      many: 'Осталось $countString минут',
      few: 'Осталось $countString минуты',
      one: 'Осталась $countString минута',
    );
    return '$_temp0';
  }

  @override
  String pollHoursLeft(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Осталось $countString часа',
      many: 'Осталось $countString часов',
      few: 'Осталось $countString часа',
      one: 'Остался $countString час',
    );
    return '$_temp0';
  }

  @override
  String pollDaysLeft(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Осталось $countString дня',
      many: 'Осталось $countString дней',
      few: 'Осталось $countString дня',
      one: 'Остался $countString день',
    );
    return '$_temp0';
  }

  @override
  String get pollEnd => 'Завершить опрос сейчас';

  @override
  String get pollEndTitle => 'Завершить опрос сейчас?';

  @override
  String get pollEndBody =>
      'Голосование сразу остановится, и все увидят итоговые результаты.';

  @override
  String get pollEndConfirm => 'Завершить опрос';

  @override
  String get pollEndFailed => 'Не удалось завершить опрос. Попробуйте ещё раз.';

  @override
  String get pollVoteTimedOut =>
      'Вы не можете голосовать в опросах во время таймаута.';

  @override
  String get pollVoteEnded => 'Этот опрос уже завершён.';

  @override
  String get pollVoteUnknownAnswer => 'Такого варианта нет в этом опросе.';

  @override
  String get pollVoteSingleAnswer =>
      'В этом опросе можно выбрать только один вариант.';

  @override
  String get pollVoteLimitReached =>
      'Этот вариант уже набрал максимальное число голосов.';

  @override
  String get pollVoteFailed =>
      'Не удалось отправить ваш голос. Попробуйте ещё раз.';

  @override
  String get pollVoteAddEmail =>
      'Добавьте адрес электронной почты, чтобы голосовать в опросах.';

  @override
  String get pollVoteConfirmEmail =>
      'Подтвердите адрес электронной почты, чтобы голосовать в опросах.';

  @override
  String get pollsUnavailable => 'Опросы недоступны для вашего аккаунта.';

  @override
  String get pollResultTied => 'Ничья';

  @override
  String get pollResultTiedAnswers => 'Равные варианты';

  @override
  String pollResultTiedPercent(String percent) {
    return 'по $percent';
  }

  @override
  String get pollResultNoVotes => 'Никто не проголосовал';

  @override
  String get pollResultViewPoll => 'Перейти к опросу';

  @override
  String systemPollClosed(String username, String question) {
    return 'Опрос $username «$question» завершён.';
  }

  @override
  String notificationPollPreview(String question) {
    return 'Опрос: $question';
  }

  @override
  String notificationPollClosedPreview(String question) {
    return 'Опрос завершён: $question';
  }

  @override
  String get permissionCreatePolls => 'Создавать опросы';

  @override
  String get permissionCreatePollsDescription =>
      'Позволяет публиковать опросы, в которых могут голосовать участники.';

  @override
  String get permissionCreatePollsChannelDescription =>
      'Позволяет публиковать опросы в этом канале.';

  @override
  String get permissionSeeVotesOnAnonymousPolls =>
      'Просматривать голоса в анонимных опросах';

  @override
  String get permissionSeeVotesOnAnonymousPollsDescription =>
      'Позволяет видеть, кто и за какой вариант проголосовал в анонимных опросах в каналах, где включён параметр «Модераторы видят анонимные голоса».';

  @override
  String get permissionSeeVotesOnAnonymousPollsChannelDescription =>
      'Позволяет видеть, кто и за какой вариант проголосовал в анонимных опросах в этом канале, если включён параметр «Модераторы видят анонимные голоса».';

  @override
  String get selfAssignableRolesPageTitle => 'Роли';

  @override
  String get selfAssignableRolesNotAvailableTitle =>
      'Здесь пока нечего выбрать';

  @override
  String get selfAssignableRolesNotAvailableBody =>
      'В этом сообществе нет ролей, которые вы можете выбрать.';

  @override
  String get selfAssignableRolesIntro =>
      'Выберите роли для себя. Вы можете изменить выбор в любое время.';

  @override
  String get selfAssignableRolesEmptySectionHint =>
      'Участники не увидят этот раздел, пока в нём не появится хотя бы одна роль.';

  @override
  String get selfAssignableRolesPickOne => 'Выберите одну';

  @override
  String selfAssignableRolesPickUpTo(int count) {
    return 'Выберите до $count';
  }

  @override
  String get selfAssignableRolesLockedSectionHint =>
      'Этот раздел видят только участники с необходимой ролью.';

  @override
  String get selfAssignableRolesNoSectionsForEditors =>
      'Добавьте раздел с описанием и ролями, и участники смогут выбирать их здесь.';

  @override
  String get selfAssignableRolesNoRolesToPick =>
      'Сейчас нет доступных для выбора ролей.';

  @override
  String get selfAssignableRolesAddSection => 'Добавить раздел';

  @override
  String get selfAssignableRolesEditSections => 'Редактировать разделы';

  @override
  String get selfAssignableRolesCantPickYetTitle =>
      'Вы пока не можете выбирать роли';

  @override
  String get selfAssignableRolesAccountTooNew =>
      'Ваш аккаунт слишком новый, чтобы выбирать роли в этом сообществе.';

  @override
  String get selfAssignableRolesNotMemberLongEnough =>
      'Вы состоите в этом сообществе недостаточно долго, чтобы выбирать роли.';

  @override
  String get selfAssignableRolesTimedOut =>
      'Вы не можете выбирать роли во время таймаута.';

  @override
  String get selfAssignableRolesFinishAccount =>
      'Завершите настройку аккаунта, чтобы выбирать роли в этом сообществе.';

  @override
  String get selfAssignableRolesRoleElevated =>
      'Роли с правами модератора или администратора нельзя сделать самовыдаваемыми.';

  @override
  String get selfAssignableRolesRoleAboveModerators =>
      'Самовыдаваемые роли должны находиться ниже всех ролей с правами модерации.';

  @override
  String selfAssignableRolesSectionNumber(int sectionNumber) {
    return 'Раздел $sectionNumber';
  }

  @override
  String selfAssignableRolesMoveSectionUp(int sectionNumber) {
    return 'Переместить раздел $sectionNumber вверх';
  }

  @override
  String selfAssignableRolesMoveSectionDown(int sectionNumber) {
    return 'Переместить раздел $sectionNumber вниз';
  }

  @override
  String selfAssignableRolesDeleteSection(int sectionNumber) {
    return 'Удалить раздел $sectionNumber';
  }

  @override
  String selfAssignableRolesAddRoleToSection(int sectionNumber) {
    return 'Добавить роль в раздел $sectionNumber';
  }

  @override
  String selfAssignableRolesAddRequiredRoleToSection(int sectionNumber) {
    return 'Добавить обязательную роль для раздела $sectionNumber';
  }

  @override
  String get selfAssignableRolesCantOpenSection =>
      'Некоторые роли в этом разделе выше вашей наивысшей роли. Вы не можете открыть его для большего числа участников.';

  @override
  String get selfAssignableRolesSectionTextPlaceholder =>
      'Расскажите участникам, для чего нужны эти роли';

  @override
  String selfAssignableRolesRemoveRoleFromSection(String roleName) {
    return 'Убрать роль «$roleName» из этого раздела';
  }

  @override
  String selfAssignableRolesMoveRole(String roleName) {
    return 'Переместить «$roleName»';
  }

  @override
  String selfAssignableRolesRoleDescriptionLabel(String roleName) {
    return 'Описание для роли «$roleName»';
  }

  @override
  String get selfAssignableRolesRoleDescriptionPlaceholder =>
      'Описание (необязательно)';

  @override
  String get selfAssignableRolesAddAtLeastOneRole =>
      'Добавьте хотя бы одну роль.';

  @override
  String get selfAssignableRolesRoleLimitLabel => 'Участники могут выбрать';

  @override
  String get selfAssignableRolesRoleLimitAny => 'Любое количество ролей';

  @override
  String get selfAssignableRolesRoleLimitOne => 'Только одну роль';

  @override
  String selfAssignableRolesRoleLimitUpTo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'До $count ролей',
      many: 'До $count ролей',
      few: 'До $count ролей',
      one: 'До $count роли',
    );
    return '$_temp0';
  }

  @override
  String get selfAssignableRolesRequiredRolesLabel =>
      'Показывать только участникам с ролью';

  @override
  String get selfAssignableRolesEveryoneCanSee => 'Этот раздел видят все.';

  @override
  String selfAssignableRolesStopRequiringRole(String roleName) {
    return 'Больше не требовать роль «$roleName»';
  }

  @override
  String get selfAssignableRolesNoSectionsYet =>
      'Разделов пока нет. Добавьте раздел, чтобы участники могли сами выбирать роли.';

  @override
  String get selfAssignableRolesNoRolesToAdd => 'Нет ролей для добавления';

  @override
  String get selfAssignableRolesSwitchLabel => 'Самовыдаваемые роли';

  @override
  String get selfAssignableRolesSwitchDescription =>
      'Участники могут сами выбирать роли на странице «Роли».';

  @override
  String get selfAssignableRolesRoleIsSelfAssignable =>
      'Участники могут выбрать эту роль на странице «Роли».';

  @override
  String get selfAssignableRolesRoleBlockedElevated =>
      'Эта роль указана на странице «Роли», но участники не могут её выбрать, пока у неё есть права модерации.';

  @override
  String get selfAssignableRolesRoleBlockedAboveModerators =>
      'Эта роль указана на странице «Роли», но участники не смогут её выбрать, пока она не окажется ниже всех ролей с правами модерации.';

  @override
  String get selfAssignableRolesPageLinkHint => 'Открывает страницу «Роли»';

  @override
  String get auditLogGuildSelfAssignableRolesTurnedOn =>
      'Включены самовыдаваемые роли';

  @override
  String get auditLogGuildSelfAssignableRolesTurnedOff =>
      'Отключены самовыдаваемые роли';

  @override
  String get auditLogGuildSelfAssignableRoleSectionsChanged =>
      'Изменены разделы самовыдаваемых ролей';

  @override
  String get selfAssignableRolesSectionDescriptionLabel => 'Описание';

  @override
  String get selfAssignableRolesAddRole => 'Добавить роль';

  @override
  String get selfAssignableRolesRolesLabel => 'Роли';

  @override
  String auditLogSummaryMemberOwnRolesUpdate(String actor) {
    return '$actor обновил(а) свои роли.';
  }

  @override
  String auditLogSummaryMemberSelfAssignedRolesUpdate(String actor) {
    return '$actor обновил(а) свои самовыдаваемые роли.';
  }

  @override
  String selfAssignableRolesSectionOptions(int sectionNumber) {
    return 'Параметры раздела $sectionNumber';
  }

  @override
  String get selfAssignableRolesEditRoleHint => 'Изменить описание или удалить';

  @override
  String favoriteItemsAutoNameImageFrom(String name) {
    return 'Изображение от $name';
  }

  @override
  String favoriteItemsAutoNameGifFrom(String name) {
    return 'GIF от $name';
  }

  @override
  String favoriteItemsAutoNameVideoFrom(String name) {
    return 'Видео от $name';
  }

  @override
  String favoriteItemsAutoNameAudioFrom(String name) {
    return 'Аудио от $name';
  }

  @override
  String favoriteItemsAutoNameStickerFrom(String name) {
    return 'Стикер от $name';
  }

  @override
  String favoriteItemsAutoNameLinkFrom(String name) {
    return 'Ссылка от $name';
  }

  @override
  String get favoriteItemsKindImage => 'Изображение';

  @override
  String get favoriteItemsKindGif => 'GIF';

  @override
  String get favoriteItemsKindVideo => 'Видео';

  @override
  String get favoriteItemsKindAudio => 'Аудио';

  @override
  String get favoriteItemsKindSticker => 'Стикер';

  @override
  String get favoriteItemsKindLink => 'Ссылка';

  @override
  String get favoriteItemsAddedToast => 'Добавлено в избранное';

  @override
  String get favoriteItemsOpenAction => 'Открыть';

  @override
  String get favoriteItemsRemovedToast => 'Удалено из избранного';

  @override
  String favoriteItemsRemovedManyToast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Удалено $count элемента из избранного',
      many: 'Удалено $count элементов из избранного',
      few: 'Удалено $count элемента из избранного',
      one: 'Удалён $count элемент из избранного',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsUndo => 'Отменить';

  @override
  String get favoriteItemsCouldNotAdd =>
      'Не удалось добавить в избранное. Попробуйте ещё раз.';

  @override
  String get favoriteItemsCouldNotRemove =>
      'Не удалось удалить из избранного. Попробуйте ещё раз.';

  @override
  String favoriteItemsCouldNotRemoveMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Не удалось удалить $count элемента из избранного. Попробуйте ещё раз.',
      many:
          'Не удалось удалить $count элементов из избранного. Попробуйте ещё раз.',
      few:
          'Не удалось удалить $count элемента из избранного. Попробуйте ещё раз.',
      one:
          'Не удалось удалить $count элемент из избранного. Попробуйте ещё раз.',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsCouldNotSave =>
      'Не удалось сохранить изменения. Попробуйте ещё раз.';

  @override
  String favoriteItemsRestoredToast(String name) {
    return 'Восстановлено: $name';
  }

  @override
  String favoriteItemsRestoreMismatch(String name) {
    return 'Не удалось восстановить «$name». Копия на этом компьютере — другой файл.';
  }

  @override
  String favoriteItemsRestoreTooLarge(String name, String limit) {
    return 'Файл «$name» слишком большой для восстановления. Лимит — $limit.';
  }

  @override
  String favoriteItemsRestoreFailed(String name) {
    return 'Не удалось восстановить «$name». Попробуйте ещё раз.';
  }

  @override
  String get favoriteItemsSizeUnitByte => 'Б';

  @override
  String get favoriteItemsSizeUnitKilobyte => 'КБ';

  @override
  String get favoriteItemsSizeUnitMegabyte => 'МБ';

  @override
  String get favoriteItemsSizeUnitGigabyte => 'ГБ';

  @override
  String get favoriteItemsSizeUnitTerabyte => 'ТБ';

  @override
  String get favoriteItemsAddToFavorites => 'Добавить в избранное';

  @override
  String get favoriteItemsRemoveFromFavorites => 'Убрать из избранного';

  @override
  String get favoritesChannelsTitle => 'Избранные каналы';

  @override
  String get favoritesAddToFavoriteChannels => 'Добавить в избранные каналы';

  @override
  String get favoritesRemoveFromFavoriteChannels =>
      'Убрать из избранных каналов';

  @override
  String get emojiMenuPinToTop => 'Закрепить наверху';

  @override
  String get emojiMenuUnpinFromTop => 'Открепить';

  @override
  String get stickerMenuPinToTop => 'Закрепить наверху';

  @override
  String get stickerMenuUnpinFromTop => 'Открепить';

  @override
  String get bookmarksSearchPlaceholder => 'Поиск по закладкам';

  @override
  String get bookmarksOnlyWithFiles => 'Только с файлами';

  @override
  String get bookmarksNoLongerAvailable => 'Больше недоступно';

  @override
  String get bookmarksEditedAfterSave => 'Изменено после сохранения';

  @override
  String bookmarksSavedOn(String date) {
    return 'Сохранено $date';
  }

  @override
  String bookmarksCopyTakenOn(String date) {
    return 'Копия сохранена $date';
  }

  @override
  String get bookmarksPoll => 'Опрос';

  @override
  String get bookmarksFromAdultChannel => 'Из канала 18+';

  @override
  String get bookmarksEditLabel => 'Изменить метку';

  @override
  String get bookmarksAddALabel => 'Добавить метку';

  @override
  String get bookmarksPartialSearch =>
      'Поиск выполнен только по вашим последним закладкам.';

  @override
  String get bookmarksLoadFailed => 'Не удалось загрузить закладки';

  @override
  String get bookmarksCouldNotChange =>
      'Не удалось изменить закладку. Попробуйте ещё раз.';

  @override
  String get bookmarksEmptyTitle => 'Закладок пока нет';

  @override
  String get bookmarksEndTitle => 'Это конец списка';

  @override
  String get bookmarksEndText => 'Больше закладок нет.';

  @override
  String get bookmarksCopyText => 'Копировать текст';

  @override
  String get bookmarksLostAccess =>
      'Вы потеряли доступ к этому сохранённому сообщению. Удалить?';

  @override
  String get bookmarksRemove => 'Удалить';

  @override
  String bookmarksJumpTo(String name) {
    return 'Перейти в «$name»';
  }

  @override
  String bookmarksGroupMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count участника',
      many: '$count участников',
      few: '$count участника',
      one: '$count участник',
    );
    return '$_temp0';
  }

  @override
  String get bookmarksDirectMessage => 'Личное сообщение';

  @override
  String bookmarksLabel(String label) {
    return 'Метка: $label';
  }

  @override
  String get favoriteItemsTab => 'Избранное';

  @override
  String get favoriteItemsSearchPlaceholder => 'Поиск в избранном';

  @override
  String get favoriteItemsOptions => 'Параметры избранного';

  @override
  String get favoriteItemsSend => 'Отправить';

  @override
  String get favoriteItemsRename => 'Переименовать';

  @override
  String get favoriteItemsEditTags => 'Изменить теги';

  @override
  String get favoriteItemsCopyLink => 'Копировать ссылку';

  @override
  String get favoriteItemsJumpToMessage => 'Перейти к сообщению';

  @override
  String get favoriteItemsShowInFolder => 'Показать в папке';

  @override
  String get favoriteItemsDownload => 'Скачать';

  @override
  String get favoriteItemsDownloadFailed =>
      'Не удалось скачать файл. Попробуйте ещё раз.';

  @override
  String get favoriteItemsRestore => 'Восстановить';

  @override
  String get favoriteItemsUploadAgain => 'Загрузить снова';

  @override
  String get favoriteItemsFileMissing => 'Файл отсутствует';

  @override
  String favoriteItemsNamedFileMissing(String name) {
    return '$name, файл отсутствует';
  }

  @override
  String favoriteItemsMeta(String kind, String detail) {
    return '$kind, $detail';
  }

  @override
  String favoriteItemsAddedOn(String date) {
    return 'Добавлено $date';
  }

  @override
  String favoriteItemsRestoreItem(String name) {
    return 'Восстановить «$name»';
  }

  @override
  String favoriteItemsSendItem(String name) {
    return 'Отправить «$name»';
  }

  @override
  String get favoriteItemsName => 'Название';

  @override
  String get favoriteItemsTags => 'Теги';

  @override
  String get favoriteItemsAltText => 'Альтернативный текст';

  @override
  String get favoriteItemsAltTextPlaceholder =>
      'Опишите файл для пользователей программ чтения с экрана';

  @override
  String get favoriteItemsTagsPlaceholder => 'Разделяйте теги запятыми';

  @override
  String get favoriteItemsSortBy => 'Сортировка';

  @override
  String get favoriteItemsType => 'Тип';

  @override
  String get favoriteItemsExport => 'Экспортировать избранное';

  @override
  String get favoriteItemsImport => 'Импортировать избранное';

  @override
  String get favoriteItemsSettings => 'Настройки избранного';

  @override
  String get favoriteItemsOpenFavorites => 'Открыть избранное';

  @override
  String get favoriteItemsEmptyTitle => 'В избранном пока пусто';

  @override
  String get favoriteItemsEmptyHintDesktop =>
      'Наведите курсор на медиафайл и нажмите на звёздочку или щёлкните правой кнопкой';

  @override
  String get favoriteItemsEmptyHintTouch =>
      'Нажмите и удерживайте медиафайл, затем выберите «Добавить в избранное»';

  @override
  String get favoriteItemsNoResults => 'Ничего не найдено';

  @override
  String get favoriteItemsTryAnotherSearch =>
      'Попробуйте другое слово или покажите все типы.';

  @override
  String get favoriteItemsTryAnotherWord => 'Попробуйте другое слово.';

  @override
  String get favoriteItemsCheckConnection =>
      'Проверьте соединение и попробуйте снова.';

  @override
  String get favoriteItemsLoadFailed => 'Не удалось загрузить избранное';

  @override
  String get favoriteItemsLoadStale =>
      'Не удалось обновить избранное. Показанные данные могут быть устаревшими.';

  @override
  String get favoriteItemsTryAgain => 'Повторить';

  @override
  String get favoriteItemsDone => 'Готово';

  @override
  String favoriteItemsResultsFor(int count, String query) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count результата по запросу «$query» в названиях и тегах',
      many: '$count результатов по запросу «$query» в названиях и тегах',
      few: '$count результата по запросу «$query» в названиях и тегах',
      one: '$count результат по запросу «$query» в названиях и тегах',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsFirstTitle => 'Ваш первый элемент в избранном';

  @override
  String get favoriteItemsFirstText =>
      'Всё добавленное появляется на этой вкладке. Нажмите на элемент, чтобы отправить его, или откройте меню, чтобы переименовать и добавить теги.';

  @override
  String get favoriteItemsFirstTextTouch =>
      'Всё добавленное появляется на этой вкладке. Коснитесь элемента, чтобы отправить его, или удерживайте, чтобы переименовать или добавить теги.';

  @override
  String get favoriteItemsUploadFile => 'Загрузить файл';

  @override
  String get favoriteItemsDropToAdd =>
      'Перетащите файлы, чтобы добавить их в избранное';

  @override
  String favoriteItemsUploadingOne(String name, double percent) {
    final intl.NumberFormat percentNumberFormat =
        intl.NumberFormat.percentPattern(localeName);
    final String percentString = percentNumberFormat.format(percent);

    return 'Загрузка $name ($percentString)';
  }

  @override
  String favoriteItemsUploadingMany(int done, int total, double percent) {
    final intl.NumberFormat percentNumberFormat =
        intl.NumberFormat.percentPattern(localeName);
    final String percentString = percentNumberFormat.format(percent);

    return 'Загрузка $done из $total ($percentString)';
  }

  @override
  String get favoriteItemsUploadingSpoken => 'Загрузка файлов в избранное';

  @override
  String favoriteItemsUploaded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'В избранное добавлено $count файла',
      many: 'В избранное добавлено $count файлов',
      few: 'В избранное добавлено $count файла',
      one: 'В избранное добавлен $count файл',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsUploadAlreadyFavorite(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count файла уже были в избранном',
      many: '$count файлов уже были в избранном',
      few: '$count файла уже были в избранном',
      one: '$count файл уже был в избранном',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsUploadTooLarge(String name, String limit) {
    return 'Файл «$name» слишком большой для избранного. Лимит — $limit.';
  }

  @override
  String favoriteItemsUploadUnsupported(String name) {
    return 'Файл «$name» нельзя добавить в избранное. Выберите изображение, GIF, видео или аудио.';
  }

  @override
  String favoriteItemsUploadFailed(String name) {
    return 'Не удалось добавить «$name» в избранное. Попробуйте ещё раз.';
  }

  @override
  String get favoriteItemsUploadCancelled => 'Загрузка отменена';

  @override
  String get favoriteItemsAddFromLink => 'Добавить по ссылке';

  @override
  String get favoriteItemsLinkLabel => 'Ссылка';

  @override
  String get favoriteItemsLinkAdd => 'Добавить';

  @override
  String get favoriteItemsLinkInvalid =>
      'Введите ссылку, начинающуюся с http:// или https://.';

  @override
  String favoriteItemsOpenPreview(String title) {
    return 'Открыть «$title»';
  }

  @override
  String get favoriteItemsGotIt => 'Понятно';

  @override
  String favoriteItemsShowingNewest(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Показаны результаты среди $countString последних элементов избранного';
  }

  @override
  String get favoriteItemsFilterAll => 'Всё избранное';

  @override
  String get favoriteItemsFilterImages => 'Изображения';

  @override
  String get favoriteItemsFilterGifs => 'GIF';

  @override
  String get favoriteItemsFilterVideos => 'Видео';

  @override
  String get favoriteItemsFilterStickers => 'Стикеры';

  @override
  String get favoriteItemsFilterLinks => 'Ссылки';

  @override
  String get favoriteItemsFilterAudio => 'Аудио';

  @override
  String get favoriteItemsRecentlyUsed => 'Недавно использованные';

  @override
  String get favoriteItemsSortAdded => 'Недавно добавленные';

  @override
  String get favoriteItemsSortName => 'По названию';

  @override
  String get favoriteItemsSortSize => 'По размеру';

  @override
  String get favoriteItemsToggleShortcut => 'Открыть или скрыть избранное';

  @override
  String get favoriteItemsShowButton => 'Показывать кнопку избранного';

  @override
  String get favoriteItemsPinned => 'Закреплённые';

  @override
  String get favoriteItemsCopiesOnThisComputer => 'Копии на этом компьютере';

  @override
  String get favoriteItemsCopiesOffTitle =>
      'Копии на этом компьютере отключены';

  @override
  String get favoriteItemsCopiesOffDetail =>
      'Храните копию каждого элемента избранного в выбранной папке.';

  @override
  String favoriteItemsCopiesCopying(int done, int total) {
    final intl.NumberFormat doneNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String doneString = doneNumberFormat.format(done);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Копирование $doneString из $totalString';
  }

  @override
  String get favoriteItemsCopiesUpToDateTitle =>
      'Копии на этом компьютере актуальны';

  @override
  String get favoriteItemsCopiesUpToDate => 'Актуально';

  @override
  String favoriteItemsCopiesCountAndSize(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count файла, $size',
      many: '$count файлов, $size',
      few: '$count файла, $size',
      one: '$count файл, $size',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsCopiesUpToDateCopied(String when) {
    return 'Актуально, последнее копирование: $when';
  }

  @override
  String get favoriteItemsCopiesPausedTitle => 'Копирование приостановлено';

  @override
  String get favoriteItemsCopiesPausedDetail =>
      'Возобновите в настройках избранного';

  @override
  String get favoriteItemsCopiesOfflineTitle => 'Ожидание подключения';

  @override
  String get favoriteItemsCopiesOfflineDetail =>
      'Копирование продолжится, когда появится сеть';

  @override
  String get favoriteItemsCopiesDiskFull =>
      'Диск заполнен. Освободите место и попробуйте снова.';

  @override
  String get favoriteItemsCopiesMissingFolder =>
      'OpenPak не может найти папку. Подключите диск снова или выберите другую папку.';

  @override
  String get favoriteItemsCopiesNoPermission =>
      'У OpenPak нет прав на запись в эту папку. Выберите другую папку или измените разрешения.';

  @override
  String get favoriteItemsCopiesOtherAccount =>
      'В этой папке хранится избранное другого аккаунта. Выберите другую папку.';

  @override
  String get favoriteItemsOpenFolder => 'Открыть папку';

  @override
  String get favoriteItemsChooseFolder => 'Выбрать папку';

  @override
  String get favoriteItemsCopiesPause => 'Пауза';

  @override
  String get favoriteItemsCopiesResume => 'Продолжить';

  @override
  String get favoriteItemsCopiesOnThisPhone => 'Копии на этом телефоне';

  @override
  String get favoriteItemsCopiesOffTitlePhone =>
      'Копии на этом телефоне отключены';

  @override
  String get favoriteItemsCopiesOffDetailPhone =>
      'Храните копию каждого элемента избранного на этом телефоне.';

  @override
  String get favoriteItemsCopiesUpToDateTitlePhone =>
      'Копии на этом телефоне актуальны';

  @override
  String get favoriteItemsKeepCopiesPhone => 'Хранить копии на этом телефоне';

  @override
  String get favoriteItemsKeepCopiesTextPhone =>
      'OpenPak сохраняет каждый элемент избранного в виде файла на этом телефоне и обновляет копии при добавлении или удалении. Если исходный файл станет недоступен, его можно восстановить из этой копии.';

  @override
  String get favoriteItemsCopiesTurnedOffPhone =>
      'Копирование отключено. Уже сохранённые на телефоне копии остаются на месте.';

  @override
  String get favoriteItemsCopiesRemovedNotePhone =>
      'Когда вы удаляете элемент из избранного, его копия на телефоне хранится ещё 30 дней, а затем удаляется.';

  @override
  String get favoriteItemsCopiesDiskFullPhone =>
      'На телефоне закончилась память. Освободите место и попробуйте снова.';

  @override
  String get favoriteItemsCopiesSaveFailedPhone =>
      'OpenPak не удалось сохранить копии на этом телефоне. Попробуйте ещё раз.';

  @override
  String favoriteItemsRestoreMismatchPhone(String name) {
    return 'Не удалось восстановить «$name». Копия на этом телефоне — другой файл.';
  }

  @override
  String favoriteItemsRestoreBannerPhone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Исходные файлы $count элементов избранного больше недоступны. Вы можете восстановить их из копий на этом телефоне.',
      many:
          'Исходные файлы $count элементов избранного больше недоступны. Вы можете восстановить их из копий на этом телефоне.',
      few:
          'Исходные файлы $count элементов избранного больше недоступны. Вы можете восстановить их из копий на этом телефоне.',
      one:
          'Исходный файл $count элемента избранного больше недоступен. Вы можете восстановить его из копии на этом телефоне.',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsCopiesStorageUsed => 'Занято памяти';

  @override
  String get favoriteItemsKeepCopies => 'Хранить копии на этом компьютере';

  @override
  String get favoriteItemsKeepCopiesText =>
      'OpenPak сохраняет каждый элемент избранного в выбранной папке и обновляет её при добавлении или удалении. Если исходный файл станет недоступен, его можно восстановить из этой копии.';

  @override
  String get favoriteItemsCopiesTurnedOff =>
      'Копирование отключено. Ваша папка и файлы в ней остаются на месте.';

  @override
  String get favoriteItemsCopiesRemovedNote =>
      'Когда вы удаляете элемент из избранного, его копия перемещается в папку Removed внутри этой папки и удаляется через 30 дней.';

  @override
  String get favoriteItemsCopiesStatus => 'Статус';

  @override
  String get favoriteItemsCopiesFiles => 'Файлы';

  @override
  String get favoriteItemsCopiesOnDisk => 'На диске';

  @override
  String get favoriteItemsCopiesLastCopied => 'Последнее копирование';

  @override
  String get favoriteItemsCopiesNever => 'Ещё не выполнялось';

  @override
  String get favoriteItemsRestoreBannerTitle => 'Отсутствующие файлы';

  @override
  String favoriteItemsRestoreBanner(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Исходные файлы $count элементов избранного больше недоступны. Вы можете восстановить их из копий на этом компьютере.',
      many:
          'Исходные файлы $count элементов избранного больше недоступны. Вы можете восстановить их из копий на этом компьютере.',
      few:
          'Исходные файлы $count элементов избранного больше недоступны. Вы можете восстановить их из копий на этом компьютере.',
      one:
          'Исходный файл $count элемента избранного больше недоступен. Вы можете восстановить его из копии на этом компьютере.',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsRestoreAll => 'Восстановить все';

  @override
  String favoriteItemsRestoring(int done, int total) {
    return 'Восстановление $done из $total';
  }

  @override
  String favoriteItemsRestoredFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Восстановлено $count файла',
      many: 'Восстановлено $count файлов',
      few: 'Восстановлено $count файла',
      one: 'Восстановлен $count файл',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsRestoredFilesSentence(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Восстановлено $count файла.',
      many: 'Восстановлено $count файлов.',
      few: 'Восстановлено $count файла.',
      one: 'Восстановлен $count файл.',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsTransferTitle => 'Экспорт и импорт';

  @override
  String get favoriteItemsTransferText =>
      'Экспорт создаёт один файл .zip со всеми файлами, названиями, тегами и источниками. Для импорта не нужны исходные сообщения или ссылки, а уже имеющиеся элементы пропускаются.';

  @override
  String get favoriteItemsShowInSuggestions =>
      'Показывать избранное в подсказках';

  @override
  String get favoriteItemsShowInSuggestionsText =>
      'Когда вы вводите двоеточие и слово в поле сообщения, подходящие элементы избранного появляются рядом с эмодзи.';

  @override
  String get favoriteItemsShowButtonText =>
      'Показывает кнопку со звёздочкой рядом с полем сообщения. Нажмите её, чтобы открыть избранное.';

  @override
  String get favoriteItemsHowItWorks => 'Как работает избранное';

  @override
  String get favoriteItemsLearnMore => 'Подробнее';

  @override
  String get favoriteItemsYourFavorites => 'Ваше избранное';

  @override
  String get favoriteItemsExportPreparing => 'Подготовка избранного';

  @override
  String get favoriteItemsImportPreparing => 'Чтение файла';

  @override
  String get favoriteItemsExportRunning => 'Экспорт избранного';

  @override
  String get favoriteItemsImportRunning => 'Импорт избранного';

  @override
  String favoriteItemsExportProgress(int done, int total) {
    return 'Экспорт $done из $total';
  }

  @override
  String favoriteItemsImportProgress(int done, int total) {
    return 'Импорт $done из $total';
  }

  @override
  String get favoriteItemsAllTypes => 'Все типы';

  @override
  String get favoriteItemsSelect => 'Выбрать';

  @override
  String get favoriteItemsListView => 'Список';

  @override
  String get favoriteItemsGridView => 'Сетка';

  @override
  String get favoriteItemsLayout => 'Вид';

  @override
  String favoriteItemsSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Выбрано $count',
      many: 'Выбрано $count',
      few: 'Выбрано $count',
      one: 'Выбран $count',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsExportSelected => 'Экспортировать';

  @override
  String get favoriteItemsMore => 'Ещё';

  @override
  String get favoriteItemsSelectAll => 'Выбрать все';

  @override
  String favoriteItemsExported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Экспортировано $count элемента избранного',
      many: 'Экспортировано $count элементов избранного',
      few: 'Экспортировано $count элемента избранного',
      one: 'Экспортирован $count элемент избранного',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsExportedSentence(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Экспортировано $count элемента избранного.',
      many: 'Экспортировано $count элементов избранного.',
      few: 'Экспортировано $count элемента избранного.',
      one: 'Экспортирован $count элемент избранного.',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsMissingFilesSentence(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count файла больше недоступны.',
      many: '$count файлов больше недоступны.',
      few: '$count файла больше недоступны.',
      one: '$count файл больше недоступен.',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsExportFailed =>
      'Не удалось экспортировать избранное. Попробуйте ещё раз.';

  @override
  String get favoriteItemsNothingToExport =>
      'Пока нет элементов избранного для экспорта';

  @override
  String favoriteItemsImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Импортировано $count элемента избранного',
      many: 'Импортировано $count элементов избранного',
      few: 'Импортировано $count элемента избранного',
      one: 'Импортирован $count элемент избранного',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsImportedSentence(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Импортировано $count элемента избранного.',
      many: 'Импортировано $count элементов избранного.',
      few: 'Импортировано $count элемента избранного.',
      one: 'Импортирован $count элемент избранного.',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsAlreadyHereSentence(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count уже есть в вашем избранном.',
      many: '$count уже есть в вашем избранном.',
      few: '$count уже есть в вашем избранном.',
      one: '$count уже есть в вашем избранном.',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsNothingNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Нет ничего нового для импорта. Все $count уже есть в вашем избранном.',
      many:
          'Нет ничего нового для импорта. Все $count уже есть в вашем избранном.',
      few:
          'Нет ничего нового для импорта. Все $count уже есть в вашем избранном.',
      one:
          'Нет ничего нового для импорта. Этот элемент уже есть в вашем избранном.',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsImportSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Не удалось добавить $count элемента',
      many: 'Не удалось добавить $count элементов',
      few: 'Не удалось добавить $count элемента',
      one: 'Не удалось добавить $count элемент',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsImportUnreadable =>
      'Этот файл не удаётся прочитать. Выберите архив избранного OpenPak (.zip) или список ссылок (.txt).';

  @override
  String get favoriteItemsImportNewer =>
      'Этот архив создан в более новой версии OpenPak. Обновите приложение и попробуйте снова.';

  @override
  String get favoriteItemsExportCancelled => 'Экспорт отменён';

  @override
  String get favoriteItemsImportCancelled => 'Импорт отменён';

  @override
  String get favoriteItemsImportCancelledSentence => 'Импорт отменён.';

  @override
  String favoriteItemsSentenceJoin(String first, String second) {
    return '$first $second';
  }

  @override
  String get favoriteItemsTransferBusy =>
      'Экспорт или импорт уже выполняется. Попробуйте после завершения.';

  @override
  String get favoriteItemsKeywordExport => 'Экспорт';

  @override
  String get favoriteItemsKeywordImport => 'Импорт';

  @override
  String get favoriteItemsKeywordFolder => 'Папка';

  @override
  String get favoriteItemsKeywordRestore => 'Восстановить';

  @override
  String get openPakAddToCalendar => 'Добавить в календарь';

  @override
  String get openPakAllConsoles => 'Все консоли';

  @override
  String openPakGameCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count игр',
      few: '$count игры',
      one: '$count игра',
      zero: '0 игр',
    );
    return '$_temp0';
  }

  @override
  String get openPakLiveNow => 'Сейчас в эфире';

  @override
  String openPakCodeCopied(String console) {
    return 'Код для $console скопирован';
  }

  @override
  String openPakShareReview(String game) {
    return 'Публично · $game\n\nПроверьте ссылку на событие и напишите новую публикацию. Данные чата и комнаты останутся здесь.';
  }

  @override
  String get openPakAllGames => 'Все игры';

  @override
  String get openPakBackToDay => 'Назад к дню';

  @override
  String get openPakBackToMonth => 'Назад к месяцу';

  @override
  String get openPakBrowseOpenMaker => 'Обзор OpenMaker';

  @override
  String get openPakCalendar => 'Календарь';

  @override
  String get openPakCancel => 'Отмена';

  @override
  String get openPakChooseAReminderBeforeSavingSaved =>
      'Выберите напоминание перед сохранением. Сохранённые события не обновятся при изменении расписания.';

  @override
  String get openPakClearSearch => 'Очистить поиск';

  @override
  String get openPakClose => 'Закрыть';

  @override
  String get openPakCopyLink => 'Копировать ссылку';

  @override
  String get openPakCouldNotCopyTheCode => 'Не удалось скопировать код.';

  @override
  String get openPakCouldNotLoadGamesTryRefresh =>
      'Не удалось загрузить игры. Попробуйте нажать «Обновить».';

  @override
  String get openPakCouldNotOpenACalendarApp =>
      'Не удалось открыть приложение календаря.';

  @override
  String get openPakCouldNotOpenTheEventPage =>
      'Не удалось открыть страницу события.';

  @override
  String get openPakCouldNotOpenVideoCheckYour =>
      'Не удалось открыть видео. Проверьте соединение.';

  @override
  String get openPakCourseHistoryBrowseOnly =>
      'История уровней (только просмотр)';

  @override
  String get openPakCourseMakerTagOrID => 'Уровень, автор, тег или ID';

  @override
  String get openPakCupResults => 'Результаты кубка';

  @override
  String get openPakDiscussions => 'Обсуждения';

  @override
  String get openPakEnds => 'Конец';

  @override
  String get openPakEventDetails => 'Подробности события';

  @override
  String get openPakEventEnded => 'Событие завершилось';

  @override
  String get openPakFindAGameOrConsole => 'Найти игру или консоль';

  @override
  String get openPakGames => 'Игры';

  @override
  String get openPakHelpVideosPakka => 'Обучающие видео · Pakka';

  @override
  String get openPakHideDetails => 'Скрыть подробности';

  @override
  String get openPakLinkCopied => 'Ссылка скопирована';

  @override
  String get openPakLocalTime => 'Местное время';

  @override
  String get openPakNextEvent => 'Следующее событие';

  @override
  String get openPakNextMonth => 'Следующий месяц';

  @override
  String get openPakNoEventsOnThisDay => 'На этот день событий нет.';

  @override
  String get openPakNoFeatureListYet => 'Список функций пока отсутствует';

  @override
  String get openPakNoMatchingGames => 'Подходящих игр не найдено.';

  @override
  String get openPakNoMatchingGuides => 'Подходящих гайдов не найдено.';

  @override
  String get openPakOpenComposer => 'Открыть редактор';

  @override
  String get openPakOpenDiscussion => 'Открыть обсуждение';

  @override
  String get openPakOpenPakCommunitySignInIsUnavailable =>
      'Вход в OpenPak Community недоступен.';

  @override
  String get openPakPasteThisLinkIntoSubscribeBy =>
      'Вставьте эту ссылку в раздел «Подписаться по URL» в приложении календаря. Изменения появятся после обновления календаря.';

  @override
  String get openPakPlayerCountsUnavailable =>
      'Данные о количестве игроков недоступны.';

  @override
  String get openPakPlayingNow => 'Играют сейчас';

  @override
  String get openPakPreviousMonth => 'Предыдущий месяц';

  @override
  String get openPakRefresh => 'Обновить';

  @override
  String get openPakScheduleUnavailableOrOutOfDate =>
      'Расписание недоступно или устарело. Повторить';

  @override
  String get openPakSearchOpenMaker => 'Поиск в OpenMaker';

  @override
  String get openPakSearchGuides => 'Поиск гайдов';

  @override
  String get openPakSelectTheLinkAndCopyIt =>
      'Выделите ссылку и скопируйте её вручную.';

  @override
  String get openPakShareToOpenVerse => 'Поделиться в OpenVerse';

  @override
  String get openPakShowDiscussions => 'Показать обсуждения';

  @override
  String get openPakStageRotation => 'Смена арен';

  @override
  String get openPakStarts => 'Начало';

  @override
  String get openPakSubscribe => 'Подписаться';

  @override
  String get openPakToday => 'Сегодня';

  @override
  String get openPakUseYourOpenPakAccountToFind =>
      'Используйте аккаунт OpenPak, чтобы находить друзей и участвовать в общении.';

  @override
  String openPakPlaying(String count) {
    return 'Играют: $count';
  }

  @override
  String openPakLocalEvents(int count) {
    return 'Местное время · событий: $count';
  }

  @override
  String openPakDayEvents(String date, int count) {
    return '$date, событий: $count';
  }

  @override
  String openPakCupResultsUrl(String url) {
    return 'Откройте $url, чтобы увидеть результаты кубка.';
  }

  @override
  String openPakCopyCode(String console) {
    return 'Копировать код $console';
  }

  @override
  String openPakSubscribeTo(String game) {
    return 'Подписаться на $game';
  }

  @override
  String openPakViewCup(String edition) {
    return 'Смотреть кубок $edition на OpenKart';
  }

  @override
  String openPakFeatureCount(String count, String total) {
    return 'Поддерживаемые функции · $count из $total';
  }

  @override
  String openPakBrowserLink(String url) {
    return 'Открыть в браузере: $url';
  }

  @override
  String get openPakShowCalendar => 'Показать календарь';

  @override
  String get openPakShowGames => 'Показать игры';

  @override
  String get openPakReminders => 'Напоминания за 15 минут';

  @override
  String get openPakViewSchedule => 'Посмотреть расписание OpenSplat';

  @override
  String get openPakStatusLive => 'В эфире';

  @override
  String get openPakStatusBeta => 'Бета';

  @override
  String get openPakDiscussionLabel => 'Обсуждение';

  @override
  String get openPakLobbyRetrying =>
      'Сессии недоступны. Повторная попытка через мгновение…';

  @override
  String get openPakLobbyConnected => 'Подключённые игроки';

  @override
  String get openPakLobbySessions => 'Игровые сессии';

  @override
  String get openPakLobbySeats => 'Занятые места';

  @override
  String get openPakLobbyServers => 'Ответившие серверы';

  @override
  String get openPakLobbyTitle => 'Игровые лобби';

  @override
  String openPakLobbyChecked(String time) {
    return 'Проверено $time';
  }

  @override
  String get openPakLobbyPending =>
      'Некоторые серверы ещё не ответили. Возможно, доступно больше сессий.';

  @override
  String get openPakLobbySearch => 'Найти игру';

  @override
  String get openPakLobbyAvailable => 'Только со свободными местами';

  @override
  String get openPakLobbyFriends => 'С друзьями';

  @override
  String get openPakLobbyPublic => 'Только публичные';

  @override
  String get openPakLobbyClear => 'Сбросить фильтры';

  @override
  String get openPakLobbyUnavailable => 'Сессии недоступны';

  @override
  String get openPakLobbyNone => 'Сессий не найдено';

  @override
  String get openPakLobbyNoMatch => 'Подходящих сессий не найдено';

  @override
  String get openPakLobbyFull => 'Заполнено';

  @override
  String get openPakLobbyOne => '1 свободное место';

  @override
  String openPakLobbyMany(String count) {
    return 'Свободных мест: $count';
  }

  @override
  String openPakLobbyPrivateCount(String count, String total) {
    return 'Приватная · $count из $total игроков';
  }

  @override
  String openPakLobbyPublicCount(String count, String total) {
    return 'Публичная · $count из $total игроков';
  }

  @override
  String openPakLobbyPlaying(String count) {
    return 'Друзья играют ($count)';
  }

  @override
  String get openPakMessagePreviews => 'Предпросмотр сообщений';

  @override
  String get openPakMessagePreviewsHint =>
      'Показывать имена, текст и изображения в уведомлениях Android для всех аккаунтов на этом устройстве. При отключении текущие уведомления удаляются, а быстрые ответы скрываются.';

  @override
  String get openPakMessagePreviewsError =>
      'Не удалось завершить обновление уведомлений. Проверьте эту настройку и смахните старые уведомления.';
}
