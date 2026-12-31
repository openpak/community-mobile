// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'fluxer_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class FluxerLocalizationsPl extends FluxerLocalizations {
  FluxerLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get chatJumpToPresent => 'Przejdź do najnowszych';

  @override
  String get chatViewingOlderMessages => 'Wyświetlasz starsze wiadomości';

  @override
  String get chatNewMessagesBarJumpToFirstUnread =>
      'Przejdź do pierwszej nieprzeczytanej wiadomości';

  @override
  String get chatNewMessagesBarMarkAsRead => 'Oznacz jako przeczytane';

  @override
  String get chatNewMessagesBarMarkRead => 'Oznacz jako przeczytane';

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

    return '$unreadCountString+ nowych wiadomości od $compactTime';
  }

  @override
  String chatNewMessagesBarNewMessagesSince(
    int unreadCount,
    String compactTime,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount nowych wiadomości',
      many: '$unreadCount nowych wiadomości',
      few: '$unreadCount nowe wiadomości',
      one: '$unreadCount nowa wiadomość',
    );
    return '$_temp0 od $compactTime';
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

    return '$unreadCountString+ nowych od $shortTime';
  }

  @override
  String chatNewMessagesBarNewSince(int unreadCount, String shortTime) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount nowej',
      many: '$unreadCount nowych',
      few: '$unreadCount nowe',
      one: '$unreadCount nowa',
    );
    return '$_temp0 od $shortTime';
  }

  @override
  String get reconnectingBody =>
      'Coś jest nie tak z instancją.\nZaraz powinno być naprawione!';

  @override
  String instanceUnavailableTitle(String domain) {
    return 'Nie można połączyć się z $domain';
  }

  @override
  String get instanceUnavailableBody =>
      'OpenPak będzie nadal próbować nawiązać połączenie.';

  @override
  String get instanceMaintenanceTitle => 'Przerwa techniczna';

  @override
  String instanceMaintenanceBody(String domain) {
    return 'W $domain trwa przerwa techniczna. OpenPak połączy się automatycznie, gdy usługa wróci.';
  }

  @override
  String instanceMaintenanceExpectedBack(String time) {
    return 'Przewidywany powrót około $time.';
  }

  @override
  String get instanceMaintenanceDetails =>
      'Zobacz szczegóły przerwy technicznej';

  @override
  String get gatewayReconnectingToast => 'Ponowne łączenie…';

  @override
  String get gatewayReconnectTryAgain => 'Spróbuj ponownie';

  @override
  String get gatewayConnectedToast => 'Połączono';

  @override
  String get gatewayOfflineToast =>
      'Jesteś offline. OpenPak połączy się ponownie, gdy wrócisz do sieci.';

  @override
  String get sessionExpiredToast =>
      'Twoja sesja wygasła. Proszę zaloguj się ponownie.';

  @override
  String accountDeletionScheduledNotice(String date) {
    return 'Twoje konto zostanie usunięte $date. Zalogowanie się przed tym dniem anuluje usunięcie.';
  }

  @override
  String get accountDeletionScheduledNoticeNoDate =>
      'Twoje konto jest zaplanowane do usunięcia. Zalogowanie się przed datą usunięcia je anuluje.';

  @override
  String get accountDeletionImmediateNotice =>
      'Usuwamy teraz Twoje konto. Jeśli do konta jest przypisany adres e-mail, wyślemy Ci wiadomość, gdy skończymy.';

  @override
  String get accountDeletionImmediateNoticeNoEmail =>
      'Usuwamy teraz Twoje konto.';

  @override
  String get accountDisabledNotice =>
      'Twoje konto jest wyłączone. Zaloguj się ponownie, gdy zechcesz z niego korzystać.';

  @override
  String splashStartupFailed(String error) {
    return 'Nie udało się uruchomić: $error';
  }

  @override
  String get retry => 'Ponów próbę';

  @override
  String get splashConnectionLost => 'Utracono połączenie';

  @override
  String get splashViewOnStatusPage => 'Zobacz na stronie statusu';

  @override
  String get splashConnectionIssuesPrompt => 'Problemy z połączeniem?';

  @override
  String get splashStatusPageLink => 'Strona statusu';

  @override
  String get splashReadIncident => 'Przeczytaj o incydencie';

  @override
  String get splashIncidentHistory => 'Historia incydentów';

  @override
  String get nagbarLearnMore => 'Dowiedz się więcej';

  @override
  String nagbarMaintenanceScheduled(String localizedTime, String duration) {
    return 'Zaplanowano prace konserwacyjne na $localizedTime. Przewidywany czas trwania: $duration.';
  }

  @override
  String nagbarMaintenanceInProgress(String duration) {
    return 'Trwa konserwacja. Przewidywany czas trwania: $duration.';
  }

  @override
  String get nagbarMaintenanceComplete =>
      'Prace konserwacyjne zostały zakończone.';

  @override
  String nagbarUnclaimedAccountMessage(String displayName) {
    return 'Cześć, $displayName! Dokończ rejestrację konta, aby nie stracić do niego dostępu.';
  }

  @override
  String nagbarEmailVerificationMessage(String displayName) {
    return 'Cześć $displayName, zweryfikuj swój adres e-mail.';
  }

  @override
  String get verificationResendEmail => 'Wyślij e-mail ponownie';

  @override
  String get verificationEmailSent =>
      'Wysłano e-mail weryfikacyjny. Sprawdź swoją skrzynkę odbiorczą.';

  @override
  String get verificationEmailRateLimited =>
      'Wysłano zbyt wiele próśb o e-maile weryfikacyjne. Poczekaj chwilę i spróbuj ponownie.';

  @override
  String get nagbarOpenSettings => 'Otwórz ustawienia';

  @override
  String get systemPermissionSettingsTitle => 'Nadaj uprawnienie';

  @override
  String get systemPermissionSettingsOpenSettings => 'Otwórz ustawienia';

  @override
  String systemPermissionMicrophoneMessage(String productName) {
    return '$productName nie posiada dostępu do Twojego mikrofonu. Możesz mu go nadać w ustawieniach prywatności urządzenia.';
  }

  @override
  String systemPermissionCameraMessage(String productName) {
    return '$productName nie posiada dostępu do Twojego aparatu. Możesz mu go nadać w ustawieniach prywatności urządzenia.';
  }

  @override
  String systemPermissionPhotosMessage(String productName) {
    return '$productName nie ma dostępu do Twojej biblioteki zdjęć. Możesz włączyć tę funkcję w ustawieniach prywatności urządzenia.';
  }

  @override
  String systemPermissionNotificationsMessage(String productName) {
    return '$productName nie posiada uprawnień do wysyłania powiadomień. Możesz mu je nadać w ustawieniach urządzenia.';
  }

  @override
  String nagbarPremiumGracePeriod(String productName, String graceDate) {
    return 'Twoja subskrypcja nie odnowiła się, ale nadal masz dostęp do korzyści $productName do $graceDate. Działaj teraz, aby nie stracić wszystkich korzyści.';
  }

  @override
  String nagbarPremiumGracePeriodNoAction(
    String productName,
    String graceDate,
  ) {
    return 'Nie udało się odnowić Twojej subskrypcji $productName. Korzyści $productName zachowujesz do $graceDate.';
  }

  @override
  String nagbarPremiumExpired(String productName) {
    return 'Twoja subskrypcja $productName wygasła. Odnów teraz, aby zachować swoje korzyści.';
  }

  @override
  String nagbarPremiumExpiredNoAction(String productName) {
    return 'Twoja subskrypcja $productName wygasła.';
  }

  @override
  String get nagbarManageSubscription => 'Zarządzaj subskrypcją';

  @override
  String nagbarPremiumOnboardingDefault(
    String productFullName,
    String productName,
  ) {
    return 'Witamy w $productFullName. Poznaj swoje korzyści $productName i zarządzaj subskrypcją.';
  }

  @override
  String nagbarViewPremiumFeatures(String productName) {
    return 'Zobacz funkcje $productName';
  }

  @override
  String get nagbarGiftInventoryOne =>
      'Masz nowy kod podarunkowy w swoim ekwipunku prezentów.';

  @override
  String nagbarGiftInventoryMany(int count) {
    return 'Masz $count nowych kodów podarunkowych w ekwipunku prezentów.';
  }

  @override
  String get nagbarViewGiftInventory => 'Wyświetl ekwipunek prezentów';

  @override
  String get nagbarVisionaryMfa =>
      'Włącz uwierzytelnianie dwuskładnikowe, aby chronić swoje konto Visionary.';

  @override
  String get nagbarEnableMfa => 'Włącz 2FA';

  @override
  String nagbarGuildMfaRequirement(String communityName) {
    return 'Działania moderacyjne w społeczności $communityName wymagają uwierzytelniania dwuskładnikowego. Włącz 2FA, aby wyrzucać, banować, nakładać wyciszenia lub usuwać wiadomości.';
  }

  @override
  String get nagbarPushNotification =>
      'Włącz powiadomienia, aby nie przegapić wiadomości i wzmianek.';

  @override
  String get nagbarEnableNotifications => 'Włącz powiadomienia';

  @override
  String get email => 'E-mail';

  @override
  String get emailInvalid => 'Wprowadź prawidłowy adres e-mail.';

  @override
  String get password => 'Hasło';

  @override
  String get forgotPassword => 'Nie pamiętasz hasła?';

  @override
  String get logIn => 'Zaloguj się';

  @override
  String get logInWithPasskey => 'Zaloguj się za pomocą klucza dostępu';

  @override
  String get signInWithBrowser => 'Zaloguj się przez przeglądarkę';

  @override
  String get signInWithBrowserPasskeyHint =>
      'Aby użyć klucza dostępu w tej instancji, zaloguj się przez przeglądarkę.';

  @override
  String get browserSignInFailed =>
      'Nie udało się zalogować przez przeglądarkę. Spróbuj ponownie.';

  @override
  String get signInFinishInBrowser =>
      'Dokończ logowanie w przeglądarce. To okno zamknie się po zakończeniu.';

  @override
  String get signInBrowserOpenFailed =>
      'Nie udało się otworzyć przeglądarki. Ustaw domyślną przeglądarkę i spróbuj ponownie.';

  @override
  String loginLegalAgreement(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Logując się, akceptujesz <terms>Warunki korzystania z usługi</terms> i <privacy>Politykę prywatności</privacy>.',
      'terms':
          'Logując się, akceptujesz <terms>Warunki korzystania z usługi</terms>.',
      'other':
          'Logując się, akceptujesz <privacy>Politykę prywatności</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String continueWithSso(String provider) {
    return 'Kontynuuj z $provider';
  }

  @override
  String get organizationSsoProvider =>
      'Zaloguj się, używając dostawcy logowania jednokrotnego Twojej organizacji.';

  @override
  String get failedToStartSso => 'Nie udało się uruchomić SSO';

  @override
  String get ssoCancelled => 'Logowanie SSO zostało anulowane';

  @override
  String preferSso(String provider) {
    return 'Wolisz używać SSO? Kontynuuj z $provider.';
  }

  @override
  String get needAccountPrompt => 'Nie masz konta? ';

  @override
  String get register => 'Zarejestruj się';

  @override
  String loginHeading(String productName) {
    return 'Zaloguj się do $productName';
  }

  @override
  String loginNewAccountPrompt(String productName) {
    return 'Pierwszy raz w $productName? ';
  }

  @override
  String get loginCreateAccountLink => 'Utwórz konto';

  @override
  String get orDivider => 'LUB';

  @override
  String get cancel => 'Anuluj';

  @override
  String get ipAuthCheckEmail => 'Sprawdź pocztę';

  @override
  String ipAuthDescription(String email) {
    return 'Wysłaliśmy e-mail z linkiem autoryzującym to logowanie. Otwórz swoją skrzynkę odbiorczą dla $email.';
  }

  @override
  String get ipAuthConnectionLost => 'Utracono połączenie';

  @override
  String get ipAuthConnectionLostDescription =>
      'Utraciliśmy połączenie podczas oczekiwania na autoryzację. Spróbuj ponownie.';

  @override
  String get ipAuthLinkExpired => 'Link do logowania wygasł';

  @override
  String get ipAuthLinkExpiredDescription =>
      'Ten link autoryzacyjny wygasł. Zaloguj się ponownie.';

  @override
  String get ipAuthResendEmail => 'Wyślij e-mail ponownie';

  @override
  String get ipAuthResent => 'Wysłano ponownie';

  @override
  String ipAuthResendCountdown(int seconds) {
    return '${seconds}s';
  }

  @override
  String get back => 'Wstecz';

  @override
  String get next => 'Dalej';

  @override
  String get create => 'Utwórz';

  @override
  String get mfaTitle => 'Uwierzytelnianie dwuskładnikowe';

  @override
  String get mfaChooseMethod => 'Wybierz metodę weryfikacji';

  @override
  String get mfaMethodTotp => 'Aplikacja uwierzytelniająca';

  @override
  String get mfaMethodWebauthn => 'Klucz bezpieczeństwa / klucz dostępu';

  @override
  String get mfaTotpDescription =>
      'Wprowadź 6-cyfrowy kod z aplikacji uwierzytelniającej lub jeden z kodów zapasowych.';

  @override
  String get mfaCodeLabel => 'Kod';

  @override
  String get mfaTryAnotherMethod => 'Spróbuj innej metody';

  @override
  String get mfaPasskeyUnavailable =>
      'Klucze dostępu z tej instancji nie działają w tej aplikacji, a Twoje konto nie ma innej metody weryfikacji. Zaloguj się zamiast tego w przeglądarce.';

  @override
  String get mfaPasskeyUnavailableOnLinux =>
      'Ta aplikacja nie obsługuje kluczy dostępu w systemie Linux, a na Twoim koncie nie ma innej metody weryfikacji. Dodaj aplikację uwierzytelniającą na innym urządzeniu, a następnie zaloguj się tutaj przy użyciu jej kodu.';

  @override
  String get mfaUseSecurityKey =>
      'Spróbuj użyć klucza bezpieczeństwa / klucza dostępu';

  @override
  String get mfaUseBackupCode => 'Użyj kodu zapasowego';

  @override
  String get mfaUseAuthenticatorCode =>
      'Użyj kodu z aplikacji uwierzytelniającej';

  @override
  String get accountSelectorTitle => 'Wybierz konto';

  @override
  String get accountSelectorDescription =>
      'Wybierz konto, aby kontynuować, lub dodaj inne.';

  @override
  String get accountAdd => 'Dodaj konto';

  @override
  String get accountRemoveDescription =>
      'Spowoduje to usunięcie zapisanej sesji dla tego konta.';

  @override
  String accountSignOutTitle(String identifier) {
    return 'Wylogować z konta $identifier?';
  }

  @override
  String get accountExpired => 'Wygasło';

  @override
  String accountSessionExpiredNotice(String name) {
    return 'Twoja sesja dla $name wygasła. Zaloguj się ponownie.';
  }

  @override
  String get accountManageTitle => 'Zarządzaj kontami';

  @override
  String get accountSwitchFailed =>
      'Nie udało się przełączyć kont. Spróbuj ponownie.';

  @override
  String get profileTabMenuSwitchAccounts => 'Przełącz konta';

  @override
  String get profileTabMenuFriends => 'Znajomi';

  @override
  String get statusChangeSheetTitle => 'Ustaw status';

  @override
  String get statusOnlineStatusSection => 'Status online';

  @override
  String get statusOnline => 'Online';

  @override
  String get statusIdle => 'Nieaktywny';

  @override
  String get statusDnd => 'Nie przeszkadzać';

  @override
  String get statusInvisible => 'Niewidoczny';

  @override
  String get statusOffline => 'Offline';

  @override
  String get statusUntilIChangeIt => 'Dopóki nie zmienię';

  @override
  String get statusDontClear => 'Nie czyść';

  @override
  String get statusFor10Seconds => 'Przez 10 sekund';

  @override
  String get statusClearAfter10Seconds => '10 sekund';

  @override
  String get statusClearAfter15Minutes => '15 minut';

  @override
  String get statusClearAfter30Minutes => '30 minut';

  @override
  String get statusClearAfter1Hour => '1 godzina';

  @override
  String get statusClearAfter3Hours => '3 godziny';

  @override
  String get statusClearAfter4Hours => '4 godziny';

  @override
  String get statusClearAfter8Hours => '8 godzin';

  @override
  String get statusClearAfter24Hours => '24 godziny';

  @override
  String get statusClearAfter3Days => '3 dni';

  @override
  String get statusDndDescription =>
      'Nie będziesz otrzymywać powiadomień na komputerze';

  @override
  String get statusInvisibleDescription =>
      'Inni będą widzieć Twój status jako offline';

  @override
  String get customStatusSetTitle => 'Ustaw status niestandardowy';

  @override
  String get customStatusCurrentHint => 'Status niestandardowy';

  @override
  String get customStatusClear => 'Wyczyść status niestandardowy';

  @override
  String get customStatusPlaceholder => 'Co słychać?';

  @override
  String get customStatusChooseEmoji => 'Wybierz emoji';

  @override
  String get customStatusClearAfter => 'Wyczyść po';

  @override
  String get customStatusSave => 'Zapisz';

  @override
  String get accountActive => 'Aktywne konto';

  @override
  String get signOut => 'Wyloguj się';

  @override
  String get suspendedTemporaryTitle => 'Konto zawieszone';

  @override
  String get suspendedBannedTitle => 'Konto zablokowane';

  @override
  String get suspendedClosedTitle => 'Konto zamknięte';

  @override
  String get suspendedWhatHappened => 'Co się stało';

  @override
  String get suspendedWhy => 'Dlaczego';

  @override
  String get suspendedHowWeDecided => 'Jak podjęliśmy decyzję';

  @override
  String get suspendedHowToAppeal => 'Jak się odwołać';

  @override
  String suspendedNoteFromTeam(String statement) {
    return 'Komentarz naszego zespołu: $statement';
  }

  @override
  String suspendedDecisionId(String decisionId) {
    return 'Identyfikator decyzji: $decisionId';
  }

  @override
  String suspendedRule(String title) {
    return 'Zasada: $title';
  }

  @override
  String suspendedAppealNoDeadline(String email) {
    return 'Jeśli uważasz, że popełniliśmy błąd, napisz na adres $email i podaj swoją nazwę użytkownika.';
  }

  @override
  String suspendedAppealNoEmail(String email, String deadline) {
    return 'Jeśli uważasz, że popełniliśmy błąd, napisz na adres $email do $deadline. Podaj identyfikator decyzji i swoją nazwę użytkownika. Odwołania są bezpłatne, a każde z nich rozpatruje człowiek.';
  }

  @override
  String suspendedAppealWithEmail(String email, String deadline) {
    return 'Jeśli uważasz, że popełniliśmy błąd, napisz na adres $email do $deadline. Jeśli możesz, napisz z adresu e-mail przypisanego do Twojego konta i podaj identyfikator decyzji. Odwołania są bezpłatne, a każde z nich rozpatruje człowiek.';
  }

  @override
  String suspendedDeletionRequest(String email) {
    return 'Aby poprosić nas o usunięcie konta i danych, napisz na adres $email z adresu przypisanego do Twojego konta.';
  }

  @override
  String suspendedDeletionRequestNoEmail(String email) {
    return 'Aby poprosić nas o usunięcie konta i danych, napisz na adres $email i podaj swoją nazwę użytkownika.';
  }

  @override
  String get suspendedBackToLogin => 'Powrót do logowania';

  @override
  String get forgotPasswordTitle => 'Nie pamiętasz hasła?';

  @override
  String get forgotPasswordDescription =>
      'Wpisz swój adres e-mail, a wyślemy Ci link do zresetowania hasła.';

  @override
  String get forgotPasswordSubmit => 'Wyślij link do resetowania';

  @override
  String get forgotPasswordSentTitle => 'Sprawdź pocztę';

  @override
  String get forgotPasswordSentDescription =>
      'Wysłaliśmy instrukcje resetowania hasła na Twój adres e-mail. Sprawdź skrzynkę odbiorczą i kliknij link, aby zresetować hasło.';

  @override
  String get forgotPasswordBackToLogin => 'Powrót do logowania';

  @override
  String get resetPasswordTitle => 'Ustaw nowe hasło';

  @override
  String get resetPasswordDescription =>
      'Wpisz nowe hasło poniżej, aby zakończyć proces resetowania.';

  @override
  String get resetPasswordNewPassword => 'Nowe hasło';

  @override
  String get resetPasswordConfirm => 'Potwierdź nowe hasło';

  @override
  String get resetPasswordSubmit => 'Zresetuj hasło';

  @override
  String get resetPasswordMismatch => 'Hasła nie pasują do siebie.';

  @override
  String get recoverAccountTitle => 'Odzyskaj swoje konto';

  @override
  String get recoverAccountDescription =>
      'Wpisz swoją nazwę użytkownika i klucz odzyskiwania z zestawu odzyskiwania, a następnie wybierz nowe hasło.';

  @override
  String get recoverAccountNoKit =>
      'Nie masz zestawu do odzyskiwania? Poproś administratora tej instancji o link do zresetowania hasła.';

  @override
  String get recoveryKitTitle => 'Twój zestaw odzyskiwania';

  @override
  String get recoveryKitCreatedDescription =>
      'Jeśli zapomnisz hasła, ten zestaw będzie jedynym sposobem na powrót do konta. Przechowuj go w bezpiecznym miejscu, na przykład w menedżerze haseł lub jako wydrukowaną kopię.';

  @override
  String get recoveryKitReplacedDescription =>
      'Twój stary zestaw odzyskiwania danych już nie działa. Przechowaj ten nowy w bezpiecznym miejscu.';

  @override
  String get recoveryKitRecoveredDescription =>
      'Twoje hasło zostało zresetowane. Twój stary zestaw odzyskiwania nie działa już. Przechowaj ten nowy w bezpiecznym miejscu.';

  @override
  String get recoveryKitWarning =>
      'Każdy, kto ma ten klucz, może zresetować Twoje hasło. Nigdy go nie udostępniaj.';

  @override
  String get recoveryKitKeyLabel => 'Klucz odzyskiwania';

  @override
  String recoveryKitDocumentTitle(String productName) {
    return 'Zestaw odzyskiwania $productName';
  }

  @override
  String get recoveryKitDocumentIntro =>
      'Zapisz tę stronę w bezpiecznym miejscu. Jeśli zapomnisz hasła, możesz jej użyć, aby odzyskać dostęp do konta. Każda osoba posiadająca ten klucz odzyskiwania może zresetować Twoje hasło, dlatego nigdy go nie udostępniaj.';

  @override
  String get recoveryKitInstanceLabel => 'Instancja';

  @override
  String get recoveryKitCreatedAtLabel => 'Utworzono';

  @override
  String get recoveryKitQrCaption =>
      'Zeskanuj, aby otworzyć stronę odzyskiwania z wypełnionymi danymi.';

  @override
  String get recoveryKitStepsTitle => 'Jak odzyskać konto';

  @override
  String recoveryKitStepOpen(String recoverUrl) {
    return 'Przejdź do $recoverUrl lub zeskanuj kod QR.';
  }

  @override
  String get recoveryKitStepEnter =>
      'Wpisz swoją nazwę użytkownika i ten klucz odzyskiwania.';

  @override
  String get recoveryKitStepPassword =>
      'Wybierz nowe hasło. Otrzymasz nowy zestaw odzyskiwania, a ten przestanie działać.';

  @override
  String get recoveryKitBackupCodesTitle =>
      'Kody zapasowe do uwierzytelniania dwuskładnikowego';

  @override
  String get recoveryKitBackupCodesNote =>
      'Każdy kod działa raz zamiast Twojej aplikacji uwierzytelniającej.';

  @override
  String get recoveryKitBackupCodesFailed =>
      'Nie udało się załadować kodów zapasowych.';

  @override
  String get recoveryKitIncludeBackupCodes =>
      'Dołącz moje kody zapasowe uwierzytelniania dwuskładnikowego do zapisanego obrazu';

  @override
  String get recoveryKitCopy => 'Kopiuj';

  @override
  String get recoveryKitCopied => 'Skopiowano klucz odzyskiwania';

  @override
  String get recoveryKitSaveImage => 'Zapisz obraz';

  @override
  String get recoveryKitSaved => 'Zapisano zestaw odzyskiwania';

  @override
  String get recoveryKitSavedToPhotos =>
      'Zapisano zestaw odzyskiwania w Zdjęciach';

  @override
  String get recoveryKitSaveFailed =>
      'Nie udało się zapisać zestawu odzyskiwania. Spróbuj ponownie lub skopiuj klucz.';

  @override
  String get recoveryKitAcknowledge =>
      'Przechowam mój zestaw odzyskiwania w bezpiecznym miejscu';

  @override
  String get recoveryKitCreateFailed =>
      'Nie udało się utworzyć zestawu odzyskiwania. Możesz go utworzyć później w ustawieniach konta.';

  @override
  String get recoveryKitSectionTitle => 'Zestaw odzyskiwania';

  @override
  String get recoveryKitSectionDescription =>
      'Pozwala zresetować hasło, jeśli je zapomnisz.';

  @override
  String get recoveryKitNone => 'Nie masz jeszcze zestawu odzyskiwania';

  @override
  String recoveryKitCreatedRelative(String time) {
    return 'Utworzono $time';
  }

  @override
  String get recoveryKitCreate => 'Utwórz zestaw odzyskiwania';

  @override
  String get recoveryKitCreateNew => 'Utwórz nowy zestaw';

  @override
  String get recoveryKitReplaceTitle => 'Utworzyć nowy zestaw odzyskiwania?';

  @override
  String get recoveryKitReplaceDescription =>
      'Twój obecny zestaw przestanie działać, gdy tylko utworzysz nowy.';

  @override
  String get recoveryKitReminderTitle => 'Zapisz zestaw odzyskiwania';

  @override
  String get recoveryKitReminderBody =>
      'Twoje konto nie ma adresu e-mail. Jeśli zapomnisz hasła, zestaw odzyskiwania to jedyny sposób na powrót. Zajmie to tylko minutę.';

  @override
  String get registerUsernameSignInHint =>
      'Logujesz się tym identyfikatorem. Wybierz taki, który zapamiętasz.';

  @override
  String get registerUsernameTaken => 'Ta nazwa użytkownika jest już zajęta';

  @override
  String get registerUsernameAvailable => 'Ta nazwa użytkownika jest dostępna';

  @override
  String get claimAccountUsernameDescription =>
      'Zarejestruj swoje konto, wybierając nazwę użytkownika i hasło. Będziesz się logować za ich pomocą, więc wybierz takie, które zapamiętasz.';

  @override
  String get unclaimedAccountDescriptionUsername =>
      'Twoje konto nie zostało jeszcze odebrane. Bez nazwy użytkownika i hasła nie będziesz mógł/mogła logować się z innych urządzeń i możesz stracić dostęp do swojego konta. Odbierz swoje konto teraz, aby je zabezpieczyć.';

  @override
  String get registerTitle => 'Utwórz konto';

  @override
  String get registerDisplayName => 'Nazwa wyświetlana (opcjonalnie)';

  @override
  String get registerDisplayNameHint => 'Jak inni mają Cię nazywać?';

  @override
  String get registerUsername => 'Nazwa użytkownika (opcjonalnie)';

  @override
  String get registerUsernameHint =>
      'Pozostaw puste, aby użyć losowej nazwy użytkownika';

  @override
  String get registerUsernameTagHint =>
      'Automatycznie zostanie dodany 4-cyfrowy tag, aby zapewnić unikalność';

  @override
  String get registerDateOfBirth => 'Data urodzenia';

  @override
  String get registerDateOfBirthDone => 'Gotowe';

  @override
  String get registerDateOfBirthNotSet => 'Nie ustawiono';

  @override
  String get registerMonth => 'Miesiąc';

  @override
  String get registerDay => 'Dzień';

  @override
  String get registerYear => 'Rok';

  @override
  String registerConsentLinks(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Akceptuję <terms>Warunki korzystania z usługi</terms> i <privacy>Politykę prywatności</privacy>',
      'terms': 'Akceptuję <terms>Warunki korzystania z usługi</terms>',
      'other': 'Akceptuję <privacy>Politykę prywatności</privacy>',
    });
    return '$_temp0';
  }

  @override
  String get registerConsentBuiltInRules =>
      'Przyjmuję do wiadomości, że ta instancja nie toleruje niestosownych treści ani użytkowników dopuszczających się nadużyć, a jej administratorzy mogą usuwać treści i konta łamiące te zasady.';

  @override
  String get registerConfirmPassword => 'Potwierdź hasło';

  @override
  String get registerSubmit => 'Utwórz konto';

  @override
  String get registerHaveAccount => 'Masz już konto? ';

  @override
  String get registerPendingApproval =>
      'Twoja prośba o konto oczekuje na zatwierdzenie. Możesz się zalogować po zatwierdzeniu jej przez administratora.';

  @override
  String get registerClosed =>
      'Rejestracja jest obecnie zamknięta. Aby utworzyć konto, użyj linku rejestracyjnego od administratora.';

  @override
  String get passkeyNoCredentials =>
      'Nie znaleziono kluczy dostępu dla tej aplikacji. Zaloguj się zamiast tego za pomocą adresu e-mail i hasła.';

  @override
  String get passkeyNoCredentialsForAccount =>
      'To urządzenie nie ma klucza dostępu do tego konta. Użyj urządzenia lub menedżera haseł, w którym go zapisano.';

  @override
  String get passkeyDeviceNotSupported =>
      'Klucze dostępu nie są obsługiwane na tym urządzeniu.';

  @override
  String get passkeyDomainNotAssociated =>
      'Klucze dostępu nie są skonfigurowane dla tej aplikacji. Zaloguj się zamiast tego za pomocą adresu e-mail i hasła.';

  @override
  String get passkeyTimeout =>
      'Uwierzytelnianie kluczem dostępu przekroczyło limit czasu. Spróbuj ponownie.';

  @override
  String get passkeyFailed =>
      'Nie udało się uwierzytelnić kluczem dostępu. Spróbuj ponownie.';

  @override
  String get errorUnableToCreateAccount =>
      'Nie można utworzyć konta. Spróbuj ponownie.';

  @override
  String get errorUnableToSignIn =>
      'Nie można się teraz zalogować. Spróbuj ponownie.';

  @override
  String get errorServiceUnavailable =>
      'Ta instancja jest tymczasowo niedostępna. Spróbuj ponownie za chwilę.';

  @override
  String get errorInvalidEmailOrPassword =>
      'Nieprawidłowy adres e-mail lub hasło.';

  @override
  String get errorInvalidUsernameOrPassword =>
      'Nieprawidłowa nazwa użytkownika lub hasło.';

  @override
  String get errorUnableToSendResetLink =>
      'Nie można wysłać linku resetującego. Spróbuj ponownie.';

  @override
  String get errorUnableToResetPassword =>
      'Nie można zresetować hasła. Spróbuj ponownie.';

  @override
  String get embedInviteJoin => 'Dołącz do społeczności';

  @override
  String get embedInviteGoTo => 'Przejdź do społeczności';

  @override
  String embedInviteOnline(String count) {
    return '$count online';
  }

  @override
  String embedInviteMembers(int count, String formattedCount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$formattedCount Członka',
      many: '$formattedCount Członków',
      few: '$formattedCount Członkowie',
      one: '$formattedCount Członek',
    );
    return '$_temp0';
  }

  @override
  String get embedInviteUnknownTitle => 'Nieznane zaproszenie';

  @override
  String get embedInviteUnknownSubtitle =>
      'Spróbuj poprosić o nowe zaproszenie.';

  @override
  String get embedInviteUnavailable => 'Zaproszenie niedostępne';

  @override
  String get embedInviteJoinGroup => 'Dołącz do grupy';

  @override
  String get embedInviteAlreadyJoined => 'Już dołączono';

  @override
  String get embedInviteDisabled => 'Zaproszenia wyłączone';

  @override
  String get embedInvitePaused =>
      'Zaproszenia do tej społeczności są wstrzymane.';

  @override
  String embedInvitePausedRaid(String productName) {
    return 'Aplikacja $productName wykryła potencjalny nalot, więc nowi użytkownicy nie mogą teraz dołączyć.';
  }

  @override
  String get inviteAcceptInvitesPausedTryAgain =>
      'Ta społeczność wstrzymała zaproszenia. Spróbuj ponownie później.';

  @override
  String inviteAcceptRaidInvitesPaused(String productName) {
    return 'Aplikacja $productName wykryła potencjalny nalot na tę społeczność. Zaproszenia są wstrzymane, więc nowi użytkownicy nie mogą teraz dołączyć.';
  }

  @override
  String get inviteAcceptTitle => 'Zaproszono Cię do dołączenia';

  @override
  String get inviteAcceptJoinButton => 'Dołącz do społeczności';

  @override
  String get inviteAcceptGoToButton => 'Przejdź do społeczności';

  @override
  String get inviteAcceptInvitesPaused => 'Zaproszenia wstrzymane';

  @override
  String get inviteAcceptNotFoundTitle => 'Zaproszenie nieprawidłowe';

  @override
  String get inviteAcceptNotFoundDescription =>
      'To zaproszenie może być nieaktualne lub nieprawidłowe.';

  @override
  String get invalidDeepLinkTitle => 'Nie można otworzyć linku';

  @override
  String get invalidDeepLinkDescription =>
      'Ten link może być uszkodzony, dostępny tylko w internecie lub możesz nie mieć do niego dostępu. Sprawdź link i spróbuj ponownie.';

  @override
  String get invalidDeepLinkGoHomeButton => 'Przejdź do strony głównej';

  @override
  String get inviteAcceptJoinGroupButton => 'Dołącz do grupy';

  @override
  String inviteAcceptGroupDmDescription(String inviterName) {
    return 'Zostałeś zaproszony do grupy prywatnej przez $inviterName';
  }

  @override
  String get inviteAcceptSomeone => 'kogoś';

  @override
  String get mentionUnknownChannel => 'nieznany-kanał';

  @override
  String get channelAccessDeniedTitle => 'Brak dostępu do kanału';

  @override
  String get channelAccessDeniedDescription =>
      'Nie masz dostępu do kanału, na który wysłano tę wiadomość.';

  @override
  String get messageJumpLinkNoAccess => 'Brak dostępu';

  @override
  String get okay => 'OK';

  @override
  String get embedThemeTitle => 'Udostępniony motyw';

  @override
  String get embedThemeWebOnly =>
      'Motywy można importować tylko w przeglądarce lub na komputerze.';

  @override
  String embedGiftVisionaryLifetime(String productName) {
    return 'Wizjoner (dożywotni $productName)';
  }

  @override
  String embedGiftDurationDays(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dni $productName',
      one: '1 dzień $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationWeeks(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tygodni $productName',
      one: 'tydzień $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationMonths(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count miesięcy $productName',
      one: 'miesiąc $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationYears(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lat $productName',
      one: 'rok $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftFrom(String creatorTag) {
    return 'Od $creatorTag';
  }

  @override
  String get embedGiftClaimHelp => 'Kliknij, aby odebrać prezent!';

  @override
  String get embedGiftAlreadyRedeemed => 'Już odebrano';

  @override
  String get embedGiftClaimAccountHelp =>
      'Dokończ rejestrację konta, aby odebrać ten prezent.';

  @override
  String get embedGiftClaim => 'Odbierz prezent';

  @override
  String get embedGiftClaimAccount =>
      'Dokończ rejestrację konta, aby odebrać prezent';

  @override
  String get embedGiftUnknownTitle => 'Nieznany prezent';

  @override
  String get embedGiftUnknownSubtitle =>
      'Ten kod podarunkowy jest nieprawidłowy lub został już wykorzystany.';

  @override
  String giftAcceptClaimSubscription(String productName) {
    return 'Odbierz swój prezent, aby aktywować subskrypcję $productName!';
  }

  @override
  String get giftAcceptAlreadyClaimed => 'Ten prezent został już odebrany.';

  @override
  String get giftAcceptLifetimeNotInApp =>
      'Tego prezentu nie można odebrać w aplikacji na iOS. Możesz go odebrać w aplikacji na komputer.';

  @override
  String get giftAcceptMaybeLater => 'Może później';

  @override
  String get giftRedeemedToast => 'Prezent odebrany!';

  @override
  String get giftRedeemInvalidTitle => 'Nieprawidłowy kod podarunkowy';

  @override
  String get giftRedeemInvalidMessage =>
      'Ten kod jest nieprawidłowy lub został już użyty.';

  @override
  String get giftRedeemAlreadyRedeemedTitle => 'Prezent już odebrany';

  @override
  String get giftRedeemAlreadyRedeemedMessage =>
      'Ten kod został już wykorzystany.';

  @override
  String get giftRedeemNotFoundTitle => 'Nie znaleziono prezentu';

  @override
  String get giftRedeemNotFoundMessage => 'Ten kod nie istnieje.';

  @override
  String get giftRedeemFailedTitle => 'Nie udało się zrealizować prezentu';

  @override
  String get giftRedeemFailedMessage =>
      'Nie udało się odebrać tego prezentu. Spróbuj ponownie.';

  @override
  String get giftVisionaryCannotRedeemTitle =>
      'Nie można zrealizować tego prezentu';

  @override
  String get giftVisionaryCannotRedeemMessage =>
      'Konta Visionary nie mogą odebrać prezentów Plutonium. Skopiuj link, aby udostępnić go znajomemu.';

  @override
  String get giftCopyLink => 'Kopiuj link do prezentu';

  @override
  String get privacySettings => 'Ustawienia prywatności';

  @override
  String get privacyDirectMessages => 'Wiadomości prywatne';

  @override
  String get privacyDirectMessagesDescription =>
      'Zezwalaj na wiadomości prywatne od innych członków tej społeczności';

  @override
  String get privacyBotDirectMessages => 'Wiadomości prywatne od botów';

  @override
  String get privacyBotDirectMessagesDescription =>
      'Zezwalaj botom z tej społeczności na wysyłanie Ci wiadomości prywatnych';

  @override
  String get privacyMutualDmsDisabled =>
      'Administratorzy społeczności wyłączyli otrzymywanie wiadomości prywatnych wyłącznie od wzajemnych członków tej społeczności.';

  @override
  String get communityDebug => 'Debugowanie społeczności';

  @override
  String get copiedToClipboard => 'Skopiowano do schowka';

  @override
  String get notificationSettings => 'Ustawienia powiadomień';

  @override
  String notificationMuteGuild(String guildName) {
    return 'Wycisz $guildName';
  }

  @override
  String get notificationMuteDescription =>
      'Wyciszenie społeczności zapobiega pojawianiu się wskaźników nieprzeczytanych i powiadomień, chyba że zostaniesz wspomniany.';

  @override
  String get notificationCommunitySettings =>
      'Ustawienia powiadomień społeczności';

  @override
  String get notificationAllMessages => 'Wszystkie wiadomości';

  @override
  String get notificationOnlyMentions => 'Tylko wzmianki';

  @override
  String get notificationNothing => 'Nic';

  @override
  String get notificationSuppressEveryone => 'Tłumacz @everyone i @here';

  @override
  String get notificationSuppressRoles => 'Tłumacz wszystkie wzmianki o rolach';

  @override
  String get notificationMobilePush => 'Powiadomienia push na telefonie';

  @override
  String get notificationOverrides => 'Indywidualne ustawienia powiadomień';

  @override
  String get notificationSelectChannel => 'Wybierz kanał lub kategorię';

  @override
  String get notificationOnlyAtMentions => 'Tylko wzmianki @';

  @override
  String get notificationMuteChannel => 'Wycisz kanał';

  @override
  String get notificationUnmuteChannel => 'Cofnij wyciszenie kanału';

  @override
  String get notificationUseCategoryDefault =>
      'Użyj domyślnych ustawień kategorii';

  @override
  String get notificationUseCommunityDefault =>
      'Użyj domyślnych ustawień społeczności';

  @override
  String get notificationNoCategory => 'Bez kategorii';

  @override
  String get dmMarkAsRead => 'Oznacz jako przeczytane';

  @override
  String get dmMuteConversation => 'Wycisz rozmowę prywatną';

  @override
  String get dmUnmuteConversation => 'Cofnij wyciszenie rozmowy prywatnej';

  @override
  String get dmPinDm => 'Przypnij rozmowę prywatną';

  @override
  String get dmUnpinDm => 'Odepnij rozmowę prywatną';

  @override
  String get dmAlwaysShowInSidebar => 'Zawsze pokazuj na pasku bocznym';

  @override
  String get dmRemoveFromAlwaysShown => 'Usuń z zawsze widocznych';

  @override
  String get dmCloseDm => 'Zamknij rozmowę prywatną';

  @override
  String get dmCloseDmConfirmTitle => 'Zamknij rozmowę prywatną';

  @override
  String dmCloseDmConfirmDescription(String username) {
    return 'Czy na pewno chcesz zamknąć swój DM z $username? Zawsze możesz go otworzyć ponownie później.';
  }

  @override
  String get dmDeleteMyMessagesTitle =>
      'Usunąć Twoje wiadomości w tej rozmowie?';

  @override
  String get dmDeleteMyMessagesDescription =>
      'Spowoduje to trwałe usunięcie wszystkich wiadomości wysłanych przez Ciebie w tej rozmowie. Tej operacji nie można cofnąć.';

  @override
  String get dmCopyChannelId => 'Kopiuj ID kanału';

  @override
  String get dmChannelIdCopied => 'Skopiowano ID kanału';

  @override
  String get dmCopyUserId => 'Kopiuj ID użytkownika';

  @override
  String get dmUserIdCopied => 'Skopiowano identyfikator użytkownika';

  @override
  String get dmViewProfile => 'Wyświetl profil';

  @override
  String get dmVoiceCall => 'Rozpocznij połączenie głosowe';

  @override
  String get incomingVoiceCallTitle => 'Przychodzące połączenie głosowe';

  @override
  String get incomingVoiceCallSubtitle => 'Połączenie głosowe';

  @override
  String get incomingVoiceCallAccept => 'Odbierz';

  @override
  String get incomingVoiceCallDecline => 'Odrzuć';

  @override
  String get incomingVoiceCallLabel => 'Połączenie przychodzące';

  @override
  String get incomingVoiceCallNotificationChannel => 'Połączenia przychodzące';

  @override
  String get missedVoiceCallNotificationChannel => 'Nieodebrane połączenia';

  @override
  String get incomingVoiceCallIgnore => 'Ignoruj';

  @override
  String get directVoiceCallNotEligible =>
      'Nie można rozpocząć tego połączenia. Spróbuj ponownie za chwilę.';

  @override
  String get voiceJoinCallFailed =>
      'Nie udało się połączyć z tym połączeniem. Sprawdź swoje połączenie i spróbuj ponownie.';

  @override
  String get voiceJoinIncomingCallFailed =>
      'Nie udało się dołączyć do tego połączenia. Sprawdź swoje połączenie i spróbuj ponownie.';

  @override
  String get incomingVoiceRingingUpdateFailed =>
      'Nie udało się zaktualizować tego połączenia na serwerze. Sprawdź swoje połączenie i spróbuj ponownie.';

  @override
  String get dmAddNote => 'Dodaj notatkę';

  @override
  String get dmEditGroup => 'Edytuj grupę';

  @override
  String get dmInviteToCommunity => 'Zaproś do społeczności';

  @override
  String get dmBlock => 'Zablokuj';

  @override
  String get dmLeaveGroup => 'Opuść grupę';

  @override
  String dmInviteSentFor(String communityName) {
    return 'Wysłano zaproszenie do społeczności $communityName';
  }

  @override
  String get dmInviteSendFailed =>
      'Nie udało się wysłać zaproszenia. Spróbuj ponownie.';

  @override
  String dmGroupMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count członka',
      many: '$count członków',
      few: '$count członkowie',
      one: '$count członek',
    );
    return '$_temp0';
  }

  @override
  String get dmMuteFor15Min => 'Na 15 minut';

  @override
  String get dmMuteFor30Min => 'Na 30 minut';

  @override
  String get dmMuteFor1Hour => 'Na 1 godzinę';

  @override
  String get dmMuteFor3Hours => 'Na 3 godziny';

  @override
  String get dmMuteFor4Hours => 'Na 4 godziny';

  @override
  String get dmMuteFor8Hours => 'Na 8 godzin';

  @override
  String get dmMuteFor24Hours => 'Na 24 godziny';

  @override
  String get dmMuteFor3Days => 'Na 3 dni';

  @override
  String get dmMuteForever => 'Dopóki nie włączę ponownie';

  @override
  String get dmPinGroupDm => 'Przypnij czat grupowy';

  @override
  String get dmUnpinGroupDm => 'Odepnij czat grupowy';

  @override
  String get dmUnnamedGroup => 'Grupa bez nazwy';

  @override
  String dmOwnersGroup(String resolvedName) {
    return 'Grupa użytkownika $resolvedName';
  }

  @override
  String get dmFavoriteDm => 'Dodaj rozmowę prywatną do ulubionych';

  @override
  String get dmUnfavoriteDm => 'Usuń rozmowę prywatną z ulubionych';

  @override
  String get dmFavoriteGroupDm => 'Dodaj czat grupowy do ulubionych';

  @override
  String get dmUnfavoriteGroupDm => 'Usuń czat grupowy z ulubionych';

  @override
  String get dmChangeFriendNickname => 'Zmień pseudonim znajomego';

  @override
  String get dmRemoveFriend => 'Usuń znajomego';

  @override
  String get dmAddFriend => 'Dodaj znajomego';

  @override
  String get dmAcceptFriendRequest => 'Zaakceptuj zaproszenie do znajomych';

  @override
  String get dmIgnoreFriendRequest => 'Ignoruj zaproszenie do znajomych';

  @override
  String get dmFriendRequestSent => 'Zaproszenie do znajomych wysłane';

  @override
  String get dmUnblock => 'Odblokuj';

  @override
  String get dmDebugUser => 'Debuguj użytkownika';

  @override
  String get dmDebugChannel => 'Debuguj kanał';

  @override
  String get dmDebugCategory => 'Debuguj kategorię';

  @override
  String get dmPinned => 'Przypięta rozmowa prywatna';

  @override
  String get dmUnpinned => 'Odpięto rozmowę prywatną';

  @override
  String get dmMuted => 'Wyciszony DM';

  @override
  String get dmUnmuted => 'Odblokowany DM';

  @override
  String get dmRemoveFriendConfirmTitle => 'Usuń znajomego';

  @override
  String dmRemoveFriendConfirmDescription(String username) {
    return 'Czy na pewno chcesz usunąć $username jako znajomego?';
  }

  @override
  String get dmBlockConfirmTitle => 'Zablokuj użytkownika';

  @override
  String dmBlockConfirmDescription(String username) {
    return 'Czy na pewno chcesz zablokować $username? Nie będzie mógł/mogła wysyłać Ci wiadomości ani próśb o znajomość.';
  }

  @override
  String get dmFriendRequestSentToast => 'Zaproszenie do znajomych wysłane';

  @override
  String get dmAddFriends => 'Dodaj znajomych';

  @override
  String get addFriendSheetTitle => 'Dodaj znajomego';

  @override
  String get addFriendUsernameLabel => 'Nazwa użytkownika znajomego';

  @override
  String get addFriendSendRequest => 'Wyślij zaproszenie';

  @override
  String get addFriendNoUserFound =>
      'Nie znaleziono użytkownika o tej nazwie użytkownika.';

  @override
  String get addFriendInvalidUsername =>
      'Wprowadź prawidłową nazwę użytkownika (Nazwa użytkownika#0000).';

  @override
  String get addFriendOutgoingSuccess => 'Zaproszenie do znajomych wysłane';

  @override
  String get addFriendClaimTitle => 'Dokończ rejestrację swojego konta';

  @override
  String get addFriendClaimDescription =>
      'Dokończ rejestrację konta, aby wysyłać zaproszenia do znajomych.';

  @override
  String get addFriendVerifyTitle => 'Zweryfikuj swój adres e-mail';

  @override
  String get addFriendVerifyDescription =>
      'Musisz zweryfikować swój adres e-mail, zanim wyślesz zaproszenia do znajomych.';

  @override
  String get addFriendVerifyEmail => 'Zweryfikuj e-mail';

  @override
  String addFriendIncomingRequests(int count) {
    return 'Oczekujące prośby o znajomość ($count)';
  }

  @override
  String addFriendOutgoingRequests(int count) {
    return 'Wysłane prośby o znajomość ($count)';
  }

  @override
  String get addFriendIncomingStatus => 'Przychodzące zaproszenie do znajomych';

  @override
  String get addFriendOutgoingStatus => 'Zaproszenie do znajomych wysłane';

  @override
  String get addFriendViewProfile => 'Wyświetl profil';

  @override
  String get addFriendAccept => 'Akceptuj';

  @override
  String get addFriendIgnore => 'Ignoruj';

  @override
  String get addFriendAcceptTitle => 'Zaakceptuj zaproszenie do znajomych';

  @override
  String get addFriendIgnoreTitle => 'Ignoruj zaproszenie do znajomych';

  @override
  String addFriendAcceptConfirmDescription(String userName) {
    return 'Zaakceptować zaproszenie do znajomych od użytkownika $userName?';
  }

  @override
  String addFriendIgnoreConfirmDescription(String displayName) {
    return 'Zignorować zaproszenie do znajomych od $displayName?';
  }

  @override
  String get addFriendCancelRequest => 'Anuluj zaproszenie';

  @override
  String get addFriendCancelRequestFailed =>
      'Nie udało się anulować zaproszenia do znajomych. Spróbuj ponownie.';

  @override
  String get addFriendNotAcceptingRequests =>
      'Ta osoba nie akceptuje teraz zaproszeń do znajomych.';

  @override
  String get addFriendUnblockFirst =>
      'Aby wysłać zaproszenie do znajomych, najpierw odblokuj tę osobę.';

  @override
  String get addFriendCannotSendToSelf =>
      'Nie możesz wysłać zaproszenia do znajomych do siebie.';

  @override
  String get addFriendAlreadyFriends =>
      'Ten użytkownik jest już na Twojej liście znajomych.';

  @override
  String get addFriendClaimToSend =>
      'Dokończ rejestrację, aby wysyłać zaproszenia do znajomych.';

  @override
  String get addFriendVerifyToSend =>
      'Zweryfikuj swój adres e-mail, zanim wyślesz zaproszenia do znajomych.';

  @override
  String get addFriendFriendsListFull =>
      'Twoja lista znajomych lub lista tej osoby jest pełna. Usuń kogoś i spróbuj ponownie.';

  @override
  String get addFriendSendFailedTitle =>
      'Nie udało się wysłać zaproszenia do znajomych';

  @override
  String get addFriendSendFailedMessage =>
      'Nie udało się wysłać zaproszenia do znajomych. Spróbuj ponownie.';

  @override
  String get userTagBot => 'BOT';

  @override
  String get userTagSystem => 'System';

  @override
  String get userTagOp => 'OP';

  @override
  String get emojiSearchPlaceholder => 'Znajdź emoji swoich marzeń';

  @override
  String get emojiSearchEmpty =>
      'Brak emotikon pasujących do Twojego wyszukiwania';

  @override
  String get emojiAutocompleteDefaultLabel => 'Domyślne emoji';

  @override
  String get messageEmojiTooltipHint => 'Kliknij, aby dowiedzieć się więcej';

  @override
  String emojiInfoDefaultDescription(String productName) {
    return 'To domyślna emotka w $productName.';
  }

  @override
  String get emojiInfoCustomGuildDescription =>
      'Ten emoji pochodzi z tej społeczności. Możesz go używać wszędzie.';

  @override
  String get emojiInfoCustomUnknownDescription =>
      'To jest niestandardowe emoji ze społeczności.';

  @override
  String get emojiInfoCustomInviteRequiredDescription =>
      'To jest niestandardowe emoji ze społeczności. Poproś autora o zaproszenie, aby móc używać tego emoji.';

  @override
  String get emojiInfoFromHeader => 'Ten emoji pochodzi z';

  @override
  String get emojiInfoDiscoverableCommunity => 'Widoczna w sekcji „Odkrywaj”';

  @override
  String get emojiInfoPrivateCommunity => 'Prywatna społeczność';

  @override
  String get emojiInfoVerifiedCommunity => 'Zweryfikowana społeczność';

  @override
  String get emojiInfoAddToFavorites => 'Dodaj do ulubionych';

  @override
  String get emojiInfoRemoveFromFavorites => 'Usuń z ulubionych';

  @override
  String get emojiFrequentlyUsed => 'Często używane';

  @override
  String get emojiTabGifs => 'GIF-y';

  @override
  String get emojiTabMedia => 'Multimedia';

  @override
  String get emojiTabStickers => 'Naklejki';

  @override
  String get emojiTabEmojis => 'Emoji';

  @override
  String get gifPickerSearch => 'Szukaj GIF-ów';

  @override
  String get gifPickerSearchKlipy => 'Szukaj Klipy';

  @override
  String get gifPickerSearchTenor => 'Szukaj Tenor';

  @override
  String get gifPickerFavorites => 'Ulubione';

  @override
  String get gifPickerFavoritesEmptyTitle => 'Brak ulubionych GIF-ów';

  @override
  String get gifPickerFavoritesEmptyDescription =>
      'Dodaj GIF do ulubionych, aby zobaczyć go tutaj.';

  @override
  String get gifPickerTrending => 'Popularne GIF-y';

  @override
  String get gifPickerNoResultsTitle => 'Brak wyników wyszukiwania';

  @override
  String get gifPickerNoResultsDescription => 'Spróbuj innej frazy';

  @override
  String get gifPickerLoadFailedTitle => 'Nie udało się załadować GIF-ów';

  @override
  String get gifPickerLoadFailedBody =>
      'Sprawdź połączenie i spróbuj ponownie.';

  @override
  String get emojiCategoryPeople => 'Osoby';

  @override
  String get emojiCategoryNature => 'Natura';

  @override
  String get emojiCategoryFood => 'Jedzenie i picie';

  @override
  String get emojiCategoryActivity => 'Aktywności';

  @override
  String get emojiCategoryTravel => 'Podróże i miejsca';

  @override
  String get emojiCategoryObjects => 'Obiekty';

  @override
  String get emojiCategorySymbols => 'Symbole';

  @override
  String get emojiCategoryFlags => 'Flagi';

  @override
  String emojiPlutoniumUpsellText(String emojiCount, String communityCount) {
    return 'Odblokuj $emojiCount z $communityCount dzięki Plutonium.';
  }

  @override
  String get emojiPlutoniumUpsellDismiss => 'Nie pokazuj ponownie';

  @override
  String emojiPlutoniumUpsellCustomEmoji(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count niestandardowych emotikon',
      one: '1 niestandardowa emotikona',
    );
    return '$_temp0';
  }

  @override
  String emojiPlutoniumUpsellCommunity(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count społeczności',
      one: '1 społeczność',
    );
    return '$_temp0';
  }

  @override
  String get stickerPickerSearchHint => 'Znajdź idealną naklejkę';

  @override
  String get stickerPickerEmptyNoCommunitiesTitle => 'Brak dostępnych naklejek';

  @override
  String get stickerPickerEmptyNoCommunitiesBody =>
      'Dołącz do społeczności z naklejkami, aby używać ich tutaj.';

  @override
  String get stickerPickerEmptyHereTitle => 'Brak dostępnych naklejek';

  @override
  String get stickerPickerEmptyHereBody =>
      'W tej rozmowie nie ma dostępnych naklejek.';

  @override
  String get stickerPickerNoResultsTitle => 'Nie znaleziono naklejek';

  @override
  String get stickerPickerNoResultsBody =>
      'Spróbuj innego wyszukiwanego hasła.';

  @override
  String stickerPlutoniumUpsellText(
    String stickerCount,
    String communityCount,
  ) {
    return 'Odblokuj $stickerCount z $communityCount dzięki Plutonium.';
  }

  @override
  String stickerPlutoniumUpsellStickerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count naklejki',
      many: '$count naklejek',
      few: '$count naklejki',
      one: '1 naklejkę',
    );
    return '$_temp0';
  }

  @override
  String get externalLinkWarningTitle => 'Ostrzeżenie o linku zewnętrznym';

  @override
  String externalLinkWarningLeaving(String productName) {
    return 'Opuszczasz $productName';
  }

  @override
  String get externalLinkWarningDescription =>
      'Linki zewnętrzne mogą być niebezpieczne. Prosimy o ostrożność.';

  @override
  String get externalLinkWarningDestinationUrl => 'Docelowy adres URL:';

  @override
  String get externalLinksSectionTitle => 'Linki zewnętrzne';

  @override
  String get externalLinksSectionDescription =>
      'Skonfiguruj sposób obsługi ostrzeżeń o linkach zewnętrznych.';

  @override
  String get externalLinkWarningTrustPrefix => 'Zawsze ufaj ';

  @override
  String get externalLinkWarningTrustSuffix =>
      ' — pomiń to ostrzeżenie następnym razem';

  @override
  String get externalLinkVisitSite => 'Odwiedź stronę';

  @override
  String get externalLinkTrustAllLabel => 'Zawsze ufaj linkom zewnętrznym';

  @override
  String get externalLinkStripTrackingLabel =>
      'Usuwaj parametry śledzenia z adresów URL';

  @override
  String get externalLinkStripTrackingDescription =>
      'Automatycznie usuwaj parametry śledzenia (takie jak utm_source, fbclid, gclid) z adresów URL w wysyłanych wiadomościach. Link zostanie oczyszczony, zanim dotrze do odbiorcy.';

  @override
  String get externalLinkTrustAllConfirmTitle =>
      'Ufać wszystkim linkom zewnętrznym?';

  @override
  String get externalLinkTrustAllConfirmDescription =>
      'Spowoduje to zaufanie do wszystkich linków zewnętrznych i pominięcie ostrzeżenia dla każdej domeny. Twoje istniejące zaufane domeny zostaną zastąpione. Jest to mniej bezpieczne.';

  @override
  String get externalLinkTrustAllConfirmAction => 'Zaufaj wszystkim';

  @override
  String get externalLinkStopTrustingAllTitle =>
      'Przestać ufać wszystkim linkom?';

  @override
  String get externalLinkStopTrustingAllDescription =>
      'Ostrzeżenia o linkach zewnętrznych będą ponownie wyświetlane. Zaufane domeny trzeba będzie dodawać pojedynczo.';

  @override
  String get externalLinkStopTrustingAllAction =>
      'Wyłącz zaufanie do wszystkich';

  @override
  String get externalLinkTrustedAllDescription =>
      'Wszystkie linki zewnętrzne są zaufane. Ostrzeżenia nie będą wyświetlane.';

  @override
  String externalLinkTrustedDomainsDescription(int count) {
    return 'Masz $count zaufanych domen. Dodaj więcej, zaznaczając pole wyboru podczas odwiedzania linków zewnętrznych.';
  }

  @override
  String get externalLinkTrustAllDisabledDescription =>
      'Po włączeniu żadne ostrzeżenia dotyczące linków zewnętrznych nie będą wyświetlane. Jest to mniej bezpieczne.';

  @override
  String get imageFileTooLarge =>
      'Plik obrazu jest za duży. Wybierz plik mniejszy niż 10 MB.';

  @override
  String get animatedAvatarsRequirePlutonium =>
      'Animowane awatary wymagają Plutonium';

  @override
  String get animatedBannersRequirePlutonium =>
      'Animowane banery wymagają Plutonium';

  @override
  String get animatedAvifNotSupported => 'Animowane AVIF nieobsługiwane';

  @override
  String get animatedAvifNotSupportedBody =>
      'Przycinanie i obracanie animowanych plików AVIF nie jest jeszcze obsługiwane. Jeśli przejdziesz dalej, plik zostanie przesłany w oryginalnej formie.';

  @override
  String get uploadAsIs => 'Prześlij jako jest';

  @override
  String get croppingAnimatedNotSupported =>
      'Przycinanie animowanych obrazów nie jest jeszcze obsługiwane. Użyty zostanie oryginalny plik.';

  @override
  String get cropAvatar => 'Przytnij awatar';

  @override
  String get cropBanner => 'Przytnij baner';

  @override
  String get skip => 'Pomiń';

  @override
  String get crop => 'Przytnij';

  @override
  String get cropTouchHint =>
      'Uszczypnij, aby powiększyć, przeciągnij, aby przesunąć';

  @override
  String get cropMouseHint =>
      'Przeciągnij rogi, aby zmienić rozmiar, przeciągnij wewnątrz, aby przesunąć';

  @override
  String get changeYourFluxerTag => 'Zmień swoją nazwę użytkownika';

  @override
  String get fluxerTagDescriptionBase =>
      'Nazwy użytkownika mogą zawierać tylko litery (a-z, A-Z), cyfry (0-9) i podkreślenia. W nazwach użytkownika wielkość liter nie ma znaczenia.';

  @override
  String get fluxerTagDescriptionVisionary =>
      'Nazwy użytkowników mogą zawierać tylko litery (a-z, A-Z), cyfry (0-9) i podkreślenia. Nazwy użytkowników nie rozróżniają wielkości liter. Możesz wybrać dowolny dostępny 4-cyfrowy tag od #0000 do #9999.';

  @override
  String get fluxerTagDescriptionPremium =>
      'Nazwy użytkowników mogą zawierać tylko litery (a-z, A-Z), cyfry (0-9) i podkreślenia. Nazwy użytkowników nie rozróżniają wielkości liter. Możesz wybrać dowolny dostępny 4-cyfrowy tag od #0001 do #9999.';

  @override
  String validationLengthRange(int min, int max) {
    return 'Od $min do $max znaków';
  }

  @override
  String get validationAllowedChars =>
      'Tylko litery (a-z, A-Z), cyfry (0-9) i podkreślenia (_)';

  @override
  String get fluxerTagAlreadyTaken => 'Nazwa użytkownika jest już zajęta';

  @override
  String fluxerTagAlreadyTakenBody(String username, String discriminator) {
    return 'Nazwa użytkownika $username#$discriminator jest już zajęty. Kontynuowanie spowoduje automatyczne ponowne wylosowanie Twojego dyskryminatora.';
  }

  @override
  String get customTagIsTemporary => 'Niestandardowy tag jest tymczasowy';

  @override
  String customTagTemporaryBodyWithDate(String date) {
    return 'Twój niestandardowy 4-cyfrowy tag jest dostępny tylko wtedy, gdy Twoja subskrypcja Plutonium jest aktywna. Kiedy Twoja subskrypcja wygaśnie $date, Twój tag zostanie przywrócony do losowo przypisanej liczby po 3-dniowym okresie karencji.';
  }

  @override
  String get customTagTemporaryBody =>
      'Twój niestandardowy 4-cyfrowy tag jest dostępny tylko przez czas trwania aktywnej subskrypcji Plutonium. Po wygaśnięciu subskrypcji, po 3-dniowym okresie karencji, Twój tag zostanie zastąpiony losowo przypisanym numerem.';

  @override
  String get iUnderstandContinue => 'Rozumiem, kontynuuj';

  @override
  String get premiumWarningPendingDiscriminator =>
      'Jeśli zapiszesz ten Nazwa użytkownika, Twój niestandardowy 4-cyfrowy tag zostanie zastąpiony losowym numerem po zakończeniu subskrypcji Plutonium. Jeśli Twoja subskrypcja nie zostanie odnowiona, będziesz mieć 3-dniowy okres karencji, zanim tag się zmieni.';

  @override
  String premiumWarningActiveDiscriminator(String discriminator) {
    return 'Twój niestandardowy 4-cyfrowy tag (#$discriminator) jest aktywny podczas trwania subskrypcji Plutonium. Jeśli Twoja subskrypcja wygaśnie lub nie zostanie odnowiona po 3-dniowym okresie karencji, Twój tag zostanie zastąpiony losowym numerem.';
  }

  @override
  String get premiumUpsellCustomizeTag =>
      'Dostosuj swój 4-cyfrowy tag lub zachowaj go podczas zmiany nazwy użytkownika';

  @override
  String get fluxerTagUpdated => 'Nazwa użytkownika zaktualizowana';

  @override
  String get fluxerTagUpdateFailed =>
      'Nie udało się zaktualizować Nazwa użytkownika. Spróbuj ponownie.';

  @override
  String get continueAction => 'Dalej';

  @override
  String get profileCustomizationTitle => 'Dostosowywanie profilu';

  @override
  String get profileCustomizationDescription =>
      'Edytuj wygląd swojego profilu i zobacz podgląd na żywo';

  @override
  String get usernameLabel => 'Nazwa użytkownika';

  @override
  String get claimAccountToChangeFluxerTag =>
      'Dokończ rejestrację konta, aby zmienić nazwę użytkownika';

  @override
  String get changeFluxerTag => 'Zmień nazwę użytkownika';

  @override
  String customizeTagWithPlutoniumTooltip(String discriminator) {
    return 'Dostosuj swój 4-cyfrowy tag (#$discriminator) do swoich potrzeb dzięki Plutonium';
  }

  @override
  String get changeUsernameAndTagHint =>
      'Zmień swoją nazwę użytkownika i 4-cyfrowy tag';

  @override
  String customTagSubscriptionWarning(String discriminator) {
    return 'Twój niestandardowy tag (#$discriminator) jest powiązany z Twoją subskrypcją Plutonium i po jej wygaśnięciu zostanie zastąpiony losowym tagiem.';
  }

  @override
  String get displayNameLabel => 'Nazwa wyświetlana';

  @override
  String get pronounsLabel => 'Zaimki';

  @override
  String get avatarLabel => 'Awatar';

  @override
  String get changeAvatar => 'Zmień awatar';

  @override
  String get removeAvatar => 'Usuń awatar';

  @override
  String get avatarDescription =>
      'PNG, JPEG, WebP, GIF. Maks. 10 MB. Zalecane: 512×512 px';

  @override
  String get bannerLabel => 'Baner';

  @override
  String get changeBanner => 'Zmień baner';

  @override
  String get removeBanner => 'Usuń baner';

  @override
  String get bannerDescription =>
      'PNG, JPEG, WebP, GIF. Maks. 10 MB. Minimum: 960×540 px (16:9)';

  @override
  String get accentColorLabel => 'Kolor akcentu';

  @override
  String get accentColorDescription =>
      'Dostosowuje kolor obramowania i banera na Twoim profilu';

  @override
  String get aboutMeLabel => 'O mnie';

  @override
  String get aboutMeHelperText =>
      'Możesz używać linków, emoji i formatowania Markdown.';

  @override
  String get aboutMePlaceholder =>
      'Doktorze, jestem z przyszłości. Przybyłem tu wehikułem czasu, który wynalazłeś. Teraz potrzebuję Twojej pomocy, żeby wrócić do roku 1985.';

  @override
  String get emojiPickerTitle => 'Emoji';

  @override
  String get profileBadgesSettingsTitle => 'Odznaki';

  @override
  String get profileBadgesSettingsDescription =>
      'Wybierz, które odznaki inni widzą w twoim profilu.';

  @override
  String get profileBadgesSettingsEmpty => 'Nie masz jeszcze żadnych odznak.';

  @override
  String get profileBadgesSettingsLoadFailed =>
      'Nie udało się wczytać twoich odznak.';

  @override
  String profileBadgesShowOnProfile(String badgeLabel) {
    return 'Pokaż $badgeLabel w twoim profilu';
  }

  @override
  String profileBadgesOverflowButton(int count) {
    return '+$count';
  }

  @override
  String get profileBadgesShowAllTooltip => 'Pokaż wszystkie odznaki';

  @override
  String profileBadgesShowAllSemantic(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count odznaki więcej, pokaż wszystkie',
      many: '+$count odznak więcej, pokaż wszystkie',
      few: '+$count odznaki więcej, pokaż wszystkie',
      one: '+$count odznaka więcej, pokaż wszystkie',
    );
    return '$_temp0';
  }

  @override
  String get profileBadgesVisionaryNumberNote =>
      'Widoczne tylko wtedy, gdy twoja odznaka Visionary jest widoczna i nie jest pokazywana jako subskrypcja.';

  @override
  String get plutoniumBadgePrivacyTitle => 'Prywatność odznaki Plutonium';

  @override
  String get plutoniumBadgePrivacyDescription =>
      'Kontroluj, jak Twoja odznaka Plutonium jest wyświetlana innym';

  @override
  String get hidePlutoniumBadgeLabel => 'Całkowicie ukryj odznakę Plutonium';

  @override
  String get hidePlutoniumBadgeDescription =>
      'Całkowicie ukryj swoją odznakę Plutonium przed innymi użytkownikami';

  @override
  String get hidePlutoniumPurchaseDate => 'Ukryj datę zakupu Plutonium';

  @override
  String hidePlutoniumPurchaseDateWithDate(String date) {
    return 'Ukryj datę zakupu Plutonium ($date)';
  }

  @override
  String get hidePurchaseDateDescription =>
      'Usuń datę pierwszego zakupu Plutonium z Twojej odznaki';

  @override
  String get maskVisionaryAsSubscription =>
      'Pokazuj Visionary jako subskrypcję';

  @override
  String get maskVisionaryDescription =>
      'Pokazuj Visionary jako zwykłą subskrypcję';

  @override
  String get hideVisionaryIdBadge => 'Ukryj odznakę Visionary ID';

  @override
  String hideVisionaryIdBadgeWithSequence(int sequence) {
    return 'Ukryj odznakę Visionary ID (#$sequence)';
  }

  @override
  String get hideVisionaryIdDescription => 'Usuń swoją odznakę Visionary ID';

  @override
  String get operatorPassName => 'Operator Pass';

  @override
  String operatorPassSince(String since) {
    return 'Operator Pass od $since';
  }

  @override
  String get operatorPassShowBadgeOnProfile => 'Pokaż odznakę w moim profilu';

  @override
  String operatorPassHideDate(String operatorPassName) {
    return 'Ukryj, od kiedy masz $operatorPassName';
  }

  @override
  String get operatorPassHideCount =>
      'Ukryj, ile masz przepustek Operator Pass';

  @override
  String get avatarDescriptionNonPremium =>
      'JPEG, PNG, WebP. Maks. 10 MB. Zalecane: 512×512 px. Animowane awatary (GIF) wymagają Plutonium.';

  @override
  String get bannerPlutoniumUpsell =>
      'Dostosuj swój profil za pomocą statycznego lub animowanego banera, aby się wyróżniał.';

  @override
  String get getPlutonium => 'Zdobądź Plutonium';

  @override
  String get plutoniumNotAvailableTitle => 'Plutonium';

  @override
  String get plutoniumNotSoldHere =>
      'W tej wersji aplikacji nie można kupić Plutonium.';

  @override
  String get profilePreviewLabel => 'Podgląd';

  @override
  String get profilePreviewMessage => 'Wiadomość';

  @override
  String profilePreviewMemberSince(String productName) {
    return 'Członek $productName od';
  }

  @override
  String get unclaimedAccountTitle => 'Konto z niedokończoną rejestracją';

  @override
  String get unclaimedAccountDescription =>
      'Twoje konto nie zostało jeszcze odebrane. Bez adresu e-mail i hasła możesz stracić dostęp. Odbierz swoje konto teraz, aby je zabezpieczyć.';

  @override
  String get claimAccount => 'Dokończ rejestrację konta';

  @override
  String get profileTypeLabel => 'Typ profilu';

  @override
  String get profileTypeGlobal => 'Profil globalny';

  @override
  String get profileTypeGuildDescription =>
      'Edytujesz swój profil dla tej społeczności. Będzie on widoczny tylko w tej społeczności i zastąpi Twój profil globalny.';

  @override
  String get communityNicknameLabel => 'Pseudonim w społeczności';

  @override
  String get perGuildPremiumUpsellText =>
      'Dostosowywanie awatara, banera, koloru akcentu i bio dla poszczególnych społeczności wymaga Plutonium. Pseudonim i zaimki społeczności są bezpłatne dla wszystkich.';

  @override
  String get avatarModeInherit => 'Użyj profilu globalnego';

  @override
  String get avatarModeCustom => 'Użyj własnego obrazu';

  @override
  String get avatarModeUnset => 'Nie pokazuj';

  @override
  String get profileSavedToast => 'Profil zaktualizowany';

  @override
  String get sudoTitle => 'Zweryfikuj swoją tożsamość';

  @override
  String get sudoDescription => 'Ta akcja wymaga weryfikacji, aby kontynuować.';

  @override
  String get sudoAuthenticatorCode => 'Kod z aplikacji uwierzytelniającej';

  @override
  String get sudoMethodPassword => 'Hasło';

  @override
  String get sudoMethodTotp => 'Aplikacja uwierzytelniająca';

  @override
  String get sudoVerificationFailed =>
      'Weryfikacja nie powiodła się. Spróbuj ponownie.';

  @override
  String get sudoWrongPassword => 'Hasło jest nieprawidłowe. Spróbuj ponownie.';

  @override
  String get sudoEmailCodeSend => 'Wyślij mi kod e-mailem';

  @override
  String get sudoEmailCodeSent =>
      'Wysłaliśmy 6-cyfrowy kod na Twój adres e-mail.';

  @override
  String get sudoEmailCodeLabel => 'Kod z e-maila';

  @override
  String get sudoEmailCodeResend => 'Wyślij nowy kod';

  @override
  String get sudoSsoReauthHint =>
      'Zaloguj się ponownie, aby potwierdzić, że to Ty.';

  @override
  String get sudoSsoReauthButtonGeneric => 'Zaloguj się ponownie';

  @override
  String sudoSsoReauthButton(String provider) {
    return 'Zaloguj się przez $provider';
  }

  @override
  String get sudoSsoReauthWrongAccount =>
      'Zalogowano się na inne konto. Zaloguj się na konto, którego tu używasz.';

  @override
  String get sudoPasskeyUnavailable =>
      'Klucze dostępu z tej instancji nie działają w tej aplikacji. Użyj aplikacji uwierzytelniającej lub kodu zapasowego albo potwierdź w przeglądarce.';

  @override
  String get sudoPasskeyUnavailableOnLinux =>
      'Ta aplikacja nie obsługuje kluczy dostępu w systemie Linux. Potwierdź tę czynność w przeglądarce lub na innym urządzeniu.';

  @override
  String get securityAccountTitle => 'Konto';

  @override
  String get securityAccountDescription =>
      'Zarządzaj swoim adresem e-mail, hasłem i ustawieniami konta';

  @override
  String get securitySectionTitle => 'Bezpieczeństwo';

  @override
  String get securitySectionDescription =>
      'Chroń swoje konto za pomocą uwierzytelniania dwuskładnikowego i kluczy dostępu';

  @override
  String get securitySectionDescriptionNoPasskeys =>
      'Chroń swoje konto za pomocą uwierzytelniania dwuskładnikowego';

  @override
  String get securityLoginEmailSectionTitle => 'Ustawienia e-mail';

  @override
  String securityLoginEmailSectionDescription(String productName) {
    return 'Zarządzaj adresem e-mail używanym do logowania się do $productName';
  }

  @override
  String get securityLoginEmailAddressLabel => 'Adres e-mail';

  @override
  String get securityLoginNoEmailSet => 'Brak adresu e-mail';

  @override
  String get securityLoginChangeEmail => 'Zmień adres e-mail';

  @override
  String get securityLoginAddEmail => 'Dodaj adres e-mail';

  @override
  String get securityLoginReveal => 'Odkryj';

  @override
  String get securityLoginHide => 'Ukryj';

  @override
  String get securityLoginPasswordSectionTitle => 'Hasło';

  @override
  String get securityLoginPasswordSectionDescription =>
      'Zmień hasło, aby zapewnić bezpieczeństwo konta';

  @override
  String get securityLoginCurrentPasswordLabel => 'Aktualne hasło';

  @override
  String securityLoginPasswordLastChanged(String date) {
    return 'Ostatnio zmieniono: $date';
  }

  @override
  String get securityLoginPasswordNeverChanged => 'Ostatnio zmieniono: Nigdy';

  @override
  String get securityLoginNoPasswordSet => 'Brak ustawionego hasła';

  @override
  String get securityLoginChangePassword => 'Zmień hasło';

  @override
  String get securityLoginSetPassword => 'Ustaw hasło';

  @override
  String get passwordChangeTitle => 'Zmień hasło';

  @override
  String get passwordChangeIntroDescription =>
      'Wyślemy kod weryfikacyjny na Twój adres e-mail, aby potwierdzić Twoją tożsamość przed zmianą hasła.';

  @override
  String get passwordChangeStart => 'Rozpocznij';

  @override
  String get passwordChangeVerifyTitle => 'Zweryfikuj swój adres e-mail';

  @override
  String get passwordChangeVerifyDescription =>
      'Wprowadź kod weryfikacyjny wysłany na Twój adres e-mail.';

  @override
  String get passwordChangeVerificationCode => 'Kod weryfikacyjny';

  @override
  String get passwordChangeVerify => 'Zweryfikuj';

  @override
  String get passwordChangeNewPasswordTitle => 'Ustaw nowe hasło';

  @override
  String get passwordChangeNewPasswordDescription =>
      'Wprowadź poniżej nowe hasło.';

  @override
  String get passwordChangeNewPassword => 'Nowe hasło';

  @override
  String get passwordChangeConfirmPassword => 'Potwierdź nowe hasło';

  @override
  String get passwordChangeSubmit => 'Zmień hasło';

  @override
  String get passwordChangeSuccess => 'Hasło zmienione';

  @override
  String get passwordChangePasswordsDoNotMatch => 'Hasła nie są zgodne';

  @override
  String get passwordChangeInvalidCode => 'Nieprawidłowy lub wygasły kod';

  @override
  String get emailChangeTitle => 'Zmień adres e-mail';

  @override
  String get emailChangeIntroDescription =>
      'Wyślemy kody weryfikacyjne, aby potwierdzić Twoją tożsamość przed zmianą adresu e-mail.';

  @override
  String get emailChangeStart => 'Rozpocznij';

  @override
  String get emailChangeVerifyOriginalTitle => 'Zweryfikuj bieżący e-mail';

  @override
  String get emailChangeVerifyOriginalDescription =>
      'Wpisz kod weryfikacyjny wysłany na Twój bieżący adres e-mail.';

  @override
  String get emailChangeNewEmailTitle => 'Wprowadź nowy adres e-mail';

  @override
  String get emailChangeNewEmailDescription =>
      'Wpisz nowy adres e-mail, którego chcesz użyć.';

  @override
  String get emailChangeNewEmailLabel => 'Nowy e-mail';

  @override
  String get emailChangeNewEmailSubmit => 'Wyślij kod weryfikacyjny';

  @override
  String get emailChangeVerifyNewTitle => 'Zweryfikuj nowy e-mail';

  @override
  String get emailChangeVerifyNewDescription =>
      'Wpisz kod weryfikacyjny wysłany na Twój nowy adres e-mail.';

  @override
  String get emailChangeSuccess => 'Adres e-mail zmieniony';

  @override
  String get emailChangeInvalidCode => 'Nieprawidłowy lub wygasły kod';

  @override
  String get resend => 'Wyślij ponownie';

  @override
  String resendCountdown(int seconds) {
    return 'Wyślij ponownie (${seconds}s)';
  }

  @override
  String get verificationCode => 'Kod weryfikacyjny';

  @override
  String get verify => 'Zweryfikuj';

  @override
  String get enable => 'Włącz';

  @override
  String get disable => 'Wyłącz';

  @override
  String get delete => 'Usuń';

  @override
  String get save => 'Zapisz';

  @override
  String get securityTfaSectionTitle => 'Uwierzytelnianie dwuskładnikowe';

  @override
  String get securityTfaSectionDescription =>
      'Dodaj dodatkową warstwę zabezpieczeń do swojego konta';

  @override
  String get securityTfaAuthenticatorApp => 'Aplikacja uwierzytelniająca';

  @override
  String get securityTfaAuthenticatorEnabled =>
      'Uwierzytelnianie dwuskładnikowe jest włączone';

  @override
  String get securityTfaAuthenticatorDisabled =>
      'Użyj aplikacji uwierzytelniającej do generowania kodów uwierzytelniania dwuskładnikowego';

  @override
  String get securityTfaBackupCodes => 'Kody zapasowe';

  @override
  String get securityTfaBackupCodesDescription =>
      'Wyświetlaj kody zapasowe do odzyskiwania konta i zarządzaj nimi';

  @override
  String get securityTfaViewCodes => 'Wyświetl kody';

  @override
  String get securityPasskeysSectionTitle => 'Klucze dostępu';

  @override
  String get securityPasskeysSectionDescription =>
      'Używaj kluczy dostępu do logowania bez hasła i uwierzytelniania dwuskładnikowego';

  @override
  String get securityPasskeysRegistered => 'Zarejestrowane klucze dostępu';

  @override
  String get securityPasskeysNone =>
      'Nie zarejestrowano żadnych kluczy dostępu';

  @override
  String securityPasskeysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'klucze dostępu',
      one: 'klucz dostępu',
    );
    return '$count $_temp0 zarejestrowane (maks. 10)';
  }

  @override
  String get securityPasskeysAdd => 'Dodaj klucz dostępu';

  @override
  String securityPasskeysAdded(String date) {
    return 'Dodano: $date';
  }

  @override
  String securityPasskeysLastUsed(String date) {
    return 'Ostatnio użyto: $date';
  }

  @override
  String get securityPasskeysRename => 'Zmień nazwę';

  @override
  String get securityPasskeysDeleteTitle => 'Usuń klucz dostępu';

  @override
  String securityPasskeysDeleteDescription(String name) {
    return 'Czy na pewno chcesz usunąć klucz dostępu „$name”?';
  }

  @override
  String get securityPasskeyNameTitle => 'Nazwij klucz dostępu';

  @override
  String get securityPasskeyNameLabel => 'Nazwa klucza dostępu';

  @override
  String get securityPasskeyNameHint =>
      'np. YubiKey, iPhone, komputer służbowy';

  @override
  String get securityClaimTitle => 'Funkcje bezpieczeństwa';

  @override
  String get securityClaimDescription =>
      'Dokończ rejestrację konta, aby uzyskać dostęp do funkcji bezpieczeństwa, takich jak uwierzytelnianie dwuskładnikowe i klucze dostępu.';

  @override
  String get securityVerifyEmailRequired =>
      'Musisz zweryfikować swój adres e-mail, zanim będziesz mógł skonfigurować uwierzytelnianie dwuskładnikowe lub klucze dostępu.';

  @override
  String get totpEnableTitle => 'Skonfiguruj aplikację uwierzytelniającą';

  @override
  String get totpEnableDescription =>
      'Zeskanuj kod QR za pomocą swojej aplikacji uwierzytelniającej, aby wygenerować kody do uwierzytelniania dwuskładnikowego.';

  @override
  String get totpEnableCodeLabel => 'Kod';

  @override
  String get totpEnableCodeHint =>
      'Wpisz 6-cyfrowy kod z aplikacji uwierzytelniającej';

  @override
  String get totpEnableSuccess =>
      'Uwierzytelnianie dwuskładnikowe zostało włączone';

  @override
  String get totpDisableTitle => 'Usuń aplikację uwierzytelniającą';

  @override
  String get totpDisableDescription =>
      'Wpisz 6-cyfrowy kod z aplikacji uwierzytelniającej, aby wyłączyć uwierzytelnianie dwuskładnikowe.';

  @override
  String get totpDisableSuccess => 'Uwierzytelnianie dwuskładnikowe wyłączone';

  @override
  String get backupCodesTitle => 'Kody zapasowe';

  @override
  String get backupCodesWarning =>
      'Jeśli stracisz dostęp do swojej aplikacji uwierzytelniającej i nie będziesz mieć tych kodów, zostaniesz na stałe zablokowany na swoim koncie. Pobierz je lub skopiuj teraz i przechowuj w bezpiecznym miejscu.';

  @override
  String get backupCodesCopy => 'Kopiuj';

  @override
  String get backupCodesCopied => 'Kody zapasowe skopiowane do schowka';

  @override
  String get backupCodesAcknowledge =>
      'Pobrałem lub skopiowałem moje kody zapasowe i przechowuję je w bezpiecznym miejscu.';

  @override
  String get backupCodesDone => 'Gotowe';

  @override
  String get dangerZoneSectionTitle => 'Strefa zagrożenia';

  @override
  String get dangerZoneSectionDescription =>
      'Nieodwracalne i destrukcyjne działania';

  @override
  String get dangerZoneDisableTitle => 'Wyłącz konto';

  @override
  String get dangerZoneDisableDescription =>
      'Tymczasowo wyłącz swoje konto. Możesz je ponownie aktywować, logując się.';

  @override
  String get dangerZoneDeleteEntryDescription =>
      'Usuń swoje konto i dane osobowe. Możesz też usunąć swoje wiadomości.';

  @override
  String get dangerZoneDeleteIntro =>
      'Twoje konto, profil i dane osobowe zostaną usunięte. Wiadomości, których nie usuniesz, pozostaną tam, gdzie je wysłano, bez Twojej nazwy i profilu.';

  @override
  String get dangerZoneDeleteMessagesLabel => 'Usuń też moje wiadomości';

  @override
  String get dangerZoneDeleteMessagesHint =>
      'Usuwa wszystkie wiadomości wysłane przez Ciebie w rozmowach prywatnych, czatach grupowych i społecznościach razem z Twoim kontem.';

  @override
  String dangerZoneDeleteExportHint(String privacyDashboard) {
    return 'Aby zachować kopię swoich danych, najpierw poproś o eksport w sekcji $privacyDashboard.';
  }

  @override
  String get dangerZoneDeleteLater => 'Usuń za 14 dni';

  @override
  String get dangerZoneDeleteLaterHint =>
      'Możesz to anulować, logując się w ciągu tych 14 dni.';

  @override
  String get dangerZoneDeleteSchedule => 'Zaplanuj usunięcie';

  @override
  String get dangerZoneDeleteScheduleHint =>
      'Twoje konto zostanie usunięte po okresie oczekiwania ustalonym przez tę instancję. Zalogowanie się wcześniej anuluje usunięcie.';

  @override
  String get dangerZoneDeleteNow => 'Usuń teraz';

  @override
  String get dangerZoneDeleteNowConfirmTitle => 'Usunąć konto teraz?';

  @override
  String get dangerZoneDeleteNowConfirmBody =>
      'Twoje konto zostanie usunięte od razu i nie będzie można go odzyskać.';

  @override
  String get dangerZoneDeleteAppStoreBilling =>
      'Twoja subskrypcja Plutonium jest rozliczana przez Apple. Usunięcie konta jej nie anuluje, więc najpierw anuluj ją w App Store.';

  @override
  String get dangerZoneDeleteGooglePlayBilling =>
      'Twoja subskrypcja Plutonium jest rozliczana przez Google Play. Usunięcie konta jej nie anuluje, więc najpierw anuluj ją w Google Play.';

  @override
  String get dangerZoneDisableConfirmDescription =>
      'Wyłączenie konta wyloguje Cię ze wszystkich sesji. Możesz ponownie aktywować konto w dowolnym momencie, logując się ponownie.';

  @override
  String get dangerZoneDeleteTitle => 'Usuń konto';

  @override
  String get dangerZoneDeleteCannotDeleteAccount => 'Nie można usunąć konta';

  @override
  String get dangerZoneDeleteOwnsCommunitiesList =>
      'Jesteś właścicielem tych społeczności. Zanim usuniesz konto, usuń każdą z nich lub przekaż ją innemu członkowi.';

  @override
  String get dangerZoneDeleteOwnedCommunitiesHelp =>
      'Stuknij społeczność, aby otworzyć jej ustawienia. Opcja „Usuń społeczność” jest na samym dole. Aby ją przekazać, otwórz „Członkowie”, stuknij członka, stuknij trzy kropki w jego profilu i wybierz „Przekaż własność”.';

  @override
  String get claimAccountTitle => 'Dokończ rejestrację swojego konta';

  @override
  String get claimAccountDescription =>
      'Dokończ rejestrację konta, dodając adres e-mail i hasło. Przed zakończeniem wyślemy kod weryfikacyjny, aby potwierdzić Twój adres e-mail.';

  @override
  String get claimAccountEmailLabel => 'E-mail';

  @override
  String get claimAccountPasswordLabel => 'Hasło';

  @override
  String get claimAccountSendCode => 'Wyślij kod';

  @override
  String get claimAccountVerifyDescription =>
      'Wpisz kod, który wysłaliśmy na Twój adres e-mail, aby go zweryfikować. Twoje hasło zostanie ustawione po potwierdzeniu kodu.';

  @override
  String get claimAccountSuccess =>
      'Rejestracja konta została pomyślnie ukończona';

  @override
  String get genericError => 'Wystąpił błąd';

  @override
  String get networkErrorMessage => 'Coś poszło nie tak. Spróbuj ponownie.';

  @override
  String get invalidCode => 'Nieprawidłowy kod';

  @override
  String relativeTimeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lat temu',
      one: 'rok temu',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count miesięcy temu',
      one: 'miesiąc temu',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dni temu',
      one: 'dzień temu',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count godzin temu',
      one: 'godzinę temu',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minut temu',
      one: 'minutę temu',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tygodni temu',
      one: '1 tydzień temu',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'za $count minut',
      one: 'za 1 minutę',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'za $count godzin',
      one: 'za godzinę',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'za $count dni',
      one: 'za 1 dzień',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'za $count tygodni',
      one: 'za tydzień',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'za $count miesięcy',
      one: 'za 1 miesiąc',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'za $count lat',
      one: 'za rok',
    );
    return '$_temp0';
  }

  @override
  String get relativeTimeJustNow => 'przed chwilą';

  @override
  String get authorizedAppsTitle => 'Autoryzowane aplikacje';

  @override
  String authorizedAppsDescription(String productName) {
    return 'Te aplikacje otrzymały dostęp do Twojego konta $productName.';
  }

  @override
  String get authorizedAppsEmptyTitle => 'Brak autoryzowanych aplikacji';

  @override
  String get authorizedAppsEmptyDescription =>
      'Nie autoryzowano żadnych aplikacji do dostępu do Twojego konta.';

  @override
  String get authorizedAppsLoadError =>
      'Nie udało się wczytać autoryzowanych aplikacji';

  @override
  String authorizedAppsAuthorizedOn(String date) {
    return 'Autoryzowano $date';
  }

  @override
  String get authorizedAppsPermissionsGranted => 'Udzielone uprawnienia';

  @override
  String get authorizedAppsRevoke => 'Cofnij';

  @override
  String get authorizedAppsRevokeTitle => 'Cofnij dostęp aplikacji';

  @override
  String authorizedAppsRevokeDescription(String appName) {
    return 'Czy na pewno chcesz cofnąć dostęp dla $appName? Ta aplikacja nie będzie już miała dostępu do Twojego konta.';
  }

  @override
  String get authorizedAppsScopeIdentify =>
      'Dostęp do podstawowych informacji profilowych (nazwa użytkownika, awatar itp.)';

  @override
  String get authorizedAppsScopeEmail => 'Wyświetl swój adres e-mail';

  @override
  String get authorizedAppsScopeGuilds =>
      'Wyświetl społeczności, do których należysz';

  @override
  String get authorizedAppsScopeConnections => 'Wyświetl połączone konta';

  @override
  String get authorizedAppsScopeBot =>
      'Dodaj bota do społeczności z żądanymi uprawnieniami';

  @override
  String get authorizedAppsScopeAdmin =>
      'Dostęp do punktów końcowych administracyjnych';

  @override
  String get applicationsTitle => 'Aplikacje';

  @override
  String get applicationsCreate => 'Utwórz aplikację';

  @override
  String get applicationsCreateSubmit => 'Utwórz';

  @override
  String get applicationsCreateClaimTooltip =>
      'Dokończ rejestrację konta, aby tworzyć aplikacje.';

  @override
  String applicationsDocsLink(String domain) {
    return 'Przeczytaj dokumentację ($domain)';
  }

  @override
  String get applicationsLoadError => 'Nie udało się załadować aplikacji';

  @override
  String get applicationsLoadErrorDescription =>
      'Sprawdź połączenie i spróbuj ponownie.';

  @override
  String get applicationsEmptyTitle => 'Brak aplikacji';

  @override
  String applicationsEmptyDescription(String apiName) {
    return 'Utwórz swoją pierwszą aplikację, aby rozpocząć korzystanie z $apiName.';
  }

  @override
  String applicationsCreated(String date) {
    return 'Utworzono $date';
  }

  @override
  String get applicationsName => 'Nazwa aplikacji';

  @override
  String get applicationsNameHint => 'Moja aplikacja';

  @override
  String get applicationsNameRequired => 'Nazwa aplikacji jest wymagana';

  @override
  String get applicationsBackToList => 'Wróć do listy';

  @override
  String get applicationsDetailLoadError =>
      'Nie udało się wczytać tej aplikacji';

  @override
  String get applicationsDetailLoadErrorDescription =>
      'Spróbuj ponownie lub wróć do listy aplikacji.';

  @override
  String get applicationsId => 'ID aplikacji';

  @override
  String get applicationsCopyId => 'Kopiuj ID';

  @override
  String get applicationsSecretsTitle => 'Sekrety i tokeny';

  @override
  String get applicationsSecretsDescription =>
      'Zachowaj je w bezpiecznym miejscu. Wygenerowanie nowych spowoduje przerwanie istniejących integracji.';

  @override
  String get applicationsClientSecret => 'Klucz tajny klienta';

  @override
  String get applicationsBotToken => 'Token bota';

  @override
  String get applicationsRegenerate => 'Wygeneruj ponownie';

  @override
  String get applicationsRegenerateClientSecretTitle =>
      'Wygenerować nowy klucz tajny klienta?';

  @override
  String get applicationsRegenerateBotTokenTitle =>
      'Wygenerować ponownie token bota?';

  @override
  String get applicationsRegenerateClientSecretDescription =>
      'Wygenerowanie nowego klucza unieważni obecny. Zaktualizuj kod, który używa starej wartości.';

  @override
  String get applicationsRegenerateBotTokenDescription =>
      'Wygenerowanie nowego tokena unieważni obecny. Zaktualizuj cały kod, który używa starej wartości.';

  @override
  String get applicationsClientSecretRegenerated =>
      'Klucz tajny klienta został wygenerowany ponownie. Zaktualizuj kod, który używa starego klucza.';

  @override
  String get applicationsBotTokenRegenerated =>
      'Token bota został wygenerowany ponownie. Zaktualizuj cały kod, który używa starego tokena.';

  @override
  String get applicationsRegenerateFailed =>
      'Nie udało się ponownie wygenerować klucza tajnego';

  @override
  String get applicationsInfoTitle => 'Informacje o aplikacji';

  @override
  String get applicationsInfoDescription =>
      'Podstawowe ustawienia i dozwolone identyfikatory URI przekierowania.';

  @override
  String get applicationsPublicBot => 'Bot publiczny';

  @override
  String get applicationsPublicBotDescription =>
      'Zezwól każdemu na zapraszanie tego bota do swoich społeczności.';

  @override
  String get applicationsRequireCodeGrant =>
      'Wymagaj przepływu OAuth2 z kodem autoryzacyjnym';

  @override
  String get applicationsRequireCodeGrantDescription =>
      'Wymaga identyfikatora URI przekierowania i kodu autoryzacji podczas zapraszania tego bota.';

  @override
  String get applicationsRedirectUris => 'URI przekierowania';

  @override
  String get applicationsAddRedirect => 'Dodaj przekierowanie';

  @override
  String get applicationsDeleteRedirect => 'Usuń URI przekierowania';

  @override
  String get applicationsBotProfileTitle => 'Profil bota';

  @override
  String get applicationsBotProfileDescription =>
      'Awatar, tag i szczegółowy profil Twojego bota.';

  @override
  String get applicationsBotAvatar => 'Awatar bota';

  @override
  String get applicationsUsernameRequired => 'Nazwa użytkownika jest wymagana';

  @override
  String get applicationsUsernameTooLong =>
      'Nazwa użytkownika może mieć maksymalnie 32 znaki';

  @override
  String get applicationsUsernameInvalid =>
      'Nazwa użytkownika może zawierać tylko litery, cyfry i podkreślenia';

  @override
  String get applicationsBotUsername => 'Nazwa użytkownika bota';

  @override
  String get applicationsDiscriminator => 'Dyskryminator';

  @override
  String get applicationsBotBio => 'Biogram bota';

  @override
  String get applicationsBotBioHint =>
      'Pomocny bot, który potrafi zdziałać cuda!';

  @override
  String get applicationsNoBotBanner => 'Brak baneru bota';

  @override
  String get applicationsFriendlyBot => 'Przyjazny bot';

  @override
  String get applicationsFriendlyBotDescription =>
      'Zezwól użytkownikom na wysyłanie temu botowi zaproszeń do znajomych, które będą wymagały ręcznego zatwierdzenia.';

  @override
  String get applicationsManualFriendApproval =>
      'Wymagaj ręcznego zatwierdzania zaproszeń do znajomych';

  @override
  String get applicationsManualFriendApprovalDescription =>
      'Zaproszenia do znajomych wysłane do tego bota wymagają ręcznego zatwierdzenia.';

  @override
  String get applicationsOauthBuilderTitle => 'Kreator adresu URL OAuth2';

  @override
  String get applicationsOauthBuilderDescription =>
      'Utwórz adres URL autoryzacji z zakresami i uprawnieniami.';

  @override
  String get applicationsScopes => 'Zakresy autoryzacji';

  @override
  String get applicationsRedirectUri => 'URI przekierowania';

  @override
  String get applicationsSelectRedirectUri => 'Wybierz URI przekierowania';

  @override
  String get applicationsRedirectRequiredCodeGrant =>
      'URI przekierowania jest wymagany, ponieważ ten bot wymaga przepływu OAuth2 z kodem autoryzacyjnym.';

  @override
  String get applicationsRedirectRequiredScopes =>
      'URI przekierowania jest wymagany, jeśli używasz zakresów autoryzacji innych niż „bot”.';

  @override
  String get applicationsBotPermissions => 'Uprawnienia bota';

  @override
  String get applicationsAuthorizeUrl => 'Adres URL autoryzacji';

  @override
  String get applicationsAuthorizeUrlPlaceholder =>
      'Wybierz zakresy autoryzacji oraz URI przekierowania, jeśli jest wymagany';

  @override
  String get applicationsCopyAuthorizeUrl => 'Kopiuj adres URL autoryzacji';

  @override
  String get applicationsCopiedUrl => 'Skopiowano adres URL do schowka';

  @override
  String get applicationsDangerTitle => 'Strefa zagrożenia';

  @override
  String get applicationsDangerSubtitle =>
      'Tej operacji nie można cofnąć. Usunięcie aplikacji spowoduje również usunięcie jej bota.';

  @override
  String get applicationsDangerHelper =>
      'Po usunięciu aplikacja i jej dane uwierzytelniające zostaną trwale usunięte.';

  @override
  String get applicationsDelete => 'Usuń aplikację';

  @override
  String applicationsDeleteConfirmDescription(String name) {
    return 'Czy na pewno chcesz usunąć $name? Tej operacji nie można cofnąć. Wszystkie powiązane dane, w tym użytkownik bota, zostaną trwale usunięte.';
  }

  @override
  String get applicationsDeleteFailed => 'Nie udało się usunąć aplikacji';

  @override
  String get applicationsUpdated => 'Aplikację pomyślnie zaktualizowano';

  @override
  String get applicationsNoChanges => 'Brak zmian do zapisania';

  @override
  String get applicationsSearchBots => 'Aplikacje i boty';

  @override
  String get applicationsSearchBotsDescription =>
      'Twórz aplikacje i boty dla swojego konta oraz zarządzaj nimi';

  @override
  String get applicationsSearchInfoDescription =>
      'Edytuj podstawowe dane aplikacji i identyfikatory URI przekierowania';

  @override
  String get applicationsSearchBotProfileDescription =>
      'Edytuj awatar, tag, biogram i baner bota oraz ustawienia zaproszeń do znajomych';

  @override
  String get applicationsSearchOauthDescription =>
      'Utwórz adres URL autoryzacji z zakresami, przekierowaniami i uprawnieniami bota';

  @override
  String get applicationsSearchSecretsDescription =>
      'Wyświetl i wygeneruj ponownie sekrety klienta i tokeny bota';

  @override
  String get applicationsSearchBotsKeyword => 'Boty';

  @override
  String get applicationsSearchDocumentation => 'Dokumentacja';

  @override
  String get blockedUsersTitle => 'Zablokowani użytkownicy';

  @override
  String get blockedUsersDescription =>
      'Zablokowani użytkownicy nie mogą wysyłać Ci zaproszeń do znajomych ani wiadomości prywatnych.';

  @override
  String get blockedUsersEmptyTitle => 'Brak zablokowanych użytkowników';

  @override
  String get blockedUsersEmptyDescription => 'Jeszcze nikogo nie zablokowano.';

  @override
  String get blockedUsersLoadError =>
      'Nie udało się załadować zablokowanych użytkowników';

  @override
  String get blockedUsersUnblock => 'Odblokuj';

  @override
  String get blockedUsersUnblockTitle => 'Odblokuj użytkownika';

  @override
  String blockedUsersUnblockDescription(String username) {
    return 'Czy na pewno chcesz odblokować $username?';
  }

  @override
  String get blockedUsersCopyTag => 'Kopiuj nazwę użytkownika';

  @override
  String get blockedUsersCopyId => 'Kopiuj ID użytkownika';

  @override
  String get userProfileLoadError => 'Nie udało się załadować profilu';

  @override
  String get userProfileLoading => 'Ładowanie profilu';

  @override
  String get userProfileRetry => 'Ponów próbę';

  @override
  String get userProfileMessage => 'Wiadomość';

  @override
  String get userProfileVoiceCall => 'Połączenie głosowe';

  @override
  String get userProfileVideoCall => 'Rozmowa wideo';

  @override
  String get userProfileEditProfile => 'Edytuj profil';

  @override
  String userProfileStaffBadgeTooltip(String productName) {
    return 'Pracownik $productName';
  }

  @override
  String userProfileCtpBadgeTooltip(String productName) {
    return 'Społeczność $productName';
  }

  @override
  String userProfilePartnerBadgeTooltip(String productName) {
    return 'Partner $productName';
  }

  @override
  String userProfileBugHunterBadgeTooltip(String productName) {
    return 'Łowca błędów $productName';
  }

  @override
  String userProfilePremiumSubscriberSinceTooltip(
    String premiumProductFullName,
    String date,
  ) {
    return 'Subskrybent $premiumProductFullName od $date';
  }

  @override
  String userProfileVisionaryBadgeTooltip(String productName) {
    return '$productName Visionary';
  }

  @override
  String userProfileVisionaryBadgeSinceTooltip(
    String productName,
    String date,
  ) {
    return 'Wizjoner $productName od $date';
  }

  @override
  String userProfileVisionaryIdTooltip(int sequence) {
    return 'ID Wizjonera #$sequence';
  }

  @override
  String userProfileMutualFriends(int count) {
    return 'Wspólni znajomi ($count)';
  }

  @override
  String userProfileMutualCommunities(int count) {
    return 'Wspólne społeczności ($count)';
  }

  @override
  String get userProfileMutualFriendsTitle => 'Wspólni znajomi';

  @override
  String get userProfileMutualCommunitiesTitle => 'Wspólne społeczności';

  @override
  String get userProfileNoMutualFriends => 'Brak wspólnych znajomych.';

  @override
  String get userProfileNoMutualCommunities =>
      'Nie znaleziono wspólnych społeczności.';

  @override
  String userProfileMutualCommunityNickname(String nickname) {
    return 'Pseudonim: $nickname';
  }

  @override
  String get userProfileOpenBlockedDmTitle => 'Otwórz rozmowę prywatną';

  @override
  String userProfileOpenBlockedDmDescription(String username) {
    return 'Zablokowałeś $username. Nie będziesz mógł wysyłać wiadomości, chyba że cofniesz blokadę.';
  }

  @override
  String get blockedUserComposerBarrierAction => 'Odblokuj';

  @override
  String get userProfileOpenDm => 'Otwórz rozmowę prywatną';

  @override
  String get userProfileNoteTitle => 'Notatka';

  @override
  String get userProfileNoteVisibility => '(widoczne tylko dla Ciebie)';

  @override
  String get userProfileNoteSave => 'Zapisz';

  @override
  String get userProfileNoteDelete => 'Usuń';

  @override
  String get userProfileMemberSince => 'Członek od';

  @override
  String get userProfileAboutMe => 'O mnie';

  @override
  String get userProfileRoles => 'Role';

  @override
  String get memberRoleAdd => 'Dodaj rolę';

  @override
  String memberRoleRemove(String roleName) {
    return 'Usuń rolę $roleName';
  }

  @override
  String get userProfileNoRolesInCommunity =>
      'Ten użytkownik nie ma żadnych ról w tej społeczności.';

  @override
  String memberRolesNoRolesYet(String rolesSettingsPath) {
    return 'Brak ról. Dodaj role w $rolesSettingsPath';
  }

  @override
  String get memberRolesNoRolesAvailable => 'Brak dostępnych ról';

  @override
  String memberRolesNoRolesAvailableDescription(String rolesSettingsPath) {
    return 'Obecnie w tej społeczności nie ma ról do przypisania, ale możesz utworzyć nową rolę w $rolesSettingsPath.';
  }

  @override
  String get guildSettingsTitle => 'Ustawienia społeczności';

  @override
  String get guildSettingsRolesTab => 'Role';

  @override
  String get memberRolesConfirmOk => 'OK';

  @override
  String get userProfileLocalTime => 'Czas lokalny';

  @override
  String get profileLocalTimeSettingsTitle => 'Lokalny czas w profilu';

  @override
  String profileLocalTimeSettingsSummary(String productName) {
    return 'Ustaw raz swoją strefę czasową, aby $productName mógł aktualizować przesunięcie względem UTC przy zmianach czasu letniego. Inne osoby widzą tylko Twoje przesunięcie względem UTC, a nie dokładny identyfikator strefy czasowej.';
  }

  @override
  String get profileLocalTimeEditButton => 'Edytuj czas lokalny profilu';

  @override
  String get profileLocalTimeTimezoneLabel => 'Strefa czasowa';

  @override
  String profileLocalTimeTimezoneHelp(String productName) {
    return 'Wybierz strefę czasową, której $productName używa do obliczenia przesunięcia względem UTC przy wyświetlaniu Twojego czasu lokalnego w profilu.';
  }

  @override
  String get profileLocalTimeSearchTimezones => 'Szukaj stref czasowych';

  @override
  String get profileLocalTimeNotSet => 'Nie ustawiono';

  @override
  String profileLocalTimePrivacyNote(
    String timezoneIdentifierExample,
    String productName,
  ) {
    return 'Inni użytkownicy widzą tylko Twoją aktualną różnicę czasu względem UTC, gdy zdecydujesz się udostępnić lokalny czas w profilu. Nie widzą dokładnego identyfikatora strefy czasowej, takiego jak $timezoneIdentifierExample. $productName przechowuje ten identyfikator tylko po to, aby różnica czasu mogła być automatycznie aktualizowana wraz ze zmianą czasu letniego.';
  }

  @override
  String get profileLocalTimePrivacyEveryone => 'Wszyscy';

  @override
  String get profileLocalTimePrivacyEveryoneDesc =>
      'Zezwól każdemu, kto może wyświetlić Twój pełny profil, na sprawdzenie Twojego czasu lokalnego';

  @override
  String get profileLocalTimePrivacyFriends => 'Znajomi';

  @override
  String get profileLocalTimePrivacyFriendsDesc =>
      'Zezwól znajomym na sprawdzenie Twojego czasu lokalnego';

  @override
  String get profileLocalTimePrivacyCommunityMembers =>
      'Członkowie społeczności';

  @override
  String get profileLocalTimePrivacyCommunityMembersDesc =>
      'Zezwól członkom społeczności, do których należysz, na sprawdzenie Twojego czasu lokalnego';

  @override
  String get userProfileSameTimeAsYou => 'Taka sama godzina jak u Ciebie';

  @override
  String userProfileTimeAheadOfYou(String duration) {
    return '$duration później niż u Ciebie';
  }

  @override
  String userProfileTimeBehindYou(String duration) {
    return '$duration wcześniej niż u Ciebie';
  }

  @override
  String userProfileTimezoneDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours godzin',
      one: '1 godzina',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minut',
      one: '1 minuta',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String userProfileTimezoneDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours godzin',
      one: '1 godzina',
    );
    return '$_temp0';
  }

  @override
  String userProfileTimezoneDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minut',
      one: '1 minuta',
    );
    return '$_temp0';
  }

  @override
  String get userProfileCopyUsername => 'Kopiuj nazwę użytkownika';

  @override
  String get userProfileCopyUserId => 'Kopiuj ID użytkownika';

  @override
  String get userProfileViewMainProfile => 'Wyświetl główny profil';

  @override
  String get userProfileViewCommunityProfile =>
      'Wyświetl profil w społeczności';

  @override
  String get userProfileBlockUser => 'Zablokuj użytkownika';

  @override
  String get userProfileUnblockUser => 'Odblokuj użytkownika';

  @override
  String get userProfileRemoveFriend => 'Usuń znajomego';

  @override
  String get userProfileBlockConfirmTitle => 'Zablokuj użytkownika';

  @override
  String userProfileBlockConfirmDescription(String username) {
    return 'Czy na pewno chcesz zablokować $username?';
  }

  @override
  String get userProfileUnblockConfirmTitle => 'Odblokuj użytkownika';

  @override
  String userProfileUnblockConfirmDescription(String username) {
    return 'Czy na pewno chcesz odblokować $username?';
  }

  @override
  String get userProfileRemoveFriendConfirmTitle => 'Usuń znajomego';

  @override
  String userProfileRemoveFriendConfirmDescription(String username) {
    return 'Czy na pewno chcesz usunąć $username z listy znajomych?';
  }

  @override
  String get userProfileFailedSaveNote => 'Nie udało się zapisać notatki';

  @override
  String get userProfileChangeNickname => 'Zmień pseudonim';

  @override
  String get userProfileKick => 'Wyrzuć';

  @override
  String get userProfileBan => 'Zbanuj';

  @override
  String get userProfileTimeout => 'Czasowe ograniczenie';

  @override
  String get userProfileRemoveTimeout => 'Cofnij czasowe ograniczenie';

  @override
  String get userProfileTransferOwnership => 'Przekaż własność';

  @override
  String get userProfileReportMessage => 'Zgłoś wiadomość';

  @override
  String get userProfileReportUserProfile => 'Zgłoś profil';

  @override
  String userProfileKickConfirmTitle(String username) {
    return 'Wyrzucić $username?';
  }

  @override
  String userProfileKickConfirmDescription(String username) {
    return 'Czy na pewno chcesz wyrzucić $username? Może on/ona dołączyć ponownie z nowym zaproszeniem.';
  }

  @override
  String get userProfileRemoveTimeoutConfirmTitle => 'Usunąć wyciszenie?';

  @override
  String userProfileRemoveTimeoutConfirmDescription(String username) {
    return 'Usunięcie wyciszenia pozwoli $username ponownie wysyłać wiadomości, reagować i dołączać do kanałów głosowych.';
  }

  @override
  String get userProfileTransferConfirmTitle => 'Przekazać własność?';

  @override
  String userProfileTransferConfirmDescription(String username) {
    return 'Przekazać własność tej społeczności użytkownikowi $username? Jest to nieodwracalne i stracisz wszystkie uprawnienia właściciela.';
  }

  @override
  String userProfileBanSheetTitle(String username) {
    return 'Zbanuj $username';
  }

  @override
  String get userProfileBanDurationLabel => 'Czas trwania bana';

  @override
  String get userProfileBanCustomSecondsLabel =>
      'Niestandardowy czas trwania (sekundy)';

  @override
  String userProfileBanCustomSecondsHelper(int min, int max) {
    return 'Dowolna wartość od $min do $max sekund';
  }

  @override
  String get userProfileBanDeleteHistoryLabel => 'Usuń historię wiadomości';

  @override
  String get userProfileBanDeleteNone => 'Nie usuwaj żadnych';

  @override
  String get userProfileBanDelete24h => 'Z ostatnich 24 godzin';

  @override
  String get userProfileBanDelete7d => 'Poprzednie 7 dni';

  @override
  String get userProfileBanReasonLabel => 'Powód (opcjonalnie)';

  @override
  String get userProfileBanReasonHint => 'Wpisz powód zbanowania';

  @override
  String get userProfileBanSubmit => 'Zbanuj członka';

  @override
  String userProfileTimeoutSheetTitle(String username) {
    return 'Wycisz $username';
  }

  @override
  String get userProfileTimeoutDurationLabel => 'Czas trwania ograniczenia';

  @override
  String get userProfileTimeoutSubmit => 'Wycisz członka';

  @override
  String get userProfileNicknameLabel => 'Pseudonim';

  @override
  String get userProfileNicknameHint => 'Wpisz pseudonim';

  @override
  String get userProfileNicknameSave => 'Zapisz';

  @override
  String userProfileKickSuccess(String username) {
    return 'Wyrzucono $username';
  }

  @override
  String userProfileBanSuccess(String username) {
    return 'Zbanowano $username';
  }

  @override
  String userProfileTimeoutSuccess(String username) {
    return 'Wyciszono $username';
  }

  @override
  String userProfileRemoveTimeoutSuccess(String username) {
    return 'Usunięto wyciszenie dla $username';
  }

  @override
  String get userProfileNicknameSuccess => 'Pseudonim zaktualizowany';

  @override
  String get userProfileTransferSuccess => 'Własność przeniesiona';

  @override
  String get durationPermanent => 'Na stałe';

  @override
  String get duration60Seconds => '60 sekund';

  @override
  String get duration5Minutes => '5 minut';

  @override
  String get duration10Minutes => '10 minut';

  @override
  String get duration1Hour => '1 godzina';

  @override
  String get duration12Hours => '12 godzin';

  @override
  String get duration1Day => '1 dzień';

  @override
  String get duration3Days => '3 dni';

  @override
  String get duration5Days => '5 dni';

  @override
  String get duration1Week => '1 tydzień';

  @override
  String get duration2Weeks => '2 tygodnie';

  @override
  String get duration1Month => '1 miesiąc';

  @override
  String get durationCustom => 'Niestandardowe…';

  @override
  String typingIndicatorOne(String name) {
    return 'Pisze $name...';
  }

  @override
  String typingIndicatorTwo(String name1, String name2) {
    return 'Piszą $name1 i $name2...';
  }

  @override
  String typingIndicatorThree(String name1, String name2, String name3) {
    return 'Piszą $name1, $name2 i $name3...';
  }

  @override
  String get typingIndicatorMultiple => 'Kilka osób pisze…';

  @override
  String typingIndicatorPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count osób pisze...',
      many: '$count osób pisze...',
      few: '$count osoby piszą...',
      one: '$count osoba pisze...',
    );
    return '$_temp0';
  }

  @override
  String get typingIndicatorHandful =>
      'Zbiera się garstka klawiaturowych wojowników...';

  @override
  String get typingIndicatorSymphony =>
      'Rozpoczyna się symfonia stukających klawiszy...';

  @override
  String get typingIndicatorFiesta => 'To tutaj pełnoprawna fiesta pisania';

  @override
  String get typingIndicatorApocalypse => 'Wow, to jakaś apokalipsa pisania';

  @override
  String systemJoinGladYoureHere(String username) {
    return 'Cieszymy się, że tu jesteś, $username!';
  }

  @override
  String systemJoinWelcomeMakeYourselfAtHome(String username) {
    return 'Witaj, $username! Rozgość się.';
  }

  @override
  String systemJoinHelloNiceToHaveYouHere(String username) {
    return 'Witaj, $username! Miło Cię tu widzieć.';
  }

  @override
  String systemJoinHelloJumpInWheneverYoureReady(String username) {
    return 'Witaj, $username! Dołącz, kiedy tylko zechcesz.';
  }

  @override
  String systemJoinHeyGreatToSeeYouHere(String username) {
    return 'Cześć $username, fajnie, że jesteś!';
  }

  @override
  String systemJoinHeyThereHopeYouEnjoyYourStay(String username) {
    return 'Cześć, $username! Mamy nadzieję, że Ci się spodoba.';
  }

  @override
  String systemJoinHeyWelcomeAboard(String username) {
    return 'Cześć, $username, witamy na pokładzie!';
  }

  @override
  String systemJoinGladYouMadeIt(String username) {
    return 'Cieszymy się, że do nas dołączasz, $username!';
  }

  @override
  String systemJoinWelcomeIn(String username) {
    return 'Witaj, $username!';
  }

  @override
  String systemJoinWelcome(String username) {
    return 'Witaj, $username!';
  }

  @override
  String systemJoinWelcomeWereGladYoureHere(String username) {
    return 'Witaj, $username! Cieszymy się, że tu jesteś.';
  }

  @override
  String systemJoinWelcomeHopeYouEnjoyYourTimeHere(String username) {
    return 'Witaj, $username! Mamy nadzieję, że dobrze spędzisz tu czas.';
  }

  @override
  String systemJoinWelcomeYourNextConversationStartsHere(String username) {
    return 'Witaj, $username! Twoja następna rozmowa zaczyna się tutaj.';
  }

  @override
  String systemJoinWelcomeWereHappyToHaveYouHere(String username) {
    return 'Witaj, $username. Cieszymy się, że tu jesteś.';
  }

  @override
  String systemJoinGreatToSeeYouWelcomeIn(String username) {
    return 'Miło Cię widzieć, $username! Witaj.';
  }

  @override
  String systemJoinYoureHereGoodToHaveYouWithUs(String username) {
    return 'Witaj, $username! Cieszymy się, że jesteś z nami.';
  }

  @override
  String systemJoinYouveArrivedLetsGetStarted(String username) {
    return 'Witaj, $username! Zaczynajmy.';
  }

  @override
  String get relativeTimeShortNow => 'teraz';

  @override
  String relativeTimeShortMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count min',
      one: '1 min',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count godz.',
      one: '1 godz.',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count d',
      one: '1 d',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mies.',
      one: '1 mies.',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lat',
      one: '1 rok',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesTitle => 'Moje urządzenia';

  @override
  String get linkedDevicesDescription =>
      'Zobacz wszystkie urządzenia, które są aktualnie zalogowane na Twoim koncie. Wyloguj wszystkie sesje, których nie rozpoznajesz.';

  @override
  String get linkedDevicesCurrentDevice => 'Obecne urządzenie';

  @override
  String get linkedDevicesOtherDevices => 'Inne urządzenia';

  @override
  String get linkedDevicesEnterSelection => 'Wejdź w tryb zaznaczania';

  @override
  String get linkedDevicesExitSelection => 'Wyjdź z trybu zaznaczania';

  @override
  String get linkedDevicesSelectAll => 'Zaznacz wszystko';

  @override
  String get linkedDevicesClearSelection => 'Wyczyść zaznaczenie';

  @override
  String get linkedDevicesRevokeTooltip => 'Cofnij dostęp urządzenia';

  @override
  String get linkedDevicesSignOutAll =>
      'Wyloguj się ze wszystkich innych urządzeń';

  @override
  String linkedDevicesSignOutN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wyloguj $count urządzeń',
      one: 'Wyloguj 1 urządzenie',
    );
    return '$_temp0';
  }

  @override
  String linkedDevicesSignOutSheetTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wyloguj $count urządzeń',
      one: 'Wyloguj 1 urządzenie',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetTitle =>
      'Wyloguj się ze wszystkich innych urządzeń';

  @override
  String linkedDevicesSignOutSheetDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Spowoduje to wylogowanie zaznaczonych urządzeń z Twojego konta. Będziesz musiał/a ponownie zalogować się na tych urządzeniach.',
      one:
          'Spowoduje to wylogowanie zaznaczonego urządzenia z Twojego konta. Będziesz musiał/a ponownie zalogować się na tym urządzeniu.',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetDescription =>
      'Spowoduje to wylogowanie zaznaczonych urządzeń z Twojego konta. Będziesz musiał/a ponownie zalogować się na tych urządzeniach.';

  @override
  String get linkedDevicesSignOutConfirm => 'Dalej';

  @override
  String get linkedDevicesLogoutDisclaimer =>
      'Będziesz musiał/a ponownie zalogować się na wszystkich wylogowanych urządzeniach';

  @override
  String get linkedDevicesLoadErrorTitle => 'Błąd sieci';

  @override
  String get linkedDevicesLoadErrorDescription =>
      'Mamy problem z połączeniem z kontinuum czasoprzestrzennym. Sprawdź swoje połączenie i spróbuj ponownie.';

  @override
  String linkedDevicesRevokeSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Urządzenia wylogowane',
      one: 'Urządzenie wylogowane',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesRevokeError =>
      'Nie udało się wylogować. Spróbuj ponownie.';

  @override
  String get linkedDevicesUnknownOs => 'Nieznany system operacyjny';

  @override
  String get linkedDevicesUnknownPlatform => 'Nieznana platforma';

  @override
  String get linkedDevicesViewDetails => 'Wyświetl szczegóły';

  @override
  String get linkedDevicesDetailsTitle => 'Szczegóły urządzenia';

  @override
  String get linkedDevicesDetailsDevice => 'Urządzenie';

  @override
  String get linkedDevicesDetailsClient => 'Klient';

  @override
  String get linkedDevicesDetailsLocation => 'Lokalizacja';

  @override
  String get linkedDevicesDetailsIp => 'Adres IP';

  @override
  String get linkedDevicesDetailsLastUsed => 'Ostatnio używany';

  @override
  String get linkedDevicesCurrentSession => 'Aktualna sesja';

  @override
  String get linkedDevicesUnknown => 'Nieznany';

  @override
  String get slowmodeStatusEnabled => 'Tryb wolny jest włączony';

  @override
  String slowmodeStatusActive(String remaining) {
    return 'Tryb wolny jest aktywny ($remaining)';
  }

  @override
  String slowmodeTooltipSetImmune(String durationLabel) {
    return 'Tryb wolny jest ustawiony na $durationLabel, ale Cię nie obowiązuje.';
  }

  @override
  String slowmodeTooltipSetWait(String durationLabel) {
    return 'Tryb wolny jest ustawiony na $durationLabel. Poczekaj przed wysłaniem kolejnej wiadomości.';
  }

  @override
  String slowmodeTooltipSetChannel(String durationLabel) {
    return 'Tryb wolny jest ustawiony na $durationLabel dla tego kanału.';
  }

  @override
  String slowmodeDurationSeconds(int count) {
    return '$count sek.';
  }

  @override
  String slowmodeDurationMinutes(int count) {
    return '$count min';
  }

  @override
  String slowmodeDurationHours(int count) {
    return '$count godz.';
  }

  @override
  String slowmodeDurationDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dni',
      one: '1 dzień',
    );
    return '$_temp0';
  }

  @override
  String get channelNoSendPermissionHint =>
      'Nie możesz wysyłać wiadomości na tym kanale.';

  @override
  String systemDmComposerBarrier(String productName) {
    return 'Ogłoszenia systemowe od zespołu $productName. Nie możesz tutaj odpowiadać.';
  }

  @override
  String get channelComposerBarrierGuildSendDisabled =>
      'Wysyłanie wiadomości w tej społeczności jest tymczasowo wstrzymane.';

  @override
  String get channelComposerBarrierTimedOut =>
      'Masz nałożone czasowe ograniczenie. Wysyłanie wiadomości, dodawanie reakcji i korzystanie z połączeń głosowych są zablokowane do jego wygaśnięcia.';

  @override
  String get channelComposerBarrierUnclaimedAccount =>
      'Musisz dokończyć rejestrację konta, aby wysyłać wiadomości w tej społeczności.';

  @override
  String get channelComposerBarrierUnverifiedEmail =>
      'Musisz zweryfikować swój adres e-mail, aby wysyłać wiadomości w tej społeczności.';

  @override
  String get channelComposerBarrierAccountTooNew =>
      'Twoje konto jest zbyt nowe, by wysyłać wiadomości w tej społeczności.';

  @override
  String get channelComposerBarrierNotMemberLongEnough =>
      'Nie należysz do tej społeczności wystarczająco długo, aby wysyłać wiadomości.';

  @override
  String get channelComposerBarrierVerifyEmail => 'Zweryfikuj e-mail';

  @override
  String get accountLimitedNotice =>
      'Wysyłanie wiadomości na Twoim koncie jest wstrzymane. Sprawdź e-mail i wykonaj jeden szybki krok, aby kontynuować.';

  @override
  String get messagingPausedTextDidNotGoThrough => 'Mój SMS nie dotarł';

  @override
  String messagingPausedHelpBody(String supportEmail) {
    return 'Napisz na $supportEmail, a ktoś z naszego zespołu sprawdzi Twoje konto. Możesz też odpowiedzieć na e-mail, który Ci wysłaliśmy.';
  }

  @override
  String get messagingPausedHelpCountryLabel => 'Kraj, w którym jesteś';

  @override
  String get messagingPausedHelpCopyDetails => 'Kopiuj szczegóły';

  @override
  String get messagingPausedHelpEmailSupport => 'Napisz do pomocy';

  @override
  String messagingPausedHelpAccountIdLine(String accountId) {
    return 'ID konta: $accountId';
  }

  @override
  String messagingPausedHelpUsernameLine(String username) {
    return 'Nazwa użytkownika: $username';
  }

  @override
  String messagingPausedHelpAccountCreatedLine(String createdAt) {
    return 'Konto utworzone: $createdAt';
  }

  @override
  String messagingPausedHelpCountryLine(String country) {
    return 'Kraj: $country';
  }

  @override
  String get chatAttachmentPayloadTooLarge =>
      'Te pliki są za duże, aby wysłać je razem';

  @override
  String get chatAttachmentDropToUpload => 'Upuść pliki, aby przesłać';

  @override
  String get chatAttachmentDropToSend => 'Upuść pliki, aby wysłać teraz';

  @override
  String get voiceMessageTitle => 'Wiadomość głosowa';

  @override
  String get voiceMessageHoldHint =>
      'Przytrzymaj, aby nagrać. Przeciągnij do kosza, aby usunąć, przesuń w górę, aby zablokować, lub puść, aby wysłać.';

  @override
  String get voiceMessageDiscard => 'Odrzuć wiadomość głosową';

  @override
  String get voiceMessageSend => 'Wyślij wiadomość głosową';

  @override
  String get voiceMessageMicPermissionDenied =>
      'Nie można rozpocząć nagrywania. Zezwól na dostęp do mikrofonu.';

  @override
  String get voiceMessageMicInUse =>
      'Opuść rozmowę głosową, aby nagrać wiadomość głosową.';

  @override
  String get voiceMessageRecordingFailed =>
      'Nagrywanie nie powiodło się. Spróbuj ponownie.';

  @override
  String get voiceMessageSendFailed =>
      'Nie udało się wysłać wiadomości głosowej. Spróbuj ponownie.';

  @override
  String get voiceMessagePlay => 'Odtwórz';

  @override
  String get voiceMessagePause => 'Wstrzymaj';

  @override
  String get voiceMessageSeekForward => 'Przewiń do przodu';

  @override
  String get voiceMessageSeekBackward => 'Przewiń do tyłu';

  @override
  String get chatAttachmentEditTitle => 'Edytuj załącznik';

  @override
  String get chatAttachmentFilenameLabel => 'Nazwa pliku';

  @override
  String get chatAttachmentDescriptionLabel => 'Opis';

  @override
  String get chatAttachmentDescriptionHint => 'Opcjonalny tekst alternatywny';

  @override
  String get chatAttachmentSpoilerLabel => 'Oznacz jako spoiler';

  @override
  String get chatAttachmentRemove => 'Usuń załącznik';

  @override
  String get chatAttachmentDownload => 'Pobierz';

  @override
  String get chatAttachmentDownloadedToast => 'Zapisano w zdjęciach';

  @override
  String get chatAttachmentDownloadFailedToast =>
      'Nie udało się pobrać załącznika';

  @override
  String chatAttachmentDownloadPhotosAccessToast(String productName) {
    return '$productName potrzebuje dostępu do Twojej biblioteki zdjęć, aby zapisać ten załącznik.';
  }

  @override
  String get chatAttachmentExpiredTooltip => 'Załącznik wygasł';

  @override
  String chatTextualPreviewExpandLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rozwiń ($count linii)',
      one: 'Rozwiń ($count linia)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zwiń ($count linii)',
      one: 'Zwiń ($count linia)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewExpandRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rozwiń ($count wierszy)',
      one: 'Rozwiń ($count wiersz)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zwiń ($count wierszy)',
      one: 'Zwiń ($count wiersz)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... (pozostało $count linii)',
      one: '... (pozostała $count linia)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... (pozostało $count wierszy)',
      many: '... (pozostało $count wierszy)',
      few: '... (pozostały $count wiersze)',
      one: '... (pozostał $count wiersz)',
    );
    return '$_temp0';
  }

  @override
  String get chatTextualPreviewViewWholeFile => 'Wyświetl cały plik';

  @override
  String get chatTextualPreviewChangeLanguage => 'Zmień język';

  @override
  String get chatTextualPreviewSearchLanguage => 'Szukaj języka…';

  @override
  String get chatTextualPreviewSyntaxHighlighting => 'Podświetlanie składni';

  @override
  String get chatTextualPreviewNoLanguagesFound => 'Brak wyników';

  @override
  String get chatTextualPreviewMoreOptions => 'Więcej opcji';

  @override
  String get chatTextualPreviewWrapText => 'Zawijaj tekst';

  @override
  String chatTextualPreviewSizeError(int previewLimitKb) {
    return 'Plik jest za duży do podglądu w tekście (limit $previewLimitKb KB).';
  }

  @override
  String get chatTextualPreviewLoadError => 'Nie można załadować podglądu.';

  @override
  String get chatTextualPreviewLanguagePlaintext => 'Zwykły tekst';

  @override
  String get chatTextualPreviewCopy => 'Kopiuj';

  @override
  String get chatAttachmentSourceGallery => 'Galeria';

  @override
  String get chatAttachmentSourceCamera => 'Kamera';

  @override
  String get chatAttachmentSourceBrowse => 'Przeglądaj pliki';

  @override
  String get chatAttachmentSpoiler => 'Spoiler';

  @override
  String get chatMediaSpoilerOverlayLabel => 'SPOILER';

  @override
  String get chatMediaSpoilerRevealLabel => 'Odkryj spoiler';

  @override
  String get matureMediaRevealButton => 'Odkryj';

  @override
  String get matureMediaRevealLabel => 'Odkryj multimedia wrażliwe';

  @override
  String get matureMediaAppLockedLabel =>
      'Multimedia wrażliwe są ukryte na iPhonie i iPadzie.';

  @override
  String get matureMediaMinorLockedLabel =>
      'Multimedia wrażliwe są ukryte dla Twojego konta.';

  @override
  String get matureContentTitle => 'Treści dla dorosłych';

  @override
  String get matureCommunityTitle => 'Społeczność dla dorosłych';

  @override
  String get matureCategoryTitle => 'Kategoria dla dorosłych';

  @override
  String get matureChannelTitle => 'Kanał dla dorosłych';

  @override
  String get communityContentWarningTitle =>
      'Ostrzeżenie o treściach społeczności';

  @override
  String get categoryContentWarningTitle =>
      'Ostrzeżenie o treściach w kategorii';

  @override
  String get channelContentWarningTitle => 'Ostrzeżenie o treściach w kanale';

  @override
  String get defaultContentWarningBody => 'Zawiera treści wrażliwe.';

  @override
  String get matureCommunityBody =>
      'Ta społeczność jest oznaczona jako zawierająca treści dla dorosłych i może zawierać materiały nieodpowiednie dla niektórych użytkowników.';

  @override
  String get matureCategoryBody =>
      'Ta kategoria jest oznaczona jako zawierająca treści dla dorosłych i może zawierać materiały nieodpowiednie dla niektórych użytkowników.';

  @override
  String get matureChannelBody =>
      'Ten kanał jest oznaczony jako zawierający treści dla dorosłych i może zawierać materiały nieodpowiednie dla niektórych użytkowników.';

  @override
  String get matureVoiceChannelBody =>
      'Ten kanał głosowy jest oznaczony jako zawierający treści dla dorosłych i może zawierać materiały nieodpowiednie dla niektórych użytkowników.';

  @override
  String get matureLinkChannelBody =>
      'Ten kanał z linkami jest oznaczony jako zawierający treści dla dorosłych i może otwierać materiały, które mogą być nieodpowiednie dla niektórych użytkowników.';

  @override
  String get matureCommunityUnavailableBody =>
      'Ta społeczność dla dorosłych jest niedostępna dla Twojego konta.';

  @override
  String matureContentIosWebOptInInstanceBody(String webAddress) {
    return 'Włącz społeczności i kanały z ograniczeniem wiekowym pod adresem $webAddress w przeglądarce lub w aplikacji na komputer. Do tego czasu pozostaną ukryte w aplikacji na iOS.';
  }

  @override
  String get matureCategoryUnavailableBody =>
      'Ta kategoria dla dorosłych jest niedostępna dla Twojego konta.';

  @override
  String get matureChannelUnavailableBody =>
      'Ten kanał dla dorosłych nie jest dostępny dla Twojego konta.';

  @override
  String get matureContentAppLockedBody =>
      'Treści 18+ są wyłączone na iPhonie i iPadzie. Aby wyświetlać tutaj społeczności i kanały oznaczone jako 18+, otwórz OpenPak w przeglądarce lub na komputerze, przejdź do sekcji „Prywatność” w ustawieniach i włącz opcję „Zezwól na treści 18+ na iPhonie i iPadzie”.';

  @override
  String get matureMessageHiddenPreview => 'Wiadomość na kanale 18+';

  @override
  String get ageRangeUnderMinimumTitle =>
      'OpenPak nie jest dostępny na tym koncie';

  @override
  String get ageRangeUnderMinimumBody =>
      'Przedział wiekowy udostępniony przez Twoje Apple Account to poniżej 13 lat. OpenPak jest przeznaczony wyłącznie dla osób w wieku 13 lat i starszych.';

  @override
  String get ageRangeUnderMinimumBodyGoogle =>
      'Przedział wiekowy udostępniony przez Twoje konto Google wynosi poniżej 13 lat. OpenPak jest przeznaczony wyłącznie dla osób w wieku co najmniej 13 lat.';

  @override
  String get ageRangeUnlockUnderAdult =>
      'Treści dla dorosłych pozostają wyłączone, ponieważ przedział wiekowy na Twoim koncie Apple wynosi poniżej 18 lat. Informacja o wieku pozostaje na tym urządzeniu i nie jest wysyłana do OpenPak.';

  @override
  String get ageRangeUnlockUnderAdultGoogle =>
      'Treści dla dorosłych pozostają wyłączone, ponieważ przedział wiekowy na Twoim koncie Google wynosi poniżej 18 lat. Informacja o wieku pozostaje na tym urządzeniu i nie jest wysyłana do OpenPak.';

  @override
  String get matureMediaBlurSkipTitle =>
      'Pokazuj obrazy i filmy na kanałach 18+ bez rozmycia';

  @override
  String get matureMediaBlurSkipBody =>
      'W niektórych krajach obrazy i filmy na kanałach 18+ są domyślnie rozmyte i trzeba dotknąć każdego z nich, aby go wyświetlić. Aby to pominąć, możesz udostępnić przedział wiekowy ze swojego konta Apple. OpenPak otrzyma tę informację tylko wtedy, gdy masz co najmniej 18 lat. Przedział poniżej 18 lat pozostaje na tym urządzeniu.';

  @override
  String get matureMediaBlurSkipBodyGoogle =>
      'W niektórych krajach obrazy i filmy na kanałach 18+ są domyślnie rozmyte i trzeba dotknąć każdego z nich, aby go wyświetlić. Aby to pominąć, możesz udostępnić przedział wiekowy ze swojego konta Google. OpenPak otrzyma tę informację tylko wtedy, gdy masz co najmniej 18 lat. Przedział poniżej 18 lat pozostaje na tym urządzeniu.';

  @override
  String get matureMediaBlurSkipHelpLink =>
      'Dowiedz się więcej o treściach 18+';

  @override
  String get matureMediaBlurSkipButton => 'Udostępnij przedział wiekowy';

  @override
  String get matureMediaBlurSkipFailed =>
      'OpenPak nie mógł użyć Twojego przedziału wiekowego. Spróbuj ponownie później.';

  @override
  String get matureMediaBlurSkipSourceNotVerified =>
      'Google nie zweryfikowało wieku na Twoim koncie Google, więc OpenPak nie może użyć go do pominięcia rozmycia. Nadal możesz dotknąć każdego obrazu lub filmu, aby go wyświetlić.';

  @override
  String get matureMediaBlurSkipInstallFromPlayHint =>
      'Udostępnianie przedziału wiekowego z konta Google wymaga wersji OpenPak zainstalowanej z Google Play.';

  @override
  String get matureMediaBlurSkipFinishInPlayHint =>
      'Google Play wymaga jeszcze jednego kroku przed udostępnieniem przedziału wiekowego. Otwórz Sklep Play, aby go dokończyć, a następnie wróć i ponownie naciśnij „Udostępnij przedział wiekowy”.';

  @override
  String get communityAdultsOnlyMessage =>
      'Ta społeczność jest przeznaczona wyłącznie dla osób pełnoletnich.';

  @override
  String get ageRangeUnlockDateOfBirthRequired =>
      'Twoje konto musi mieć podaną datę urodzenia, zanim OpenPak będzie mógł użyć Twojego przedziału wiekowego.';

  @override
  String get matureContentProceedButton => 'Kontynuuj';

  @override
  String get matureContentUnderstandButton => 'Rozumiem';

  @override
  String get matureContentOpenLinkButton => 'Otwórz link';

  @override
  String get sensitiveContentFriendDmLabel =>
      'Wiadomości prywatne od znajomych';

  @override
  String get sensitiveContentNonFriendDmLabel =>
      'Wiadomości prywatne od innych osób';

  @override
  String get sensitiveContentGuildLabel => 'Wiadomości w kanałach społeczności';

  @override
  String get sensitiveContentFilterShow => 'Pokaż';

  @override
  String get sensitiveContentFilterBlur => 'Rozmyj';

  @override
  String get sensitiveContentFilterBlock => 'Zablokuj';

  @override
  String get sensitiveContentResetButton => 'Resetuj';

  @override
  String get sensitiveContentSaveButton => 'Zapisz';

  @override
  String get sensitiveContentAppLockedHint =>
      'Aby wybrać tutaj opcję „Pokaż”, otwórz OpenPak w przeglądarce lub na komputerze, przejdź do sekcji „Prywatność” w ustawieniach i włącz opcję „Zezwól na treści 18+ na iPhonie i iPadzie”.';

  @override
  String chatUploadingAttachmentsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plików',
      one: '1 pliku',
    );
    return 'Przesyłanie $_temp0';
  }

  @override
  String chatAttachmentExpiresOn(String date) {
    return 'Wygasa $date';
  }

  @override
  String chatAttachmentExpiresBetween(String start, String end) {
    return 'Wygasa między $start a $end';
  }

  @override
  String get connectionsTitle => 'Połączenia';

  @override
  String connectionsDescription(String productName) {
    return 'Połącz zewnętrzne konta i domeny z profilem $productName. Zweryfikowane połączenia będą widoczne w Twoim profilu dla innych.';
  }

  @override
  String get connectionsEmptyTitle => 'Brak połączeń';

  @override
  String get connectionsEmptyDescriptionBluesky =>
      'Połącz swoje konto Bluesky lub zweryfikuj własność domeny, aby wyświetlić je w profilu.';

  @override
  String get connectionsEmptyDescriptionDomainOnly =>
      'Zweryfikuj własność domeny, aby wyświetlić ją w profilu.';

  @override
  String get connectionsAddBluesky => 'Bluesky';

  @override
  String get connectionsAddDomain => 'Domena';

  @override
  String get connectionsAddBlueskyAriaLabel => 'Dodaj połączenie Bluesky';

  @override
  String get connectionsAddDomainAriaLabel => 'Dodaj połączenie z domeną';

  @override
  String get connectionEdit => 'Edytuj';

  @override
  String get connectionRemove => 'Usuń';

  @override
  String get connectionVerifiedLabel => 'To połączenie zostało zweryfikowane.';

  @override
  String get connectionUnverifiedLabel =>
      'To połączenie nie zostało zweryfikowane.';

  @override
  String get connectionAddTitle => 'Dodaj połączenie';

  @override
  String get connectionTypeLabel => 'Typ połączenia';

  @override
  String get connectionHandleLabel => 'Nazwa użytkownika';

  @override
  String get connectionDomainLabel => 'Domena';

  @override
  String get connectionHandlePlaceholder => 'username.bsky.social';

  @override
  String get connectionDomainPlaceholder => 'example.com';

  @override
  String get connectionAlreadyExists => 'Masz już to połączenie.';

  @override
  String get connectionConnectBluesky => 'Połącz z Bluesky';

  @override
  String get connectionContinue => 'Dalej';

  @override
  String get connectionVerifyTitle => 'Zweryfikuj połączenie';

  @override
  String get connectionVerifyInstructions =>
      'Użyj poniższego rekordu, aby udowodnić własność domeny.';

  @override
  String get connectionDnsRecordTitle => 'Rekord DNS TXT';

  @override
  String get connectionDnsHostLabel => 'Host';

  @override
  String get connectionDnsValueLabel => 'Wartość';

  @override
  String get connectionCopyHost => 'Kopiuj hosta';

  @override
  String get connectionCopyValue => 'Kopiuj wartość';

  @override
  String get connectionCopied => 'Skopiowano!';

  @override
  String get connectionTokenFileTitle => 'Udostępnij plik tokenu';

  @override
  String get connectionTokenFileDescription =>
      'Pobierz **fluxer-verification** i umieść go w folderze **.well-known**, abyśmy mogli zweryfikować domenę.';

  @override
  String get connectionTokenFileDownload => 'Pobierz fluxer-verification';

  @override
  String connectionTokenFileMeta(String dnsUrl) {
    return 'Plik zawiera token weryfikacyjny, który pobierzemy z **$dnsUrl**.';
  }

  @override
  String get connectionSaveTokenDialogTitle => 'Zapisz fluxer-verification';

  @override
  String get connectionVerifyButton => 'Zweryfikuj';

  @override
  String get connectionBack => 'Wstecz';

  @override
  String get connectionEditTitle => 'Edytuj połączenie';

  @override
  String get connectionEditDescription =>
      'Wybierz, kto może zobaczyć to połączenie w Twoim profilu.';

  @override
  String get connectionVisibilityEveryone => 'Wszyscy';

  @override
  String get connectionVisibilityEveryoneDesc =>
      'Zezwól każdemu na wyświetlanie tego połączenia w Twoim profilu';

  @override
  String get connectionVisibilityFriends => 'Znajomi';

  @override
  String get connectionVisibilityFriendsDesc =>
      'Zezwól znajomym na wyświetlanie tego połączenia';

  @override
  String get connectionVisibilityCommunityMembers => 'Członkowie społeczności';

  @override
  String get connectionVisibilityCommunityMembersDesc =>
      'Zezwól członkom społeczności, do których należysz, na wyświetlanie tego połączenia';

  @override
  String get connectionRemoveTitle => 'Usuń połączenie';

  @override
  String get connectionRemoveDescription =>
      'Czy na pewno chcesz usunąć to połączenie? Tej akcji nie można cofnąć.';

  @override
  String get connectionRemoveConfirm => 'Usuń';

  @override
  String get connectionsLoadError => 'Nie udało się załadować połączeń';

  @override
  String get connectionsReorderError =>
      'Nie udało się zaktualizować kolejności';

  @override
  String get connectionInitiateFailed =>
      'Nie udało się rozpocząć weryfikacji. Spróbuj ponownie.';

  @override
  String get connectionVerifyFailed =>
      'Nie udało się zweryfikować. Sprawdź swój rekord DNS i spróbuj ponownie.';

  @override
  String get connectionBlueskyAuthorizeFailed =>
      'Nie udało się rozpocząć autoryzacji Bluesky.';

  @override
  String get connectionUpdateFailed => 'Nie udało się zaktualizować połączenia';

  @override
  String get connectionRemoveFailed => 'Nie udało się usunąć połączenia';

  @override
  String get connectionTokenSavedToast => 'Zapisano fluxer-verification';

  @override
  String get connectionTokenSaveFailedToast => 'Nie udało się zapisać pliku';

  @override
  String get connectionEnterHandle => 'Wpisz nazwę użytkownika Bluesky.';

  @override
  String get connectionEnterDomain => 'Wpisz domenę.';

  @override
  String get connectionsEmptyDescriptionAccounts =>
      'Połącz swoje konta lub zweryfikuj własność domeny, aby wyświetlać je na swoim profilu.';

  @override
  String connectionsAddProviderAriaLabel(String providerName) {
    return 'Dodaj połączenie z $providerName';
  }

  @override
  String connectionConnectWithProvider(String providerName) {
    return 'Połącz z $providerName';
  }

  @override
  String connectionProviderInstructions(String providerName) {
    return '$providerName otworzy się w przeglądarce. Zaloguj się tam, aby połączyć konto.';
  }

  @override
  String connectionProviderAuthorizeFailed(String providerName) {
    return 'Nie udało się rozpocząć autoryzacji $providerName.';
  }

  @override
  String get connectionUnavailable => 'Już niedostępne';

  @override
  String get lookAndFeelThemeSectionTitle => 'Motyw';

  @override
  String get lookAndFeelThemeSectionDescription =>
      'Wybierz między systemowym, ciemnym, węglowym lub jasnym wyglądem.';

  @override
  String get lookAndFeelHdrSectionTitle => 'Szeroki zakres dynamiki';

  @override
  String get lookAndFeelHdrSectionDescription =>
      'Kontroluj sposób wyświetlania obrazów HDR na monitorach obsługujących HDR.';

  @override
  String get lookAndFeelHdrFullName => 'Pełny zakres dynamiki';

  @override
  String get lookAndFeelHdrFullDescription =>
      'Wyświetlaj obrazy HDR z pełną jasnością i zakresem kolorów.';

  @override
  String get lookAndFeelHdrStandardName => 'Standardowy zakres';

  @override
  String get lookAndFeelHdrStandardDescription =>
      'Mapuj obrazy HDR do standardowego zakresu, zmniejszając szczytową jasność.';

  @override
  String get lookAndFeelHdrDisplayModeLabel =>
      'Tryb wyświetlania z szerokim zakresem dynamiki';

  @override
  String get lookAndFeelThemeDark => 'Ciemny motyw';

  @override
  String get lookAndFeelThemeDarkLegacy => 'Ciemny (starszy) motyw';

  @override
  String get lookAndFeelThemeCoal => 'Węglowy motyw';

  @override
  String get lookAndFeelThemeLight => 'Jasny motyw';

  @override
  String get lookAndFeelThemeSystem => 'Motyw systemowy';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesLabel =>
      'Synchronizuj motyw na wszystkich urządzeniach';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesDescription =>
      'Gdy włączone, zmiany motywu zostaną zsynchronizowane ze wszystkimi Twoimi urządzeniami. Gdy wyłączone, to urządzenie będzie używać własnego ustawienia motywu.';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesSystemDescription =>
      'Motyw systemowy automatycznie wyłącza synchronizację, aby śledzić preferencje Twojego systemu na tym urządzeniu.';

  @override
  String get lookAndFeelUseSystemDynamicColorsLabel =>
      'Używaj kolorów Material You';

  @override
  String get lookAndFeelUseSystemDynamicColorsDescription =>
      'Dostosuj kolory motywu do kolorów systemowych urządzenia.';

  @override
  String get lookAndFeelThemeSyncFailed =>
      'Nie udało się zsynchronizować motywu z Twoim kontem. Spróbuj ponownie.';

  @override
  String get lookAndFeelThemeColorsTitle => 'Kolory motywu';

  @override
  String get lookAndFeelThemeColorsConfigureDescription =>
      'Dostosuj poszczególne kolory motywu na tym urządzeniu.';

  @override
  String lookAndFeelThemeColorsEditingMode(String mode) {
    return 'Edytujesz: $mode';
  }

  @override
  String get lookAndFeelThemeColorsSyncSectionTitle =>
      'Synchronizacja z Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioLabel =>
      'Używaj kolorów z Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioDescription =>
      'Gdy ta opcja jest włączona, zmiany kolorów wprowadzone w Theme Studio na komputerze są stosowane na tym urządzeniu. Gdy jest wyłączona, to urządzenie zachowuje własne kolory.';

  @override
  String get lookAndFeelThemeColorsSyncToStudioLabel =>
      'Wysyłaj zmiany kolorów do Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncToStudioDescription =>
      'Gdy ta opcja jest włączona, kolory zmienione tutaj są synchronizowane z Theme Studio na Twoich pozostałych urządzeniach. Gdy jest wyłączona, Theme Studio na komputerze zachowuje własne kolory.';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioOffBanner =>
      'Zmiany kolorów z Theme Studio na komputerze nie będą stosowane na tym urządzeniu.';

  @override
  String get lookAndFeelThemeColorsEssentialSectionTitle =>
      'Najważniejsze kolory';

  @override
  String get lookAndFeelThemeColorsChatBackgroundWallpaperNote =>
      'Jeśli masz ustawioną tapetę czatu, ten kolor nie będzie widoczny.';

  @override
  String lookAndFeelThemeColorsResetForMode(String mode) {
    return 'Zresetuj wszystkie kolory dla: $mode';
  }

  @override
  String get lookAndFeelThemeColorsResetConfirmTitle =>
      'Zresetować kolory motywu?';

  @override
  String lookAndFeelThemeColorsResetConfirmBody(String mode) {
    return 'Spowoduje to usunięcie Twoich własnych kolorów dla: $mode na tym urządzeniu.';
  }

  @override
  String get lookAndFeelThemeColorsGroupBrandButtons => 'Marka i przyciski';

  @override
  String get lookAndFeelThemeColorsGroupChatSurfaces => 'Czat i wiadomości';

  @override
  String get lookAndFeelThemeColorsGroupSidebars => 'Paski boczne i nawigacja';

  @override
  String get lookAndFeelThemeColorsGroupText => 'Tekst';

  @override
  String get lookAndFeelThemeColorsGroupHeaders => 'Nagłówki';

  @override
  String get lookAndFeelThemeColorsGroupStatus => 'Status';

  @override
  String get lookAndFeelThemeColorsGroupEmbedsMarkup => 'Osadzenia i wzmianki';

  @override
  String get lookAndFeelThemeColorsGroupAccentsAlerts => 'Akcenty i alerty';

  @override
  String get lookAndFeelThemeColorsGroupControls => 'Powierzchnie i kontrolki';

  @override
  String get lookAndFeelChatFontScalingTitle => 'Skalowanie czcionki czatu';

  @override
  String get lookAndFeelChatFontScalingDescription =>
      'Dostosuj rozmiar czcionki w obszarze czatu.';

  @override
  String get lookAndFeelChatFontSizeLabel => 'Rozmiar czcionki czatu';

  @override
  String get lookAndFeelAppZoomTitle => 'Poziom powiększenia aplikacji';

  @override
  String get lookAndFeelAppZoomDescription =>
      'Dostosuj poziom powiększenia aplikacji.';

  @override
  String get lookAndFeelChatWallpaperTitle => 'Tapeta czatu';

  @override
  String get lookAndFeelChatWallpaperDescription =>
      'Wybierz tło dla czatu. Pozostanie na tym urządzeniu.';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyTooltip =>
      'To ustawienie pozostaje na tym urządzeniu';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyToast =>
      'Tapeta czatu jest zapisana tylko na tym urządzeniu i nie jest synchronizowana z innymi.';

  @override
  String get lookAndFeelChatWallpaperDefaultLabel => 'Domyślne';

  @override
  String get lookAndFeelChatWallpaperCustomLabel => 'Niestandardowy obraz';

  @override
  String get lookAndFeelChatWallpaperStarfieldLabel => 'Pole gwiazd';

  @override
  String lookAndFeelChatWallpaperColorLabel(String id) {
    return 'Kolor $id';
  }

  @override
  String lookAndFeelChatWallpaperGradientLabel(String id) {
    return 'Gradient $id';
  }

  @override
  String get lookAndFeelChatWallpaperDimLabel => 'Przyciemnij tapetę';

  @override
  String get lookAndFeelChatWallpaperPickFailed =>
      'Nie udało się ustawić tego obrazu jako tapety.';

  @override
  String get lookAndFeelMessagesSectionTitle => 'Wiadomości';

  @override
  String get lookAndFeelMessagesSectionDescription =>
      'Wybierz sposób wyświetlania wiadomości na czatach.';

  @override
  String get lookAndFeelMessageGroupSpacingLabel =>
      'Odstępy między grupami wiadomości';

  @override
  String lookAndFeelMessageGroupSpacingValue(int spacing) {
    return '$spacing px';
  }

  @override
  String lookAndFeelPixelsAccessibleValue(int value) {
    return '$value pikseli';
  }

  @override
  String get lookAndFeelMessageDisplayModeLabel =>
      'Tryb wyświetlania wiadomości';

  @override
  String get lookAndFeelMessageDisplayComfyName => 'Wygodny';

  @override
  String get lookAndFeelMessageDisplayComfyDescription =>
      'Przestronny układ z wyraźnym wizualnym rozdzieleniem wiadomości.';

  @override
  String get lookAndFeelMessageDisplayDenseName => 'Zwarty';

  @override
  String get lookAndFeelMessageDisplayDenseDescription =>
      'Pozwala wyświetlić jak najwięcej wiadomości dzięki minimalnym odstępom.';

  @override
  String get lookAndFeelHideUserAvatarsLabel => 'Ukryj awatary użytkowników';

  @override
  String get lookAndFeelInterfaceTitle => 'Interfejs';

  @override
  String get lookAndFeelInterfaceDescription =>
      'Dostosuj wygląd i zachowanie interfejsu.';

  @override
  String get lookAndFeelChannelTypingIndicatorsTitle =>
      'Wskaźniki pisania na liście kanałów';

  @override
  String get lookAndFeelChannelTypingIndicatorsDescription =>
      'Wybierz, jak wskaźniki pisania pojawiają się na liście kanałów, gdy ktoś pisze na kanale.';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsName =>
      'Wskaźnik pisania + awatary';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsDescription =>
      'Pokaż wskaźnik pisania z awatarami użytkowników na liście kanałów';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyName =>
      'Tylko wskaźnik pisania';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyDescription =>
      'Pokaż tylko wskaźnik pisania bez awatarów';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenName => 'Ukryte';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenDescription =>
      'Nie pokazuj wskaźników pisania na liście kanałów';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorLabel =>
      'Pokaż pisanie na wybranym kanale';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorDescription =>
      'Gdy wyłączone (domyślnie), wskaźniki pisania nie będą pojawiać się na kanale, który aktualnie przeglądasz.';

  @override
  String get lookAndFeelTypingIndicatorPreviewChannelName => 'ogólny';

  @override
  String get lookAndFeelKeyboardHintsTitle => 'Podpowiedzi klawiaturowe';

  @override
  String get lookAndFeelKeyboardHintsDescription =>
      'Kontroluj, czy podpowiedzi skrótów klawiaturowych pojawiają się w etykietkach.';

  @override
  String get lookAndFeelHideKeyboardHintsLabel =>
      'Ukryj podpowiedzi klawiatury w etykietkach';

  @override
  String get lookAndFeelHideKeyboardHintsDescription =>
      'Gdy włączone, etykietki ze skrótami są ukryte w wyskakujących okienkach podpowiedzi.';

  @override
  String get lookAndFeelGuildSidebarTitle => 'Pasek boczny społeczności';

  @override
  String get lookAndFeelGuildSidebarDescription =>
      'Konfiguruj sposób wyświetlania wiadomości bezpośrednich na pasku bocznym społeczności.';

  @override
  String guildUnavailableOutageTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count społeczności są tymczasowo niedostępne z powodu awarii stabilizatora strumienia.',
      one:
          '1 społeczność jest tymczasowo niedostępna z powodu awarii stabilizatora strumienia.',
    );
    return '$_temp0';
  }

  @override
  String get communityTemporarilyUnavailable =>
      'Społeczność tymczasowo niedostępna';

  @override
  String get guildUnavailableDescription =>
      'Coś poszło nie tak. Pracujemy nad tym.';

  @override
  String get guildNotFoundTitle => 'To nie jest społeczność, której szukasz.';

  @override
  String get guildNotFoundDescription =>
      'Społeczność, której szukasz, mogła zostać usunięta lub możesz nie mieć do niej dostępu.';

  @override
  String guildStaffOnlyAccessibleNagbar(
    String communityName,
    String productName,
  ) {
    return 'Społeczność $communityName jest obecnie dostępna tylko dla członków zespołu $productName';
  }

  @override
  String get guildNavbarTemporarilyUnavailable => 'tymczasowo niedostępne';

  @override
  String get lookAndFeelCollapseDMsLabel => 'Zwiń DM do folderu';

  @override
  String lookAndFeelCollapseDMsDescription(String productName) {
    return 'Gdy włączone, nieprzeczytane wiadomości DM na pasku bocznym społeczności są zwijane do folderu na przycisku $productName. Kliknij przycisk $productName, będąc na stronie DM, aby rozwinąć lub zwinąć folder.';
  }

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelLabel =>
      'Otwieraj społeczności na ostatnim kanale';

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelDescription =>
      'Stuknięcie społeczności przenosi Cię bezpośrednio do ostatnio oglądanego w niej kanału. Przesuń w prawo, aby zobaczyć listę jej kanałów.';

  @override
  String get lookAndFeelChannelListSectionTitle => 'Lista kanałów';

  @override
  String get lookAndFeelChannelListSectionDescription =>
      'Kontroluj zachowanie wskaźnika nieprzeczytanych wiadomości dla wyciszonych kanałów na listach kanałów.';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsLabel =>
      'Pokaż wskaźnik nieprzeczytanych wiadomości na wyciszonych kanałach';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsDescription =>
      'Gdy włączone, wyciszone kanały pokazują wyblakły wskaźnik nieprzeczytanych po lewej stronie. Wzmianki nadal pojawiają się niezależnie od tego ustawienia.';

  @override
  String get lookAndFeelActiveNowSectionTitle => 'Aktywni teraz';

  @override
  String get lookAndFeelActiveNowSectionDescription =>
      'Kontroluj, jak funkcja Aktywni teraz pojawia się w całej aplikacji.';

  @override
  String get lookAndFeelShowActiveNowLabel =>
      'Pokaż sekcję „Aktywni teraz” na ekranie głównym';

  @override
  String get lookAndFeelShowActiveNowDescription =>
      'Pokaż sekcję „Aktywni teraz” na ekranie głównym, aby łatwiej znaleźć znajomych uczestniczących w rozmowach głosowych. Zobaczysz podgląd, informacje o kanale i jego uczestnikach oraz możliwość szybkiego dołączenia.';

  @override
  String get lookAndFeelFavoritesSectionTitle => 'Ulubione';

  @override
  String get lookAndFeelFavoritesSectionDescription =>
      'Kontroluj widoczność ulubionych w całej aplikacji.';

  @override
  String get lookAndFeelEnableFavoritesLabel => 'Włącz ulubione';

  @override
  String get lookAndFeelEnableFavoritesDescription =>
      'Gdy włączone, możesz oznaczać kanały jako ulubione, a pojawią się one w sekcji Ulubione. Gdy wyłączone, wszystkie elementy interfejsu związane z ulubionymi (przyciski, pozycje menu) zostaną ukryte. Twoje istniejące ulubione zostaną zachowane.';

  @override
  String get favoritesTitle => 'Ulubione';

  @override
  String get favoritesEmptyTitle => 'Brak ulubionych';

  @override
  String get favoritesEmptyDescription =>
      'Gwiazdkuj kanały z nagłówka czatu, aby zachować je tutaj.';

  @override
  String get favoritesWelcomeTitle => 'Witaj w ulubionych';

  @override
  String get favoritesWelcomeDescription =>
      'Twoja osobista przestrzeń do szybkiego dostępu do ulubionych kanałów, czatów i grup. Naciśnij gwiazdkę na dowolnym kanale, aby dodać go tutaj.';

  @override
  String get favoritesWelcomeTip =>
      'Nie dla Ciebie? Wyłącz to w dowolnym momencie.';

  @override
  String get favoritesDisableButton => 'Wyłącz ulubione';

  @override
  String get favoritesAddedToast => 'Dodano do ulubionych';

  @override
  String get favoritesRemovedToast => 'Usunięto z ulubionych';

  @override
  String get favoritesHiddenToast => 'Ulubione ukryte';

  @override
  String get favoritesMute => 'Wycisz ulubione';

  @override
  String get favoritesUnmute => 'Cofnij wyciszenie ulubionych';

  @override
  String get favoritesHeaderMenu => 'Menu Ulubionych';

  @override
  String get favoritesCreateCategory => 'Utwórz kategorię';

  @override
  String get favoritesCategoryNameLabel => 'Nazwa kategorii';

  @override
  String get favoritesHideMutedChannels => 'Ukryj wyciszone kanały';

  @override
  String get favoritesShowMutedChannels => 'Pokaż wyciszone kanały';

  @override
  String get favoritesSetNickname => 'Ustaw pseudonim';

  @override
  String get favoritesNicknameLabel => 'Pseudonim';

  @override
  String get favoritesSaveNickname => 'Zapisz pseudonim';

  @override
  String get favoritesMoveToCategory => 'Przenieś do kategorii';

  @override
  String get favoritesUncategorized => 'Bez kategorii';

  @override
  String get favoritesOtherCategory => 'Inne';

  @override
  String get favoritesRemoveFromFavorites => 'Usuń z ulubionych';

  @override
  String get favoritesAddToFavorites => 'Dodaj do ulubionych';

  @override
  String get favoritesAddToSavedMedia => 'Dodaj do zapisanych multimediów';

  @override
  String get favoritesRemoveFromSavedMedia => 'Usuń z zapisanych multimediów';

  @override
  String get favoritesAddToUrlOnlyGifFavorites =>
      'Dodaj do ulubionych GIF-ów (tylko URL)';

  @override
  String get favoritesRemoveFromUrlOnlyGifFavorites =>
      'Usuń z ulubionych GIF-ów zapisanych na podstawie adresu URL';

  @override
  String get savedMediaAddTitle => 'Dodaj do zapisanych multimediów';

  @override
  String get savedMediaFormNameLabel => 'Nazwa';

  @override
  String get savedMediaFormNameHint => 'Moje wspaniałe multimedia';

  @override
  String get savedMediaFormAltTextLabel => 'Tekst alternatywny';

  @override
  String get savedMediaFormAltTextHint => 'Opisz multimedia';

  @override
  String get savedMediaFormTagsLabel => 'Tagi';

  @override
  String get savedMediaFormTagsHint => 'zabawne, reakcja, praca';

  @override
  String get savedMediaSaveError =>
      'Nie udało się zaktualizować zapisanych multimediów.';

  @override
  String get savedMediaNameRequired => 'Nazwa jest wymagana.';

  @override
  String get savedMediaEdit => 'Edytuj';

  @override
  String get savedMediaEditTitle => 'Edytuj zapisane multimedia';

  @override
  String get savedMediaDeleteTitle => 'Usuń zapisane multimedia';

  @override
  String savedMediaDeleteConfirm(String name) {
    return 'Usunąć „$name” z zapisanych multimediów?';
  }

  @override
  String get savedMediaDeleteFailed =>
      'Nie udało się usunąć zapisanych multimediów.';

  @override
  String get savedMediaSearchHint => 'Szukaj zapisanych multimediów';

  @override
  String get savedMediaUnavailableTitle => 'Zapisane multimedia są niedostępne';

  @override
  String get savedMediaUnavailableBody => 'Spróbuj ponownie za chwilę.';

  @override
  String get savedMediaEmptyTitle => 'Brak zapisanych multimediów';

  @override
  String get savedMediaEmptyBody =>
      'Zapisuj multimedia z wiadomości, aby zobaczyć je tutaj.';

  @override
  String get savedMediaNoResultsTitle => 'Brak wyników';

  @override
  String get savedMediaNoResultsBody =>
      'Spróbuj innego wyszukiwanego hasła lub filtra.';

  @override
  String get savedMediaFilterAll => 'Wszystkie';

  @override
  String get savedMediaFilterImages => 'Obrazy';

  @override
  String get savedMediaFilterVideos => 'Filmy';

  @override
  String get savedMediaFilterAudio => 'Dźwięk';

  @override
  String get savedMediaFilterGifs => 'GIF-y';

  @override
  String get savedMediaGifBadge => 'GIF';

  @override
  String get gifFavoriteFirstTimeTitle =>
      'Jak mamy zapisywać Twoje ulubione GIF-y?';

  @override
  String get gifFavoriteFirstTimeDescription =>
      'Możesz zapisywać ulubione GIF-y jako ulubione tylko z linkiem lub przesłać je do zapisanych multimediów. Wybierz opcję, która najlepiej pasuje do Twojego sposobu korzystania z nich. Możesz ją zmienić w dowolnym momencie w Ustawienia > Zaawansowane > Multimedia.';

  @override
  String get gifFavoriteFirstTimeUrlOnlyDetails =>
      'Ulubione tylko z adresu URL (domyślnie): synchronizowane między urządzeniami, bez przesyłania, nie liczone do zapisanych multimediów. Oryginalne multimedia mogą zniknąć, jeśli ich host je usunie.';

  @override
  String get gifFavoriteFirstTimeSavedMediaDetails =>
      'Zapisane multimedia: przesłane, z możliwością dodawania tagów, wyszukiwania i przechowywania, ale wliczane do limitu zapisanych multimediów.';

  @override
  String get gifFavoriteFirstTimeHint => 'Zapytamy tylko raz.';

  @override
  String get gifFavoriteFirstTimeUseUrlOnly =>
      'Użyj tylko adresu URL (zalecane)';

  @override
  String get gifFavoriteFirstTimeUseSavedMedia => 'Użyj zapisanych multimediów';

  @override
  String get favoritesHideConfirmTitle => 'Ukryj ulubione';

  @override
  String get favoritesHideConfirmDescription =>
      'Spowoduje to ukrycie wszystkich elementów interfejsu związanych z Ulubionymi, w tym przycisków i pozycji menu. Twoje istniejące Ulubione zostaną zachowane i można je ponownie włączyć w dowolnym momencie w Ustawienia > Zaawansowane > Wygląd.';

  @override
  String get favoritesDirectMessageSubtitle => 'Wiadomość prywatna';

  @override
  String get messagesMediaDisplayGroupTitle => 'Wyświetlanie';

  @override
  String get messagesMediaDisplayGroupDescription =>
      'Kontroluj sposób wyświetlania wiadomości, multimediów i innych treści.';

  @override
  String get messagesMediaMediaGroupTitle => 'Multimedia';

  @override
  String get messagesMediaMediaGroupDescription =>
      'Dostosuj preferencje dotyczące rozmiaru multimediów i przycisków.';

  @override
  String get messagesMediaInputGroupTitle => 'Wprowadzanie';

  @override
  String get messagesMediaInputGroupDescription =>
      'Dostosuj ustawienia wprowadzania wiadomości.';

  @override
  String get messagesMediaSidebarGroupTitle => 'Pasek boczny';

  @override
  String get messagesMediaSidebarGroupDescription =>
      'Skonfiguruj sposób wyświetlania paska bocznego społeczności.';

  @override
  String get messagesMediaDefaultHideMutedChannelsLabel =>
      'Domyślnie ukrywaj wyciszone kanały';

  @override
  String get messagesMediaDefaultHideMutedChannelsDescription =>
      'Automatycznie ukrywaj wyciszone kanały na pasku bocznym po dołączeniu do nowych społeczności';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableTitle =>
      'Ukrywać wyciszone kanały domyślnie?';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableDescription =>
      'Kanały wyciszone w nowych społecznościach będą automatycznie ukrywane. Czy chcesz zastosować to ustawienie również do wszystkich istniejących społeczności?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableTitle =>
      'Przestać domyślnie ukrywać wyciszone kanały?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableDescription =>
      'Nowe społeczności, do których dołączysz, nie będą już automatycznie ukrywać wyciszonych kanałów. Czy chcesz również wyświetlać wyciszone kanały we wszystkich swoich istniejących społecznościach?';

  @override
  String get messagesMediaDefaultHideMutedChannelsApplyAllAction =>
      'Zastosuj do wszystkich społeczności';

  @override
  String get messagesMediaDefaultHideMutedChannelsShowAllAction =>
      'Pokaż we wszystkich społecznościach';

  @override
  String get messagesMediaDefaultHideMutedChannelsNewOnlyAction =>
      'Tylko nowe społeczności';

  @override
  String get messagesMediaDisplaySectionTitle => 'Wyświetlanie multimediów';

  @override
  String get messagesMediaDisplaySectionDescription =>
      'Kontroluj sposób wyświetlania obrazów, filmów i innych multimediów. Wszystkie multimedia są przeskalowywane i konwertowane. Bardzo duże pliki, których nie można skompresować do podglądu, nie będą osadzane niezależnie od tych ustawień.';

  @override
  String get messagesMediaDisplayInlineEmbedLabel =>
      'Po opublikowaniu jako linki do czatu';

  @override
  String messagesMediaDisplayInlineAttachmentLabel(String productName) {
    return 'Po przesłaniu bezpośrednio do $productName';
  }

  @override
  String get messagesMediaLinkPreviewsSectionTitle => 'Podglądy linków';

  @override
  String get messagesMediaLinkPreviewsSectionDescription =>
      'Kontroluj sposób podglądu linków do stron internetowych na czacie';

  @override
  String get messagesMediaLinkPreviewsToggleLabel =>
      'Pokaż osadzone treści i podglądy linków do stron';

  @override
  String get messagesMediaReactionsSectionTitle => 'Reakcje';

  @override
  String get messagesMediaReactionsSectionDescription =>
      'Konfiguruj reakcje emoji na wiadomości';

  @override
  String get messagesMediaReactionsToggleLabel =>
      'Pokazuj reakcje emoji na wiadomościach';

  @override
  String get messagesMediaSpoilersSectionTitle => 'Treść spoilera';

  @override
  String get messagesMediaSpoilersSectionDescription =>
      'Kontroluj sposób wyświetlania treści ze spoilerem';

  @override
  String get messagesMediaSpoilersRadioLabel => 'Pokaż treść ze spoilerem';

  @override
  String get messagesMediaSpoilersOnClickName => 'Po kliknięciu';

  @override
  String get messagesMediaSpoilersOnClickDescription =>
      'Pokaż ukrytą treść po kliknięciu';

  @override
  String get messagesMediaSpoilersIfModeratorName =>
      'Na kanałach, które moderuję';

  @override
  String get messagesMediaSpoilersIfModeratorDescription =>
      'Zawsze pokazuj treść ze spoilerem na kanałach, na których masz uprawnienie „Zarządzaj wiadomościami”.';

  @override
  String get messagesMediaSpoilersAlwaysName => 'Zawsze';

  @override
  String get messagesMediaSpoilersAlwaysDescription =>
      'Zawsze pokazuj treści objęte spoilerem';

  @override
  String get messagesMediaSizeSectionTitle =>
      'Preferencje rozmiaru multimediów';

  @override
  String get messagesMediaSizeSectionDescription =>
      'Dostosuj maksymalny rozmiar wyświetlania multimediów osadzonych i załączonych. Mniejsze rozmiary zajmują mniej miejsca na ekranie, a większe pokazują więcej szczegółów.';

  @override
  String get messagesMediaSizeEmbedLabel => 'Multimedia z linków (osadzone)';

  @override
  String get messagesMediaSizeAttachmentLabel => 'Przesłane załączniki';

  @override
  String get messagesMediaSizeCompactName => 'Kompaktowy (400x300)';

  @override
  String get messagesMediaSizeCompactDescription =>
      'Mniejszy rozmiar multimediów';

  @override
  String get messagesMediaSizeComfortableName => 'Wygodny (550x400)';

  @override
  String get messagesMediaSizeComfortableDescription =>
      'Większy rozmiar multimediów z większą ilością szczegółów';

  @override
  String get messagesMediaGifsSectionTitle => 'Zachowanie GIF-ów';

  @override
  String get messagesMediaGifsSectionDescription =>
      'Kontroluj sposób wstawiania GIF-ów do czatu';

  @override
  String get messagesMediaGifsAutoSendLabel =>
      'Automatycznie wysyłaj GIF-y po wybraniu';

  @override
  String get messagesMediaCameraUploadsSectionTitle => 'Przesyłanie z aparatu';

  @override
  String get messagesMediaCameraUploadsSectionDescription =>
      'Wybierz, czy zdjęcia i filmy wykonane aparatem w aplikacji mają być przechowywane na Twoim urządzeniu';

  @override
  String get messagesMediaCameraUploadsSaveToDeviceLabel =>
      'Zapisz na urządzeniu';

  @override
  String get messagesMediaAutocompleteSectionTitle =>
      'Autouzupełnianie wyrażeń (autouzupełnianie dwukropkiem)';

  @override
  String get messagesMediaAutocompleteSectionDescription =>
      'Kontroluj, co pojawia się w autouzupełnianiu wyrażeń po wpisaniu dwukropka. Dostosuj sugerowane podpowiedzi do swoich preferencji.';

  @override
  String get messagesMediaAutocompleteDefaultEmojisLabel =>
      'Pokaż domyślne emoji w autouzupełnianiu wyrażeń';

  @override
  String get messagesMediaAutocompleteCustomEmojisLabel =>
      'Pokaż niestandardowe emoji w autouzupełnianiu wyrażeń';

  @override
  String get messagesMediaAutocompleteStickersLabel =>
      'Pokaż naklejki w autouzupełnianiu wyrażeń';

  @override
  String get messagesMediaAutocompleteSavedMediaLabel =>
      'Pokaż zapisane multimedia w autouzupełnianiu wyrażeń';

  @override
  String get accessibilitySaturationTitle => 'Nasycenie';

  @override
  String get accessibilityVisualGroupTitle => 'Wygląd';

  @override
  String get accessibilityAlwaysUnderlineLinksLabel =>
      'Zawsze podkreślaj linki';

  @override
  String get accessibilityShowAltTextOnImagesLabel =>
      'Pokaż tekst alternatywny na obrazach';

  @override
  String get accessibilityShowAltTextOnImagesDescription =>
      'Wyświetlaj tekst alternatywny pod obrazami, jeśli jest dostępny.';

  @override
  String get accessibilityDimStrikethroughTextLabel =>
      'Przyciemnij przekreślony tekst';

  @override
  String get accessibilityDmMessagePreviewGroupTitle => 'Podgląd wiadomości DM';

  @override
  String get accessibilityDmMessagePreviewModeLabel =>
      'Tryb podglądu wiadomości DM';

  @override
  String get accessibilityDmMessagePreviewAllName => 'Wszystkie wiadomości';

  @override
  String get accessibilityDmMessagePreviewAllDescription =>
      'Pokazuj podglądy wiadomości we wszystkich rozmowach prywatnych';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyName =>
      'Tylko nieprzeczytane rozmowy prywatne';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyDescription =>
      'Pokazuj podglądy wiadomości tylko dla rozmów prywatnych z nieprzeczytanymi wiadomościami';

  @override
  String get accessibilityDmMessagePreviewNoneName => 'Brak';

  @override
  String get accessibilityDmMessagePreviewNoneDescription =>
      'Nie pokazuj podglądów wiadomości na liście rozmów prywatnych';

  @override
  String get accessibilityScreenReaderGroupTitle => 'Czytnik ekranu';

  @override
  String accessibilityScreenReaderGroupDescription(String productName) {
    return 'Kontroluj działanie $productName z czytnikami ekranu.';
  }

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesLabel =>
      'Ogłaszaj nowe wiadomości';

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesDescription =>
      'Czytniki ekranu będą ogłaszać nowe wiadomości, gdy tylko pojawią się w otwartym kanale. Dźwięki powiadomień pozostaną bez zmian.';

  @override
  String get accessibilityTtsGroupTitle => 'Synteza mowy';

  @override
  String get accessibilityTtsGroupDescription =>
      'Wybierz szybkość czytania tekstu.';

  @override
  String get accessibilityTtsSpeechPlaybackSpeedLabel =>
      'Szybkość odtwarzania mowy';

  @override
  String get accessibilityTtsPlaySampleLabel => 'Odtwórz próbkę';

  @override
  String get accessibilityTtsSilenceSampleLabel => 'Wycisz próbkę';

  @override
  String get accessibilityPreviewButtonLabel => 'Przycisk podglądu';

  @override
  String accessibilityPreviewLinksMessage(String linkPreviewExampleUrl) {
    return 'Tak wyglądają linki: $linkPreviewExampleUrl';
  }

  @override
  String get accessibilityPreviewUserName => 'Podgląd użytkownika';

  @override
  String get accessibilityKeyboardGroupTitle => 'Klawiatura';

  @override
  String get accessibilityShowTextareaFocusRingLabel =>
      'Pokaż ramkę fokusu w polu tekstowym czatu';

  @override
  String get accessibilityEscapeExitsKeyboardModeLabel =>
      'Naciśnięcie klawisza Esc wyłącza tryb klawiatury';

  @override
  String get accessibilityShowContextMenuShortcutsLabel =>
      'Pokaż skróty menu kontekstowego';

  @override
  String get accessibilityConfirmBeforeStartingCallsLabel =>
      'Pytaj przed rozpoczęciem połączeń';

  @override
  String get accessibilityAnimationGroupTitle => 'Animacja';

  @override
  String get accessibilityReducedMotionActiveNote =>
      'Ograniczone animacje są włączone, więc animacje treści są domyślnie wstrzymane. Nadal możesz je włączyć, aby były odtwarzane.';

  @override
  String get accessibilityPlayAnimatedEmojisLabel =>
      'Odtwarzaj animowane emoji';

  @override
  String get accessibilityAutoPlayGifsMobileLabel =>
      'Automatycznie odtwarzaj GIF-y';

  @override
  String accessibilityAutoPlayGifsDesktopLabel(String productName) {
    return 'Automatycznie odtwarzaj GIF-y, gdy aplikacja $productName jest aktywna';
  }

  @override
  String get accessibilityPlayingDespiteReducedMotion =>
      'Odtwarzanie mimo włączonego ograniczenia animacji.';

  @override
  String get accessibilityPausedEmojiByReducedMotion =>
      'Wstrzymano przez ustawienie ograniczenia animacji. Włącz, aby nadal odtwarzać animowane emoji.';

  @override
  String get accessibilityPausedGifByReducedMotion =>
      'Wstrzymano przez ustawienie ograniczenia animacji. Włącz, aby nadal odtwarzać GIF-y.';

  @override
  String get accessibilityStickerAnimationsTitle => 'Animacje naklejek';

  @override
  String get accessibilityStickerAnimationPreferenceLabel =>
      'Preferencje animacji naklejek';

  @override
  String get accessibilityStickerAlwaysAnimateName => 'Zawsze animuj';

  @override
  String get accessibilityStickerAlwaysAnimateDescription =>
      'Naklejki zawsze będą animowane';

  @override
  String get accessibilityStickerAnimateOnInteractionName =>
      'Animuj przy interakcji';

  @override
  String get accessibilityStickerAnimateOnPressDescription =>
      'Naklejki będą się animować po naciśnięciu';

  @override
  String get accessibilityStickerAnimateOnHoverDescription =>
      'Naklejki będą się animować po najechaniu na nie lub interakcji z nimi';

  @override
  String get accessibilityStickerNeverAnimateName => 'Nigdy nie animuj';

  @override
  String get accessibilityStickerNeverAnimateDescription =>
      'Naklejki nigdy się nie animują';

  @override
  String get accessibilityStickersAlwaysDespiteReducedMotion =>
      'Animacja działa zawsze, mimo włączonego ograniczenia animacji.';

  @override
  String get accessibilityStickersReducedMotionHint =>
      'Ograniczone animacje sprawiają, że naklejki animują się tylko po interakcji. Wybierz „zawsze animuj”, aby to zmienić.';

  @override
  String get accessibilityStickersDefaultsOnMobile =>
      'Domyślnie animacje są włączone przy interakcji na urządzeniach mobilnych, aby oszczędzać baterię.';

  @override
  String get accessibilityMotionGroupTitle => 'Ruch';

  @override
  String get accessibilitySyncReducedMotionWithSystemLabel =>
      'Synchronizuj ustawienie ograniczenia animacji z systemem';

  @override
  String get accessibilitySyncReducedMotionWithSystemDescription =>
      'Użyj systemowego ustawienia ograniczenia animacji na tym urządzeniu lub dostosuj je poniżej.';

  @override
  String get accessibilityReducedMotionOverrideLabel => 'Ogranicz animacje';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedLabel =>
      'Zachowaj pełną interaktywność bez fokusu';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedDescription =>
      'Utrzymuj efekty najechania i przyciski akcji wiadomości aktywne, gdy okno nie jest aktywne.';

  @override
  String get accessibilityReducedMotionOverrideSyncedDescription =>
      'Wyłącz animacje i przejścia. Obecnie sterowane ustawieniami systemowymi.';

  @override
  String get accessibilityReducedMotionOverrideManualDescription =>
      'Wyłącz animacje i przejścia w całej aplikacji.';

  @override
  String get accessibilityReducedMotionAnimationTabHint =>
      'Animowane emoji, GIF-y i naklejki pozostają pod Twoją kontrolą w karcie Animacja.';

  @override
  String get accessibilityConfirmStartCallTitle => 'Rozpocząć rozmowę?';

  @override
  String get accessibilityConfirmStartCallDescription =>
      'Czy na pewno chcesz rozpocząć to połączenie?';

  @override
  String get accessibilityConfirmStartCallConfirmLabel =>
      'Rozpocznij połączenie';

  @override
  String get accessibilityTtsSampleDescription =>
      'Posłuchaj przykładowego zdania wypowiedzianego z wybraną prędkością.';

  @override
  String get accessibilityTtsSampleText =>
      'Doktorze, jestem z przyszłości. Przybyłem tu wehikułem czasu, który pan wynalazł. Teraz potrzebuję pańskiej pomocy, żeby wrócić do roku 1985.';

  @override
  String get accessibilityTtsUnsupportedDescription =>
      'Synteza mowy jest niedostępna na tym urządzeniu.';

  @override
  String get accessibilityTtsPlaybackFailedDescription =>
      'Odtwarzanie mowy nie powiodło się. Spróbuj ponownie lub sprawdź, czy wyjście audio działa.';

  @override
  String get ttsSubstitutionUnknownUser => 'nieznany użytkownik';

  @override
  String get ttsSubstitutionUnknownRole => 'nieznana rola';

  @override
  String get ttsSubstitutionUnknownChannel => 'nieznany kanał';

  @override
  String get ttsSubstitutionCodeBlock => 'blok kodu';

  @override
  String get ttsSubstitutionSpoiler => 'spoiler';

  @override
  String ttsSubstitutionEmoji(String emojiName) {
    return 'emoji „$emojiName”';
  }

  @override
  String ttsSubstitutionSlashCommand(String commandName) {
    return 'ukośnik $commandName';
  }

  @override
  String ttsAuthorSaid(String authorName, String formatted) {
    return '$authorName mówi: $formatted';
  }

  @override
  String ttsReplyingToSaid(
    String replyAuthorName,
    String authorName,
    String formatted,
  ) {
    return 'W odpowiedzi użytkownikowi $replyAuthorName, $authorName mówi: $formatted';
  }

  @override
  String ttsAuthorDescription(String authorName, String description) {
    return '$authorName $description';
  }

  @override
  String get ttsSentSticker => 'wysłał(a) naklejkę';

  @override
  String get ttsSentAttachment => 'wysłał(a) załącznik';

  @override
  String ttsSentAttachments(int count) {
    return 'wysłano $count załączniki';
  }

  @override
  String get ttsSentEmbed => 'wysłał(a) załącznik';

  @override
  String messageScreenReaderAnnouncement(String author, String summary) {
    return '$author wysłał(a) $summary';
  }

  @override
  String get dmListSentAnAttachment => 'Wysłano załącznik';

  @override
  String systemPreviewPinnedMessage(String username) {
    return '$username: przypięto wiadomość w tym kanale.';
  }

  @override
  String systemPreviewAddedToGroup(String username, String userName) {
    return '$username: dodano $userName do grupy.';
  }

  @override
  String systemPreviewAddedSomeoneToGroup(String username) {
    return '$username: dodano kogoś do grupy.';
  }

  @override
  String systemPreviewHasLeftGroup(String username) {
    return '$username: opuszczono grupę.';
  }

  @override
  String systemPreviewRemovedFromGroup(String username, String userName) {
    return '$username: usunięto $userName z grupy.';
  }

  @override
  String systemPreviewRemovedSomeoneFromGroup(String username) {
    return '$username: usunięto kogoś z grupy.';
  }

  @override
  String systemPreviewChangedChannelNameTo(String username, String newName) {
    return '$username: zmieniono nazwę kanału na $newName.';
  }

  @override
  String systemPreviewChangedChannelName(String username) {
    return '$username: zmieniono nazwę kanału.';
  }

  @override
  String systemPreviewChangedChannelIcon(String username) {
    return '$username: zmieniono ikonę kanału.';
  }

  @override
  String systemPreviewStartedCall(String username) {
    return '$username: rozpoczęto połączenie.';
  }

  @override
  String get systemCallJoinTheCall => 'Dołącz do rozmowy';

  @override
  String systemCallStartedThatLasted(String username, String duration) {
    return '$username rozpoczął rozmowę, która trwała $duration.';
  }

  @override
  String systemCallMissedWithDuration(String username, String duration) {
    return 'Pominięto połączenie od $username, które trwało $duration.';
  }

  @override
  String systemCallMissed(String username) {
    return 'Nie odebrałeś połączenia od $username.';
  }

  @override
  String get systemCallDurationFewSeconds => 'kilka sekund';

  @override
  String get systemCallDurationMinute => 'minutę';

  @override
  String get systemCallDurationOneYear => '1 rok';

  @override
  String get systemCallDurationOneMonth => '1 miesiąc';

  @override
  String get systemCallDurationOneWeek => '1 tydzień';

  @override
  String get systemCallDurationOneDay => '1 dzień';

  @override
  String get systemCallDurationOneHour => '1 godzina';

  @override
  String systemCallDurationYears(int count) {
    return '$count lat';
  }

  @override
  String systemCallDurationMonths(int count) {
    return '$count miesięcy';
  }

  @override
  String systemCallDurationWeeks(int count) {
    return '$count tygodnie';
  }

  @override
  String systemCallDurationDays(int count) {
    return '$count dni';
  }

  @override
  String systemCallDurationHours(int count) {
    return '$count godzin';
  }

  @override
  String systemCallDurationMinutes(int count) {
    return '$count minut';
  }

  @override
  String systemUnknownMessage(String productName) {
    return 'Zaktualizuj $productName, aby wyświetlić tę wiadomość.';
  }

  @override
  String get voiceConnectionConfirmTitle =>
      'Potwierdzenie połączenia głosowego';

  @override
  String voiceConnectionConfirmDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Już jesteś połączony(a) z tym kanałem głosowym z $count innych urządzeń. Co chcesz zrobić?',
      one:
          'Już jesteś połączony(a) z tym kanałem głosowym z 1 innego urządzenia. Co chcesz zrobić?',
    );
    return '$_temp0';
  }

  @override
  String voiceConnectionConfirmLimitDescription(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other:
          'Korzystasz już ze wszystkich $limit dozwolonych połączeń dla tego kanału głosowego. Przełącz się na to urządzenie lub anuluj.',
      one:
          'Korzystasz już z jedynego dozwolonego połączenia dla tego kanału głosowego. Przełącz się na to urządzenie lub anuluj.',
    );
    return '$_temp0';
  }

  @override
  String get voiceConnectionConfirmSwitch => 'Przełącz na to urządzenie';

  @override
  String get voiceConnectionConfirmJustJoin =>
      'Po prostu dołącz (zachowaj inne połączenia)';

  @override
  String get voiceConnectionConfirmDoNothing =>
      'Nic nie rób, nie chcę dołączyć';

  @override
  String get voiceJoinFailedTitle =>
      'Nie udało się dołączyć do rozmowy głosowej';

  @override
  String get voiceMultiDeviceDisconnectFailed =>
      'Nie udało się rozłączyć Twoich innych urządzeń. Spróbuj ponownie za chwilę.';

  @override
  String get voiceChannelJoin => 'Dołącz do kanału głosowego';

  @override
  String get voiceCallJoin => 'Dołącz do rozmowy';

  @override
  String get voiceChannelJoinConnect => 'Dołącz do rozmowy głosowej';

  @override
  String get voiceChannelNoConnectPermission =>
      'Nie masz uprawnień, aby dołączyć do tego kanału głosowego';

  @override
  String get voiceChannelE2eeEncrypted =>
      'Dźwięk z mikrofonu, obraz z kamery i udostępniany ekran są szyfrowane end-to-end.';

  @override
  String get voiceCallE2eeEncrypted =>
      'Dźwięk z mikrofonu, obraz z kamery i udostępniany ekran są szyfrowane end-to-end.';

  @override
  String get voiceChannelE2eeBroken =>
      'Szyfrowanie end-to-end jest niedostępne, ponieważ uczestnik tego kanału głosowego korzysta z nieobsługiwanego klienta.';

  @override
  String get voiceCallE2eeBroken =>
      'Szyfrowanie end-to-end jest niedostępne, ponieważ uczestnik tej rozmowy korzysta z nieobsługiwanego klienta.';

  @override
  String get voiceE2eeUpdateRequired =>
      'Ten klient musi zostać zaktualizowany przed dołączeniem do tej zaszyfrowanej rozmowy.';

  @override
  String get voiceMicPublishFailedStayConnected =>
      'Nie udało się uruchomić mikrofonu. Nadal jesteś w rozmowie.';

  @override
  String get voiceChannelStatusConnecting => 'Łączenie…';

  @override
  String get voiceParticipantTooltipMobileDevice => 'Urządzenie mobilne';

  @override
  String get voiceParticipantTooltipDesktopDevice => 'Komputer';

  @override
  String get voiceParticipantTooltipCommunityMuted =>
      'Wyciszony przez społeczność';

  @override
  String get voiceParticipantTooltipMuted => 'Wyciszony';

  @override
  String get voiceParticipantTooltipCommunityDeafened =>
      'Uciszony przez społeczność';

  @override
  String get voiceParticipantTooltipDeafened => 'Dźwięk wyłączony';

  @override
  String voiceParticipantTooltipConnection(String connectionId) {
    return 'Połączenie: $connectionId';
  }

  @override
  String voiceChannelParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uczestników',
      one: '1 uczestnik',
    );
    return '$_temp0';
  }

  @override
  String get voiceChannelLeave => 'Opuść';

  @override
  String get voiceControlMute => 'Wycisz';

  @override
  String get voiceControlUnmute => 'Cofnij wyciszenie';

  @override
  String get voiceControlDeafen => 'Wyłącz dźwięk';

  @override
  String get voiceControlUndeafen => 'Włącz dźwięk';

  @override
  String get voiceControlVideo => 'Wideo';

  @override
  String get voiceControlMoreOptions => 'Więcej opcji';

  @override
  String get voiceControlInputSettings => 'Ustawienia wejścia';

  @override
  String get voiceControlOutputSettings => 'Ustawienia wyjścia';

  @override
  String get voiceControlCameraSettings => 'Ustawienia kamery';

  @override
  String get voiceControlScreenShareSettings =>
      'Ustawienia udostępniania ekranu';

  @override
  String get voiceControlStartScreenShare => 'Udostępnij ekran';

  @override
  String get voiceControlStopScreenShare => 'Zatrzymaj udostępnianie';

  @override
  String get voiceControlFlipCamera => 'Obróć kamerę';

  @override
  String get voiceControlScreenShare => 'Udostępnianie ekranu';

  @override
  String get voiceScreenShareNotificationText => 'Udostępniasz swój ekran.';

  @override
  String get voiceControlDisconnect => 'Rozłącz';

  @override
  String get voiceInChat => 'W czacie głosowym';

  @override
  String get voiceConnectionFailed => 'Nie udało się połączyć';

  @override
  String get voiceConnectionRetry => 'Spróbuj ponownie';

  @override
  String get voiceConnectionDismiss => 'Zamknij';

  @override
  String get voiceCallControlsSheetLabel => 'Sterowanie połączeniem głosowym';

  @override
  String get voiceCallBarOpenCallHint => 'Otwiera połączenie';

  @override
  String get voiceParticipantSpeaking => 'Mówi';

  @override
  String get voiceParticipantOptionsAction => 'Opcje uczestnika';

  @override
  String voiceParticipantOtherDevicesLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pokaż jeszcze $count urządzenia',
      many: 'Pokaż jeszcze $count urządzeń',
      few: 'Pokaż jeszcze $count urządzenia',
      one: 'Pokaż jeszcze 1 urządzenie',
    );
    return '$_temp0';
  }

  @override
  String voiceParticipantOptionsFor(String name) {
    return 'Opcje uczestnika dla $name';
  }

  @override
  String get voiceParticipantCollapseDevices => 'Zwiń urządzenia';

  @override
  String get voiceFocusShowMembers => 'Pokaż członków';

  @override
  String get voiceFocusHideMembers => 'Ukryj członków';

  @override
  String get voiceFocusResizeMembersRow => 'Zmień rozmiar wiersza członków';

  @override
  String get voicePipReturnToCallLabel => 'Wróć do połączenia';

  @override
  String voiceAnnounceUserJoined(String name) {
    return '$name dołączył(a)';
  }

  @override
  String voiceAnnounceUserLeft(String name) {
    return '$name wyszedł(wyszła)';
  }

  @override
  String voiceAnnounceUsersJoined(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count osób dołączyło',
      many: '$count osób dołączyło',
      few: '$count osoby dołączyły',
      one: '1 osoba dołączyła',
    );
    return '$_temp0';
  }

  @override
  String voiceAnnounceUsersLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count osób wyszło',
      many: '$count osób wyszło',
      few: '$count osoby wyszły',
      one: '1 osoba wyszła',
    );
    return '$_temp0';
  }

  @override
  String get voiceAnnounceSomeone => 'Ktoś';

  @override
  String get voiceAnnounceConnected => 'Połączono z kanałem głosowym';

  @override
  String get voiceAnnounceReconnecting => 'Ponowne łączenie z kanałem głosowym';

  @override
  String get voiceAnnounceReconnected =>
      'Ponownie połączono z kanałem głosowym';

  @override
  String get voiceAnnounceDisconnected => 'Rozłączono z kanałem głosowym';

  @override
  String get voiceAnnounceMoved => 'Jesteś teraz na innym kanale głosowym';

  @override
  String get voiceAnnounceServerMuted => 'Moderator wyciszył Twój mikrofon';

  @override
  String get voiceAnnounceServerUnmuted =>
      'Moderator cofnął wyciszenie Twojego mikrofonu';

  @override
  String get voiceAnnounceServerDeafened => 'Moderator wyłączył Twój dźwięk';

  @override
  String get voiceAnnounceServerUndeafened =>
      'Moderator przywrócił Twój dźwięk';

  @override
  String get voiceAnnounceMicMuted => 'Mikrofon wyciszony';

  @override
  String get voiceAnnounceMicUnmuted => 'Mikrofon włączony';

  @override
  String get accessibilityAnnounceCallJoinsAndLeavesLabel =>
      'Odczytuj dołączenia i wyjścia z połączenia';

  @override
  String get accessibilityAnnounceCallJoinsAndLeavesDescription =>
      'Pozwól czytnikom ekranu informować, kto dołącza lub opuszcza bieżące połączenie głosowe. Zmiany połączenia i działania moderatorów są zawsze ogłaszane.';

  @override
  String get voiceConnectionDisconnected => 'Rozłączono';

  @override
  String voicePingMs(int currentLatency) {
    return 'Ping: $currentLatency ms';
  }

  @override
  String get voiceMeasuringLatency => 'Mierzenie opóźnienia...';

  @override
  String voiceJumpToChannel(String channelSourceLabel) {
    return 'Przejdź do $channelSourceLabel';
  }

  @override
  String get shellResizeSidebar => 'Zmień rozmiar paska bocznego';

  @override
  String get voiceConnectionTitle => 'Połączenie głosowe';

  @override
  String get voiceConnectionAdvancedStats => 'Zaawansowane';

  @override
  String get voiceShowCallAvatars => 'Pokaż awatary uczestników rozmowy';

  @override
  String get voiceShowConnectionId => 'Pokaż identyfikator połączenia';

  @override
  String get voiceAudioProcessing => 'Przetwarzanie dźwięku';

  @override
  String get voiceConnectionSessionSection => 'Sesja';

  @override
  String get voiceConnectionDurationLabel => 'Czas trwania';

  @override
  String get voiceConnectionParticipantsLabel => 'Uczestnicy';

  @override
  String get voiceConnectionNetworkSection => 'Sieć';

  @override
  String get voiceConnectionPingLabel => 'Ping';

  @override
  String get voiceConnectionJitterLabel => 'Jitter';

  @override
  String get voiceConnectionSendLabel => 'Wyślij';

  @override
  String get voiceConnectionReceiveLabel => 'Odbieranie';

  @override
  String get voiceConnectionUnavailable => '—';

  @override
  String voiceConnectionDuration(int minutes, int seconds) {
    return '$minutes min $seconds s';
  }

  @override
  String voiceConnectionLatencyMs(int latency) {
    return '$latency ms';
  }

  @override
  String voiceConnectionJitterMs(String jitter) {
    return '$jitter ms';
  }

  @override
  String voiceConnectionBandwidthKbps(String bandwidth) {
    return '$bandwidth kb/s';
  }

  @override
  String get userAreaMuteMicrophone => 'Wycisz mikrofon';

  @override
  String get userAreaUnmuteMicrophone => 'Włącz mikrofon';

  @override
  String get userAreaUserSettings => 'Ustawienia użytkownika';

  @override
  String get voiceParticipantMenuViewProfile => 'Wyświetl profil';

  @override
  String get voiceParticipantMenuReport => 'Zgłoś';

  @override
  String get voiceParticipantMenuFocus => 'Wyróżnij tę osobę';

  @override
  String get voiceParticipantMenuUnfocus => 'Wyłącz wyróżnienie';

  @override
  String get voiceParticipantMenuCommunityMute =>
      'Wycisz mikrofon w społeczności';

  @override
  String get voiceParticipantMenuCommunityDeafen =>
      'Wyłącz dźwięk w społeczności';

  @override
  String get voiceParticipantMenuUserVolume => 'Głośność użytkownika';

  @override
  String get voiceParticipantMenuStreamVolume => 'Głośność transmisji';

  @override
  String get voiceParticipantMenuStopStreaming => 'Zakończ transmisję';

  @override
  String get voiceControlChat => 'Czat';

  @override
  String get voiceCallViewModeLabel => 'Wyświetl';

  @override
  String get voiceCallViewModeGrid => 'Siatka';

  @override
  String get voiceCallViewModeFocus => 'Fokus';

  @override
  String get voicePanelSettingsSectionTitle => 'Ustawienia głosu';

  @override
  String get voicePanelUseEarpieceLabel => 'Użyj słuchawki';

  @override
  String get voiceOutputRouteSpeaker => 'Głośnik';

  @override
  String get voiceOutputRouteEarpiece => 'Słuchawka';

  @override
  String get voiceOutputRouteHeadset => 'Słuchawki';

  @override
  String get voiceOutputRouteBluetooth => 'Bluetooth';

  @override
  String get voiceOutputRouteBluetoothLe => 'Bluetooth LE';

  @override
  String get voiceOutputRouteHearingAid => 'Aparat słuchowy';

  @override
  String get voiceOutputRouteUsb => 'Zestaw słuchawkowy USB';

  @override
  String get voiceChangeAudioOutputLabel => 'Zmień wyjście audio';

  @override
  String get voicePanelOnlyShowVideosLabel => 'Pokaż tylko wideo';

  @override
  String get voicePanelOnlyShowVideosDescription =>
      'Pokaż tylko uczestników z włączoną kamerą.';

  @override
  String get voicePanelShowOwnCameraLabel => 'Pokaż moją kamerę';

  @override
  String get voicePrioritizeSpeakersLabel =>
      'Dawaj pierwszeństwo osobom mówiącym';

  @override
  String get voiceTextChatShow => 'Pokaż czat';

  @override
  String voiceTextChatShowUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nieprzeczytanymi wiadomościami',
      one: '$count nieprzeczytaną wiadomością',
    );
    return 'Pokaż czat z $_temp0';
  }

  @override
  String get voiceCameraPermissionRequired =>
      'Uprawnienia do kamery są wymagane do przesyłania wideo.';

  @override
  String get voiceMicPermissionRequired =>
      'Zezwól na dostęp do mikrofonu, aby wyłączyć wyciszenie w tej rozmowie.';

  @override
  String get voiceErrorScreenShareToggle =>
      'Nie udało się rozpocząć udostępniania ekranu. Spróbuj ponownie.';

  @override
  String get voiceErrorScreenSharePermissionDenied =>
      'Odmówiono uprawnień do udostępniania ekranu.';

  @override
  String get voiceErrorScreenShareUnsupported =>
      'Udostępnianie ekranu nie jest dostępne na tym urządzeniu.';

  @override
  String get voiceWatchStream => 'Oglądaj transmisję';

  @override
  String get voiceStopWatching => 'Zatrzymaj oglądanie';

  @override
  String get voiceStopWatchingCurrentStreamTooltip =>
      'Przestań obserwować bieżący strumień';

  @override
  String get voiceScreenShareEnterFullscreenTooltip => 'Pełny ekran';

  @override
  String get voiceScreenShareExitFullscreenTooltip => 'Wyjdź z pełnego ekranu';

  @override
  String get voiceScreenSharePickerTitle => 'Wybierz, co chcesz udostępnić';

  @override
  String get voiceScreenSharePickerChangeTitle => 'Zmień źródło transmisji';

  @override
  String get voiceScreenSharePickerApplicationsTab => 'Aplikacje';

  @override
  String get voiceScreenSharePickerEntireScreenTab => 'Cały ekran';

  @override
  String get voiceScreenSharePickerShareAction => 'Udostępnij ekran';

  @override
  String get voiceScreenSharePickerWindowFallback => 'Okno aplikacji';

  @override
  String get voiceScreenSharePickerDisplayFallback => 'Ekran';

  @override
  String get voiceScreenSharePickerNoWindowsTitle =>
      'Nie znaleziono okien aplikacji';

  @override
  String get voiceScreenSharePickerNoWindowsBody =>
      'Otwórz okno aplikacji i spróbuj ponownie.';

  @override
  String get voiceScreenSharePickerNoDisplaysTitle => 'Nie znaleziono ekranów';

  @override
  String get voiceScreenSharePickerNoDisplaysBody =>
      'Podłącz ekran i spróbuj ponownie.';

  @override
  String get voiceScreenSharePickerLoadFailed =>
      'Nie udało się wczytać źródeł do udostępnienia.';

  @override
  String get voiceScreenSharePickerStreamSettings => 'Ustawienia transmisji';

  @override
  String get voiceScreenSharePickerSmootherVideo => 'Płynniejszy obraz';

  @override
  String get voiceScreenSharePickerClearerText => 'Wyraźniejszy tekst';

  @override
  String get voiceScreenShareAudioEntireSystem => 'Cały system';

  @override
  String get voiceScreenShareAudioNone => 'Brak dźwięku';

  @override
  String get voiceScreenSharePickerCheckingPermission =>
      'Sprawdzanie uprawnień do nagrywania ekranu...';

  @override
  String get voiceScreenSharePickerPermissionRequired =>
      'Wymagane uprawnienie do nagrywania ekranu';

  @override
  String voiceScreenSharePickerPermissionBody(String productName) {
    return 'Otwórz Ustawienia systemowe → Prywatność i ochrona → Nagrywanie ekranu, a następnie zezwól aplikacji $productName.';
  }

  @override
  String get voiceScreenSharePickerPermissionWaiting =>
      'Oczekiwanie na dostęp do nagrywania ekranu';

  @override
  String voiceScreenSharePickerPermissionRelaunchBody(String productName) {
    return 'Zezwól aplikacji $productName w sekcji Nagrywanie ekranu w Ustawieniach systemowych. Jeśli jest już włączona, uruchom ponownie $productName, aby macOS zastosował zmianę.';
  }

  @override
  String get voiceScreenShareHidePreviewThumbnail => 'Ukryj miniaturę podglądu';

  @override
  String get voiceScreenShareChangeStream => 'Zmień transmisję';

  @override
  String get voiceScreenShareStreamQuality => 'Jakość transmisji';

  @override
  String get voiceScreenShareResolution => 'Rozdzielczość';

  @override
  String get voiceScreenShareEndTooltip => 'Zakończ udostępnianie ekranu';

  @override
  String get voiceScreenShareConfigureTooltip =>
      'Skonfiguruj lub zakończ udostępnianie ekranu';

  @override
  String voiceVideoZoomLevel(String scale) {
    return 'Powiększenie $scale';
  }

  @override
  String get voiceOwnScreenShareTitle => 'Nadajesz';

  @override
  String get voiceOwnScreenShareSubtitle =>
      'Twój strumień jest na żywo dla uczestników.';

  @override
  String get voiceBlockedParticipantVideoHidden =>
      'Wideo od zablokowanej osoby';

  @override
  String get voiceLiveBadge => 'Na żywo';

  @override
  String get dmVoiceViewCall => 'Wyświetl połączenie';

  @override
  String get dmVoiceCallFullScreen => 'Pełny ekran';

  @override
  String get dmVoiceCallFullScreenTooltip => 'Otwórz rozmowę na pełnym ekranie';

  @override
  String get dmVoiceStripStatusConnecting => 'Łączenie…';

  @override
  String get dmVoiceStripStatusInCall => 'W trakcie rozmowy';

  @override
  String get dmVoiceEmbeddedFallbackTitle => 'Połączenie głosowe';

  @override
  String get dmVoiceCallBarConnecting => 'Łączenie…';

  @override
  String get dmVoiceCallBarDirectPrimary => 'Połączenie bezpośrednie';

  @override
  String get dmVoiceCallBarGroupPrimary => 'Rozmowa grupowa';

  @override
  String get dmVoiceCallBarIssueFallback => 'Problem z głosem';

  @override
  String get dmVoiceFullscreenTitle => 'Głos';

  @override
  String get voiceCallBarGuildConnectedFallback => 'Połączono głosowo';

  @override
  String get notificationsPageTitle => 'Powiadomienia';

  @override
  String get notificationsFilterUnreads => 'Nieprzeczytane';

  @override
  String get notificationsFilterMentions => 'Wzmianki';

  @override
  String get notificationsBookmarksTooltip => 'Zakładki';

  @override
  String get notificationsMentionFilterTooltip => 'Filtruj wzmianki';

  @override
  String get notificationsMentionFiltersTitle => 'Filtry wzmianek';

  @override
  String get notificationsMentionIncludeEveryone =>
      'Uwzględnij wzmianki @everyone i @here';

  @override
  String get notificationsMentionIncludeRoles => 'Uwzględnij wzmianki ról';

  @override
  String get notificationsMentionIncludeGuilds =>
      'Uwzględnij wszystkie wzmianki w społecznościach';

  @override
  String get notificationsNoUnreadTitle => 'Brak nieprzeczytanych wiadomości';

  @override
  String get notificationsNoUnreadBody => 'Wszystko nadrobione.';

  @override
  String get notificationsNoMentionsTitle => 'Brak ostatnich wzmianek';

  @override
  String get notificationsNoMentionsBody =>
      'Wszystkie wzmianki o Tobie pojawią się tutaj przez 7 dni.';

  @override
  String get notificationsMentionsEndTitle => 'To już wszystko';

  @override
  String get notificationsMentionsEndBody =>
      'Widziałeś wszystkie swoje ostatnie wzmianki. Nie martw się, wkrótce pojawią się kolejne.';

  @override
  String get notificationsJump => 'Przejdź';

  @override
  String get notificationsRemoveMentionTooltip => 'Usuń wzmiankę';

  @override
  String get notificationsViewAllUnread => 'Wyświetl wszystkie nieprzeczytane';

  @override
  String get notificationsMarkAsRead => 'Oznacz jako przeczytane';

  @override
  String get notificationsExpand => 'Rozwiń';

  @override
  String get notificationsCollapse => 'Zwiń';

  @override
  String get notificationsMessageUnavailable =>
      'Nie można załadować tej wiadomości.';

  @override
  String notificationsMentionedYouIn(String author, String place) {
    return '$author wspomniał(a) o Tobie w $place:';
  }

  @override
  String notificationsRepliedToYouIn(String author, String place) {
    return '$author odpowiedział(a) Ci w $place:';
  }

  @override
  String notificationsMentionedYou(String author) {
    return '$author wspomniał(a) o Tobie:';
  }

  @override
  String notificationsRepliedToYou(String author) {
    return '$author odpowiedział(a) Ci:';
  }

  @override
  String notificationsMentionPlace(String server, String channel) {
    return '$server – $channel';
  }

  @override
  String get notificationsSendReply => 'Odpowiedz';

  @override
  String get notificationsRecentActivity => 'Ostatnia aktywność';

  @override
  String get notificationsRemoveNotification => 'Usuń powiadomienie';

  @override
  String characterCounterRemaining(int remaining) {
    return '$remaining znaków pozostało';
  }

  @override
  String get characterCounterTooLong => 'Wiadomość jest za długa';

  @override
  String characterCounterTooLongToast(int maxLength) {
    final intl.NumberFormat maxLengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String maxLengthString = maxLengthNumberFormat.format(maxLength);

    return 'Wiadomości mogą mieć maksymalnie $maxLengthString znaków. Skróć tę wiadomość, aby ją wysłać.';
  }

  @override
  String characterCounterRemainingPlutoniumUpsell(
    int remaining,
    String productName,
    int premiumMaxLength,
  ) {
    return '$remaining znaków pozostało. Uzyskaj $productName, aby pisać do $premiumMaxLength znaków.';
  }

  @override
  String get chatMessageFailedToSend => 'Nie udało się wysłać wiadomości';

  @override
  String get chatMessageFailedToSendTapForOptions =>
      'Nie udało się wysłać wiadomości. Stuknij, aby zobaczyć opcje.';

  @override
  String chatSendFailureDmRestricted(String settingsPath) {
    return 'Twoja wiadomość nie mogła zostać dostarczona. Zazwyczaj dzieje się tak, ponieważ nie dzielisz społeczności z odbiorcą lub odbiorca akceptuje wiadomości bezpośrednie tylko od znajomych. Może być również konieczne dostosowanie własnych ustawień prywatności wiadomości bezpośrednich w $settingsPath.';
  }

  @override
  String get chatSendFailureUnclaimedDm =>
      'Nie udało się dostarczyć Twojej wiadomości. Aby wysyłać wiadomości prywatne, musisz dokończyć rejestrację konta.';

  @override
  String get chatSendFailureUnclaimedGeneral =>
      'Nie udało się dostarczyć Twojej wiadomości. Aby wysyłać wiadomości, musisz dokończyć rejestrację konta.';

  @override
  String get chatSendFailureContentBlocked =>
      'Nie udało się dostarczyć Twojej wiadomości, ponieważ nasze systemy bezpieczeństwa oznaczyły ją jako podejrzaną. Jeśli uważasz, że to pomyłka, skontaktuj się z pomocą techniczną.';

  @override
  String get chatSendFailureContentBlockedSelfHosted =>
      'Nie udało się dostarczyć Twojej wiadomości, ponieważ nasze systemy bezpieczeństwa oznaczyły ją jako podejrzaną. Jeśli uważasz, że to pomyłka, skontaktuj się z administratorami tej instancji.';

  @override
  String get chatSendFailureNsfwEmojiSticker =>
      'Twoja wiadomość nie mogła zostać dostarczona, ponieważ zawiera dojrzałe emoji lub naklejki, które nie są dozwolone w tym kontekście.';

  @override
  String get chatClientSystemOnlyYouCanSee =>
      'Tylko Ty możesz zobaczyć tę wiadomość.';

  @override
  String get chatClientSystemDismiss => 'Zamknij';

  @override
  String get privacyDashboardCommunicationSection => 'Komunikacja';

  @override
  String get privacyDashboardProfilePrivacySection => 'Prywatność profilu';

  @override
  String get privacyDashboardFriendsAndDirectMessagesSection =>
      'Znajomi i wiadomości prywatne';

  @override
  String get privacyDashboardActivitySharingSection =>
      'Udostępnianie aktywności';

  @override
  String get privacyDashboardSensitiveContentSection => 'Treści wrażliwe';

  @override
  String get privacyDashboardDataExportSection => 'Eksport danych';

  @override
  String get privacyDashboardDataDeletionSection => 'Usuwanie danych';

  @override
  String get privacyDashboardProfilePrivacyTitle =>
      'Kto może zobaczyć Twój pełny profil';

  @override
  String get privacyDashboardProfilePrivacyAllCommunities =>
      'Znajomi i wszystkie społeczności';

  @override
  String get privacyDashboardProfilePrivacyAllCommunitiesDesc =>
      'Twój pełny profil jest widoczny dla znajomych i wszystkich w Twoich społecznościach';

  @override
  String get privacyDashboardProfilePrivacySmallCommunities =>
      'Tylko znajomi i małe społeczności';

  @override
  String get privacyDashboardProfilePrivacySmallCommunitiesDesc =>
      'Twój pełny profil jest widoczny dla znajomych i członków Twoich społeczności liczących do 200 osób';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnly => 'Tylko znajomi';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnlyDesc =>
      'Twój pełny profil jest widoczny tylko dla znajomych';

  @override
  String get privacyDashboardFriendRequestsTitle => 'Zaproszenia do znajomych';

  @override
  String get privacyDashboardFriendRequestsEveryone => 'Wszyscy';

  @override
  String get privacyDashboardFriendRequestsFriendsOfFriends =>
      'Znajomi znajomych';

  @override
  String get privacyDashboardFriendRequestsCommunityMembers =>
      'Członkowie społeczności';

  @override
  String get privacyDashboardDirectMessagesTitle => 'Wiadomości prywatne';

  @override
  String get privacyDashboardDirectMessagesMembers =>
      'Zezwól na wiadomości prywatne od członków społeczności';

  @override
  String get privacyDashboardDirectMessagesBots =>
      'Zezwól na wiadomości prywatne od botów społeczności';

  @override
  String get privacyDashboardIncomingCallsTitle => 'Połączenia przychodzące';

  @override
  String get privacyDashboardAllowedCallers => 'Dozwolone osoby dzwoniące';

  @override
  String get privacyDashboardIncomingCallNobodyDesc =>
      'Blokuj wszystkie przychodzące połączenia';

  @override
  String get privacyDashboardIncomingCallFriendsOnlyDesc =>
      'Zezwalaj na połączenia tylko od znajomych (zalecane)';

  @override
  String get privacyDashboardIncomingCallCustomDesc =>
      'Zezwól znajomym oraz dodatkowym grupom, które wybierzesz';

  @override
  String get privacyDashboardIncomingCallEveryoneDesc =>
      'Zezwól każdemu na dzwonienie do Ciebie, nawet nieznajomym';

  @override
  String get privacyDashboardAdditionalGroups => 'Dodatkowe grupy';

  @override
  String get privacyDashboardRingBehavior => 'Zachowanie dzwonka';

  @override
  String get privacyDashboardSilentCalls => 'Ciche połączenia od wszystkich';

  @override
  String get privacyDashboardGroupDmTitle =>
      'Kto może dodawać Cię do czatów grupowych';

  @override
  String get privacyDashboardAllowedInvites => 'Dozwolone zaproszenia';

  @override
  String get privacyDashboardGroupDmNobodyDesc =>
      'Nikt nie może dodawać Cię do czatów grupowych bez Twojej zgody';

  @override
  String get privacyDashboardGroupDmFriendsOnlyDesc =>
      'Zezwalaj znajomym na dodawanie Cię bez pytania (zalecane)';

  @override
  String get privacyDashboardGroupDmCustomDesc =>
      'Zezwól znajomym i dodatkowym grupom na dodawanie Cię';

  @override
  String get privacyDashboardGroupDmEveryoneDesc =>
      'Zezwól każdemu na dodawanie Cię do czatów grupowych bez pytania';

  @override
  String get privacyDashboardVoiceActivityTitle =>
      'Aktywność głosowa w sekcji „Aktywni teraz”';

  @override
  String get privacyDashboardShareVoiceActivity =>
      'Udostępniaj znajomym swoją aktywność głosową';

  @override
  String get privacyDashboardVoiceActivityEnableTitle =>
      'Udostępnić aktywność głosową wszystkim znajomym?';

  @override
  String get privacyDashboardVoiceActivityDisableTitle =>
      'Zatrzymać udostępnianie aktywności głosowej wszystkim znajomym?';

  @override
  String get privacyDashboardVoiceActivityEnableDesc =>
      'Za chwilę zaczniesz udostępniać swoją aktywność głosową wszystkim znajomym, także tym przyszłym. Spowoduje to wysłanie aktualizacji do wszystkich i będzie można to zmienić dopiero za 24 godziny.';

  @override
  String get privacyDashboardVoiceActivityDisableDesc =>
      'Za chwilę przestaniesz udostępniać swoją aktywność głosową wszystkim znajomym, także tym przyszłym. Spowoduje to wysłanie aktualizacji do wszystkich i będzie można to zmienić ponownie dopiero za 24 godziny.';

  @override
  String get privacyDashboardVoiceActivityEnableConfirm =>
      'Tak, udostępnij wszystkim znajomym';

  @override
  String get privacyDashboardVoiceActivityDisableConfirm =>
      'Tak, przestań udostępniać';

  @override
  String privacyDashboardVoiceActivityCooldown(String time) {
    return 'Dostępne ponownie za $time';
  }

  @override
  String get privacyDashboardVoiceActivityUpdated =>
      'Udostępnianie aktywności głosowej zaktualizowane';

  @override
  String get privacyDashboardVoiceActivityUpdateFailed =>
      'Nie udało się teraz zaktualizować udostępniania aktywności głosowej';

  @override
  String get privacyDashboardDataExportDesc =>
      'Utwórz archiwum danych swojego konta do pobrania, zawierające wiadomości i adresy URL załączników. Większość osób wybiera wszystkie dane, ale możesz zawęzić zakres poniżej.';

  @override
  String get privacyDashboardExportMyData => 'Eksportuj moje dane';

  @override
  String get privacyDashboardDataDeletionDesc =>
      'Trwale usuń swoje wiadomości z rozmów prywatnych, czatów grupowych i społeczności. Proces działa w tle, a po jego zakończeniu otrzymasz wiadomość prywatną.';

  @override
  String get privacyDashboardDeleteMyMessages => 'Usuń moje wiadomości';

  @override
  String get privacyDashboardDmConfirmAllowMembersTitle =>
      'Zezwolić na wiadomości prywatne od członków społeczności?';

  @override
  String get privacyDashboardDmConfirmBlockMembersTitle =>
      'Blokować wiadomości prywatne od członków społeczności?';

  @override
  String get privacyDashboardDmConfirmAllowBotsTitle =>
      'Zezwolić botom na wysyłanie Ci wiadomości prywatnych?';

  @override
  String get privacyDashboardDmConfirmBlockBotsTitle =>
      'Zablokować botom możliwość wysyłania Ci wiadomości prywatnych?';

  @override
  String get privacyDashboardDmConfirmAllowMembersDesc =>
      'Czy chcesz też zezwolić na wiadomości prywatne od członków Twoich obecnych społeczności?';

  @override
  String get privacyDashboardDmConfirmBlockMembersDesc =>
      'Czy chcesz też blokować wiadomości prywatne od członków Twoich obecnych społeczności?';

  @override
  String get privacyDashboardDmConfirmAllowBotsDesc =>
      'Czy chcesz też zezwolić botom z Twoich obecnych społeczności na wysyłanie Ci wiadomości prywatnych?';

  @override
  String get privacyDashboardDmConfirmBlockBotsDesc =>
      'Czy chcesz też zablokować boty z istniejących społeczności?';

  @override
  String get privacyDashboardDmConfirmPerCommunityHint =>
      'Możesz też zmienić to ustawienie dla każdej społeczności, naciskając i przytrzymując jej nazwę, a następnie wybierając Ustawienia prywatności.';

  @override
  String get privacyDashboardDmConfirmAllowAll =>
      'Zezwól dla wszystkich społeczności';

  @override
  String get privacyDashboardDmConfirmBlockAll =>
      'Zablokuj we wszystkich społecznościach';

  @override
  String get privacyDashboardDmConfirmSkip => 'Pomiń ten krok';

  @override
  String get privacyDashboardDataRequestGoBack => 'Wróć';

  @override
  String get privacyDashboardDataRequestExportTitle => 'Eksportuj moje dane';

  @override
  String get privacyDashboardDataRequestDeleteTitle => 'Usuń moje wiadomości';

  @override
  String get privacyDashboardDataRequestExportSuccess =>
      'Przetworzymy to tak szybko, jak to możliwe. Otrzymasz e-mail, gdy archiwum będzie gotowe.';

  @override
  String get privacyDashboardDataRequestDeleteSuccess =>
      'Przetworzymy to tak szybko, jak to możliwe. Gdy skończymy, otrzymasz od nas wiadomość prywatną.';

  @override
  String get privacyDashboardDataRequestScopeTitle => 'Co uwzględnić';

  @override
  String get privacyDashboardDataRequestExportEverything => 'Wszystko';

  @override
  String get privacyDashboardDataRequestExportEverythingDesc =>
      'Wyeksportuj każdą wysłaną wiadomość, a także wszystkie ustawienia konta, członkostwa i metadane.';

  @override
  String get privacyDashboardDataRequestExportCustom => 'Własny wybór';

  @override
  String get privacyDashboardDataRequestExportCustomDesc =>
      'Wybierz rodzaje rozmów, społeczności i zakres czasowy do uwzględnienia w archiwum.';

  @override
  String get privacyDashboardDataRequestDeleteSelected =>
      'Wybierz, co uwzględnić';

  @override
  String get privacyDashboardDataRequestDeleteSelectedDesc =>
      'Wybierz rodzaje rozmów, z których chcesz usunąć wiadomości.';

  @override
  String get privacyDashboardDataRequestDeleteInaccessible =>
      'Tylko miejsca, do których nie mam już dostępu';

  @override
  String get privacyDashboardDataRequestDeleteInaccessibleDesc =>
      'Usuń wiadomości tylko ze społeczności i czatów grupowych, do których już nie należysz wskutek ich opuszczenia lub usunięcia Cię z nich.';

  @override
  String get privacyDashboardDataRequestKindsTitle => 'Które rozmowy';

  @override
  String get privacyDashboardDataRequestKindsBody =>
      'Wybierz rodzaje rozmów, które chcesz uwzględnić.';

  @override
  String get privacyDashboardDataRequestKindDms => 'Otwarte rozmowy prywatne';

  @override
  String get privacyDashboardDataRequestKindDmsClosed =>
      'Zamknięte rozmowy prywatne';

  @override
  String get privacyDashboardDataRequestKindGroupDms => 'Czaty grupowe';

  @override
  String get privacyDashboardDataRequestKindCommunities => 'Społeczności';

  @override
  String get privacyDashboardDataRequestCommunitiesTitle =>
      'Które społeczności';

  @override
  String get privacyDashboardDataRequestGuildFilterMode => 'Filtr społeczności';

  @override
  String get privacyDashboardDataRequestGuildFilterExclude =>
      'Uwzględnij wszystkie oprócz wybranych';

  @override
  String get privacyDashboardDataRequestGuildFilterInclude => 'Tylko wybrane';

  @override
  String get privacyDashboardDataRequestCommunitiesEmpty =>
      'Nie należysz teraz do żadnych społeczności.';

  @override
  String get privacyDashboardDataRequestWhenTitle => 'Zakres czasu';

  @override
  String get privacyDashboardDataRequestDateMode => 'Zakres czasu';

  @override
  String get privacyDashboardDataRequestAllTime => 'Cały okres';

  @override
  String get privacyDashboardDataRequestCustomRange => 'Niestandardowy zakres';

  @override
  String get privacyDashboardDataRequestStartDate => 'Data początkowa';

  @override
  String get privacyDashboardDataRequestEndDate => 'Data końcowa';

  @override
  String get privacyDashboardDataRequestDateHelper =>
      'Pozostaw wybrane pole puste, aby nie ograniczać zakresu dat z tej strony.';

  @override
  String get privacyDashboardDataRequestNeedInclusion =>
      'Wybierz co najmniej jeden rodzaj rozmowy do uwzględnienia.';

  @override
  String get privacyDashboardDataRequestDateRangeError =>
      'Data początkowa musi być wcześniejsza niż data końcowa.';

  @override
  String get privacyDashboardDataRequestConfirmTitle => 'Przejrzyj i potwierdź';

  @override
  String get privacyDashboardDataRequestExportConfirmEverything =>
      'Utworzymy archiwum do pobrania zawierające każdą wysłaną przez Ciebie wiadomość i wyślemy Ci e-maila, gdy będzie gotowe. Link do pobrania w tym e-mailu wygaśnie po 7 dniach.';

  @override
  String get privacyDashboardDataRequestExportConfirmCustom =>
      'Utworzymy archiwum do pobrania, które będzie odpowiadać poniższym filtrom, i wyślemy Ci e-maila, gdy będzie gotowe. Link do pobrania w tej wiadomości wygaśnie po 7 dniach.';

  @override
  String get privacyDashboardDataRequestDeleteConfirm =>
      'Trwale usuń wiadomości pasujące do poniższych filtrów. Tej operacji nie można cofnąć.';

  @override
  String get privacyDashboardDataRequestDeleteDanger =>
      'Po rozpoczęciu tego procesu odzyskanie danych nie będzie możliwe. Gdy się zakończy, wyślemy Ci wiadomość prywatną.';

  @override
  String get privacyDashboardDataRequestRequestExport =>
      'Poproś o eksport danych';

  @override
  String get privacyDashboardDataRequestDeleteMessages => 'Usuń wiadomości';

  @override
  String get privacyDashboardDataRequestSummaryScope => 'Zakres';

  @override
  String get privacyDashboardDataRequestSummaryConversations => 'Rozmowy';

  @override
  String get privacyDashboardDataRequestSummaryCommunities => 'Społeczności';

  @override
  String get privacyDashboardDataRequestSummaryTimeRange => 'Zakres czasu';

  @override
  String get privacyDashboardDataRequestSummaryNone => 'Brak';

  @override
  String privacyDashboardDataRequestSummaryFrom(String start) {
    return 'Od $start';
  }

  @override
  String privacyDashboardDataRequestSummaryUntil(String end) {
    return 'Do $end';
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
      other: '$count społeczności',
      many: '$count społeczności',
      few: '$count społeczności',
      one: '$count społeczności',
    );
    return 'Wszystkie oprócz $_temp0';
  }

  @override
  String privacyDashboardDataRequestSummaryGuildInclude(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count społeczności',
      many: '$count społeczności',
      few: '$count społeczności',
      one: '$count społeczność',
    );
    return 'Tylko $_temp0';
  }

  @override
  String get privacyDashboardDataRequestSummaryDmsOpen =>
      'Otwarte rozmowy prywatne';

  @override
  String get privacyDashboardDataRequestSummaryDmsClosed =>
      'Zamknięte rozmowy prywatne';

  @override
  String get privacyDashboardDataRequestSummaryDmsBoth =>
      'Rozmowy prywatne (otwarte i zamknięte)';

  @override
  String get privacyDashboardDataRequestSummaryGroupDms => 'Czaty grupowe';

  @override
  String get privacyDashboardDataRequestSummaryCommunitiesIncluded =>
      'Społeczności';

  @override
  String privacyDashboardDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours godzin',
      many: '$hours godzin',
      few: '$hours godziny',
      one: '$hours godzina',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minut',
      many: '$minutes minut',
      few: '$minutes minuty',
      one: '$minutes minuta',
    );
    return '$_temp0 i $_temp1';
  }

  @override
  String privacyDashboardDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours godziny',
      many: '$hours godzin',
      few: '$hours godziny',
      one: '$hours godzina',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuty',
      many: '$minutes minut',
      few: '$minutes minuty',
      one: '$minutes minuta',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds sekundy',
      many: '$seconds sekund',
      few: '$seconds sekundy',
      one: '$seconds sekunda',
    );
    return '$_temp0';
  }

  @override
  String get privacyDashboardLoadFailed =>
      'Nie udało się załadować ustawień prywatności';

  @override
  String get privacyDashboardRetry => 'Ponów';

  @override
  String get privacyDashboardSensitiveContentSaveFailed =>
      'Nie udało się zapisać ustawień treści wrażliwych.';

  @override
  String get privacyDashboardDataRequestFailed =>
      'Nie udało się zrealizować żądania.';

  @override
  String get chatMessageDeleteFailed => 'Nie udało się usunąć wiadomości';

  @override
  String get chatMessageAddReaction => 'Dodaj reakcję';

  @override
  String get chatMessageOtherReaction => 'Inna reakcja…';

  @override
  String get doubleTapReactionHint => 'Dwukrotnie stuknij wiadomość, aby';

  @override
  String get doubleTapEditHint =>
      'Stuknij dwukrotnie swoją wiadomość, aby ją edytować';

  @override
  String get doubleTapReactionEdit => 'Edytuj';

  @override
  String get doubleTapReactionEditTitle => 'Edytuj domyślne';

  @override
  String get doubleTapReactionEditSubtitle =>
      'Wybierz emoji podwójnego stuknięcia';

  @override
  String get messagesMediaGesturesSectionTitle => 'Gesty';

  @override
  String get messagesMediaGesturesSectionDescription =>
      'Skonfiguruj podwójne stuknięcie i przesunięcie na wiadomościach.';

  @override
  String get messagesMediaGesturesReactionLabel => 'Emoji reakcji';

  @override
  String get messagesMediaGesturesReactionDescription =>
      'Używane, gdy podwójne stuknięcie dodaje reakcję.';

  @override
  String get messagesMediaGesturesDoubleTapActionLabel =>
      'Akcja podwójnego stuknięcia';

  @override
  String get messagesMediaGesturesDoubleTapActionReactName => 'Dodaj reakcję';

  @override
  String get messagesMediaGesturesDoubleTapActionReactDescription =>
      'Dodaje Twoje domyślne emoji podwójnego stuknięcia jako reakcję.';

  @override
  String get messagesMediaGesturesDoubleTapActionEditName => 'Edytuj wiadomość';

  @override
  String get messagesMediaGesturesDoubleTapActionEditDescription =>
      'Otwiera edytor dla wysłanych przez Ciebie wiadomości. Na inne wiadomości nie ma wpływu.';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneName => 'Nic';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneDescription =>
      'Podwójne stuknięcie jest wyłączone.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftLabel =>
      'Przesunięcie od prawej do lewej';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyName =>
      'Przesuń, aby odpowiedzieć';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyDescription =>
      'Przesuń wiadomość, aby na nią odpowiedzieć, a przytrzymaj, aby edytować własne wiadomości.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsName =>
      'Pokaż szczegóły kanału';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsDescription =>
      'Przesuń wiadomość lub stuknij nagłówek kanału, aby otworzyć szczegóły kanału w panelu bocznym.';

  @override
  String get chatMessageEdit => 'Edytuj wiadomość';

  @override
  String get chatMessageReply => 'Odpowiedz';

  @override
  String get notificationReplyPlaceholder => 'Wiadomość';

  @override
  String get notificationReplyFailed => 'Nie udało się wysłać odpowiedzi';

  @override
  String get notificationMarkReadFailed =>
      'Nie udało się oznaczyć jako przeczytane';

  @override
  String get notificationChannelMessages => 'Wiadomości';

  @override
  String get notificationChannelDirectMessages => 'Wiadomości prywatne';

  @override
  String get notificationChannelForumPosts => 'Nowe posty na forum';

  @override
  String get notificationChannelMessagesSilent => 'Wiadomości bez dźwięku';

  @override
  String get notificationChannelDirectMessagesSilent =>
      'Wiadomości prywatne bez dźwięku';

  @override
  String get notificationChannelDescription => 'Wiadomości i alerty';

  @override
  String get notificationNewMessageFallback => 'Nowa wiadomość';

  @override
  String get notificationLocalUserName => 'Ja';

  @override
  String get notificationGroupDmTitle => 'Grupowa wiadomość';

  @override
  String get notificationUnknownSender => 'Nieznany';

  @override
  String notificationAttachmentPreview(String filename) {
    return 'Załącznik: $filename';
  }

  @override
  String notificationStickerPreview(String name) {
    return 'Naklejka: $name';
  }

  @override
  String get notificationOpenAction => 'Otwórz';

  @override
  String get chatMessageForward => 'Przekaż dalej';

  @override
  String get forwardMessageTitle => 'Przekaż wiadomość dalej';

  @override
  String get forwardSearchHint => 'Szukaj kanałów lub wiadomości prywatnych';

  @override
  String get forwardDirectMessagesSection => 'Wiadomości prywatne';

  @override
  String get forwardCommentHint => 'Dodaj komentarz (opcjonalnie)';

  @override
  String forwardSendButton(int count, int limit) {
    return 'Wyślij ($count/$limit)';
  }

  @override
  String get forwardEmptyState => 'Nie znaleziono kanałów';

  @override
  String get forwardSuccessToast => 'Wiadomość przesłana dalej';

  @override
  String get forwardCommentSlowmodeDisabled =>
      'Komentarze są niedostępne, ponieważ wybrany kanał ma włączony tryb wolny.';

  @override
  String get forwardSendSlowmodeBlocked =>
      'Oczekiwanie na koniec odstępu między wiadomościami wymaganego przez tryb wolny w co najmniej jednym z wybranych kanałów.';

  @override
  String get slowmodeRateLimitedTitle => 'Tryb wolny aktywny';

  @override
  String slowmodeRateLimitedMessage(String duration) {
    return 'Włączono tryb spowolnienia — poczekaj $duration przed wysłaniem kolejnej wiadomości.';
  }

  @override
  String get chatAttachmentDropSlowmodeDisabled =>
      'Bezpośrednie przesyłanie jest wyłączone podczas trybu spowolnienia.';

  @override
  String get shareMediaTitle => 'Udostępnij w';

  @override
  String get shareMediaMessageHint => 'Dodaj opcjonalną wiadomość…';

  @override
  String get shareMediaSendButton => 'Wyślij';

  @override
  String get shareMediaSuccessToast => 'Udostępniono multimedia';

  @override
  String shareMediaPartialSuccessToast(int count) {
    return 'Udostępniono w $count miejscach docelowych';
  }

  @override
  String get shareMediaFailedToast => 'Nie udało się udostępnić multimediów';

  @override
  String get forwardDestinationNoSendPermission =>
      'Nie możesz tu wysyłać wiadomości';

  @override
  String get forwardDestinationNoEmbedPermission =>
      'Nie możesz tu osadzać linków';

  @override
  String get forwardDestinationNoAttachPermission =>
      'Nie możesz tu przesyłać plików';

  @override
  String get forwardDestinationGuildSendDisabled =>
      'Wysyłanie wiadomości jest wyłączone w tej społeczności';

  @override
  String get forwardDestinationTimedOut =>
      'Jesteś wyciszony w tej społeczności';

  @override
  String forwardDestinationSlowmodeCoolingDown(String remaining) {
    return 'Tryb wolny – poczekaj $remaining';
  }

  @override
  String get chatMessageCopyText => 'Kopiuj wiadomość';

  @override
  String get chatMessageCopyEmbedText => 'Kopiuj tekst osadzenia';

  @override
  String get chatMessageTranslate => 'Przetłumacz';

  @override
  String chatMessageTranslatedFrom(String language) {
    return 'Przetłumaczono z $language';
  }

  @override
  String get chatMessageSeeOriginal => 'Zobacz oryginał';

  @override
  String get chatMessageSeeTranslation => 'Zobacz tłumaczenie';

  @override
  String get chatMessageTranslating => 'Tłumaczenie…';

  @override
  String get chatMessageTranslateFailed =>
      'Nie udało się przetłumaczyć tej wiadomości.';

  @override
  String get chatMessageTranslateUnavailable =>
      'Tłumaczenie nie jest dostępne na tym urządzeniu.';

  @override
  String get chatMessageSpeak => 'Odczytaj wiadomość';

  @override
  String get chatMessageStopSpeaking => 'Zatrzymaj odczytywanie';

  @override
  String get chatMessagePin => 'Przypnij wiadomość';

  @override
  String get chatMessageUnpin => 'Odepnij wiadomość';

  @override
  String get chatMessageUnpinIt => 'Odepnij';

  @override
  String get chatMessageBookmark => 'Dodaj wiadomość do zakładek';

  @override
  String get chatMessageRemoveBookmark => 'Usuń zakładkę';

  @override
  String get chatMessageMarkAsUnread => 'Oznacz jako nieprzeczytane';

  @override
  String get chatMessageCopyMessageLink => 'Kopiuj link do wiadomości';

  @override
  String get chatMessageOpenLink => 'Otwórz link';

  @override
  String get chatMessageCopyLink => 'Kopiuj link';

  @override
  String get chatMessageCopyMessageId => 'Kopiuj identyfikator wiadomości';

  @override
  String get chatMessageViewReactions => 'Wyświetl reakcje';

  @override
  String get chatMessageRemoveAllReactions => 'Usuń wszystkie reakcje';

  @override
  String get chatMessageDebug => 'Debuguj wiadomość';

  @override
  String get messageAlertNote => 'Notatka';

  @override
  String get messageAlertTip => 'Wskazówka';

  @override
  String get messageAlertImportant => 'Ważne';

  @override
  String get messageAlertWarning => 'Ostrzeżenie';

  @override
  String get messageAlertCaution => 'Uwaga';

  @override
  String get chatMessageDebugSheetTitle => 'Debuguj wiadomość';

  @override
  String get chatMessageDebugCopyJson => 'Kopiuj JSON';

  @override
  String get chatMessageDebugJsonCopiedToast =>
      'JSON wiadomości skopiowany do schowka';

  @override
  String get chatReactionsSheetTitle => 'Reakcje';

  @override
  String get chatReactionsSheetEmpty =>
      'Nikt jeszcze nie zareagował w ten sposób.';

  @override
  String get chatReactionAddFailed => 'Nie udało się dodać reakcji';

  @override
  String get chatReactionRemoveFailed => 'Nie udało się usunąć reakcji';

  @override
  String get chatMessageReport => 'Zgłoś wiadomość';

  @override
  String get reportFlowTitleMessage => 'Zgłoś wiadomość';

  @override
  String get reportFlowTitleUserProfile => 'Zgłoś profil';

  @override
  String get reportFlowTitleCommunity => 'Zgłoś społeczność';

  @override
  String get reportFlowSummaryTitle => 'Sprawdź swoje zgłoszenie';

  @override
  String get reportFlowSummarySubtitle =>
      'Upewnij się, że wszystko wygląda dobrze, zanim wyślesz.';

  @override
  String reportFlowDisclaimer(String guidelines) {
    return 'Zgłaszaj tylko to, co Twoim zdaniem narusza zasady. Nadużywanie zgłoszeń jest niezgodne z naszymi $guidelines.';
  }

  @override
  String get reportFlowCommunityGuidelinesLink => 'zasadami społeczności';

  @override
  String get reportFlowDisclaimerNoLink =>
      'Zgłaszaj tylko to, co Twoim zdaniem faktycznie narusza zasady, i nie wysyłaj tego samego zgłoszenia dwa razy.';

  @override
  String get reportFlowReceived =>
      'OpenPak Community otrzymało Twoje zgłoszenie.';

  @override
  String get reportFlowMessagePrivacy =>
      'W wiadomości prywatnej udostępniana jest tylko wybrana wiadomość wraz z załącznikami. Na kanale społeczności zgłoszenie może obejmować także sąsiednie wiadomości.';

  @override
  String get reportFlowSelectedMessage => 'Wiadomość, którą zgłaszasz';

  @override
  String get reportFlowSelectedPerson => 'Osoba, którą zgłaszasz';

  @override
  String get reportFlowSelectedCommunity => 'Społeczność, którą zgłaszasz';

  @override
  String get reportFlowReportCategory => 'Twoje odpowiedzi';

  @override
  String get reportFlowSubmit => 'Wyślij zgłoszenie';

  @override
  String get reportFlowBack => 'Wstecz';

  @override
  String get reportFlowNext => 'Dalej';

  @override
  String get reportFlowDone => 'Gotowe';

  @override
  String get reportFlowThankYouTitle => 'Zgłoszenie wysłane';

  @override
  String get reportFlowThankYouNoReportTitle => 'Dziękujemy za sygnał';

  @override
  String reportFlowThankYouBody(String productName) {
    return 'Zespół ds. bezpieczeństwa $productName przeanalizuje Twoje zgłoszenie. Nie ujawnimy, że pochodziło od Ciebie.';
  }

  @override
  String get reportFlowThankYouBodySelfHosted =>
      'Administratorzy tej instancji przeanalizują Twoje zgłoszenie. Nie ujawnimy, że pochodziło od Ciebie.';

  @override
  String get reportFlowThankYouNoReportBody =>
      'Dziękujemy za informację. To samo w sobie nie narusza naszych zasad, więc nie wysłaliśmy zgłoszenia. Jeśli jest skierowane do kogoś lub zawiera obelgi, zgłoś to ponownie i wybierz „Treści obraźliwe lub szkodliwe”.';

  @override
  String get reportFlowThankYouNoReportBodyShort =>
      'Dziękujemy za informację. To samo w sobie nie narusza naszych zasad, więc nie wysłaliśmy zgłoszenia.';

  @override
  String get reportFlowMoreYouCanDo => 'Twoje opcje';

  @override
  String reportFlowBlockName(String name) {
    return 'Zablokuj użytkownika $name';
  }

  @override
  String get reportFlowBlockDescription =>
      'Ukrywa wiadomości tej osoby i uniemożliwia jej wysyłanie Ci wiadomości';

  @override
  String get reportFlowBlockButton => 'Zablokuj';

  @override
  String get reportFlowBlockedButton => 'Zablokowano';

  @override
  String get reportFlowUrgentBanner =>
      'Jeśli ktoś jest w bezpośrednim niebezpieczeństwie, najpierw skontaktuj się z lokalnymi służbami ratunkowymi.';

  @override
  String get reportFlowLoadFailed =>
      'Nie udało się załadować formularza zgłoszenia.';

  @override
  String get reportFlowTryAgain => 'Spróbuj ponownie';

  @override
  String get reportFlowOutdated =>
      'Formularz zgłoszenia został zmieniony. Zacznij ponownie.';

  @override
  String get reportFlowAlreadyReported =>
      'Ta wiadomość została już przez Ciebie zgłoszona.';

  @override
  String get reportFlowAlreadyReportedProfile =>
      'Ten profil został już przez Ciebie dzisiaj zgłoszony.';

  @override
  String get reportFlowAlreadyReportedCommunity =>
      'Ta społeczność została już przez Ciebie zgłoszona.';

  @override
  String get reportFlowRateLimited =>
      'Zbyt szybko wysyłasz zgłoszenia. Spróbuj ponownie później.';

  @override
  String get reportFlowSubmitFailed =>
      'Twoje zgłoszenie nie zostało wysłane. Spróbuj ponownie.';

  @override
  String get reportFlowAccountSetupRequired =>
      'Dokończ rejestrację konta i zweryfikuj swój adres e-mail, aby wysyłać zgłoszenia.';

  @override
  String get chatMessageSuppressEmbeds => 'Ukryj osadzone treści';

  @override
  String get chatMessageUnsuppressEmbeds => 'Pokaż osadzone treści';

  @override
  String get chatMessageDelete => 'Usuń wiadomość';

  @override
  String get chatMessageDeleteConfirmTitle => 'Usuń wiadomość';

  @override
  String get chatMessageDeleteConfirmDescription =>
      'Czy na pewno chcesz usunąć tę wiadomość?';

  @override
  String get chatMessageDeleteAttachment => 'Usuń załącznik';

  @override
  String get chatMessageDeleteAttachmentConfirmDescription =>
      'Czy na pewno chcesz usunąć ten załącznik?';

  @override
  String get chatMessageEditAttachmentAltText => 'Edytuj tekst alternatywny';

  @override
  String get chatMessageMore => 'Więcej';

  @override
  String get chatEditingMessage => 'Edytowanie wiadomości';

  @override
  String get chatReplyOriginalDeleted =>
      'Oryginalna wiadomość została usunięta';

  @override
  String get chatReplyOriginalFailedToLoad =>
      'Nie udało się załadować oryginalnej wiadomości';

  @override
  String get chatReplyAttachedMedia => 'Wiadomość zawiera załączone multimedia';

  @override
  String chatBlockedMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zablokowanych wiadomości',
      one: '1 zablokowana wiadomość',
    );
    return '$_temp0';
  }

  @override
  String chatSpammerMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count potencjalnych wiadomości od spamerów',
      one: '1 potencjalna wiadomość od spamera',
    );
    return '$_temp0';
  }

  @override
  String get chatReplyHiddenBlockedAuthor =>
      'Odpowiedź ukryta, ponieważ oryginalny autor jest zablokowany.';

  @override
  String get chatReplyHiddenSpammerAuthor =>
      'Odpowiedź ukryta, ponieważ oryginalny autor został oznaczony jako spamer.';

  @override
  String get devMarkAsSpamLocally => 'Oznacz jako spam lokalnie';

  @override
  String get devIgnoreSpamFlag => 'Ignoruj oznaczenie jako spam';

  @override
  String get chatMessagesLoadError => 'Nie udało się załadować wiadomości.';

  @override
  String get dmEmptyStateTitle => 'Brak wiadomości';

  @override
  String get dmEmptyStateBody => 'Wyślij wiadomość, aby rozpocząć rozmowę.';

  @override
  String get chatMessagesFailedToLoad => 'Nie udało się załadować wiadomości';

  @override
  String get chatReplyMentionOverrideTitle => 'Zmienić preferencje wzmianek?';

  @override
  String chatReplyMentionPrefersMentionBody(String authorNickname) {
    return '$authorNickname woli odpowiedzi ze wzmianką. Wysłać mimo to bez wzmianki?';
  }

  @override
  String chatReplyMentionPrefersNoMentionBody(String authorNickname) {
    return '$authorNickname woli odpowiedzi bez wzmianki. Wysłać mimo to ze wzmianką?';
  }

  @override
  String get chatReplyMentionIgnorePreference => 'Ignoruj preferencje';

  @override
  String get chatReplyMentionDisableTooltip =>
      'Kliknij, aby nie powiadamiać wzmianką użytkownika, któremu odpowiadasz.';

  @override
  String get chatReplyMentionEnableTooltip =>
      'Kliknij, aby powiadamiać wzmianką użytkownika, któremu odpowiadasz.';

  @override
  String chatReplyMentionWantsMentionTooltip(String authorNickname) {
    return '$authorNickname chce otrzymywać @wzmiankę w odpowiedziach.';
  }

  @override
  String chatReplyMentionWantsNoMentionTooltip(String authorNickname) {
    return '$authorNickname nie chce otrzymywać @wzmianki w odpowiedziach.';
  }

  @override
  String chatReplyMentionLikesMentionTooltip(String authorNickname) {
    return '$authorNickname woli otrzymywać @wzmiankę w odpowiedziach, ale nie ma nic przeciwko, jeśli ją wyłączysz.';
  }

  @override
  String chatReplyMentionLikesNoMentionTooltip(String authorNickname) {
    return '$authorNickname woli odpowiedzi bez @wzmianki, ale nie ma nic przeciwko, jeśli ją włączysz.';
  }

  @override
  String get chatReplyMentionConfirmTurnOffTooltip =>
      'Przed wyłączeniem poprosimy Cię o potwierdzenie.';

  @override
  String get chatReplyMentionConfirmTurnOnTooltip =>
      'Przed włączeniem poprosimy Cię o potwierdzenie.';

  @override
  String get chatReplyMentionAccessibilityLabel =>
      'Wzmiankuj odpowiadającego użytkownika';

  @override
  String get chatReplyMentionOn => 'WŁ.';

  @override
  String get chatReplyMentionOff => 'WYŁ.';

  @override
  String chatReplyingTo(String authorName) {
    return 'Odpowiadasz użytkownikowi $authorName';
  }

  @override
  String chatForwardedFrom(String source) {
    return 'Przekazano dalej z: $source';
  }

  @override
  String get chatForwardedLabel => 'Przekazano dalej';

  @override
  String get chatForwardedFromLabel => 'Przekazano dalej z:';

  @override
  String get chatReplyCancel => 'Anuluj odpowiedź';

  @override
  String get chatEditMessageHint => 'Edytuj wiadomość';

  @override
  String get chatEditNoChanges => 'Brak zmian do zapisania';

  @override
  String get chatEditFailed => 'Nie udało się zaktualizować wiadomości';

  @override
  String get chatEditFailedEditAgain => 'Edytuj ponownie';

  @override
  String get chatChannelNotReady =>
      'Ten kanał nie jest jeszcze gotowy. Spróbuj ponownie za chwilę.';

  @override
  String get chatMessageEdited => '(edytowano)';

  @override
  String get chatMessageSilent => 'To była wiadomość @silent.';

  @override
  String chatMessageTimestampToday(String time) {
    return 'Dzisiaj o $time';
  }

  @override
  String chatMessageTimestampYesterday(String time) {
    return 'Wczoraj o $time';
  }

  @override
  String get mediaViewerImagePreview => 'Podgląd obrazu';

  @override
  String get mediaViewerClose => 'Zamknij przeglądarkę multimediów';

  @override
  String get mediaViewerOpenInBrowser => 'Otwórz w przeglądarce';

  @override
  String get mediaViewerOptions => 'Opcje multimediów';

  @override
  String get mediaViewerCopyLink => 'Kopiuj link';

  @override
  String get mediaViewerForward => 'Przekaż dalej';

  @override
  String get mediaViewerZoomIn => 'Powiększ';

  @override
  String get mediaViewerZoomOut => 'Pomniejsz';

  @override
  String get mediaViewerPreviousAttachment => 'Poprzedni załącznik';

  @override
  String get mediaViewerNextAttachment => 'Następny załącznik';

  @override
  String mediaViewerAttachmentIndex(int current, int total) {
    return '$current/$total';
  }

  @override
  String mediaViewerAttachmentThumbnail(int index) {
    return 'Załącznik $index';
  }

  @override
  String get mediaViewerDismissBackdrop => 'Zamknij';

  @override
  String get videoPlayerPlay => 'Odtwórz';

  @override
  String get videoPlayerPause => 'Wstrzymaj';

  @override
  String get videoPlayerVolume => 'Głośność';

  @override
  String videoPlayerPlaybackSpeed(String speed) {
    return 'Szybkość odtwarzania ${speed}x';
  }

  @override
  String get videoPlayerFullScreen => 'Pełny ekran';

  @override
  String get chatAttachmentVideoToggleControls => 'Przełącz kontrolki wideo';

  @override
  String get chatAttachmentVideoMute => 'Wycisz wideo';

  @override
  String get chatAttachmentVideoUnmute => 'Włącz dźwięk wideo';

  @override
  String get chatAttachmentVideoPlay => 'Odtwórz wideo';

  @override
  String get chatAttachmentVideoPause => 'Wstrzymaj wideo';

  @override
  String get chatAttachmentVideoProgress => 'Postęp wideo';

  @override
  String get chatVideoPlaybackFailed => 'Nie można odtworzyć tego wideo.';

  @override
  String get chatImageCouldNotLoad => 'Nie można załadować tego obrazu.';

  @override
  String get composerAutocompleteRoleMentionDescription =>
      'Powiadom użytkowników z tą rolą, którzy mają uprawnienia do wyświetlania tego kanału.';

  @override
  String get composerAutocompleteSuggestions => 'Sugestie';

  @override
  String get composerAutocompleteCommandsHeading => 'Polecenia';

  @override
  String get composerAutocompleteChoicesHeading => 'Opcje';

  @override
  String get composerAutocompleteOptionalArgumentsHeading =>
      'Opcjonalne argumenty';

  @override
  String get composerAutocompleteMediaHeading => 'Multimedia';

  @override
  String get composerAutocompleteStickersHeading => 'Naklejki';

  @override
  String get composerAutocompleteEmojisHeading => 'Emoji';

  @override
  String get composerAutocompleteGifsHeading => 'GIF-y';

  @override
  String get composerAutocompleteNoGifs => 'Nie znaleziono GIF-ów';

  @override
  String get composerCommandShrugDescription =>
      'Dołącza ¯\\_(ツ)_/¯ do Twojej wiadomości.';

  @override
  String get composerCommandTableflipDescription =>
      'Dołącza (╯°□°)╯︵ ┻━┻ do Twojej wiadomości.';

  @override
  String get composerCommandUnflipDescription =>
      'Dołącza ┬─┬ ノ( ゜-゜ノ) do Twojej wiadomości.';

  @override
  String get composerCommandMeDescription =>
      'Wyślij wiadomość akcji (zostanie wyświetlona kursywą).';

  @override
  String get composerCommandSpoilerDescription =>
      'Wyślij wiadomość ze spoilerem (ukrywa w tagach spoilera).';

  @override
  String get composerCommandTtsDescription =>
      'Wyślij wiadomość odczytywaną na głos przez syntezator mowy.';

  @override
  String get composerCommandNickDescription =>
      'Zmień swój pseudonim w tej społeczności.';

  @override
  String get composerCommandKickDescription =>
      'Wyrzuć członka z tej społeczności.';

  @override
  String get composerCommandBanDescription =>
      'Zbanuj członka w tej społeczności.';

  @override
  String get composerCommandMsgDescription =>
      'Wyślij wiadomość prywatną do użytkownika.';

  @override
  String get composerCommandSavedDescription =>
      'Wyślij zapisany element multimedialny.';

  @override
  String get composerCommandStickerDescription => 'Wyślij naklejkę.';

  @override
  String get composerCommandGifDescription => 'Wyszukaj i wyślij GIF-a.';

  @override
  String get composerCommandMemberOption =>
      'Członek, którego dotyczy działanie.';

  @override
  String get composerCommandReasonOption => 'Powód (opcjonalnie).';

  @override
  String get composerCommandMessageOption => 'Wiadomość do wysłania.';

  @override
  String get composerCommandQueryOption => 'Czego szukać.';

  @override
  String get composerCommandNicknameOption =>
      'Twój nowy pseudonim lub pozostaw puste, aby zresetować.';

  @override
  String get composerCommandDeleteMessagesOption =>
      'Z jakiego okresu usunąć ostatnie wiadomości tego członka.';

  @override
  String get composerCommandDeleteMessagesNone => 'Nie usuwaj żadnych';

  @override
  String composerCommandDeleteMessagesDays(int count) {
    return 'Poprzednie $count dni';
  }

  @override
  String get composerCommandDeleteMessagesOneDay => 'Z ostatnich 24 godzin';

  @override
  String get composerCommandOptionRequired =>
      'Ta opcja jest wymagana. Podaj wartość.';

  @override
  String get composerCommandClear => 'Wyczyść polecenie';

  @override
  String composerCommandNicknameChanged(
    String previousNickname,
    String newNickname,
  ) {
    return 'Zmieniono Twój pseudonim w tej społeczności z **$previousNickname** na **$newNickname**.';
  }

  @override
  String get composerCommandUnknownUser => 'Nieznany użytkownik';

  @override
  String composerCommandMsgFailed(String username) {
    return 'Nie udało się wysłać wiadomości do **$username**. Mogą mieć wyłączone wiadomości prywatne lub możesz być zablokowany.';
  }

  @override
  String composerCommandOptionalMore(int count) {
    return '+$count więcej';
  }

  @override
  String get addGuildModalTitle => 'Dodaj społeczność';

  @override
  String get addGuildModalLandingDescription =>
      'Utwórz nową społeczność lub dołącz do istniejącej.';

  @override
  String get addGuildCreateCommunity => 'Utwórz społeczność';

  @override
  String get addGuildJoinCommunity => 'Dołącz do społeczności';

  @override
  String get addGuildImportDiscordTemplate => 'Importuj szablon Discord';

  @override
  String get addGuildJoinTitle => 'Dołącz do społeczności';

  @override
  String get addGuildJoinDescription =>
      'Wprowadź link z zaproszeniem, aby dołączyć do społeczności.';

  @override
  String get addGuildInviteLinkLabel => 'Link z zaproszeniem';

  @override
  String get addGuildJoinSubmit => 'Dołącz do społeczności';

  @override
  String get addGuildInviteInvalid =>
      'To zaproszenie jest nieprawidłowe lub wygasło.';

  @override
  String get addGuildCreateTitle => 'Utwórz społeczność';

  @override
  String get addGuildCreateDescription =>
      'Stwórz społeczność, aby rozmawiać ze znajomymi.';

  @override
  String get addGuildCreateNameLabel => 'Nazwa społeczności';

  @override
  String get addGuildCreateSubmit => 'Utwórz społeczność';

  @override
  String get addGuildCreateFailed =>
      'Nie udało się utworzyć społeczności. Spróbuj ponownie.';

  @override
  String get addGuildCreateClaimTitle => 'Dokończ rejestrację swojego konta';

  @override
  String get addGuildCreateClaimDescription =>
      'Musisz dokończyć rejestrację konta, zanim utworzysz społeczność.';

  @override
  String get addGuildCreateVerifyTitle => 'Zweryfikuj swój adres e-mail';

  @override
  String get addGuildCreateVerifyDescription =>
      'Musisz zweryfikować swój adres e-mail, zanim utworzysz społeczność.';

  @override
  String get addGuildCreateAnimatedIconUnsupported =>
      'Animowane ikony nie są obsługiwane podczas tworzenia nowej społeczności. Użyj statycznego obrazu.';

  @override
  String get addGuildCreateGuidelinesBefore =>
      'Tworząc społeczność, zgadzasz się przestrzegać i podtrzymywać ';

  @override
  String addGuildCreateGuidelinesLink(String productName) {
    return 'Wytyczne społeczności $productName';
  }

  @override
  String get addGuildCreateSingleCommunityBlocked =>
      'Ta instancja jest pojedynczą społecznością, więc nie można tworzyć dodatkowych społeczności.';

  @override
  String get addGuildCreateChangeIcon => 'Zmień ikonę';

  @override
  String get addGuildCreateIconLabel => 'Ikona społeczności';

  @override
  String get addGuildCreateIconHint =>
      'PNG, JPEG, WebP, AVIF, HEIC, HEIF, JXL, SVG. Maks. 10 MB. Zalecane: 512×512 px';

  @override
  String get addGuildImportDescription =>
      'Wklej adres URL szablonu Discord, aby zaimportować jego strukturę do nowej społeczności.';

  @override
  String get addGuildImportUrlLabel => 'Adres URL szablonu';

  @override
  String get addGuildImportUrlInvalid =>
      'Wpisz prawidłowy adres URL lub kod szablonu Discord.';

  @override
  String get addGuildImportFetchFailed =>
      'Nie udało się pobrać szablonu społeczności. Szablon może nie istnieć lub usługa zewnętrzna jest niedostępna.';

  @override
  String get addGuildImportInvalidResponse =>
      'To nie wygląda na prawidłową odpowiedź szablonu.';

  @override
  String get addGuildImportTemplateLabel => 'Szablon';

  @override
  String addGuildImportTemplateStats(
    int textChannelCount,
    int voiceChannelCount,
    int categoryCount,
    int roleCount,
  ) {
    return '$textChannelCount tekstowych, $voiceChannelCount głosowych, $categoryCount kategorii, $roleCount ról';
  }

  @override
  String get addGuildImportRemoveIcon => 'Usuń ikonę';

  @override
  String get addGuildImportTemplateInvalid =>
      'Dane szablonu społeczności są nieprawidłowe lub uszkodzone.';

  @override
  String get chatMessageRemoveAllReactionsConfirmTitle =>
      'Usuń wszystkie reakcje';

  @override
  String get chatMessageRemoveAllReactionsConfirmDescription =>
      'Czy na pewno chcesz usunąć wszystkie reakcje z tej wiadomości?';

  @override
  String get chatMessagePinConfirm => 'Przypnij';

  @override
  String get chatMessagePinConfirmDescription =>
      'Przypnij tę wiadomość do kanału, aby wszyscy ją widzieli.';

  @override
  String get chatMessageUnpinConfirmTitle => 'Odepnij wiadomość';

  @override
  String get chatMessageUnpinConfirmDescription =>
      'Cofnąć przypiętą wiadomość w czasie?';

  @override
  String systemPinMessage(
    String username,
    String messageLink,
    String allPinsLink,
  ) {
    return '$username przypiął $messageLink na tym kanale. Zobacz $allPinsLink.';
  }

  @override
  String get systemPinMessageMessageLink => 'wiadomość';

  @override
  String get systemPinMessageAllPinsLink => 'wszystkie przypięte wiadomości';

  @override
  String get channelPinsEmptyTitle => 'Brak przypiętych wiadomości';

  @override
  String get channelPinsEmptyDescription =>
      'Przypięte wiadomości pojawią się tutaj.';

  @override
  String get channelDetailsFallbackTitle => 'Szczegóły';

  @override
  String channelDetailsGroupDmSubtitle(int count) {
    return 'DM grupowe · $count członków';
  }

  @override
  String channelDetailsCloseDmDescription(String name) {
    return 'Zamknąć rozmowę z $name?';
  }

  @override
  String channelDetailsLeaveGroupDescription(String name) {
    return 'Opuścić $name?';
  }

  @override
  String get channelDetailsChannelSettingsTitle => 'Ustawienia kanału';

  @override
  String get channelDetailsGroupSettingsTitle => 'Ustawienia grupy';

  @override
  String get channelDetailsDmSettingsTitle => 'Ustawienia DM';

  @override
  String get channelDetailsInvitePeople => 'Zaproś osoby';

  @override
  String get channelDetailsCopyLink => 'Kopiuj link';

  @override
  String get channelMenuCopyChannelLink => 'Kopiuj link do kanału';

  @override
  String get channelMenuCopyRedirectLink => 'Kopiuj link przekierowania';

  @override
  String get channelDetailsAddFriendsToGroup => 'Dodaj znajomych do grupy';

  @override
  String get channelDetailsGroupInvites => 'Zaproszenia do grupy';

  @override
  String get channelDetailsEditChannel => 'Edytuj kanał';

  @override
  String get channelDetailsDeleteChannel => 'Usuń kanał';

  @override
  String get channelSettingsEditCategory => 'Edytuj kategorię';

  @override
  String get channelSettingsTabOverview => 'Przegląd';

  @override
  String get channelSettingsTabPermissions => 'Uprawnienia';

  @override
  String get channelSettingsTabInvites => 'Zaproszenia';

  @override
  String get channelSettingsTabWebhooks => 'Webhooki';

  @override
  String get channelSettingsDeleteChannel => 'Usuń kanał';

  @override
  String channelSettingsDeleteChannelConfirm(String channelName) {
    return 'Czy na pewno chcesz usunąć $channelName? Tej operacji nie można cofnąć.';
  }

  @override
  String channelSettingsDeleteCategoryConfirm(String categoryName) {
    return 'Czy na pewno chcesz usunąć $categoryName? Tej operacji nie można cofnąć.';
  }

  @override
  String get channelSettingsDeleteCategory => 'Usuń kategorię';

  @override
  String get channelSettingsChannelUpdated => 'Kanał zaktualizowany';

  @override
  String get channelSettingsChannelName => 'Nazwa kanału';

  @override
  String get channelSettingsCategoryName => 'Nazwa kategorii';

  @override
  String get channelSettingsMyCategory => 'Moja kategoria';

  @override
  String get categoryExpandCategory => 'Rozwiń kategorię';

  @override
  String get categoryCollapseCategory => 'Zwiń kategorię';

  @override
  String get categoryExpandAllCategories => 'Rozwiń wszystkie kategorie';

  @override
  String get categoryCollapseAllCategories => 'Zwiń wszystkie kategorie';

  @override
  String get categoryMuteCategory => 'Wycisz kategorię';

  @override
  String get categoryUnmuteCategory => 'Cofnij wyciszenie kategorii';

  @override
  String get categoryCopyCategoryId => 'Kopiuj ID kategorii';

  @override
  String get categoryIdCopied => 'Skopiowano identyfikator kategorii';

  @override
  String get channelSettingsChannelNamePlaceholder => 'ogólne';

  @override
  String get channelSettingsUrl => 'URL';

  @override
  String get channelSettingsUrlPlaceholder => 'https://example.com';

  @override
  String get channelSettingsTopic => 'Temat';

  @override
  String get channelSettingsTopicPlaceholder => 'Dodaj temat do tego kanału';

  @override
  String get channelSettingsInsertEmoji => 'Wstaw emoji';

  @override
  String get channelSettingsTopicTooLongTitle => 'Temat kanału jest za długi.';

  @override
  String get channelSettingsTopicTooLongMessage =>
      'Skróć temat i spróbuj ponownie.';

  @override
  String get channelSettingsSlowmode => 'Tryb wolny';

  @override
  String channelSettingsSlowmodeDescription(
    String bypassSlowmodePermissionLabel,
  ) {
    return 'Odstęp między wiadomościami. Użytkownicy z uprawnieniem „$bypassSlowmodePermissionLabel” mogą go obejść.';
  }

  @override
  String get channelSettingsSlowmodeOff => 'Wyłączone';

  @override
  String channelSettingsSlowmodeSeconds(int seconds) {
    return '$seconds sekund';
  }

  @override
  String channelSettingsSlowmodeMinutes(int minutes) {
    return '$minutes minuty';
  }

  @override
  String channelSettingsSlowmodeHours(int hours) {
    return '$hours godz.';
  }

  @override
  String channelSettingsSlowmodeOneMinute(int oneMinute) {
    return '$oneMinute minuta';
  }

  @override
  String channelSettingsSlowmodeOneHour(int oneHour) {
    return '$oneHour godzina';
  }

  @override
  String get channelSettingsVoiceQuality => 'Jakość głosu';

  @override
  String get channelSettingsVoiceQualityDescription =>
      'Wyższa przepustowość = lepsza jakość i większe zużycie danych.';

  @override
  String channelSettingsVoiceQualityKbps(int kilobits) {
    return '$kilobits kb/s';
  }

  @override
  String get channelSettingsParticipantLimit => 'Limit uczestników';

  @override
  String get channelSettingsParticipantLimitDescription =>
      'Maksymalna liczba członków, którzy mogą dołączyć jednocześnie. 0 oznacza nielimitowaną.';

  @override
  String channelSettingsParticipantLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uczestników',
      one: '1 uczestnik',
      zero: '∞ Bez limitu',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsConnectionLimit => 'Limit połączeń';

  @override
  String get channelSettingsConnectionLimitDescription =>
      'Maksymalna liczba aktywnych połączeń, które jeden użytkownik może utrzymać na tym kanale.';

  @override
  String channelSettingsConnectionLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count połączeń',
      one: '1 połączenie',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsVoiceRegion => 'Region głosowy';

  @override
  String get channelSettingsVoiceRegionDescription =>
      'Wybierz region głosu dla tego kanału. Automatyczny wybierze najbliższy region.';

  @override
  String get channelSettingsVoiceRegionAutomatic => 'Automatycznie';

  @override
  String get channelSettingsVoiceRegionsLoadFailed =>
      'Nie udało się załadować regionów głosowych';

  @override
  String get channelSettingsVoiceRegionsLoadFailedDescription =>
      'Spróbuj ponownie za chwilę.';

  @override
  String channelSettingsMatureContentSectionDescription(String scopeLevel) {
    return 'Zmień ustawienie poziomu $scopeLevel dla tego kanału. Treści dla dorosłych będą wyświetlane za bramką przed wejściem.';
  }

  @override
  String get channelSettingsMatureContentInherit => 'Dziedzicz';

  @override
  String get channelSettingsMatureContentOn => 'Włączone';

  @override
  String get channelSettingsMatureContentOff => 'Wyłączone';

  @override
  String get channelSettingsMatureContentOnDescription =>
      'Oznacz ten kanał jako zawierający treści dla dorosłych.';

  @override
  String get channelSettingsMatureContentOffDescription =>
      'Pozostaw ten kanał bez ograniczeń dla treści dla dorosłych.';

  @override
  String channelSettingsMatureContentInheritsOn(String inheritedSourceLabel) {
    return 'Dziedziczone z $inheritedSourceLabel: włączone';
  }

  @override
  String channelSettingsMatureContentInheritsOff(String inheritedSourceLabel) {
    return 'Dziedziczone z $inheritedSourceLabel: wyłączone';
  }

  @override
  String get channelSettingsMatureContentCategoryScope => 'Kategoria';

  @override
  String get channelSettingsMatureContentCommunityScope => 'Społeczność';

  @override
  String get channelSettingsContentWarningToggle =>
      'Pokaż ostrzeżenie o treści w tym kanale';

  @override
  String get channelSettingsContentWarningToggleDescription =>
      'Wyświetla monit o zgodę przed wejściem na ten kanał.';

  @override
  String get channelSettingsContentWarningText => 'Własny tekst ostrzeżenia';

  @override
  String get channelSettingsContentWarningDefault => 'Zawiera treści wrażliwe.';

  @override
  String get channelSettingsUnknownRole => 'Nieznana rola';

  @override
  String get channelSettingsUnknownUser => 'Nieznany użytkownik';

  @override
  String get channelSettingsEveryoneRole => '@everyone';

  @override
  String get channelSettingsPermissionsAccessOverrides =>
      'Indywidualne uprawnienia dostępu';

  @override
  String channelSettingsPermissionsEditAccessFor(String name) {
    return 'Edytuj dostęp dla $name';
  }

  @override
  String get channelSettingsPermissionsBackToOverrides =>
      'Wróć do indywidualnych ustawień';

  @override
  String get channelSettingsPermissionsConfigureBaseAccess =>
      'Skonfiguruj podstawowy dostęp do tego kanału';

  @override
  String get channelSettingsPermissionsConfigureRoleOverrides =>
      'Skonfiguruj indywidualne uprawnienia tej roli';

  @override
  String get channelSettingsPermissionsConfigureMemberOverrides =>
      'Skonfiguruj indywidualne uprawnienia tego członka';

  @override
  String get channelSettingsPermissionsSearchPlaceholder => 'Szukaj uprawnień…';

  @override
  String get channelSettingsPermissionsChannelAccessUpdated =>
      'Dostęp do kanału zaktualizowany';

  @override
  String get channelSettingsPermissionsTitle => 'Kontrola dostępu';

  @override
  String get channelSettingsPermissionsSyncedWithParentPrefix =>
      'Ten kanał jest zsynchronizowany z kategorią nadrzędną ';

  @override
  String get channelSettingsPermissionsSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentPrefix =>
      'Ten kanał nie jest zsynchronizowany z kategorią nadrzędną ';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsSyncWithCategory =>
      'Synchronizuj z kategorią';

  @override
  String get channelSettingsPermissionsSyncedWithParentToast =>
      'Kanał zsynchronizowany z kategorią nadrzędną';

  @override
  String get channelSettingsPermissionsAddOverride =>
      'Dodaj indywidualne uprawnienia';

  @override
  String get channelSettingsPermissionsSearchRolesOrMembers =>
      'Szukaj ról lub członków…';

  @override
  String get channelSettingsDeleteInvite => 'Usuń zaproszenie';

  @override
  String get channelSettingsDeleteInviteConfirm =>
      'Usunąć to zaproszenie? Tej operacji nie można cofnąć.';

  @override
  String get channelSettingsCopyInviteCode => 'Kopiuj kod zaproszenia';

  @override
  String get channelSettingsCopyInviteUrl => 'Kopiuj link z zaproszeniem';

  @override
  String get channelSettingsWebhookCreated => 'Utworzono webhooka';

  @override
  String get channelSettingsWebhookCreateFailed =>
      'Nie udało się utworzyć webhooka';

  @override
  String get channelSettingsCreateWebhook => 'Utwórz webhooka';

  @override
  String get channelSettingsInvitesDescription =>
      'Zarządzaj linkami zapraszającymi do tego kanału.';

  @override
  String get channelSettingsInvitesCreate => 'Utwórz zaproszenie';

  @override
  String get channelSettingsInvitesEmpty => 'Brak linków z zaproszeniami';

  @override
  String get channelSettingsInvitesEmptyDescription =>
      'Ten kanał nie ma jeszcze żadnych linków z zaproszeniami. Utwórz jeden, aby zaprosić osoby do tego kanału.';

  @override
  String get channelSettingsInvitesLoadFailedDescription =>
      'Wystąpił błąd podczas ładowania linków z zaproszeniami dla tego kanału. Spróbuj ponownie.';

  @override
  String get channelSettingsWebhooksDescription =>
      'Zarządzaj przychodzącymi webhookami, które mogą publikować wiadomości na tym kanale.';

  @override
  String get channelSettingsWebhooksEmpty => 'Brak webhooków';

  @override
  String get channelSettingsWebhooksEmptyDescription =>
      'Dla tego kanału nie skonfigurowano żadnych webhooków. Utwórz webhook, aby umożliwić aplikacjom zewnętrznym publikowanie wiadomości.';

  @override
  String get channelSettingsWebhooksUnsupported =>
      'Ten kanał nie obsługuje webhooków.';

  @override
  String channelSettingsWebhooksPermissionRequired(String permission) {
    return 'Potrzebujesz uprawnienia „$permission”, aby wyświetlać i edytować webhooki dla tego kanału.';
  }

  @override
  String get channelSettingsWebhooksLoadFailedTitle =>
      'Nie udało się załadować webhooków';

  @override
  String get channelSettingsWebhooksLoadFailedDescription =>
      'Wystąpił błąd podczas ładowania webhooków dla tego kanału. Spróbuj ponownie.';

  @override
  String channelSettingsWebhooksCreatedBy(String creator, String date) {
    return 'Utworzone przez $creator dnia $date';
  }

  @override
  String get channelSettingsWebhooksAvatar => 'Awatar';

  @override
  String get channelSettingsWebhooksUploadImage => 'Prześlij obraz';

  @override
  String get channelSettingsWebhooksRemove => 'Usuń';

  @override
  String get channelSettingsWebhooksName => 'Nazwa';

  @override
  String get channelSettingsWebhooksNamePlaceholder => 'Nazwa webhooka';

  @override
  String get channelSettingsWebhooksChannel => 'Kanał';

  @override
  String get channelSettingsWebhooksUrl => 'Adres URL webhooka';

  @override
  String get channelSettingsWebhooksCopyUrl => 'Kopiuj adres URL webhooka';

  @override
  String get channelSettingsWebhooksDelete => 'Usuń webhooka';

  @override
  String get channelSettingsWebhooksDeleteFailed =>
      'Nie udało się usunąć tego webhooka';

  @override
  String get channelSettingsWebhooksDeleteConfirm =>
      'Usunąć ten webhook? Nie można tego cofnąć.';

  @override
  String get channelSettingsWebhookTryAgainInAMoment =>
      'Spróbuj ponownie za chwilę.';

  @override
  String get channelMenuOpenChat => 'Otwórz czat';

  @override
  String get channelMenuDuplicateChannel => 'Duplikuj kanał';

  @override
  String channelDuplicateHelper(String channelName) {
    return 'Nowy kanał przejmie uprawnienia z kanału $channelName.';
  }

  @override
  String channelDuplicateVoiceHelper(String channelName) {
    return 'Nowy kanał głosowy przejmie uprawnienia, limit użytkowników i przepływność z kanału $channelName.';
  }

  @override
  String get channelMenuMoveToCategory => 'Przenieś do kategorii';

  @override
  String get channelMenuNoCategory => 'Bez kategorii';

  @override
  String get channelMoveCategoryFullTitle => 'Kategoria pełna';

  @override
  String channelMoveCategoryFullMessage(int maxChannelsPerCategory) {
    return 'Ta kategoria zawiera już maksymalną liczbę $maxChannelsPerCategory kanałów.';
  }

  @override
  String get channelMenuResetMatureContentAgreeState =>
      'Zresetuj stan zgody na treści dla dorosłych';

  @override
  String get channelMenuDeleteMyMessagesTitle =>
      'Usunąć Twoje wiadomości w tym kanale?';

  @override
  String get channelMenuDeleteMyMessagesDescription =>
      'Spowoduje to trwałe usunięcie wszystkich wiadomości wysłanych przez Ciebie na tym kanale. Tej operacji nie można cofnąć.';

  @override
  String get channelMenuDeleteMyMessagesConfirm => 'Usuń moje wiadomości';

  @override
  String get channelMenuDeletedYourMessages => 'Usunięto Twoje wiadomości';

  @override
  String get channelMenuCouldNotDeleteYourMessages =>
      'Nie udało się usunąć Twoich wiadomości';

  @override
  String get channelDetailsSystemMessage => 'Wiadomość systemowa';

  @override
  String get channelDetailsTextChannel => 'Kanał tekstowy';

  @override
  String get channelDetailsVoiceChannel => 'Kanał głosowy';

  @override
  String get channelDetailsCategory => 'Kategoria';

  @override
  String get channelDetailsLinkChannel => 'Połącz kanał';

  @override
  String get channelDetailsGenericChannel => 'Kanał';

  @override
  String get channelDetailsMutedConversation => 'Wyciszona rozmowa';

  @override
  String get channelDetailsUnmutedConversation => 'Wiadomość odblokowana';

  @override
  String get channelDetailsMutedChannel => 'Wyciszony kanał';

  @override
  String get channelDetailsUnmutedChannel => 'Odsubskrybowano kanał';

  @override
  String get channelDetailsNotificationSettingsUpdated =>
      'Zaktualizowano ustawienia powiadomień';

  @override
  String get channelDetailsTabMembers => 'Członkowie';

  @override
  String get channelDetailsTabPins => 'Przypięte';

  @override
  String get channelDetailsActionMute => 'Wycisz';

  @override
  String get channelDetailsActionUnmute => 'Otwórz powiadomienia';

  @override
  String get channelDetailsActionSearch => 'Szukaj';

  @override
  String get channelDetailsActionMore => 'Więcej';

  @override
  String get channelDetailsMembersEmptyTitle => 'Brak członków do wyświetlenia';

  @override
  String get channelDetailsMembersEmptyBody =>
      'Członkowie pojawią się tutaj, gdy dane społeczności zostaną załadowane.';

  @override
  String get memberListPermissionDeniedTitle =>
      'Nie możesz wyświetlić członków';

  @override
  String get memberListPermissionDeniedBody =>
      'Nie możesz wyświetlić członków tego kanału w tej społeczności';

  @override
  String get memberListUnavailableTitle => 'Lista członków niedostępna';

  @override
  String get memberListUnavailableBody =>
      'Listy członków są tymczasowo niedostępne w tej społeczności';

  @override
  String get channelDetailsPinsLoadFailedTitle =>
      'Nie można było załadować przypiętych wiadomości';

  @override
  String get channelDetailsPinsGuildEndHint =>
      'Osoby z uprawnieniem „Przypinaj wiadomości” mogą przypinać wiadomości, aby wszyscy je widzieli.';

  @override
  String get channelDetailsPinsDmEndHint =>
      'Możesz przypinać wiadomości w tej rozmowie, aby wszyscy je widzieli.';

  @override
  String get channelDetailsPinsEndReached => 'To już wszystko';

  @override
  String get channelHeaderPinnedMessages => 'Przypięte wiadomości';

  @override
  String get channelHeaderPinnedMessagesUnread =>
      'Przypięte wiadomości, nieprzeczytane';

  @override
  String get channelHeaderMemberList => 'Lista członków';

  @override
  String get channelHeaderInbox => 'Skrzynka odbiorcza';

  @override
  String get channelHeaderNotificationSettingsMuted =>
      'Ustawienia powiadomień, wyciszone';

  @override
  String get channelHeaderOpenDetails => 'Otwórz szczegóły kanału';

  @override
  String get channelDetailsSearchTitle => 'Szukaj';

  @override
  String get channelDetailsSearchHint => 'Szukaj wiadomości';

  @override
  String get channelDetailsSearchFilterFrom => 'Od';

  @override
  String get channelDetailsSearchFilterHas => 'Ma';

  @override
  String get channelDetailsSearchFilterIn => 'W';

  @override
  String get channelDetailsSearchFilterMentions => 'Wzmianki';

  @override
  String get channelDetailsSearchFilterMore => 'Więcej';

  @override
  String get channelDetailsSearchMoreFiltersActive => 'Aktywna';

  @override
  String channelDetailsSearchChannelsCount(int count) {
    return '$count kanałów';
  }

  @override
  String channelDetailsSearchUsersCount(int count) {
    return '$count użytkowników';
  }

  @override
  String get channelDetailsSearchAuthorTypeUser => 'Użytkownik';

  @override
  String get channelDetailsSearchAuthorTypeBot => 'Bot';

  @override
  String get channelDetailsSearchAuthorTypeWebhook => 'Webhook';

  @override
  String get channelDetailsSearchFilterByChannel => 'Filtruj według kanału';

  @override
  String get channelDetailsSearchChannelsHint => 'Szukaj kanałów';

  @override
  String get channelDetailsSearchChannelsEmpty => 'Nie znaleziono kanałów';

  @override
  String get channelDetailsSearchMoreFiltersPinned => 'Przypięte';

  @override
  String get channelDetailsSearchPinnedTrue => 'Tylko przypięte';

  @override
  String get channelDetailsSearchPinnedFalse => 'Wyklucz przypięte';

  @override
  String get channelDetailsSearchClearFilter => 'Wyczyść';

  @override
  String get channelDetailsSearchMoreFiltersAuthorType => 'Typ autora';

  @override
  String get channelDetailsSearchMoreFiltersDate => 'Data';

  @override
  String get channelDetailsSearchMoreFiltersDateMode => 'Tryb daty';

  @override
  String get channelDetailsSearchMoreFiltersPickDate => 'Wybierz datę';

  @override
  String get channelDetailsSearchMoreFiltersLink => 'Nazwa hosta linku';

  @override
  String get channelDetailsSearchMoreFiltersFileName => 'Nazwa pliku zawiera';

  @override
  String get channelDetailsSearchMoreFiltersFileType => 'Rozszerzenie pliku';

  @override
  String get channelDetailsSearchContentPoll => 'Ankieta';

  @override
  String get channelDetailsSearchContentPollDescription =>
      'Wiadomości z ankietą';

  @override
  String get channelDetailsSearchContentForward => 'Przekaż dalej';

  @override
  String get channelDetailsSearchContentForwardDescription =>
      'Przekazane wiadomości';

  @override
  String get channelDetailsSearchFilterSort => 'Sortuj';

  @override
  String get channelHeaderSearchFiltersTitle => 'Filtry wyszukiwania';

  @override
  String get channelHeaderSearchRecentTitle => 'Ostatnie wyszukiwania';

  @override
  String get channelHeaderSearchUsersTitle => 'Użytkownicy';

  @override
  String get channelHeaderSearchChannelsTitle => 'Kanały';

  @override
  String get channelHeaderSearchValuesTitle => 'Wartości';

  @override
  String get channelHeaderSearchDatesTitle => 'Daty';

  @override
  String get channelHeaderSearchDefaultBadge => 'Domyślne';

  @override
  String get channelHeaderSearchClearHistory => 'Wyczyść';

  @override
  String get channelSearchRemoveRecent => 'Usuń z ostatnich wyszukiwań';

  @override
  String get channelSearchFiltersButton => 'Filtry';

  @override
  String get channelSearchFilterMenuTitle => 'Filtruj wyniki';

  @override
  String get channelSearchFilterFromLabel => 'Od konkretnej osoby';

  @override
  String get channelSearchFilterMentionsLabel => 'Wspomina konkretną osobę';

  @override
  String get channelSearchFilterHasLabel => 'Zawiera link, plik lub osadzenie';

  @override
  String get channelSearchFilterInLabel => 'W konkretnym kanale';

  @override
  String get channelSearchFilterDuringLabel => 'Wysłane w danym dniu';

  @override
  String get channelSearchFilterBeforeLabel => 'Wysłane przed datą';

  @override
  String get channelSearchFilterAfterLabel => 'Wysłane po dacie';

  @override
  String get channelSearchFilterPinnedLabel => 'Przypięte lub nieprzypięte';

  @override
  String get channelSearchFilterAuthorTypeLabel => 'Według typu autora';

  @override
  String get channelSearchDateToday => 'Dzisiaj';

  @override
  String get channelSearchDateYesterday => 'Wczoraj';

  @override
  String get channelSearchTabMessages => 'Wiadomości';

  @override
  String get channelSearchTabImages => 'Obrazy';

  @override
  String get channelSearchTabPins => 'Przypięte';

  @override
  String get channelSearchTabLinks => 'Linki';

  @override
  String get channelSearchTabFiles => 'Pliki';

  @override
  String channelSearchTabCount(String label, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$label ($countString)';
  }

  @override
  String get channelSearchOpenFailedTitle =>
      'Nie udało się otworzyć wyniku wyszukiwania';

  @override
  String get channelSearchOpenFailedBody =>
      'Ta wiadomość już nie istnieje lub utracono dostęp do rozmowy.';

  @override
  String get channelSearchErrorTitle => 'Błąd';

  @override
  String get channelSearchErrorFallback =>
      'Wystąpił błąd podczas wyszukiwania.';

  @override
  String get channelSearchLoadMoreFailed =>
      'Nie udało się wczytać więcej wyników.';

  @override
  String get channelSearchTryAgain => 'Spróbuj ponownie';

  @override
  String get channelSearchNothingToSearchTitle => 'Brak kryteriów wyszukiwania';

  @override
  String channelSearchNothingToSearchBody(String query) {
    return 'Nie udało się zastosować żadnej części zapytania $query. Popraw podkreśloną wartość lub dodaj tekst do wyszukania.';
  }

  @override
  String channelSearchPageLimitNotice(int maxPages) {
    final intl.NumberFormat maxPagesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String maxPagesString = maxPagesNumberFormat.format(maxPages);

    return 'Można wyświetlić tylko pierwsze $maxPagesString stron wyników. Spróbuj doprecyzować wyszukiwanie.';
  }

  @override
  String uiPaginationGoToPage(int page) {
    return 'Przejdź do strony $page';
  }

  @override
  String get uiPaginationJumpToPage => 'Skocz do strony';

  @override
  String get uiPaginationPageInputLabel => 'Przejdź do strony';

  @override
  String channelSearchScopeStatus(String label) {
    return 'Zakres wyszukiwania: $label';
  }

  @override
  String channelSearchSortStatus(String label) {
    return 'Tryb sortowania: $label';
  }

  @override
  String get channelHeaderSearchFilterDescFrom => 'użytkownik';

  @override
  String get channelHeaderSearchFilterDescMentions => 'użytkownik';

  @override
  String get channelHeaderSearchFilterDescHas =>
      'link, osadzone, obraz, wideo, dźwięk, plik, naklejka, …';

  @override
  String get channelHeaderSearchFilterDescBefore => 'data lub zakres dat';

  @override
  String get channelHeaderSearchFilterDescOn => 'data lub zakres dat';

  @override
  String get channelHeaderSearchFilterDescDuring => 'data lub zakres dat';

  @override
  String get channelHeaderSearchFilterDescAfter => 'data lub zakres dat';

  @override
  String get channelHeaderSearchFilterDescIn => 'kanał';

  @override
  String get channelHeaderSearchFilterDescPinned => 'prawda czy fałsz';

  @override
  String get channelHeaderSearchFilterDescAuthorType =>
      'użytkownik, bot lub webhook';

  @override
  String get channelHeaderSearchFilterDescLinkFrom =>
      'nazwa hosta, np. example.com';

  @override
  String get channelHeaderSearchFilterDescFileName =>
      'część nazwy pliku załącznika';

  @override
  String get channelHeaderSearchFilterDescFileType =>
      'rozszerzenie pliku, np. png';

  @override
  String get channelHeaderSearchFilterDescSort =>
      'sygnatura czasowa lub trafność';

  @override
  String get channelHeaderSearchFilterDescOrder => 'rosnąco lub malejąco';

  @override
  String get channelHeaderSearchFilterDescExcludeUser => 'wyklucz użytkownika';

  @override
  String channelHeaderSearchFilterDescExcludeHas(String values) {
    return 'wyklucz $values';
  }

  @override
  String get channelHeaderSearchFilterDescExcludeIn => 'wyklucz kanał';

  @override
  String get channelHeaderSearchFilterDescExcludeLink =>
      'wyklucz domenę, np. example.com';

  @override
  String get channelHeaderSearchFilterDescExcludeFileName =>
      'wyklucz fragment nazwy załącznika';

  @override
  String get channelHeaderSearchFilterDescExcludeFileType =>
      'wyklucz rozszerzenie pliku, np. png';

  @override
  String channelHeaderSearchScopeButtonLabel(String label) {
    return 'Zakres wyszukiwania: $label';
  }

  @override
  String get channelHeaderSearchSuggestionsLabel => 'Podpowiedzi wyszukiwania';

  @override
  String get channelHeaderSearchShortcutsHint =>
      'Klawisze strzałek przeglądają podpowiedzi. Enter wybiera, Escape czyści, Tab przechodzi dalej.';

  @override
  String channelHeaderSearchSuggestionsAvailable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dostępnych $count podpowiedzi',
      many: 'Dostępnych $count podpowiedzi',
      few: 'Dostępne $count podpowiedzi',
      one: 'Dostępna 1 podpowiedź',
    );
    return '$_temp0';
  }

  @override
  String channelHeaderSearchSuggestionPosition(int position, int total) {
    return 'Podpowiedź $position z $total';
  }

  @override
  String get channelHeaderSearchUnnamedChannel => 'Bez nazwy';

  @override
  String get channelSearchDateNow => 'Teraz';

  @override
  String channelDetailsSearchResultCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString wyników',
      one: '1 wynik',
    );
    return '$_temp0';
  }

  @override
  String get channelDetailsSearchFilterByUser => 'Filtruj według użytkownika';

  @override
  String get channelDetailsSearchFilterByContent => 'Filtruj według treści';

  @override
  String get channelDetailsSearchSortBy => 'Sortuj wyniki według';

  @override
  String get channelDetailsSearchIn => 'Szukaj w';

  @override
  String get channelDetailsSearchEmptyTitle => 'Szukaj w tej rozmowie';

  @override
  String get channelDetailsSearchEmptyBody =>
      'Wpisz tekst, autora lub filtr treści, aby znaleźć wiadomości.';

  @override
  String get channelDetailsSearchIndexingTitle => 'Wiadomości są indeksowane';

  @override
  String get channelDetailsSearchIndexingBody =>
      'Spróbuj ponownie krótko po zakończeniu indeksowania tego zakresu przez wyszukiwanie.';

  @override
  String get channelDetailsSearchNoResultsTitle => 'Brak wyników';

  @override
  String get channelDetailsSearchNoResultsBody =>
      'Wypróbuj inne terminy wyszukiwania lub filtry.';

  @override
  String get channelDetailsMembersOnline => 'Online';

  @override
  String get channelDetailsMembersOffline => 'Offline';

  @override
  String get channelDetailsMemberYou => 'Ty';

  @override
  String get channelDetailsSearchUsersHint => 'Szukaj użytkowników';

  @override
  String get channelDetailsSearchUsersTypeToSearch =>
      'Wpisz, aby wyszukać członków';

  @override
  String get channelDetailsSearchUsersEmpty => 'Nie znaleziono użytkowników';

  @override
  String get channelDetailsSearchUsersNoAvailable =>
      'Brak dostępnych użytkowników';

  @override
  String get channelDetailsDone => 'Gotowe';

  @override
  String get channelDetailsHasFilterPrompt =>
      'Pokaż wiadomości, które zawierają:';

  @override
  String get channelDetailsRetry => 'Ponów';

  @override
  String get channelDetailsPinnedMessageTitle => 'Przypięta wiadomość';

  @override
  String get channelDetailsSearchResultTitle => 'Wynik wyszukiwania';

  @override
  String get channelDetailsJumpToMessage => 'Przejdź do wiadomości';

  @override
  String get channelDetailsUnpinMessage => 'Odepnij wiadomość';

  @override
  String get channelDetailsCopyMessageLink => 'Kopiuj link do wiadomości';

  @override
  String get channelDetailsCopyMessageId => 'Kopiuj identyfikator wiadomości';

  @override
  String get channelDetailsMessageUnpinned => 'Wiadomość odpięta';

  @override
  String get channelDetailsSearchScopeCurrentCommunity => 'Bieżąca społeczność';

  @override
  String get channelDetailsSearchScopeCurrentDm => 'Bieżąca rozmowa';

  @override
  String get channelDetailsSearchScopeAllCommunities =>
      'Wszystkie społeczności';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuild =>
      'Tylko wszystkie rozmowy prywatne';

  @override
  String get channelDetailsSearchScopeAllDms => 'Wszystkie rozmowy prywatne';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuild =>
      'Tylko otwarte rozmowy prywatne';

  @override
  String get channelDetailsSearchScopeOpenDms => 'Otwarte rozmowy prywatne';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunities =>
      'Wszystkie rozmowy prywatne + społeczności';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunities =>
      'Otwarte rozmowy prywatne + społeczności';

  @override
  String get channelDetailsSearchScopeCurrentCommunityDescription =>
      'Szukaj tylko w bieżącej społeczności';

  @override
  String get channelDetailsSearchScopeCurrentDmDescription =>
      'Szukaj tylko w bieżącej rozmowie';

  @override
  String get channelDetailsSearchScopeAllCommunitiesDescription =>
      'We wszystkich społecznościach, w których aktualnie jesteś';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuildDescription =>
      'Tylko we wszystkich Twoich dotychczasowych rozmowach prywatnych';

  @override
  String get channelDetailsSearchScopeAllDmsDescription =>
      'We wszystkich Twoich dotychczasowych rozmowach prywatnych';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuildDescription =>
      'We wszystkich otwartych wiadomościach prywatnych';

  @override
  String get channelDetailsSearchScopeOpenDmsDescription =>
      'We wszystkich otwartych wiadomościach bezpośrednich';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunitiesDescription =>
      'We wszystkich wiadomościach prywatnych, w których kiedykolwiek brałeś udział + we wszystkich społecznościach, w których obecnie jesteś';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunitiesDescription =>
      'We wszystkich otwartych wiadomościach prywatnych + wszystkich społecznościach, w których obecnie jesteś';

  @override
  String get channelDetailsSearchSortNewest => 'Najpierw najnowsze';

  @override
  String get channelDetailsSearchSortOldest => 'Od najstarszych';

  @override
  String get channelDetailsSearchSortRelevance => 'Najtrafniejsze';

  @override
  String get channelDetailsSearchSortNewestDescription =>
      'Pokaż najpierw najnowsze wiadomości';

  @override
  String get channelDetailsSearchSortOldestDescription =>
      'Pokaż najpierw najstarsze wiadomości';

  @override
  String get channelDetailsSearchSortRelevanceDescription =>
      'Pokaż najpierw najbardziej trafne wiadomości';

  @override
  String get channelDetailsSearchContentImage => 'Przesyłanie obrazu';

  @override
  String get channelDetailsSearchContentVideo => 'Przesyłanie wideo';

  @override
  String get channelDetailsSearchContentAudio => 'Przesyłanie audio';

  @override
  String get channelDetailsSearchContentFile => 'Przesyłanie pliku';

  @override
  String get channelDetailsSearchContentLink => 'Link';

  @override
  String get channelDetailsSearchContentEmbed =>
      'Podgląd linku lub osadzona treść';

  @override
  String get channelDetailsSearchContentSticker => 'Naklejka';

  @override
  String get channelDetailsSearchContentImageDescription =>
      'Tylko przesłane pliki graficzne';

  @override
  String get channelDetailsSearchContentVideoDescription =>
      'Tylko przesłane pliki wideo';

  @override
  String get channelDetailsSearchContentAudioDescription =>
      'Tylko przesłane pliki audio';

  @override
  String get channelDetailsSearchContentFileDescription =>
      'Dowolny przesłany załącznik';

  @override
  String get channelDetailsSearchContentLinkDescription =>
      'Wiadomość zawiera wpisany adres URL';

  @override
  String get channelDetailsSearchContentEmbedDescription =>
      'Pobrane podglądy linków i rozbudowane osadzone treści, bez przesłanych plików';

  @override
  String get channelDetailsSearchContentStickerDescription =>
      'Naklejka załączona do wiadomości';

  @override
  String channelDetailsSearchContentTypesCount(int count) {
    return '$count typów';
  }

  @override
  String get personalNotesTitle => 'Notatki osobiste';

  @override
  String get personalNotesSubtitle =>
      'Twoja prywatna przestrzeń na myśli i przypomnienia';

  @override
  String groupDmWelcome(String displayName) {
    return 'Witamy w $displayName. Dodaj znajomych, aby rozpocząć rozmowę.';
  }

  @override
  String get groupDmWelcomeEditGroup => 'Edytuj grupę';

  @override
  String get groupDmWelcomeAddFriends => 'Dodaj znajomych do grupy';

  @override
  String get dmGroupInvites => 'Zaproszenia';

  @override
  String get groupDmEditTitle => 'Edytuj grupę';

  @override
  String get groupDmGroupName => 'Nazwa grupy';

  @override
  String get groupDmMyGroup => 'Moja grupa';

  @override
  String get groupDmGroupNameMaxLength =>
      'Nazwa grupy nie może przekraczać 100 znaków';

  @override
  String get groupDmGroupIcon => 'Ikona grupy';

  @override
  String get groupDmUploadIcon => 'Prześlij ikonę';

  @override
  String get groupDmChangeIcon => 'Zmień ikonę';

  @override
  String get groupDmRemoveIcon => 'Usuń ikonę';

  @override
  String get groupDmUpdated => 'Grupa zaktualizowana';

  @override
  String get groupDmUpdateFailed =>
      'Nie udało się zaktualizować grupy. Spróbuj ponownie.';

  @override
  String get groupDmAnimatedIconNotSupported =>
      'Animowane ikony nie są obsługiwane. Użyj statycznego obrazu.';

  @override
  String get groupDmAnimatedIconNotSupportedTitle =>
      'Animowane ikony nie są obsługiwane';

  @override
  String get groupDmIconFileTooLargeTitle => 'Plik ikony jest za duży';

  @override
  String groupDmIconFileTooLargeBody(String maxSize) {
    return 'Plik ikony jest za duży. Wybierz plik mniejszy niż $maxSize.';
  }

  @override
  String get groupDmUnsupportedIconFormat => 'Nieobsługiwany format ikony';

  @override
  String get groupDmUnsupportedIconFormatBody => 'Nieobsługiwany typ pliku.';

  @override
  String get groupDmInvalidImage => 'Nieprawidłowy obraz';

  @override
  String get groupDmInvalidImageBody =>
      'Ten obraz jest nieprawidłowy. Spróbuj z innym.';

  @override
  String get groupDmAddFriends => 'Dodaj';

  @override
  String get groupDmOrSendInvite => 'lub wyślij zaproszenie do znajomego:';

  @override
  String get groupDmGenerateInviteLink => 'Wygeneruj link z zaproszeniem';

  @override
  String get groupDmCreateInvite => 'Utwórz';

  @override
  String get groupDmInviteExpires24Hours =>
      'Twoje zaproszenie wygasa za 24 godziny';

  @override
  String get groupDmAddFriendFailed =>
      'Nie udało się dodać tego znajomego do grupy. Spróbuj ponownie.';

  @override
  String get groupDmGroupFull =>
      'Ta grupa jest pełna. Usuń kogoś, zanim dodasz więcej osób.';

  @override
  String get groupDmRateLimited =>
      'Działasz za szybko. Poczekaj chwilę i spróbuj ponownie.';

  @override
  String get groupDmCreateInviteFailedBody =>
      'Nie udało się wygenerować linku z zaproszeniem. Spróbuj ponownie.';

  @override
  String get guildNavbarCreateInviteFailed =>
      'Nie udało się utworzyć linku z zaproszeniem. Spróbuj ponownie.';

  @override
  String get guildNavbarCreateInviteMissingPermissions =>
      'Nie masz uprawnień do tworzenia zaproszeń na tym kanale.';

  @override
  String get guildNavbarCreateInviteMaxInvites =>
      'Ta społeczność osiągnęła limit zaproszeń.';

  @override
  String get groupDmCopyInviteFailed =>
      'Nie udało się skopiować linku z zaproszeniem';

  @override
  String get groupDmInvitesOwnerOnly =>
      'Tylko właściciel grupy może zarządzać zaproszeniami.';

  @override
  String get groupDmNoInvitesCreated => 'Nie utworzono zaproszeń';

  @override
  String get groupDmLoadingInvites => 'Wczytywanie zaproszeń...';

  @override
  String get groupDmInvitesLoadFailed =>
      'Nie udało się wczytać zaproszeń. Spróbuj ponownie.';

  @override
  String get groupDmInvitesRevokeConfirm =>
      'Odwołać to zaproszenie? Tej operacji nie można cofnąć.';

  @override
  String get groupDmInviteRevoked => 'Zaproszenie wycofane';

  @override
  String get groupDmRemoveFromGroup => 'Usuń z grupy';

  @override
  String groupDmRemoveFromGroupConfirm(String userName) {
    return 'Usunąć użytkownika $userName z grupy?';
  }

  @override
  String get groupDmRemoveFromGroupAction => 'Usuń';

  @override
  String get groupDmRemovedFromGroup => 'Usunięto z grupy';

  @override
  String groupDmRemoveFromGroupFailed(String userName) {
    return '$userName nadal jest w grupie. Spróbuj ponownie za chwilę.';
  }

  @override
  String groupDmInviteCreatedByExpires(String name, String time) {
    return 'Utworzone przez $name. Wygaśnie za $time.';
  }

  @override
  String channelWelcomeDescription(String channelName) {
    return 'To jest początek $channelName.';
  }

  @override
  String get personalNotesComposerHint => 'Napisz do siebie';

  @override
  String channelComposerHint(String channelName) {
    return 'Wyślij wiadomość na #$channelName';
  }

  @override
  String dmComposerHint(String recipientName) {
    return 'Wyślij wiadomość do @$recipientName';
  }

  @override
  String groupDmNamedComposerHint(String groupName) {
    return 'Wyślij wiadomość do $groupName';
  }

  @override
  String get groupDmComposerHint => 'Grupa wiadomości';

  @override
  String get composerHint => 'Wiadomość';

  @override
  String get composerOpenExpressionPicker => 'Otwórz wybieranie emotikon';

  @override
  String get composerShowKeyboard => 'Pokaż klawiaturę';

  @override
  String get composerCloseAttachmentPanel => 'Zamknij wybieranie załączników';

  @override
  String get composerSendMessage => 'Wyślij wiadomość';

  @override
  String get chatAttachmentPanelPhotos => 'Zdjęcia';

  @override
  String get chatAttachmentPanelFiles => 'Pliki';

  @override
  String get chatAttachmentLibraryPermissionTitle =>
      'Potrzebny dostęp do biblioteki zdjęć';

  @override
  String get chatAttachmentLibraryPermissionBody =>
      'Zezwól na dostęp do biblioteki zdjęć, aby przeglądać i dołączać ostatnie zdjęcia i filmy.';

  @override
  String get chatAttachmentLibraryPermissionSettings => 'Otwórz ustawienia';

  @override
  String get chatAttachmentLibraryLimitedBody =>
      'Wyświetlane są tu tylko zdjęcia i filmy, które wybrano do udostępnienia.';

  @override
  String get chatAttachmentLibraryLimitedManage => 'Zarządzaj';

  @override
  String messageAccessibilityLabel(String author, String summary) {
    return '$author, $summary';
  }

  @override
  String get messageAccessibilitySendingSuffix => ', wysyłanie';

  @override
  String get messageAccessibilityFailedSuffix => ', nie udało się wysłać';

  @override
  String get messageAccessibilityAttachmentSummary => 'załącznik';

  @override
  String messageAccessibilityAttachmentsSummary(int count) {
    return '$count załączniki';
  }

  @override
  String get messageAccessibilityImageSummary => 'obrazek';

  @override
  String get messageAccessibilityVideoSummary => 'film';

  @override
  String get messageAccessibilityAudioSummary => 'plik audio';

  @override
  String messageAccessibilityStickerSummary(String name) {
    return 'naklejka $name';
  }

  @override
  String messageAccessibilityFileSummary(String filename) {
    return 'plik $filename';
  }

  @override
  String get messageAccessibilitySpoilerAttachmentSummary =>
      'załącznik ze spoilerem';

  @override
  String get messageAccessibilityEmbedSummary => 'osadzony element';

  @override
  String get messageAccessibilityEmptySummary => 'wiadomość';

  @override
  String get personalNotesPrivateSpace => 'Twoja prywatna przestrzeń';

  @override
  String get purgePersonalNotes => 'Wyczyść notatki osobiste';

  @override
  String get purgePersonalNotesConfirmDescription =>
      'Spowoduje to trwałe usunięcie każdej wiadomości i załącznika w Twoich notatkach osobistych. Nie można tego cofnąć.';

  @override
  String get purgePersonalNotesConfirmButton => 'Wyczyść';

  @override
  String purgePersonalNotesSuccess(int count) {
    return 'Usunięto $count wiadomości z notatek osobistych';
  }

  @override
  String get purgePersonalNotesAlreadyEmpty =>
      'Notatki osobiste były już puste';

  @override
  String get purgePersonalNotesFailed =>
      'Nie udało się wyczyścić notatek osobistych';

  @override
  String get userSettingsGroupYourAccount => 'Twoje konto';

  @override
  String get userSettingsGroupBilling => 'Płatności';

  @override
  String get userSettingsGroupApplication => 'Aplikacja';

  @override
  String get userSettingsGroupDeveloper => 'Deweloper';

  @override
  String get userSettingsGroupStaffOnly => 'Tylko dla zespołu';

  @override
  String get userSettingsSearchPlaceholder => 'Szukaj ustawień…';

  @override
  String get userSettingsSearchClear => 'Wyczyść wyszukiwanie';

  @override
  String get userSettingsSearchNoResults => 'Nie znaleziono ustawień';

  @override
  String get userSettingsCopyLinkToSection => 'Kopiuj link do sekcji';

  @override
  String get userSettingsCopyLinkToPage => 'Kopiuj link do strony';

  @override
  String userSettingsJumpLinkPremiumPage(String productName) {
    return 'Strona $productName';
  }

  @override
  String get userSettingsNavProfile => 'Profil';

  @override
  String get userSettingsNavSecurityLogin => 'Bezpieczeństwo i logowanie';

  @override
  String get userSettingsNavFluxerPlutonium => 'OpenPak Plutonium';

  @override
  String get userSettingsNavGiftsAndCodes => 'Prezenty';

  @override
  String get giftSettingsClaimAccountTitle =>
      'Dokończ rejestrację swojego konta';

  @override
  String get giftSettingsClaimAccountDescription =>
      'Odbierz swoje konto, aby zrealizować lub zarządzać kodami podarunkowymi Plutonium.';

  @override
  String get giftSettingsRedeemTitle => 'Odbierz prezent';

  @override
  String get giftSettingsRedeemDescription =>
      'Wpisz kod podarunkowy, aby odebrać Plutonium dla swojego konta.';

  @override
  String get giftSettingsRedeemPlaceholder => 'Wpisz kod podarunkowy…';

  @override
  String get giftSettingsRedeemButton => 'Odbierz';

  @override
  String get giftSettingsRedeemSuccess =>
      'Pomyślnie zrealizowano prezent. Miłego korzystania z Plutonium.';

  @override
  String get giftSettingsPurchasedTitle => 'Kupione prezenty';

  @override
  String get giftSettingsPurchasedDescription =>
      'Zarządzaj zakupionymi kodami prezentowymi Plutonium. Udostępnij link do prezentu komuś bliskiemu lub zrealizuj go dla siebie!';

  @override
  String get giftSettingsEmptyTitle => 'Brak prezentów';

  @override
  String get giftSettingsEmptyDescription =>
      'Kup prezent Plutonium z zakładki Plutonium, aby udostępnić go znajomym.';

  @override
  String get giftSettingsGoToPlutonium => 'Przejdź do Plutonium';

  @override
  String get giftSettingsLoadFailedTitle =>
      'Nie udało się załadować ekwipunku prezentów';

  @override
  String get giftSettingsLoadFailedDescription => 'Spróbuj ponownie później.';

  @override
  String get giftSettingsTryAgain => 'Spróbuj ponownie';

  @override
  String get giftSettingsGiftUrl => 'Adres URL prezentu';

  @override
  String get giftSettingsCopy => 'Kopiuj';

  @override
  String get giftSettingsCopied => 'Skopiowano';

  @override
  String giftSettingsPurchasedDate(String date) {
    return 'Zakupiono $date';
  }

  @override
  String giftSettingsRedeemedDate(String date) {
    return 'Zrealizowano $date';
  }

  @override
  String giftSettingsRedeemedBy(String name) {
    return 'Odebrane przez $name';
  }

  @override
  String get giftSettingsAlreadyRedeemed => 'Ten prezent został odebrany';

  @override
  String get giftSettingsRedeemForYourself => 'Odbierz dla siebie';

  @override
  String get giftSettingsShareWithFriend => 'Udostępnij znajomemu';

  @override
  String get giftLinkExpiredMessage => 'Ten link do prezentu wygasł.';

  @override
  String get giftForSomeoneElse =>
      'Ten prezent jest przeznaczony dla kogoś innego.';

  @override
  String giftCommunityMembersOnly(String communityName) {
    return 'Ten prezent mogą odebrać tylko członkowie społeczności $communityName.';
  }

  @override
  String get giftCommunityMembersOnlyUnknown =>
      'Ten prezent mogą odebrać tylko członkowie docelowej społeczności.';

  @override
  String giftNonPremiumOnlyMessage(String productName) {
    return 'Ten prezent jest przeznaczony dla osób, które nie mają jeszcze $productName.';
  }

  @override
  String giftForUser(String name) {
    return 'Dla: $name';
  }

  @override
  String giftForCommunityMembers(String communityName) {
    return 'Dla członków $communityName';
  }

  @override
  String get giftForAnyone => 'Każdy z linkiem';

  @override
  String giftOnlyWithoutPremium(String productName) {
    return 'Tylko osoby bez $productName';
  }

  @override
  String get giftBusy =>
      'Ktoś właśnie odbiera ten prezent. Spróbuj ponownie za chwilę.';

  @override
  String get giftUpdateFailedTitle => 'Nie udało się zaktualizować prezentu';

  @override
  String get giftUpdateFailedMessage => 'Spróbuj ponownie za chwilę.';

  @override
  String get giftManage => 'Zarządzaj prezentem';

  @override
  String giftLinkExpiresInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Link wygaśnie za $count minuty',
      many: 'Link wygaśnie za $count minut',
      few: 'Link wygaśnie za $count minuty',
      one: 'Link wygaśnie za 1 minutę',
    );
    return '$_temp0';
  }

  @override
  String giftLinkExpiresInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Link wygaśnie za $count godziny',
      many: 'Link wygaśnie za $count godzin',
      few: 'Link wygaśnie za $count godziny',
      one: 'Link wygaśnie za 1 godzinę',
    );
    return '$_temp0';
  }

  @override
  String giftLinkExpiresInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Link wygaśnie za $count dni',
      one: 'Link wygaśnie za 1 dzień',
    );
    return '$_temp0';
  }

  @override
  String get giftLinkExpiredShort => 'Link wygasł';

  @override
  String get giftNewLinkMade =>
      'Utworzono nowy link. Poprzedni przestał działać.';

  @override
  String giftLengthDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dni',
      one: '1 dzień',
    );
    return '$_temp0';
  }

  @override
  String giftLengthWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tygodnia',
      many: '$count tygodni',
      few: '$count tygodnie',
      one: '1 tydzień',
    );
    return '$_temp0';
  }

  @override
  String giftLengthMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count miesiąca',
      many: '$count miesięcy',
      few: '$count miesiące',
      one: '1 miesiąc',
    );
    return '$_temp0';
  }

  @override
  String giftLengthYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count roku',
      many: '$count lat',
      few: '$count lata',
      one: '1 rok',
    );
    return '$_temp0';
  }

  @override
  String get giftInventoryReadyTitle => 'Gotowe do wysłania';

  @override
  String get giftInventoryReadyDescription =>
      'Nikt nie może ich odebrać, dopóki ich nie wyślesz.';

  @override
  String giftInventoryReadyCount(int count) {
    return '$count gotowych';
  }

  @override
  String giftInventoryReadyMenuTitle(String length, int count) {
    return '$length, gotowych: $count';
  }

  @override
  String giftInventorySentMenuTitleForUser(String length, String name) {
    return '$length dla $name';
  }

  @override
  String giftInventorySentMenuTitleForCommunity(
    String length,
    String communityName,
  ) {
    return '$length dla członków $communityName';
  }

  @override
  String giftInventorySentMenuTitleForAnyone(String length) {
    return '$length, każdy z linkiem';
  }

  @override
  String get giftInventorySendOne => 'Wyślij jeden';

  @override
  String get giftInventorySendSeveral => 'Wyślij kilka';

  @override
  String get giftInventoryCopyLinks => 'Kopiuj linki';

  @override
  String get giftInventoryDownloadLinks => 'Pobierz linki';

  @override
  String get giftInventoryLinksSaved => 'Zapisano linki do prezentów';

  @override
  String get giftInventoryMoreActions => 'Więcej akcji';

  @override
  String get giftInventoryRedeemOneForYourself => 'Zrealizuj jeden dla siebie';

  @override
  String get giftInventoryRedeemConfirmTitle =>
      'Zrealizować ten prezent dla siebie?';

  @override
  String giftInventoryRedeemConfirmBody(String duration) {
    return 'Dodaje $duration do Twojego konta i nie będziesz już móc wysłać go nikomu innemu.';
  }

  @override
  String get giftInventorySentTitle => 'Wysłane';

  @override
  String get giftInventoryClaimedTitle => 'Odebrane';

  @override
  String get giftInventoryClaimedDescription =>
      'Prezenty odebrane w ciągu ostatnich 7 dni.';

  @override
  String giftInventoryClaimedBy(String name, String date) {
    return 'Odebrane przez $name dnia $date';
  }

  @override
  String giftInventoryClaimedOn(String date) {
    return 'Odebrane dnia $date';
  }

  @override
  String get giftInventoryCopyLink => 'Kopiuj link';

  @override
  String get giftInventoryEdit => 'Edytuj';

  @override
  String get giftInventoryNewLink => 'Nowy link';

  @override
  String get giftInventoryStopLink => 'Dezaktywuj link';

  @override
  String get giftInventoryLinkStopped =>
      'Link dezaktywowany. Prezent znów jest gotowy do wysłania.';

  @override
  String get giftInventoryCantBeClaimed =>
      'Obecnie nie można odebrać. Edytuj prezent, aby wybrać inną osobę.';

  @override
  String get giftInventoryLinkCopied => 'Skopiowano link do prezentu';

  @override
  String get giftSendTitle => 'Wyślij prezent';

  @override
  String giftSendDurationTitle(String duration) {
    return 'Wyślij: $duration';
  }

  @override
  String get giftEditTitle => 'Edytuj prezent';

  @override
  String get giftSendGiftField => 'Prezent';

  @override
  String giftSendReadyOption(String duration, int count) {
    return '$duration, gotowych: $count';
  }

  @override
  String get giftSendWhoCanClaim => 'Kto może odebrać';

  @override
  String get giftSendSpecificPerson => 'Wybrana osoba';

  @override
  String get giftSendCommunityMembers => 'Członkowie społeczności';

  @override
  String get giftSendPersonField => 'Osoba';

  @override
  String get giftSendChoosePerson => 'Wybierz osobę';

  @override
  String get giftSendSearchPeople => 'Szukaj osób';

  @override
  String get giftSendNoPeople => 'Nie znaleziono żadnych osób';

  @override
  String get giftSendCommunityField => 'Społeczność';

  @override
  String get giftSendChooseCommunity => 'Wybierz społeczność';

  @override
  String get giftSendAnyoneNote =>
      'Każdy, kto zobaczy link, może go odebrać — nawet za pomocą skryptu.';

  @override
  String get giftSendLinkExpires => 'Link wygasa po';

  @override
  String get giftSendKeepCurrent => 'Zachowaj obecny';

  @override
  String get giftSendNever => 'Nigdy';

  @override
  String get giftSendOneHour => '1 godzina';

  @override
  String get giftSendOneDay => '1 dzień';

  @override
  String get giftSendSevenDays => '7 dni';

  @override
  String get giftSendThirtyDays => '30 dni';

  @override
  String giftSendPostInChannel(String channelName) {
    return 'Opublikuj na #$channelName';
  }

  @override
  String get giftSendSend => 'Wyślij';

  @override
  String get giftSendAsDm => 'Wyślij w wiadomości prywatnej';

  @override
  String get giftSendAnother => 'Wyślij kolejny';

  @override
  String get giftSendBuyMore => 'Kup więcej';

  @override
  String get giftSendBuyGift => 'Kup prezent';

  @override
  String get giftSendNoGiftsReady => 'Nie masz prezentów gotowych do wysłania.';

  @override
  String get giftSendSentTitle => 'Prezent wysłany';

  @override
  String get giftSendLinkCopiedTitle => 'Skopiowano link do prezentu';

  @override
  String get giftSendLinkReadyTitle => 'Link do prezentu jest gotowy';

  @override
  String get giftSendNotDelivered =>
      'Link do prezentu jest gotowy, ale nie udało się go wysłać. Skopiuj go i wyślij samodzielnie.';

  @override
  String get giftSendCopy => 'Kopiuj';

  @override
  String get giftSendUpdated => 'Zaktualizowano prezent';

  @override
  String get giftSendSave => 'Zapisz';

  @override
  String get giftSendCancel => 'Anuluj';

  @override
  String get giftSendDone => 'Gotowe';

  @override
  String get giftSendHowMany => 'Ile';

  @override
  String giftSendMakeLinks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Utwórz $count linków',
      many: 'Utwórz $count linków',
      few: 'Utwórz $count linki',
      one: 'Utwórz 1 link',
    );
    return '$_temp0';
  }

  @override
  String giftSendLinksReadyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count linków gotowych',
      many: '$count linków gotowych',
      few: '$count linki gotowe',
      one: '1 link gotowy',
    );
    return '$_temp0';
  }

  @override
  String giftSendFewerReady(int requested) {
    String _temp0 = intl.Intl.pluralLogic(
      requested,
      locale: localeName,
      other: 'Wybrano $requested prezentów, ale dostępnych było mniej.',
      many: 'Wybrano $requested prezentów, ale dostępnych było mniej.',
      few: 'Wybrano $requested prezenty, ale dostępnych było mniej.',
      one: 'Wybrano 1 prezent, ale dostępnych było mniej.',
    );
    return '$_temp0';
  }

  @override
  String get giftSendDownload => 'Pobierz';

  @override
  String get giftSendPostFailedTitle => 'Nie udało się opublikować prezentu';

  @override
  String get giftSendPostFailedMessage => 'Spróbuj ponownie za chwilę.';

  @override
  String get giftQuantityLabel => 'Ile';

  @override
  String get giftQuantityDecrease => 'Jeden prezent mniej';

  @override
  String get giftQuantityIncrease => 'Jeden prezent więcej';

  @override
  String giftPurchaseTitle(String productName) {
    return 'Podaruj $productName';
  }

  @override
  String get giftPurchaseLength => 'Czas trwania prezentu';

  @override
  String get giftPurchaseOneYear => '1 rok';

  @override
  String get giftPurchaseSixMonths => '6 miesięcy';

  @override
  String get giftPurchaseOneMonth => '1 miesiąc';

  @override
  String giftPurchaseSavePercent(int percent) {
    return 'Oszczędź $percent%';
  }

  @override
  String giftPurchaseBuyGifts(int count, String total) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kup $count prezentów za $total',
      many: 'Kup $count prezentów za $total',
      few: 'Kup $count prezenty za $total',
      one: 'Kup 1 prezent za $total',
    );
    return '$_temp0';
  }

  @override
  String get giftPurchaseUnavailable => 'Prezenty są obecnie niedostępne.';

  @override
  String giftChatSendToPerson(int count, String length, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wysłać $count prezentów do $name?',
      many: 'Wysłać $count prezentów do $name?',
      few: 'Wysłać $count prezenty do $name?',
      one: 'Wysłać prezent ($length) do $name?',
    );
    return '$_temp0';
  }

  @override
  String giftChatSendHere(int count, String length) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wysłać $count prezentów tutaj?',
      many: 'Wysłać $count prezentów tutaj?',
      few: 'Wysłać $count prezenty tutaj?',
      one: 'Wysłać prezent ($length) tutaj?',
    );
    return '$_temp0';
  }

  @override
  String get giftChatSend => 'Wyślij';

  @override
  String get giftChatNotNow => 'Nie teraz';

  @override
  String get giftCsvLength => 'Czas trwania';

  @override
  String get giftCsvLink => 'Link';

  @override
  String get giftCsvRules => 'Kto może odebrać';

  @override
  String get giftCsvExpires => 'Link wygasa';

  @override
  String get giftCsvStatus => 'Status';

  @override
  String get giftCsvNotClaimed => 'Jeszcze nieodebrany';

  @override
  String get giftCsvClaimed => 'Odebrany';

  @override
  String get giftCsvReady => 'Gotowy do wysłania';

  @override
  String get giftCsvNever => 'Nigdy';

  @override
  String get premiumMonthly => 'Miesięcznie';

  @override
  String get premiumYearly => 'Rocznie';

  @override
  String get premiumBuyGift => 'Kup prezent';

  @override
  String get premiumScrollPrompt =>
      'Przewiń w dół, aby zobaczyć wszystkie korzyści związane z Plutonium';

  @override
  String get premiumFreeVsPlutonium => 'Darmowa vs Plutonium';

  @override
  String get premiumFreeColumn => 'Bezpłatnie';

  @override
  String get premiumGiftBannerOne => 'Czeka na Ciebie nowy kod podarunkowy!';

  @override
  String premiumGiftBannerMany(int count) {
    return 'Masz $count nowych kodów podarunkowych czekających na Ciebie!';
  }

  @override
  String get premiumViewGifts => 'Wyświetl prezenty';

  @override
  String get premiumReadyToUpgrade => 'Chcesz ulepszyć?';

  @override
  String get premiumReadyToBuyGift => 'Chcesz kupić prezent?';

  @override
  String get premiumManageSubscription => 'Zarządzaj subskrypcją';

  @override
  String get premiumRedeemGiftCode => 'Wykorzystaj kod podarunkowy';

  @override
  String get premiumGiftBadge => 'Prezent';

  @override
  String get premiumCancelSubscriptionTitle => 'Anulować subskrypcję?';

  @override
  String get premiumCancelSubscriptionBody =>
      'Zachowasz korzyści do następnej daty odnowienia. Potem masz 3-dniowy okres karencji na ponowne wykupienie subskrypcji i zachowanie historii subskrypcji.';

  @override
  String get premiumCancelSubscriptionConfirm => 'Anuluj subskrypcję';

  @override
  String get premiumPurchaseHistoryTitle => 'Historia zakupów';

  @override
  String get premiumPurchaseHistoryDescription =>
      'Twoje ostatnie faktury. Aby zmienić metodę płatności dla swojej subskrypcji, dodaj lub wybierz jedną w portalu rozliczeniowym i ustaw ją jako domyślną.';

  @override
  String get premiumManagePaymentMethods => 'Zarządzaj metodami płatności';

  @override
  String get premiumSelfServeRefundButton => 'Zwróć najnowszy zakup';

  @override
  String premiumDisclaimerAgreement(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Kupując, akceptujesz <terms>Warunki korzystania z usługi</terms> i <privacy>Politykę prywatności</privacy>.',
      'terms':
          'Kupując, akceptujesz <terms>Warunki korzystania z usługi</terms>.',
      'other': 'Kupując, akceptujesz <privacy>Politykę prywatności</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String premiumDisclaimerAgreementPast(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Dokonując zakupu, zaakceptowano <terms>Warunki korzystania z usługi</terms> i <privacy>Politykę prywatności</privacy>.',
      'terms':
          'Dokonując zakupu, zaakceptowano <terms>Warunki korzystania z usługi</terms>.',
      'other':
          'Dokonując zakupu, zaakceptowano <privacy>Politykę prywatności</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String instanceLegalLinksList(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          '<terms>Warunki korzystania z usługi</terms> i <privacy>Polityka prywatności</privacy>',
      'terms': '<terms>Warunki korzystania z usługi</terms>',
      'other': '<privacy>Polityka prywatności</privacy>',
    });
    return '$_temp0';
  }

  @override
  String premiumActiveUntil(String date) {
    return 'Aktywne do $date';
  }

  @override
  String get premiumSubscriptionCanceling => 'Anulowanie';

  @override
  String premiumCancelsOn(String date) {
    return 'Anulowanie nastąpi $date. Korzyści pozostaną aktywne do tego czasu.';
  }

  @override
  String get premiumReactivateSubscription => 'Reaktywuj';

  @override
  String premiumGiftedUntil(String date) {
    return 'Prezent do $date. Nie odnawia się automatycznie.';
  }

  @override
  String get premiumGiftGraceEnded =>
      'Czas podarunku się zakończył. Zasubskrybuj, aby zachować Plutonium.';

  @override
  String get premiumGiftTimeAddedAfterSubscription =>
      'Zostaniesz obciążony teraz. Twój pozostały czas prezentu zostanie dodany po okresie płatnym, więc nic się nie zmarnuje.';

  @override
  String get premiumComparisonFeatureColumn => 'Funkcja';

  @override
  String get premiumDisclaimerRefund =>
      'Zwrot środków możliwy w ciągu 3 dni od płatności, raz na 30 dni. Zwrot środków za subskrypcję powoduje jej anulowanie. Kupujący z UE/EOG zrzekają się 14-dniowego prawa do odstąpienia od umowy przy kasie, aby uzyskać natychmiastowy dostęp do treści. Użyj przycisku zwrotu środków w aplikacji zamiast obciążenia zwrotnego. Obciążenia zwrotne mogą trwale ograniczyć dostęp do konta. Stripe bezpiecznie obsługuje płatności. Nigdy nie widzimy pełnego numeru Twojej karty.';

  @override
  String get premiumTermsOfService => 'Warunki korzystania z usługi';

  @override
  String get premiumPrivacyPolicy => 'Polityka prywatności';

  @override
  String get premiumCheckoutStartFailedTitle =>
      'Nie udało się rozpocząć płatności';

  @override
  String get premiumCheckoutStartFailedBody =>
      'Coś poszło nie tak podczas rozpoczynania płatności. Spróbuj ponownie za chwilę.';

  @override
  String get premiumPlanUnavailable =>
      'Ten plan jest niedostępny. Skontaktuj się z pomocą techniczną.';

  @override
  String get premiumPlanUnavailableSelfHosted =>
      'Ten plan jest niedostępny. Skontaktuj się z administratorami tej instancji.';

  @override
  String premiumDistributionPriceNote(String percent) {
    return 'Ceny w tej wersji aplikacji są nieco wyższe, ponieważ $percent każdej płatności pokrywa koszty jej dystrybucji.';
  }

  @override
  String get premiumCompletePaymentTitle => 'Dokończ płatność';

  @override
  String get premiumCompletePaymentBody =>
      'Teraz nastąpi przekierowanie do Stripe w celu dokończenia płatności. Po zakończeniu wróć do OpenPak.';

  @override
  String get premiumChoosePaymentMethodTitle => 'Wybierz metodę płatności';

  @override
  String get premiumPixPaymentPromptDescription =>
      'Zapłać przez Pix automatyczny, aby autoryzować cykliczne obciążenia bezpośrednio z Twojego brazylijskiego banku. Możesz też wybrać płatność kartą, aby wprowadzić dane karty kredytowej na następnym ekranie Stripe.';

  @override
  String get premiumUsePix => 'Użyj Pix';

  @override
  String get premiumUpiPaymentPromptDescription =>
      'Zapłać za pomocą UPI, aby skonfigurować zgodny z RBI e-mandat ze swojego indyjskiego banku. Możesz też wybrać opcję użyj karty, aby wprowadzić dane karty kredytowej na następnym ekranie Stripe.';

  @override
  String get premiumUseUpi => 'Użyj UPI';

  @override
  String get premiumUseCard => 'Użyj karty';

  @override
  String get premiumCustomerPortalOpenFailedTitle =>
      'Nie udało się otworzyć portalu płatności';

  @override
  String get premiumCustomerPortalOpenFailedBody =>
      'Coś poszło nie tak podczas otwierania portalu płatności. Spróbuj ponownie za chwilę.';

  @override
  String get premiumAlreadyVisionaryTitle => 'Masz już Visionary';

  @override
  String get premiumAlreadyVisionaryBody =>
      'Visionary zapewnia już stały dostęp, więc subskrypcja cykliczna nie jest potrzebna. Nadal możesz kupować prezenty dla innych.';

  @override
  String get premiumExistingSubscriptionTitle => 'Subskrypcja już istnieje';

  @override
  String get premiumExistingSubscriptionBody =>
      'Znaleźliśmy istniejącą subskrypcję OpenPak Plutonium dla tego konta. Zarządzaj nią w bezpiecznym portalu płatności, aby zaktualizować dane płatności lub sprawdzić status odnowienia. Jeśli właśnie zapłaciłeś, odczekaj minutę i otwórz tę stronę ponownie.';

  @override
  String get premiumPurchasesDisabledTitle => 'Zakupy niedostępne';

  @override
  String premiumPurchasesDisabledBody(String supportEmail) {
    return 'Zakupy są wyłączone dla tego konta. Skontaktuj się z $supportEmail, jeśli uważasz, że to błąd.';
  }

  @override
  String get premiumPurchasesDisabledBodySelfHosted =>
      'Zakupy są wyłączone dla tego konta. Skontaktuj się z administratorami tej instancji, jeśli uważasz, że to błąd.';

  @override
  String get premiumClaimAccountToPurchase =>
      'Odbierz swoje konto, aby kupić OpenPak Plutonium.';

  @override
  String get premiumVerifyEmailToPurchase =>
      'Musisz zweryfikować swój adres e-mail, zanim będziesz mógł kupić OpenPak Plutonium.';

  @override
  String get premiumPerkCommunities => 'Społeczności';

  @override
  String get premiumPerkMessageCharacterLimit => 'Limit znaków w wiadomości';

  @override
  String get premiumPerkBookmarkedMessages => 'Wiadomości w zakładkach';

  @override
  String get premiumPerkFileUploadSize => 'Rozmiar przesyłanego pliku';

  @override
  String get premiumPerkUseAnimatedEmojis => 'Używaj animowanych emoji';

  @override
  String get premiumPerkVideoQuality => 'Jakość wideo';

  @override
  String get premiumPerkAnimatedAvatarsBanners =>
      'Animowane awatary i banery profilowe';

  @override
  String get premiumPerkEarlyAccess => 'Wczesny dostęp do nowych funkcji';

  @override
  String get premiumPerkVideoQualityRestricted => '720p/30fps';

  @override
  String get premiumPerkVideoQualityStock => 'Do 4K/60 kl./s';

  @override
  String storePlutoniumPriceLine(String monthly, String yearly) {
    return '$monthly lub $yearly';
  }

  @override
  String get storePlutoniumPriceOr => 'lub';

  @override
  String get storePlutoniumManageHeading => 'Twoja subskrypcja';

  @override
  String get storePlutoniumCompareProfile =>
      'Osobny profil dla każdej społeczności';

  @override
  String get storePlutoniumCompareBadge =>
      'Odznaka subskrybenta na Twoim profilu';

  @override
  String get storePlutoniumCompareBackgrounds => 'Zapisane tła rozmów wideo';

  @override
  String get storePlutoniumCompareCommunities =>
      'Społeczności, do których możesz dołączyć';

  @override
  String get storePlutoniumCompareCharacters => 'Znaki w jednej wiadomości';

  @override
  String get storePlutoniumCompareBookmarks =>
      'Wiadomości, które możesz dodać do zakładek';

  @override
  String get storePlutoniumCompareUpload =>
      'Największy plik, jaki możesz przesłać';

  @override
  String get storePlutoniumCompareSavedMedia =>
      'Elementy multimedialne, które możesz zapisać na później';

  @override
  String get storePlutoniumCompareAnimatedEmoji =>
      'Używaj animowanych emoji w wiadomościach';

  @override
  String get storePlutoniumCompareCustomEmoji =>
      'Używaj niestandardowych emoji i naklejek w każdej społeczności';

  @override
  String get storePlutoniumCompareAvatar => 'Animowany awatar i baner profilu';

  @override
  String get storePlutoniumCompareThemes =>
      'Niestandardowe motywy dla aplikacji';

  @override
  String get premiumPageTagFootnoteTags =>
      'Możesz wybrać tylko tag, którego nikt z taką samą nazwą użytkownika jeszcze nie używa. Wielkość liter nie ma znaczenia, więc Mina#4821 i mina#4821 liczą się jako ta sama nazwa.';

  @override
  String premiumPageTagFootnoteVisionary(String productName) {
    return 'Tag #0000 jest zarezerwowany dla członków $productName Visionary.';
  }

  @override
  String get storePlutoniumLearnVisionary => 'Dowiedz się więcej o Visionary.';

  @override
  String premiumPageSummaryLead(String productName) {
    return 'Subskrypcja wspiera $productName i odblokowuje';
  }

  @override
  String premiumPageSummaryFiles(String size) {
    return 'Przesyłanie plików do $size';
  }

  @override
  String premiumPageSummaryMessages(int count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wysyłaj wiadomości do $countText znaków',
      one: 'Wysyłaj wiadomości do $countText znaku',
    );
    return '$_temp0';
  }

  @override
  String get storePlutoniumHighlightEmoji =>
      'Niestandardowe emoji i naklejki na każdym czacie';

  @override
  String get storePlutoniumHighlightProfile =>
      'Animowany profil, odznaka i wybrany 4-cyfrowy numer';

  @override
  String get storePlutoniumHighlightCommunityProfile =>
      'Osobny profil dla każdej społeczności';

  @override
  String get storePlutoniumHighlightsMore => 'I więcej';

  @override
  String get storePlutoniumRenewsThroughPlay =>
      'Odnawia się automatycznie przez Google Play, dopóki nie anulujesz.';

  @override
  String get storePlutoniumRenewsThroughAppStore =>
      'Automatycznie odnawia się przez App Store, dopóki nie anulujesz.';

  @override
  String get storePlutoniumAppleEula =>
      'Standardowe warunki użytkowania Apple (EULA)';

  @override
  String get storePlutoniumRestorePurchases => 'Przywróć zakupy';

  @override
  String get storePlutoniumRestoreDone =>
      'Twoja subskrypcja Plutonium została przywrócona.';

  @override
  String get storePlutoniumRestoreNothing =>
      'Dla tego Apple Account nie ma subskrypcji Plutonium do przywrócenia.';

  @override
  String get storePlutoniumRestoreFailed =>
      'Nie udało się przywrócić zakupów. Spróbuj ponownie za chwilę.';

  @override
  String get storePlutoniumAlreadySubscribed =>
      'Masz już subskrypcję OpenPak Plutonium.';

  @override
  String get storePlutoniumOwnedByOtherAccount =>
      'Apple Account na tym urządzeniu już opłaca Plutonium na innym koncie OpenPak.';

  @override
  String get storePlutoniumClaimFailedTitle => 'Nie dodano Plutonium';

  @override
  String get storePlutoniumClaimFailedBody =>
      'App Store potwierdził Twój zakup, ale nie udało się dodać Plutonium do tego konta. Stuknij „Przywróć zakupy”, aby spróbować ponownie, lub skontaktuj się z pomocą techniczną, jeśli nadal nie działa.';

  @override
  String get storePlutoniumWaiting =>
      'Zakup otrzymany. Plutonium pojawi się tutaj po aktywacji.';

  @override
  String get storePlutoniumApprovalPending =>
      'Twój zakup czeka na zatwierdzenie. Plutonium zostanie dodane do Twojego konta po zatwierdzeniu.';

  @override
  String get storePlutoniumLoadFailed =>
      'Nie udało się wczytać planów Plutonium. Sprawdź połączenie i spróbuj ponownie.';

  @override
  String get storePlutoniumRetry => 'Spróbuj ponownie';

  @override
  String premiumPageYearlyPrice(String price) {
    return '$price/rok';
  }

  @override
  String premiumPageMonthlyPrice(String price) {
    return '$price/mies.';
  }

  @override
  String premiumPagePriceSaving(int percent) {
    return 'Płatność roczna kosztuje o $percent% mniej niż miesięczna.';
  }

  @override
  String premiumPagePlanSaving(int percent) {
    return 'Oszczędź $percent%';
  }

  @override
  String get premiumPageSubscribeYearly => 'Subskrybuj rocznie';

  @override
  String get premiumPageSubscribeMonthly => 'Subskrybuj miesięcznie';

  @override
  String get premiumPageRedeemGiftCode => 'Zrealizuj kod prezentowy';

  @override
  String premiumPageGift(String premiumProductName) {
    return 'Podaruj $premiumProductName';
  }

  @override
  String premiumPageHeroLead(String premiumProductName, String productName) {
    return '$premiumProductName to główny sposób wspierania $productName. W zamian zyskujesz wyższe limity i dodatkowe funkcje na swoim koncie.';
  }

  @override
  String premiumPagePremiumInfoLink(String premiumProductName) {
    return 'Dowiedz się więcej o $premiumProductName';
  }

  @override
  String premiumPageMemberThanks(String premiumProductName) {
    return 'Jesteś członkiem $premiumProductName. Dziękujemy za wspieranie niezależnej platformy komunikacyjnej.';
  }

  @override
  String premiumPageMember(String premiumProductName) {
    return 'Jesteś członkiem $premiumProductName.';
  }

  @override
  String premiumPageGiftedThanks(String premiumProductName, String date) {
    return 'Ktoś podarował Ci $premiumProductName. Twoje korzyści pozostają aktywne do $date.';
  }

  @override
  String premiumPageLapsed(String premiumProductName) {
    return 'Twoje korzyści $premiumProductName wygasły. Subskrybuj ponownie, aby je przywrócić.';
  }

  @override
  String get premiumPageGrace =>
      'Nie udało się odnowić Twojej subskrypcji. Zaktualizuj metodę płatności, aby zachować korzyści.';

  @override
  String premiumPageGiftGrace(String premiumProductName) {
    return 'Twój czas prezentowy dobiegł końca. Zasubskrybuj, aby zachować $premiumProductName.';
  }

  @override
  String get premiumPageAboutCompany =>
      'OpenPak jest tworzony przez OpenPak Platform AB, małą niezależną firmę ze Szwecji. Nie korzystamy z finansowania venture capital i nie zamierzamy tego zmieniać. OpenPak jest utrzymywany przez osoby, które z niego korzystają i decydują się go wspierać.';

  @override
  String get premiumPageAboutFounderRole => 'Twórca OpenPak';

  @override
  String premiumPageAboutLink(String productName, String premiumProductName) {
    return 'Dlaczego $productName ma $premiumProductName';
  }

  @override
  String premiumPageAddsTitle(String premiumProductName) {
    return 'Co dodaje $premiumProductName';
  }

  @override
  String premiumPageShowcaseStream(String resolution, String fps) {
    return 'Udostępnianie ekranu w jakości do $resolution przy $fps kl./s';
  }

  @override
  String premiumPageShowcaseStreamIos(String resolution, String fps) {
    return 'Udostępnianie ekranu w jakości do $resolution przy $fps kl./s w aplikacji na komputer';
  }

  @override
  String premiumPageShowcaseUpload(String size) {
    return 'Wysyłaj pliki do $size';
  }

  @override
  String premiumPageStreamBadge(String resolution, String fps) {
    return '$resolution $fps FPS';
  }

  @override
  String premiumPageVideoQualityValue(String resolution, String fps) {
    return '$resolution przy $fps kl./s';
  }

  @override
  String get premiumPagePerkCustomTag =>
      'Wybierz 4-cyfrowy numer po swojej nazwie użytkownika';

  @override
  String get premiumPagePerkScreenShare => 'Jakość udostępniania ekranu';

  @override
  String get premiumPagePerkCamera => 'Jakość kamery';

  @override
  String get premiumPagePerkEntranceSound =>
      'Dźwięk powitalny odtwarzany po dołączeniu do kanału głosowego';

  @override
  String get premiumPageTagFootnoteMarker => 'Przypis dotyczący własnych tagów';

  @override
  String get premiumPageFreeTitle => 'Za darmo dla każdego';

  @override
  String get premiumPageFreeAccountTitle => 'Twoje konto';

  @override
  String get premiumPageFreeCommunityTitle => 'Każda społeczność';

  @override
  String premiumPageFreeCommunities(int count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dołącz do maksymalnie $countText społeczności',
      one: 'Dołącz do maksymalnie $countText społeczności',
    );
    return '$_temp0';
  }

  @override
  String premiumPageFreeMessageLength(int count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wiadomości o długości do $countText znaków',
      one: 'Wiadomości o długości do $countText znaku',
    );
    return '$_temp0';
  }

  @override
  String get premiumPageFreeCalls =>
      'Rozmowy głosowe i wideo oraz udostępnianie ekranu';

  @override
  String premiumPageFreeEmojis(int count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText niestandardowych emoji',
      many: '$countText niestandardowych emoji',
      few: '$countText niestandardowe emoji',
      one: '$countText niestandardowe emoji',
    );
    return '$_temp0';
  }

  @override
  String premiumPageFreeStickers(int count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText naklejek',
      many: '$countText naklejek',
      few: '$countText naklejki',
      one: '$countText naklejka',
    );
    return '$_temp0';
  }

  @override
  String get premiumPageFreeRoleIcons => 'Ikony ról';

  @override
  String get premiumPageFreeAnimatedIcon => 'Animowana ikona i baner';

  @override
  String premiumPageFreeRoles(int count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText ról',
      many: '$countText ról',
      few: '$countText role',
      one: '$countText rola',
    );
    return '$_temp0';
  }

  @override
  String premiumPageFreeChannels(int count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText kanałów',
      many: '$countText kanałów',
      few: '$countText kanały',
      one: '$countText kanał',
    );
    return '$_temp0';
  }

  @override
  String premiumPageFreeNoBoosts(String premiumProductName) {
    return 'Nie ma żadnych ulepszeń społeczności. $premiumProductName zmienia wyłącznie Twoje własne konto.';
  }

  @override
  String premiumPageSupportTitle(String productName) {
    return 'Inne sposoby wsparcia $productName';
  }

  @override
  String premiumPageSupportLead(String productName) {
    return 'Jeśli najbardziej zależy Ci na otwartym kodzie i self-hostingu, Operator Pass i darowizny to świetny sposób wsparcia $productName.';
  }

  @override
  String get premiumPageOperatorPassBody =>
      'Jednorazowy zakup z numerowanym certyfikatem.';

  @override
  String get premiumPageDonateTitle => 'Wesprzyj darowizną';

  @override
  String get premiumPageDonateBody =>
      'Przekaż dowolną kwotę — jednorazowo, co miesiąc lub co rok.';

  @override
  String premiumPageClosing(String productName) {
    return 'Jeśli zdecydujesz się wesprzeć $productName, dziękujemy.';
  }

  @override
  String get premiumPageClosingGift =>
      'Pozostały czas z prezentu zostanie dodany po opłaconym okresie.';

  @override
  String get storePlutoniumVisionaryStatus =>
      'Visionary już zawiera stały dostęp, więc cykliczna subskrypcja nie jest potrzebna.';

  @override
  String get userSettingsNavPrivacyDashboard => 'Panel prywatności';

  @override
  String get userSettingsNavAuthorizedApps => 'Autoryzowane aplikacje';

  @override
  String get userSettingsNavBlockedUsers => 'Zablokowani użytkownicy';

  @override
  String get userSettingsNavLinkedDevices => 'Połączone urządzenia';

  @override
  String get userSettingsNavConnections => 'Połączenia';

  @override
  String get userSettingsNavLookAndFeel => 'Wygląd';

  @override
  String get userSettingsNavAccessibility => 'Dostępność';

  @override
  String get userSettingsNavChat => 'Czat';

  @override
  String get userSettingsNavAudioAndVideo => 'Dźwięk i wideo';

  @override
  String get userSettingsNavShortcuts => 'Skróty klawiszowe';

  @override
  String get audioAndVideoAudioSectionTitle => 'Dźwięk';

  @override
  String get audioAndVideoAudioSectionDescription =>
      'Skonfiguruj mikrofon, głośniki i przetwarzanie głosu.';

  @override
  String get audioAndVideoVideoSectionTitle => 'Wideo';

  @override
  String get audioAndVideoVideoSectionDescription =>
      'Skonfiguruj jakość swojej kamery i udostępniania ekranu.';

  @override
  String get audioAndVideoInCallBehaviorSectionTitle =>
      'Zachowanie podczas rozmowy';

  @override
  String get audioAndVideoInCallBehaviorSectionDescription =>
      'Kontroluj monity potwierdzenia podczas rozmów głosowych i wideo.';

  @override
  String get audioAndVideoInputAndOutputTitle => 'Wejście i wyjście';

  @override
  String get audioAndVideoInputDeviceLabel => 'Urządzenie wejściowe';

  @override
  String get audioAndVideoOutputDeviceLabel => 'Urządzenie wyjściowe';

  @override
  String get audioAndVideoDefaultDeviceLabel => 'Domyślne';

  @override
  String get audioAndVideoUseSpeakerLabel => 'Użyj głośnika';

  @override
  String get audioAndVideoUseSpeakerDescription =>
      'Gdy wyłączone, dźwięk odtwarzany jest przez słuchawkę lub podłączone słuchawki.';

  @override
  String get audioAndVideoInputVolumeLabel => 'Głośność wejścia';

  @override
  String get audioAndVideoOutputVolumeLabel => 'Głośność wyjściowa';

  @override
  String get audioAndVideoVoiceProcessingSectionTitle => 'Przetwarzanie głosu';

  @override
  String get audioAndVideoFocusedVoiceLabel => 'Wyrazisty głos';

  @override
  String get audioAndVideoFocusedVoiceDescription =>
      'Zalecane. Oczyszcza dźwięk z mikrofonu, aby mowa była wyraźna.';

  @override
  String get audioAndVideoDirectInputLabel => 'Bezpośrednie wejście';

  @override
  String get audioAndVideoDirectInputDescription =>
      'Wysyła dźwięk bez zmian. Najlepiej, jeśli używasz zewnętrznego oprogramowania audio.';

  @override
  String get audioAndVideoCustomProfileLabel => 'Niestandardowe';

  @override
  String get audioAndVideoCustomProfileDescription =>
      'Dostosuj samodzielnie każde ustawienie: redukcję szumów, tłumienie echa i wzmocnienie.';

  @override
  String get audioAndVideoNoiseSuppressionSectionTitle => 'Tłumienie szumów';

  @override
  String get audioAndVideoNoiseSuppressionNoneLabel => 'Brak';

  @override
  String get audioAndVideoEchoCancellationLabel => 'Redukcja echa';

  @override
  String get audioAndVideoAutomaticGainControlLabel =>
      'Automatyczna regulacja wzmocnienia';

  @override
  String get audioAndVideoAutoGainControlDescription =>
      'Wyrównuje głośność mikrofonu, aby nie było Cię zbyt cicho słychać.';

  @override
  String get audioAndVideoNoiseSuppressionGateLabel => 'Bramka szumów';

  @override
  String get audioAndVideoNoiseSuppressionNoneDescription =>
      'Zachowuje wszystkie dźwięki w tle.';

  @override
  String get audioAndVideoNoiseSuppressionStandardDescription =>
      'Redukuje stałe szumy, takie jak wentylatory.';

  @override
  String get audioAndVideoNoiseSuppressionGateDescription =>
      'Wycisza mikrofon, gdy nic nie mówisz. Nie usuwa szumów podczas mówienia.';

  @override
  String get audioAndVideoNoiseSuppressionRnnoiseDescription =>
      'Zalecane. Usuwa szumy, takie jak pisanie na klawiaturze i wentylatory, podczas mówienia.';

  @override
  String audioAndVideoNoiseSuppressionFallback(
    String requested,
    String effective,
  ) {
    return 'Nie udało się uruchomić $requested. Zamiast tego używane jest $effective.';
  }

  @override
  String get audioAndVideoEchoCancellationDescription =>
      'Zapobiega przedostawaniu się dźwięku z głośników z powrotem do mikrofonu.';

  @override
  String get voiceAudioProcessingDirectInput =>
      'Przetwarzanie dźwięku (bezpośrednie wejście, surowe)';

  @override
  String get voiceAudioProcessingFocusedVoice =>
      'Przetwarzanie dźwięku (skupienie na głosie)';

  @override
  String get voiceAudioProcessingCustomEnhanced =>
      'Przetwarzanie dźwięku (własne, rozszerzone)';

  @override
  String get voiceAudioProcessingCustom => 'Przetwarzanie dźwięku (własne)';

  @override
  String get voiceAudioProcessingCustomNoSuppression =>
      'Przetwarzanie dźwięku (własne, bez tłumienia)';

  @override
  String audioAndVideoExternalProcessorWarning(String processor) {
    return 'Wygląda na to, że używasz $processor. Nałożenie przetwarzania OpenPak może powodować zniekształcenia lub falowanie dźwięku. Bezpośrednie wejście przesyła dźwięk bez zmian.';
  }

  @override
  String get audioAndVideoSwitchToDirectInput =>
      'Przełącz na bezpośrednie wejście';

  @override
  String get audioAndVideoMicTestSectionTitle => 'Test mikrofonu';

  @override
  String get audioAndVideoMicTestStartLabel => 'Rozpocznij test mikrofonu';

  @override
  String get audioAndVideoMicTestStopLabel => 'Zatrzymaj test mikrofonu';

  @override
  String get audioAndVideoCameraLabel => 'Kamera';

  @override
  String get audioAndVideoMirrorCameraLabel => 'Odbij obraz z kamery';

  @override
  String get audioAndVideoCameraQualitySectionTitle => 'Jakość obrazu z kamery';

  @override
  String get audioAndVideoCameraQuality480pLabel => '480p';

  @override
  String get audioAndVideoCameraQuality720pLabel => '720p';

  @override
  String get audioAndVideoCameraQuality1080pLabel => '1080p';

  @override
  String get audioAndVideoScreenShareQualitySectionTitle =>
      'Jakość udostępniania ekranu';

  @override
  String get audioAndVideoFrameRateSectionTitle => 'Liczba klatek na sekundę';

  @override
  String get audioAndVideoFrameRate15Label => '15 kl./s';

  @override
  String get audioAndVideoFrameRate30Label => '30 kl./s';

  @override
  String get audioAndVideoFrameRate60Label => '60 kl./s';

  @override
  String get audioAndVideoFrameRate120Label => '120 FPS';

  @override
  String get audioAndVideoQuality1440pLabel => '1440p';

  @override
  String get audioAndVideoQualitySourceLabel => 'Źródłowa';

  @override
  String get audioAndVideoStreamingModeSectionTitle => 'Tryb transmisji';

  @override
  String get audioAndVideoStreamingModeGaming => 'Gry';

  @override
  String get audioAndVideoStreamingModeScreenShare => 'Udostępnianie ekranu';

  @override
  String get audioAndVideoStreamingModeCustom => 'Własny';

  @override
  String audioAndVideoStreamingModeGamingDescription(
    int frameRate,
    String resolution,
  ) {
    return 'Płynne $frameRate FPS w jakości do $resolution';
  }

  @override
  String audioAndVideoStreamingModeScreenShareDescription(
    String resolution,
    int frameRate,
  ) {
    return 'Ostry tekst w jakości do $resolution, $frameRate FPS';
  }

  @override
  String get audioAndVideoStreamingModeCustomDescription =>
      'Ustaw własne parametry';

  @override
  String audioAndVideoScreenSharePresetOwned(String preset) {
    return 'Ustawione przez profil „$preset”. Wybór wartości tutaj przełączy na profil Własny.';
  }

  @override
  String audioAndVideoScreenShareSavedNeedsPremium(
    String savedResolution,
    int savedFrameRate,
    String premiumProductName,
    String resolution,
    int frameRate,
  ) {
    return 'Zapisane ustawienie $savedResolution przy $savedFrameRate FPS wymaga $premiumProductName, dlatego transmisje używają $resolution przy $frameRate FPS.';
  }

  @override
  String get audioAndVideoScreenShareGroupTitle => 'Udostępnianie ekranu';

  @override
  String audioAndVideoScreenShareUpsellTitle(String premiumProductName) {
    return 'Odblokuj udostępnianie ekranu w HD z $premiumProductName';
  }

  @override
  String get audioAndVideoScreenShareUpsellDescription =>
      'Udostępniaj ekran w wysokiej rozdzielczości (1080p), Quad HD (1440p) lub natywnej rozdzielczości źródłowej, do 60 FPS.';

  @override
  String get audioAndVideoScreenShareUpsellDescriptionMobile =>
      'Udostępniaj ekran w 1080p w aplikacji oraz w Quad HD (1440p) lub natywnej rozdzielczości źródłowej do 60 FPS w aplikacji na komputer.';

  @override
  String audioAndVideoGetPremium(String premiumProductName) {
    return 'Zdobądź $premiumProductName';
  }

  @override
  String get audioAndVideoAdvancedVideoSettingsLabel =>
      'Zaawansowane ustawienia wideo';

  @override
  String get audioAndVideoOpenAdvancedMediaSettings =>
      'Otwórz zaawansowane ustawienia multimediów';

  @override
  String audioAndVideoHighFrameRateRequiresPremium(String premiumProductName) {
    return 'Płynność powyżej 30 FPS wymaga $premiumProductName';
  }

  @override
  String audioAndVideoInstanceScreenShareLimit(
    String resolution,
    int frameRate,
  ) {
    return 'Ta instancja pozwala obecnie na udostępnianie ekranu do $resolution przy $frameRate FPS.';
  }

  @override
  String get audioAndVideoIosScreenShareLimit =>
      'Udostępnianie ekranu w systemie iOS jest ograniczone do 1080p.';

  @override
  String get audioAndVideoScreenShareBitrateLabel => 'Przepływność';

  @override
  String get audioAndVideoScreenShareBitrateDescription =>
      'W trybie automatycznym przepływność dostosowuje się do rozdzielczości i liczby klatek. Wyższe wartości zapewniają ostrzejszy obraz w ruchu, ale zużywają więcej pasma wysyłania.';

  @override
  String get audioAndVideoScreenShareBitrateAutomatic => 'Automatyczna';

  @override
  String audioAndVideoScreenShareBitrateMbps(String bitrate) {
    return '$bitrate Mbps';
  }

  @override
  String get audioAndVideoSkipHideOwnCameraConfirmLabel =>
      'Nie pytaj przy ukrywaniu mojej kamery';

  @override
  String get audioAndVideoSkipHideOwnScreenshareConfirmLabel =>
      'Nie pytaj przy ukrywaniu mojego udostępniania ekranu';

  @override
  String get userSettingsNavNotifications => 'Powiadomienia';

  @override
  String get notificationsGeneralSectionTitle => 'Ogólne';

  @override
  String get notificationsEnableNotificationsLabel => 'Włącz powiadomienia';

  @override
  String notificationsEnableNotificationsDescription(String productName) {
    return 'Otrzymuj powiadomienia o nowych wiadomościach. Może być konieczne włączenie powiadomień dla aplikacji $productName w ustawieniach urządzenia. Aby uzyskać kontrolę nad powiadomieniami dla poszczególnych kanałów/społeczności, otwórz ustawienia powiadomień z menu społeczności.';
  }

  @override
  String get notificationsEnableDesktopNotificationsLabel =>
      'Włącz powiadomienia na komputerze';

  @override
  String get notificationsEnableDesktopNotificationsDescription =>
      'Korzysta z centrum powiadomień systemu operacyjnego. Aby dostosować powiadomienia dla konkretnego kanału lub społeczności, kliknij prawym przyciskiem myszy ikonę społeczności i otwórz ustawienia powiadomień.';

  @override
  String get notificationsPushInactiveTimeoutLabel =>
      'Czas bezczynności przed powiadomieniami push';

  @override
  String notificationsPushInactiveTimeoutDescription(String productName) {
    return '$productName zapobiega wysyłaniu powiadomień push na urządzenia mobilne, gdy pracujesz na komputerze. Wybierz, jak długo musisz być nieaktywny na komputerze, zanim zaczniesz otrzymywać powiadomienia push.';
  }

  @override
  String notificationsPushInactiveTimeoutOneMinute(int oneMinute) {
    return '$oneMinute minuta';
  }

  @override
  String notificationsPushInactiveTimeoutMinutes(int minutes) {
    return '$minutes minuty';
  }

  @override
  String get notificationsMentionPreferenceSectionTitle =>
      'Preferencje wzmianek';

  @override
  String get notificationsReplyMentionPreferenceAriaLabel =>
      'Preferencje wzmianek w odpowiedziach';

  @override
  String get notificationsMentionNoPreferenceName => 'Bez preferencji';

  @override
  String get notificationsMentionNoPreferenceBody =>
      'Inni decydują, czy użyć @wzmianki, odpowiadając na Twoje wiadomości.';

  @override
  String get notificationsMentionPreferMentionName => 'Preferuj wzmianki';

  @override
  String get notificationsMentionPreferMentionBody =>
      'Odpowiedzi domyślnie używają @wzmianki. Inni mogą ją wyłączyć bez ostrzeżenia.';

  @override
  String get notificationsMentionPreferMentionWarnName =>
      'Preferuj @wzmiankę (z ostrzeżeniem)';

  @override
  String get notificationsMentionPreferMentionWarnBody =>
      'Odpowiedzi domyślnie używają @wzmianki. Inni widzą kłódkę na przycisku @ i muszą potwierdzić jej wyłączenie.';

  @override
  String get notificationsMentionPreferNoMentionName =>
      'Preferuj brak wzmianek';

  @override
  String get notificationsMentionPreferNoMentionBody =>
      'Odpowiedzi domyślnie nie używają @wzmianki. Inni mogą ją włączyć bez ostrzeżenia.';

  @override
  String get notificationsMentionPreferNoMentionWarnName =>
      'Preferuj brak @wzmianki (z ostrzeżeniem)';

  @override
  String get notificationsMentionPreferNoMentionWarnBody =>
      'Odpowiedzi domyślnie nie używają @wzmianki. Inni widzą kłódkę na przycisku @ i muszą potwierdzić jej włączenie.';

  @override
  String get notificationsMentionPreferenceSearchWarning => 'Ostrzeżenie';

  @override
  String get notificationsMentionPreferenceSearchLock => 'Kłódka';

  @override
  String get notificationsTtsSectionTitle =>
      'Powiadomienia odczytywane na głos';

  @override
  String get notificationsTtsEnableCommandLabel =>
      'Włącz odtwarzanie mowy /tts';

  @override
  String get notificationsTtsEnableCommandDescription =>
      'Pozwól /tts odczytać wiadomość na głos. Wyłączenie tego ustawienia sprawi, że polecenia będą wyświetlane jako zwykły tekst.';

  @override
  String get notificationsTtsAccessibilityLinkPrefix =>
      'Dostosuj szybkość odtwarzania w ';

  @override
  String get notificationsTtsAccessibilityLinkLabel => 'Dostępność';

  @override
  String get notificationsTtsAccessibilityLinkSuffix => '.';

  @override
  String get notificationsTtsAutoNarrationTitle =>
      'Automatyczne czytanie wiadomości';

  @override
  String get notificationsTtsAutoNarrationDescription =>
      'Konwertuje przychodzące treści na mowę, niezależnie od tego, czy pochodzą z /tts.';

  @override
  String get notificationsTtsModeAllChannelsName => 'Wszystkie kanały';

  @override
  String get notificationsTtsModeAllChannelsDescription =>
      'Niech każda przychodząca wiadomość będzie odczytywana na głos, niezależnie od otwartego kanału.';

  @override
  String get notificationsTtsModeCurrentChannelName => 'Tylko aktywny kanał';

  @override
  String get notificationsTtsModeCurrentChannelDescription =>
      'Odczytuje tylko wiadomości w przeglądanym kanale. Po przejściu do innego kanału odczytywanie również się na niego przełącza.';

  @override
  String get notificationsTtsModeNeverName => 'Nigdy automatycznie';

  @override
  String get notificationsTtsModeNeverDescription =>
      'Pozostań w trybie cichym, chyba że ktoś ręcznie uruchomi /tts.';

  @override
  String get notificationsTtsModeAriaLabel =>
      'Czytaj wszystkie wiadomości na głos';

  @override
  String get notificationsSoundsSectionTitle => 'Dźwięki';

  @override
  String get notificationsMasterVolumeLabel => 'Głośność główna';

  @override
  String get notificationsMasterVolumeDescription =>
      'Ustawia głośność wszystkich efektów dźwiękowych. Indywidualne ustawienia dźwięków mają pierwszeństwo.';

  @override
  String get notificationsResetToDefaultVolume => 'Przywróć domyślną głośność';

  @override
  String get notificationsDisableAllSoundsLabel =>
      'Wyłącz wszystkie dźwięki powiadomień';

  @override
  String get notificationsDisableAllSoundsDescription =>
      'Twoje dotychczasowe ustawienia dźwięków powiadomień zostaną zachowane.';

  @override
  String get notificationsSoundCooldownLabel => 'Wyciszaj kolejne wiadomości';

  @override
  String get notificationsSoundCooldownDescription =>
      'Tylko pierwsza wiadomość w rozmowie odtwarza dźwięk. Kolejne przychodzące wkrótce potem są ciche, dopóki jej nie otworzysz. Gdy aplikacja jest otwarta, wiadomości ze wzmianką o Tobie zawsze odtwarzają dźwięk.';

  @override
  String get notificationsSoundCooldownDurationLabel =>
      'Pozostaw wyciszone przez';

  @override
  String get notificationsShowMoreSoundEffects =>
      'Pokaż więcej efektów dźwiękowych';

  @override
  String get notificationsShowFewerSoundEffects =>
      'Pokaż mniej efektów dźwiękowych';

  @override
  String get notificationsPreviewSound => 'Podgląd dźwięku';

  @override
  String get notificationsPerSoundVolumeTitle =>
      'Głośność poszczególnych dźwięków';

  @override
  String get notificationsPerSoundVolumeDescription =>
      'Ustaw niestandardową głośność dla poszczególnych dźwięków. Dźwięki bez indywidualnych ustawień będą odtwarzane z głośnością główną.';

  @override
  String notificationsPerSoundVolumeOverrideDescription(int overrideCount) {
    return 'Aktywne niestandardowe ustawienia głośności dźwięków: $overrideCount.';
  }

  @override
  String notificationsFollowingMasterVolume(int effectiveValue) {
    return 'Zgodnie z ustawieniami głównymi • $effectiveValue%';
  }

  @override
  String notificationsResetSoundToMasterVolume(String label) {
    return 'Zresetuj $label do głośności głównej';
  }

  @override
  String get notificationsResetAllOverrides => 'Zresetuj wszystkie zmiany';

  @override
  String notificationsMuteSound(String label) {
    return 'Wyłącz dźwięk powiadomienia $label';
  }

  @override
  String notificationsUnmuteSound(String label) {
    return 'Włącz dźwięk: $label';
  }

  @override
  String get notificationsSoundMessage =>
      'Powiadomienia o wiadomościach społeczności';

  @override
  String get notificationsSoundDirectMessage =>
      'Powiadomienia o wiadomościach prywatnych';

  @override
  String get notificationsSoundSameChannelMessage =>
      'Powiadomienia o wiadomościach z bieżącego kanału';

  @override
  String get notificationsSoundMute => 'Wyciszenie mikrofonu';

  @override
  String get notificationsSoundUnmute => 'Włączenie mikrofonu';

  @override
  String get notificationsSoundDeaf => 'Wyłączenie dźwięku';

  @override
  String get notificationsSoundUndeaf => 'Włączenie dźwięku';

  @override
  String get notificationsSoundUserJoin => 'Użytkownik dołącza do kanału';

  @override
  String get notificationsSoundUserLeave => 'Użytkownik opuszcza kanał';

  @override
  String get notificationsSoundUserMove => 'Użytkownik przeniósł kanał';

  @override
  String get notificationsSoundViewerJoin => 'Widz dołącza do transmisji';

  @override
  String get notificationsSoundViewerLeave => 'Widz opuszcza transmisję';

  @override
  String get notificationsSoundVoiceDisconnect => 'Rozmowa głosowa rozłączona';

  @override
  String get notificationsSoundIncomingRing => 'Połączenie przychodzące';

  @override
  String get notificationsSoundCameraOn => 'Kamera włączona';

  @override
  String get notificationsSoundCameraOff => 'Kamera wyłączona';

  @override
  String get notificationsSoundScreenShareStart =>
      'Rozpoczęcie udostępniania ekranu';

  @override
  String get notificationsSoundScreenShareStop =>
      'Zatrzymanie udostępniania ekranu';

  @override
  String get notificationsAfkTimeoutSyncFailed =>
      'Nie udało się zaktualizować limitu czasu powiadomień push. Spróbuj ponownie.';

  @override
  String get notificationsMentionPreferenceSyncFailed =>
      'Nie udało się zaktualizować preferencji wzmianek. Spróbuj ponownie.';

  @override
  String get notificationsPermissionDeniedTitle => 'Powiadomienia zablokowane';

  @override
  String get notificationsEnableNotificationsPermissionDenied =>
      'Nie udało się włączyć powiadomień. Aby kontynuować, zezwól na uprawnienia do powiadomień.';

  @override
  String get notificationsPushDeliveryProviderLabel => 'Dostawca push';

  @override
  String get notificationsPushDeliveryDistributorLabel => 'Dystrybutor';

  @override
  String get notificationsPushDeliveryDistributorNone => 'Nie wybrano';

  @override
  String get notificationsPushDeliveryDistributorSheetTitle =>
      'Wybierz dystrybutora';

  @override
  String get notificationsPushDeliveryDistributorPickAccessibility =>
      'Zmień dystrybutora push';

  @override
  String get notificationsPushDeliveryGatewayLabel => 'Brama';

  @override
  String get notificationsPushDeliveryBackgroundLabel => 'Dostarczanie w tle';

  @override
  String get notificationsPushDeliveryBackgroundRestricted => 'Ograniczone';

  @override
  String get notificationsPushDeliveryBackgroundAllowAccessibility =>
      'Dostarczanie w tle jest ograniczone. Zezwól OpenPak na działanie w tle, aby powiadomienia docierały na czas';

  @override
  String get notificationsPushDeliveryRelayLabel => 'Przekaźnik OpenPak Push';

  @override
  String get notificationsPushDeliveryRelayInUse => 'W użyciu';

  @override
  String get notificationsPushDeliveryRelayOff => 'Wyłączone';

  @override
  String get notificationsPushDeliveryRelayNotUsed => 'Nieużywany';

  @override
  String get notificationsPushRelaySectionTitle =>
      'Przekaźnik powiadomień push';

  @override
  String notificationsPushRelaySectionDescription(String pushProvider) {
    return '$pushProvider dostarcza powiadomienia push tylko przez własną usługę, więc powiadomienia dla tego urządzenia przechodzą przez przekaźnik OpenPak.';
  }

  @override
  String get notificationsPushRelayConsentLabel =>
      'Używaj przekaźnika push OpenPak';

  @override
  String get notificationsPushRelayConsentDescription =>
      'Wyłączenie tej opcji usuwa rejestrację push tego urządzenia, więc przestanie ono otrzymywać powiadomienia push.';

  @override
  String get pushRelayConsentTitle => 'Przekaźnik powiadomień push';

  @override
  String pushRelayConsentDescription(String pushProvider) {
    return '$pushProvider dostarcza powiadomienia push tylko przez własną usługę, więc powiadomienia dla tego urządzenia przechodzą przez przekaźnik OpenPak.';
  }

  @override
  String get pushRelayConsentNoticePrefix => 'Zaakceptuj ';

  @override
  String get pushRelayConsentNoticeLink =>
      'informację o prywatności przekaźnika push';

  @override
  String get pushRelayConsentNoticeSuffix =>
      ', aby włączyć powiadomienia push na tym urządzeniu. Wystarczy zaakceptować raz na urządzenie.';

  @override
  String get pushRelayConsentAgree => 'Zaakceptuj i kontynuuj';

  @override
  String get pushRelayConsentDecline => 'Nie teraz';

  @override
  String pushRelayConsentDeclinedToast(String settingLabel) {
    return 'Powiadomienia push pozostają wyłączone dla tego konta na tym urządzeniu. Możesz je włączyć później opcją „$settingLabel” w ustawieniach powiadomień.';
  }

  @override
  String get pushRelayConsentDeclinedToastAction => 'Otwórz ustawienia';

  @override
  String get userSettingsNavLanguageAndTime => 'Język i czas';

  @override
  String get languageAndTimeLanguageSectionTitle => 'Język interfejsu';

  @override
  String get languageAndTimeLanguageSectionDescription =>
      'Wybierz język używany w całej aplikacji';

  @override
  String get languageAndTimeTimeFormatSectionTitle => 'Format godziny';

  @override
  String get languageAndTimeTimeFormatSectionDescription =>
      'Wybierz sposób wyświetlania godzin w aplikacji';

  @override
  String get languageAndTimeTimeFormatSelectionLabel => 'Wybór formatu godziny';

  @override
  String get languageAndTimeTimeFormatAuto => 'Automatycznie';

  @override
  String get languageAndTimeTimeFormat12Hour => '12-godzinny';

  @override
  String get languageAndTimeTimeFormat24Hour => '24-godzinny';

  @override
  String languageAndTimeTimeFormatAppLanguage(String format) {
    return 'Czas według języka aplikacji: $format';
  }

  @override
  String languageAndTimeTimeFormatSystemLocale(String format) {
    return 'Czas według ustawień systemu: $format';
  }

  @override
  String get languageAndTimeUseSystemLocaleForTimeFormat =>
      'Użyj ustawień regionalnych systemu dla formatu godziny';

  @override
  String get languageAndTimeTimeFormatSyncFailed =>
      'Nie udało się zaktualizować formatu czasu';

  @override
  String get userSettingsNavDefaultApps => 'Domyślne aplikacje';

  @override
  String get defaultAppsWebBrowserSectionTitle => 'Przeglądarka internetowa';

  @override
  String get defaultAppsWebBrowserSectionDescription =>
      'Wybierz przeglądarkę, która będzie otwierać linki po ich kliknięciu.';

  @override
  String get defaultAppsWebBrowserNativeAppNote =>
      'Jeśli aplikacja jest zainstalowana dla danej witryny, linki będą najpierw otwierane w tej aplikacji.';

  @override
  String get defaultAppsWebBrowserInApp => 'Przeglądarka w aplikacji';

  @override
  String get defaultAppsWebBrowserExternal => 'Przeglądarka zewnętrzna';

  @override
  String get userSettingsNavAppIcon => 'Ikona aplikacji';

  @override
  String get appIconSectionTitle => 'Ikona aplikacji';

  @override
  String get appIconSectionDescription =>
      'Wybierz ikonę, która pojawi się na ekranie głównym.';

  @override
  String get appIconSectionDescriptionAndroid =>
      'Wybierz ikonę wyświetlaną na ekranie głównym. Zmiana ikony powoduje ponowne uruchomienie aplikacji.';

  @override
  String get appIconAndroidChangeTitle => 'Zmienić ikonę aplikacji?';

  @override
  String get appIconAndroidChangeDescription =>
      'OpenPak uruchomi się ponownie, aby zastosować nową ikonę na ekranie głównym.';

  @override
  String get appIconAndroidChangeConfirm => 'Zmień ikonę';

  @override
  String get appIconOptionDefault => 'Domyślna';

  @override
  String get appIconOptionStarfield => 'Pole gwiazd';

  @override
  String get appIconOptionSweden => 'Szwecja';

  @override
  String get appIconOptionGreyscale => 'Odcienie szarości';

  @override
  String get appIconOptionRainbow => 'Tęcza';

  @override
  String get appIconOptionWaves => 'Fale';

  @override
  String get appIconOptionChromaticAberration => 'Aberracja chromatyczna';

  @override
  String get appIconOptionDefaultBrutalist => 'Brutalistyczna';

  @override
  String get appIconOptionGreyscaleBrutalist =>
      'Brutalistyczna w odcieniach szarości';

  @override
  String get appIconUnsupported =>
      'Zmiana ikony aplikacji nie jest dostępna na tym urządzeniu.';

  @override
  String get userSettingsNavAdvanced => 'Zaawansowane';

  @override
  String get advancedPerformanceReportingTitle => 'Raportowanie wydajności';

  @override
  String get advancedCrashReportingSectionDescription =>
      'Pomóż naprawiać błędy w tej aplikacji OpenPak, udostępniając dane o awariach i wydajności. Domyślnie ta opcja jest wyłączona.';

  @override
  String get advancedPerformanceReportingLabel =>
      'Wysyłaj raporty o awariach i wydajności';

  @override
  String get advancedCrashReportingDescription =>
      'Raporty trafiają do systemu śledzenia błędów OpenPak, nawet gdy korzystasz z innej instancji. Są powiązane z losowym identyfikatorem tej instalacji i nie zawierają identyfikatora Twojego konta, nazw instancji ani treści wiadomości.';

  @override
  String get observabilityReportingConsentTitle => 'Pomóż naprawiać awarie';

  @override
  String get observabilityReportingConsentSubtitle =>
      'OpenPak nieoczekiwanie się zamknął. Wysłanie raportu o awarii pomoże nam szybciej znaleźć i naprawić problem.';

  @override
  String get observabilityReportingConsentBody =>
      'Raporty zawierają logi awarii, błędy, dane o wydajności, czasy żądań sieciowych oraz ekrany i stuknięcia, które doprowadziły do problemu, powiązane z losowym identyfikatorem tej instalacji. Nigdy nie zawierają treści wiadomości i trafiają wyłącznie do własnego systemu śledzenia błędów OpenPak. Możesz to wyłączyć w dowolnym momencie.';

  @override
  String observabilityReportingConsentEnableLater(String reportingToggle) {
    return 'Aby włączyć to później, otwórz Ustawienia → Zaawansowane → $reportingToggle.';
  }

  @override
  String get observabilityReportingConsentAgree => 'Wysyłaj raporty o awariach';

  @override
  String get observabilityReportingConsentDecline => 'Nie pytaj ponownie';

  @override
  String get observabilityReportingConsentNotNow => 'Nie teraz';

  @override
  String get advancedSettingsConfigure => 'Skonfiguruj';

  @override
  String get advancedSettingsCategoryPrivacy => 'Prywatność';

  @override
  String get advancedSettingsCategoryAppearance => 'Wygląd';

  @override
  String get advancedSettingsCategoryAccessibility => 'Dostępność';

  @override
  String get advancedSettingsCategoryChat => 'Czat';

  @override
  String get advancedSettingsCategoryMedia => 'Multimedia';

  @override
  String get advancedSettingsCategoryVoice => 'Głos';

  @override
  String get advancedSettingsCategoryDeveloper => 'Deweloper';

  @override
  String get advancedSettingEnableTextSelectionLabel =>
      'Włącz zaznaczanie tekstu';

  @override
  String get advancedSettingEnableTextSelectionDescription =>
      'Zezwól na zaznaczanie tekstu w aplikacji';

  @override
  String get advancedSettingVideoSeekThumbnailsLabel =>
      'Włącz miniatury wideo podczas przewijania';

  @override
  String get advancedSettingVideoSeekThumbnailsDescription =>
      'Miniatura lub klatka wideo podczas przewijania';

  @override
  String get advancedSettingHapticFeedbackLabel => 'Informacje zwrotne';

  @override
  String get advancedSettingHapticFeedbackDescription =>
      'Informacja zwrotna wibracyjna dla stuknięć i akcji. Nie będzie synchronizowana między urządzeniami.';

  @override
  String get advancedSettingShowNekoLabel => 'Pokaż Neko';

  @override
  String get advancedSettingShowNekoDescription =>
      'Kociak Neko goniący Twój kursor';

  @override
  String get advancedSettingShowNekoDescriptionTouch =>
      'Pokaż Neko przy wprowadzaniu tekstu na czacie';

  @override
  String get advancedSettingMobileSplashZoomAnimationLabel =>
      'Animacja przybliżenia';

  @override
  String get advancedSettingMobileSplashZoomAnimationDescription =>
      'Przybliż logo, gdy opuszczasz ekran powitalny';

  @override
  String get advancedSettingSplashQuotesLabel => 'Cytaty na ekranie powitalnym';

  @override
  String get advancedSettingSplashQuotesDescription =>
      'Pokazuj losowy cytat na ekranie powitalnym. Nie synchronizuje się między urządzeniami.';

  @override
  String get advancedSettingKeyboardHintsLabel => 'Podpowiedzi klawiaturowe';

  @override
  String get advancedSettingKeyboardHintsDescription =>
      'Wskazówki dotyczące skrótów klawiszowych w dymkach';

  @override
  String get advancedSettingEnableFavoritesLabel => 'Włącz ulubione';

  @override
  String get advancedSettingEnableFavoritesDescription =>
      'Pokaż ulubione w całej aplikacji';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorLabel =>
      'Zachowanie podczas dołączania do kanału głosowego';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorDescription =>
      'Potwierdzenie lub dwukrotne kliknięcie przy dołączaniu do kanałów głosowych społeczności';

  @override
  String get advancedSettingRequireDoubleClickJoinLabel =>
      'Wymagaj dwukrotnego kliknięcia, aby dołączyć do kanałów głosowych';

  @override
  String get advancedSettingConfirmBeforeJoiningVoiceLabel =>
      'Pytaj o potwierdzenie przed dołączeniem do kanałów głosowych';

  @override
  String get advancedSettingAutoSendGifsLabel =>
      'Automatycznie wysyłaj GIF-y po wybraniu';

  @override
  String get advancedSettingAutoSendGifsDescription =>
      'Automatyczne wysyłanie GIF-ów z panelu wyboru bez potwierdzenia';

  @override
  String get advancedSettingSaveGifFavoritesLabel =>
      'Zapisuj ulubione GIF-y jako zapisane multimedia';

  @override
  String get advancedSettingSaveGifFavoritesDescription =>
      'Wybierz sposób przechowywania ulubionych GIF-ów oznaczonych gwiazdką';

  @override
  String get advancedSettingMediaButtonsLabel => 'Przyciski multimediów';

  @override
  String get advancedSettingMediaButtonsDescription =>
      'Dostosuj, które przyciski i wskaźniki mają być wyświetlane na załącznikach multimedialnych i osadzonych treściach';

  @override
  String get advancedSettingPreuploadAttachmentsLabel =>
      'Prześlij załączniki przed wysłaniem wiadomości';

  @override
  String get advancedSettingPreuploadAttachmentsDescription =>
      'Rozpocznij przesyłanie załączników natychmiast po dodaniu ich do pola wiadomości';

  @override
  String get advancedSettingStripTrackingLabel =>
      'Usuwaj parametry śledzenia z adresów URL';

  @override
  String get advancedSettingStripTrackingDescription =>
      'Automatycznie usuwaj parametry śledzenia z adresów URL w wysyłanych wiadomościach';

  @override
  String get advancedSettingTrustAllLinksLabel =>
      'Zawsze ufaj linkom zewnętrznym';

  @override
  String get advancedSettingSearchEnginesLabel => 'Wyszukiwarki';

  @override
  String get advancedSettingSearchEnginesDescription =>
      'Skonfiguruj wyszukiwarki używane do wyszukiwania zaznaczonego tekstu';

  @override
  String get advancedSettingTranslatorsLabel => 'Translatory';

  @override
  String get advancedSettingTranslatorsDescription =>
      'Skonfiguruj dostawców tłumaczeń używanych do tłumaczenia wybranego tekstu';

  @override
  String get advancedSettingReverseImageSearchLabel => 'Wyszukiwanie obrazem';

  @override
  String get advancedSettingReverseImageSearchDescription =>
      'Dostawcy wyszukiwania obrazem';

  @override
  String get advancedSettingMessageActionBarLabel => 'Pasek akcji wiadomości';

  @override
  String get advancedSettingMessageActionBarDescription =>
      'Dostosuj pasek akcji, który pojawia się po najechaniu kursorem na wiadomości';

  @override
  String get advancedSettingExpressionAutocompleteLabel =>
      'Autouzupełnianie wyrażeń';

  @override
  String get advancedSettingExpressionAutocompleteDescription =>
      'Wybierz, co ma się wyświetlać po wpisaniu dwukropka w polu wiadomości';

  @override
  String get advancedSettingInputButtonsLabel =>
      'Przyciski wprowadzania wiadomości';

  @override
  String get advancedSettingInputButtonsDescription =>
      'Wybierz, które przyciski mają być wyświetlane w polu wprowadzania wiadomości';

  @override
  String get advancedSettingScrollToBottomOnSendLabel =>
      'Przewiń na dół po wysłaniu wiadomości';

  @override
  String get advancedSettingScrollToBottomOnSendDescription =>
      'Wybierz sposób przewijania czatu po wysłaniu wiadomości';

  @override
  String get advancedSettingSkipMarkAllAsReadLabel =>
      'Pomiń potwierdzenie „Oznacz wszystkie jako przeczytane”';

  @override
  String get advancedSettingSkipMarkAllAsReadDescription =>
      'Oznacz wszystkie nieprzeczytane kanały w skrzynce odbiorczej jako przeczytane natychmiast, bez pytania o potwierdzenie';

  @override
  String get advancedSettingHideMutedChannelsLabel =>
      'Domyślnie ukrywaj wyciszone kanały';

  @override
  String get advancedSettingHideMutedChannelsDescription =>
      'Ukrywaj wyciszone kanały na paskach bocznych społeczności';

  @override
  String get advancedSettingShowGifIndicatorLabel => 'Pokaż wskaźnik GIF-ów';

  @override
  String get advancedSettingShowAttachmentExpiryLabel =>
      'Pokaż wskaźnik wygaśnięcia załącznika';

  @override
  String get advancedSettingShowMediaDeleteLabel => 'Pokaż przycisk usuwania';

  @override
  String get advancedSettingShowMediaDownloadLabel =>
      'Pokaż przycisk pobierania';

  @override
  String get advancedSettingShowMediaFavoriteLabel =>
      'Pokaż przycisk ulubionych';

  @override
  String get advancedSettingShowSuppressEmbedsLabel =>
      'Pokaż przycisk ukrywania osadzonych treści';

  @override
  String get advancedSettingShowMessageActionBarLabel =>
      'Pokaż pasek akcji wiadomości';

  @override
  String get advancedSettingShowOnlyMoreButtonLabel =>
      'Pokaż tylko przycisk \"Więcej\"';

  @override
  String get advancedSettingShowQuickReactionsLabel => 'Pokaż szybkie reakcje';

  @override
  String get advancedSettingEnableShiftToExpandLabel =>
      'Włącz rozwijanie klawiszem Shift';

  @override
  String get advancedSettingShowDefaultEmojisAutocompleteLabel =>
      'Pokaż domyślne emoji w autouzupełnianiu wyrażeń';

  @override
  String get advancedSettingShowCustomEmojisAutocompleteLabel =>
      'Pokaż niestandardowe emoji w autouzupełnianiu wyrażeń';

  @override
  String get advancedSettingShowStickersAutocompleteLabel =>
      'Pokaż naklejki w autouzupełnianiu wyrażeń';

  @override
  String get advancedSettingShowSavedMediaAutocompleteLabel =>
      'Pokaż zapisane multimedia w autouzupełnianiu wyrażeń';

  @override
  String get advancedSettingShowGifsButtonLabel => 'Pokaż przycisk GIF-ów';

  @override
  String get advancedSettingShowMediaButtonLabel =>
      'Pokaż przycisk multimediów';

  @override
  String get advancedSettingShowStickersButtonLabel =>
      'Pokaż przycisk naklejek';

  @override
  String get advancedSettingShowEmojiButtonLabel => 'Pokaż przycisk emoji';

  @override
  String get advancedSettingShowSendButtonLabel => 'Pokaż przycisk wysyłania';

  @override
  String get advancedSettingNewDeviceAlertsLabel =>
      'Pokaż alerty o nowych urządzeniach';

  @override
  String get advancedSettingNewDeviceAlertsDescription =>
      'Pytaj o nowe urządzenia audio';

  @override
  String get advancedSettingConnectionVolumeControlsLabel =>
      'Sterowanie głośnością połączenia';

  @override
  String get advancedSettingConnectionVolumeControlsDescription =>
      'Pokaż suwaki głośności uczestników dla poszczególnych urządzeń w menu głosowych';

  @override
  String get advancedSettingScreenSharePreviewBehaviorLabel =>
      'Zachowanie podglądu udostępniania ekranu';

  @override
  String get advancedSettingScreenSharePreviewBehaviorDescription =>
      'Zachowanie podglądu, odłączanego okna i miniatury transmisji';

  @override
  String get advancedSettingScreenShareCodecLabel =>
      'Kodek udostępniania ekranu';

  @override
  String get advancedSettingScreenShareCodecDescription =>
      'Kodek wideo do udostępniania ekranu';

  @override
  String get advancedSettingScreenShareCodecAuto => 'Automatycznie (zalecane)';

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
      'Wstrzymaj podgląd udostępniania ekranu w tle';

  @override
  String get advancedSettingHideStreamPreviewLabel =>
      'Ukryj miniaturę podglądu mojej transmisji';

  @override
  String get advancedSettingDeveloperModeLabel => 'Włącz tryb programisty';

  @override
  String get advancedSettingDeveloperModeDescription =>
      'Włącz tryb programisty';

  @override
  String get advancedSettingDefaultSearchEngineLabel => 'Domyślna wyszukiwarka';

  @override
  String get advancedSettingDefaultSearchEngineDescription =>
      'Wybierz domyślną wyszukiwarkę używaną podczas wyszukiwania zaznaczonego tekstu.';

  @override
  String get advancedSettingBuiltInSearchEnginesLabel =>
      'Wbudowane wyszukiwarki';

  @override
  String get advancedSettingBuiltInSearchEnginesDescription =>
      'Włącz lub wyłącz wbudowane wyszukiwarki. Włączone wyszukiwarki pojawią się w menu kontekstowym wiadomości po zaznaczeniu tekstu.';

  @override
  String get advancedSettingCustomSearchEnginesLabel => 'Własne wyszukiwarki';

  @override
  String advancedSettingCustomSearchEnginesDescription(Object query) {
    return 'Dodaj własne wyszukiwarki z niestandardowym wzorcem adresu URL. Użyj „$query” jako symbolu zastępczego dla tekstu wyszukiwania.';
  }

  @override
  String get advancedSettingAddSearchEngineLabel => 'Dodaj wyszukiwarkę';

  @override
  String get advancedSettingEnableAtLeastOneSearchEngineLabel =>
      'Włącz co najmniej jedną wyszukiwarkę poniżej.';

  @override
  String get advancedSettingRemoveSearchEngineLabel => 'Usuń wyszukiwarkę';

  @override
  String get advancedSettingDefaultTranslatorLabel => 'Domyślny translator';

  @override
  String get advancedSettingDefaultTranslatorDescription =>
      'Wybierz domyślny translator do tłumaczenia zaznaczonego tekstu.';

  @override
  String get advancedSettingBuiltInTranslatorsLabel => 'Wbudowane translatory';

  @override
  String get advancedSettingBuiltInTranslatorsDescription =>
      'Włącz lub wyłącz wbudowane translatory. Włączone translatory pojawią się w menu kontekstowym wiadomości po zaznaczeniu tekstu.';

  @override
  String get advancedSettingCustomTranslatorsLabel => 'Własne translatory';

  @override
  String advancedSettingCustomTranslatorsDescription(Object query) {
    return 'Dodaj własne tłumaczenia za pomocą niestandardowego wzorca adresu URL. Użyj `$query` jako symbolu zastępczego dla tekstu do przetłumaczenia.';
  }

  @override
  String get advancedSettingAddTranslatorLabel => 'Dodaj translator';

  @override
  String get advancedSettingEnableAtLeastOneTranslatorLabel =>
      'Włącz co najmniej jeden translator poniżej.';

  @override
  String get advancedSettingRemoveTranslatorLabel => 'Usuń translator';

  @override
  String get advancedSettingDefaultReverseImageSearchLabel =>
      'Domyślne wyszukiwanie obrazem';

  @override
  String get advancedSettingDefaultReverseImageSearchDescription =>
      'Wybierz domyślną usługę wyszukiwania obrazem, która będzie używana podczas wyszukiwania obrazu.';

  @override
  String get advancedSettingBuiltInReverseImageSearchLabel =>
      'Wbudowane wyszukiwanie obrazem';

  @override
  String get advancedSettingBuiltInReverseImageSearchDescription =>
      'Włącz lub wyłącz wbudowanych dostawców wyszukiwania obrazem. Włączeni dostawcy pojawiają się w opcjach obrazów.';

  @override
  String get advancedSettingCustomReverseImageSearchLabel =>
      'Własne wyszukiwanie obrazem';

  @override
  String advancedSettingCustomReverseImageSearchDescription(Object url) {
    return 'Dodaj własnych dostawców wyszukiwania obrazem wstecz z niestandardowym wzorcem adresu URL. Użyj `$url` jako symbolu zastępczego dla adresu URL obrazu.';
  }

  @override
  String get advancedSettingAddReverseImageSearchLabel =>
      'Dodaj wyszukiwanie obrazem';

  @override
  String searchProviderSearchWith(String engine) {
    return 'Szukaj w $engine';
  }

  @override
  String searchProviderTranslateWith(String engine) {
    return 'Przetłumacz w $engine';
  }

  @override
  String get advancedSettingEnableAtLeastOneReverseImageSearchLabel =>
      'Włącz co najmniej jednego z poniższych dostawców wyszukiwania obrazem.';

  @override
  String get advancedSettingRemoveReverseImageSearchLabel =>
      'Usuń wyszukiwanie obrazem';

  @override
  String get advancedSettingAddSearchEngineTitle => 'Dodaj wyszukiwarkę';

  @override
  String get advancedSettingEditSearchEngineTitle => 'Edytuj wyszukiwarkę';

  @override
  String get advancedSettingAddTranslatorTitle => 'Dodaj dostawcę tłumaczeń';

  @override
  String get advancedSettingEditTranslatorTitle => 'Edytuj dostawcę tłumaczeń';

  @override
  String get advancedSettingAddReverseImageSearchTitle =>
      'Dodaj wyszukiwarkę do wyszukiwania obrazem';

  @override
  String get advancedSettingEditReverseImageSearchTitle =>
      'Edytuj wyszukiwarkę obrazem';

  @override
  String get advancedSettingSearchProviderNameLabel => 'Nazwa';

  @override
  String get advancedSettingSearchProviderUrlLabel => 'Wzorzec adresu URL';

  @override
  String get advancedSettingSearchProviderNameTextPlaceholder =>
      'Moja wyszukiwarka';

  @override
  String get advancedSettingSearchProviderNameTranslatePlaceholder =>
      'Mój translator';

  @override
  String get advancedSettingSearchProviderNameImagePlaceholder =>
      'Moje wyszukiwanie obrazem';

  @override
  String advancedSettingSearchProviderUrlTextHint(Object query) {
    return 'Użyj „$query”, gdzie powinna zostać wstawiona wyszukiwana fraza.';
  }

  @override
  String advancedSettingSearchProviderUrlTranslateHint(Object query) {
    return 'Użyj „$query”, aby wstawić tekst do przetłumaczenia.';
  }

  @override
  String advancedSettingSearchProviderUrlImageHint(Object url) {
    return 'Użyj „$url”, aby wstawić adres URL obrazu.';
  }

  @override
  String get advancedSettingSearchProviderNameRequired =>
      'Nazwa jest wymagana.';

  @override
  String get advancedSettingSearchProviderUrlRequired =>
      'Wymagany jest wzorzec adresu URL.';

  @override
  String advancedSettingSearchProviderUrlMustContainQuery(Object query) {
    return 'Wzorzec adresu URL musi zawierać symbol zastępczy „$query”.';
  }

  @override
  String advancedSettingSearchProviderUrlMustContainUrl(Object url) {
    return 'Wzorzec adresu URL musi zawierać parametr „$url”.';
  }

  @override
  String get advancedSettingSearchProviderUrlMustBeValid =>
      'Wzorzec adresu URL musi być prawidłowym adresem URL.';

  @override
  String get advancedSettingAddSearchProviderAction => 'Dodaj';

  @override
  String get advancedSettingEditSearchProviderAction => 'Edytuj';

  @override
  String get advancedSettingRemoveSearchProviderConfirmAction => 'Usuń';

  @override
  String advancedSettingRemoveSearchProviderConfirmDescription(
    String engineName,
  ) {
    return 'Czy na pewno chcesz usunąć $engineName?';
  }

  @override
  String get userSettingsNavApplications => 'Aplikacje';

  @override
  String get userSettingsNavAppLogs => 'Logi aplikacji';

  @override
  String get userSettingsNavFluxerAppPrivacyPolicy =>
      'Polityka prywatności aplikacji OpenPak';

  @override
  String get userSettingsTitle => 'Ustawienia';

  @override
  String get userSettingsCopyAppInfo => 'Kopiuj informacje o aplikacji';

  @override
  String get userSettingsNavDeveloperTools => 'Narzędzia deweloperskie';

  @override
  String get userSettingsNavLimitsConfig => 'Konfiguracja limitów';

  @override
  String get userSettingsNavFeatureFlags => 'Flagi funkcji';

  @override
  String get userSettingsNavHelp => 'Pomoc i wsparcie';

  @override
  String get userSettingsNavWhatsNew => 'Co nowego';

  @override
  String get userSettingsJoinFluxerLabs => 'Dołącz do OpenPak Labs';

  @override
  String get userSettingsGiveFeedback => 'Prześlij opinię';

  @override
  String get userSettingsNavAppLicenses => 'Licencje aplikacji';

  @override
  String get userSettingsAppLicensesDescription =>
      'Oprogramowanie open source używane w tej aplikacji. Ta aplikacja jest zbudowana przy użyciu Flutter.';

  @override
  String get userSettingsAppLicensesLoadError =>
      'Nie udało się załadować licencji aplikacji.';

  @override
  String userSettingsAppLicensesPackageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count licencji',
      one: '1 licencja',
    );
    return '$_temp0';
  }

  @override
  String get userSettingsNavLogOut => 'Wyloguj się';

  @override
  String get userSettingsLogOutConfirmTitle => 'Wylogować się?';

  @override
  String get userSettingsLogOutConfirmDescription =>
      'Zawsze możesz zalogować się ponownie.';

  @override
  String get quickSwitcherTabSearch => 'Szukaj';

  @override
  String get quickSwitcherTabFriends => 'Znajomi';

  @override
  String get quickSwitcherSearchPlaceholder =>
      'Szukaj kanałów, osób lub społeczności';

  @override
  String get quickSwitcherSearchFriends => 'Szukaj znajomych';

  @override
  String get quickSwitcherNoMatchesFound => 'Brak wyników';

  @override
  String get quickSwitcherEmptyHint =>
      'Spróbuj innej nazwy lub użyj prefiksów @ / # / ! / *, aby filtrować wyniki.';

  @override
  String get quickSwitcherTitle => 'Szybkie przełączanie';

  @override
  String quickSwitcherFooterPrefixHint(
    String peoplePrefix,
    String textChannelPrefix,
    String voiceChannelPrefix,
    String communityPrefix,
  ) {
    return 'Zacznij wyszukiwanie od $peoplePrefix $textChannelPrefix $voiceChannelPrefix $communityPrefix, aby zawęzić wyniki.';
  }

  @override
  String get discoverySidebarApps => 'Aplikacje';

  @override
  String get discoverySidebarThemes => 'Motywy';

  @override
  String get discoverySidebarComingSoon => 'Wkrótce';

  @override
  String discoverySidebarComingSoonItem(String itemLabel) {
    return '$itemLabel, wkrótce';
  }

  @override
  String get quickSwitcherSectionPeople => 'Osoby';

  @override
  String get quickSwitcherSectionTextChannels => 'Kanały tekstowe';

  @override
  String get quickSwitcherSectionVoiceChannels => 'Kanały głosowe';

  @override
  String get quickSwitcherSectionCommunities => 'Społeczności';

  @override
  String get quickSwitcherHomeLabel => 'Start';

  @override
  String get quickSwitcherDirectMessagesLabel => 'Wiadomości prywatne';

  @override
  String get quickSwitcherFavoritesLabel => 'Ulubione';

  @override
  String get quickSwitcherUserSettingsLabel => 'Ustawienia użytkownika';

  @override
  String get quickSwitcherNotificationsLabel => 'Powiadomienia';

  @override
  String get quickSwitcherBookmarksLabel => 'Zakładki';

  @override
  String get savedMessagesEmptyTitle => 'Brak zakładek';

  @override
  String get savedMessagesEmptyBody =>
      'Dodaj wiadomości do zakładek, aby zapisać je na później.';

  @override
  String get savedMessagesEndBody => 'Nie ma tu nic więcej do zobaczenia.';

  @override
  String get savedMessagesRemoveTooltip => 'Usuń zakładkę';

  @override
  String get savedMessagesAddedToast => 'Dodano do zakładek';

  @override
  String get savedMessagesRemovedToast => 'Usunięto z zakładek';

  @override
  String get quickSwitcherMentionsLabel => 'Wzmianki';

  @override
  String get quickSwitcherFriendsEmptyTitle => 'Brak znajomych';

  @override
  String get quickSwitcherFriendsEmptyHint => 'Dodaj znajomego, aby zacząć.';

  @override
  String get quickSwitcherFriendsNoMatchTitle =>
      'Brak znajomych pasujących do wyszukiwania';

  @override
  String get quickSwitcherFriendsNoMatchHint => 'Spróbuj innej nazwy.';

  @override
  String get uiClose => 'Zamknij';

  @override
  String get chatJumpToBottom => 'Przejdź na dół';

  @override
  String get chatUnreadDividerNew => 'Nowe';

  @override
  String get uiConfirm => 'Potwierdź';

  @override
  String get uiUnderstood => 'Rozumiem';

  @override
  String get uiLoading => 'Ładowanie';

  @override
  String get uiSearch => 'Szukaj';

  @override
  String get uiStartCall => 'Rozpocznij połączenie';

  @override
  String get uiStartVideoCall => 'Rozpocznij rozmowę wideo';

  @override
  String get uiPlay => 'Odtwórz';

  @override
  String get uiPause => 'Wstrzymaj';

  @override
  String get uiDownload => 'Pobierz';

  @override
  String get uiMoreActions => 'Więcej działań';

  @override
  String get uiUnsavedChanges => 'Niezapisane zmiany';

  @override
  String get uiReset => 'Resetuj';

  @override
  String get uiUnsavedChangesCareful => 'Uwaga — masz niezapisane zmiany';

  @override
  String get uiSaveChanges => 'Zapisz zmiany';

  @override
  String get uiOpenColorPicker => 'Otwórz próbnik kolorów';

  @override
  String get uiSelectPlaceholder => 'Wybierz';

  @override
  String get uiSearchPlaceholder => 'Szukaj';

  @override
  String get uiNoOptionsFound => 'Nie znaleziono opcji';

  @override
  String get uiDismissNotification => 'Odrzuć powiadomienie';

  @override
  String get uiColorPickerTitle => 'Wybór koloru';

  @override
  String get mentionConfirmTitle => 'Wzmiankować wszystkich?';

  @override
  String mentionConfirmEveryoneBody(int count) {
    return 'Powiadomi to $count członków. Kontynuować?';
  }

  @override
  String mentionConfirmHereBody(int count) {
    return 'Powiadomi to $count członków online. Kontynuować?';
  }

  @override
  String mentionConfirmRoleBody(int count, String roleName) {
    return 'Powiadomimy $count członków z rolą $roleName. Kontynuować?';
  }

  @override
  String get mentionConfirmButton => 'Wspomnij';

  @override
  String get composerEmojiUnavailable => 'Nie możesz użyć tej emotikony tutaj.';

  @override
  String get instanceUrlLabel => 'Adres URL instancji';

  @override
  String get instanceUrlPlaceholder =>
      'Wprowadź adres URL instancji (np. community.openpak.org)';

  @override
  String get instanceUrlHelper =>
      'Użyj community.openpak.org dla oficjalnej instancji lub dokładnego adresu URL instancji hostowanej samodzielnie.';

  @override
  String get resetToDefaultInstance => 'Resetuj do OpenPak';

  @override
  String get instanceConnect => 'Połącz';

  @override
  String get instanceConnecting => 'Łączenie…';

  @override
  String get instanceConnectFailed => 'Nie udało się połączyć z instancją';

  @override
  String instanceConnectFailedDomain(String domain) {
    return 'Nie udało się połączyć z $domain. Spróbuj ponownie.';
  }

  @override
  String get instanceInvalidDiscoveryResponse =>
      'Nie udało się odczytać konfiguracji tej instancji. Sprawdź adres i spróbuj ponownie.';

  @override
  String instanceOutdatedForClient(String domain) {
    return 'Ta instancja jest zbyt stara dla tej aplikacji. Poproś osobę zarządzającą $domain o zaktualizowanie OpenPak.';
  }

  @override
  String instanceRequiresNewerClient(String domain) {
    return '$domain działa na nowszej wersji OpenPak niż ta aplikacja. Zaktualizuj aplikację i spróbuj ponownie.';
  }

  @override
  String instanceInsecureConnection(String domain) {
    return '$domain nie używa bezpiecznego połączenia (https). OpenPak łączy się przez http tylko z instancjami w Twojej sieci lokalnej.';
  }

  @override
  String get instanceCompatibilityTitle => 'Nie można użyć tej instancji';

  @override
  String get instanceCompatibilityRetry => 'Spróbuj ponownie';

  @override
  String get instanceCompatibilityUpdateApp => 'Zaktualizuj aplikację';

  @override
  String get instanceCompatibilityStatusPagePrompt =>
      'Sprawdź aktualizacje na stronie statusu.';

  @override
  String get instanceCompatibilityStatusPageLink => 'strona statusu';

  @override
  String get recentInstances => 'Ostatnie instancje';

  @override
  String removeRecentInstance(String domain) {
    return 'Usuń $domain z ostatnich instancji';
  }

  @override
  String get instanceSheetTitle => 'Połącz z instancją';

  @override
  String get changeInstance => 'Zmień';

  @override
  String get instanceConnectionRequired =>
      'Połącz z instancją, aby się zalogować';

  @override
  String get guildNavbarDirectMessages => 'Wiadomości prywatne';

  @override
  String get guildNavbarExploreDiscoverableCommunities =>
      'Odkrywaj społeczności';

  @override
  String get discoveryExplore => 'Odkrywaj';

  @override
  String get discoveryExplorePublicCommunities =>
      'Przeglądaj publiczne społeczności';

  @override
  String get discoveryListingSubheading =>
      'Chcesz umieścić swoją społeczność tutaj? Złóż wniosek, jeśli spełniasz wymagania w ustawieniach swojej społeczności > Odkrywaj.';

  @override
  String get discoverySearchCommunities => 'Szukaj społeczności';

  @override
  String get discoveryFilterByLanguage => 'Filtruj według języka';

  @override
  String discoveryFilteringByLanguage(String language) {
    return 'Filtrowanie według: $language';
  }

  @override
  String discoverySearchResultsFor(String query) {
    return 'Wyniki wyszukiwania dla „$query”';
  }

  @override
  String get discoveryAllLanguages => 'Wszystkie języki';

  @override
  String get discoveryAllCategories => 'Wszystkie';

  @override
  String get discoveryCategoryGaming => 'Gry';

  @override
  String get discoveryCategoryMusic => 'Muzyka';

  @override
  String get discoveryCategoryEntertainment => 'Rozrywka';

  @override
  String get discoveryCategoryEducation => 'Edukacja';

  @override
  String get discoveryCategoryScienceAndTechnology => 'Nauka i technologia';

  @override
  String get discoveryCategoryContentCreator => 'Twórca treści';

  @override
  String get discoveryCategoryAnimeAndManga => 'Anime i manga';

  @override
  String get discoveryCategoryMoviesAndTv => 'Filmy i TV';

  @override
  String get discoveryCategoryOther => 'Inne';

  @override
  String get discoveryNoCommunitiesMatch => 'Brak pasujących społeczności.';

  @override
  String get discoveryJoinCommunity => 'Dołącz do społeczności';

  @override
  String get discoveryOpenCommunity => 'Otwórz społeczność';

  @override
  String get discoveryPublicCommunity => 'Publiczna społeczność';

  @override
  String discoveryPreviewCommunity(String communityName) {
    return 'Podgląd społeczności $communityName';
  }

  @override
  String get discoveryJoined => 'Dołączono';

  @override
  String discoveryOnlineCount(String count) {
    return '$count online';
  }

  @override
  String discoveryMemberCount(num count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString członków',
      one: '1 członek',
    );
    return '$_temp0';
  }

  @override
  String get discoveryNoDescription => 'Brak opisu.';

  @override
  String get discoveryCommunities => 'Społeczności';

  @override
  String get discoveryJoinErrorGenericTitle =>
      'Nie udało się dołączyć do tej społeczności';

  @override
  String get discoveryJoinErrorGenericMessage =>
      'Coś poszło nie tak. Spróbuj ponownie za chwilę.';

  @override
  String get discoveryJoinErrorFullTitle => 'Ta społeczność jest pełna';

  @override
  String get discoveryJoinErrorFullMessage =>
      'Ta społeczność osiągnęła limit członków, więc nie możesz do niej teraz dołączyć.';

  @override
  String get discoveryJoinErrorMaxGuildsTitle =>
      'Osiągnięto limit społeczności';

  @override
  String get discoveryJoinErrorMaxGuildsMessage =>
      'Należysz do maksymalnej liczby społeczności. Opuść jedną i spróbuj ponownie.';

  @override
  String get discoveryJoinErrorBannedTitle =>
      'Nie możesz dołączyć do tej społeczności';

  @override
  String get discoveryJoinErrorBannedMessage => 'Masz bana w tej społeczności.';

  @override
  String get discoveryJoinErrorNotAvailableTitle =>
      'Ta społeczność nie jest już dostępna';

  @override
  String get discoveryJoinErrorNotAvailableMessage =>
      'Być może społeczność opuściła sekcję „Odkrywaj” lub wyłączyła możliwość dołączania. Odśwież stronę, a już jej nie zobaczysz.';

  @override
  String get discoveryJoinErrorRateLimitTitle => 'Działasz za szybko';

  @override
  String get discoveryJoinErrorRateLimitMessage =>
      'Poczekaj chwilę i spróbuj ponownie.';

  @override
  String get guildNavbarAddCommunity => 'Dodaj społeczność';

  @override
  String get guildNavbarHelp => 'Pomoc';

  @override
  String get scrollIndicatorNew => 'Nowe';

  @override
  String get scrollIndicatorNewMessages => 'Nowe wiadomości';

  @override
  String guildNavbarCollapseFolder(String folderName) {
    return 'Zwiń folder „$folderName”';
  }

  @override
  String get guildNavbarGuildSelected => 'wybrano';

  @override
  String get guildNavbarGuildUnread => 'nieprzeczytane';

  @override
  String guildNavbarGuildMentions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wzmianek',
      one: '1 wzmianka',
    );
    return '$_temp0';
  }

  @override
  String get navigationItemMuted => 'wyciszono';

  @override
  String get authShowPassword => 'Pokaż hasło';

  @override
  String get authHidePassword => 'Ukryj hasło';

  @override
  String get authCheckStillWorking => 'Nadal pracujemy…';

  @override
  String get authVerificationFailed =>
      'Nie udało się ukończyć weryfikacji. Spróbuj ponownie.';

  @override
  String get chatLoadingMessages => 'Ładowanie wiadomości';

  @override
  String get friendsMessageFriend => 'Wyślij wiadomość';

  @override
  String get friendsFriendActions => 'Akcje znajomego';

  @override
  String get friendsAcceptRequest => 'Zaakceptuj zaproszenie do znajomych';

  @override
  String get friendsDeclineRequest => 'Odrzuć zaproszenie do znajomych';

  @override
  String get friendsCancelRequest => 'Anuluj zaproszenie do znajomych';

  @override
  String get friendsOpenInbox => 'Skrzynka odbiorcza';

  @override
  String get friendsPageTitle => 'Moi znajomi';

  @override
  String get friendsActiveNowTitle => 'Aktywni teraz';

  @override
  String get friendsActiveNowEmptyTitle => 'Na razie tu cicho...';

  @override
  String get friendsActiveNowEmptyBody =>
      'Gdy znajomi są aktywni na kanałach głosowych, ich aktywność pojawi się tutaj.';

  @override
  String get friendsTabOnline => 'Online';

  @override
  String get friendsTabAll => 'Wszyscy';

  @override
  String get friendsTabPending => 'Oczekujące';

  @override
  String get friendsTabBlocked => 'Zablokowani';

  @override
  String get friendsSearchOnline => 'Szukaj znajomych online';

  @override
  String get friendsSearchAll => 'Szukaj znajomych';

  @override
  String get friendsSearchPending => 'Szukaj oczekujących zaproszeń';

  @override
  String get friendsSearchBlocked => 'Szukaj zablokowanych użytkowników';

  @override
  String get friendsEmptySearchTitle =>
      'Brak znajomych pasujących do wyszukiwania';

  @override
  String get friendsEmptySearchBody =>
      'Spróbuj innej nazwy lub sprawdź pisownię.';

  @override
  String get friendsEmptyOnlineTitle => 'Brak znajomych online';

  @override
  String get friendsEmptyOnlineBody =>
      'Gdy tylko pojawią się online, zobaczysz ich tutaj.';

  @override
  String get friendsEmptyAllTitle => 'Brak znajomych';

  @override
  String get friendsEmptyAllBody =>
      'Tam, dokąd zmierzamy, potrzebujemy więcej znajomych.';

  @override
  String get friendsEmptyPendingTitle => 'Brak oczekujących zaproszeń';

  @override
  String get friendsEmptyPendingBody =>
      'Tutaj pojawią się oczekujące zaproszenia do znajomych.';

  @override
  String get friendsEmptyBlockedBody => 'Nikogo nie zablokowano.';

  @override
  String get friendsOutgoingStatus => 'Wysłane zaproszenie do znajomych';

  @override
  String get friendsBlockedStatus => 'Zablokowany';

  @override
  String get profileRemoveFriend => 'Usuń znajomego';

  @override
  String get profileUnblockUser => 'Odblokuj użytkownika';

  @override
  String get profileAcceptFriendRequest =>
      'Zaakceptuj zaproszenie do znajomych';

  @override
  String get profileCancelFriendRequest => 'Anuluj zaproszenie do znajomych';

  @override
  String get profileSendFriendRequest => 'Dodaj znajomego';

  @override
  String get accountOverflowMenu => 'Opcje konta';

  @override
  String get navHome => 'Główna';

  @override
  String get navNotifications => 'Powiadomienia';

  @override
  String get navYou => 'Ty';

  @override
  String get guildFolderSettingsTitle => 'Ustawienia folderu';

  @override
  String get guildFolderNameLabel => 'Nazwa folderu';

  @override
  String get guildFolderColorLabel => 'Kolor folderu';

  @override
  String get guildFolderShowIconWhenCollapsed => 'Pokaż ikonę po zwinięciu';

  @override
  String get guildFolderIconLabel => 'Ikona folderu';

  @override
  String get guildFolderDelete => 'Usuń folder';

  @override
  String get guildFolderIconFolder => 'Folder';

  @override
  String get guildFolderIconStar => 'Gwiazdka';

  @override
  String get guildFolderIconHeart => 'Serce';

  @override
  String get guildFolderIconBookmark => 'Zakładka';

  @override
  String get guildFolderIconGameController => 'Kontroler gier';

  @override
  String get guildFolderIconShield => 'Osłona';

  @override
  String get guildFolderIconMusicNote => 'Nuta';

  @override
  String get guildFolderMarkAsRead => 'Oznacz folder jako przeczytany';

  @override
  String get guildBulkMuteCommunities => 'Wycisz społeczności';

  @override
  String get guildBulkUnmuteCommunities => 'Cofnij wyciszenie społeczności';

  @override
  String get guildBulkCommunityNotificationSettings =>
      'Ustawienia powiadomień społeczności';

  @override
  String get guildBulkCommunityPrivacySettings =>
      'Ustawienia prywatności społeczności';

  @override
  String get guildBulkAllowEveryoneAndHere => 'Zezwól na @everyone i @here';

  @override
  String get guildBulkAllowRoleMentions => 'Zezwól na wzmianki o rolach';

  @override
  String get guildBulkEnableMobilePush =>
      'Włącz powiadomienia push na urządzeniach mobilnych';

  @override
  String get guildBulkDisableMobilePush =>
      'Wyłącz powiadomienia push na urządzeniach mobilnych';

  @override
  String get guildBulkAllowDirectMessages => 'Zezwól na wiadomości prywatne';

  @override
  String get guildBulkBlockDirectMessages => 'Blokuj wiadomości prywatne';

  @override
  String get guildBulkAllowBotDirectMessages =>
      'Zezwól na wiadomości prywatne od botów';

  @override
  String get guildBulkBlockBotDirectMessages =>
      'Blokuj wiadomości prywatne od botów';

  @override
  String get guildNavbarGroupDm => 'Czat grupowy';

  @override
  String get guildNavbarCreateChannel => 'Utwórz kanał';

  @override
  String get guildNavbarChannelType => 'Typ kanału';

  @override
  String get guildNavbarTextChannel => 'Kanał tekstowy';

  @override
  String get guildNavbarTextChannelDescription =>
      'Wysyłaj wiadomości, obrazy, GIF-y i emotikony';

  @override
  String get guildNavbarVoiceChannel => 'Kanał głosowy';

  @override
  String get guildNavbarVoiceChannelDescription =>
      'Spotkaj się razem przez głos, wideo i udostępnianie ekranu';

  @override
  String get guildNavbarLinkChannel => 'Połącz kanał';

  @override
  String get guildNavbarLinkChannelDescription =>
      'Szybki dostęp do zewnętrznej strony internetowej lub zasobu';

  @override
  String get guildNavbarNameLabel => 'Nazwa';

  @override
  String get guildNavbarNewChannelHint => 'nowy-kanał';

  @override
  String get guildNavbarUrlLabel => 'URL';

  @override
  String get guildNavbarUrlHint => 'https://example.com';

  @override
  String get guildNavbarChannelTypeSelection => 'Wybór typu kanału';

  @override
  String get guildNavbarPrivateChannel => 'Kanał prywatny';

  @override
  String get guildNavbarPrivateChannelDescription =>
      'Tylko wybrani członkowie i role będą mogli zobaczyć ten kanał.';

  @override
  String get guildNavbarAddMembersOrRoles => 'Dodaj członków lub role';

  @override
  String get guildNavbarAddMembersOrRolesHint => 'Szukaj członków lub ról';

  @override
  String get guildNavbarCreateCategory => 'Utwórz kategorię';

  @override
  String get guildNavbarNewCategoryHint => 'Nowa kategoria';

  @override
  String guildNavbarInviteFriendsTo(String communityName) {
    return 'Zaproś znajomych do $communityName';
  }

  @override
  String guildNavbarInviteRecipientsChannel(String channelName) {
    return 'Odbiorcy zostaną przekierowani do #$channelName';
  }

  @override
  String get guildNavbarInvitesPausedWarning =>
      'Zaproszenia w tej społeczności zostały wstrzymane przez administratora. Ten link można utworzyć, ale nie będzie można go zaakceptować, dopóki zaproszenia nie zostaną ponownie włączone.';

  @override
  String get guildNavbarSearchFriends => 'Szukaj znajomych';

  @override
  String get guildNavbarNoFriendsYet => 'Brak znajomych';

  @override
  String get guildNavbarNoResults => 'Brak wyników';

  @override
  String get guildNavbarInviteLinkPrompt => 'Lub wyślij zaproszenie znajomemu:';

  @override
  String get guildNavbarInviteLink => 'Link z zaproszeniem';

  @override
  String get guildNavbarCopy => 'Kopiuj';

  @override
  String get guildNavbarCopied => 'Skopiowano!';

  @override
  String get guildNavbarInviteExpiresSevenDays =>
      'Twój link zaproszenia wygasa za 7 dni.';

  @override
  String get guildNavbarInviteNeverExpires =>
      'Ten link z zaproszeniem nigdy nie wygasa.';

  @override
  String guildNavbarInviteExpiresIn(String duration) {
    return 'Twój link zaproszenia wygasa za $duration.';
  }

  @override
  String get guildNavbarEditInviteLink => 'Edytuj link z zaproszeniem';

  @override
  String get guildNavbarInviteLinkSettings => 'Ustawienia linku z zaproszeniem';

  @override
  String get guildNavbarExpireAfter => 'Wygasa po';

  @override
  String get guildNavbarMaxUses => 'Maksymalna liczba użyć';

  @override
  String get guildNavbarGrantTemporaryMembership =>
      'Przyznaj tymczasowe członkostwo';

  @override
  String get guildNavbarTemporaryMembershipDescription =>
      'Członkowie zostaną usunięci po przejściu w tryb offline, chyba że przypisano rolę';

  @override
  String get guildNavbarCreateNewLink => 'Utwórz nowy link';

  @override
  String get guildNavbarSent => 'Wysłano';

  @override
  String get guildNavbarInvite => 'Zaproś';

  @override
  String get guildNavbarLeaveCommunityTitle => 'Opuść społeczność';

  @override
  String get guildNavbarLeaveCommunityDescription =>
      'Czy na pewno chcesz opuścić tę społeczność? Nie będziesz już widzieć żadnych wiadomości.';

  @override
  String get guildNavbarLeaveCommunityConfirm => 'Opuść społeczność';

  @override
  String get guildNavbarDeleteMyMessagesTitle =>
      'Usunąć Twoje wiadomości w tej społeczności?';

  @override
  String get guildNavbarDeleteMyMessagesDescription =>
      'Trwale usuń każdą wiadomość, którą tu wysłałeś, we wszystkich kanałach. Nie można tego cofnąć.';

  @override
  String get guildNavbarDeleteMyMessagesConfirm => 'Usuń moje wiadomości';

  @override
  String get guildNavbarDeletedYourMessages => 'Usunięto Twoje wiadomości';

  @override
  String get guildNavbarCouldNotDeleteYourMessages =>
      'Nie udało się usunąć Twoich wiadomości';

  @override
  String get guildNavbarRemoveOverride => 'Usuń indywidualne ustawienie';

  @override
  String guildNavbarMutedUntil(String formattedDate) {
    return 'Wyciszono do $formattedDate';
  }

  @override
  String get channelMutedHint => 'Wyciszono';

  @override
  String guildNavbarStaffOnlyAccessible(String productName) {
    return 'Dostępne tylko dla personelu $productName';
  }

  @override
  String get guildNavbarInvitesPaused =>
      'Zaproszenia są obecnie wstrzymane w tej społeczności';

  @override
  String get guildNavbarInvitesPausedRaid =>
      'Zaproszenia wstrzymane z powodu podejrzenia nalotu';

  @override
  String get guildNavbarDurationNever => 'nigdy';

  @override
  String get guildNavbarDuration30Minutes => '30 minut';

  @override
  String get guildNavbarDuration1Hour => '1 godzina';

  @override
  String get guildNavbarDuration6Hours => '6 godzin';

  @override
  String get guildNavbarDuration12Hours => '12 godzin';

  @override
  String get guildNavbarDuration1Day => '1 dzień';

  @override
  String get guildNavbarDuration7Days => '7 dni';

  @override
  String guildNavbarDurationSeconds(int count) {
    return '$count sekund';
  }

  @override
  String get guildNavbarNever => 'Nigdy';

  @override
  String get guildNavbarNoLimit => 'Bez limitu';

  @override
  String get guildNavbarOneUse => '1 użycie';

  @override
  String guildNavbarUses(int count) {
    return '$count użyć';
  }

  @override
  String get guildMenuMarkAsRead => 'Oznacz jako przeczytane';

  @override
  String get guildMenuInviteMembers => 'Zaproś członków';

  @override
  String get guildMenuCommunitySettings => 'Ustawienia społeczności';

  @override
  String get guildMenuEditCommunityProfile => 'Edytuj profil w społeczności';

  @override
  String get guildMenuUnmuteCommunity => 'Cofnij wyciszenie społeczności';

  @override
  String get guildMenuMuteCommunity => 'Wycisz społeczność';

  @override
  String get guildMenuHideMutedChannels => 'Ukryj wyciszone kanały';

  @override
  String get guildMenuDebugCommunity => 'Debuguj społeczność';

  @override
  String get guildMenuCopyCommunityId => 'Kopiuj identyfikator społeczności';

  @override
  String get guildMenuReportCommunity => 'Zgłoś społeczność';

  @override
  String guildMenuMutedUntil(String formattedTime) {
    return 'Do $formattedTime';
  }

  @override
  String get guildMenuSettingsGeneral => 'Ogólne';

  @override
  String get guildMenuSettingsRoles => 'Role i uprawnienia';

  @override
  String get guildMenuSettingsEmoji => 'Emoji';

  @override
  String get guildMenuSettingsStickers => 'Naklejki';

  @override
  String get guildMenuSettingsSafetyModeration => 'Bezpieczeństwo i moderacja';

  @override
  String get guildMenuSettingsActivityLog => 'Dziennik aktywności';

  @override
  String get guildMenuSettingsWebhooks => 'Webhooki';

  @override
  String get guildMenuSettingsDiscovery => 'Odkrywaj';

  @override
  String get guildMenuSettingsMembers => 'Członkowie';

  @override
  String get guildMenuSettingsInviteLinks => 'Zaproszenia';

  @override
  String get guildMenuSettingsBans => 'Zbanowani';

  @override
  String get guildMenuSettingsChannels => 'Kanały';

  @override
  String get guildSettingsNoPermission =>
      'Nie masz uprawnień do przeglądania tej karty ustawień.';

  @override
  String get guildSettingsOverviewIconTitle => 'Ikona';

  @override
  String get guildSettingsOverviewBannerTitle => 'Baner';

  @override
  String get guildSettingsOverviewNameTitle => 'Nazwa';

  @override
  String get guildSettingsOverviewNameHint => 'Moja wspaniała społeczność';

  @override
  String get guildSettingsCreateRole => 'Utwórz rolę';

  @override
  String get guildSettingsRolesListTitle => 'Role';

  @override
  String get guildSettingsRolesNewRole => 'Nowa rola';

  @override
  String get guildSettingsRolesDeleteRole => 'Usuń rolę';

  @override
  String get guildSettingsRolesBackToRoles => 'Wróć do ról';

  @override
  String get guildSettingsBackToSettings => 'Wróć do ustawień';

  @override
  String guildSettingsRolesEditTitle(String name) {
    return 'Edytuj „$name”';
  }

  @override
  String get guildSettingsRolesEditSubtitle =>
      'Skonfiguruj ustawienia i uprawnienia roli';

  @override
  String get guildSettingsRolesDisplaySection => 'Wyświetlanie';

  @override
  String get guildSettingsRolesRoleName => 'Nazwa roli';

  @override
  String get guildSettingsRolesRoleColor => 'Kolor roli';

  @override
  String get guildSettingsRolesRoleColorHelper =>
      'Wpisz kolor (wartość szesnastkowa, rgb(), hsl() lub nazwa) albo użyj próbnika.';

  @override
  String get guildSettingsRolesShowSeparately =>
      'Wyświetlaj tę rolę oddzielnie';

  @override
  String get guildSettingsRolesShowSeparatelyHelper =>
      'Wyświetla członków z tą rolą w osobnej sekcji na liście członków.';

  @override
  String get guildSettingsRolesAllowMentions =>
      'Zezwól na wzmianki dla tej roli';

  @override
  String guildSettingsRolesAllowMentionsHelper(String permission) {
    return 'Członkowie z uprawnieniem „$permission” zawsze mogą oznaczać role, niezależnie od tego ustawienia.';
  }

  @override
  String get guildSettingsRolesRoleIcon => 'Ikona roli';

  @override
  String get guildSettingsRolesRoleIconHelper =>
      'Prześlij obraz lub wybierz emoji. Przy nazwie członka widać ikonę jego najwyższej roli, która ma ikonę.';

  @override
  String guildSettingsRolesRoleIconUploadHint(
    String formats,
    String minimumSize,
    String maxSize,
  ) {
    return '$formats. Co najmniej $minimumSize, do $maxSize.';
  }

  @override
  String get guildSettingsRolesRoleIconUploadAccessibility =>
      'Prześlij ikonę roli';

  @override
  String guildSettingsRolesRoleIconCurrentEmojiAccessibility(String emojiName) {
    return 'Obecna ikona roli, $emojiName';
  }

  @override
  String get guildSettingsRolesRoleIconCurrentImageAccessibility =>
      'Obecna ikona roli, przesłany obraz';

  @override
  String get guildSettingsRolesRoleIconChooseEmoji => 'Wybierz emoji';

  @override
  String get guildSettingsRolesRoleIconUploadImage => 'Prześlij obraz';

  @override
  String get guildSettingsRolesRoleIconRemove => 'Usuń ikonę';

  @override
  String get guildSettingsRolesRoleIconAnimatedError =>
      'Animowane ikony nie są obsługiwane. Użyj statycznego obrazu.';

  @override
  String guildSettingsRolesRoleIconUnsupportedTypeError(String formats) {
    return 'Ten typ pliku nie jest obsługiwany. Obsługiwane typy to $formats.';
  }

  @override
  String get guildSettingsRolesRoleIconLoadError =>
      'Nie udało się wczytać tego obrazu. Spróbuj innego.';

  @override
  String get guildSettingsRolesRoleIconUsagePreviewMessage =>
      'Tak wyglądają wiadomości';

  @override
  String roleIconAccessibilityLabel(String roleName) {
    return 'Ikona roli, $roleName';
  }

  @override
  String get roleIconCropTitle => 'Przytnij ikonę roli';

  @override
  String get roleIconCropSave => 'Zapisz ikonę';

  @override
  String get roleIconCropSkip => 'Pomiń kadrowanie';

  @override
  String get roleIconCropFailed =>
      'Nie udało się przyciąć ikony. Spróbuj ponownie.';

  @override
  String roleIconCropDescription(int minimumWidth, int minimumHeight) {
    return 'Przeciągnij, aby zmienić położenie ikony roli, i użyj kółka przewijania lub gestu szczypania, aby powiększyć. Zalecany minimalny rozmiar to $minimumWidth×$minimumHeight pikseli.';
  }

  @override
  String get guildSettingsRolesClearPermissionsHelp =>
      'Użyj tego przycisku, aby szybko wyczyścić wszystkie uprawnienia.';

  @override
  String get guildSettingsRolesClearPermissions => 'Wyczyść uprawnienia';

  @override
  String get guildSettingsRolesPermissionsSection => 'Uprawnienia';

  @override
  String get guildSettingsRolesSearchPermissions => 'Szukaj uprawnień';

  @override
  String get guildSettingsRolesDenseLayout => 'Zwarty układ';

  @override
  String get guildSettingsRolesComfyLayout => 'Wygodny układ';

  @override
  String get guildSettingsRolesSingleColumn => 'Jedna kolumna';

  @override
  String get guildSettingsRolesTwoColumns => 'Dwie kolumny';

  @override
  String get guildSettingsRolesNoPermissionsFound => 'Nie znaleziono uprawnień';

  @override
  String get guildSettingsRolesHoistOrder => 'Kolejność wyróżnionych ról';

  @override
  String get guildSettingsRolesResetHoistOrder => 'Przywróć domyślne';

  @override
  String get guildSettingsRolesHoistOrderHelp =>
      'Przeciągnij role, aby zmienić ich kolejność wyświetlania na liście członków.';

  @override
  String get guildSettingsRolesNoHoistedRoles =>
      'Brak wyróżnionych ról. Włącz dla roli opcję „Wyświetlaj tę rolę oddzielnie”, aby ją tu zobaczyć.';

  @override
  String guildSettingsRolesNeedManageRolesPermission(String permission) {
    return 'Potrzebujesz uprawnienia „$permission”, aby edytować te uprawnienia';
  }

  @override
  String get guildSettingsRolesCannotEditHigherRole =>
      'Nie możesz edytować roli na poziomie Twojej najwyższej roli ani wyżej';

  @override
  String get guildSettingsRolesCannotGrantPermission =>
      'Nie możesz przyznać uprawnienia, którego sam nie masz';

  @override
  String get guildSettingsRolesCannotRemoveOwnPermission =>
      'Nie możesz usunąć tego uprawnienia, ponieważ usunęłoby to je również Tobie';

  @override
  String get guildSettingsRolesUpdatedSuccess =>
      'Role zaktualizowane pomyślnie';

  @override
  String get guildSettingsRolesCreatedSuccess => 'Rola utworzona pomyślnie';

  @override
  String get guildSettingsRolesDeletedSuccess => 'Rola usunięta pomyślnie';

  @override
  String get guildSettingsRolesHoistResetSuccess =>
      'Przywrócono domyślną kolejność wyróżnionych ról';

  @override
  String get guildSettingsRolesNameRequiredTitle => 'Nazwa roli jest wymagana';

  @override
  String get guildSettingsRolesNameRequiredBody =>
      'Nadaj roli nazwę przed zapisaniem.';

  @override
  String get guildSettingsRolesCreateFailedTitle =>
      'Nie udało się utworzyć roli';

  @override
  String get guildSettingsRolesUpdateFailedTitle =>
      'Nie udało się zaktualizować ról';

  @override
  String get guildSettingsRolesDeleteFailedTitle => 'Nie udało się usunąć roli';

  @override
  String guildSettingsRolesDeleteFailedBody(String name) {
    return 'Nie można usunąć „$name”. Spróbuj ponownie.';
  }

  @override
  String get guildSettingsRolesResetHoistFailedTitle =>
      'Nie udało się zresetować kolejności wyświetlania';

  @override
  String get guildSettingsRolesTryAgainInAMoment =>
      'Spróbuj ponownie za chwilę.';

  @override
  String guildSettingsRolesDeleteConfirm(String name) {
    return 'Czy na pewno chcesz usunąć rolę $name? Wszyscy członkowie z tą rolą ją utracą.';
  }

  @override
  String get permissionCategoryCommunityWide => 'Cała społeczność';

  @override
  String get permissionCategoryMessagesMedia => 'Wiadomości i multimedia';

  @override
  String get permissionCategoryModeration => 'Moderacja';

  @override
  String get permissionCategoryChannelAccess => 'Dostęp do kanału';

  @override
  String get permissionCategoryChannelManagement => 'Zarządzanie kanałami';

  @override
  String get permissionCategoryAudioVideo => 'Dźwięk i wideo';

  @override
  String get permissionAdministrator => 'Administrator';

  @override
  String get permissionAdministratorDescription =>
      'Przyznaje wszystkie uprawnienia i pozwala omijać ograniczenia kanałów. Wymaga szczególnej ostrożności.';

  @override
  String get permissionViewActivityLog => 'Wyświetlanie dziennika aktywności';

  @override
  String get permissionViewActivityLogDescription =>
      'Czytaj dziennik aktywności społeczności, zawierający zmiany i działania moderacyjne.';

  @override
  String get permissionManageCommunity => 'Zarządzanie społecznością';

  @override
  String get permissionManageCommunityDescription =>
      'Edytuj ustawienia globalne, takie jak nazwa, opis i ikona.';

  @override
  String get permissionManageRoles => 'Zarządzanie rolami';

  @override
  String get permissionManageRolesDescription =>
      'Twórz, edytuj lub usuwaj role poniżej Twojej najwyższej roli. Umożliwia również edytowanie indywidualnych uprawnień kanału.';

  @override
  String get permissionManageChannels => 'Zarządzanie kanałami';

  @override
  String get permissionManageChannel => 'Zarządzanie kanałem';

  @override
  String get permissionManageChannelDescription =>
      'Zmień nazwę i ustawienia tego kanału.';

  @override
  String get permissionManagePermissions => 'Zarządzanie uprawnieniami';

  @override
  String get permissionManagePermissionsDescription =>
      'Edytuj indywidualne uprawnienia ról i członków w tym kanale.';

  @override
  String get permissionManageWebhooksChannelDescription =>
      'Twórz, edytuj lub usuwaj webhooki dla tego kanału.';

  @override
  String get permissionViewChannelMembersChannelDescription =>
      'Zobacz listę członków tego kanału.';

  @override
  String get permissionCreateInviteLinksChannelDescription =>
      'Zarządzaj linkami zapraszającymi do tego kanału.';

  @override
  String get permissionOverwriteDeny => 'Odmów';

  @override
  String get permissionOverwriteInherit => 'Neutralny (dziedziczony)';

  @override
  String get permissionOverwriteAllow => 'Zezwól';

  @override
  String get permissionOverwriteSetAllHelp =>
      'Użyj tych przycisków, aby szybko ustawić wszystkie uprawnienia.';

  @override
  String get permissionManageChannelsDescription =>
      'Twórz, edytuj lub usuwaj kanały i kategorie.';

  @override
  String get permissionKickMembers => 'Wyrzucanie członków';

  @override
  String get permissionBanMembers => 'Banuj członków';

  @override
  String get permissionCreateInviteLinks => 'Tworzenie linków z zaproszeniami';

  @override
  String get permissionChangeOwnNickname => 'Zmień własny pseudonim';

  @override
  String get permissionChangeOwnNicknameDescription => 'Zmień swój pseudonim.';

  @override
  String get permissionManageNicknames => 'Zarządzanie pseudonimami';

  @override
  String get permissionManageNicknamesDescription =>
      'Zmień pseudonimy innych członków.';

  @override
  String get permissionCreateEmojiStickers => 'Tworzenie emoji i naklejek';

  @override
  String get permissionCreateEmojiStickersDescription =>
      'Przesyłaj nowe emoji i naklejki oraz zarządzaj własnymi dziełami.';

  @override
  String get permissionManageEmojiStickers => 'Zarządzanie emoji i naklejkami';

  @override
  String get permissionManageEmojiStickersDescription =>
      'Edytuj lub usuwaj emoji i naklejki utworzone przez innych członków.';

  @override
  String get permissionManageWebhooks => 'Zarządzanie webhookami';

  @override
  String get permissionManageWebhooksDescription =>
      'Twórz, edytuj lub usuwaj webhooki.';

  @override
  String get permissionSendMessages => 'Wysyłanie wiadomości';

  @override
  String get permissionSendTtsMessages => 'Wysyłanie wiadomości TTS';

  @override
  String get permissionSendTtsMessagesDescription =>
      'Wysyłaj wiadomości zamieniane tekstu na mowę.';

  @override
  String get permissionManageMessages => 'Zarządzanie wiadomościami';

  @override
  String get permissionManageMessagesDescription =>
      'Usuwaj wiadomości innych członków. Przypinanie wymaga osobnego uprawnienia.';

  @override
  String get permissionPinMessages => 'Przypinanie wiadomości';

  @override
  String get permissionEmbedLinks => 'Osadzanie linków';

  @override
  String get permissionAttachFiles => 'Załączanie plików';

  @override
  String get permissionMentionEveryone => 'Użyj @everyone/@here i @rola';

  @override
  String get permissionMentionEveryoneDescription =>
      'Wspominaj wszystkich lub dowolną rolę, nawet jeśli nie włączono możliwości jej wspominania.';

  @override
  String get permissionUseExternalEmoji => 'Używaj zewnętrznych emoji';

  @override
  String get permissionUseExternalEmojiDescription =>
      'Używaj emoji z innych społeczności.';

  @override
  String get permissionUseExternalStickers => 'Używaj zewnętrznych naklejek';

  @override
  String get permissionAddReactions => 'Dodawanie reakcji';

  @override
  String get permissionAddReactionsDescription =>
      'Dodawaj nowe reakcje do wiadomości.';

  @override
  String get permissionBypassSlowmode => 'Pomijanie trybu wolnego';

  @override
  String get permissionBypassSlowmodeDescription =>
      'Pomijaj limity częstotliwości wysyłania wiadomości w kanałach.';

  @override
  String get permissionTimeOutMembers => 'Czasowe ograniczanie członków';

  @override
  String get permissionTimeOutMembersDescription =>
      'Uniemożliwiaj członkom wysyłanie wiadomości, reagowanie i dołączanie do rozmów głosowych na określony czas.';

  @override
  String get permissionViewChannel => 'Wyświetl kanał';

  @override
  String get permissionViewChannelMembers => 'Wyświetlanie członków kanału';

  @override
  String get permissionViewChannelMembersDescription =>
      'Zobacz listę członków kanałów w tej społeczności.';

  @override
  String get permissionConnect => 'Połącz';

  @override
  String get permissionSpeak => 'Mówienie';

  @override
  String get permissionStreamVideo => 'Transmituj wideo';

  @override
  String get permissionUseVoiceActivity => 'Używaj aktywacji głosowej';

  @override
  String get permissionUseVoiceActivityDescription =>
      'Bez tego uprawnienia wymagane jest używanie funkcji „Naciśnij i mów”.';

  @override
  String get permissionPrioritySpeaker => 'Mówca priorytetowy';

  @override
  String get permissionMuteMembers => 'Wyciszanie mikrofonów członków';

  @override
  String get permissionDeafenMembers => 'Wyłączanie dźwięku członkom';

  @override
  String get permissionMoveMembers => 'Przenoszenie członków';

  @override
  String get permissionMoveMembersDescription =>
      'Przeciągaj członków między kanałami, do których mają dostęp.';

  @override
  String get permissionSetVoiceRegion => 'Ustaw region głosowy';

  @override
  String get permissionManageThreads => 'Zarządzaj wątkami';

  @override
  String get permissionManageThreadsDescription =>
      'Zmieniaj nazwy, archiwizuj, blokuj i usuwaj wątki, ustawiaj w nich tryb wolny i wyświetlaj wątki prywatne.';

  @override
  String get permissionCreatePublicThreads => 'Twórz publiczne wątki';

  @override
  String get permissionCreatePublicThreadsDescription =>
      'Rozpoczynaj wątki widoczne dla wszystkich, którzy mogą wyświetlać kanał.';

  @override
  String get permissionCreatePrivateThreads => 'Twórz prywatne wątki';

  @override
  String get permissionCreatePrivateThreadsDescription =>
      'Rozpoczynaj wątki dostępne tylko na zaproszenie.';

  @override
  String get permissionSendMessagesInThreads => 'Wysyłaj wiadomości w wątkach';

  @override
  String get permissionSendMessagesInThreadsDescription =>
      'Wysyłaj wiadomości w wątkach i postach na forum.';

  @override
  String get permissionCreatePosts => 'Tworzenie postów';

  @override
  String get permissionCreatePostsDescription =>
      'Pozwala członkom tworzyć posty na tym kanale.';

  @override
  String get permissionSendMessagesInPosts => 'Wysyłanie wiadomości w postach';

  @override
  String get permissionSendMessagesInPostsDescription =>
      'Pozwala członkom wysyłać wiadomości w postach.';

  @override
  String get permissionManagePosts => 'Zarządzanie postami';

  @override
  String get permissionManagePostsDescription =>
      'Pozwala członkom zmieniać nazwy, zamykać, blokować, przypinać i usuwać posty oraz edytować ich tagi.';

  @override
  String get threadErrorArchived => 'Ten wątek jest zarchiwizowany.';

  @override
  String get threadErrorLocked =>
      'Ten wątek jest zablokowany. Tylko moderatorzy mogą w nim pisać lub go ponownie otworzyć.';

  @override
  String get threadErrorAlreadyCreated =>
      'Dla tej wiadomości istnieje już wątek.';

  @override
  String get threadErrorMaxActiveThreads =>
      'Ta społeczność osiągnęła limit aktywnych wątków.';

  @override
  String get threadErrorMaxMembers => 'Ten wątek osiągnął limit członków.';

  @override
  String get threadErrorMaxPinnedPosts =>
      'Na tym forum można przypiąć tylko jeden post.';

  @override
  String get threadErrorMaxForumTags => 'Forum może mieć maksymalnie 20 tagów.';

  @override
  String get threadErrorTagNamesUnique => 'Nazwy tagów muszą być unikalne.';

  @override
  String get threadErrorNoTagsForEveryone =>
      'Zanim zaczniesz wymagać tagów, dodaj tag, którego może używać każdy.';

  @override
  String get threadErrorTagRequired =>
      'Wybierz co najmniej jeden tag dla tego posta.';

  @override
  String get threadErrorUnknownTag =>
      'Jeden z wybranych tagów już nie istnieje.';

  @override
  String get threadErrorInvalidNotificationSettings =>
      'Te ustawienia powiadomień są nieprawidłowe dla wątku.';

  @override
  String get threadErrorSearchIndexNotReady =>
      'Posty są nadal indeksowane. Spróbuj ponownie za chwilę.';

  @override
  String get threadErrorInvalidChannelType =>
      'Ta akcja nie jest dostępna na tym kanale.';

  @override
  String get threadCreate => 'Utwórz wątek';

  @override
  String get threadName => 'Nazwa wątku';

  @override
  String get threadNameRequired => 'Nadaj wątkowi nazwę.';

  @override
  String get threadNewThreadPlaceholder => 'Nowy wątek';

  @override
  String get threadPrivate => 'Prywatny wątek';

  @override
  String get threadPrivateDescription =>
      'Tylko osoby, które zaprosisz, oraz moderatorzy mogą zobaczyć ten wątek.';

  @override
  String get threadStarterMessage => 'Wiadomość';

  @override
  String get threadStarterMessagePlaceholder =>
      'Wpisz wiadomość, aby rozpocząć rozmowę!';

  @override
  String threadCreateCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Kolejny wątek możesz rozpocząć za $seconds sekundy.',
      many: 'Kolejny wątek możesz rozpocząć za $seconds sekund.',
      few: 'Kolejny wątek możesz rozpocząć za $seconds sekundy.',
      one: 'Kolejny wątek możesz rozpocząć za 1 sekundę.',
    );
    return '$_temp0';
  }

  @override
  String threadCreateFailed(String detail) {
    return 'Nie udało się utworzyć wątku: $detail';
  }

  @override
  String get threadBrowserTitle => 'Wątki';

  @override
  String get threadBrowserActive => 'Aktywne';

  @override
  String get threadBrowserArchived => 'Zamknięte';

  @override
  String get threadBrowserJoined => 'Dołączone';

  @override
  String get threadBrowserOtherActive => 'Inne aktywne wątki';

  @override
  String get threadBrowserPublic => 'Wątki publiczne';

  @override
  String get threadBrowserPrivate => 'Wątki prywatne';

  @override
  String get threadBrowserEmpty =>
      'Nie ma żadnych wątków. Skup się na jednej rozmowie dzięki wątkowi, czyli tymczasowemu kanałowi tekstowemu.';

  @override
  String get threadBrowserArchivedEmpty => 'Nie ma zamkniętych wątków.';

  @override
  String get threadBrowserLoadMore => 'Załaduj więcej';

  @override
  String get threadBrowserSearch => 'Szukaj wątków';

  @override
  String get threadBrowserSearchEmpty => 'Nie znaleziono wątków';

  @override
  String get threadBrowserSearchEmptyHint =>
      'Spróbuj innej nazwy lub sprawdź inną kartę.';

  @override
  String get threadBrowserSearchFailed =>
      'Nie udało się wyszukać wątków. Spróbuj ponownie później.';

  @override
  String get threadBrowserSearchIndexing =>
      'Wyszukiwanie w tej społeczności jest jeszcze przygotowywane. Za chwilę spróbujemy ponownie…';

  @override
  String threadMessageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wiadomości',
      many: '$count wiadomości',
      few: '$count wiadomości',
      one: '1 wiadomość',
    );
    return '$_temp0';
  }

  @override
  String get threadFailedToMentionSomeRoles =>
      'Niektóre wspomniane role nie zostały dodane do tego wątku.';

  @override
  String get threadMembers => 'Członkowie wątku';

  @override
  String threadMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count członka',
      many: '$count członków',
      few: '$count członkowie',
      one: '1 członek',
    );
    return '$_temp0';
  }

  @override
  String get threadMembersEmpty => 'Nikt jeszcze nie dołączył do tego wątku.';

  @override
  String threadRemoveMember(String name) {
    return 'Usuń $name z wątku';
  }

  @override
  String get threadJoin => 'Dołącz do wątku';

  @override
  String get threadLeave => 'Opuść wątek';

  @override
  String get threadJoinNotice =>
      'Dołącz do tego wątku, aby śledzić go na liście kanałów i otrzymywać powiadomienia.';

  @override
  String get threadArchivedNotice =>
      'Ten wątek jest zamknięty. Wysłanie wiadomości ponownie go otworzy.';

  @override
  String get threadLockedNotice =>
      'Ten wątek jest zablokowany. Tylko moderatorzy mogą wysyłać wiadomości.';

  @override
  String get threadArchive => 'Zamknij wątek';

  @override
  String get threadUnarchive => 'Otwórz wątek ponownie';

  @override
  String get threadLock => 'Zablokuj wątek';

  @override
  String get threadUnlock => 'Odblokuj wątek';

  @override
  String get threadDelete => 'Usuń wątek';

  @override
  String threadDeleteConfirm(String threadName) {
    return 'Czy na pewno chcesz usunąć $threadName? Tej operacji nie można cofnąć.';
  }

  @override
  String get threadDeleted => 'Wątek usunięty';

  @override
  String get threadMarkAsRead => 'Oznacz jako przeczytane';

  @override
  String get threadMute => 'Wycisz wątek';

  @override
  String get threadUnmute => 'Cofnij wyciszenie wątku';

  @override
  String get threadMuted => 'Wątek wyciszony';

  @override
  String get threadUnmuted => 'Wyciszenie wątku cofnięte';

  @override
  String get threadNotificationSettings => 'Ustawienia powiadomień';

  @override
  String get threadNotificationParentDefault =>
      'Użyj domyślnych ustawień kanału';

  @override
  String get threadCopyLink => 'Kopiuj link';

  @override
  String get threadCopyId => 'Kopiuj identyfikator wątku';

  @override
  String get threadMoreOptions => 'Więcej opcji';

  @override
  String get threadSettings => 'Ustawienia wątku';

  @override
  String get threadSettingsSaved => 'Zapisano ustawienia wątku';

  @override
  String get threadAutoArchive => 'Ukryj po okresie bezczynności';

  @override
  String get threadAutoArchiveDescription =>
      'Wątek przestaje być widoczny na liście kanałów po tym okresie braku aktywności.';

  @override
  String get threadDefaultAutoArchive =>
      'Domyślne ukrywanie po okresie bezczynności';

  @override
  String get threadDefaultAutoArchiveDescription =>
      'Nowe wątki przestają być widoczne na liście kanałów po tym okresie braku aktywności.';

  @override
  String get threadDefaultSlowmode => 'Domyślny tryb spowolnienia wątku';

  @override
  String get threadAutoArchiveOneHour => '1 godzina';

  @override
  String get threadAutoArchiveOneDay => '24 godziny';

  @override
  String get threadAutoArchiveThreeDays => '3 dni';

  @override
  String get threadAutoArchiveOneWeek => '1 tydzień';

  @override
  String get threadInvitable => 'Zezwól każdemu na zapraszanie';

  @override
  String get threadInvitableDescription =>
      'Członkowie tego prywatnego wątku mogą dodawać inne osoby.';

  @override
  String threadStartedBy(String name) {
    return 'Rozpoczęty przez $name';
  }

  @override
  String get threadStarterDeleted => 'Oryginalna wiadomość została usunięta.';

  @override
  String systemThreadCreated(
    String username,
    String threadLink,
    String allThreadsLink,
  ) {
    return '$username rozpoczyna wątek: $threadLink. Zobacz $allThreadsLink.';
  }

  @override
  String get systemThreadCreatedAllThreadsLink => 'wszystkie wątki';

  @override
  String get systemThreadCreatedThreadFallback => 'wątek';

  @override
  String systemPreviewThreadCreated(String username) {
    return '$username: rozpoczęto wątek.';
  }

  @override
  String get guildSettingsEmojiEmpty => 'Brak niestandardowych emotikonów.';

  @override
  String get guildSettingsStickersEmpty => 'Brak niestandardowych naklejek.';

  @override
  String get guildSettingsModerationVerificationTitle => 'Weryfikacja członków';

  @override
  String get guildSettingsModerationVerificationDescription =>
      'Wybierz, jakie wymagania muszą spełnić członkowie, zanim będą mogli publikować wiadomości lub wysyłać wiadomości prywatne do członków społeczności.';

  @override
  String get guildSettingsModerationVerificationRolesBypass =>
      'Członkowie z rolami mogą omijać te weryfikacje. W przypadku przestrzeni publicznych zalecamy włączenie weryfikacji.';

  @override
  String get guildSettingsModerationVerificationDiscoveryNote =>
      'Społeczności widoczne w sekcji „Odkrywaj” wymagają co najmniej weryfikacji adresu e-mail. Nie możesz wybrać opcji „Brak”, dopóki Twoja społeczność jest widoczna w sekcji „Odkrywaj”.';

  @override
  String get guildSettingsModerationMatureTitle =>
      'Treści dla dorosłych i ostrzeżenia o treści';

  @override
  String get guildSettingsModerationMatureSectionDescription =>
      'Skonfiguruj etykietowanie dojrzałych treści i opcjonalne ostrzeżenia o treściach dla członków.';

  @override
  String get guildSettingsModerationMatureToggle => 'Treści dla dorosłych';

  @override
  String get guildSettingsModerationMatureToggleDescription =>
      'Oznacz tę społeczność jako zawierającą dojrzałe treści.';

  @override
  String get guildSettingsVerificationNone => 'Brak';

  @override
  String get guildSettingsVerificationNoneDescription =>
      'Weryfikacja nie jest wymagana.';

  @override
  String get guildSettingsVerificationLow => 'Niski';

  @override
  String get guildSettingsVerificationLowDescription =>
      'Wymaga zweryfikowanego adresu e-mail.';

  @override
  String get guildSettingsVerificationMedium => 'Średni';

  @override
  String get guildSettingsVerificationMediumDescription =>
      'Wymaga zweryfikowanego adresu e-mail oraz konta, które istnieje od co najmniej 5 minut.';

  @override
  String get guildSettingsVerificationHigh => 'Wysoki';

  @override
  String get guildSettingsVerificationHighDescription =>
      'Wymaga spełnienia wszystkich warunków z poziomu średniego oraz bycia członkiem społeczności przez co najmniej 10 minut.';

  @override
  String get guildSettingsAuditLogDescription =>
      'Śledź działania moderatorów w całej społeczności.';

  @override
  String get guildSettingsAuditLogEmpty => 'Brak logów';

  @override
  String get guildSettingsAuditLogEmptyDescription =>
      'Tutaj pojawią się działania moderacyjne i zmiany w społeczności.';

  @override
  String get guildSettingsAuditLogFilterAllUsers => 'Wszyscy użytkownicy';

  @override
  String get guildSettingsAuditLogFilterAllActions => 'Wszystkie działania';

  @override
  String get guildSettingsAuditLogNoReason => 'Nie podano powodu.';

  @override
  String get guildSettingsAuditLogUnknownUser => 'Nieznany użytkownik';

  @override
  String get guildSettingsAuditLogReason => 'Powód';

  @override
  String get guildSettingsAuditLogSomeone => 'ktoś';

  @override
  String get guildSettingsAuditLogSomething => 'coś';

  @override
  String get guildSettingsAuditLogUnknownEntity => 'nieznana jednostka';

  @override
  String get guildSettingsAuditLogNothing => 'nic';

  @override
  String get guildSettingsAuditLogUnknownTarget => 'Nieznany cel';

  @override
  String get auditLogActionGuildUpdate => 'Społeczność zaktualizowana';

  @override
  String get auditLogActionChannelCreate => 'Kanał utworzony';

  @override
  String get auditLogActionChannelUpdate => 'Kanał zaktualizowany';

  @override
  String get auditLogActionChannelDelete => 'Kanał usunięty';

  @override
  String get auditLogActionThreadCreate => 'Utworzono wątek';

  @override
  String get auditLogActionThreadUpdate => 'Wątek zaktualizowany';

  @override
  String get auditLogActionThreadDelete => 'Wątek usunięty';

  @override
  String get auditLogActionChannelOverwriteCreate => 'Nadpisanie kanału dodane';

  @override
  String get auditLogActionChannelOverwriteUpdate =>
      'Nadpisanie kanału zaktualizowane';

  @override
  String get auditLogActionChannelOverwriteDelete =>
      'Nadpisanie kanału usunięte';

  @override
  String get auditLogActionMemberKick => 'Członek wyrzucony';

  @override
  String get auditLogActionMemberPrune => 'Członkowie usunięci';

  @override
  String get auditLogActionMemberBanAdd => 'Członek zbanowany';

  @override
  String get auditLogActionMemberBanRemove => 'Cofnięto bana członka';

  @override
  String get auditLogActionMemberUpdate => 'Członek zaktualizowany';

  @override
  String get auditLogActionMemberRoleUpdate => 'Zaktualizowano role członka';

  @override
  String get auditLogActionMemberMove => 'Członek przeniesiony';

  @override
  String get auditLogActionMemberDisconnect => 'Członek rozłączony';

  @override
  String get auditLogActionBotAdd => 'Dodano bota';

  @override
  String get auditLogActionRoleCreate => 'Rola utworzona';

  @override
  String get auditLogActionRoleUpdate => 'Rola zaktualizowana';

  @override
  String get auditLogActionRoleDelete => 'Rola usunięta';

  @override
  String get auditLogActionInviteCreate => 'Zaproszenie utworzone';

  @override
  String get auditLogActionInviteUpdate => 'Zaktualizowano zaproszenie';

  @override
  String get auditLogActionInviteDelete => 'Zaproszenie usunięte';

  @override
  String get auditLogActionWebhookCreate => 'Utworzono webhooka';

  @override
  String get auditLogActionWebhookUpdate => 'Webhook zaktualizowany';

  @override
  String get auditLogActionWebhookDelete => 'Webhook usunięty';

  @override
  String get auditLogActionEmojiCreate => 'Utworzono emoji';

  @override
  String get auditLogActionEmojiUpdate => 'Emoji zaktualizowane';

  @override
  String get auditLogActionEmojiDelete => 'Emoji usunięte';

  @override
  String get auditLogActionStickerCreate => 'Naklejka utworzona';

  @override
  String get auditLogActionStickerUpdate => 'Naklejka zaktualizowana';

  @override
  String get auditLogActionStickerDelete => 'Naklejka usunięta';

  @override
  String get auditLogActionMessageDelete => 'Wiadomość usunięta';

  @override
  String get auditLogActionMessageBulkDelete => 'Wiadomości usunięte';

  @override
  String get auditLogActionMessagePin => 'Wiadomość przypięta';

  @override
  String get auditLogActionMessageUnpin => 'Wiadomość odpięta';

  @override
  String auditLogSummaryGuildUpdate(String actor) {
    return '$actor zaktualizował/a ustawienia społeczności.';
  }

  @override
  String auditLogSummaryChannelCreate(String actor, String target) {
    return '$actor utworzył/a kanał $target.';
  }

  @override
  String auditLogSummaryChannelUpdate(String actor, String target) {
    return '$actor zaktualizował/a kanał $target.';
  }

  @override
  String auditLogSummaryChannelDelete(String actor, String target) {
    return '$actor usunął/a kanał $target.';
  }

  @override
  String auditLogSummaryThreadCreate(String actor, String target) {
    return '$actor rozpoczął/a wątek $target.';
  }

  @override
  String auditLogSummaryThreadUpdate(String actor, String target) {
    return '$actor zaktualizował/a wątek $target.';
  }

  @override
  String auditLogSummaryThreadDelete(String actor, String target) {
    return '$actor usunął/a wątek $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreate(String actor, String target) {
    return '$actor dodał/a uprawnienia kanału dla $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor dodał/a uprawnienia kanału dla $target na kanale $channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdate(String actor, String target) {
    return '$actor zaktualizował/a uprawnienia kanału dla $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor zaktualizował/a uprawnienia kanału dla $target na kanale $channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteDelete(String actor, String target) {
    return '$actor usunął/a uprawnienia kanału dla $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteDeleteInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor usunął/a uprawnienia kanału dla $target na kanale $channel.';
  }

  @override
  String auditLogSummaryMemberKick(String actor, String target) {
    return '$actor wyrzucił/a $target.';
  }

  @override
  String auditLogSummaryMemberBanAdd(String actor, String target) {
    return '$actor zbanował/a $target.';
  }

  @override
  String auditLogSummaryMemberBanRemove(String actor, String target) {
    return '$actor odblokował/a $target.';
  }

  @override
  String auditLogSummaryMemberUpdate(String actor, String target) {
    return '$actor zaktualizował/a $target.';
  }

  @override
  String auditLogSummaryMemberRoleUpdate(String actor, String target) {
    return '$actor zaktualizował/a role dla $target.';
  }

  @override
  String auditLogSummaryMemberPrune(String actor) {
    return '$actor usunął/a nieaktywnych członków.';
  }

  @override
  String auditLogSummaryMemberPruneDays(String actor, int days) {
    return '$actor usunął/a członków nieaktywnych od $days dni.';
  }

  @override
  String auditLogSummaryMemberMove(String actor, String target) {
    return '$actor przeniósł/a $target na inny kanał głosowy.';
  }

  @override
  String auditLogSummaryMemberMoveToChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor przeniósł/a $target na kanał $channel.';
  }

  @override
  String auditLogSummaryMemberDisconnect(String actor, String target) {
    return '$actor rozłączył/a $target z kanału głosowego.';
  }

  @override
  String auditLogSummaryBotAdd(String actor, String target) {
    return '$actor dodał/a bota $target.';
  }

  @override
  String auditLogSummaryRoleCreate(String actor, String target) {
    return '$actor utworzył/a rolę $target.';
  }

  @override
  String auditLogSummaryRoleUpdate(String actor, String target) {
    return '$actor zaktualizował/a rolę $target.';
  }

  @override
  String auditLogSummaryRoleDelete(String actor, String target) {
    return '$actor usunął/a rolę $target.';
  }

  @override
  String auditLogSummaryInviteCreate(String actor, String target) {
    return '$actor utworzył/a zaproszenie $target.';
  }

  @override
  String auditLogSummaryInviteCreateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor utworzył/a zaproszenie $target na kanał $channel.';
  }

  @override
  String auditLogSummaryInviteUpdate(String actor, String target) {
    return '$actor zaktualizował/a zaproszenie $target.';
  }

  @override
  String auditLogSummaryInviteUpdateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor zaktualizował/a zaproszenie $target na kanał $channel.';
  }

  @override
  String auditLogSummaryInviteDelete(String actor, String target) {
    return '$actor usunął/a zaproszenie $target.';
  }

  @override
  String auditLogSummaryInviteDeleteForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor usunął/a zaproszenie $target na kanał $channel.';
  }

  @override
  String auditLogSummaryWebhookCreate(String actor, String target) {
    return '$actor utworzył/a webhook $target.';
  }

  @override
  String auditLogSummaryWebhookUpdate(String actor, String target) {
    return '$actor zaktualizował/a webhook $target.';
  }

  @override
  String auditLogSummaryWebhookDelete(String actor, String target) {
    return '$actor usunął/a webhook $target.';
  }

  @override
  String auditLogSummaryEmojiCreate(String actor, String target) {
    return '$actor dodał emotikonę $target.';
  }

  @override
  String auditLogSummaryEmojiUpdate(String actor, String target) {
    return '$actor zaktualizował emotikonę $target.';
  }

  @override
  String auditLogSummaryEmojiDelete(String actor, String target) {
    return '$actor usunął emotikonę $target.';
  }

  @override
  String auditLogSummaryStickerCreate(String actor, String target) {
    return '$actor dodał naklejkę $target.';
  }

  @override
  String auditLogSummaryStickerUpdate(String actor, String target) {
    return '$actor zaktualizował naklejkę $target.';
  }

  @override
  String auditLogSummaryStickerDelete(String actor, String target) {
    return '$actor usunął naklejkę $target.';
  }

  @override
  String auditLogSummaryMessageDelete(String actor) {
    return '$actor usunął wiadomość.';
  }

  @override
  String auditLogSummaryMessageDeleteInChannel(String actor, String channel) {
    return '$actor usunął wiadomość na kanale $channel.';
  }

  @override
  String auditLogSummaryMessageBulkDelete(String actor) {
    return '$actor usunął wiele wiadomości.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCount(String actor, int count) {
    return '$actor usunął $count wiadomości.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteInChannel(
    String actor,
    String channel,
  ) {
    return '$actor usunął wiele wiadomości na kanale $channel.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCountInChannel(
    String actor,
    int count,
    String channel,
  ) {
    return '$actor usunął $count wiadomości na kanale $channel.';
  }

  @override
  String auditLogSummaryMessagePin(String actor) {
    return '$actor przypiął wiadomość.';
  }

  @override
  String auditLogSummaryMessagePinInChannel(String actor, String channel) {
    return '$actor przypiął wiadomość na kanale $channel.';
  }

  @override
  String auditLogSummaryMessageUnpin(String actor) {
    return '$actor odpiął wiadomość.';
  }

  @override
  String auditLogSummaryMessageUnpinInChannel(String actor, String channel) {
    return '$actor odpiął wiadomość na kanale $channel.';
  }

  @override
  String auditLogSummaryDefault(String actor, String target) {
    return '$actor wykonał akcję audytu na $target.';
  }

  @override
  String auditLogChangeUpdatedFromTo(
    String field,
    String oldValue,
    String newValue,
  ) {
    return 'Zaktualizowano $field z $oldValue na $newValue.';
  }

  @override
  String auditLogChangeSetTo(String field, String newValue) {
    return 'Ustawiono $field na $newValue.';
  }

  @override
  String auditLogChangeCleared(String field, String oldValue) {
    return 'Usunięto $field (było $oldValue).';
  }

  @override
  String auditLogChangeUpdated(String field) {
    return 'Zaktualizowano $field.';
  }

  @override
  String auditLogChangeRenamedCommunity(String name) {
    return 'Zmieniono nazwę społeczności na $name.';
  }

  @override
  String get auditLogChangeUpdatedCommunityIcon =>
      'Zaktualizowano ikonę społeczności.';

  @override
  String get auditLogChangePausedInvites => 'Wstrzymano zaproszenia.';

  @override
  String get auditLogChangeResumedInvites => 'Wznowiono zaproszenia.';

  @override
  String get auditLogChangeTurnedOnDetachedBanner =>
      'Włączono odłączony baner.';

  @override
  String get auditLogChangeTurnedOffDetachedBanner =>
      'Wyłączono odłączony baner.';

  @override
  String get auditLogChangeAllowedFlexibleChannelNames =>
      'Zezwolono na elastyczne nazwy kanałów tekstowych.';

  @override
  String get auditLogChangeDisallowedFlexibleChannelNames =>
      'Przestano zezwalać na elastyczne nazwy kanałów tekstowych.';

  @override
  String get auditLogChangeHidOwnerCrown =>
      'Ukryto koronę właściciela społeczności.';

  @override
  String get auditLogChangeShowedOwnerCrown =>
      'Przestano ukrywać koronę właściciela społeczności.';

  @override
  String get auditLogChangeAllowedEmojiCloning =>
      'Zezwolono innym na klonowanie emoji tej społeczności.';

  @override
  String get auditLogChangeStoppedEmojiCloning =>
      'Przestano zezwalać innym na klonowanie emoji tej społeczności.';

  @override
  String get auditLogChangeAllowedStickerCloning =>
      'Zezwolono innym na klonowanie naklejek tej społeczności.';

  @override
  String get auditLogChangeStoppedStickerCloning =>
      'Przestano zezwalać innym na klonowanie naklejek tej społeczności.';

  @override
  String auditLogChangeRenamedChannel(String name) {
    return 'Zmieniono nazwę kanału na $name.';
  }

  @override
  String get auditLogChangeClearedTopic => 'Usunięto temat.';

  @override
  String auditLogChangeUpdatedTopic(String topic) {
    return 'Zaktualizowano temat do $topic.';
  }

  @override
  String get auditLogChangeEnabledMatureContent =>
      'Włączono treści dla dorosłych.';

  @override
  String get auditLogChangeDisabledMatureContent =>
      'Wyłączono treści dla dorosłych.';

  @override
  String auditLogChangeSetNickname(String nickname) {
    return 'Ustawiono pseudonim na $nickname.';
  }

  @override
  String auditLogChangeRemovedNickname(String nickname) {
    return 'Usunięto pseudonim $nickname.';
  }

  @override
  String get auditLogChangeMutedMember => 'Wyciszono członka.';

  @override
  String get auditLogChangeUnmutedMember => 'Od-wyciszono członka.';

  @override
  String get auditLogChangeDeafenedMember => 'Wyłączono dźwięk członkowi.';

  @override
  String get auditLogChangeUndeafenedMember => 'Włączono dźwięk członkowi.';

  @override
  String auditLogChangeAddedRoles(String roles) {
    return 'Dodano $roles.';
  }

  @override
  String auditLogChangeRemovedRoles(String roles) {
    return 'Usunięto $roles.';
  }

  @override
  String auditLogChangeRoleEmojiSet(String emoji) {
    return 'Ustawiono ikonę roli na $emoji';
  }

  @override
  String auditLogChangeRoleEmojiChanged(String oldEmoji, String newEmoji) {
    return 'Zmieniono ikonę roli z $oldEmoji na $newEmoji';
  }

  @override
  String get auditLogChangeRoleEmojiRemoved => 'Usunięto ikonę roli';

  @override
  String get auditLogChangeRoleIconSet => 'Ustawiono niestandardową ikonę roli';

  @override
  String get auditLogChangeRoleIconChanged =>
      'Zmieniono niestandardową ikonę roli';

  @override
  String get auditLogChangeRoleIconRemoved =>
      'Usunięto niestandardową ikonę roli';

  @override
  String auditLogOptionChannel(String value) {
    return 'Kanał: $value.';
  }

  @override
  String auditLogOptionMessage(String value) {
    return 'Wiadomość: $value.';
  }

  @override
  String auditLogOptionInvitedBy(String value) {
    return 'Zaproszony przez $value.';
  }

  @override
  String auditLogOptionDeletedMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Usunięto $count wiadomości.',
      one: 'Usunięto $count wiadomość.',
    );
    return '$_temp0';
  }

  @override
  String auditLogOptionRemovedMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Usunięto $count członków.',
      one: 'Usunięto $count członka.',
    );
    return '$_temp0';
  }

  @override
  String get auditLogOptionInviteNeverExpires =>
      'To zaproszenie nigdy nie wygasa.';

  @override
  String get auditLogOptionTemporaryMembership =>
      'Przyznaje tymczasowe członkostwo.';

  @override
  String get auditLogOptionPermanentMembership =>
      'Przyznaje stałe członkostwo.';

  @override
  String get guildSettingsWebhooksDescription =>
      'Wyświetlaj wszystkie webhooki skonfigurowane w społeczności i zarządzaj nimi.';

  @override
  String get guildSettingsWebhooksEmpty => 'Brak webhooków';

  @override
  String guildSettingsWebhooksEmptyDescription(String channelSettingsPath) {
    return 'Ta społeczność nie ma jeszcze żadnych webhooków. Utwórz jeden, przechodząc do $channelSettingsPath.';
  }

  @override
  String guildSettingsWebhooksPermissionRequired(String permission) {
    return 'Potrzebujesz uprawnienia „$permission”, aby wyświetlać i edytować webhooki dla tej społeczności.';
  }

  @override
  String get guildSettingsWebhooksLoadFailedTitle =>
      'Nie udało się załadować webhooków';

  @override
  String get guildSettingsWebhooksLoadFailedDescription =>
      'Wystąpił błąd podczas ładowania webhooków. Spróbuj ponownie.';

  @override
  String get guildSettingsWebhooksUpdated => 'Zaktualizowano webhooki';

  @override
  String get guildSettingsWebhooksUpdateFailed =>
      'Nie udało się zaktualizować webhooków';

  @override
  String get guildSettingsUnknownChannel => 'Nieznany kanał';

  @override
  String get guildSettingsCopiedUrl => 'URL skopiowany do schowka';

  @override
  String get guildSettingsDiscoveryDescription =>
      'Umieść swoją społeczność w sekcji „Odkrywaj”, aby inni mogli ją znaleźć i dołączyć.';

  @override
  String get guildSettingsDiscoveryNotEnoughMembersTitle => 'Za mało członków';

  @override
  String guildSettingsDiscoveryNotEligible(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count członka',
      many: '$count członków',
      few: '$count członków',
      one: '$count członka',
    );
    return 'Twoja społeczność musi mieć co najmniej $_temp0, zanim będzie mogła pojawić się w sekcji „Odkrywaj”.';
  }

  @override
  String get guildSettingsDiscoveryStatusLabel => 'Status:';

  @override
  String get guildSettingsDiscoveryStatusPending => 'Oczekujące';

  @override
  String get guildSettingsDiscoveryStatusApproved => 'Zatwierdzone';

  @override
  String get guildSettingsDiscoveryStatusRejected => 'Odrzucone';

  @override
  String get guildSettingsDiscoveryStatusRemoved => 'Usunięto';

  @override
  String guildSettingsDiscoveryReason(String reason) {
    return 'Powód: $reason';
  }

  @override
  String get guildSettingsDiscoveryApprovedInfo =>
      'Twoja społeczność jest widoczna w sekcji „Odkrywaj”. Poniżej możesz zaktualizować szczegóły wpisu lub go wycofać, aby usunąć społeczność z tej sekcji.';

  @override
  String get guildSettingsDiscoveryPendingInfo =>
      'Twoje zgłoszenie oczekuje na rozpatrzenie. Nadal możesz zaktualizować szczegóły wpisu lub wycofać zgłoszenie.';

  @override
  String get guildSettingsDiscoveryCategory => 'Kategoria';

  @override
  String get guildSettingsDiscoveryCategoryHelp =>
      'Wybierz kategorię, która najlepiej opisuje Twoją społeczność. Możesz to zmienić w dowolnym momencie.';

  @override
  String get guildSettingsDiscoveryPrimaryLanguage => 'Język podstawowy';

  @override
  String get guildSettingsDiscoveryPrimaryLanguageHelp =>
      'Język używany przez większość Twojej społeczności. Służy do filtrowania wyników w sekcji „Odkrywaj”.';

  @override
  String get guildSettingsDiscoveryDescriptionField => 'Opis';

  @override
  String get guildSettingsDiscoveryDescriptionPlaceholder =>
      'Opisz tematykę swojej społeczności';

  @override
  String get guildSettingsDiscoveryDescriptionRequired => 'Opis jest wymagany.';

  @override
  String guildSettingsDiscoveryDescriptionMinLength(int minLength) {
    return 'Opis musi mieć co najmniej $minLength znaków.';
  }

  @override
  String guildSettingsDiscoveryDescriptionMaxLength(int maxLength) {
    return 'Opis musi mieć maksymalnie $maxLength znaków.';
  }

  @override
  String get guildSettingsDiscoveryTags => 'Własne tagi';

  @override
  String guildSettingsDiscoveryTagsHelp(int maxTags) {
    return 'Tagi pomagają innym znaleźć Twoją społeczność. Możesz dodać ich maksymalnie $maxTags, a pojawiają się, gdy ktoś szuka w sekcji „Odkrywaj”.';
  }

  @override
  String get guildSettingsDiscoveryTagsHint => 'Dodaj tag i naciśnij Enter';

  @override
  String get guildSettingsDiscoveryAddTag => 'Dodaj';

  @override
  String guildSettingsDiscoveryRemoveTag(String tag) {
    return 'Usuń tag $tag';
  }

  @override
  String get guildSettingsDiscoveryTagErrorTitle => 'Nie udało się dodać tagu';

  @override
  String guildSettingsDiscoveryTagRequirements(int maxLength) {
    return 'Tagi muszą mieć od 2 do $maxLength znaków alfanumerycznych.';
  }

  @override
  String guildSettingsDiscoveryTagLimit(int maxTags) {
    return 'Maksymalna liczba tagów, które możesz dodać: $maxTags.';
  }

  @override
  String get guildSettingsDiscoveryApply => 'Zastosuj';

  @override
  String get guildSettingsDiscoverySave => 'Zapisz';

  @override
  String get guildSettingsDiscoveryWithdraw => 'Wycofaj';

  @override
  String get guildSettingsDiscoveryApplicationSent =>
      'Wysłano zgłoszenie do sekcji „Odkrywaj”';

  @override
  String get guildSettingsDiscoveryListingUpdated =>
      'Zaktualizowano wpis w sekcji „Odkrywaj”';

  @override
  String get guildSettingsDiscoveryApplicationWithdrawn =>
      'Wycofano zgłoszenie do sekcji „Odkrywaj”';

  @override
  String get guildSettingsDiscoveryWithdrawErrorTitle =>
      'Nie udało się wycofać zgłoszenia';

  @override
  String get guildSettingsDiscoveryWithdrawErrorDescription =>
      'Spróbuj ponownie za chwilę.';

  @override
  String get guildSettingsMembersSearchHint =>
      'Szukaj po nazwie użytkownika lub ID';

  @override
  String guildSettingsMembersResultsTitle(int count) {
    return '$count członków';
  }

  @override
  String get guildMembersRecentTitle => 'Ostatni członkowie';

  @override
  String guildMembersShowingCount(int displayedCount, int totalCount) {
    return 'Wyświetlono $displayedCount z $totalCount wszystkich członków';
  }

  @override
  String get guildMembersSort => 'Sortuj';

  @override
  String get guildSettingsMembersSortNewest => 'Najpierw najnowsze';

  @override
  String get guildMembersSortOldest => 'Od najstarszych';

  @override
  String get guildMembersColumnName => 'Nazwa';

  @override
  String get guildMembersColumnMemberSince => 'Członek od';

  @override
  String guildMembersColumnJoinedProduct(String productName) {
    return 'Dołączenie do $productName';
  }

  @override
  String get guildMembersColumnJoinMethod => 'Metoda dołączenia';

  @override
  String get guildMembersColumnRoles => 'Role';

  @override
  String get guildMembersFilterMemberSince => 'Filtruj według daty dołączenia';

  @override
  String get guildMembersFilterJoinedProduct =>
      'Filtruj według daty utworzenia konta';

  @override
  String get guildMembersFilterJoinMethod => 'Filtruj według metody dołączenia';

  @override
  String get guildMembersFilterRoles => 'Filtruj według ról';

  @override
  String get guildMembersFilterAll => 'Wszystkie';

  @override
  String get guildMembersFilterPast1Hour => 'Ostatnia godzina';

  @override
  String get guildMembersFilterPast24Hours => 'Ostatnie 24 godziny';

  @override
  String get guildMembersFilterPast7Days => 'Ostatnie 7 dni';

  @override
  String get guildMembersFilterPast2Weeks => 'Ostatnie 2 tygodnie';

  @override
  String get guildMembersFilterPast3Weeks => 'Ostatnie 3 tygodnie';

  @override
  String get guildMembersFilterPast4Weeks => 'Ostatnie 4 tygodnie';

  @override
  String get guildMembersFilterPast3Months => 'Ostatnie 3 miesiące';

  @override
  String get guildMembersFilterCustomRange => 'Zakres niestandardowy...';

  @override
  String get guildMembersDateRangeTitle => 'Niestandardowy zakres dat';

  @override
  String get guildMembersDateAfter => 'Po dacie';

  @override
  String get guildMembersDateBefore => 'Przed datą';

  @override
  String get guildMembersClearAll => 'Wyczyść wszystko';

  @override
  String get guildMembersRowsPerPage => 'Wiersze na stronę';

  @override
  String get guildMembersEmptySearch => 'Nikt nie pasuje do tego wyszukiwania.';

  @override
  String get guildMembersLoadError =>
      'Wystąpił błąd podczas ładowania członków. Spróbuj ponownie później.';

  @override
  String get guildMembersIndexing => 'Indeksowanie członków…';

  @override
  String get guildMembersJoinSourceCreator => 'Twórca społeczności';

  @override
  String get guildMembersJoinSourceInvite => 'Zaproś';

  @override
  String guildMembersJoinSourceInviteCode(String code) {
    return 'Zaproś ($code)';
  }

  @override
  String guildMembersJoinSourceInvitedBy(String name) {
    return 'Zaproszony przez $name';
  }

  @override
  String get guildMembersJoinSourceVanityUrl => 'Niestandardowy adres URL';

  @override
  String get guildMembersJoinSourceBotInvite => 'Zaproszenie bota';

  @override
  String get guildMembersJoinSourcePlatformAdmin => 'Administrator platformy';

  @override
  String get guildMembersJoinSourceDiscovery => 'Odkrywaj';

  @override
  String get guildMembersJoinMethodUnknown => 'Nieznany';

  @override
  String get guildMembersCommunityOwner => 'Właściciel społeczności';

  @override
  String get guildMembersViewAllRoles => 'Wyświetl wszystkie role';

  @override
  String get guildMembersJoinedJustNow => 'Przed chwilą';

  @override
  String guildMembersJoinedMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minut temu',
      one: '1 minutę temu',
    );
    return '$_temp0';
  }

  @override
  String guildMembersJoinedHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count godzin temu',
      one: '1 godzinę temu',
    );
    return '$_temp0';
  }

  @override
  String get guildMembersChannelListLabel => 'Członkowie';

  @override
  String get guildSettingsInvitesTitle => 'Zaproszenia';

  @override
  String get guildSettingsInvitesDescription =>
      'Wyświetl wszystkie zaproszenia do tej społeczności. Aby utworzyć nowe zaproszenie, przejdź do kanału i użyj przycisku zaproszenia.';

  @override
  String get guildSettingsInvitesEmpty => 'Brak linków z zaproszeniami';

  @override
  String get guildSettingsInvitesEmptyDescription =>
      'Ta społeczność nie ma jeszcze żadnych linków z zaproszeniami. Przejdź do kanału i utwórz zaproszenie, aby zaprosić osoby.';

  @override
  String get guildSettingsInvitesLoadFailedTitle =>
      'Nie udało się wczytać zaproszeń';

  @override
  String get guildSettingsInvitesLoadFailedDescription =>
      'Wystąpił błąd podczas ładowania zaproszeń. Spróbuj ponownie.';

  @override
  String get guildSettingsInvitesTryAgain => 'Spróbuj ponownie';

  @override
  String get guildSettingsInvitesShowCreatedDate =>
      'Pokaż datę utworzenia zamiast daty ważności';

  @override
  String get guildSettingsInvitesPauseInvites => 'Wstrzymaj zaproszenia';

  @override
  String get guildSettingsInvitesEnableInvites => 'Włącz zaproszenia';

  @override
  String get guildSettingsInvitesPauseForCommunityTitle =>
      'Wstrzymaj zaproszenia do tej społeczności';

  @override
  String get guildSettingsInvitesEnableForCommunityTitle =>
      'Włącz zaproszenia dla tej społeczności';

  @override
  String get guildSettingsInvitesPauseConfirmDescription =>
      'Wstrzymać zaproszenia? Nowi użytkownicy nie będą mogli dołączyć przez linki z zaproszeniami, dopóki ich ponownie nie włączysz. Nie wpłynie to na obecnych członków.';

  @override
  String get guildSettingsInvitesEnableConfirmDescription =>
      'Włączyć zaproszenia? Użytkownicy będą mogli ponownie dołączać do tej społeczności za pomocą linków z zaproszeniami.';

  @override
  String get guildSettingsInvitesPause => 'Wstrzymaj';

  @override
  String get guildSettingsInvitesPausedForCommunity =>
      'Zaproszenia do tej społeczności są wstrzymane.';

  @override
  String guildSettingsInvitesPausedBecauseRaid(String productName) {
    return 'Zaproszenia są wstrzymane, ponieważ $productName wykrył potencjalny nalot. Nowi użytkownicy nie mogą teraz dołączyć.';
  }

  @override
  String get guildSettingsInvitesLabelInviter => 'Zapraszający:';

  @override
  String get guildSettingsInvitesLabelChannel => 'Kanał:';

  @override
  String get guildSettingsInvitesLabelCode => 'Kod:';

  @override
  String get guildSettingsInvitesLabelUses => 'Użycia:';

  @override
  String get guildSettingsInvitesLabelCreated => 'Utworzono:';

  @override
  String get guildSettingsInvitesLabelExpires => 'Wygasa:';

  @override
  String get guildSettingsInvitesUnknown => 'Nieznany';

  @override
  String get guildSettingsInvitesNoCategory => 'Bez kategorii';

  @override
  String get guildSettingsInvitesExpired => 'Wygasło';

  @override
  String get guildSettingsInvitesNever => 'Nigdy';

  @override
  String get guildSettingsInvitesCopyLink => 'Kopiuj link z zaproszeniem';

  @override
  String get guildSettingsInvitesRevoke => 'Anuluj zaproszenie';

  @override
  String get guildSettingsInvitesRevokeFailedTitle =>
      'Nie udało się odwołać zaproszenia';

  @override
  String get guildSettingsInvitesRevokeFailedDescription =>
      'Link może nadal działać. Spróbuj ponownie za chwilę.';

  @override
  String get guildSettingsBansDescription =>
      'Wyświetlaj zbanowanych użytkowników i zarządzaj nimi.';

  @override
  String get guildSettingsBansSearchHint => 'Szukaj zbanowanych';

  @override
  String get guildSettingsBansEmpty => 'Brak zbanowanych użytkowników.';

  @override
  String get guildSettingsBanExpiresLabel => 'Wygasa';

  @override
  String get guildSettingsBansNoSearchResults =>
      'Nie znaleziono banów pasujących do wyszukiwania.';

  @override
  String get guildSettingsBanDetailsTitle => 'Szczegóły bana';

  @override
  String get guildSettingsBanViewDetails => 'Wyświetl szczegóły';

  @override
  String get guildSettingsBannedOn => 'Zbanowano';

  @override
  String get guildSettingsBannedBy => 'Zbanowany przez';

  @override
  String get guildSettingsRevokeBanTitle => 'Cofnij bana';

  @override
  String guildSettingsRevokeBanDescription(String displayName) {
    return 'Czy na pewno chcesz cofnąć bana dla $displayName? Będzie mógł ponownie dołączyć do społeczności.';
  }

  @override
  String guildSettingsRevokeBanSuccess(String displayName) {
    return 'Cofnięto bana dla $displayName';
  }

  @override
  String get guildSettingsCommunitySettings => 'Ustawienia społeczności';

  @override
  String get guildSettingsDeleteCommunity => 'Usuń społeczność';

  @override
  String get guildSettingsDeleteCommunityConfirm =>
      'Czy na pewno chcesz usunąć tę społeczność? Tej operacji nie można cofnąć. Wszystkie kanały, wiadomości i ustawienia zostaną trwale usunięte.';

  @override
  String get guildSettingsCommunityDeleted => 'Społeczność usunięta';

  @override
  String get guildSettingsDeleteCommunityFailed =>
      'Nie udało się usunąć tej społeczności';

  @override
  String get guildSettingsCategoryExpressions => 'Wyrażenia';

  @override
  String get guildSettingsCategoryCommunity => 'Społeczność';

  @override
  String get guildSettingsCategoryIntegrations => 'Integracje';

  @override
  String get guildSettingsCategoryPeople => 'Osoby';

  @override
  String get guildSettingsOverviewBrandingTitle => 'Identyfikacja wizualna';

  @override
  String get guildSettingsOverviewBrandingDescription =>
      'Zaktualizuj swój ikonę, nazwę, baner i tło zaproszenia';

  @override
  String get guildSettingsOverviewBannerUpload => 'Prześlij baner';

  @override
  String get guildSettingsOverviewIdleTitle => 'Ustawienia nieaktywności';

  @override
  String get guildSettingsOverviewIdleDescription =>
      'Skonfiguruj kanał AFK i limit czasu';

  @override
  String get guildSettingsOverviewSystemTitle => 'System i powitanie';

  @override
  String get guildSettingsOverviewSystemDescription =>
      'Wybierz miejsce docelowe dla wiadomości systemowych i powitalnych';

  @override
  String get guildSettingsOverviewNotificationsTitle =>
      'Domyślne powiadomienia';

  @override
  String get guildSettingsOverviewNotificationsLargeGuild =>
      'Społeczności liczące ponad 250 osób mają wymuszone ustawienie „tylko wzmianki”. Twoje pierwotne ustawienie zostanie zachowane i przywrócone, jeśli liczba członków społeczności spadnie poniżej 250.';

  @override
  String get guildSettingsOverviewFlexibleNames =>
      'Zezwalaj na elastyczne nazwy kanałów tekstowych';

  @override
  String get guildSettingsOverviewHideOwnerCrown =>
      'Ukryj koronę właściciela społeczności';

  @override
  String get guildSettingsOverviewDetachedBanner => 'Odłączony baner';

  @override
  String get guildSettingsOverviewDetachedBannerHint =>
      'Wyświetla baner w osobnej sekcji pod nagłówkiem społeczności.';

  @override
  String get guildSettingsOverviewUploadIcon => 'Prześlij ikonę';

  @override
  String get guildSettingsOverviewRemoveImage => 'Usuń';

  @override
  String get guildSettingsOverviewSplashTitle => 'Tło zaproszenia';

  @override
  String get guildSettingsOverviewEmbedSplashTitle =>
      'Tło podglądu zaproszenia na czacie';

  @override
  String get guildSettingsOverviewUploadBackground => 'Prześlij tło';

  @override
  String get guildSettingsOverviewNoCommunityBanner =>
      'Brak baneru społeczności';

  @override
  String get guildSettingsOverviewNoInviteBackground => 'Brak tła zaproszenia';

  @override
  String get guildSettingsOverviewInvitePreviewTitle => 'Podgląd';

  @override
  String get guildSettingsOverviewInvitePreviewHint =>
      'Zobacz, jak Twoje zaproszenie wygląda dla odwiedzających.';

  @override
  String get guildSettingsOverviewTextChannelNamesTitle =>
      'Nazwy kanałów tekstowych';

  @override
  String get guildSettingsOverviewOwnerCrownTitle =>
      'Korona właściciela społeczności';

  @override
  String get guildSettingsOverviewOwnerCrownDescription =>
      'Skonfiguruj, czy ikona korony jest wyświetlana obok właściciela społeczności';

  @override
  String get guildSettingsSplashCardAlignment => 'Wyrównanie karty';

  @override
  String get guildSettingsSplashAlignmentCenter => 'Wyśrodkuj';

  @override
  String get guildSettingsSplashAlignmentLeft => 'Do lewej';

  @override
  String get guildSettingsSplashAlignmentRight => 'Do prawej';

  @override
  String get guildSettingsSplashAlignmentHint =>
      'Dotyczy tylko szerokich ekranów.';

  @override
  String get permissionReadMessageHistory => 'Czytanie historii wiadomości';

  @override
  String guildSettingsOverviewMessageHistoryTitle(String permission) {
    return 'Zmień to, co mogą widzieć użytkownicy bez uprawnienia „$permission”';
  }

  @override
  String guildSettingsOverviewMessageHistoryDescription(String permission) {
    return 'Użyj dedykowanego okna, aby ustawić datę graniczną historii wiadomości dla członków, którzy nie mają uprawnienia $permission.';
  }

  @override
  String get guildSettingsOverviewMessageHistoryOpen =>
      'Otwórz ustawienia progu historii wiadomości';

  @override
  String get guildSettingsMessageHistoryThresholdTitle =>
      'Próg historii wiadomości';

  @override
  String get guildSettingsMessageHistoryThresholdEnable =>
      'Włącz próg historii wiadomości';

  @override
  String get guildSettingsMessageHistoryThresholdDate => 'Data graniczna';

  @override
  String get guildSettingsMessageHistoryThresholdDateHint =>
      'Członkowie bez uprawnienia „Czytaj historię wiadomości” mogą przeglądać wiadomości wysłane po tej dacie.';

  @override
  String get guildSettingsMessageHistoryThresholdUpdated =>
      'Próg historii wiadomości zaktualizowany';

  @override
  String get guildSettingsOverviewFlexibleNamesHint =>
      'Zezwalaj na wielkie litery i spacje w nazwach kanałów tekstowych. Wyłączenie ogranicza nazwy do małych liter z łącznikami i podkreśleniami.';

  @override
  String get guildSettingsOverviewHideOwnerCrownHint =>
      'Ukrywa ikonę korony obok właściciela społeczności na wszystkich ekranach.';

  @override
  String get guildSettingsAnimatedIconRequiresFeature =>
      'Animowane ikony wymagają funkcji społeczności „Animowana ikona”.';

  @override
  String get guildSettingsAnimatedBannerRequiresFeature =>
      'Animowane grafiki nagłówka wymagają funkcji społeczności „Animowana grafika nagłówka”.';

  @override
  String get guildSettingsAfkChannel => 'Kanał AFK / nieaktywności';

  @override
  String get guildSettingsAfkChannelHint =>
      'Przenieś członków do tego kanału, gdy są AFK.';

  @override
  String get guildSettingsNoAfkChannel => 'Brak kanału AFK';

  @override
  String get guildSettingsAfkTimeout => 'Limit czasu bezczynności';

  @override
  String get guildSettingsAfkTimeout1Min => '1 minuta';

  @override
  String get guildSettingsAfkTimeout5Min => '5 minut';

  @override
  String get guildSettingsAfkTimeout15Min => '15 minut';

  @override
  String get guildSettingsAfkTimeout30Min => '30 minut';

  @override
  String get guildSettingsAfkTimeout1Hour => '1 godzina';

  @override
  String guildSettingsAfkTimeoutSeconds(int seconds) {
    return '$seconds sekund';
  }

  @override
  String get guildSettingsSystemChannel => 'Kanał docelowy';

  @override
  String get guildSettingsSystemChannelHint =>
      'Wiadomości powitalne i systemowe pojawią się tutaj.';

  @override
  String get guildSettingsNoSystemChannel => 'Brak kanału systemowego';

  @override
  String get guildSettingsHideJoinMessages => 'Ukryj wiadomości o dołączeniu';

  @override
  String get guildSettingsHideJoinMessagesHint =>
      'Ukrywa wiadomości o dołączeniu na kanale docelowym.';

  @override
  String get guildSettingsDefaultNotifications =>
      'Domyślne ustawienia powiadomień';

  @override
  String get guildSettingsNotificationsAll => 'Wszystkie wiadomości';

  @override
  String get guildSettingsNotificationsAllDescription =>
      'Powiadamiaj o wszystkich wiadomościach';

  @override
  String get guildSettingsNotificationsMentions => 'Tylko wzmianki';

  @override
  String get guildSettingsNotificationsMentionsDescription =>
      'Powiadamiaj tylko o wzmiankach';

  @override
  String get guildSettingsOverviewSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Maks. 10 MB. Minimum: 960×540px (16:9)';

  @override
  String get guildSettingsOverviewEmbedSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Maks. 10 MB. Minimum: 960×540px (16:9). Wyświetlane w osadzeniach zaproszeń na czacie.';

  @override
  String get guildSettingsModerationContentFilterTitle => 'Filtrowanie treści';

  @override
  String get guildSettingsModerationContentFilterDescription =>
      'Automatycznie sprawdzaj wiadomości pod kątem treści o jednoznacznie seksualnym charakterze w kanałach nieoznaczonych jako przeznaczone dla dorosłych.';

  @override
  String get guildSettingsModerationContentFilterDiscoveryNote =>
      'Społeczności widoczne w sekcji „Odkrywaj” muszą skanować wiadomości wszystkich członków. Nie możesz zmienić tego ustawienia, dopóki Twoja społeczność jest widoczna w sekcji „Odkrywaj”.';

  @override
  String get guildSettingsContentFilterOff => 'Wyłączone';

  @override
  String get guildSettingsContentFilterOffDescription =>
      'Pozwól społeczności na samodzielną moderację';

  @override
  String get guildSettingsContentFilterNoRole => 'Filtruj członków bez ról';

  @override
  String get guildSettingsContentFilterNoRoleDescription =>
      'Sugerowane dla większości społeczności';

  @override
  String get guildSettingsContentFilterAll => 'Filtruj wszystkich';

  @override
  String get guildSettingsContentFilterAllDescription =>
      'Maksymalna ochrona dla przestrzeni przyjaznych rodzinie';

  @override
  String get guildSettingsContentWarningToggle => 'Pokaż ostrzeżenie o treści';

  @override
  String get guildSettingsContentWarningToggleDescription =>
      'Przełącza monit o zgodę przed wejściem do dowolnego kanału.';

  @override
  String get guildSettingsContentWarningText => 'Własny tekst ostrzeżenia';

  @override
  String get guildSettingsContentWarningTextPlaceholder =>
      'Zawiera treści wrażliwe.';

  @override
  String get guildSettingsModeration2faTitle => 'Wymóg 2FA';

  @override
  String get guildSettingsModeration2faDescription =>
      'Wymagaj uwierzytelniania dwuskładnikowego od moderatorów, zanim będą mogli banować, wyrzucać, wyciszać lub usuwać wiadomości.';

  @override
  String get guildSettingsModeration2faSwitchLabel =>
      'Wymagaj 2FA dla działań moderacyjnych';

  @override
  String get guildSettingsModeration2faEnableFirstTooltip =>
      'Włącz uwierzytelnianie dwuskładnikowe na swoim koncie, aby zmienić to ustawienie';

  @override
  String get guildSettingsEmojiSearchHint => 'Szukaj emoji';

  @override
  String get guildSettingsEmojiUploadTitle => 'Prześlij emoji';

  @override
  String get guildSettingsEmojiSlotsTitle => 'Miejsca na emoji';

  @override
  String get guildSettingsEmojiDropZone =>
      'Przeciągnij i upuść pliki emoji tutaj';

  @override
  String get guildSettingsEmojiLoadFailed =>
      'Nie udało się załadować emoji. Spróbuj ponownie później.';

  @override
  String get guildSettingsEmojiSearchEmpty =>
      'Nie znaleziono emoji pasujących do wyszukiwania.';

  @override
  String get guildSettingsEmojiSlotsFull =>
      'Osiągnięto maksymalną liczbę emoji. Usuń niektóre istniejące emoji, aby zrobić miejsce.';

  @override
  String guildSettingsEmojiUploadRequirements(String maxSize) {
    return 'Nazwy emoji muszą mieć co najmniej 2 znaki i mogą zawierać litery, cyfry oraz podkreślenia. Pliki emoji muszą mieć rozmiar mniejszy niż $maxSize. Statyczne obrazy są automatycznie skalowane do 128×128 pikseli i kompresowane. Animowane emoji i pliki SVG muszą już mieścić się w limicie.';
  }

  @override
  String get guildSettingsEmojiSomeFailedTitle =>
      'Niektórych emoji nie udało się dodać';

  @override
  String get guildSettingsEmojiRenameTitle => 'Zmień nazwę emoji';

  @override
  String get guildSettingsEmojiRenameHint =>
      '2–32 znaków, litery, cyfry, podkreślenia.';

  @override
  String get guildSettingsEmojiColumnName => 'Nazwa';

  @override
  String get guildSettingsEmojiColumnUploader => 'Przesłane przez';

  @override
  String get guildSettingsEmojiDeleteTitle => 'Usuń emoji';

  @override
  String guildSettingsEmojiDeleteBody(String name) {
    return 'Usunąć :$name:? Nie można tego cofnąć.';
  }

  @override
  String get guildSettingsEmojiPurgeLabel =>
      'Usuń to emoji z magazynu plików i sieci CDN';

  @override
  String get guildSettingsEmojiNameTooShort =>
      'Nazwa emoji musi mieć co najmniej 2 znaki';

  @override
  String get guildSettingsEmojiNameTooLong =>
      'Nazwa emoji może mieć maksymalnie 32 znaki';

  @override
  String get guildSettingsEmojiInvalidNameTitle => 'Nieprawidłowa nazwa emoji';

  @override
  String get guildSettingsEmojiRenameFailedTitle =>
      'Nie udało się zmienić nazwy tego emoji';

  @override
  String get guildSettingsEmojiDeleteFailedTitle =>
      'Nie udało się usunąć tego emoji';

  @override
  String get guildSettingsCloneEmojiTitle =>
      'Zezwól innym na klonowanie Twoich emoji';

  @override
  String get guildSettingsCloneEmojiDescription =>
      'Gdy ta opcja jest włączona, członkowie innych społeczności mogą używać skrótu \"Klonuj\" w aplikacji, aby skopiować Twoje niestandardowe emoji. Nie uniemożliwia im to zapisania obrazu i samodzielnego przesłania go.';

  @override
  String get guildSettingsCloneStickerTitle =>
      'Zezwól innym na klonowanie Twoich naklejek';

  @override
  String get guildSettingsCloneStickerDescription =>
      'Gdy ta opcja jest włączona, członkowie innych społeczności mogą używać w aplikacji skrótu \"Klonuj\" (za pomocą jednego kliknięcia) na Twoich niestandardowych naklejkach. Nie uniemożliwia im to zapisania obrazu i samodzielnego przesłania go.';

  @override
  String guildSettingsClonePermissionHint(String permission) {
    return 'Tylko członkowie z uprawnieniem „$permission” mogą to zmienić.';
  }

  @override
  String get guildSettingsCloneEmojiUpdateFailed =>
      'Nie udało się zaktualizować klonowania emoji';

  @override
  String get guildSettingsCloneStickerUpdateFailed =>
      'Nie udało się zaktualizować klonowania naklejek';

  @override
  String guildSettingsNonAnimatedEmoji(int count) {
    return 'Emotikony nieanimowane ($count)';
  }

  @override
  String guildSettingsAnimatedEmoji(int count) {
    return 'Emotikony animowane ($count)';
  }

  @override
  String get guildSettingsStickersSearchHint => 'Szukaj naklejek';

  @override
  String get guildSettingsStickerSlotsTitle => 'Miejsca na naklejki';

  @override
  String get guildSettingsStickerUploadTitle => 'Prześlij naklejkę';

  @override
  String get guildSettingsStickerDropZone =>
      'Przeciągnij i upuść plik naklejki tutaj (pojedynczo)';

  @override
  String get guildSettingsStickerDensity => 'Gęstość naklejek';

  @override
  String get guildSettingsStickerDensityCozy => 'Wygodny';

  @override
  String get guildSettingsStickerDensityCompact => 'Kompaktowy';

  @override
  String get guildSettingsStickersLoadFailedTitle =>
      'Nie udało się wczytać naklejek';

  @override
  String get guildSettingsStickersLoadFailedBody =>
      'Wystąpił błąd podczas ładowania naklejek. Spróbuj ponownie.';

  @override
  String get guildSettingsStickersSearchEmpty =>
      'Nie znaleziono naklejek pasujących do wyszukiwania.';

  @override
  String get guildSettingsStickerSlotsFull =>
      'Osiągnięto maksymalną liczbę naklejek. Usuń niektóre istniejące naklejki, aby zrobić miejsce.';

  @override
  String guildSettingsStickerUploadRequirements(String maxSize) {
    return 'Naklejki są zapisywane w rozdzielczości 320x320 pikseli i muszą mieć rozmiar mniejszy niż $maxSize. Statyczne obrazy są automatycznie zmieniane do odpowiedniego rozmiaru i kompresowane. Animowane naklejki i pliki SVG muszą już spełniać ten limit.';
  }

  @override
  String get guildSettingsStickerAddTitle => 'Dodaj naklejkę';

  @override
  String get guildSettingsStickerEditTitle => 'Edytuj naklejkę';

  @override
  String get guildSettingsStickerNameLabel => 'Nazwa';

  @override
  String get guildSettingsStickerNameHint => 'Moja wspaniała naklejka';

  @override
  String get guildSettingsStickerDescriptionLabel => 'Opis';

  @override
  String get guildSettingsStickerDescriptionHint => 'Opisz naklejkę';

  @override
  String guildSettingsStickerTagsLabel(int count, int limit) {
    return 'Tagi ($count/$limit)';
  }

  @override
  String get guildSettingsStickerTagHint => 'Dodaj tag';

  @override
  String get guildSettingsStickerTagAdd => 'Dodaj';

  @override
  String get guildSettingsStickerNameRequired => 'Nazwa jest wymagana';

  @override
  String get guildSettingsStickerNameTooShort =>
      'Nazwa musi mieć co najmniej 2 znaki';

  @override
  String get guildSettingsStickerNameTooLong =>
      'Nazwa musi mieć maksymalnie 30 znaków';

  @override
  String get guildSettingsStickerDescriptionTooLong =>
      'Opis musi mieć maksymalnie 500 znaków';

  @override
  String get guildSettingsStickerCreateFailedTitle =>
      'Nie udało się utworzyć tej naklejki';

  @override
  String get guildSettingsStickerDeleteTitle => 'Usuń naklejkę';

  @override
  String guildSettingsStickerDeleteBody(String name) {
    return 'Usunąć „$name”? Tej operacji nie można cofnąć.';
  }

  @override
  String get guildSettingsStickerPurgeLabel =>
      'Usuń tę naklejkę z magazynu plików i sieci CDN';

  @override
  String get guildSettingsStickerDeleteFailedTitle =>
      'Nie udało się usunąć tej naklejki';

  @override
  String guildSettingsWebhooksInfo(String channelSettingsPath) {
    return 'Aby utworzyć webhook, otwórz $channelSettingsPath. Możesz tu nadal edytować i organizować wszystkie istniejące webhooki.';
  }

  @override
  String get guildSettingsBannedUsersTitle => 'Zbanowani użytkownicy';

  @override
  String get guildSettingsInvitesTableInviter => 'Zapraszający';

  @override
  String get guildSettingsInvitesTableChannel => 'Kanał';

  @override
  String get guildSettingsInvitesTableCode => 'Kod';

  @override
  String get guildSettingsInvitesTableUses => 'Użycia';

  @override
  String get guildSettingsInvitesTableCreated => 'Utworzono';

  @override
  String get guildSettingsInvitesTableExpires => 'Wygasa';

  @override
  String get guildSettingsAuditLogFilterUser => 'Filtruj według użytkownika';

  @override
  String get guildSettingsAuditLogFilterAction => 'Filtruj według działania';

  @override
  String get createDm => 'Utwórz rozmowę prywatną';

  @override
  String get createGroupDm => 'Utwórz czat grupowy';

  @override
  String get createDmNewMessage => 'Nowa wiadomość';

  @override
  String get createDmSelectFriends => 'Wybierz znajomych';

  @override
  String get createDmChooseFriendsSubtitle =>
      'Wybierz znajomych, do których chcesz wysłać wiadomość.';

  @override
  String get createDmSearchFriends => 'Szukaj znajomych';

  @override
  String get createDmNoFriendsFound => 'Nie znaleziono znajomych';

  @override
  String get createDmNoFriendsYet => 'Nie masz jeszcze znajomych';

  @override
  String get createDmClaimToStartDms =>
      'Dokończ rejestrację konta, aby rozpoczynać rozmowy prywatne.';

  @override
  String get createDmVerifyToStartDms =>
      'Zweryfikuj swój adres e-mail, aby rozpoczynać rozmowy prywatne.';

  @override
  String get createDmVerifyYourEmail => 'Zweryfikuj swój adres e-mail';

  @override
  String get createDmNewGroup => 'Nowa grupa';

  @override
  String createDmCreateGroupWithRecipient(String userName) {
    return 'Utwórz nową grupę z $userName';
  }

  @override
  String get createDmConfirmNewGroup => 'Potwierdź nową grupę';

  @override
  String get createDmCreateNewGroup => 'Utwórz nową grupę';

  @override
  String createDmRemoveFriend(String displayName) {
    return 'Usuń $displayName';
  }

  @override
  String get createDmDuplicateGroupDescription =>
      'Masz już grupę z tymi użytkownikami. Na pewno chcesz utworzyć nową? To też w porządku!';

  @override
  String get createDmNoActivityYet => 'Brak aktywności';

  @override
  String get createDmSomeUsersCantBeAdded =>
      'Niektórych użytkowników nie można dodać';

  @override
  String get createDmCreateWithoutThem => 'Utwórz bez nich';

  @override
  String get createDmUnaddableIntro =>
      'Następujących osób nie można dodać do tego czatu grupowego:';

  @override
  String createDmUnaddableProceed(int count) {
    return 'Utworzyć czat grupowy z pozostałymi $count odbiorcami i pominąć pozostałych?';
  }

  @override
  String get createDmUnaddableNoneRemaining =>
      'Nie pozostał żaden odbiorca, z którym można utworzyć czat grupowy.';

  @override
  String get createDmUnaddableUserNotFound => 'Nie znaleziono użytkownika';

  @override
  String get createDmUnaddableBlocked =>
      'Nie możesz wysłać wiadomości do tego użytkownika';

  @override
  String get createDmUnaddableNotFriends =>
      'Nie jest na Twojej liście znajomych';

  @override
  String get createDmUnaddableGroupDisabled =>
      'Nie zezwala na dodawanie do czatów grupowych';

  @override
  String get dmListMessagesTitle => 'Wiadomości';

  @override
  String get dmListDirectMessagesTitle => 'Wiadomości prywatne';

  @override
  String get dmListFriendsButton => 'Znajomi';

  @override
  String get keybindsSearchShortcuts => 'Szukaj skrótów';

  @override
  String get keybindSectionDefaults => 'Domyślne';

  @override
  String get keybindSectionMessages => 'Wiadomości';

  @override
  String get keybindSectionNavigation => 'Nawigacja';

  @override
  String get keybindSectionDragAndDrop => 'Przeciągnij i upuść';

  @override
  String get keybindSectionChat => 'Czat';

  @override
  String get keybindSectionVoiceAndVideo => 'Połączenia głosowe i wideo';

  @override
  String get keybindSectionMisc => 'Różne';

  @override
  String get keybindActionShowShortcutsList =>
      'Pokaż listę skrótów klawiaturowych';

  @override
  String get keybindActionCopyText => 'Kopiuj tekst';

  @override
  String get keybindActionMarkUnread => 'Oznacz jako nieprzeczytane';

  @override
  String get keybindActionFocusTextarea => 'Przejdź do pola tekstowego';

  @override
  String get keybindActionSwitchCommunities =>
      'Przełączaj się między społecznościami';

  @override
  String get keybindActionSwitchChannels => 'Przełączaj kanały';

  @override
  String get keybindActionHistoryBack =>
      'Cofnij w historii przeglądanych kanałów';

  @override
  String get keybindActionHistoryForward =>
      'Przejdź do przodu w historii przeglądanych kanałów';

  @override
  String get keybindActionJumpUnreadChannels =>
      'Przeskocz między nieprzeczytanymi kanałami';

  @override
  String get keybindActionJumpMentionChannels =>
      'Przeskocz między nieprzeczytanymi kanałami ze wzmiankami';

  @override
  String get keybindActionJumpCurrentCall => 'Przejdź do bieżącej rozmowy';

  @override
  String get keybindActionToggleLastGuildDms =>
      'Przełącz między ostatnią społecznością a wiadomościami prywatnymi';

  @override
  String get keybindActionPreviousCommunityOrDms =>
      'Przełącz na poprzednią społeczność lub wiadomości prywatne';

  @override
  String get keybindActionNextCommunityOrDms =>
      'Przełącz na następną społeczność lub wiadomości prywatne';

  @override
  String get keybindActionGoToDms => 'Przejdź do wiadomości prywatnych';

  @override
  String get keybindActionGoToFirstCommunity =>
      'Przejdź do pierwszej społeczności';

  @override
  String get keybindActionGoToSecondCommunity =>
      'Przejdź do drugiej społeczności';

  @override
  String get keybindActionGoToThirdCommunity =>
      'Przejdź do trzeciej społeczności';

  @override
  String get keybindActionGoToFourthCommunity =>
      'Przejdź do czwartej społeczności';

  @override
  String get keybindActionGoToFifthCommunity =>
      'Przejdź do piątej społeczności';

  @override
  String get keybindActionGoToSixthCommunity =>
      'Przejdź do szóstej społeczności';

  @override
  String get keybindActionGoToSeventhCommunity =>
      'Przejdź do siódmej społeczności';

  @override
  String get keybindActionGoToEighthCommunity =>
      'Przejdź do ósmej społeczności';

  @override
  String get keybindActionToggleQuickSwitcher =>
      'Otwórz/zamknij szybkie przełączanie';

  @override
  String get keybindActionCreateOrJoinCommunity =>
      'Utwórz społeczność lub dołącz do istniejącej';

  @override
  String get keybindActionStartDragAndDrop =>
      'Rozpocznij przeciąganie i upuszczanie';

  @override
  String get keybindActionMove => 'Przenieś';

  @override
  String get keybindActionDropItem => 'Upuść przedmiot';

  @override
  String get keybindActionCancel => 'Anuluj';

  @override
  String get keybindActionMarkCommunityRead =>
      'Oznacz społeczność jako przeczytaną';

  @override
  String get keybindActionMarkChannelRead => 'Oznacz kanał jako przeczytany';

  @override
  String get keybindActionStartGroupDm => 'Rozpocznij czat grupowy';

  @override
  String get keybindActionTogglePinnedMessages =>
      'Otwórz/zamknij panel przypiętych wiadomości';

  @override
  String get keybindActionToggleInbox => 'Otwórz/zamknij skrzynkę odbiorczą';

  @override
  String get keybindActionMarkTopInboxRead =>
      'Oznacz górny kanał skrzynki odbiorczej jako przeczytany';

  @override
  String get keybindActionMarkAllInboxRead =>
      'Oznacz wszystkie kanały w skrzynce odbiorczej jako przeczytane';

  @override
  String get keybindActionToggleMemberList =>
      'Otwórz/zamknij listę członków lub czat głosowy';

  @override
  String get keybindActionToggleEmojiPicker => 'Otwórz/zamknij panel emoji';

  @override
  String get keybindActionToggleGifPicker => 'Otwórz/zamknij panel GIF-ów';

  @override
  String get keybindActionToggleStickerPicker =>
      'Otwórz/zamknij panel naklejek';

  @override
  String get keybindActionScrollChatUp => 'Przewiń czat w górę';

  @override
  String get keybindActionScrollChatDown => 'Przewiń czat w dół';

  @override
  String get keybindActionJumpOldestUnread =>
      'Przejdź do najstarszej nieprzeczytanej wiadomości';

  @override
  String get keybindActionFocusComposer => 'Przejdź do pola tekstowego';

  @override
  String get keybindActionUploadFile => 'Prześlij plik';

  @override
  String get keybindActionCopyChannelLink => 'Kopiuj link do kanału';

  @override
  String get keybindActionToggleSavedMedia =>
      'Otwórz/zamknij panel zapisanych multimediów';

  @override
  String get keybindActionSendVoiceMessage => 'Wyślij wiadomość głosową';

  @override
  String get keybindActionAnswerCall => 'Odbierz połączenie przychodzące';

  @override
  String get keybindActionDeclineCall => 'Odrzuć połączenie przychodzące';

  @override
  String get keybindActionStartDmCall =>
      'Rozpocznij rozmowę na czacie prywatnym lub grupowym';

  @override
  String get keybindActionToggleSoundboard => 'Otwórz/zamknij panel dźwięków';

  @override
  String get keybindActionToggleCompactCallView =>
      'Rozwiń lub zwiń kompaktowy widok połączenia';

  @override
  String get keybindActionPushToTalkPriority => 'Naciśnij i mów (priorytet)';

  @override
  String get keybindActionVoiceActivityPriority =>
      'Priorytet aktywności głosowej';

  @override
  String get keybindActionOpenHelp => 'Otwórz pomoc';

  @override
  String get keybindActionSearchMessages => 'Szukaj wiadomości';

  @override
  String get keybindActionOpenContextMenu => 'Otwórz menu kontekstowe';

  @override
  String get keybindActionOpenSettings => 'Otwórz ustawienia';

  @override
  String get keybindActionOpenThemeStudio =>
      'Otwórz wyskakujące okienko studia motywów';

  @override
  String get keybindActionZoomIn => 'Powiększ';

  @override
  String get keybindActionZoomOut => 'Pomniejsz';

  @override
  String get keybindActionZoomReset => 'Resetuj powiększenie';

  @override
  String get clipboardPasteFailed =>
      'Nie udało się wkleić. Schowek był pusty lub zablokowany dla tej aplikacji.';

  @override
  String get homeQuickActionDms => 'PW';

  @override
  String get assistantNeedsLogin => 'Najpierw otwórz OpenPak i zaloguj się.';

  @override
  String get assistantNotInVoice => 'Nie jesteś w trakcie rozmowy.';

  @override
  String get assistantNotFound => 'OpenPak nie mógł tego znaleźć.';

  @override
  String get assistantDmsDisabled =>
      'Wiadomości prywatne są wyłączone w tej instancji.';

  @override
  String get assistantFailed => 'OpenPak nie mógł tego ukończyć.';

  @override
  String get assistantOkMuted => 'Mikrofon wyciszony.';

  @override
  String get assistantOkUnmuted => 'Mikrofon włączony.';

  @override
  String get assistantOkLeftVoice => 'Opuszczono kanał głosowy.';

  @override
  String get assistantOkJoinedVoice => 'Dołączam do kanału głosowego.';

  @override
  String get assistantOkStartedCall => 'Rozpoczynam połączenie.';

  @override
  String assistantOkStatusSet(String status) {
    return 'Status ustawiony na $status.';
  }

  @override
  String get assistantOkOpened => 'Otwieram OpenPak.';

  @override
  String get assistantOkMessageSent => 'Wiadomość wysłana.';

  @override
  String get assistantOkCustomStatusSet =>
      'Status niestandardowy zaktualizowany.';

  @override
  String get assistantOkCustomStatusCleared =>
      'Status niestandardowy wyczyszczony.';

  @override
  String get guildNavbarAnnouncementChannel => 'Kanał z ogłoszeniami';

  @override
  String get guildNavbarAnnouncementChannelDescription =>
      'Publikuj aktualizacje, które inne Społeczności mogą obserwować na swoich kanałach';

  @override
  String get channelDetailsAnnouncementChannel => 'Kanał z ogłoszeniami';

  @override
  String get channelSettingsAnnouncementChannel => 'Kanał z ogłoszeniami';

  @override
  String get channelSettingsAnnouncementChannelDescription =>
      'Pozwala innym społecznościom obserwować ten kanał i otrzymywać kopie tego, co publikujesz.';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotes =>
      'Moderatorzy widzą anonimowe głosy';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotesDescription =>
      'Członkowie z uprawnieniem „Wyświetlanie głosów w anonimowych ankietach” widzą, kto zagłosował w anonimowych ankietach na tym kanale. Ankiety zachowują ustawienie z momentu publikacji.';

  @override
  String get channelSettingsStopAnnouncementTitle =>
      'Przestać być kanałem z ogłoszeniami?';

  @override
  String channelSettingsStopAnnouncementBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count kanału obserwuje ten kanał. Po przekształceniu go w kanał tekstowy te obserwacje zostaną usunięte.',
      many:
          '$count kanałów obserwuje ten kanał. Po przekształceniu go w kanał tekstowy te obserwacje zostaną usunięte.',
      few:
          '$count kanały obserwują ten kanał. Po przekształceniu go w kanał tekstowy te obserwacje zostaną usunięte.',
      one:
          '$count kanał obserwuje ten kanał. Po przekształceniu go w kanał tekstowy ta obserwacja zostanie usunięta.',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsStopAnnouncementUnknown =>
      'Przekształcenie tego kanału w kanał tekstowy usunie obserwacje wszystkich kanałów, które go obserwują.';

  @override
  String get channelSettingsConvertChannel => 'Konwertuj';

  @override
  String get channelSettingsConvertFailed =>
      'Nie można przekonwertować tego kanału';

  @override
  String get channelSettingsChannelHasFollowers =>
      'Inne kanały nadal obserwują ten kanał. Usuń te obserwacje przed konwersją.';

  @override
  String get channelMenuFollow => 'Obserwuj kanał';

  @override
  String get channelFollowTitle => 'Obserwuj ten kanał';

  @override
  String get channelFollowBody =>
      'Wybierz, gdzie mają trafiać publikowane wiadomości. Możesz przestać obserwować w dowolnym momencie w Ustawieniach społeczności → Webhooki.';

  @override
  String get channelFollowCommunity => 'Społeczność';

  @override
  String get channelFollowChannel => 'Kanał';

  @override
  String get channelFollowAgeWarning =>
      'To jest kanał z ograniczeniami wiekowymi. Aktualizacje mogą trafiać tylko do kanałów z ograniczeniami wiekowymi.';

  @override
  String get channelFollowContentWarning =>
      'Ten kanał ma ostrzeżenie o treści. Aktualizacje mogą trafiać tylko do kanałów z ostrzeżeniem o treści lub ograniczeniem wiekowym.';

  @override
  String get channelFollowHiddenHint =>
      'Społeczności i kanały, w których nie możesz zarządzać webhookami, są ukryte.';

  @override
  String get channelFollowEmpty =>
      'Nie możesz zarządzać webhookami w żadnej społeczności. Poproś administratora o obserwowanie tego kanału.';

  @override
  String get channelFollowSubmit => 'Obserwuj';

  @override
  String get channelFollowFailed => 'Nie udało się zaobserwować tego kanału.';

  @override
  String get channelFollowSuccessTitle => 'Aktualizacje już nadchodzą!';

  @override
  String channelFollowSuccessBody(String sourceName, String targetName) {
    return 'Wiadomości opublikowane w $sourceName będą wyświetlane w #$targetName.';
  }

  @override
  String get channelFollowSuccessDismiss => 'Rozumiem!';

  @override
  String get channelFollowBarrier =>
      'Obserwuj ten kanał, aby otrzymywać te ogłoszenia na wybranym kanale.';

  @override
  String get channelHeaderFollow => 'Obserwuj kanał';

  @override
  String get chatMessagePublish => 'Opublikuj';

  @override
  String get chatMessagePublished => 'Opublikowano';

  @override
  String get chatMessagePublishConfirmTitle => 'Opublikować wiadomość?';

  @override
  String get chatMessagePublishConfirmBody =>
      'Spowoduje to wysłanie kopii do każdego kanału, który obserwuje ten kanał.';

  @override
  String get chatMessagePublishedToast => 'Wiadomość opublikowana';

  @override
  String get chatMessageAlreadyPublished =>
      'Ta wiadomość została już opublikowana.';

  @override
  String get chatMessagePublishFailedTitle =>
      'Nie udało się opublikować tej wiadomości';

  @override
  String get chatMessagePublishFailedBody =>
      'Coś poszło nie tak. Spróbuj ponownie za chwilę.';

  @override
  String get chatMessagePublishLimitTitle => 'Zwolnij';

  @override
  String chatMessagePublishLimitBody(String duration) {
    return 'Możesz ponownie opublikować za $duration.';
  }

  @override
  String get chatMessagePublishLimitUnknown =>
      'Publikujesz zbyt szybko. Spróbuj ponownie za chwilę.';

  @override
  String get chatMessageDeletePublished =>
      'Spowoduje to również usunięcie kopii wysłanych do kanałów obserwujących ten kanał.';

  @override
  String get chatMessageEditPublishedTitle =>
      'Edytować opublikowaną wiadomość?';

  @override
  String get chatMessageEditPublishedBody =>
      'Spowoduje to zaktualizowanie kopii wysłanych do kanałów obserwujących ten kanał.';

  @override
  String get chatMessageEditPublishedSave => 'Zapisz';

  @override
  String get chatMessageEditLimitTitle => 'Zwolnij';

  @override
  String chatMessageEditLimitBody(String duration) {
    return 'Możesz edytować tę opublikowaną wiadomość ponownie za $duration.';
  }

  @override
  String get chatMessageEditLimitUnknown =>
      'Zbyt szybko edytujesz tę opublikowaną wiadomość. Spróbuj ponownie za chwilę.';

  @override
  String get chatMessageOriginalDeleted => '[Oryginalna wiadomość usunięta]';

  @override
  String get userTagCommunity => 'Społeczność';

  @override
  String systemFollowAdd(String username, String source) {
    return '$username: ten kanał obserwuje teraz $source. Wiadomości publikowane tam będą pojawiać się tutaj.';
  }

  @override
  String systemPreviewFollowAdd(String username, String source) {
    return '$username: ten kanał obserwuje teraz $source.';
  }

  @override
  String get publishNudgeNotSent => 'Nie wysłano jeszcze do obserwujących.';

  @override
  String get publishNudgeHideForever => 'Nie pokazuj ponownie';

  @override
  String get publishNudgeDismiss => 'Zamknij';

  @override
  String get channelSettingsFollowedChannels => 'Obserwowane kanały';

  @override
  String get channelSettingsFollowedChannelsDescription =>
      'Kanały ogłoszeniowe, które ten kanał obserwuje. Przestań obserwować, aby nie otrzymywać kopii.';

  @override
  String get guildSettingsFollowedChannelsDescription =>
      'Kanały ogłoszeniowe obserwowane przez kanały w tej społeczności.';

  @override
  String channelSettingsFollowedFrom(String guildName, String channelName) {
    return 'Z $guildName #$channelName';
  }

  @override
  String get channelSettingsFollowedPaused =>
      'Aktualizacje są wstrzymane, ponieważ kanał źródłowy jest niedostępny.';

  @override
  String channelSettingsUnfollowTitle(String name) {
    return 'Przestać obserwować $name?';
  }

  @override
  String get channelSettingsUnfollowBody =>
      'Ten kanał przestanie otrzymywać kopie z tamtego kanału z ogłoszeniami.';

  @override
  String get channelSettingsUnfollow => 'Przestań obserwować';

  @override
  String get crosspostCommunityTitle => 'Społeczność';

  @override
  String get crosspostGoToCommunity => 'Przejdź do społeczności';

  @override
  String get crosspostJoinCommunity => 'Dołącz do społeczności';

  @override
  String get crosspostSourceFailed =>
      'Nie udało się załadować tej społeczności. Spróbuj ponownie za chwilę.';

  @override
  String crosspostMembers(int count) {
    return '$count członków';
  }

  @override
  String crosspostOnline(int count) {
    return '$count online';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuty',
      many: '$count minut',
      few: '$count minuty',
      one: '$count minuta',
    );
    return '$_temp0';
  }

  @override
  String durationSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sekundy',
      many: '$count sekund',
      few: '$count sekundy',
      one: '$count sekunda',
    );
    return '$_temp0';
  }

  @override
  String get channelUnsupportedTitle => 'Nieobsługiwany typ kanału';

  @override
  String get channelUnsupportedBody =>
      'Ta wersja aplikacji nie obsługuje tego typu kanału.';

  @override
  String get channelDetailsUnsupportedChannel => 'Nieobsługiwany kanał';

  @override
  String get forumChannelTypeForum => 'Forum';

  @override
  String get forumChannelTypeForumDescription =>
      'Posty uporządkowane według tematów i tagów';

  @override
  String get forumChannelTypeMedia => 'Multimedia';

  @override
  String get forumChannelTypeMediaDescription =>
      'Posty oparte na obrazach i filmach';

  @override
  String get forumNewPost => 'Nowy post';

  @override
  String get forumNewMediaPost => 'Nowy post z multimediami';

  @override
  String get forumSearchPosts => 'Szukaj postów';

  @override
  String get forumViewOptions => 'Sortowanie i widok';

  @override
  String get forumSearchIndexing =>
      'Wyszukiwanie w tej społeczności jest jeszcze przygotowywane. Posty pojawią się tutaj, gdy tylko będzie gotowe.';

  @override
  String get forumNoPosts => 'Brak jeszcze żadnych postów';

  @override
  String get forumNoPostsHint =>
      'Bądź pierwszą osobą, która rozpocznie tu rozmowę.';

  @override
  String get forumNoSearchResults =>
      'Nie znaleziono postów pasujących do Twojego wyszukiwania';

  @override
  String get forumNoSearchResultsHint =>
      'Spróbuj użyć innych słów lub wyczyść filtr tagów.';

  @override
  String get forumCreateFirstPost => 'Utwórz pierwszy post';

  @override
  String get forumOlderPosts => 'Starsze posty';

  @override
  String get forumPostsLoadFailed => 'Nie udało się załadować postów.';

  @override
  String get forumRetry => 'Spróbuj ponownie';

  @override
  String get forumPostPinned => 'Przypięty';

  @override
  String get forumPostLocked => 'Zablokowany';

  @override
  String get forumPostArchived => 'Zarchiwizowany';

  @override
  String get forumPostNewBadge => 'Nowe';

  @override
  String get forumPostStarterDeleted => 'Pierwotna wiadomość została usunięta.';

  @override
  String get forumPostBlockedAuthor => 'Post od zablokowanej osoby';

  @override
  String get threadBlockedAuthor => 'Wątek od zablokowanej osoby';

  @override
  String forumPostSnippet(String author, String content) {
    return '$author: $content';
  }

  @override
  String forumPostNewMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nowe wiadomości',
      one: '$count nowa wiadomość',
    );
    return '$_temp0';
  }

  @override
  String forumPostNewMessagesShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nowych',
      many: '$count nowych',
      few: '$count nowe',
      one: '1 nowa',
    );
    return '$_temp0';
  }

  @override
  String get forumPostHasNewMessagesShort => 'Nowe';

  @override
  String get forumPostHasNewMessages => 'Nowe wiadomości';

  @override
  String get forumPostReact => 'Dodaj domyślną reakcję';

  @override
  String get forumOpenPost => 'Otwórz post';

  @override
  String get forumEditTags => 'Edytuj tagi';

  @override
  String get forumSaveTags => 'Zapisz tagi';

  @override
  String forumTagsLimitHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wybierz maksymalnie $count tagu.',
      many: 'Wybierz maksymalnie $count tagów.',
      few: 'Wybierz maksymalnie $count tagi.',
      one: 'Wybierz maksymalnie 1 tag.',
    );
    return '$_temp0';
  }

  @override
  String get forumPinPost => 'Przypnij post';

  @override
  String get forumUnpinPost => 'Odepnij post';

  @override
  String get forumMarkPostRead => 'Oznacz jako przeczytane';

  @override
  String get forumReportPost => 'Zgłoś post';

  @override
  String get forumCopyPostLink => 'Kopiuj link';

  @override
  String get forumPostGuidelines => 'Wytyczne dotyczące postów';

  @override
  String get forumGuidelinesPlaceholder =>
      'Napisz, co i jak należy tutaj publikować.';

  @override
  String get forumPostTitle => 'Tytuł';

  @override
  String get forumPostMessage => 'Wiadomość';

  @override
  String get forumPostMessagePlaceholder =>
      'Napisz pierwszą wiadomość swojego posta';

  @override
  String get forumPostMediaPlaceholder => 'Dodaj podpis';

  @override
  String get forumPostTags => 'Tagi';

  @override
  String get forumPostTagsRequired => 'Tagi (wymagane)';

  @override
  String get forumPostAddMedia => 'Dodaj multimedia';

  @override
  String get forumPostAddFile => 'Dodaj plik';

  @override
  String get forumPostRemoveAttachment => 'Usuń załącznik';

  @override
  String get forumPostSubmit => 'Opublikuj';

  @override
  String get forumPostTitleRequired => 'Nadaj swojemu postowi tytuł.';

  @override
  String get forumPostMediaRequired =>
      'Dodaj co najmniej jeden obraz lub film, aby opublikować tutaj post.';

  @override
  String get forumPostContentRequired => 'Napisz wiadomość lub dodaj plik.';

  @override
  String get forumSortLatestActivity => 'Ostatnio aktywne';

  @override
  String get forumSortCreationTime => 'Data publikacji';

  @override
  String get forumLayoutList => 'Widok listy';

  @override
  String get forumLayoutGallery => 'Widok galerii';

  @override
  String get forumNewPostsUnread => 'Oznaczaj nowe posty jako nieprzeczytane';

  @override
  String get forumNewPostsUnreadDescription =>
      'Oznacz ten kanał jako nieprzeczytany, gdy ktoś utworzy post.';

  @override
  String get forumPostSlowmode => 'Tryb spowolnienia postów';

  @override
  String forumPostSlowmodeDescription(String bypassSlowmodePermissionLabel) {
    return 'Odstęp między tworzeniem kolejnych postów. Osoby z uprawnieniem „$bypassSlowmodePermissionLabel” mogą go pominąć.';
  }

  @override
  String get forumMessageSlowmode => 'Tryb spowolnienia wiadomości w postach';

  @override
  String get forumMessageSlowmodeDescription =>
      'Tryb spowolnienia stosowany do wiadomości w nowych postach.';

  @override
  String get forumDefaultAutoArchive => 'Ukryj po okresie bezczynności';

  @override
  String get forumDefaultAutoArchiveDescription =>
      'Nowe posty są archiwizowane po takim czasie bez aktywności.';

  @override
  String get forumDefaultReaction => 'Domyślna reakcja';

  @override
  String get forumSetDefaultReaction => 'Wybierz emoji';

  @override
  String get forumChangeDefaultReaction => 'Zmień';

  @override
  String get forumRemoveDefaultReaction => 'Usuń';

  @override
  String get forumDefaultSortOrder => 'Domyślna kolejność sortowania';

  @override
  String get forumDefaultLayout => 'Domyślny układ';

  @override
  String get forumTagMatchSetting => 'Filtr tagów';

  @override
  String get forumTagMatchSome => 'Pasuje do dowolnego wybranego tagu';

  @override
  String get forumTagMatchAll => 'Pasuje do wszystkich wybranych tagów';

  @override
  String get forumRequireTag => 'Wymagaj tagów';

  @override
  String get forumRequireTagDescription =>
      'Przy tworzeniu posta trzeba wybrać co najmniej jeden tag.';

  @override
  String get forumHideMediaDownloads => 'Ukryj opcje pobierania multimediów';

  @override
  String get forumHideMediaDownloadsDescription =>
      'Ukryj opcje pobierania, otwierania w przeglądarce i kopiowania linku dla obrazów i filmów w postach.';

  @override
  String forumTagsTitle(int count, int max) {
    return 'Tagi ($count/$max)';
  }

  @override
  String get forumTagsDescription =>
      'Tagi pomagają znajdować i filtrować posty. Tagi moderowane mogą nadawać tylko moderatorzy.';

  @override
  String get forumCreateTag => 'Utwórz tag';

  @override
  String get forumEditTag => 'Edytuj tag';

  @override
  String get forumSaveTag => 'Zapisz tag';

  @override
  String get forumDeleteTag => 'Usuń tag';

  @override
  String get forumTagName => 'Nazwa tagu';

  @override
  String get forumTagEmoji => 'Emoji';

  @override
  String get forumTagRemoveEmoji => 'Usuń emoji';

  @override
  String get forumTagModerated => 'Tylko moderatorzy mogą nadawać';

  @override
  String get forumTagModeratedDescription =>
      'Tylko członkowie, którzy mogą zarządzać wątkami, mogą nadawać lub usuwać ten tag.';

  @override
  String get forumTagModeratedBadge => 'Moderowany';

  @override
  String forumPostCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Możesz ponownie opublikować post za $seconds sekundy.',
      many: 'Możesz ponownie opublikować post za $seconds sekund.',
      few: 'Możesz ponownie opublikować post za $seconds sekundy.',
      one: 'Możesz ponownie opublikować post za 1 sekundę.',
    );
    return '$_temp0';
  }

  @override
  String get voiceP2pStartTitle => 'Rozpocząć w trybie P2P?';

  @override
  String voiceP2pStartDescription(int maxParticipants) {
    return 'Dźwięk i obraz są przesyłane bezpośrednio między uczestnikami, z mniejszym opóźnieniem. Inni uczestnicy mogą zobaczyć Twój adres IP. Maksymalna liczba uczestników: $maxParticipants. Kto nie może połączyć się bezpośrednio, nie weźmie udziału, dopóki ktoś nie przełączy na standardowe połączenie.';
  }

  @override
  String get voiceP2pStartConfirm => 'Rozpocznij w trybie P2P';

  @override
  String get voiceP2pStartStandard => 'Rozpocznij standardowe połączenie';

  @override
  String get voiceP2pJoinTitle => 'Dołączyć do połączenia P2P?';

  @override
  String voiceP2pJoinDescription(int maxParticipants) {
    return 'To połączenie łączy uczestników bezpośrednio. Inni uczestnicy mogą zobaczyć Twój adres IP. Maksymalna liczba uczestników: $maxParticipants. Jeśli nie możesz połączyć się bezpośrednio, nie weźmiesz udziału, dopóki ktoś nie przełączy na standardowe połączenie.';
  }

  @override
  String voiceP2pPinnedJoinDescription(int maxParticipants) {
    return 'Ten kanał zezwala tylko na połączenia P2P. Uczestnicy łączą się bezpośrednio i mogą zobaczyć Twój adres IP. Maksymalna liczba uczestników: $maxParticipants. Jeśli nie możesz połączyć się bezpośrednio, nie weźmiesz udziału.';
  }

  @override
  String get voiceP2pJoinConfirm => 'Dołącz';

  @override
  String get voiceP2pAlwaysAgreeLabel =>
      'Nie pytaj ponownie, zawsze się zgadzaj';

  @override
  String get voiceP2pAlwaysAgreeSettingLabel =>
      'Zawsze zgadzaj się na dołączanie do połączeń P2P';

  @override
  String get voiceP2pAlwaysAgreeSettingDescription =>
      'Dołączaj do połączeń P2P bez pytania. Inni uczestnicy mogą zobaczyć Twój adres IP.';

  @override
  String get voiceP2pIndicatorLabel => 'P2P';

  @override
  String get voiceP2pIndicatorDescription =>
      'Bezpośrednie połączenie. Multimedia są szyfrowane między uczestnikami.';

  @override
  String get voiceP2pSwitchToStandard => 'Przełącz na standardowe połączenie';

  @override
  String get voiceP2pSwitchToStandardDescription =>
      'Wszyscy uczestnicy przechodzą na standardowe połączenie przez serwer.';

  @override
  String get voiceP2pPeerFailedDescription =>
      'Nie udało się nawiązać bezpośredniego połączenia. Opuść połączenie lub przełącz wszystkich na standardowe połączenie.';

  @override
  String get voiceP2pUnavailableError =>
      'Połączenia P2P są obecnie niedostępne.';

  @override
  String get voiceP2pConsentRequiredError =>
      'To połączenie P2P wymaga Twojej zgody na dołączenie.';

  @override
  String get voiceChannelFullError => 'To połączenie jest pełne.';

  @override
  String get voiceP2pScreenShareUnavailable =>
      'Udostępnianie ekranu z tego urządzenia nie jest dostępne w połączeniach P2P.';

  @override
  String get channelMenuJoinP2p => 'Rozpocznij połączenie P2P';

  @override
  String get channelSettingsRtcP2pLabel => 'Tylko połączenia P2P';

  @override
  String channelSettingsRtcP2pDescription(int maxParticipants) {
    return 'Uczestnicy łączą się bezpośrednio i widzą nawzajem swoje adresy IP. Każdy musi wyrazić zgodę przed dołączeniem. Maksymalna liczba uczestników: $maxParticipants.';
  }

  @override
  String voiceP2pPeerFailedTitle(String name) {
    return 'Nie można połączyć się bezpośrednio z $name';
  }

  @override
  String get favoritesRenameCategory => 'Zmień nazwę kategorii';

  @override
  String get friendAcceptFailedTitle =>
      'Nie udało się zaakceptować zaproszenia do znajomych';

  @override
  String get friendAcceptUnavailable =>
      'To zaproszenie do znajomych jest już niedostępne. Odśwież i spróbuj ponownie.';

  @override
  String get friendAcceptClaimToAccept =>
      'Dokończ rejestrację, aby akceptować zaproszenia do znajomych.';

  @override
  String get friendAcceptFailedMessage =>
      'Nie udało się zaakceptować zaproszenia do znajomych. Spróbuj ponownie.';

  @override
  String get friendCancelFailedTitle =>
      'Nie udało się anulować zaproszenia do znajomych';

  @override
  String get friendIgnoreFailedTitle =>
      'Nie udało się zignorować zaproszenia do znajomych';

  @override
  String get friendIgnoreFailedMessage =>
      'Nie udało się zignorować zaproszenia do znajomych. Spróbuj ponownie.';

  @override
  String get friendRemoveFailedTitle => 'Nie udało się usunąć znajomego';

  @override
  String get friendRemoveFailedMessage =>
      'Nie udało się usunąć znajomego. Spróbuj ponownie.';

  @override
  String get userBlockFailedTitle => 'Nie udało się zablokować użytkownika';

  @override
  String get userBlockSystemAccount => 'Tego konta nie można zablokować.';

  @override
  String get userBlockFailedMessage =>
      'Nie udało się zablokować tego użytkownika. Spróbuj ponownie.';

  @override
  String get userUnblockFailedTitle => 'Nie udało się odblokować użytkownika';

  @override
  String get userUnblockFailedMessage =>
      'Nie udało się odblokować tego użytkownika. Spróbuj ponownie.';

  @override
  String friendCancelRequestConfirmDescription(String userName) {
    return 'Anulować zaproszenie do znajomych wysłane do $userName?';
  }

  @override
  String get errorSomethingWentWrongTitle => 'Coś poszło nie tak';

  @override
  String get errorUnexpectedTryAgain =>
      'Wystąpił nieoczekiwany błąd. Spróbuj ponownie.';

  @override
  String get errorTwoFactorRequiredTitle =>
      'Wymagane uwierzytelnianie dwuskładnikowe';

  @override
  String get errorTwoFactorRequiredMessage =>
      'Ta społeczność wymaga uwierzytelniania dwuskładnikowego do działań moderacyjnych. Skonfiguruj 2FA na swoim koncie, aby kontynuować.';

  @override
  String get errorTwoFactorRequiredSetUp => 'Skonfiguruj 2FA';

  @override
  String get memberRolesUpdateFailed =>
      'Nie udało się zaktualizować ról tego członka. Spróbuj ponownie.';

  @override
  String get errorMessagingPausedTitle => 'Wysyłanie wiadomości wstrzymane';

  @override
  String get errorMessagingPausedMessage =>
      'Wysyłanie wiadomości na Twoim koncie jest wstrzymane. Sprawdź e-mail i wykonaj jeden szybki krok, aby kontynuować.';

  @override
  String get errorFeatureDisabledTitle => 'Funkcja tymczasowo wyłączona';

  @override
  String get errorFeatureDisabledMessage =>
      'Ta funkcja jest wstrzymana. Spróbuj ponownie później.';

  @override
  String get dmErrorStartConversationTitle =>
      'Nie udało się rozpocząć tej rozmowy';

  @override
  String get dmErrorCannotMessageMessage =>
      'Ta osoba może nie przyjmować wiadomości od Ciebie lub nie macie już wspólnej społeczności.';

  @override
  String get dmErrorUnknownUserMessage =>
      'Ten użytkownik już nie istnieje. Odśwież i spróbuj ponownie.';

  @override
  String get dmErrorClaimMessage =>
      'Musisz dokończyć rejestrację konta, zanim rozpoczniesz rozmowę prywatną.';

  @override
  String get dmErrorVerifyEmailMessage =>
      'Musisz zweryfikować swój adres e-mail, zanim rozpoczniesz rozmowę prywatną.';

  @override
  String get dmErrorTooManyRecipientsTitle => 'Ta grupa ma za dużo osób';

  @override
  String get dmErrorTooManyRecipientsMessage =>
      'Dodano więcej osób, niż pozwala na to limit czatu grupowego. Usuń kilka i spróbuj ponownie.';

  @override
  String get dmErrorMaxGroupDmsTitle => 'Osiągnięto limit czatów grupowych';

  @override
  String get dmErrorMaxGroupDmsMessage =>
      'Ty lub osoba, którą dodajesz, macie już otwartą maksymalną liczbę czatów grupowych. Opuść jeden i spróbuj ponownie.';

  @override
  String get groupDmAddFailedTitle => 'Nie udało się dodać do grupy';

  @override
  String get groupDmInviteFailedTitle =>
      'Nie udało się utworzyć linku z zaproszeniem';

  @override
  String get dmCloseFailedTitle => 'Nie udało się zamknąć rozmowy prywatnej';

  @override
  String get groupDmLeaveFailedTitle => 'Nie udało się opuścić grupy';

  @override
  String get inviteJoinFailedTitle => 'Nie udało się dołączyć do społeczności';

  @override
  String get inviteErrorPausedMessage =>
      'Administratorzy wstrzymali zaproszenia — nie możesz teraz dołączyć.';

  @override
  String get inviteErrorAtCapacityTitle =>
      'Społeczność osiągnęła limit członków';

  @override
  String get inviteErrorAtCapacityMessage =>
      'Ta społeczność osiągnęła maksymalny limit członków i obecnie nie przyjmuje nowych.';

  @override
  String get inviteErrorPresenceTitle => 'Wymagane połączenie z bramą';

  @override
  String get inviteErrorPresenceMessage =>
      'Tymczasowe zaproszenia wymagają aktywnego połączenia. Sprawdź swoje i spróbuj ponownie.';

  @override
  String get inviteErrorBannedTitle => 'Masz bana';

  @override
  String get inviteErrorBannedMessage =>
      'Masz bana w tej społeczności i nie możesz do niej dołączyć.';

  @override
  String get inviteErrorIpBannedTitle => 'Twój adres IP jest zbanowany';

  @override
  String get inviteErrorIpBannedMessage =>
      'Twój adres IP został zbanowany w tej społeczności, więc nie możesz do niej dołączyć.';

  @override
  String get inviteErrorClaimTitle => 'Wymagana weryfikacja konta';

  @override
  String get inviteErrorClaimMessage =>
      'Najpierw dodaj adres e-mail i hasło do swojego konta.';

  @override
  String get leaveCommunityFailedTitle => 'Nie udało się opuścić społeczności';

  @override
  String get leaveCommunityFailedMessage =>
      'Nie udało się teraz opuścić społeczności. Spróbuj ponownie za chwilę.';

  @override
  String get chatSendFailedTitle => 'Twoja wiadomość nie została wysłana';

  @override
  String get chatSendFailedMessage => 'Spróbuj wysłać wiadomość ponownie.';

  @override
  String get chatSendTooQuickTitle => 'Wysyłasz wiadomości zbyt szybko';

  @override
  String get chatRateLimitedMessage =>
      'Zwolnij — poczekaj chwilę, zanim spróbujesz ponownie.';

  @override
  String get chatMatureContentTitle => 'Treści dla dorosłych niedozwolone';

  @override
  String get chatMatureContentGuildMessage =>
      'Ten kanał nie jest oznaczony jako zawierający treści dla dorosłych. Treści dla dorosłych można wysyłać tylko na kanałach oznaczonych jako takie. Poproś moderatora o zaktualizowanie tego kanału, jeśli to stosowne.';

  @override
  String chatMatureContentDmMessage(String settingsPath) {
    return 'Ty lub osoba, z którą piszesz, zablokowaliście wrażliwe multimedia w wiadomościach prywatnych. Każde z Was może to zmienić w $settingsPath.';
  }

  @override
  String get chatMatureContentGroupDmMessage =>
      'Ta grupa nie jest oznaczona jako zawierająca treści dla dorosłych. Właściciel grupy może włączyć opcję „Treści dla dorosłych” w ustawieniach grupy, jeśli wszyscy jej członkowie ukończyli 18 lat.';

  @override
  String get chatFileTooLargeTitle => 'Plik jest za duży';

  @override
  String chatFileTooLargeMessage(String maxSize) {
    return 'Jeden lub więcej plików, które próbujesz przesłać, przekracza maksymalny limit rozmiaru wynoszący $maxSize na plik.';
  }

  @override
  String get chatHeavyTitle => 'Ojej, ale tego dużo';

  @override
  String get chatReactionsHeavyMessage =>
      'Ta wiadomość ma bardzo dużo reakcji. Usuń część z nich, zanim dodasz kolejne.';

  @override
  String get chatReactionTimedOut =>
      'Nie możesz dodawać nowych reakcji, gdy masz nałożone czasowe ograniczenie.';

  @override
  String chatTooManyAttachmentsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pliku',
      many: '$count plików',
      few: '$count pliki',
      one: '$count plik',
    );
    return 'Jednocześnie możesz przesłać maksymalnie $_temp0. Spróbuj ponownie z mniejszą liczbą plików.';
  }

  @override
  String get chatEditTooQuickTitle => 'Zbyt szybko edytujesz wiadomości';

  @override
  String get chatEditFailedMessage => 'Spróbuj edytować wiadomość ponownie.';

  @override
  String get chatDeleteTooQuickTitle => 'Zbyt szybko usuwasz wiadomości';

  @override
  String get chatDeleteTooQuickMessage =>
      'Poczekaj chwilę, zanim usuniesz więcej wiadomości.';

  @override
  String get chatDeleteFailedTitle => 'Nie udało się usunąć wiadomości';

  @override
  String get chatDeleteFailedMessage => 'Spróbuj usunąć wiadomość jeszcze raz.';

  @override
  String get chatAttachmentDeleteFailedTitle =>
      'Nie udało się usunąć załącznika';

  @override
  String get chatAttachmentDeleteFailedMessage =>
      'Spróbuj ponownie usunąć ten załącznik.';

  @override
  String get chatAltTextFailedTitle =>
      'Nie udało się zaktualizować tekstu alternatywnego';

  @override
  String get chatAltTextUnknownMessage => 'Ta wiadomość już nie istnieje.';

  @override
  String get chatAltTextNoPermission => 'Nie możesz edytować tej wiadomości.';

  @override
  String get chatAltTextUnavailable =>
      'Edytowanie jest tymczasowo niedostępne. Spróbuj ponownie później.';

  @override
  String get chatAltTextFailedMessage =>
      'Nie udało się zaktualizować tekstu alternatywnego. Spróbuj ponownie.';

  @override
  String get chatPinFailedTitle => 'Nie udało się przypiąć wiadomości';

  @override
  String get chatUnpinFailedTitle => 'Nie udało się odpiąć wiadomości';

  @override
  String get chatPinFailedMessage =>
      'Coś poszło nie tak. Spróbuj ponownie później.';

  @override
  String get chatPinBlockedMessage =>
      'Nie możesz teraz wchodzić w interakcje z tym użytkownikiem.';

  @override
  String get bookmarkLimitTitle => 'Osiągnięto limit zakładek';

  @override
  String bookmarkLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zakładki',
      many: '$count zakładek',
      few: '$count zakładki',
      one: '$count zakładkę',
    );
    return 'Masz już $_temp0. Usuń jedną, aby dodać kolejną.';
  }

  @override
  String get savedMediaLimitTitle => 'Osiągnięto limit zapisanych multimediów';

  @override
  String savedMediaLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zapisanego elementu multimedialnego',
      many: '$count zapisanych elementów multimedialnych',
      few: '$count zapisanych elementów multimedialnych',
      one: '$count zapisanego elementu multimedialnego',
    );
    return 'Osiągnięto limit $_temp0. Usuń jeden, aby dodać kolejny.';
  }

  @override
  String get errorContentBlockedTitle => 'Treść zablokowana';

  @override
  String get errorContentBlockedMessage =>
      'Nie udało się wykonać tej czynności, ponieważ nasze systemy bezpieczeństwa oznaczyły ją jako podejrzaną. Jeśli uważasz, że to pomyłka, skontaktuj się z pomocą techniczną.';

  @override
  String get errorContentBlockedSelfHostedMessage =>
      'Nie udało się wykonać tej czynności, ponieważ nasze systemy bezpieczeństwa oznaczyły ją jako podejrzaną. Jeśli uważasz, że to pomyłka, skontaktuj się z administratorami tej instancji.';

  @override
  String get channelDeletedToast => 'Kanał usunięty';

  @override
  String get categoryDeletedToast => 'Kategoria usunięta';

  @override
  String get channelDeleteNoPermissionTitle => 'Nie możesz tego usunąć';

  @override
  String get channelDeleteNoPermissionChannel =>
      'Nie masz uprawnień, aby usunąć ten kanał.';

  @override
  String get channelDeleteNoPermissionCategory =>
      'Nie masz uprawnień, aby usunąć tę kategorię.';

  @override
  String get channelDeleteAlreadyDeletedTitle => 'Już usunięto';

  @override
  String get channelDeleteAlreadyDeletedChannel =>
      'Ten kanał już nie istnieje. Mógł zostać usunięty.';

  @override
  String get channelDeleteAlreadyDeletedCategory =>
      'Ta kategoria już nie istnieje. Mogła zostać usunięta.';

  @override
  String get channelDeleteFailedChannelTitle =>
      'Nie udało się usunąć tego kanału';

  @override
  String get channelDeleteFailedCategoryTitle =>
      'Nie udało się usunąć tej kategorii';

  @override
  String get channelPermissionsUpdateFailedTitle =>
      'Nie udało się zaktualizować uprawnień kanału';

  @override
  String get channelSettingsSaveFailedTitle =>
      'Nie udało się zapisać ustawień kanału';

  @override
  String get emojiSlotsFullTitle => 'Brak dostępnych miejsc na emoji';

  @override
  String get stickerSlotsFullTitle => 'Brak dostępnych miejsc na naklejki';

  @override
  String get emojiSomeFailedMessage =>
      'Sprawdź te pliki i spróbuj ponownie z mniejszymi lub prostszymi obrazami.';

  @override
  String get emojiNameInvalidCharacters =>
      'Nazwy emoji mogą zawierać tylko litery, cyfry i podkreślenia.';

  @override
  String get emojiErrorGoneTitle => 'To emoji już nie istnieje';

  @override
  String get emojiRenameGoneMessage =>
      'Być może emoji zostało usunięte. Nazwa została przywrócona do poprzedniej.';

  @override
  String get emojiRenameNoPermissionTitle =>
      'Nie możesz zmienić nazwy tego emoji';

  @override
  String get emojiRenameNoPermissionMessage =>
      'Nie masz uprawnień do zmiany nazwy tego emoji. Przywrócono poprzednią nazwę.';

  @override
  String get emojiRenameRateLimitedMessage =>
      'Poczekaj chwilę i spróbuj zmienić nazwę ponownie.';

  @override
  String get emojiRenameFailedMessage =>
      'Nazwa została przywrócona do poprzedniej. Spróbuj ponownie za chwilę.';

  @override
  String get emojiDeleteGoneMessage =>
      'Wygląda na to, że zostało już usunięte.';

  @override
  String get emojiDeleteNoPermissionTitle => 'Nie możesz usunąć tego emoji';

  @override
  String get emojiDeleteNoPermissionMessage =>
      'Nie masz uprawnień, aby usunąć to emoji.';

  @override
  String get emojiDeleteRateLimitedMessage =>
      'Poczekaj chwilę i spróbuj usunąć ponownie.';

  @override
  String get stickerTooLargeTitle => 'Naklejka jest za duża';

  @override
  String stickerTooLargeMessage(String maxSize) {
    return 'Usługa przesyłania odrzuciła tę naklejkę, ponieważ jest większa niż $maxSize. Spróbuj użyć mniejszego pliku, prostszego obrazu lub krótszej animacji.';
  }

  @override
  String get stickerCreateFailedMessage =>
      'Coś poszło nie tak podczas przygotowywania tej naklejki. Spróbuj z innym plikiem lub spróbuj ponownie za chwilę.';

  @override
  String get stickerUpdateFailedTitle =>
      'Nie udało się zaktualizować tej naklejki';

  @override
  String get moderationTimeoutFailed =>
      'Nie udało się nałożyć czasowego ograniczenia na członka. Spróbuj ponownie.';

  @override
  String get moderationRemoveTimeoutFailed =>
      'Nie udało się cofnąć czasowego ograniczenia. Spróbuj ponownie.';

  @override
  String get moderationKickFailed =>
      'Nie udało się wyrzucić członka. Spróbuj ponownie.';

  @override
  String get moderationBanFailed =>
      'Nie udało się zbanować członka. Spróbuj ponownie.';

  @override
  String get transferOwnershipFailedTitle =>
      'Nie udało się przenieść własności';

  @override
  String transferOwnershipFailedMessage(String username) {
    return 'Nie udało się teraz przekazać własności użytkownikowi $username.';
  }

  @override
  String get revokeBanFailedTitle => 'Nie udało się cofnąć bana';

  @override
  String get voiceModerationNoPermissionTitle => 'Nie możesz tego zrobić';

  @override
  String get voiceModerationNoPermissionMessage =>
      'Nie masz uprawnień, aby wykonać tę czynność wobec tego członka.';

  @override
  String get voiceModerationLeftTitle => 'Osoba opuściła rozmowę';

  @override
  String get voiceModerationLeftMessage =>
      'Ten użytkownik nie jest już połączony z czatem głosowym.';

  @override
  String get voiceModerationUnknownMemberTitle => 'Nie znaleziono członka';

  @override
  String get voiceModerationUnknownMemberMessage =>
      'Tego użytkownika nie ma już w społeczności. Odśwież i spróbuj ponownie.';

  @override
  String get voiceJoinTimedOut =>
      'Nie możesz dołączyć, gdy masz nałożone czasowe ograniczenie.';

  @override
  String get voiceJoinClaimAccount =>
      'Dokończ rejestrację konta, aby dołączyć do tego kanału głosowego.';

  @override
  String get voiceJoinClaimAccountDirectCall =>
      'Dokończ rejestrację konta, aby rozpoczynać rozmowy 1:1 lub do nich dołączać.';

  @override
  String get voiceJoinUserLimit =>
      'Ten kanał głosowy osiągnął limit użytkowników. Spróbuj ponownie później lub dołącz do innego kanału.';

  @override
  String get voiceJoinConnectionLimit =>
      'Osiągnięto limit połączeń dla tego kanału głosowego.';

  @override
  String get voiceJoinChannelUnavailable =>
      'Ten kanał głosowy jest już niedostępny.';

  @override
  String get avatarUploadFailedTitle => 'Nie udało się przesłać awatara';

  @override
  String get bannerUploadFailedTitle => 'Nie udało się przesłać banera';

  @override
  String get animatedImageUseStatic => 'Prześlij zamiast tego statyczny obraz.';

  @override
  String get passkeyDeleteFailedTitle => 'Nie udało się usunąć klucza dostępu';

  @override
  String get premiumPaymentsUnavailableTitle => 'Płatności są niedostępne';

  @override
  String get premiumPaymentsUnavailableMessage =>
      'Płatności są tymczasowo niedostępne. Spróbuj ponownie za chwilę.';

  @override
  String get premiumNoSubscriptionTitle => 'Brak aktywnej subskrypcji';

  @override
  String get premiumNoSubscriptionMessage =>
      'Nie znaleźliśmy aktywnej subskrypcji na tym koncie. Odśwież i spróbuj ponownie.';

  @override
  String get premiumAlreadyCancelingTitle => 'Anulowanie już zaplanowane';

  @override
  String get premiumAlreadyCancelingMessage =>
      'Twoja subskrypcja jest już ustawiona do anulowania z końcem okresu rozliczeniowego.';

  @override
  String get premiumNotCancelingTitle =>
      'Anulowanie subskrypcji nie jest zaplanowane';

  @override
  String get premiumNotCancelingMessage =>
      'Twoja subskrypcja nie jest ustawiona na anulowanie, więc nie ma nic do ponownej aktywacji.';

  @override
  String get premiumCancelFailedTitle => 'Nie udało się anulować subskrypcji';

  @override
  String get premiumCancelFailedMessage =>
      'Coś poszło nie tak podczas anulowania subskrypcji. Spróbuj ponownie za chwilę.';

  @override
  String get premiumReactivateFailedTitle =>
      'Nie udało się ponownie aktywować subskrypcji';

  @override
  String get premiumReactivateFailedMessage =>
      'Coś poszło nie tak podczas ponownej aktywacji subskrypcji. Spróbuj ponownie za chwilę.';

  @override
  String get premiumRefundConfirmTitle => 'Uzyskać zwrot za ostatni zakup?';

  @override
  String get premiumRefundConfirmBody =>
      'Spowoduje to zwrot środków za ostatnią fakturę i anulowanie powiązanej subskrypcji. Przez 30 dni nie będzie można ponownie samodzielnie uzyskać zwrotu.';

  @override
  String get premiumRefundConfirm => 'Uzyskaj zwrot za zakup';

  @override
  String get premiumRefundIssuedToast =>
      'Zwrot środków zrealizowany. Zaksięgowanie może potrwać kilka dni roboczych.';

  @override
  String get premiumRefundOutsideWindowTitle => 'Poza okresem zwrotu środków';

  @override
  String get premiumRefundOutsideWindowMessage =>
      'Upłynął termin zwrotu za Twój ostatni zakup. Skontaktuj się z pomocą techniczną w przypadku problemów z płatnościami.';

  @override
  String get premiumRefundCooldownTitle => 'Niedawno dokonano zwrotu środków';

  @override
  String get premiumRefundCooldownMessage =>
      'Niedawno skorzystano już z samodzielnego zwrotu środków. Kolejny zwrot będzie możliwy po zakończeniu okresu oczekiwania.';

  @override
  String get premiumRefundNothingTitle => 'Nic do zwrotu';

  @override
  String get premiumRefundNothingMessage =>
      'Nie znaleźliśmy na tym koncie niedawnego zakupu, za który można uzyskać zwrot.';

  @override
  String get premiumRefundFailedTitle =>
      'Nie udało się zwrócić środków za ten zakup';

  @override
  String get premiumRefundFailedMessage =>
      'Coś poszło nie tak podczas przetwarzania zwrotu. Skontaktuj się z pomocą techniczną, jeśli problem będzie się powtarzał.';

  @override
  String get premiumVerifyEmailTitle => 'Najpierw zweryfikuj swój adres e-mail';

  @override
  String premiumVerifyEmailBody(String productName) {
    return 'Musisz zweryfikować swój adres e-mail, zanim kupisz $productName.';
  }

  @override
  String get premiumCheckoutBlockedTitle => 'Płatność niedostępna';

  @override
  String premiumCheckoutBlockedBody(String supportEmail) {
    return 'Płatność jest zablokowana dla tego konta. Jeśli potrzebujesz pomocy, napisz na $supportEmail.';
  }

  @override
  String get premiumCheckoutBlockedBodySelfHosted =>
      'Płatność jest zablokowana dla tego konta.';

  @override
  String splashGatewayUnreachable(String domain) {
    return 'Nie można połączyć się z $domain. Sprawdź połączenie z internetem i spróbuj ponownie.';
  }

  @override
  String get appLockSettingTitle => 'Blokada aplikacji';

  @override
  String get appLockConfigure => 'Konfiguruj';

  @override
  String get appLockSettingDescription =>
      'OpenPak poprosi o kod PIN, gdy aplikacja pozostanie w tle przez wybrany czas. Blokada aplikacji dotyczy każdego konta na tym urządzeniu.';

  @override
  String get appLockTimeoutLabel => 'Zablokuj po';

  @override
  String get appLockTimeoutImmediately => 'Natychmiast';

  @override
  String get appLockTimeoutThirtySeconds => '30 sekundach';

  @override
  String get appLockTimeoutOneMinute => '1 minucie';

  @override
  String get appLockTimeoutFiveMinutes => '5 minutach';

  @override
  String get appLockTimeoutFifteenMinutes => '15 minutach';

  @override
  String get appLockTimeoutOneHour => '1 godzinie';

  @override
  String get appLockTurnOff => 'Wyłącz blokadę aplikacji';

  @override
  String get appLockTurnOffConfirmTitle => 'Wyłączyć blokadę aplikacji?';

  @override
  String get appLockTurnOffConfirmBody =>
      'OpenPak będzie otwierać się bez pytania o kod PIN.';

  @override
  String get appLockEnterCurrentPinTitle => 'Wpisz kod PIN';

  @override
  String appLockEnterCurrentPinSubtitle(int digits) {
    return 'Wpisz obecny $digits-cyfrowy kod PIN, aby kontynuować.';
  }

  @override
  String get appLockSetPinTitle => 'Ustaw kod PIN';

  @override
  String appLockCreatePinSubtitle(int digits) {
    return 'Wybierz $digits-cyfrowy kod PIN.';
  }

  @override
  String get appLockConfirmPinSubtitle =>
      'Wpisz kod PIN ponownie, aby potwierdzić';

  @override
  String get appLockPinMismatch =>
      'Kody PIN nie są takie same. Spróbuj ponownie.';

  @override
  String get appLockTooManyAttemptsShort =>
      'Zbyt wiele prób. Poczekaj przed kolejną próbą.';

  @override
  String get appLockUnlockTitle => 'Odblokuj OpenPak';

  @override
  String appLockUnlockSubtitlePin(int digits) {
    return 'Wpisz swój $digits-cyfrowy kod PIN';
  }

  @override
  String appLockCooldownMessage(String time) {
    return 'Zbyt wiele prób. Spróbuj ponownie za $time.';
  }

  @override
  String get appLockWrongPin => 'Nieprawidłowy kod PIN';

  @override
  String get appLockForgotPin => 'Nie pamiętasz kodu PIN? Wyloguj się';

  @override
  String get appLockSignOutConfirmTitle =>
      'Wylogować się i wyłączyć blokadę aplikacji?';

  @override
  String get appLockSignOutConfirmBody =>
      'Wszystkie konta na tym urządzeniu zostaną wylogowane, a blokada aplikacji zostanie wyłączona.';

  @override
  String get appLockBiometricReason => 'Odblokuj OpenPak';

  @override
  String get appLockPinFieldLabel => 'PIN';

  @override
  String get appLockBiometricFailed =>
      'Weryfikacja nie powiodła się. Spróbuj ponownie.';

  @override
  String get appLockBiometricFaceId => 'Face ID';

  @override
  String get appLockBiometricFaceUnlock => 'rozpoznawanie twarzy';

  @override
  String get appLockBiometricFingerprint => 'odcisk palca';

  @override
  String get appLockBiometricTouchId => 'Touch ID';

  @override
  String get appLockBiometricGeneric => 'biometria';

  @override
  String appLockUseBiometric(String method) {
    return 'Użyj: $method';
  }

  @override
  String appLockUnlockSubtitleWithBiometric(String method) {
    return 'Użyj: $method lub wpisz kod PIN';
  }

  @override
  String appLockBiometricSwitchLabel(String method) {
    return 'Odblokowuj przez: $method';
  }

  @override
  String get appLockSetPinButton => 'Ustaw PIN';

  @override
  String get appLockChangePinButton => 'Zmień PIN';

  @override
  String get appLockRowDescription => 'Wymagaj kodu PIN, aby otworzyć OpenPak';

  @override
  String appLockRowDescriptionEnabled(String duration) {
    return 'Włączona. Blokuje po $duration w tle.';
  }

  @override
  String get appLockRowDescriptionEnabledImmediately =>
      'Włączona. Blokuje natychmiast po opuszczeniu OpenPak.';

  @override
  String appLockRowDescriptionWithBiometric(String method) {
    return 'Wymagaj kodu PIN lub metody $method, aby otworzyć OpenPak';
  }

  @override
  String get appLockBiometricSwitchHint => 'Twój kod PIN nadal będzie działać';

  @override
  String appLockBiometricEither(String first, String second) {
    return '$first lub $second';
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
  String get oxygenUpdateAvailable => 'Dostępna aktualizacja';

  @override
  String get oxygenUpdating => 'Aktualizowanie…';

  @override
  String oxygenUpdatingProgress(int percent) {
    return 'Aktualizowanie… $percent%';
  }

  @override
  String get desktopDownloadsView => 'Wyświetl pobrane';

  @override
  String desktopDownloadsViewActive(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString pobrań w toku',
      many: '$countString pobrań w toku',
      few: '$countString pobierania w toku',
      one: '$countString pobieranie w toku',
    );
    return 'Wyświetl pobrane. $_temp0';
  }

  @override
  String get desktopDownloadsTitle => 'Pobrane';

  @override
  String get desktopDownloadsClear => 'Wyczyść listę';

  @override
  String get desktopDownloadsShowInFolder => 'Pokaż w folderze';

  @override
  String get desktopDownloadsCancel => 'Anuluj pobieranie';

  @override
  String get desktopDownloadsRemove => 'Usuń z listy';

  @override
  String get desktopDownloadsCompleted => 'Ukończono';

  @override
  String get desktopDownloadsCancelled =>
      'Anulowano. Częściowo pobrany plik został usunięty.';

  @override
  String get desktopDownloadsFileMissing =>
      'Plik został przeniesiony lub usunięty.';

  @override
  String get desktopDownloadsFailed => 'Niepowodzenie';

  @override
  String get desktopDownloadsStarting => 'Rozpoczynanie';

  @override
  String desktopDownloadsProgress(String progress, String total) {
    return '$progress z $total';
  }

  @override
  String get desktopDownloadCompleteToast => 'Pobieranie ukończone';

  @override
  String desktopTrayShow(String productName) {
    return 'Pokaż $productName';
  }

  @override
  String desktopTrayHide(String productName) {
    return 'Ukryj $productName';
  }

  @override
  String desktopBadgeUnreadMessages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Nieprzeczytane wiadomości: $countString';
  }

  @override
  String get desktopTrayOpenSettings => 'Otwórz ustawienia';

  @override
  String get desktopTrayStatus => 'Status';

  @override
  String get desktopTrayAccounts => 'Konta';

  @override
  String get desktopTrayMuteMic => 'Wycisz mikrofon';

  @override
  String get desktopTrayUnmuteMic => 'Wyłącz wyciszenie mikrofonu';

  @override
  String get desktopTrayDeafen => 'Wyłącz dźwięk';

  @override
  String get desktopTrayUndeafen => 'Włącz dźwięk';

  @override
  String desktopTrayDisconnectFrom(String channel) {
    return 'Rozłącz z $channel';
  }

  @override
  String get desktopTrayDisconnectVoice => 'Rozłącz z kanałem głosowym';

  @override
  String get desktopTrayCheckForUpdates => 'Sprawdź aktualizacje';

  @override
  String desktopTrayUpdateNow(String productName) {
    return 'Zaktualizuj $productName teraz';
  }

  @override
  String get desktopTrayCopyBuildInfo => 'Kopiuj informacje o kompilacji';

  @override
  String desktopTrayRestart(String productName) {
    return 'Uruchom ponownie $productName';
  }

  @override
  String desktopTrayQuit(String productName) {
    return 'Zakończ $productName';
  }

  @override
  String get userSettingsNavDesktop => 'Komputer';

  @override
  String get desktopSettingsWindowSectionTitle => 'Okno aplikacji';

  @override
  String get desktopSettingsShowTrayIcon =>
      'Pokaż ikonę w zasobniku systemowym';

  @override
  String get desktopSettingsShowMenuBarIcon => 'Pokaż ikonę na pasku menu';

  @override
  String get desktopSettingsMinimizeToTray => 'Minimalizuj do zasobnika';

  @override
  String get desktopSettingsMinimizeToMenuBar => 'Minimalizuj do paska menu';

  @override
  String get desktopSettingsCloseToTray => 'Zamykaj do zasobnika';

  @override
  String get desktopSettingsCloseToMenuBar => 'Zamykaj do paska menu';

  @override
  String get desktopSettingsLaunchAtLogin => 'Uruchamiaj przy logowaniu';

  @override
  String get desktopSettingsStartMinimized => 'Uruchamiaj zminimalizowaną';

  @override
  String get desktopSettingsStartMinimizedTrayDescription =>
      'Po uruchomieniu przy logowaniu startuj w zasobniku systemowym zamiast otwierać okno';

  @override
  String get desktopSettingsStartMinimizedMenuBarDescription =>
      'Po uruchomieniu przy logowaniu startuj na pasku menu zamiast otwierać okno';

  @override
  String get desktopSettingsRememberWindowState =>
      'Zapamiętaj rozmiar i położenie okna';

  @override
  String get desktopSettingsColoredTrayIcon =>
      'Używaj kolorowej ikony w zasobniku';

  @override
  String get desktopSettingsColoredTrayIconDescription =>
      'Pokazuj pełnokolorową ikonę zamiast monochromatycznej dopasowanej do paska zadań.';

  @override
  String get desktopSettingsUnreadLauncherBadge =>
      'Pokazuj plakietkę na ikonie dla nieprzeczytanych wiadomości';

  @override
  String get desktopSettingsUnreadLauncherBadgeDescription =>
      'Paski zadań w systemie Linux mogą wyświetlać tylko liczby, więc nieprzeczytane wiadomości bez wzmianek wyświetlają się jako 1. Wzmianki zawsze pokazują dokładną liczbę.';

  @override
  String get desktopSettingsDarkTaskbarBadge =>
      'Używaj ciemnej plakietki na pasku zadań';

  @override
  String get desktopSettingsDarkTaskbarBadgeDescription =>
      'Rysuj plakietkę nieprzeczytanych na przycisku paska zadań w kolorze ciemnoszarym zamiast czerwonego.';

  @override
  String get desktopSettingsUseNativeTitleBar =>
      'Używaj natywnego paska tytułu';

  @override
  String get desktopSettingsRestartRequiredDescription =>
      'Zacznie obowiązywać po ponownym uruchomieniu aplikacji.';

  @override
  String get desktopSettingsTrayIconColorTitle => 'Kolor ikony zasobnika';

  @override
  String get desktopSettingsTrayIconColorColoredNotice =>
      'Wyłącz kolorową ikonę zasobnika, aby wybrać tutaj kolor.';

  @override
  String get desktopSettingsTrayIconColorAuto => 'Dopasuj do paska zadań';

  @override
  String get desktopSettingsTrayIconColorAutoDescription =>
      'Wybieraj biały lub czarny kolor zależnie od koloru paska zadań lub panelu.';

  @override
  String get desktopSettingsTrayIconColorWhite => 'Biały';

  @override
  String get desktopSettingsTrayIconColorBlack => 'Czarny';

  @override
  String get desktopBadgeUnreadMessagesNoCount => 'Nieprzeczytane wiadomości';

  @override
  String get notificationsInAppLabel => 'Pokazuj powiadomienia w aplikacji';

  @override
  String get notificationsInAppDescription =>
      'Pokazuj baner u góry ekranu, gdy podczas korzystania z aplikacji nadejdzie nowa wiadomość.';

  @override
  String get inAppNotificationSemanticsHint =>
      'Dotknij dwukrotnie, aby otworzyć. Przesuń w lewo, aby zobaczyć następne powiadomienie.';

  @override
  String get notificationsUnreadMessageBadgeLabel =>
      'Włącz plakietkę nieprzeczytanych wiadomości';

  @override
  String get keybindActionPushToTalk => 'Naciśnij i mów';

  @override
  String get keybindActionPushToMute => 'Naciśnij, aby wyciszyć';

  @override
  String get keybindActionToggleVoiceActivity =>
      'Przełącz wykrywanie głosu / naciśnij i mów';

  @override
  String get keybindRecorderSemanticLabel => 'Nagraj skrót';

  @override
  String get keybindRecorderRecording =>
      'Naciśnij kombinację klawiszy lub przycisk myszy…';

  @override
  String get keybindRecorderUnassigned => 'Nieprzypisano';

  @override
  String get keybindMouseButtonLeft => 'Lewy przycisk myszy';

  @override
  String get keybindMouseButtonMiddle => 'Środkowy przycisk myszy';

  @override
  String get keybindMouseButtonRight => 'Prawy przycisk myszy';

  @override
  String get keybindMouseButtonBack => 'Przycisk Wstecz myszy';

  @override
  String get keybindMouseButtonForward => 'Przycisk Dalej myszy';

  @override
  String keybindMouseButtonNumber(int button) {
    return 'Przycisk myszy $button';
  }

  @override
  String get keybindsCustomSectionTitle => 'Własne skróty';

  @override
  String get keybindsCustomSectionDescription =>
      'Dodaj własne skróty. Własny skrót zastępuje wbudowany skrót dla tej samej akcji.';

  @override
  String get keybindsAddKeybind => 'Dodaj skrót';

  @override
  String get keybindsRemoveKeybind => 'Usuń skrót';

  @override
  String get keybindsChooseAction => 'Wybierz akcję';

  @override
  String get keybindsDisableBuiltinLabel => 'Wyłącz wbudowane skróty';

  @override
  String get keybindsDisableBuiltinDescription =>
      'Będą działać wyłącznie Twoje własne skróty.';

  @override
  String get keybindsSyncAcrossDevicesLabel =>
      'Synchronizuj skróty między urządzeniami';

  @override
  String get keybindsSyncAcrossDevicesDescription =>
      'Używaj tych samych własnych skrótów i ustawień „naciśnij i mów” na każdym urządzeniu zalogowanym na to konto.';

  @override
  String get audioAndVideoInputModeTitle => 'Tryb wejścia';

  @override
  String get audioAndVideoPushToTalkLabel => 'Naciśnij i mów';

  @override
  String get audioAndVideoPushToTalkDescription =>
      'Mikrofon nadaje tylko wtedy, gdy przytrzymujesz klawisz „naciśnij i mów”, a aplikacja jest aktywna.';

  @override
  String get audioAndVideoPushToTalkKeybindLabel => 'Skrót „naciśnij i mów”';

  @override
  String get audioAndVideoReleaseDelayLabel => 'Opóźnienie wyłączenia';

  @override
  String get audioAndVideoReleaseDelayDescription =>
      'Jak długo mikrofon pozostaje włączony po puszczeniu klawisza.';

  @override
  String audioAndVideoReleaseDelayMilliseconds(int milliseconds) {
    return '$milliseconds ms';
  }

  @override
  String audioAndVideoReleaseDelaySeconds(String seconds) {
    return '$seconds s';
  }

  @override
  String get audioAndVideoAutoActivityThresholdLabel =>
      'Automatyczny próg aktywności';

  @override
  String get audioAndVideoAutoActivityThresholdDescription =>
      'Wyłącz, aby samodzielnie ustalić, jak głośno musisz mówić, by mikrofon zaczął nadawać.';

  @override
  String get audioAndVideoActivityThresholdLabel => 'Próg aktywności';

  @override
  String get audioAndVideoActivityThresholdDescription =>
      'Mikrofon nadaje, gdy poziom dźwięku przekroczy tę wartość. Użyj testu mikrofonu, aby sprawdzić głośność.';

  @override
  String get audioAndVideoShowConnectionIdsLabel =>
      'Pokazuj identyfikatory połączeń';

  @override
  String get audioAndVideoShowConnectionIdsDescription =>
      'Wyświetlaj identyfikator połączenia w panelu połączenia głosowego — przydatne przy zgłaszaniu problemów z rozmową.';

  @override
  String get advancedSettingDisableScreenSharePipLabel =>
      'Wyłącz obraz w obrazie dla udostępniania ekranu';

  @override
  String get advancedSettingScreenShareAv1OptInLabel =>
      'Zezwól na udostępnianie ekranu w AV1';

  @override
  String get advancedSettingScreenShareHevcOptInLabel =>
      'Zezwól na udostępnianie ekranu w H.265 (HEVC)';

  @override
  String get advancedSettingScreenShareOptInDescription =>
      'Domyślnie wyłączone, ponieważ może powodować problemy ze zgodnością u widzów.';

  @override
  String get entranceSoundSectionTitle => 'Dźwięk powitalny';

  @override
  String get entranceSoundSectionDescription =>
      'Odtwarzaj krótki dźwięk słyszalny dla wszystkich po dołączeniu do kanału głosowego.';

  @override
  String get entranceSoundUnavailable =>
      'Własne dźwięki powitalne nie są dostępne na Twoim koncie.';

  @override
  String get entranceSoundLoadFailed =>
      'Nie udało się wczytać Twoich dźwięków powitalnych.';

  @override
  String get entranceSoundUploadFailed =>
      'Nie udało się przesłać tego dźwięku. Użyj pliku MP3, OGG, M4A lub WAV o długości do 5,2 sekundy.';

  @override
  String get entranceSoundUpdateFailed =>
      'Nie udało się zaktualizować dźwięku powitalnego.';

  @override
  String get entranceSoundTooLarge => 'Ten plik jest większy niż 1 MB.';

  @override
  String get entranceSoundAppliesTo => 'Dotyczy';

  @override
  String get entranceSoundScopeGlobal =>
      'Wszystkie społeczności i wiadomości prywatne';

  @override
  String get entranceSoundScopeGlobalDescription =>
      'Używany domyślnie, chyba że nadpisze go dźwięk dla społeczności lub wiadomości prywatnych.';

  @override
  String get entranceSoundScopeGuilds => 'Wszystkie społeczności';

  @override
  String get entranceSoundScopeGuildsDescription =>
      'Używany w społecznościach, które nie mają własnego dźwięku.';

  @override
  String get entranceSoundScopeDms => 'Wiadomości prywatne';

  @override
  String get entranceSoundScopeDmsDescription =>
      'Używany podczas wszystkich połączeń w wiadomościach prywatnych.';

  @override
  String get entranceSoundScopeGuildDescription =>
      'Używany tylko w tej społeczności.';

  @override
  String get entranceSoundNone => 'Brak dźwięku';

  @override
  String entranceSoundDuration(String seconds) {
    return '$seconds s';
  }

  @override
  String get entranceSoundPreview => 'Odtwórz dźwięk';

  @override
  String get entranceSoundDelete => 'Usuń z biblioteki';

  @override
  String get entranceSoundUpload => 'Prześlij nowy';

  @override
  String entranceSoundLibraryCount(int count, int max) {
    return 'Biblioteka: $count z $max';
  }

  @override
  String get streamerModeSectionTitle => 'Tryb streamera';

  @override
  String get streamerModeSectionDescription =>
      'Ukryj dane osobowe i wycisz aplikację podczas transmisji lub udostępniania ekranu.';

  @override
  String get streamerModeEnableLabel => 'Włącz tryb streamera';

  @override
  String get streamerModeAutoEnableLabel =>
      'Automatycznie włączaj tryb streamera';

  @override
  String get streamerModeAutoEnableDescription =>
      'Włącza się, gdy działa OBS lub XSplit.';

  @override
  String get streamerModeHidePersonalLabel => 'Ukryj dane osobowe';

  @override
  String get streamerModeHidePersonalDescription =>
      'Ukrywa adres e-mail, połączone konta i notatki.';

  @override
  String get streamerModeHideInviteLinksLabel => 'Ukryj linki zaproszeń';

  @override
  String get streamerModeHideInviteLinksDescription =>
      'Linki zaproszeń są ukryte, ale nadal można je skopiować.';

  @override
  String get streamerModeDisableSoundsLabel =>
      'Wyłącz wszystkie efekty dźwiękowe';

  @override
  String get streamerModeDisableNotificationsLabel => 'Wyłącz powiadomienia';

  @override
  String get streamerModeNagbarMessage =>
      'Tryb streamera jest włączony. Dane osobowe są ukryte.';

  @override
  String get streamerModeNagbarDisable => 'Wyłącz';

  @override
  String get languageAndTimeRegionalFormatTitle => 'Format regionalny';

  @override
  String get languageAndTimeRegionalFormatDescription =>
      'Daty, godziny i liczby używają tego formatu. Ceny pozostają w walucie kraju rozliczeniowego.';

  @override
  String get languageAndTimeRegionalFormatSearch => 'Szukaj formatów…';

  @override
  String get languageAndTimeRegionalFormatSameAsLanguage =>
      'Taki sam jak język';

  @override
  String get languageAndTimeRegionalFormatSystem => 'Format systemowy';

  @override
  String get languageAndTimeDateFormatTitle => 'Format daty';

  @override
  String get languageAndTimeDateFormatAuto => 'Automatyczny';

  @override
  String get languageAndTimeDateFormatIso => 'ISO 8601';

  @override
  String get languageAndTimeDateFormatDayFirst => 'Najpierw dzień';

  @override
  String get languageAndTimeDateFormatMonthFirst => 'Najpierw miesiąc';

  @override
  String get languageAndTimeFormatSyncFailed =>
      'Nie udało się zapisać formatu. Spróbuj ponownie.';

  @override
  String get advancedSettingSequentialFileSendLabel =>
      'Wysyłaj wiadomości z plikami po kolei';

  @override
  String get advancedSettingSequentialFileSendDescription =>
      'Poczekaj na zakończenie wcześniejszych przesłań, aby wiadomości z plikami docierały w kolejności wysłania.';

  @override
  String get advancedSettingKeepAttachmentsOnEmptyEditLabel =>
      'Zachowuj załączniki przy czyszczeniu edycji';

  @override
  String get advancedSettingKeepAttachmentsOnEmptyEditDescription =>
      'Zapisanie edycji bez tekstu zachowuje załączniki zamiast nie robić nic.';

  @override
  String get advancedSettingDoubleClickActionsLabel =>
      'Kliknij dwukrotnie wiadomość, aby edytować lub odpowiedzieć';

  @override
  String get advancedSettingDoubleClickActionsDescription =>
      'Kliknij dwukrotnie własną wiadomość, aby ją edytować, lub cudzą, aby na nią odpowiedzieć.';

  @override
  String get messagesMediaConvertEmoticonsLabel =>
      'Zamieniaj emotikony na emoji';

  @override
  String get messagesMediaConvertEmoticonsDescription =>
      'Zamienia tekst taki jak :) na 🙂 podczas wysyłania wiadomości.';

  @override
  String get languageAndTimeSpellcheckTitle => 'Sprawdzanie pisowni';

  @override
  String get languageAndTimeSpellcheckLabel => 'Włącz sprawdzanie pisowni';

  @override
  String get languageAndTimeSpellcheckDescription =>
      'Podkreślaj błędnie napisane słowa podczas pisania wiadomości.';

  @override
  String get securityPasskeyTwoFactorLabel =>
      'Wymagaj klucza dostępu jako drugiego składnika';

  @override
  String get securityPasskeyTwoFactorDescription =>
      'Pytaj o klucz dostępu po wpisaniu hasła podczas logowania.';

  @override
  String get securityPasskeyTwoFactorFailed =>
      'Nie udało się zaktualizować uwierzytelniania dwuskładnikowego kluczem dostępu.';

  @override
  String get advancedSettingShowHelpButtonLabel =>
      'Pokaż przycisk centrum pomocy';

  @override
  String get advancedSettingShowHelpButtonDescription =>
      'Pokaż przycisk ze znakiem zapytania u dołu listy społeczności.';

  @override
  String get advancedSettingsCategoryExperimental => 'Eksperymentalne';

  @override
  String get advancedSettingHideBlockedMessagesLabel =>
      'Ukryj wiadomości od zablokowanych użytkowników';

  @override
  String get advancedSettingHideBlockedMessagesDescription =>
      'Wiadomości od zablokowanych osób są usuwane z czatu zamiast pokazywać zwinięty wiersz.';

  @override
  String get accessibilityAnimateGifPickerLabel =>
      'Odtwarzaj GIF-y w selektorze GIF-ów';

  @override
  String get guildVanityUrlTitle => 'Własny adres URL';

  @override
  String get guildVanityUrlDescription =>
      'Nadaj swojej społeczności własny link zaproszenia. Pozostaw puste, aby go usunąć.';

  @override
  String get guildVanityUrlHint => 'twoja-spolecznosc';

  @override
  String get guildVanityUrlSave => 'Zapisz';

  @override
  String guildVanityUrlUses(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count użycia',
      many: '$count użyć',
      few: '$count użycia',
      one: '1 użycie',
    );
    return '$_temp0';
  }

  @override
  String get guildVanityUrlSaved => 'Zapisano własny adres URL.';

  @override
  String get guildVanityUrlRemoved => 'Twój własny adres URL został usunięty.';

  @override
  String get guildVanityUrlSaveFailed =>
      'Nie udało się zapisać własnego adresu URL. Może być już zajęty.';

  @override
  String get guildVanityUrlLoadFailed =>
      'Nie udało się wczytać własnego adresu URL. Spróbuj ponownie.';

  @override
  String get guildVanityUrlTooShort =>
      'Własny adres URL musi mieć co najmniej 2 znaki.';

  @override
  String get guildVanityUrlTooLong =>
      'Własny adres URL może mieć maksymalnie 32 znaki.';

  @override
  String get guildVanityUrlInvalidCharacters =>
      'Własny adres URL może zawierać wyłącznie litery, cyfry i myślniki pomiędzy nimi.';

  @override
  String get operatorPassWallTitle => 'Ściana Operatorów';

  @override
  String get operatorPassWallShowMeLabel => 'Pokaż mnie na ścianie';

  @override
  String get operatorPassWallSendChangesLabel =>
      'Przesyłaj zmiany profilu na ścianę';

  @override
  String get operatorPassWallReleaseListLabel =>
      'Dodaj moją nazwę do rocznej listy Operatorów';

  @override
  String get operatorPassWallReleaseListDescription =>
      'Każda roczna lista trafia do opisu wydania OpenPak oraz pliku w kodzie źródłowym. Wcześniejszych wersji i kopii utworzonych przez innych nie można wycofać.';

  @override
  String get operatorPassLabsTitle => 'OpenPak Labs';

  @override
  String get operatorPassLabsDescription =>
      'Twoja przepustka otwiera kanał #operators w OpenPak Labs, gdzie możesz rozmawiać o self-hostingu, botach i API.';

  @override
  String get operatorPassShowOperatorsLabel => 'Pokaż #operators';

  @override
  String get operatorPassShowOperatorsDescription =>
      'Wyłączenie tej opcji odbiera dostęp do #operators, dopóki nie włączysz jej ponownie.';

  @override
  String get operatorPassGreetingLabel => 'Przywitaj mnie na #operators';

  @override
  String get operatorPassGreetingDescription =>
      'Przywitamy Cię po imieniu na #operators jeden raz, wkrótce po dostarczeniu przepustki lub włączeniu tej opcji.';

  @override
  String get operatorPassUpdateFailed =>
      'Nie udało się zaktualizować ustawień Operator Pass.';

  @override
  String get macPermissionMicrophone => 'Mikrofon';

  @override
  String get macPermissionCamera => 'Aparat';

  @override
  String get macPermissionScreenRecording => 'Nagrywanie ekranu';

  @override
  String get macPermissionInputMonitoring => 'Monitorowanie wprowadzania';

  @override
  String get macPermissionMicrophonePurpose =>
      'Pozwala innym słyszeć Cię podczas połączeń.';

  @override
  String get macPermissionCameraPurpose =>
      'Pozwala innym widzieć Cię na wideo.';

  @override
  String get macPermissionScreenRecordingPurpose =>
      'Pozwala udostępniać ekran lub okno.';

  @override
  String get macPermissionInputMonitoringPurpose =>
      'Pozwala na działanie funkcji „naciśnij i mów” oraz skrótów w innych aplikacjach.';

  @override
  String get macPermissionAllow => 'Zezwól';

  @override
  String get macPermissionOpenSystemSettings => 'Otwórz Ustawienia systemowe';

  @override
  String macPermissionQuitPromptAdvice(String productName) {
    return 'Jeśli macOS poprosi o zakończenie i ponowne otwarcie $productName, wybierz Później.';
  }

  @override
  String get macPermissionAllowed => 'Dozwolone';

  @override
  String get macPermissionNotAllowed => 'Niedozwolone';

  @override
  String get macPermissionNotNow => 'Nie teraz';

  @override
  String get macPermissionRelaunchToApply => 'Uruchom ponownie, aby zastosować';

  @override
  String macPermissionProgress(int current, int total) {
    return 'Krok $current z $total';
  }

  @override
  String get macPermissionsSettingsTitle => 'Uprawnienia macOS';

  @override
  String macPermissionsSettingsDescription(String productName) {
    return 'Sprawdź uprawnienia używane przez $productName do głosu, wideo, udostępniania ekranu i skrótów.';
  }

  @override
  String audioAndVideoEnablePlatformPermission(String permissionName) {
    return 'Włącz uprawnienie: $permissionName';
  }

  @override
  String audioAndVideoPushToTalkPermissionLimited(
    String productName,
    String permissionName,
  ) {
    return 'Funkcja „naciśnij i mów” działa tylko wtedy, gdy okno $productName jest aktywne, dopóki nie włączysz uprawnienia $permissionName.';
  }

  @override
  String get audioAndVideoPushToTalkGlobalDescription =>
      'Mikrofon nadaje tylko wtedy, gdy przytrzymujesz klawisz „naciśnij i mów”.';

  @override
  String get mediaPermissionBlockedMicrophoneTitle =>
      'Wymagane uprawnienie do mikrofonu';

  @override
  String get mediaPermissionBlockedCameraTitle =>
      'Wymagane uprawnienie do kamery';

  @override
  String get mediaPermissionBlockedScreenTitle =>
      'Wymagane uprawnienie do nagrywania ekranu';

  @override
  String mediaPermissionBlockedMicrophoneBody(String productName) {
    return '$productName potrzebuje dostępu do mikrofonu. Zezwól na dostęp do mikrofonu w ustawieniach prywatności systemu operacyjnego i uruchom aplikację ponownie.';
  }

  @override
  String mediaPermissionBlockedCameraBody(String productName) {
    return '$productName potrzebuje dostępu do kamery. Zezwól na dostęp do kamery w ustawieniach prywatności systemu operacyjnego i uruchom aplikację ponownie.';
  }

  @override
  String mediaPermissionBlockedScreenBody(String productName) {
    return '$productName potrzebuje dostępu do nagrywania ekranu. Zezwól na nagrywanie ekranu w ustawieniach prywatności systemu operacyjnego i uruchom aplikację ponownie.';
  }

  @override
  String get messageAuthorMenuMention => 'Wspomnij';

  @override
  String get messageAuthorMenuCopyWebhookId => 'Kopiuj ID webhooka';

  @override
  String reactionTooltipReactedBy(String emojiName, String reactors) {
    return '$emojiName — reakcja od: $reactors';
  }

  @override
  String reactionTooltipOthers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count innych osób',
      many: '$count innych osób',
      few: '$count inne osoby',
      one: '1 inna osoba',
    );
    return '$_temp0';
  }

  @override
  String reactionTooltipListPair(String first, String second) {
    return '$first i $second';
  }

  @override
  String reactionTooltipListMany(String items, String last) {
    return '$items oraz $last';
  }

  @override
  String get reactionTooltipViewAll =>
      'Kliknij, aby zobaczyć wszystkie reakcje';

  @override
  String get emojiMenuFavorite => 'Dodaj emoji do ulubionych';

  @override
  String get emojiMenuUnfavorite => 'Usuń emoji z ulubionych';

  @override
  String get emojiMenuCopyUrl => 'Kopiuj adres URL emoji';

  @override
  String get emojiMenuOpenInBrowser => 'Otwórz emoji w przeglądarce';

  @override
  String get emojiMenuCopyId => 'Kopiuj ID emoji';

  @override
  String get stickerMenuFavorite => 'Dodaj naklejkę do ulubionych';

  @override
  String get stickerMenuUnfavorite => 'Usuń naklejkę z ulubionych';

  @override
  String get stickerMenuCopyId => 'Kopiuj ID naklejki';

  @override
  String get stickerMenuCopyUrl => 'Kopiuj adres URL naklejki';

  @override
  String get stickerMenuOpenInBrowser => 'Otwórz naklejkę w przeglądarce';

  @override
  String get emojiMenuCloneTo => 'Sklonuj emoji do…';

  @override
  String get stickerMenuCloneTo => 'Sklonuj naklejkę do…';

  @override
  String get expressionMenuEmojiSlotsFull => 'Brak wolnych miejsc na emoji';

  @override
  String get expressionMenuStickerSlotsFull =>
      'Brak wolnych miejsc na naklejki';

  @override
  String emojiClonedToast(String sourceName, String targetName) {
    return 'Sklonowano :$sourceName: do $targetName';
  }

  @override
  String stickerClonedToast(String stickerName, String targetName) {
    return 'Sklonowano naklejkę $stickerName do $targetName';
  }

  @override
  String get gifPickerImportFavorites => 'Importuj GIF-y';

  @override
  String get gifPickerExportFavorites => 'Eksportuj adresy URL GIF-ów';

  @override
  String get gifExportFailed =>
      'Nie udało się wyeksportować adresów URL GIF-ów';

  @override
  String get gifImportTitle => 'Importuj ulubione GIF-y';

  @override
  String get gifImportUrlsLabel => 'Adresy URL GIF-ów';

  @override
  String get gifImportInstructions =>
      'Wklej poniżej adresy URL GIF-ów, po jednym w wierszu.';

  @override
  String get gifImportLimitReached => 'Osiągnięto limit ulubionych GIF-ów.';

  @override
  String get gifImportStart => 'Importuj';

  @override
  String get gifImportCancel => 'Anuluj import';

  @override
  String get gifImportClose => 'Zamknij';

  @override
  String get gifImportDone => 'Gotowe';

  @override
  String get gifImportMore => 'Importuj więcej';

  @override
  String get gifImportBackground =>
      'Możesz zamknąć to okno. Import będzie kontynuowany w tle.';

  @override
  String gifImportProgress(
    int processedCount,
    int totalCount,
    int importedCount,
  ) {
    return 'Importowanie… przetworzono $processedCount / $totalCount, dodano $importedCount.';
  }

  @override
  String gifImportComplete(int importedCount) {
    String _temp0 = intl.Intl.pluralLogic(
      importedCount,
      locale: localeName,
      other: 'Import ukończony. Dodano $importedCount GIF-ów.',
      many: 'Import ukończony. Dodano $importedCount GIF-ów.',
      few: 'Import ukończony. Dodano $importedCount GIF-y.',
      one: 'Import ukończony. Dodano 1 GIF.',
    );
    return '$_temp0';
  }

  @override
  String gifImportCompleteWithSkipped(int importedCount, int skippedCount) {
    String _temp0 = intl.Intl.pluralLogic(
      importedCount,
      locale: localeName,
      other:
          'Import ukończony. Dodano $importedCount GIF-ów, pominięto $skippedCount (duplikaty lub przekroczony limit).',
      many:
          'Import ukończony. Dodano $importedCount GIF-ów, pominięto $skippedCount (duplikaty lub przekroczony limit).',
      few:
          'Import ukończony. Dodano $importedCount GIF-y, pominięto $skippedCount (duplikaty lub przekroczony limit).',
      one:
          'Import ukończony. Dodano 1 GIF, pominięto $skippedCount (duplikaty lub przekroczony limit).',
    );
    return '$_temp0';
  }

  @override
  String get mediaViewerDownload => 'Pobierz multimedia';

  @override
  String get mediaViewerRotateClockwise => 'Obróć w prawo';

  @override
  String get mediaViewerRotateCounterclockwise => 'Obróć w lewo';

  @override
  String get mediaViewerResetPosition => 'Zresetuj położenie';

  @override
  String get keybindActionReplyAdjacent =>
      'Odpowiedz na wiadomości powyżej lub poniżej';

  @override
  String get keybindActionEditAdjacent =>
      'Edytuj swoje wiadomości powyżej lub poniżej';

  @override
  String get keybindActionToggleEmbeds => 'Przełącz ukrywanie podglądów';

  @override
  String get chatMediaUrlCopied => 'Skopiowano adres URL do schowka';

  @override
  String get chatMediaMoreActions => 'Więcej akcji dla multimediów';

  @override
  String get chatMediaReverseImageSearch => 'Wyszukiwanie obrazem';

  @override
  String get chatMediaCopyAttachmentId => 'Kopiuj ID załącznika';

  @override
  String get chatMessageRemoveReactions => 'Usuń reakcje';

  @override
  String get searchProviderDefaultHint => 'Domyślny';

  @override
  String get searchProviderPickerWebSearchTitle =>
      'Wybierz wyszukiwarkę internetową';

  @override
  String get searchProviderPickerReverseImageTitle =>
      'Wybierz wyszukiwarkę obrazem';

  @override
  String get searchProviderPickerTranslationTitle =>
      'Wybierz dostawcę tłumaczeń';

  @override
  String get searchProviderPickerWebSearchLabel => 'Wyszukiwarka internetowa';

  @override
  String get searchProviderPickerReverseImageLabel => 'Wyszukiwarka obrazem';

  @override
  String get searchProviderPickerTranslationLabel => 'Dostawca tłumaczeń';

  @override
  String searchProviderPickerWebSearchDescription(
    String productName,
    String settingsPath,
  ) {
    return 'Wybierz, gdzie $productName ma wyszukiwać zaznaczony tekst. Zapamiętamy Twój wybór. Możesz go zmienić lub dodać własnego dostawcę później w $settingsPath.';
  }

  @override
  String searchProviderPickerReverseImageDescription(
    String productName,
    String settingsPath,
  ) {
    return 'Wybierz, dokąd $productName ma wysyłać obrazy do wyszukiwania obrazem. Zapamiętamy Twój wybór. Możesz go zmienić lub dodać własnego dostawcę później w $settingsPath.';
  }

  @override
  String searchProviderPickerTranslationDescription(
    String productName,
    String settingsPath,
  ) {
    return 'Wybierz, dokąd $productName ma wysyłać zaznaczony tekst do tłumaczenia. Zapamiętamy Twój wybór. Możesz go zmienić lub dodać własnego dostawcę później w $settingsPath.';
  }

  @override
  String searchProviderPickerSettingsPath(String settings, String section) {
    return '$settings > $section';
  }

  @override
  String get searchProviderPickerSearchAction => 'Szukaj';

  @override
  String get chatMessageCopySelection => 'Kopiuj';

  @override
  String get chatMessageSearchWeb => 'Szukaj w sieci';

  @override
  String chatMediaCopy(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'image': 'Kopiuj obraz',
      'gif': 'Kopiuj GIF',
      'gifv': 'Kopiuj GIF',
      'video': 'Kopiuj film',
      'audio': 'Kopiuj dźwięk',
      'file': 'Kopiuj link',
      'other': 'Kopiuj multimedia',
    });
    return '$_temp0';
  }

  @override
  String chatMediaCopyLink(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'image': 'Kopiuj link do obrazu',
      'gif': 'Kopiuj link do GIF-a',
      'gifv': 'Kopiuj link do GIF-a',
      'video': 'Kopiuj link do filmu',
      'audio': 'Kopiuj link do dźwięku',
      'file': 'Kopiuj link do pliku',
      'other': 'Kopiuj link',
    });
    return '$_temp0';
  }

  @override
  String chatMediaOpenLink(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'image': 'Otwórz link do obrazu',
      'gif': 'Otwórz link do GIF-a',
      'gifv': 'Otwórz link do GIF-a',
      'video': 'Otwórz link do filmu',
      'audio': 'Otwórz link do dźwięku',
      'file': 'Otwórz link do pliku',
      'other': 'Otwórz link',
    });
    return '$_temp0';
  }

  @override
  String chatMediaDownload(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'image': 'Pobierz obraz',
      'gif': 'Pobierz GIF',
      'gifv': 'Pobierz GIF',
      'video': 'Pobierz film',
      'audio': 'Pobierz dźwięk',
      'file': 'Pobierz plik',
      'other': 'Pobierz multimedia',
    });
    return '$_temp0';
  }

  @override
  String chatMessagePressShortcutToReact(String shortcut) {
    return 'Naciśnij $shortcut, aby zareagować';
  }

  @override
  String get railMenuMarkAllDmsRead =>
      'Oznacz wszystkie wiadomości prywatne jako przeczytane';

  @override
  String get railMenuShowInlineDmList =>
      'Pokaż listę wiadomości prywatnych na pasku';

  @override
  String get railMenuCollapseInlineDmList =>
      'Zwiń listę wiadomości prywatnych na pasku';

  @override
  String get railMenuShowUnreadDmCountWhenCollapsed =>
      'Pokazuj liczbę nieprzeczytanych wiadomości prywatnych po zwinięciu';

  @override
  String get railMenuShowIncomingFriendRequestCount =>
      'Pokazuj liczbę przychodzących zaproszeń do znajomych';

  @override
  String get railMenuMarkAllCommunitiesRead =>
      'Oznacz wszystkie społeczności jako przeczytane';

  @override
  String get railMenuMuteDms => 'Wycisz wiadomości prywatne';

  @override
  String get railMenuUnmuteDms => 'Wyłącz wyciszenie wiadomości prywatnych';

  @override
  String get railMenuDmNotificationSettings =>
      'Ustawienia powiadomień wiadomości prywatnych';

  @override
  String get railMenuDmPrivacySettings =>
      'Ustawienia prywatności wiadomości prywatnych';

  @override
  String get railMenuIncomingCallsNobody => 'Połączenia przychodzące: nikt';

  @override
  String get railMenuIncomingCallsFriendsOnly =>
      'Połączenia przychodzące: tylko znajomi';

  @override
  String get railMenuIncomingCallsEveryone =>
      'Połączenia przychodzące: wszyscy';

  @override
  String get railMenuGroupChatAddsNobody =>
      'Dodawanie do czatów grupowych: nikt';

  @override
  String get railMenuGroupChatAddsFriendsOnly =>
      'Dodawanie do czatów grupowych: tylko znajomi';

  @override
  String get railMenuGroupChatAddsEveryone =>
      'Dodawanie do czatów grupowych: wszyscy';

  @override
  String get railMenuHideHelpButton => 'Ukryj przycisk centrum pomocy';

  @override
  String get channelHeaderShowMembers => 'Pokaż członków';

  @override
  String get channelHeaderHideMembers => 'Ukryj członków';

  @override
  String get channelHeaderMembersUnavailable =>
      'Lista członków jest niedostępna przy tej szerokości ekranu';

  @override
  String chatInlineEditEscapeHint(String action) {
    return 'Escape, aby $action';
  }

  @override
  String chatInlineEditEnterHint(String action) {
    return 'Enter, aby $action';
  }

  @override
  String get chatInlineEditCancelAction => 'anulować';

  @override
  String get chatInlineEditSaveAction => 'zapisać';

  @override
  String chatReplyJumpToMessage(String authorName) {
    return 'Przejdź do wiadomości od $authorName';
  }

  @override
  String get composerPlusMenuOpen => 'Otwórz menu';

  @override
  String get composerPlusUploadFile => 'Prześlij plik';

  @override
  String get composerPlusUploadAsFile => 'Prześlij wiadomość jako plik';

  @override
  String get composerPlusSendGift => 'Wyślij prezent';

  @override
  String get composerPlusSendVoiceMessage => 'Wyślij wiadomość głosową';

  @override
  String get composerPlusCustomize => 'Dostosuj';

  @override
  String get composerPlusCannotUploadFiles =>
      'Nie możesz przesyłać plików na tym kanale.';

  @override
  String get composerPendingStickerRemove => 'Usuń naklejkę';

  @override
  String uploadDropTitle(String destination) {
    return 'Prześlij do $destination';
  }

  @override
  String uploadDropDirectTitle(String destination) {
    return 'Prześlij bezpośrednio do $destination';
  }

  @override
  String get uploadDropDescription =>
      'Możesz dodać komentarz przed przesłaniem. Przytrzymaj Shift, aby przesłać bezpośrednio.';

  @override
  String get uploadDropDirectDescription =>
      'Pliki zostaną wysłane natychmiast bez podglądu.';

  @override
  String get uploadDropSlowmodeDescription =>
      'Możesz dodać komentarz przed przesłaniem. Bezpośrednie przesyłanie jest wyłączone podczas trybu powolnego.';

  @override
  String get uploadDropDirectActive => 'Bezpośrednie przesyłanie aktywne';

  @override
  String get uploadDropHoldHint => 'Przytrzymaj, aby wysłać natychmiast';

  @override
  String get userMenuViewProfile => 'Wyświetl profil';

  @override
  String get userMenuMention => 'Wspomnij';

  @override
  String get userMenuMessage => 'Wyślij wiadomość';

  @override
  String get userMenuStartVoiceCall => 'Rozpocznij połączenie głosowe';

  @override
  String get userMenuAddNote => 'Dodaj notatkę';

  @override
  String get userMenuChangeFriendNickname => 'Zmień pseudonim znajomego';

  @override
  String get userMenuInviteToCommunity => 'Zaproś do społeczności';

  @override
  String get userMenuAddFriend => 'Dodaj znajomego';

  @override
  String get userMenuFriendRequestSent => 'Wysłano zaproszenie do znajomych';

  @override
  String get userMenuAcceptFriendRequest =>
      'Zaakceptuj zaproszenie do znajomych';

  @override
  String get userMenuIgnoreFriendRequest => 'Ignoruj zaproszenie do znajomych';

  @override
  String get userMenuCancelFriendRequest => 'Anuluj zaproszenie do znajomych';

  @override
  String get userMenuRemoveFriend => 'Usuń ze znajomych';

  @override
  String get userMenuReportMessage => 'Zgłoś wiadomość';

  @override
  String get userMenuReportProfile => 'Zgłoś profil';

  @override
  String get userMenuBlock => 'Zablokuj';

  @override
  String get userMenuUnblock => 'Odblokuj';

  @override
  String get userMenuRemoveFromThread => 'Usuń z wątku';

  @override
  String get userMenuDebugUser => 'Debuguj użytkownika';

  @override
  String get userMenuDebugMember => 'Debuguj członka';

  @override
  String get userMenuCopyUserId => 'Kopiuj ID użytkownika';

  @override
  String get confirmShiftSkipTipLabel => 'Wskazówka:';

  @override
  String confirmShiftSkipTipBody(String key) {
    return 'Przytrzymaj $key podczas wybierania tej akcji, aby pominąć potwierdzenie.';
  }

  @override
  String get confirmShiftKeyLabel => 'Shift';

  @override
  String get roleMenuCopyId => 'Kopiuj ID roli';

  @override
  String get roleMenuDuplicate => 'Duplikuj rolę';

  @override
  String roleDuplicateName(String name) {
    return '$name (kopia)';
  }

  @override
  String get userProfileEditNoteLabel => 'Edytuj notatkę';

  @override
  String get userProfileLimitedNotice =>
      'Ten użytkownik ograniczył swój profil. Niektóre szczegóły są ukryte przed osobami spoza znajomych.';

  @override
  String get userProfileVoiceInVoice => 'Na kanale głosowym';

  @override
  String get userProfileVoiceStreaming => 'Transmituje';

  @override
  String get userProfileVoiceJoin => 'Dołącz do głosu';

  @override
  String get userProfileVoiceOpen => 'Otwórz głos';

  @override
  String get userProfileVoiceActivityCall => 'Połączenie';

  @override
  String userProfileVoiceOtherCalls(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'I $count innych połączeń',
      many: 'I $count innych połączeń',
      few: 'I $count inne połączenia',
      one: 'I 1 inne połączenie',
    );
    return '$_temp0';
  }

  @override
  String get userProfileCopyAvatarUrl => 'Kopiuj adres URL awatara';

  @override
  String get userProfileOpenAvatar => 'Otwórz awatar w przeglądarce';

  @override
  String get userProfileReverseSearchAvatar => 'Wyszukaj awatar obrazem';

  @override
  String get userProfileCopyBannerUrl => 'Kopiuj adres URL banera';

  @override
  String get userProfileOpenBanner => 'Otwórz baner w przeglądarce';

  @override
  String get userProfileReverseSearchBanner => 'Wyszukaj baner obrazem';

  @override
  String get userProfileTabOverview => 'Przegląd';

  @override
  String userProfileTabMutualGroups(int count) {
    return 'Wspólne grupy ($count)';
  }

  @override
  String userProfileTabMutualPlaces(int count) {
    return 'Wspólne miejsca ($count)';
  }

  @override
  String userProfileGroupMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count członków',
      one: '1 członek',
    );
    return '$_temp0';
  }

  @override
  String get userProfileVoiceNoPreview => 'Brak podglądu';

  @override
  String get userProfileVoiceWatching => 'Oglądasz';

  @override
  String get userProfileVoiceCannotJoin =>
      'Nie możesz dołączyć do tego kanału głosowego';

  @override
  String get userProfileNotePlaceholder => 'Kliknij, aby dodać notatkę';

  @override
  String get userProfileMutualPlacesTitle => 'Wspólne miejsca';

  @override
  String get userProfileMutualGroupsTitle => 'Wspólne grupy';

  @override
  String get keybindCheatsheetTitle => 'Skróty klawiszowe';

  @override
  String get keybindSectionAccounts => 'Konta';

  @override
  String get keybindActionSwitchVoiceChannel => 'Przełącz kanał głosowy';

  @override
  String get keybindActionToggleDownloads => 'Przełącz panel pobranych';

  @override
  String get keybindActionOpenAccountSwitcher => 'Otwórz przełącznik kont';

  @override
  String get keybindActionSwitchAccountNext => 'Przełącz na następne konto';

  @override
  String get keybindActionSwitchAccountPrevious =>
      'Przełącz na poprzednie konto';

  @override
  String get keybindActionSwitchAccountRecent => 'Wróć do ostatniego konta';

  @override
  String get keybindActionJumpOtherAccountMention =>
      'Przejdź do najnowszej wzmianki na innym koncie';

  @override
  String get keybindActionSearchOtherAccounts => 'Przeszukuj inne konta';

  @override
  String keybindActionSwitchAccountSlot(int slot) {
    return 'Przełącz na konto $slot';
  }

  @override
  String get keybindsNoOtherAccountMentions =>
      'Brak nowych wzmianek na pozostałych kontach.';

  @override
  String get quickSwitcherSectionOtherAccounts => 'Inne konta';

  @override
  String get quickSwitcherSearchingAllUsers =>
      'Wyszukiwanie wszystkich użytkowników';

  @override
  String quickSwitcherSearchingCommunityUsers(String communityName) {
    return 'Wyszukiwanie użytkowników w $communityName';
  }

  @override
  String quickSwitcherAccountOnHost(String accountName, String host) {
    return '$accountName na $host';
  }

  @override
  String get quickSwitcherAccountSessionExpired => 'Sesja wygasła';

  @override
  String get quickSwitcherSectionPreviousChannels => 'Poprzednie kanały';

  @override
  String get quickSwitcherSectionUnreadChannels => 'Nieprzeczytane kanały';

  @override
  String get quickSwitcherSearchingTextChannels =>
      'Wyszukiwanie kanałów tekstowych';

  @override
  String get quickSwitcherSearchingVoiceChannels =>
      'Wyszukiwanie kanałów głosowych';

  @override
  String get quickSwitcherSearchingCommunities => 'Wyszukiwanie społeczności';

  @override
  String get quickSwitcherGoToMessage => 'Przejdź do wiadomości';

  @override
  String get quickSwitcherOpenLink => 'Otwórz link';

  @override
  String get quickSwitcherSearchingPeople => 'Wyszukiwanie osób...';

  @override
  String quickSwitcherSuggestionForQuery(
    String query,
    String label,
    int position,
    int count,
  ) {
    return 'Podpowiedź dla $query: $label, $position z $count';
  }

  @override
  String quickSwitcherSuggestion(String label, int position, int count) {
    return 'Podpowiedź: $label, $position z $count';
  }

  @override
  String quickSwitcherResultPosition(int position, int count) {
    return '$position z $count';
  }

  @override
  String get quickSwitcherRecentChannelsEmpty =>
      'Twoje ostatnie kanały pojawią się tutaj';

  @override
  String get quickSwitcherNoOtherAccounts =>
      'Nie zalogowano na żadne inne konta';

  @override
  String get keybindsMoreOptions => 'Więcej opcji skrótu';

  @override
  String get keybindsCustomOptions => 'Opcje własnego skrótu';

  @override
  String get keybindsSetCustom => 'Ustaw własny skrót';

  @override
  String keybindsSetCustomFor(String label) {
    return 'Ustaw własny skrót dla „$label”';
  }

  @override
  String get keybindsDisableBuiltin => 'Wyłącz wbudowany skrót';

  @override
  String get keybindsReEnableBuiltin => 'Włącz ponownie wbudowany skrót';

  @override
  String get keybindsResetToBuiltin => 'Przywróć wbudowany';

  @override
  String keybindsResetActionToBuiltin(String label) {
    return 'Przywróć „$label” do wbudowanego';
  }

  @override
  String get keybindsAddAnotherCustom => 'Dodaj kolejny własny skrót';

  @override
  String get keybindsGlobalKeybind => 'Skrót globalny';

  @override
  String get keybindsDeleteKeybind => 'Usuń skrót';

  @override
  String get keybindsResetToDefaults => 'Przywróć domyślne';

  @override
  String get keybindsResetAllTitle => 'Zresetować wszystkie skróty?';

  @override
  String get keybindsResetAllDescription =>
      'Spowoduje to usunięcie wszystkich własnych skrótów i ponowne włączenie wszystkich wbudowanych skrótów. Tej operacji nie można cofnąć.';

  @override
  String keybindsConflictsWith(String label) {
    return 'Konflikt z: $label';
  }

  @override
  String get keybindsUnassignedAction => '(nieprzypisano)';

  @override
  String get keybindsNoCustomYet => 'Brak własnych skrótów.';

  @override
  String get keybindsNoCustomMatch =>
      'Żadne własne skróty nie pasują do tego wyszukiwania.';

  @override
  String get keybindsNoDefaultsMatch =>
      'Żadne skróty nie pasują do tego wyszukiwania.';

  @override
  String get keybindsChipOverridden => 'Zastąpiony';

  @override
  String get keybindsChipDisabled => 'Wyłączony';

  @override
  String get keybindsChipUnassigned => 'Nieprzypisany';

  @override
  String get keybindsPausedWhileRecording =>
      'Skróty są wstrzymane podczas nagrywania.';

  @override
  String get keybindRecorderClear => 'Wyczyść skrót';

  @override
  String get keybindsChooseActionHint => 'Wybierz akcję.';

  @override
  String get accountSwitcherSlotHint =>
      'Naciśnij od 1 do 9, aby przełączyć bezpośrednio.';

  @override
  String get accountSwitcherOpenHint => 'Otwórz w dowolnym momencie skrótem';

  @override
  String get accountSwitcherManageHint =>
      'Wybierz konto, aby nim zarządzać, lub przeciągnij konta, aby zmienić ich kolejność.';

  @override
  String get accountSwitcherDone => 'Gotowe';

  @override
  String get accountSwitcherCurrentAccount => 'Bieżące konto';

  @override
  String accountSwitcherSlotPosition(int slot) {
    return 'Naciśnij $slot';
  }

  @override
  String get accountSwitcherMoveLeft => 'Przesuń w lewo';

  @override
  String get accountSwitcherMoveRight => 'Przesuń w prawo';

  @override
  String accountSwitcherMoved(String displayName, int position, int count) {
    return 'Przeniesiono $displayName na pozycję $position z $count';
  }

  @override
  String get accountSwitcherSearch => 'Szukaj kont';

  @override
  String accountSwitcherNoMatches(String query) {
    return 'Żadne konta nie pasują do „$query”.';
  }

  @override
  String userAreaPushToTalkOn(String pushToTalkHint) {
    return 'Funkcja „naciśnij i mów” jest włączona. Przytrzymaj $pushToTalkHint, aby mówić.';
  }

  @override
  String get userAreaPushToTalkOnNoKey =>
      'Funkcja „naciśnij i mów” jest włączona. Przytrzymaj przypisany klawisz, aby mówić.';

  @override
  String get voiceMutedByModerators => 'Wyciszony przez moderatorów';

  @override
  String get voiceDeafenedByModerators => 'Uciszony przez moderatorów';

  @override
  String get voiceNoSpeakPermission => 'Nie możesz mówić na tym kanale';

  @override
  String get voiceMenuInputProfile => 'Profil wejścia';

  @override
  String get voiceMenuInputLevel => 'Poziom wejścia';

  @override
  String get voiceMenuVideoSettings => 'Ustawienia wideo';

  @override
  String get voiceMenuPreviewCamera => 'Podgląd kamery';

  @override
  String get voiceMenuShowMyScreenShare => 'Pokaż moje udostępnianie ekranu';

  @override
  String get voiceMenuVoiceRegionFailed =>
      'Nie udało się zmienić regionu głosowego.';

  @override
  String get voiceMenuMoveTo => 'Przenieś do…';

  @override
  String get voiceMenuSwitchTo => 'Przełącz na…';

  @override
  String get voiceMenuMuteEntranceSound => 'Wycisz dźwięk powitalny';

  @override
  String get voiceMenuEntranceSoundVolume => 'Głośność dźwięku powitalnego';

  @override
  String get voiceMenuDisableVideoLocally => 'Wyłącz wideo lokalnie';

  @override
  String get voiceMenuShowNonVideoParticipants => 'Pokaż uczestników bez wideo';

  @override
  String voiceMenuDevices(int count) {
    return 'Urządzenia ($count)';
  }

  @override
  String get voiceMenuThisDevice => 'To urządzenie';

  @override
  String get voiceMenuDesktopDevice => 'Komputer';

  @override
  String get voiceMenuMobileDevice => 'Urządzenie mobilne';

  @override
  String get voiceMenuMuteDevice => 'Wycisz urządzenie';

  @override
  String get voiceMenuDeafenDevice => 'Wyłącz dźwięk na urządzeniu';

  @override
  String get voiceMenuTurnOffDeviceCamera => 'Wyłącz kamerę na urządzeniu';

  @override
  String get voiceMenuTurnOffDeviceStream => 'Wyłącz transmisję na urządzeniu';

  @override
  String get voiceMenuDisconnectDevice => 'Rozłącz urządzenie';

  @override
  String get voiceMenuCopyDeviceId => 'Kopiuj ID urządzenia';

  @override
  String voiceMenuExpandDevices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rozwiń $count innych urządzeń',
      many: 'Rozwiń $count innych urządzeń',
      few: 'Rozwiń $count inne urządzenia',
      one: 'Rozwiń 1 inne urządzenie',
    );
    return '$_temp0';
  }

  @override
  String get voiceMenuCollapseDevices => 'Zwiń urządzenia';

  @override
  String get voiceStreamDoubleClickTip =>
      'Kliknij kogoś dwukrotnie, aby obejrzeć transmisję.';

  @override
  String get voicePipResize => 'Zmień rozmiar obrazu w obrazie';

  @override
  String get voicePipDisableScreenSharePopouts =>
      'Wyłącz wyskakujący obraz w obrazie dla udostępniania ekranu';

  @override
  String get voicePipDisableScreenSharePopoutsTitle =>
      'Wyłączyć wyskakujący obraz w obrazie dla udostępniania ekranu?';

  @override
  String voicePipDisableScreenSharePopoutsDescription(String settingsPath) {
    return 'Wyskakujące okna obrazu w obrazie dla udostępniania ekranu przestaną otwierać się automatycznie. Możesz włączyć je ponownie w $settingsPath.';
  }

  @override
  String get voicePipDisableScreenSharePopoutsConfirm =>
      'Wyłącz wyskakujące okna';

  @override
  String get voiceScreenShareShareAudio => 'Udostępnij dźwięk';

  @override
  String get voiceScreenSharePreviewsEnabled =>
      'Podglądy udostępniania ekranu są włączone.';

  @override
  String get voiceScreenSharePreviewsDisabled =>
      'Podglądy udostępniania ekranu są wyłączone.';

  @override
  String get voiceScreenSharePreviewsDisable => 'Wyłącz';

  @override
  String get voiceScreenSharePreviewsEnable => 'Włącz';

  @override
  String get voiceScreenSharePreviewsLearnMore =>
      'Dowiedz się o podglądach udostępniania ekranu';

  @override
  String get voiceScreenSharePreviewsTitle => 'Podglądy udostępniania ekranu';

  @override
  String get voiceScreenSharePreviewsToggleDescription =>
      'Przesyłaj klatki podglądu dla udostępniania ekranu.';

  @override
  String voiceScreenSharePreviewsInfoGuild(String productName) {
    return 'Gdy podglądy są włączone, $productName okresowo przesyła klatki JPEG z udostępnianego ekranu, aby osoby z uprawnieniem do połączenia z tym kanałem głosowym mogły zobaczyć miniaturę przed rozpoczęciem oglądania.';
  }

  @override
  String voiceScreenSharePreviewsInfoGroupDm(String productName) {
    return 'Gdy podglądy są włączone, $productName okresowo przesyła klatki JPEG z udostępnianego ekranu, aby inne osoby w tej rozmowie grupowej mogły zobaczyć miniaturę przed rozpoczęciem oglądania.';
  }

  @override
  String voiceScreenSharePreviewsInfoDm(String productName) {
    return 'Gdy podglądy są włączone, $productName okresowo przesyła klatki JPEG z udostępnianego ekranu, aby druga osoba w tej rozmowie prywatnej mogła zobaczyć miniaturę przed rozpoczęciem oglądania.';
  }

  @override
  String voiceScreenSharePreviewsPrivacyGuild(String productName) {
    return 'Obrazy podglądu są tymczasowo przechowywane przez $productName w celu dostarczenia i nie są szyfrowane end-to-end. Inni nadal potrzebują uprawnienia do połączenia, ale nie muszą aktywnie oglądać Twojej transmisji.';
  }

  @override
  String voiceScreenSharePreviewsPrivacyGroupDm(String productName) {
    return 'Obrazy podglądu są tymczasowo przechowywane przez $productName w celu dostarczenia i nie są szyfrowane end-to-end. Osoby w tej rozmowie grupowej nie muszą aktywnie oglądać Twojej transmisji, aby zobaczyć miniaturę.';
  }

  @override
  String voiceScreenSharePreviewsPrivacyDm(String productName) {
    return 'Obrazy podglądu są tymczasowo przechowywane przez $productName w celu dostarczenia i nie są szyfrowane end-to-end. Wyłącz podglądy, jeśli nie chcesz przesyłać klatek udostępnianego ekranu na miniatury.';
  }

  @override
  String get voiceScreenSharePreviewsDisableBody =>
      'Wyłączenie podglądów zatrzyma przesyłanie kolejnych klatek. Istniejące obrazy podglądu mogą pozostać widoczne do zakończenia transmisji lub odświeżenia podglądu.';

  @override
  String get stageAudienceHeading => 'Słuchacze';

  @override
  String get stageNotStarted => 'Ta scena jeszcze się nie rozpoczęła';

  @override
  String get stageEnded => 'Ta scena dobiegła końca';

  @override
  String get stageJoin => 'Dołącz';

  @override
  String get stageStart => 'Rozpocznij na żywo';

  @override
  String get stageEnd => 'Zakończ scenę';

  @override
  String get stageEndConfirmTitle => 'Zakończyć scenę?';

  @override
  String get stageEndConfirmBody =>
      'Wszyscy uczestnicy sceny zostaną rozłączeni.';

  @override
  String get stageEditTopic => 'Zmień temat';

  @override
  String get stageTopicLabel => 'Temat';

  @override
  String get stageTopicPlaceholder =>
      'Zapytaj mnie o cokolwiek dotyczącego kolejnej aktualizacji';

  @override
  String get stageTopicRequired => 'Temat nie może być pusty.';

  @override
  String stageTopicTooLong(int max) {
    return 'Temat może mieć maksymalnie $max znaków.';
  }

  @override
  String get stageNotifyEveryone => 'Wspomnij wszystkich w tej społeczności';

  @override
  String get stageNotifyEveryoneDescription =>
      'Otrzymają powiadomienie, gdy rozpoczniesz na żywo.';

  @override
  String get stageSaveTopic => 'Zapisz';

  @override
  String get stageRequestToSpeak => 'Podnieś rękę';

  @override
  String get stageCancelRequest => 'Opuść rękę';

  @override
  String get stageMoveToAudience => 'Przenieś do słuchaczy';

  @override
  String get stageInviteToSpeak => 'Zaproś na scenę';

  @override
  String get stageCancelInvite => 'Anuluj zaproszenie';

  @override
  String get stageDismissRequest => 'Odrzuć';

  @override
  String get stageInvitedStatus => 'Zaproszono do zabrania głosu';

  @override
  String get stageSpeakersFull => 'Scena jest pełna.';

  @override
  String get stageRequestQueueFull => 'Zbyt wiele osób prosi teraz o głos.';

  @override
  String get stageNotLive => 'Ta scena nie trwa na żywo.';

  @override
  String get stageUnavailable =>
      'Sceny są obecnie niedostępne w tej społeczności.';

  @override
  String get stageNotInStage => 'Tego członka nie ma już na scenie.';

  @override
  String get stageRequestClock =>
      'Zegar Twojego urządzenia jest ustawiony zbyt daleko w przyszłość. Sprawdź datę i godzinę, a następnie ponownie podnieś rękę.';

  @override
  String get stageJoinFull =>
      'Ta scena jest obecnie pełna. Spróbuj ponownie za chwilę.';

  @override
  String get stageJoinClientUnsupported =>
      'Nie można jeszcze dołączyć do tej sceny z tego połączenia. Uruchom ponownie OpenPak i spróbuj jeszcze raz.';

  @override
  String get channelTypeStage => 'Scena';

  @override
  String get stageChannelLabel => 'Kanał sceny';

  @override
  String get createChannelTypeStageDescription =>
      'Prowadź rozmowy i wydarzenia dla szerokiej publiczności';

  @override
  String get channelA11yStageKind => 'kanał sceny';

  @override
  String get channelA11yStageLive => 'na żywo';

  @override
  String duplicateChannelStageHelper(String channel) {
    return 'Nowy kanał sceny przejmie uprawnienia, limit uczestników i przepływność z $channel.';
  }

  @override
  String systemStageStartedWithTopic(String username, String topic) {
    return '$username rozpoczął(rozpoczęła) scenę $topic.';
  }

  @override
  String systemStageStarted(String username) {
    return '$username rozpoczął(rozpoczęła) scenę.';
  }

  @override
  String systemStageEnded(String username) {
    return '$username zakończył(a) scenę.';
  }

  @override
  String systemStageEndedWithTopic(String username, String topic) {
    return '$username zakończył(a) scenę $topic.';
  }

  @override
  String get systemStageEndedAutomatically => 'Scena dobiegła końca.';

  @override
  String systemStageEndedAutomaticallyWithTopic(String topic) {
    return 'Scena $topic dobiegła końca.';
  }

  @override
  String systemStageSpeaker(String username) {
    return '$username jest teraz na scenie.';
  }

  @override
  String systemStageRaiseHand(String username) {
    return '$username podniósł(podniosła) rękę.';
  }

  @override
  String systemStageTopic(String username, String topic) {
    return '$username zmienił(a) temat sceny na $topic.';
  }

  @override
  String get permissionRequestToSpeak => 'Prośba o głos';

  @override
  String get permissionRequestToSpeakDescription =>
      'Pozwala prosić o głos na kanałach sceny. Moderatorzy sceny decydują, kto zostaje mówcą.';

  @override
  String get permissionRequestToSpeakChannelDescription =>
      'Pozwala prosić o głos na tej scenie. Moderatorzy sceny decydują, kto zostaje mówcą.';

  @override
  String get permissionModerateStage => 'Moderowanie sceny';

  @override
  String get permissionModerateStageDescription =>
      'Pozwala członkom zapraszać mówców, przenosić ich z powrotem do słuchaczy, zmieniać temat oraz rozpoczynać i kończyć sceny. Nie pozwala edytować ani usuwać kanałów.';

  @override
  String get permissionModerateStageChannelDescription =>
      'Pozwala członkom zapraszać mówców, przenosić ich z powrotem do słuchaczy, zmieniać temat oraz rozpoczynać i kończyć tę scenę. Nie pozwala edytować ani usuwać kanału.';

  @override
  String get permissionCategoryStage => 'Scena';

  @override
  String get auditLogActionStageInstanceCreate => 'Rozpoczęto scenę';

  @override
  String get auditLogActionStageInstanceUpdate => 'Zaktualizowano scenę';

  @override
  String get auditLogActionStageInstanceDelete => 'Zakończono scenę';

  @override
  String auditLogSummaryStageInstanceCreate(String actor, String channel) {
    return '$actor rozpoczął(rozpoczęła) scenę na kanale $channel.';
  }

  @override
  String auditLogSummaryStageInstanceUpdate(String actor, String channel) {
    return '$actor zaktualizował(a) scenę na kanale $channel.';
  }

  @override
  String auditLogSummaryStageInstanceDelete(String actor, String channel) {
    return '$actor zakończył(a) scenę na kanale $channel.';
  }

  @override
  String get stageJoinAsSpeaker => 'Dołącz jako mówca';

  @override
  String get stageJoinAsAudience => 'Dołącz jako słuchacz';

  @override
  String stageAudienceCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString osób słucha',
      many: '$countString osób słucha',
      few: '$countString osoby słuchają',
      one: '$countString osoba słucha',
      zero: 'Nikt jeszcze nie słucha',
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
      other: '$countString na scenie',
      one: '$countString na scenie',
    );
    return '$_temp0';
  }

  @override
  String get stageSpeakersHeading => 'Na scenie';

  @override
  String get stageNobodySpeaking => 'Nikt nie jest na scenie.';

  @override
  String get stageNobodyListening => 'Nikt jeszcze nie słucha';

  @override
  String get stageWaitingToStart => 'Oczekiwanie na rozpoczęcie sceny.';

  @override
  String get stageEndedEmpty => 'Ta scena dobiegła końca.';

  @override
  String stageOneSpeaking(String name) {
    return '$name mówi';
  }

  @override
  String stageTwoSpeaking(String first, String second) {
    return '$first i $second mówią';
  }

  @override
  String stageManySpeaking(String first, String second, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString innych osób',
      many: '$countString innych osób',
      few: '$countString inne osoby',
      one: '$countString inna osoba',
    );
    return '$first, $second oraz $_temp0 mówią';
  }

  @override
  String get stageSpeakOnStage => 'Wejdź na scenę';

  @override
  String get stageAcceptInvite => 'Wejdź na scenę';

  @override
  String get stageDeclineInvite => 'Słuchaj dalej';

  @override
  String get stageMute => 'Wycisz scenę';

  @override
  String get stageUnmute => 'Wyłącz wyciszenie sceny';

  @override
  String get stageMoreOptions => 'Więcej opcji sceny';

  @override
  String get stageRoleListening => 'Słuchacz';

  @override
  String get stageRoleHandRaised => 'Podniesiona ręka';

  @override
  String get stageRoleSpeaker => 'Mówca';

  @override
  String get stageRequestsToSpeak => 'Podniesione ręce';

  @override
  String get stageNoRequests => 'Brak próśb o głos';

  @override
  String get stageNoRequestsDescription =>
      'Gdy słuchacz podniesie rękę, pojawi się tutaj.';

  @override
  String get stageAllowRequests => 'Pozwól każdemu podnieść rękę';

  @override
  String get stageShowRequests => 'Pokaż prośby';

  @override
  String get stageHideRequests => 'Ukryj prośby';

  @override
  String get stageInviteSent => 'Wysłano zaproszenie';

  @override
  String get stageRaiseHandDisabled => 'Podnoszenie ręki jest wyłączone';

  @override
  String get stageLeaveTheStage => 'Opuść scenę';

  @override
  String get stageEndForEveryone => 'Zakończ scenę dla wszystkich';

  @override
  String get stageEndConfirmStayBody =>
      'Wszyscy mówcy wrócą do słuchaczy i nikt nie zostanie rozłączony.';

  @override
  String get stageEndTooTitle => 'Czy chcesz też zakończyć scenę?';

  @override
  String get stageEndTooBody => 'Jesteś ostatnim moderatorem na scenie.';

  @override
  String get stageJustDisconnect => 'Nie, tylko rozłącz';

  @override
  String get stageDisconnectAndEnd => 'Rozłącz i zakończ';

  @override
  String get stageInvitedNotice => 'Moderator zaprasza Cię na scenę';

  @override
  String stageAudienceInvitedLabel(String name) {
    return '$name, zaproszono na scenę';
  }

  @override
  String stageAudienceHandLabel(String name) {
    return '$name, podniesiona ręka';
  }

  @override
  String get stageModeratorsOnlyLine => 'Widzą to tylko moderatorzy sceny.';

  @override
  String get stageDismissMessage => 'Odrzuć wiadomość';

  @override
  String stageCollapseSection(String section) {
    return 'Zwiń sekcję $section';
  }

  @override
  String stageExpandSection(String section) {
    return 'Rozwiń sekcję $section';
  }

  @override
  String stageInvitedNotification(String channel, String topic) {
    return 'Moderator zaprasza Cię na scenę w $channel, aby porozmawiać na temat: $topic.';
  }

  @override
  String stageInvitedNotificationNoTopic(String channel) {
    return 'Moderator zaprasza Cię na scenę w $channel.';
  }

  @override
  String get stageMovedToAudienceToast =>
      'Moderator przeniósł Cię z powrotem do słuchaczy.';

  @override
  String get stageStartDescription =>
      'Wszyscy będą mogli słuchać po rozpoczęciu transmisji na żywo.';

  @override
  String get stageJoinWithoutStarting => 'Najpierw sprawdź mikrofon';

  @override
  String get stageJoinWithoutStartingDescription =>
      'Dołącz bez rozpoczynania na żywo.';

  @override
  String get stageJoinAndWait => 'Możesz dołączyć teraz i poczekać.';

  @override
  String get stageChat => 'Czat';

  @override
  String get stageFullScreen => 'Pełny ekran';

  @override
  String get stageExitFullScreen => 'Wyjdź z pełnego ekranu';

  @override
  String stageSpeakerTileLabel(String name) {
    return '$name, na scenie';
  }

  @override
  String stageSpeakerTileMutedLabel(String name) {
    return '$name, na scenie, wyciszony';
  }

  @override
  String get stageModerator => 'Moderator sceny';

  @override
  String get stageLiveNow => 'Ta scena trwa na żywo';

  @override
  String get stageListenIn => 'Posłuchaj';

  @override
  String get stageLiveCardDismiss => 'Ukryj tę scenę';

  @override
  String stageSpeakerAndOthers(String name, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString innych osób',
      many: '$countString innych osób',
      few: '$countString inne osoby',
      one: '$countString inna osoba',
    );
    return '$name oraz $_temp0';
  }

  @override
  String stageCurrentlySpeaking(String name) {
    return '$name jest na scenie.';
  }

  @override
  String stagePeopleSpeaking(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString osób jest na scenie.',
      many: '$countString osób jest na scenie.',
      few: '$countString osoby są na scenie.',
      one: '$countString osoba jest na scenie.',
    );
    return '$_temp0';
  }

  @override
  String get stageInvite => 'Zaproś';

  @override
  String get stageInAStage => 'Na scenie';

  @override
  String get stageOpen => 'Otwórz scenę';

  @override
  String get stageCantJoin => 'Nie możesz dołączyć do tej sceny';

  @override
  String get stageJoinConfirmBody => 'Dołączyć do tej sceny jako słuchacz?';

  @override
  String stageOtherDevicesPrompt(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Jesteś już na tej scenie na $countString innych urządzeniach. Co chcesz zrobić?',
      one:
          'Jesteś już na tej scenie na $countString innym urządzeniu. Co chcesz zrobić?',
    );
    return '$_temp0';
  }

  @override
  String stageOtherDevicesLimitPrompt(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other:
          'Korzystasz już ze wszystkich $limit dozwolonych połączeń dla tej sceny. Przełącz się na to urządzenie lub anuluj.',
      one:
          'Jesteś już na tej scenie na innym urządzeniu. Przełącz się na to urządzenie lub anuluj.',
    );
    return '$_temp0';
  }

  @override
  String get a11yRecording => 'nagrywanie';

  @override
  String a11yMoreOptionsFor(String name) {
    return 'Więcej opcji dla $name';
  }

  @override
  String get a11yMoreOptions => 'Więcej opcji';

  @override
  String get a11yOpensMenu => 'Otwiera menu';

  @override
  String get channelA11yTextKind => 'kanał tekstowy';

  @override
  String get channelA11yVoiceKind => 'kanał głosowy';

  @override
  String get channelA11yAnnouncementKind => 'kanał ogłoszeń';

  @override
  String get channelA11yForumKind => 'forum';

  @override
  String get channelA11yMediaKind => 'kanał multimedialny';

  @override
  String get channelA11yLinkKind => 'link';

  @override
  String get channelA11yThreadKind => 'wątek';

  @override
  String get channelA11yPrivateThreadKind => 'wątek prywatny';

  @override
  String get channelA11yAgeRestricted => 'z ograniczeniem wiekowym';

  @override
  String get channelA11yPrivate => 'prywatny';

  @override
  String get channelA11yCannotConnect => 'nie możesz się połączyć';

  @override
  String get channelA11yEncrypted => 'szyfrowany end-to-end';

  @override
  String get channelA11yTyping => 'ktoś pisze';

  @override
  String get channelA11yConnected => 'połączono';

  @override
  String channelA11yVoiceCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString osób na kanale głosowym',
      many: '$countString osób na kanale głosowym',
      few: '$countString osoby na kanale głosowym',
      one: '1 osoba na kanale głosowym',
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

    return '$countString z $limitString osób na kanale głosowym';
  }

  @override
  String get a11yPopup => 'Okno podręczne';

  @override
  String navA11yStageCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString osób na scenie',
      many: '$countString osób na scenie',
      few: '$countString osoby na scenie',
      one: '1 osoba na scenie',
    );
    return '$_temp0';
  }

  @override
  String get navA11yCameraOn => 'kamera włączona';

  @override
  String get messageA11yEdited => 'edytowano';

  @override
  String get messageA11yPinned => 'przypięto';

  @override
  String get messageA11ySilent => 'po cichu';

  @override
  String messageA11yReactions(String list) {
    return 'reakcje: $list';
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
    return 'Otwórz link: $target';
  }

  @override
  String messageA11yViewProfile(String name) {
    return 'Wyświetl profil użytkownika $name';
  }

  @override
  String messageA11yNewMessagesLoaded(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wczytano $countString kolejnych wiadomości',
      many: 'Wczytano $countString kolejnych wiadomości',
      few: 'Wczytano $countString kolejne wiadomości',
      one: 'Wczytano 1 kolejną wiadomość',
    );
    return '$_temp0';
  }

  @override
  String messageA11yDateDivider(String date) {
    return 'Wiadomości z dnia $date';
  }

  @override
  String get settingsA11yColorHue => 'Odcień';

  @override
  String settingsA11yColorHueValue(int degrees) {
    final intl.NumberFormat degreesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String degreesString = degreesNumberFormat.format(degrees);

    return '$degreesString stopni';
  }

  @override
  String get settingsA11yColorArea => 'Nasycenie i jasność';

  @override
  String settingsA11yColorAreaValue(int saturation, int brightness) {
    final intl.NumberFormat saturationNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String saturationString = saturationNumberFormat.format(saturation);
    final intl.NumberFormat brightnessNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String brightnessString = brightnessNumberFormat.format(brightness);

    return 'Nasycenie $saturationString%, jasność $brightnessString%';
  }

  @override
  String get settingsA11yColorBrighter => 'Zwiększ jasność';

  @override
  String get settingsA11yColorDarker => 'Zmniejsz jasność';

  @override
  String get pickerA11ySkinToneDefault => 'Domyślny odcień skóry';

  @override
  String get pickerA11ySkinToneLight => 'Jasny odcień skóry';

  @override
  String get pickerA11ySkinToneMediumLight => 'Średniojasny odcień skóry';

  @override
  String get pickerA11ySkinToneMedium => 'Średni odcień skóry';

  @override
  String get pickerA11ySkinToneMediumDark => 'Średniociemny odcień skóry';

  @override
  String get pickerA11ySkinToneDark => 'Ciemny odcień skóry';

  @override
  String get pickerA11ySkinTone => 'Odcień skóry';

  @override
  String get pickerA11yEmojiPicker => 'Selektor emoji';

  @override
  String pickerA11yReactWith(String emoji) {
    return 'Zareaguj za pomocą $emoji';
  }

  @override
  String pickerA11yRemoveStickerNamed(String name) {
    return 'Usuń naklejkę $name';
  }

  @override
  String get pickerA11yExpand => 'Rozwiń';

  @override
  String get pickerA11yCollapse => 'Zwiń';

  @override
  String pickerA11yFavoritedItem(String name) {
    return '$name, ulubione';
  }

  @override
  String pickerA11ySavedMediaItem(String name, String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'image': '$name, obraz',
      'gif': '$name, GIF',
      'video': '$name, film',
      'audio': '$name, dźwięk',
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

    return 'Zdjęcie, $positionString z $totalString';
  }

  @override
  String pickerA11yGalleryVideo(int position, int total) {
    final intl.NumberFormat positionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String positionString = positionNumberFormat.format(position);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Film, $positionString z $totalString';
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

    return 'Film, $duration, $positionString z $totalString';
  }

  @override
  String get navA11yCommunityOptionsHint => 'Otwiera opcje społeczności';

  @override
  String composerA11yUploading(String filename) {
    return 'Przesyłanie $filename';
  }

  @override
  String composerA11yUploadComplete(String filename) {
    return 'Przesłano $filename';
  }

  @override
  String composerA11yUploadFailed(String filename) {
    return 'Przesyłanie nie powiodło się: $filename';
  }

  @override
  String composerA11yReplyingTo(String name) {
    return 'Odpowiadanie użytkownikowi $name';
  }

  @override
  String get composerA11yEditingMessage => 'Edytowanie wiadomości';

  @override
  String composerA11ySuggestionCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString podpowiedzi',
      many: '$countString podpowiedzi',
      few: '$countString podpowiedzi',
      one: '1 podpowiedź',
      zero: 'Brak podpowiedzi',
    );
    return '$_temp0';
  }

  @override
  String get composerA11yRecordVoiceMessage => 'Nagraj wiadomość głosową';

  @override
  String get composerA11yRecordVoiceMessageHint =>
      'Rozpoczyna nagrywanie bez trzymania przycisku';

  @override
  String get voiceA11yAnnounceConnecting => 'Łączenie z kanałem głosowym';

  @override
  String get voiceA11yAnnouncePoorConnection => 'Słabe połączenie';

  @override
  String get voiceA11yAnnounceConnectionRecovered => 'Połączenie się poprawiło';

  @override
  String voiceA11yAnnounceCameraOn(String name) {
    return '$name włączył(a) kamerę';
  }

  @override
  String voiceA11yAnnounceCameraOff(String name) {
    return '$name wyłączył(a) kamerę';
  }

  @override
  String voiceA11yAnnounceScreenShareStarted(String name) {
    return '$name rozpoczął(rozpoczęła) udostępnianie ekranu';
  }

  @override
  String voiceA11yAnnounceScreenShareStopped(String name) {
    return '$name zakończył(a) udostępnianie ekranu';
  }

  @override
  String get voiceA11yAnnounceDeafened => 'Dźwięk wyłączony';

  @override
  String get voiceA11yAnnounceUndeafened => 'Dźwięk włączony';

  @override
  String get stageA11yNowSpeaker => 'Jesteś teraz mówcą';

  @override
  String get stageA11yNowAudience => 'Jesteś teraz wśród słuchaczy';

  @override
  String get stageA11yHandLowered => 'Opuszczono rękę';

  @override
  String get stageA11yRequestDeclined =>
      'Twoja prośba o głos została odrzucona';

  @override
  String get stageA11yInviteDeclined => 'Odrzucono zaproszenie';

  @override
  String get stageA11yInviteWithdrawn =>
      'Twoje zaproszenie do zabrania głosu zostało wycofane';

  @override
  String stageA11yLive(String topic) {
    return 'Scena jest na żywo: $topic';
  }

  @override
  String stageA11yTopicChanged(String topic) {
    return 'Temat sceny zmieniono na $topic';
  }

  @override
  String stageA11yRaisedHand(String name) {
    return '$name podniósł(podniosła) rękę';
  }

  @override
  String stageA11yRaisedHands(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString osób podniosło rękę',
      many: '$countString osób podniosło rękę',
      few: '$countString osoby podniosły rękę',
      one: '$countString osoba podniosła rękę',
    );
    return '$_temp0';
  }

  @override
  String stageA11yInviteSentTo(String name) {
    return 'Wysłano zaproszenie do $name';
  }

  @override
  String stageA11yMovedToAudienceName(String name) {
    return 'Przeniesiono $name do słuchaczy';
  }

  @override
  String stageA11yInviteToSpeak(String name) {
    return 'Zaproś $name do zabrania głosu';
  }

  @override
  String stageA11yMoveToAudience(String name) {
    return 'Przenieś $name do słuchaczy';
  }

  @override
  String stageA11yCancelInvite(String name) {
    return 'Anuluj zaproszenie dla $name';
  }

  @override
  String stageA11yDismissRequest(String name) {
    return 'Odrzuć prośbę użytkownika $name';
  }

  @override
  String get stageA11yYou => 'Ty';

  @override
  String stageA11yHeadingCount(String label, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$label, $countString';
  }

  @override
  String stageA11yTitleLive(String title) {
    return '$title, na żywo';
  }

  @override
  String stageA11yLiveStageHeading(String name) {
    return '$name, scena na żywo';
  }

  @override
  String get stageA11yLoadingListeners => 'Wczytywanie słuchaczy';

  @override
  String get stageA11yDismissInvite => 'Odrzuć zaproszenie';

  @override
  String stageA11yLiveCard(String topic, String channel) {
    return 'Ta scena jest na żywo, $topic, $channel';
  }

  @override
  String get stageA11yNowLive => 'Scena jest na żywo';

  @override
  String settingsA11yPermissionStateButton(String permission, String state) {
    return '$permission, $state';
  }

  @override
  String get settingsA11yMoveUp => 'Przesuń w górę';

  @override
  String get settingsA11yMoveDown => 'Przesuń w dół';

  @override
  String get messageA11yReadSpoilers => 'Odczytaj spoilery';

  @override
  String navA11yPendingFriendRequests(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString oczekujących zaproszeń do znajomych',
      many: '$countString oczekujących zaproszeń do znajomych',
      few: '$countString oczekujące zaproszenia do znajomych',
      one: '1 oczekujące zaproszenie do znajomych',
    );
    return '$_temp0';
  }

  @override
  String get navA11yPinned => 'przypięte';

  @override
  String get navA11yBotTag => 'bot';

  @override
  String get navA11yKindUser => 'użytkownik';

  @override
  String get navA11yKindGroupDm => 'rozmowa grupowa';

  @override
  String get navA11yKindCommunity => 'społeczność';

  @override
  String get navA11yKindAccount => 'konto';

  @override
  String navA11yQuickSwitcherResultCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString wyników',
      many: '$countString wyników',
      few: '$countString wyniki',
      one: '1 wynik',
    );
    return '$_temp0';
  }

  @override
  String get settingsA11yLocked => 'Zablokowana';

  @override
  String get settingsA11yShowPresets => 'Pokaż gotowe ustawienia';

  @override
  String get settingsA11yLevelSilent => 'Cisza';

  @override
  String get settingsA11yLevelLow => 'Niski';

  @override
  String get settingsA11yLevelMedium => 'Średni';

  @override
  String get settingsA11yLevelHigh => 'Wysoki';

  @override
  String get voiceA11yConnectionGood => 'dobre';

  @override
  String get voiceA11yConnectionFair => 'średnie';

  @override
  String get voiceA11yConnectionPoor => 'słabe';

  @override
  String voiceA11yConnectionQuality(String quality, int latency) {
    final intl.NumberFormat latencyNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String latencyString = latencyNumberFormat.format(latency);

    return 'Połączenie: $quality, $latencyString ms';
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

    return 'Strona $pageString z $countString';
  }

  @override
  String get voiceA11yStageMediaBlocked => 'Obecnie niedostępne na tej scenie';

  @override
  String get voiceControlVideoNoPermission =>
      'Nie możesz włączyć kamery na tym kanale';

  @override
  String get voiceControlScreenShareNoPermission =>
      'Nie możesz udostępniać ekranu na tym kanale';

  @override
  String settingsA11yKeybindRecordFor(String action) {
    return 'Nagraj skrót dla: $action';
  }

  @override
  String settingsA11yKeybindClearFor(String action) {
    return 'Wyczyść skrót dla: $action';
  }

  @override
  String get settingsA11yKeybindEnabled => 'Skrót włączony';

  @override
  String settingsA11yKeybindEnabledFor(String action) {
    return 'Skrót „$action” włączony';
  }

  @override
  String get settingsA11yExpressionName => 'Nazwa';

  @override
  String settingsA11yRename(String name) {
    return 'Zmień nazwę: $name';
  }

  @override
  String get voiceA11yPipMoveTopLeft => 'Przenieś w lewy górny róg';

  @override
  String get voiceA11yPipMoveTopRight => 'Przenieś w prawy górny róg';

  @override
  String get voiceA11yPipMoveBottomLeft => 'Przenieś w lewy dolny róg';

  @override
  String get voiceA11yPipMoveBottomRight => 'Przenieś w prawy dolny róg';

  @override
  String voiceA11yScreenOf(String name) {
    return 'Ekran użytkownika $name';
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
    return 'Głośność: $sound';
  }

  @override
  String get voiceA11yYou => 'Ty';

  @override
  String get voiceA11yCameraOn => 'kamera włączona';

  @override
  String get voiceA11ySharingScreen => 'udostępnia ekran';

  @override
  String get voiceA11yFocused => 'wyróżnione';

  @override
  String get voiceA11yMuteStream => 'Wycisz transmisję';

  @override
  String voiceA11yMuteStreamOf(String name) {
    return 'Wycisz transmisję użytkownika $name';
  }

  @override
  String get settingsWallpaperPresetSlate => 'Łupkowy';

  @override
  String get settingsWallpaperPresetNavy => 'Granatowy';

  @override
  String get settingsWallpaperPresetForest => 'Leśny';

  @override
  String get settingsWallpaperPresetBurgundy => 'Bordowy';

  @override
  String get settingsWallpaperPresetPlum => 'Śliwkowy';

  @override
  String get settingsWallpaperPresetTeal => 'Morski';

  @override
  String get settingsWallpaperPresetCharcoal => 'Grafitowy';

  @override
  String get settingsWallpaperPresetIndigo => 'Indygo';

  @override
  String get settingsWallpaperPresetDusk => 'Zmierzch';

  @override
  String get settingsWallpaperPresetOcean => 'Ocean';

  @override
  String get settingsWallpaperPresetEmber => 'Żar';

  @override
  String get settingsWallpaperPresetAurora => 'Zorza';

  @override
  String get settingsWallpaperPresetMidnight => 'Północ';

  @override
  String get settingsWallpaperPresetGrape => 'Winogronowy';

  @override
  String get navA11yMoveUp => 'Przesuń w górę';

  @override
  String get navA11yMoveDown => 'Przesuń w dół';

  @override
  String get navA11yAddToFolder => 'Dodaj do folderu…';

  @override
  String get navA11yChooseFolder => 'Wybierz folder';

  @override
  String get navA11yRemoveFromFolder => 'Usuń z folderu';

  @override
  String get navA11yFolder => 'folder';

  @override
  String get navA11yFolderContainsCurrent => 'zawiera bieżącą społeczność';

  @override
  String get navA11yInvitesPaused => 'zaproszenia wstrzymane';

  @override
  String get navA11yGuildVoiceActive => 'osoby na kanale głosowym';

  @override
  String get navA11yGuildStreaming => 'ktoś transmituje';

  @override
  String get navA11yGuildVideoActive => 'wideo włączone';

  @override
  String get navA11yGuildStageLive => 'scena na żywo';

  @override
  String get navA11yUnreadMentions => 'wzmianki';

  @override
  String get navA11yJumpToUnreadAbove =>
      'Przechodzi do nieprzeczytanej pozycji powyżej';

  @override
  String get navA11yJumpToUnreadBelow =>
      'Przechodzi do nieprzeczytanej pozycji poniżej';

  @override
  String get navA11yShowChat => 'Pokaż czat';

  @override
  String get navA11yWindowMinimize => 'Minimalizuj';

  @override
  String get navA11yWindowMaximize => 'Maksymalizuj';

  @override
  String get navA11yWindowRestore => 'Przywróć';

  @override
  String get navA11yFilterActive => 'filtrowane';

  @override
  String navA11yPage(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Strona $pageString';
  }

  @override
  String get navA11yMorePages => 'Więcej stron';

  @override
  String get navA11yViewFullProfile => 'Otwiera pełny profil';

  @override
  String get navA11yProfileBanner => 'Baner profilu';

  @override
  String get navA11ySignInPage => 'Strona logowania';

  @override
  String get navA11yAllPermissions => 'Wszystkie uprawnienia';

  @override
  String get uiA11yEightCharacterCodeHint => '8-znakowy kod';

  @override
  String mediaA11yHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString godzin',
      many: '$countString godzin',
      few: '$countString godziny',
      one: '1 godzina',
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
      other: '$countString minut',
      many: '$countString minut',
      few: '$countString minuty',
      one: '1 minuta',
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
      other: '$countString sekund',
      many: '$countString sekund',
      few: '$countString sekundy',
      one: '1 sekunda',
    );
    return '$_temp0';
  }

  @override
  String mediaA11yPositionOfDuration(String position, String duration) {
    return '$position z $duration';
  }

  @override
  String get mediaA11ySeekBar => 'Pozycja odtwarzania';

  @override
  String mediaA11yPlayVideoNamed(String name) {
    return 'Odtwórz film: $name';
  }

  @override
  String mediaA11yGridImage(String name, int position, int total) {
    final intl.NumberFormat positionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String positionString = positionNumberFormat.format(position);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$name, obraz $positionString z $totalString';
  }

  @override
  String mediaA11yGridVideo(String name, int position, int total) {
    final intl.NumberFormat positionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String positionString = positionNumberFormat.format(position);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$name, film $positionString z $totalString';
  }

  @override
  String chatA11yReactionChip(String emoji, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString reakcji',
      many: '$countString reakcji',
      few: '$countString reakcje',
      one: '1 reakcja',
    );
    return '$emoji, $_temp0';
  }

  @override
  String get chatA11yShowWhoReacted => 'Pokaż, kto zareagował';

  @override
  String get chatA11ySpoilerRevealed => 'Odsłonięto spoiler';

  @override
  String get chatA11ySpoilerHidden => 'Spoiler, ukryty';

  @override
  String get mediaA11yEmbedImage => 'Obraz';

  @override
  String mediaA11yEmbedImageNamed(String title) {
    return 'Obraz: $title';
  }

  @override
  String get uiA11yShowDetails => 'Pokaż szczegóły';

  @override
  String uiA11yEmojiNamed(String name) {
    return 'Emoji $name';
  }

  @override
  String get uiA11yRecoveryKeyHint => '32 znaki w 8 grupach po 4';

  @override
  String forumA11yReactionCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString reakcji',
      many: '$countString reakcji',
      few: '$countString reakcje',
      one: '1 reakcja',
    );
    return '$_temp0';
  }

  @override
  String get forumA11yYouReacted => 'Twoja reakcja';

  @override
  String get forumA11yRemoveReaction => 'Usuń domyślną reakcję';

  @override
  String get uiColorHexHelper =>
      'Wpisz kolor w formacie hex lub użyj selektora.';

  @override
  String get uiColorInvalid =>
      'Nieprawidłowy kolor. Użyj wartości hex, np. #FF5733.';

  @override
  String voiceA11yStreamVolumeMuted(int value) {
    final intl.NumberFormat valueNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String valueString = valueNumberFormat.format(value);

    return 'Wyciszono, $valueString%';
  }

  @override
  String get voiceA11yPages => 'Strony';

  @override
  String voiceA11yPipWidth(int width) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);

    return 'Szerokość: $widthString pikseli';
  }

  @override
  String get navA11yConnectionVerified => 'zweryfikowane';

  @override
  String get navA11yConnectionUnverified => 'niezweryfikowane';

  @override
  String get stageDeclineInviteToSpeak =>
      'Odrzuć zaproszenie do zabrania głosu';

  @override
  String stageJoinChannelLabel(String channel) {
    return 'Dołącz do $channel';
  }

  @override
  String get stageStartTitle => 'Gotowy do rozpoczęcia na żywo?';

  @override
  String get stageStartSubtitle =>
      'Użytkownicy zobaczą temat na liście kanałów i na scenie.';

  @override
  String stageInvitedDialogBody(String channel) {
    return 'Wszyscy na kanale $channel będą Cię słyszeć.';
  }

  @override
  String get stageMusicTurnOff => 'Wyłącz muzykę';

  @override
  String get stageMusicTurnOn => 'Włącz muzykę';

  @override
  String get stageMusicLive => 'Muzyka jest wyłączona, gdy scena trwa na żywo';

  @override
  String get stageMusicDeafened =>
      'Muzyka jest wyłączona, gdy masz wyłączony dźwięk';

  @override
  String get stageMusicMicOn =>
      'Muzyka jest wyłączona, gdy Twój mikrofon jest włączony';

  @override
  String get stageMusicStreamer => 'Muzyka jest wyłączona w trybie streamera';

  @override
  String get stageMusicMenu => 'Muzyka w tle';

  @override
  String get stageShowMyOwnCamera => 'Pokaż moją kamerę';

  @override
  String get stageNobodyOnStageLine => 'Nikt nie jest na scenie';

  @override
  String stageTwoSpeakers(String first, String second) {
    return '$first i $second';
  }

  @override
  String get stageLiveCardOpenStage => 'Otwórz scenę';

  @override
  String get stageLiveCardViewing => 'Oglądasz tę scenę';

  @override
  String get stageLiveCardListening => 'Słuchasz';

  @override
  String get stageLiveCardOnStage => 'Jesteś na scenie';

  @override
  String get stageLiveCardShowAgain => 'Pokaż ponownie';

  @override
  String stageLiveCardEndedAt(String time) {
    return 'Zakończono o $time';
  }

  @override
  String get stageLiveCardHidden => 'Ukryto na liście';

  @override
  String get stageLiveCardNoTopic => 'Brak tematu';

  @override
  String get stageLiveCardJoining => 'Dołączanie…';

  @override
  String get stageWelcomeTitle => 'Dołączono jako słuchacz';

  @override
  String get stageWelcomeBody =>
      'Na razie jesteś tu, aby słuchać. Podnieś rękę, jeśli chcesz coś powiedzieć, a moderator będzie mógł zaprosić Cię na scenę.';

  @override
  String get stageWelcomeConfirm => 'Zacznij słuchać';

  @override
  String get stageInStageStatus => 'Na scenie';

  @override
  String get stagePanelVideo => 'Wideo';

  @override
  String get stagePanelScreen => 'Ekran';

  @override
  String get stageCameraSpeakersOnly =>
      'Tylko osoby na scenie mogą włączyć kamerę';

  @override
  String get stageScreenSpeakersOnly =>
      'Tylko osoby na scenie mogą udostępniać ekran';

  @override
  String get stageWaitingTitle => 'Oczekiwanie na rozpoczęcie sceny';

  @override
  String get stageWaitingModerator =>
      'Rozpocznij na żywo, gdy będziesz gotowy.';

  @override
  String get stageWaitingListener => 'Moderator wkrótce ją rozpocznie.';

  @override
  String stageWaitingOne(String name) {
    return '$name czeka';
  }

  @override
  String stageWaitingTwo(String first, String second) {
    return '$first i $second czekają';
  }

  @override
  String stageWaitingMany(String name, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString innych osób',
      many: '$countString innych osób',
      few: '$countString inne osoby',
      one: '$countString inna osoba',
    );
    return '$name oraz $_temp0 czekają';
  }

  @override
  String get settingsAlwaysShowCallControlsLabel =>
      'Zawsze pokazuj przyciski połączenia';

  @override
  String get settingsAlwaysShowCallControlsDescription =>
      'Utrzymuj przyciski połączenia i kafelków widoczne podczas rozmów zamiast ukrywać je przy bezczynności.';

  @override
  String get navA11yTyping => 'pisze';

  @override
  String get composerPlusCreatePoll => 'Utwórz ankietę';

  @override
  String get pollCreateTitle => 'Utwórz ankietę';

  @override
  String get pollCreatePost => 'Opublikuj';

  @override
  String get pollCreateQuestionLabel => 'Pytanie';

  @override
  String get pollCreateQuestionHint => 'O co chcesz zapytać?';

  @override
  String get pollCreateQuestionRequired => 'Wpisz pytanie.';

  @override
  String get pollCreateAnswersLabel => 'Odpowiedzi';

  @override
  String pollCreateAnswerHint(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Odpowiedź $numberString';
  }

  @override
  String get pollCreateAnswerRequired => 'Dodaj co najmniej jedną odpowiedź.';

  @override
  String get pollCreateAddAnswer => 'Dodaj odpowiedź';

  @override
  String pollCreateRemoveAnswer(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Usuń odpowiedź $numberString';
  }

  @override
  String get pollCreateAddEmoji => 'Dodaj emoji';

  @override
  String get pollCreateAddEmojiToQuestion => 'Dodaj emoji do pytania';

  @override
  String get pollCreateChangeEmoji => 'Zmień emoji';

  @override
  String get pollCreateRemoveEmoji => 'Usuń emoji';

  @override
  String get pollCreateDurationLabel => 'Czas trwania';

  @override
  String get pollCreateAllowMultiple => 'Zezwól na wybór wielu odpowiedzi';

  @override
  String get pollCreateVotesLabel => 'Głosy';

  @override
  String get pollCreateVotesPublic => 'Publiczne';

  @override
  String get pollCreateVotesAnonymous => 'Anonimowe';

  @override
  String get pollCreateMoreOptions => 'Więcej opcji';

  @override
  String get pollCreateShowResultsLabel => 'Pokazuj wyniki';

  @override
  String get pollCreateResultsAlways => 'Zawsze';

  @override
  String get pollCreateResultsAlwaysHint =>
      'Wszyscy widzą liczbę głosów podczas trwania ankiety.';

  @override
  String get pollCreateResultsAfterVoting => 'Po zagłosowaniu';

  @override
  String get pollCreateResultsAfterVotingHint =>
      'Uczestnicy widzą wyniki dopiero po oddaniu głosu.';

  @override
  String get pollCreateResultsAfterEnd => 'Po zakończeniu ankiety';

  @override
  String get pollCreateResultsAfterEndHint =>
      'Liczba głosów pozostaje ukryta do zakończenia ankiety.';

  @override
  String get pollCreateResultsSummaryAlways => 'Wyniki zawsze widoczne';

  @override
  String get pollCreateResultsSummaryAfterVoting =>
      'Wyniki widoczne po zagłosowaniu';

  @override
  String get pollCreateResultsSummaryAfterEnd =>
      'Wyniki widoczne po zakończeniu ankiety';

  @override
  String pollCreateSummaryWithMultiple(String results) {
    return '$results, dozwolone wiele odpowiedzi';
  }

  @override
  String get pollCreateSettingsFixed =>
      'Po opublikowaniu nie można tego zmienić.';

  @override
  String pollDurationHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString godzin',
      many: '$countString godzin',
      few: '$countString godziny',
      one: '$countString godzina',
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
      other: '$countString dni',
      one: '$countString dzień',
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
      other: '$countString tygodni',
      many: '$countString tygodni',
      few: '$countString tygodnie',
      one: '$countString tydzień',
    );
    return '$_temp0';
  }

  @override
  String get pollSelectOneAnswer => 'Wybierz jedną odpowiedź';

  @override
  String get pollSelectMultipleAnswers => 'Wybierz jedną lub więcej odpowiedzi';

  @override
  String get pollPrivacyPublic =>
      'Ankieta publiczna. Każdy na tym kanale widzi, jak głosujesz.';

  @override
  String get pollPrivacyModerators =>
      'Ankieta anonimowa. Moderatorzy widzą, jak głosujesz, pozostali członkowie nie.';

  @override
  String get pollPrivacyAnonymous =>
      'Ankieta anonimowa. Pozostali członkowie ani moderatorzy nie widzą, jak głosujesz.';

  @override
  String get pollPrivacyAnonymousGroup =>
      'Ankieta anonimowa. Inne osoby w tej grupie nie widzą, jak głosujesz.';

  @override
  String get pollPrivacySmallGroup =>
      'W małej grupie zmiana liczby głosów może zdradzić Twój wybór.';

  @override
  String get pollResultsAfterVoting => 'Wyniki pojawią się po oddaniu głosu.';

  @override
  String get pollResultsAfterEnd =>
      'Wyniki pojawią się po zakończeniu ankiety.';

  @override
  String get pollClosed => 'Ankieta zamknięta';

  @override
  String get pollVote => 'Głosuj';

  @override
  String get pollRemoveVote => 'Cofnij głos';

  @override
  String get pollShowResults => 'Pokaż wyniki';

  @override
  String get pollGoBack => 'Wróć';

  @override
  String pollShowVoters(String answer) {
    return 'Pokaż głosujących na: $answer';
  }

  @override
  String get pollYourVote => 'Twój głos';

  @override
  String get pollWinningAnswer => 'Zwycięska odpowiedź';

  @override
  String get pollTiedForMostVotes => 'Remis na pierwszym miejscu';

  @override
  String pollVoteCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString głosów',
      many: '$countString głosów',
      few: '$countString głosy',
      one: '$countString głos',
    );
    return '$_temp0';
  }

  @override
  String get pollNoVotesYet => 'Brak głosów';

  @override
  String pollAnswerVotes(String answer, String votes) {
    return '$answer, $votes';
  }

  @override
  String get pollLessThanAMinuteLeft => 'Pozostała mniej niż minuta';

  @override
  String pollMinutesLeft(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Pozostało $countString minut',
      many: 'Pozostało $countString minut',
      few: 'Pozostały $countString minuty',
      one: 'Pozostała $countString minuta',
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
      other: 'Pozostało $countString godzin',
      many: 'Pozostało $countString godzin',
      few: 'Pozostały $countString godziny',
      one: 'Pozostała $countString godzina',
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
      other: 'Pozostało $countString dni',
      one: 'Pozostał $countString dzień',
    );
    return '$_temp0';
  }

  @override
  String get pollEnd => 'Zakończ ankietę teraz';

  @override
  String get pollEndTitle => 'Zakończyć ankietę teraz?';

  @override
  String get pollEndBody =>
      'Głosowanie natychmiast się zakończy, a wszyscy zobaczą końcowe wyniki.';

  @override
  String get pollEndConfirm => 'Zakończ ankietę';

  @override
  String get pollEndFailed =>
      'Nie udało się zakończyć ankiety. Spróbuj ponownie.';

  @override
  String get pollVoteTimedOut =>
      'Nie możesz głosować w ankietach podczas czasowego ograniczenia.';

  @override
  String get pollVoteEnded => 'Ta ankieta już się zakończyła.';

  @override
  String get pollVoteUnknownAnswer => 'Ta odpowiedź nie należy do tej ankiety.';

  @override
  String get pollVoteSingleAnswer =>
      'W tej ankiecie można wybrać tylko jedną odpowiedź.';

  @override
  String get pollVoteLimitReached =>
      'Ta odpowiedź osiągnęła już maksymalną liczbę głosów.';

  @override
  String get pollVoteFailed =>
      'Twój głos nie został zapisany. Spróbuj ponownie.';

  @override
  String get pollVoteAddEmail =>
      'Dodaj adres e-mail, aby głosować w ankietach.';

  @override
  String get pollVoteConfirmEmail =>
      'Potwierdź adres e-mail, aby głosować w ankietach.';

  @override
  String get pollsUnavailable => 'Ankiety nie są dostępne na Twoim koncie.';

  @override
  String get pollResultTied => 'Wyniki zakończyły się remisem';

  @override
  String get pollResultTiedAnswers => 'Zremisowane odpowiedzi';

  @override
  String pollResultTiedPercent(String percent) {
    return 'po $percent';
  }

  @override
  String get pollResultNoVotes => 'Nie oddano żadnych głosów';

  @override
  String get pollResultViewPoll => 'Zobacz ankietę';

  @override
  String systemPollClosed(String username, String question) {
    return 'Ankieta użytkownika $username „$question” została zamknięta.';
  }

  @override
  String notificationPollPreview(String question) {
    return 'Ankieta: $question';
  }

  @override
  String notificationPollClosedPreview(String question) {
    return 'Ankieta zamknięta: $question';
  }

  @override
  String get permissionCreatePolls => 'Tworzenie ankiet';

  @override
  String get permissionCreatePollsDescription =>
      'Pozwala publikować ankiety, w których członkowie mogą głosować.';

  @override
  String get permissionCreatePollsChannelDescription =>
      'Pozwala publikować ankiety na tym kanale.';

  @override
  String get permissionSeeVotesOnAnonymousPolls =>
      'Wyświetlanie głosów w anonimowych ankietach';

  @override
  String get permissionSeeVotesOnAnonymousPollsDescription =>
      'Pozwala zobaczyć, kto zagłosował na poszczególne odpowiedzi w anonimowych ankietach na kanałach z włączoną opcją „Moderatorzy widzą anonimowe głosy”.';

  @override
  String get permissionSeeVotesOnAnonymousPollsChannelDescription =>
      'Pozwala zobaczyć, kto zagłosował na poszczególne odpowiedzi w anonimowych ankietach na tym kanale, jeśli włączona jest opcja „Moderatorzy widzą anonimowe głosy”.';

  @override
  String get selfAssignableRolesPageTitle => 'Role';

  @override
  String get selfAssignableRolesNotAvailableTitle => 'Nie ma tu nic do wyboru';

  @override
  String get selfAssignableRolesNotAvailableBody =>
      'Ta społeczność nie ma żadnych ról, które możesz wybrać.';

  @override
  String get selfAssignableRolesIntro =>
      'Wybierz role dla siebie. Możesz je zmienić w dowolnym momencie.';

  @override
  String get selfAssignableRolesEmptySectionHint =>
      'Członkowie nie zobaczą tej sekcji, dopóki nie dodasz do niej roli.';

  @override
  String get selfAssignableRolesPickOne => 'Wybierz jedną';

  @override
  String selfAssignableRolesPickUpTo(int count) {
    return 'Wybierz maksymalnie $count';
  }

  @override
  String get selfAssignableRolesLockedSectionHint =>
      'Tę sekcję widzą tylko członkowie z wymaganą rolą.';

  @override
  String get selfAssignableRolesNoSectionsForEditors =>
      'Dodaj sekcję z opisem i rolami, aby członkowie mogli je tutaj wybierać.';

  @override
  String get selfAssignableRolesNoRolesToPick =>
      'Obecnie nie ma żadnych ról do wyboru.';

  @override
  String get selfAssignableRolesAddSection => 'Dodaj sekcję';

  @override
  String get selfAssignableRolesEditSections => 'Edytuj sekcje';

  @override
  String get selfAssignableRolesCantPickYetTitle =>
      'Nie możesz jeszcze wybierać ról';

  @override
  String get selfAssignableRolesAccountTooNew =>
      'Twoje konto jest zbyt nowe, aby wybierać role w tej społeczności.';

  @override
  String get selfAssignableRolesNotMemberLongEnough =>
      'Nie należysz jeszcze do tej społeczności wystarczająco długo, aby wybierać role.';

  @override
  String get selfAssignableRolesTimedOut =>
      'Nie możesz wybierać ról podczas czasowego ograniczenia.';

  @override
  String get selfAssignableRolesFinishAccount =>
      'Dokończ konfigurację konta, aby wybierać role w tej społeczności.';

  @override
  String get selfAssignableRolesRoleElevated =>
      'Role z uprawnieniami moderacyjnymi lub administracyjnymi nie mogą być wybierane samodzielnie.';

  @override
  String get selfAssignableRolesRoleAboveModerators =>
      'Role do samodzielnego wyboru muszą znajdować się poniżej każdej roli z uprawnieniami moderacyjnymi.';

  @override
  String selfAssignableRolesSectionNumber(int sectionNumber) {
    return 'Sekcja $sectionNumber';
  }

  @override
  String selfAssignableRolesMoveSectionUp(int sectionNumber) {
    return 'Przesuń sekcję $sectionNumber w górę';
  }

  @override
  String selfAssignableRolesMoveSectionDown(int sectionNumber) {
    return 'Przesuń sekcję $sectionNumber w dół';
  }

  @override
  String selfAssignableRolesDeleteSection(int sectionNumber) {
    return 'Usuń sekcję $sectionNumber';
  }

  @override
  String selfAssignableRolesAddRoleToSection(int sectionNumber) {
    return 'Dodaj rolę do sekcji $sectionNumber';
  }

  @override
  String selfAssignableRolesAddRequiredRoleToSection(int sectionNumber) {
    return 'Dodaj rolę do wymaganych ról sekcji $sectionNumber';
  }

  @override
  String get selfAssignableRolesCantOpenSection =>
      'Niektóre role w tej sekcji znajdują się powyżej Twojej najwyższej roli. Nie możesz udostępnić jej większej liczbie członków.';

  @override
  String get selfAssignableRolesSectionTextPlaceholder =>
      'Wyjaśnij członkom, do czego służą te role';

  @override
  String selfAssignableRolesRemoveRoleFromSection(String roleName) {
    return 'Usuń rolę $roleName z tej sekcji';
  }

  @override
  String selfAssignableRolesMoveRole(String roleName) {
    return 'Przesuń rolę $roleName';
  }

  @override
  String selfAssignableRolesRoleDescriptionLabel(String roleName) {
    return 'Opis dla roli $roleName';
  }

  @override
  String get selfAssignableRolesRoleDescriptionPlaceholder =>
      'Opis (opcjonalnie)';

  @override
  String get selfAssignableRolesAddAtLeastOneRole =>
      'Dodaj co najmniej jedną rolę.';

  @override
  String get selfAssignableRolesRoleLimitLabel => 'Członkowie mogą wybrać';

  @override
  String get selfAssignableRolesRoleLimitAny => 'Dowolną liczbę ról';

  @override
  String get selfAssignableRolesRoleLimitOne => 'Tylko jedną rolę';

  @override
  String selfAssignableRolesRoleLimitUpTo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ról',
      one: '$count roli',
    );
    return 'Do $_temp0';
  }

  @override
  String get selfAssignableRolesRequiredRolesLabel =>
      'Pokazuj tylko członkom z rolą';

  @override
  String get selfAssignableRolesEveryoneCanSee =>
      'Każdy może zobaczyć tę sekcję.';

  @override
  String selfAssignableRolesStopRequiringRole(String roleName) {
    return 'Przestań wymagać roli $roleName';
  }

  @override
  String get selfAssignableRolesNoSectionsYet =>
      'Brak sekcji. Dodaj pierwszą, aby członkowie mogli sami wybierać role.';

  @override
  String get selfAssignableRolesNoRolesToAdd => 'Brak ról do dodania';

  @override
  String get selfAssignableRolesSwitchLabel => 'Role do samodzielnego wyboru';

  @override
  String get selfAssignableRolesSwitchDescription =>
      'Członkowie mogą samodzielnie wybierać role na stronie Role.';

  @override
  String get selfAssignableRolesRoleIsSelfAssignable =>
      'Członkowie mogą wybrać tę rolę na stronie Role.';

  @override
  String get selfAssignableRolesRoleBlockedElevated =>
      'Ta rola jest na stronie Role, ale członkowie nie mogą jej wybrać, dopóki ma uprawnienia moderacyjne.';

  @override
  String get selfAssignableRolesRoleBlockedAboveModerators =>
      'Ta rola jest na stronie Role, ale członkowie nie mogą jej wybrać, dopóki nie znajdzie się poniżej każdej roli z uprawnieniami moderacyjnymi.';

  @override
  String get selfAssignableRolesPageLinkHint => 'Otwiera stronę Role';

  @override
  String get auditLogGuildSelfAssignableRolesTurnedOn =>
      'Włączono role do samodzielnego wyboru';

  @override
  String get auditLogGuildSelfAssignableRolesTurnedOff =>
      'Wyłączono role do samodzielnego wyboru';

  @override
  String get auditLogGuildSelfAssignableRoleSectionsChanged =>
      'Zmieniono sekcje ról do samodzielnego wyboru';

  @override
  String get selfAssignableRolesSectionDescriptionLabel => 'Opis';

  @override
  String get selfAssignableRolesAddRole => 'Dodaj rolę';

  @override
  String get selfAssignableRolesRolesLabel => 'Role';

  @override
  String auditLogSummaryMemberOwnRolesUpdate(String actor) {
    return '$actor zaktualizował(a) swoje role.';
  }

  @override
  String auditLogSummaryMemberSelfAssignedRolesUpdate(String actor) {
    return '$actor zaktualizował(a) swoje samodzielnie wybrane role.';
  }

  @override
  String selfAssignableRolesSectionOptions(int sectionNumber) {
    return 'Opcje dla sekcji $sectionNumber';
  }

  @override
  String get selfAssignableRolesEditRoleHint => 'Edytuj opis lub usuń';

  @override
  String favoriteItemsAutoNameImageFrom(String name) {
    return 'Obraz od $name';
  }

  @override
  String favoriteItemsAutoNameGifFrom(String name) {
    return 'GIF od $name';
  }

  @override
  String favoriteItemsAutoNameVideoFrom(String name) {
    return 'Film od $name';
  }

  @override
  String favoriteItemsAutoNameAudioFrom(String name) {
    return 'Dźwięk od $name';
  }

  @override
  String favoriteItemsAutoNameStickerFrom(String name) {
    return 'Naklejka od $name';
  }

  @override
  String favoriteItemsAutoNameLinkFrom(String name) {
    return 'Link od $name';
  }

  @override
  String get favoriteItemsKindImage => 'Obraz';

  @override
  String get favoriteItemsKindGif => 'GIF';

  @override
  String get favoriteItemsKindVideo => 'Film';

  @override
  String get favoriteItemsKindAudio => 'Dźwięk';

  @override
  String get favoriteItemsKindSticker => 'Naklejka';

  @override
  String get favoriteItemsKindLink => 'Link';

  @override
  String get favoriteItemsAddedToast => 'Dodano do Ulubionych';

  @override
  String get favoriteItemsOpenAction => 'Otwórz';

  @override
  String get favoriteItemsRemovedToast => 'Usunięto z Ulubionych';

  @override
  String favoriteItemsRemovedManyToast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Usunięto $count ulubionych elementów',
      many: 'Usunięto $count ulubionych elementów',
      few: 'Usunięto $count ulubione elementy',
      one: 'Usunięto $count ulubiony element',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsUndo => 'Cofnij';

  @override
  String get favoriteItemsCouldNotAdd =>
      'Nie udało się dodać do Ulubionych. Spróbuj ponownie.';

  @override
  String get favoriteItemsCouldNotRemove =>
      'Nie udało się usunąć z Ulubionych. Spróbuj ponownie.';

  @override
  String favoriteItemsCouldNotRemoveMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Nie udało się usunąć $count ulubionych elementów. Spróbuj ponownie.',
      one: 'Nie udało się usunąć $count ulubionego elementu. Spróbuj ponownie.',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsCouldNotSave =>
      'Nie udało się zapisać zmian. Spróbuj ponownie.';

  @override
  String favoriteItemsRestoredToast(String name) {
    return 'Przywrócono $name';
  }

  @override
  String favoriteItemsRestoreMismatch(String name) {
    return 'Nie udało się przywrócić $name. Kopia na tym komputerze to inny plik.';
  }

  @override
  String favoriteItemsRestoreTooLarge(String name, String limit) {
    return 'Plik $name jest zbyt duży, aby go przywrócić. Limit wynosi $limit.';
  }

  @override
  String favoriteItemsRestoreFailed(String name) {
    return 'Nie udało się przywrócić $name. Spróbuj ponownie.';
  }

  @override
  String get favoriteItemsSizeUnitByte => 'B';

  @override
  String get favoriteItemsSizeUnitKilobyte => 'kB';

  @override
  String get favoriteItemsSizeUnitMegabyte => 'MB';

  @override
  String get favoriteItemsSizeUnitGigabyte => 'GB';

  @override
  String get favoriteItemsSizeUnitTerabyte => 'TB';

  @override
  String get favoriteItemsAddToFavorites => 'Dodaj do Ulubionych';

  @override
  String get favoriteItemsRemoveFromFavorites => 'Usuń z Ulubionych';

  @override
  String get favoritesChannelsTitle => 'Ulubione kanały';

  @override
  String get favoritesAddToFavoriteChannels => 'Dodaj do Ulubionych kanałów';

  @override
  String get favoritesRemoveFromFavoriteChannels => 'Usuń z Ulubionych kanałów';

  @override
  String get emojiMenuPinToTop => 'Przypnij u góry';

  @override
  String get emojiMenuUnpinFromTop => 'Odepnij z góry';

  @override
  String get stickerMenuPinToTop => 'Przypnij u góry';

  @override
  String get stickerMenuUnpinFromTop => 'Odepnij z góry';

  @override
  String get bookmarksSearchPlaceholder => 'Szukaj w zakładkach';

  @override
  String get bookmarksOnlyWithFiles => 'Tylko z plikami';

  @override
  String get bookmarksNoLongerAvailable => 'Już niedostępne';

  @override
  String get bookmarksEditedAfterSave => 'Edytowano po zapisaniu';

  @override
  String bookmarksSavedOn(String date) {
    return 'Zapisano $date';
  }

  @override
  String bookmarksCopyTakenOn(String date) {
    return 'Kopia wykonana $date';
  }

  @override
  String get bookmarksPoll => 'Ankieta';

  @override
  String get bookmarksFromAdultChannel => 'Z kanału 18+';

  @override
  String get bookmarksEditLabel => 'Edytuj etykietę';

  @override
  String get bookmarksAddALabel => 'Dodaj etykietę';

  @override
  String get bookmarksPartialSearch =>
      'Przeszukano tylko Twoje najnowsze zakładki.';

  @override
  String get bookmarksLoadFailed => 'Nie udało się wczytać zakładek';

  @override
  String get bookmarksCouldNotChange =>
      'Nie udało się zmienić zakładki. Spróbuj ponownie.';

  @override
  String get bookmarksEmptyTitle => 'Brak zakładek';

  @override
  String get bookmarksEndTitle => 'To już koniec';

  @override
  String get bookmarksEndText => 'To wszystkie zakładki.';

  @override
  String get bookmarksCopyText => 'Kopiuj tekst';

  @override
  String get bookmarksLostAccess =>
      'Utracono dostęp do tej zapisanej wiadomości. Usunąć?';

  @override
  String get bookmarksRemove => 'Usuń';

  @override
  String bookmarksJumpTo(String name) {
    return 'Przejdź do $name';
  }

  @override
  String bookmarksGroupMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count członków',
      one: '$count członek',
    );
    return '$_temp0';
  }

  @override
  String get bookmarksDirectMessage => 'Wiadomość prywatna';

  @override
  String bookmarksLabel(String label) {
    return 'Etykieta: $label';
  }

  @override
  String get favoriteItemsTab => 'Ulubione';

  @override
  String get favoriteItemsSearchPlaceholder => 'Szukaj w ulubionych';

  @override
  String get favoriteItemsOptions => 'Opcje Ulubionych';

  @override
  String get favoriteItemsSend => 'Wyślij';

  @override
  String get favoriteItemsRename => 'Zmień nazwę';

  @override
  String get favoriteItemsEditTags => 'Edytuj tagi';

  @override
  String get favoriteItemsCopyLink => 'Kopiuj link';

  @override
  String get favoriteItemsJumpToMessage => 'Przejdź do wiadomości';

  @override
  String get favoriteItemsShowInFolder => 'Pokaż w folderze';

  @override
  String get favoriteItemsDownload => 'Pobierz';

  @override
  String get favoriteItemsDownloadFailed =>
      'Nie udało się pobrać pliku. Spróbuj ponownie.';

  @override
  String get favoriteItemsRestore => 'Przywróć';

  @override
  String get favoriteItemsUploadAgain => 'Prześlij ponownie';

  @override
  String get favoriteItemsFileMissing => 'Brak pliku';

  @override
  String favoriteItemsNamedFileMissing(String name) {
    return '$name, brak pliku';
  }

  @override
  String favoriteItemsMeta(String kind, String detail) {
    return '$kind, $detail';
  }

  @override
  String favoriteItemsAddedOn(String date) {
    return 'Dodano $date';
  }

  @override
  String favoriteItemsRestoreItem(String name) {
    return 'Przywróć $name';
  }

  @override
  String favoriteItemsSendItem(String name) {
    return 'Wyślij $name';
  }

  @override
  String get favoriteItemsName => 'Nazwa';

  @override
  String get favoriteItemsTags => 'Tagi';

  @override
  String get favoriteItemsAltText => 'Tekst alternatywny';

  @override
  String get favoriteItemsAltTextPlaceholder =>
      'Opisz ten element dla osób korzystających z czytników ekranu';

  @override
  String get favoriteItemsTagsPlaceholder => 'Oddziel tagi przecinkami';

  @override
  String get favoriteItemsSortBy => 'Sortuj według';

  @override
  String get favoriteItemsType => 'Typ';

  @override
  String get favoriteItemsExport => 'Eksportuj ulubione';

  @override
  String get favoriteItemsImport => 'Importuj ulubione';

  @override
  String get favoriteItemsSettings => 'Ustawienia Ulubionych';

  @override
  String get favoriteItemsOpenFavorites => 'Otwórz Ulubione';

  @override
  String get favoriteItemsEmptyTitle => 'Brak ulubionych';

  @override
  String get favoriteItemsEmptyHintDesktop =>
      'Najedź na dowolne multimedia i kliknij gwiazdkę lub kliknij je prawym przyciskiem myszy';

  @override
  String get favoriteItemsEmptyHintTouch =>
      'Naciśnij i przytrzymaj dowolne multimedia, a następnie wybierz Dodaj do Ulubionych';

  @override
  String get favoriteItemsNoResults => 'Brak wyników';

  @override
  String get favoriteItemsTryAnotherSearch =>
      'Spróbuj innego słowa lub pokaż wszystkie typy.';

  @override
  String get favoriteItemsTryAnotherWord => 'Spróbuj innego słowa.';

  @override
  String get favoriteItemsCheckConnection =>
      'Sprawdź połączenie i spróbuj ponownie.';

  @override
  String get favoriteItemsLoadFailed => 'Nie udało się wczytać ulubionych';

  @override
  String get favoriteItemsLoadStale =>
      'Nie udało się odświeżyć ulubionych. Widoczne elementy mogą być nieaktualne.';

  @override
  String get favoriteItemsTryAgain => 'Spróbuj ponownie';

  @override
  String get favoriteItemsDone => 'Gotowe';

  @override
  String favoriteItemsResultsFor(int count, String query) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wyników dla „$query” w nazwach i tagach',
      many: '$count wyników dla „$query” w nazwach i tagach',
      few: '$count wyniki dla „$query” w nazwach i tagach',
      one: '$count wynik dla „$query” w nazwach i tagach',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsFirstTitle =>
      'Twój pierwszy ulubiony element jest tutaj';

  @override
  String get favoriteItemsFirstText =>
      'Wszystko, co dodasz, pojawia się w tej karcie. Wybierz element, aby go wysłać, lub otwórz jego menu, aby zmienić nazwę albo dodać tagi.';

  @override
  String get favoriteItemsFirstTextTouch =>
      'Wszystko, co dodasz, pojawia się w tej karcie. Dotknij element, aby go wysłać, lub przytrzymaj go, aby zmienić nazwę albo dodać tagi.';

  @override
  String get favoriteItemsUploadFile => 'Prześlij plik';

  @override
  String get favoriteItemsDropToAdd =>
      'Upuść pliki, aby dodać je do Ulubionych';

  @override
  String favoriteItemsUploadingOne(String name, double percent) {
    final intl.NumberFormat percentNumberFormat =
        intl.NumberFormat.percentPattern(localeName);
    final String percentString = percentNumberFormat.format(percent);

    return 'Przesyłanie $name ($percentString)';
  }

  @override
  String favoriteItemsUploadingMany(int done, int total, double percent) {
    final intl.NumberFormat percentNumberFormat =
        intl.NumberFormat.percentPattern(localeName);
    final String percentString = percentNumberFormat.format(percent);

    return 'Przesyłanie $done z $total ($percentString)';
  }

  @override
  String get favoriteItemsUploadingSpoken => 'Przesyłanie plików do Ulubionych';

  @override
  String favoriteItemsUploaded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dodano $count plików do Ulubionych',
      many: 'Dodano $count plików do Ulubionych',
      few: 'Dodano $count pliki do Ulubionych',
      one: 'Dodano $count plik do Ulubionych',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsUploadAlreadyFavorite(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plików było już w Ulubionych',
      many: '$count plików było już w Ulubionych',
      few: '$count pliki były już w Ulubionych',
      one: '$count plik był już w Ulubionych',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsUploadTooLarge(String name, String limit) {
    return 'Plik $name jest zbyt duży, aby dodać go do Ulubionych. Limit wynosi $limit.';
  }

  @override
  String favoriteItemsUploadUnsupported(String name) {
    return 'Nie można dodać pliku $name do Ulubionych. Wybierz obraz, GIF, film lub plik dźwiękowy.';
  }

  @override
  String favoriteItemsUploadFailed(String name) {
    return 'Nie udało się dodać $name do Ulubionych. Spróbuj ponownie.';
  }

  @override
  String get favoriteItemsUploadCancelled => 'Anulowano przesyłanie';

  @override
  String get favoriteItemsAddFromLink => 'Dodaj z linku';

  @override
  String get favoriteItemsLinkLabel => 'Link';

  @override
  String get favoriteItemsLinkAdd => 'Dodaj';

  @override
  String get favoriteItemsLinkInvalid =>
      'Wpisz link zaczynający się od http:// lub https://.';

  @override
  String favoriteItemsOpenPreview(String title) {
    return 'Otwórz $title';
  }

  @override
  String get favoriteItemsGotIt => 'Rozumiem';

  @override
  String favoriteItemsShowingNewest(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Wyświetlanie wyników z $countString najnowszych ulubionych';
  }

  @override
  String get favoriteItemsFilterAll => 'Wszystkie ulubione';

  @override
  String get favoriteItemsFilterImages => 'Obrazy';

  @override
  String get favoriteItemsFilterGifs => 'GIF-y';

  @override
  String get favoriteItemsFilterVideos => 'Filmy';

  @override
  String get favoriteItemsFilterStickers => 'Naklejki';

  @override
  String get favoriteItemsFilterLinks => 'Linki';

  @override
  String get favoriteItemsFilterAudio => 'Dźwięk';

  @override
  String get favoriteItemsRecentlyUsed => 'Ostatnio używane';

  @override
  String get favoriteItemsSortAdded => 'Ostatnio dodane';

  @override
  String get favoriteItemsSortName => 'Nazwa';

  @override
  String get favoriteItemsSortSize => 'Rozmiar';

  @override
  String get favoriteItemsToggleShortcut => 'Przełącz Ulubione';

  @override
  String get favoriteItemsShowButton => 'Pokaż przycisk Ulubione';

  @override
  String get favoriteItemsPinned => 'Przypięte';

  @override
  String get favoriteItemsCopiesOnThisComputer => 'Kopie na tym komputerze';

  @override
  String get favoriteItemsCopiesOffTitle =>
      'Kopie na tym komputerze są wyłączone';

  @override
  String get favoriteItemsCopiesOffDetail =>
      'Przechowuj kopię każdego ulubionego elementu w wybranym folderze.';

  @override
  String favoriteItemsCopiesCopying(int done, int total) {
    final intl.NumberFormat doneNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String doneString = doneNumberFormat.format(done);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Kopiowanie $doneString z $totalString';
  }

  @override
  String get favoriteItemsCopiesUpToDateTitle =>
      'Kopie na tym komputerze są aktualne';

  @override
  String get favoriteItemsCopiesUpToDate => 'Aktualne';

  @override
  String favoriteItemsCopiesCountAndSize(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plików, $size',
      many: '$count plików, $size',
      few: '$count pliki, $size',
      one: '$count plik, $size',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsCopiesUpToDateCopied(String when) {
    return 'Aktualne, ostatnia kopia: $when';
  }

  @override
  String get favoriteItemsCopiesPausedTitle => 'Kopiowanie wstrzymane';

  @override
  String get favoriteItemsCopiesPausedDetail =>
      'Wznów w ustawieniach Ulubionych';

  @override
  String get favoriteItemsCopiesOfflineTitle => 'Oczekiwanie na połączenie';

  @override
  String get favoriteItemsCopiesOfflineDetail =>
      'Kopiowanie zostanie wznowione po powrocie do sieci';

  @override
  String get favoriteItemsCopiesDiskFull =>
      'Brak miejsca na dysku. Zwolnij trochę przestrzeni i spróbuj ponownie.';

  @override
  String get favoriteItemsCopiesMissingFolder =>
      'OpenPak nie może znaleźć tego folderu. Podłącz ponownie dysk lub wybierz inny folder.';

  @override
  String get favoriteItemsCopiesNoPermission =>
      'OpenPak nie ma uprawnień do zapisu w tym folderze. Wybierz inny folder lub zmień jego uprawnienia.';

  @override
  String get favoriteItemsCopiesOtherAccount =>
      'Ten folder zawiera ulubione innego konta. Wybierz inny folder.';

  @override
  String get favoriteItemsOpenFolder => 'Otwórz folder';

  @override
  String get favoriteItemsChooseFolder => 'Wybierz folder';

  @override
  String get favoriteItemsCopiesPause => 'Wstrzymaj';

  @override
  String get favoriteItemsCopiesResume => 'Wznów';

  @override
  String get favoriteItemsCopiesOnThisPhone => 'Kopie na tym telefonie';

  @override
  String get favoriteItemsCopiesOffTitlePhone =>
      'Kopie na tym telefonie są wyłączone';

  @override
  String get favoriteItemsCopiesOffDetailPhone =>
      'Przechowuj kopię każdego ulubionego elementu na tym telefonie.';

  @override
  String get favoriteItemsCopiesUpToDateTitlePhone =>
      'Kopie na tym telefonie są aktualne';

  @override
  String get favoriteItemsKeepCopiesPhone => 'Zachowuj kopie na tym telefonie';

  @override
  String get favoriteItemsKeepCopiesTextPhone =>
      'OpenPak zapisuje każdy ulubiony element jako plik na tym telefonie i aktualizuje kopie po dodaniu lub usunięciu ulubionych. Jeśli oryginalny plik przestanie być dostępny, możesz go przywrócić z tej kopii.';

  @override
  String get favoriteItemsCopiesTurnedOffPhone =>
      'Kopiowanie jest wyłączone. Kopie zapisane już na tym telefonie nadal tam są.';

  @override
  String get favoriteItemsCopiesRemovedNotePhone =>
      'Gdy usuniesz ulubiony element, jego kopia na tym telefonie jest przechowywana przez 30 dni, a następnie usuwana.';

  @override
  String get favoriteItemsCopiesDiskFullPhone =>
      'Na tym telefonie skończyło się miejsce. Zwolnij trochę przestrzeni i spróbuj ponownie.';

  @override
  String get favoriteItemsCopiesSaveFailedPhone =>
      'OpenPak nie mógł zapisać kopii na tym telefonie. Spróbuj ponownie.';

  @override
  String favoriteItemsRestoreMismatchPhone(String name) {
    return 'Nie udało się przywrócić $name. Kopia na tym telefonie to inny plik.';
  }

  @override
  String favoriteItemsRestoreBannerPhone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Oryginalne pliki $count ulubionych elementów nie są już dostępne. Możesz je przywrócić z kopii na tym telefonie.',
      one:
          'Oryginalny plik $count ulubionego elementu nie jest już dostępny. Możesz go przywrócić z kopii na tym telefonie.',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsCopiesStorageUsed => 'Zajęte miejsce';

  @override
  String get favoriteItemsKeepCopies => 'Zachowuj kopie na tym komputerze';

  @override
  String get favoriteItemsKeepCopiesText =>
      'OpenPak zapisuje każdy ulubiony element jako plik w wybranym folderze i aktualizuje go po dodaniu lub usunięciu ulubionych. Jeśli oryginalny plik przestanie być dostępny, możesz go przywrócić z tej kopii.';

  @override
  String get favoriteItemsCopiesTurnedOff =>
      'Kopiowanie jest wyłączone. Twój folder i zapisane w nim pliki nadal tam są.';

  @override
  String get favoriteItemsCopiesRemovedNote =>
      'Gdy usuniesz ulubiony element, jego kopia trafia do folderu Removed w tym katalogu i zostaje usunięta po 30 dniach.';

  @override
  String get favoriteItemsCopiesStatus => 'Status';

  @override
  String get favoriteItemsCopiesFiles => 'Pliki';

  @override
  String get favoriteItemsCopiesOnDisk => 'Na dysku';

  @override
  String get favoriteItemsCopiesLastCopied => 'Ostatnio skopiowano';

  @override
  String get favoriteItemsCopiesNever => 'Jeszcze nie';

  @override
  String get favoriteItemsRestoreBannerTitle => 'Brakujące pliki';

  @override
  String favoriteItemsRestoreBanner(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Oryginalne pliki $count ulubionych elementów nie są już dostępne. Możesz je przywrócić z kopii na tym komputerze.',
      one:
          'Oryginalny plik $count ulubionego elementu nie jest już dostępny. Możesz go przywrócić z kopii na tym komputerze.',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsRestoreAll => 'Przywróć wszystkie';

  @override
  String favoriteItemsRestoring(int done, int total) {
    return 'Przywracanie $done z $total';
  }

  @override
  String favoriteItemsRestoredFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Przywrócono $count plików',
      many: 'Przywrócono $count plików',
      few: 'Przywrócono $count pliki',
      one: 'Przywrócono $count plik',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsRestoredFilesSentence(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Przywrócono $count plików.',
      many: 'Przywrócono $count plików.',
      few: 'Przywrócono $count pliki.',
      one: 'Przywrócono $count plik.',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsTransferTitle => 'Eksport i import';

  @override
  String get favoriteItemsTransferText =>
      'Eksport tworzy pojedynczy plik .zip ze wszystkimi plikami oraz listą nazw, tagów i ich źródeł. Import nie wymaga oryginalnych wiadomości ani linków i pomija wszystko, co już masz.';

  @override
  String get favoriteItemsShowInSuggestions =>
      'Pokazuj ulubione w podpowiedziach';

  @override
  String get favoriteItemsShowInSuggestionsText =>
      'Gdy wpiszesz dwukropek i słowo w polu wiadomości, pasujące ulubione pojawią się obok emoji.';

  @override
  String get favoriteItemsShowButtonText =>
      'Wyświetla przycisk gwiazdki obok pola wiadomości. Wybierz go, aby otworzyć Ulubione.';

  @override
  String get favoriteItemsHowItWorks => 'Jak działają Ulubione';

  @override
  String get favoriteItemsLearnMore => 'Dowiedz się więcej';

  @override
  String get favoriteItemsYourFavorites => 'Twoje ulubione';

  @override
  String get favoriteItemsExportPreparing => 'Przygotowywanie ulubionych';

  @override
  String get favoriteItemsImportPreparing => 'Odczytywanie pliku';

  @override
  String get favoriteItemsExportRunning => 'Eksportowanie ulubionych';

  @override
  String get favoriteItemsImportRunning => 'Importowanie ulubionych';

  @override
  String favoriteItemsExportProgress(int done, int total) {
    return 'Eksportowanie $done z $total';
  }

  @override
  String favoriteItemsImportProgress(int done, int total) {
    return 'Importowanie $done z $total';
  }

  @override
  String get favoriteItemsAllTypes => 'Wszystkie typy';

  @override
  String get favoriteItemsSelect => 'Zaznacz';

  @override
  String get favoriteItemsListView => 'Lista';

  @override
  String get favoriteItemsGridView => 'Siatka';

  @override
  String get favoriteItemsLayout => 'Układ';

  @override
  String favoriteItemsSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zaznaczono $count',
      one: 'Zaznaczono $count',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsExportSelected => 'Eksportuj';

  @override
  String get favoriteItemsMore => 'Więcej';

  @override
  String get favoriteItemsSelectAll => 'Zaznacz wszystko';

  @override
  String favoriteItemsExported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wyeksportowano $count ulubionych elementów',
      many: 'Wyeksportowano $count ulubionych elementów',
      few: 'Wyeksportowano $count ulubione elementy',
      one: 'Wyeksportowano $count ulubiony element',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsExportedSentence(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wyeksportowano $count ulubionych elementów.',
      many: 'Wyeksportowano $count ulubionych elementów.',
      few: 'Wyeksportowano $count ulubione elementy.',
      one: 'Wyeksportowano $count ulubiony element.',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsMissingFilesSentence(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plików nie było już dostępnych.',
      many: '$count plików nie było już dostępnych.',
      few: '$count pliki nie były już dostępne.',
      one: '$count plik nie był już dostępny.',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsExportFailed =>
      'Nie udało się wyeksportować ulubionych. Spróbuj ponownie.';

  @override
  String get favoriteItemsNothingToExport =>
      'Nie masz jeszcze żadnych ulubionych do wyeksportowania';

  @override
  String favoriteItemsImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zaimportowano $count ulubionych elementów',
      many: 'Zaimportowano $count ulubionych elementów',
      few: 'Zaimportowano $count ulubione elementy',
      one: 'Zaimportowano $count ulubiony element',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsImportedSentence(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zaimportowano $count ulubionych elementów.',
      many: 'Zaimportowano $count ulubionych elementów.',
      few: 'Zaimportowano $count ulubione elementy.',
      one: 'Zaimportowano $count ulubiony element.',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsAlreadyHereSentence(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementów było już w Twoich ulubionych.',
      many: '$count elementów było już w Twoich ulubionych.',
      few: '$count elementy były już w Twoich ulubionych.',
      one: '$count element był już w Twoich ulubionych.',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsNothingNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Nic nowego do zaimportowania. Wszystkie $count są już w Twoich ulubionych.',
      one:
          'Nic nowego do zaimportowania. Ten element jest już w Twoich ulubionych.',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsImportSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nie udało się dodać $count elementów',
      one: 'Nie udało się dodać $count elementu',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsImportUnreadable =>
      'Nie można odczytać tego pliku. Wybierz archiwum ulubionych OpenPak (.zip) lub listę linków (.txt).';

  @override
  String get favoriteItemsImportNewer =>
      'To archiwum zostało utworzone w nowszej wersji OpenPak. Zaktualizuj aplikację i spróbuj ponownie.';

  @override
  String get favoriteItemsExportCancelled => 'Anulowano eksport';

  @override
  String get favoriteItemsImportCancelled => 'Anulowano import';

  @override
  String get favoriteItemsImportCancelledSentence => 'Anulowano import.';

  @override
  String favoriteItemsSentenceJoin(String first, String second) {
    return '$first $second';
  }

  @override
  String get favoriteItemsTransferBusy =>
      'Eksport lub import nadal trwa. Spróbuj ponownie po jego zakończeniu.';

  @override
  String get favoriteItemsKeywordExport => 'Eksport';

  @override
  String get favoriteItemsKeywordImport => 'Import';

  @override
  String get favoriteItemsKeywordFolder => 'Folder';

  @override
  String get favoriteItemsKeywordRestore => 'Przywróć';

  @override
  String get openPakAddToCalendar => 'Dodaj do kalendarza';

  @override
  String get openPakAllConsoles => 'Wszystkie konsole';

  @override
  String openPakGameCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gier',
      few: '$count gry',
      one: '$count gra',
      zero: '0 gier',
    );
    return '$_temp0';
  }

  @override
  String get openPakLiveNow => 'Na żywo';

  @override
  String openPakCodeCopied(String console) {
    return 'Skopiowano kod dla $console';
  }

  @override
  String openPakShareReview(String game) {
    return 'Publiczne · $game\n\nSprawdź link do wydarzenia i napisz nowy post. Szczegóły czatu i pokoju pozostaną tutaj.';
  }

  @override
  String get openPakAllGames => 'Wszystkie gry';

  @override
  String get openPakBackToDay => 'Wróć do dnia';

  @override
  String get openPakBackToMonth => 'Wróć do miesiąca';

  @override
  String get openPakBrowseOpenMaker => 'Przeglądaj OpenMaker';

  @override
  String get openPakCalendar => 'Kalendarz';

  @override
  String get openPakCancel => 'Anuluj';

  @override
  String get openPakChooseAReminderBeforeSavingSaved =>
      'Wybierz przypomnienie przed zapisaniem. Zapisane wydarzenia nie zaktualizują się, jeśli harmonogram się zmieni.';

  @override
  String get openPakClearSearch => 'Wyczyść wyszukiwanie';

  @override
  String get openPakClose => 'Zamknij';

  @override
  String get openPakCopyLink => 'Kopiuj link';

  @override
  String get openPakCouldNotCopyTheCode => 'Nie udało się skopiować kodu.';

  @override
  String get openPakCouldNotLoadGamesTryRefresh =>
      'Nie udało się wczytać gier. Spróbuj odświeżyć.';

  @override
  String get openPakCouldNotOpenACalendarApp =>
      'Nie udało się otworzyć aplikacji kalendarza.';

  @override
  String get openPakCouldNotOpenTheEventPage =>
      'Nie udało się otworzyć strony wydarzenia.';

  @override
  String get openPakCouldNotOpenVideoCheckYour =>
      'Nie udało się otworzyć wideo. Sprawdź połączenie.';

  @override
  String get openPakCourseHistoryBrowseOnly =>
      'Historia poziomów (tylko przeglądanie)';

  @override
  String get openPakCourseMakerTagOrID => 'Poziom, twórca, tag lub ID';

  @override
  String get openPakCupResults => 'Wyniki pucharu';

  @override
  String get openPakDiscussions => 'Dyskusje';

  @override
  String get openPakEnds => 'Koniec';

  @override
  String get openPakEventDetails => 'Szczegóły wydarzenia';

  @override
  String get openPakEventEnded => 'Wydarzenie zakończone';

  @override
  String get openPakFindAGameOrConsole => 'Znajdź grę lub konsolę';

  @override
  String get openPakGames => 'Gry';

  @override
  String get openPakHelpVideosPakka => 'Poradniki wideo · Pakka';

  @override
  String get openPakHideDetails => 'Ukryj szczegóły';

  @override
  String get openPakLinkCopied => 'Skopiowano link';

  @override
  String get openPakLocalTime => 'Czas lokalny';

  @override
  String get openPakNextEvent => 'Następne wydarzenie';

  @override
  String get openPakNextMonth => 'Następny miesiąc';

  @override
  String get openPakNoEventsOnThisDay => 'Brak wydarzeń tego dnia.';

  @override
  String get openPakNoFeatureListYet => 'Brak listy funkcji';

  @override
  String get openPakNoMatchingGames => 'Brak pasujących gier.';

  @override
  String get openPakNoMatchingGuides => 'Brak pasujących poradników.';

  @override
  String get openPakOpenComposer => 'Otwórz edytor';

  @override
  String get openPakOpenDiscussion => 'Otwórz dyskusję';

  @override
  String get openPakOpenPakCommunitySignInIsUnavailable =>
      'Logowanie do OpenPak Community jest niedostępne.';

  @override
  String get openPakPasteThisLinkIntoSubscribeBy =>
      'Wklej ten link w opcji subskrypcji przez URL w swojej aplikacji kalendarza. Zmiany pojawią się po odświeżeniu aplikacji.';

  @override
  String get openPakPlayerCountsUnavailable =>
      'Liczba graczy jest niedostępna.';

  @override
  String get openPakPlayingNow => 'Teraz grają';

  @override
  String get openPakPreviousMonth => 'Poprzedni miesiąc';

  @override
  String get openPakRefresh => 'Odśwież';

  @override
  String get openPakScheduleUnavailableOrOutOfDate =>
      'Harmonogram niedostępny lub nieaktualny. Spróbuj ponownie';

  @override
  String get openPakSearchOpenMaker => 'Szukaj w OpenMaker';

  @override
  String get openPakSearchGuides => 'Szukaj poradników';

  @override
  String get openPakSelectTheLinkAndCopyIt =>
      'Zaznacz link i skopiuj go ręcznie.';

  @override
  String get openPakShareToOpenVerse => 'Udostępnij w OpenVerse';

  @override
  String get openPakShowDiscussions => 'Pokaż dyskusje';

  @override
  String get openPakStageRotation => 'Rotacja aren';

  @override
  String get openPakStarts => 'Początek';

  @override
  String get openPakSubscribe => 'Subskrybuj';

  @override
  String get openPakToday => 'Dzisiaj';

  @override
  String get openPakUseYourOpenPakAccountToFind =>
      'Użyj swojego konta OpenPak, aby znaleźć znajomych i dołączyć do rozmowy.';

  @override
  String openPakPlaying(String count) {
    return '$count gra';
  }

  @override
  String openPakLocalEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wydarzeń',
      few: '$count wydarzenia',
      one: '$count wydarzenie',
      zero: '0 wydarzeń',
    );
    return 'Czas lokalny · $_temp0';
  }

  @override
  String openPakDayEvents(String date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wydarzeń',
      few: '$count wydarzenia',
      one: '$count wydarzenie',
      zero: '0 wydarzeń',
    );
    return '$date, $_temp0';
  }

  @override
  String openPakCupResultsUrl(String url) {
    return 'Otwórz $url, aby zobaczyć wyniki pucharu.';
  }

  @override
  String openPakCopyCode(String console) {
    return 'Kopiuj kod $console';
  }

  @override
  String openPakSubscribeTo(String game) {
    return 'Subskrybuj $game';
  }

  @override
  String openPakViewCup(String edition) {
    return 'Zobacz puchar $edition w OpenKart';
  }

  @override
  String openPakFeatureCount(String count, String total) {
    return 'Obsługiwane funkcje · $count z $total';
  }

  @override
  String openPakBrowserLink(String url) {
    return 'Otwórz w przeglądarce: $url';
  }

  @override
  String get openPakShowCalendar => 'Pokaż kalendarz';

  @override
  String get openPakShowGames => 'Pokaż gry';

  @override
  String get openPakReminders => 'Przypomnienia 15 minut przed';

  @override
  String get openPakViewSchedule => 'Zobacz harmonogram OpenSplat';

  @override
  String get openPakStatusLive => 'Na żywo';

  @override
  String get openPakStatusBeta => 'Beta';

  @override
  String get openPakDiscussionLabel => 'Dyskusja';

  @override
  String get openPakLobbyRetrying =>
      'Sesje są niedostępne. Ponowna próba za chwilę…';

  @override
  String get openPakLobbyConnected => 'Połączeni gracze';

  @override
  String get openPakLobbySessions => 'Sesje gier';

  @override
  String get openPakLobbySeats => 'Zajęte miejsca';

  @override
  String get openPakLobbyServers => 'Odpowiadające serwery';

  @override
  String get openPakLobbyTitle => 'Lobby gier';

  @override
  String openPakLobbyChecked(String time) {
    return 'Sprawdzono $time';
  }

  @override
  String get openPakLobbyPending =>
      'Niektóre serwery jeszcze nie odpowiedziały. Dostępnych sesji może być więcej.';

  @override
  String get openPakLobbySearch => 'Znajdź grę';

  @override
  String get openPakLobbyAvailable => 'Tylko z wolnymi miejscami';

  @override
  String get openPakLobbyFriends => 'Ze znajomymi';

  @override
  String get openPakLobbyPublic => 'Tylko publiczne';

  @override
  String get openPakLobbyClear => 'Wyczyść filtry';

  @override
  String get openPakLobbyUnavailable => 'Sesje niedostępne';

  @override
  String get openPakLobbyNone => 'Nie zgłoszono żadnych sesji';

  @override
  String get openPakLobbyNoMatch => 'Brak pasujących sesji';

  @override
  String get openPakLobbyFull => 'Pełne';

  @override
  String get openPakLobbyOne => '1 wolne miejsce';

  @override
  String openPakLobbyMany(String count) {
    return 'Wolne miejsca: $count';
  }

  @override
  String openPakLobbyPrivateCount(String count, String total) {
    return 'Prywatne · $count z $total graczy';
  }

  @override
  String openPakLobbyPublicCount(String count, String total) {
    return 'Publiczne · $count z $total graczy';
  }

  @override
  String openPakLobbyPlaying(String count) {
    return 'Znajomi w grze ($count)';
  }

  @override
  String get openPakMessagePreviews => 'Podgląd wiadomości';

  @override
  String get openPakMessagePreviewsHint =>
      'Pokazuj nazwy, tekst i obrazy w powiadomieniach Androida dla wszystkich kont na tym urządzeniu. Wyłączenie tej opcji usuwa bieżące powiadomienia i ukrywa szybkie odpowiedzi.';

  @override
  String get openPakMessagePreviewsError =>
      'Nie udało się dokończyć aktualizacji powiadomień. Sprawdź to ustawienie i usuń stare powiadomienia.';
}
