// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'fluxer_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class FluxerLocalizationsDe extends FluxerLocalizations {
  FluxerLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get chatJumpToPresent => 'Zum Ende springen';

  @override
  String get chatViewingOlderMessages => 'Du siehst dir ältere Nachrichten an';

  @override
  String get chatNewMessagesBarJumpToFirstUnread =>
      'Zur ersten ungelesenen Nachricht springen';

  @override
  String get chatNewMessagesBarMarkAsRead => 'Als gelesen markieren';

  @override
  String get chatNewMessagesBarMarkRead => 'Als gelesen markieren';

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

    return '$unreadCountString+ neue Nachrichten seit $compactTime';
  }

  @override
  String chatNewMessagesBarNewMessagesSince(
    int unreadCount,
    String compactTime,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount neue Nachrichten',
      one: '$unreadCount neue Nachricht',
    );
    return '$_temp0 seit $compactTime';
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

    return '$unreadCountString+ neue seit $shortTime';
  }

  @override
  String chatNewMessagesBarNewSince(int unreadCount, String shortTime) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount neue',
      one: '$unreadCount neue',
    );
    return '$_temp0 seit $shortTime';
  }

  @override
  String get reconnectingBody =>
      'Mit der Instanz stimmt etwas nicht.\nSollte gleich behoben sein!';

  @override
  String instanceUnavailableTitle(String domain) {
    return '$domain nicht erreichbar';
  }

  @override
  String get instanceUnavailableBody =>
      'OpenPak versucht weiterhin, die Verbindung wiederherzustellen.';

  @override
  String get instanceMaintenanceTitle => 'Wartungsarbeiten';

  @override
  String instanceMaintenanceBody(String domain) {
    return 'Auf $domain finden derzeit Wartungsarbeiten statt. OpenPak verbindet sich automatisch wieder, sobald der Dienst zurück ist.';
  }

  @override
  String instanceMaintenanceExpectedBack(String time) {
    return 'Voraussichtlich wieder erreichbar gegen $time.';
  }

  @override
  String get instanceMaintenanceDetails => 'Wartungsdetails anzeigen';

  @override
  String get gatewayReconnectingToast => 'Verbindung wird wiederhergestellt…';

  @override
  String get gatewayReconnectTryAgain => 'Erneut versuchen';

  @override
  String get gatewayConnectedToast => 'Verbunden';

  @override
  String get gatewayOfflineToast =>
      'Du bist offline. OpenPak verbindet sich wieder, sobald du wieder online bist.';

  @override
  String get sessionExpiredToast =>
      'Deine Sitzung ist abgelaufen. Bitte melde dich erneut an.';

  @override
  String accountDeletionScheduledNotice(String date) {
    return 'Dein Account wird am $date gelöscht. Wenn du dich vorher anmeldest, wird die Löschung abgebrochen.';
  }

  @override
  String get accountDeletionScheduledNoticeNoDate =>
      'Dein Account ist zur Löschung vorgemerkt. Wenn du dich vor dem Löschdatum anmeldest, wird die Löschung abgebrochen.';

  @override
  String get accountDeletionImmediateNotice =>
      'Wir löschen deinen Account jetzt. Wenn dein Account eine E-Mail-Adresse hat, schicken wir dir eine E-Mail, sobald das erledigt ist.';

  @override
  String get accountDeletionImmediateNoticeNoEmail =>
      'Wir löschen deinen Account jetzt.';

  @override
  String get accountDisabledNotice =>
      'Dein Account ist deaktiviert. Melde dich wieder an, wann immer du ihn nutzen möchtest.';

  @override
  String splashStartupFailed(String error) {
    return 'Konnte nicht starten: $error';
  }

  @override
  String get retry => 'Erneut versuchen';

  @override
  String get splashConnectionLost => 'Verbindung unterbrochen';

  @override
  String get splashViewOnStatusPage => 'Auf der Statusseite anzeigen';

  @override
  String get splashConnectionIssuesPrompt => 'Verbindungsprobleme?';

  @override
  String get splashStatusPageLink => 'Statusseite';

  @override
  String get splashReadIncident => 'Störung anzeigen';

  @override
  String get splashIncidentHistory => 'Störungsverlauf';

  @override
  String get nagbarLearnMore => 'Mehr erfahren';

  @override
  String nagbarMaintenanceScheduled(String localizedTime, String duration) {
    return 'Wartungsarbeiten sind für $localizedTime geplant. Voraussichtliche Dauer: $duration.';
  }

  @override
  String nagbarMaintenanceInProgress(String duration) {
    return 'Wartungsarbeiten laufen. Voraussichtliche Dauer: $duration.';
  }

  @override
  String get nagbarMaintenanceComplete => 'Wartung abgeschlossen.';

  @override
  String nagbarUnclaimedAccountMessage(String displayName) {
    return 'Hallo $displayName, beanspruche deinen Account, um den Verlust des Zugriffs zu verhindern.';
  }

  @override
  String nagbarEmailVerificationMessage(String displayName) {
    return 'Hallo $displayName, bitte bestätige deine E-Mail-Adresse.';
  }

  @override
  String get verificationResendEmail => 'E-Mail erneut senden';

  @override
  String get verificationEmailSent =>
      'Verifizierungs-E-Mail gesendet. Posteingang prüfen.';

  @override
  String get verificationEmailRateLimited =>
      'Du hast zu viele Verifizierungs-E-Mails angefordert. Bitte warte einen Moment und versuche es erneut.';

  @override
  String get nagbarOpenSettings => 'Einstellungen öffnen';

  @override
  String get systemPermissionSettingsTitle => 'Berechtigung aktivieren';

  @override
  String get systemPermissionSettingsOpenSettings => 'Einstellungen öffnen';

  @override
  String systemPermissionMicrophoneMessage(String productName) {
    return '$productName hat keinen Zugriff auf dein Mikrofon. Du kannst den Zugriff in den Datenschutzeinstellungen deines Geräts aktivieren.';
  }

  @override
  String systemPermissionCameraMessage(String productName) {
    return '$productName hat keinen Zugriff auf deine Kamera. Du kannst den Zugriff in den Datenschutzeinstellungen deines Geräts aktivieren.';
  }

  @override
  String systemPermissionPhotosMessage(String productName) {
    return '$productName hat keinen Zugriff auf deine Fotomediathek. Du kannst den Zugriff in den Privatsphäre-Einstellungen deines Geräts aktivieren.';
  }

  @override
  String systemPermissionNotificationsMessage(String productName) {
    return '$productName hat keine Berechtigung, Benachrichtigungen zu senden. Du kannst sie in deinen Geräteeinstellungen aktivieren.';
  }

  @override
  String nagbarPremiumGracePeriod(String productName, String graceDate) {
    return 'Dein Abonnement konnte nicht erneuert werden, aber du hast bis zum $graceDate weiterhin Zugriff auf die $productName-Vorteile. Handle jetzt, sonst verlierst du alle Vorteile.';
  }

  @override
  String nagbarPremiumGracePeriodNoAction(
    String productName,
    String graceDate,
  ) {
    return 'Dein $productName-Abonnement konnte nicht verlängert werden. Du behältst deine $productName-Vorteile bis zum $graceDate.';
  }

  @override
  String nagbarPremiumExpired(String productName) {
    return 'Dein $productName-Abonnement ist abgelaufen. Erneuere es jetzt, um deine Vorteile zu behalten.';
  }

  @override
  String nagbarPremiumExpiredNoAction(String productName) {
    return 'Dein $productName-Abonnement ist abgelaufen.';
  }

  @override
  String get nagbarManageSubscription => 'Abonnement verwalten';

  @override
  String nagbarPremiumOnboardingDefault(
    String productFullName,
    String productName,
  ) {
    return 'Willkommen bei $productFullName. Entdecke deine $productName-Vorteile und verwalte dein Abonnement.';
  }

  @override
  String nagbarViewPremiumFeatures(String productName) {
    return '$productName-Funktionen ansehen';
  }

  @override
  String get nagbarGiftInventoryOne =>
      'Du hast einen neuen Geschenkcode in deinem Geschenkelager.';

  @override
  String nagbarGiftInventoryMany(int count) {
    return 'Du hast $count neue Geschenk-Codes in deinem Inventar.';
  }

  @override
  String get nagbarViewGiftInventory => 'Geschenkinventar ansehen';

  @override
  String get nagbarVisionaryMfa =>
      'Aktiviere die Zwei-Faktor-Authentifizierung, um dein Visionary-Konto zu schützen.';

  @override
  String get nagbarEnableMfa => '2FA aktivieren';

  @override
  String nagbarGuildMfaRequirement(String communityName) {
    return 'Moderationsaktionen in $communityName erfordern eine Zwei-Faktor-Authentifizierung. Aktiviere 2FA, um hier Mitglieder zu kicken, zu bannen, ein Timeout zu verhängen oder Nachrichten zu löschen.';
  }

  @override
  String get nagbarPushNotification =>
      'Aktiviere Benachrichtigungen, damit du keine Nachrichten und Erwähnungen verpasst.';

  @override
  String get nagbarEnableNotifications => 'Benachrichtigungen aktivieren';

  @override
  String get email => 'E-Mail';

  @override
  String get emailInvalid => 'Bitte gib eine gültige E-Mail-Adresse ein.';

  @override
  String get password => 'Passwort';

  @override
  String get forgotPassword => 'Passwort vergessen?';

  @override
  String get logIn => 'Anmelden';

  @override
  String get logInWithPasskey => 'Mit einem Passkey anmelden';

  @override
  String get signInWithBrowser => 'Im Browser anmelden';

  @override
  String get signInWithBrowserPasskeyHint =>
      'Um auf dieser Instanz einen Passkey zu verwenden, melde dich über deinen Browser an.';

  @override
  String get browserSignInFailed =>
      'Anmeldung über den Browser fehlgeschlagen. Versuche es erneut.';

  @override
  String get signInFinishInBrowser =>
      'Schließe die Anmeldung in deinem Browser ab. Dieses Fenster schließt sich automatisch, sobald du fertig bist.';

  @override
  String get signInBrowserOpenFailed =>
      'Dein Browser konnte nicht geöffnet werden. Lege einen Standardbrowser fest und versuche es erneut.';

  @override
  String loginLegalAgreement(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Mit der Anmeldung akzeptierst du die <terms>Nutzungsbedingungen</terms> und die <privacy>Datenschutzerklärung</privacy>.',
      'terms':
          'Mit der Anmeldung akzeptierst du die <terms>Nutzungsbedingungen</terms>.',
      'other':
          'Mit der Anmeldung akzeptierst du die <privacy>Datenschutzerklärung</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String continueWithSso(String provider) {
    return 'Mit $provider fortfahren';
  }

  @override
  String get organizationSsoProvider =>
      'Melde dich mit dem SSO-Anbieter deiner Organisation an.';

  @override
  String get failedToStartSso => 'SSO konnte nicht gestartet werden';

  @override
  String get ssoCancelled => 'SSO-Anmeldung wurde abgebrochen';

  @override
  String preferSso(String provider) {
    return 'Bevorzugst du SSO? Mit $provider fortfahren.';
  }

  @override
  String get needAccountPrompt => 'Du brauchst einen Account? ';

  @override
  String get register => 'Registrieren';

  @override
  String loginHeading(String productName) {
    return 'Bei $productName anmelden';
  }

  @override
  String loginNewAccountPrompt(String productName) {
    return 'Neu bei $productName? ';
  }

  @override
  String get loginCreateAccountLink => 'Konto erstellen';

  @override
  String get orDivider => 'ODER';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get ipAuthCheckEmail => 'Prüfe deine E-Mails';

  @override
  String ipAuthDescription(String email) {
    return 'Wir haben einen Link zur Autorisierung dieser Anmeldung per E-Mail gesendet. Bitte öffne deinen Posteingang für $email.';
  }

  @override
  String get ipAuthConnectionLost => 'Verbindung unterbrochen';

  @override
  String get ipAuthConnectionLostDescription =>
      'Die Verbindung ist während des Wartens auf die Autorisierung verloren gegangen. Bitte versuche es erneut.';

  @override
  String get ipAuthLinkExpired => 'Anmelde-Link abgelaufen';

  @override
  String get ipAuthLinkExpiredDescription =>
      'Dieser Autorisierungslink ist abgelaufen. Bitte melde dich erneut an.';

  @override
  String get ipAuthResendEmail => 'E-Mail erneut senden';

  @override
  String get ipAuthResent => 'Erneut gesendet';

  @override
  String ipAuthResendCountdown(int seconds) {
    return '${seconds}s';
  }

  @override
  String get back => 'Zurück';

  @override
  String get next => 'Weiter';

  @override
  String get create => 'Erstellen';

  @override
  String get mfaTitle => 'Zwei-Faktor-Authentifizierung';

  @override
  String get mfaChooseMethod => 'Wähle eine Verifizierungsmethode';

  @override
  String get mfaMethodTotp => 'Authenticator-App';

  @override
  String get mfaMethodWebauthn => 'Sicherheitsschlüssel / Passkey';

  @override
  String get mfaTotpDescription =>
      'Gib den 6-stelligen Code aus deiner Authenticator-App oder einen deiner Backup-Codes ein.';

  @override
  String get mfaCodeLabel => 'Code';

  @override
  String get mfaTryAnotherMethod => 'Andere Methode versuchen';

  @override
  String get mfaPasskeyUnavailable =>
      'Passkeys dieser Instanz funktionieren in dieser App nicht, und dein Account hat keine andere Verifizierungsmethode. Melde dich stattdessen im Web an.';

  @override
  String get mfaPasskeyUnavailableOnLinux =>
      'Diese App unterstützt unter Linux keine Passkeys und für dein Konto ist keine andere Bestätigungsmethode eingerichtet. Füge auf einem anderen Gerät eine Authenticator-App hinzu und melde dich hier mit deren Code an.';

  @override
  String get mfaUseSecurityKey =>
      'Stattdessen Sicherheitsschlüssel/Passkey verwenden';

  @override
  String get mfaUseBackupCode => 'Backup-Code verwenden';

  @override
  String get mfaUseAuthenticatorCode =>
      'Code aus der Authenticator-App verwenden';

  @override
  String get accountSelectorTitle => 'Account auswählen';

  @override
  String get accountSelectorDescription =>
      'Wähle einen Account aus, um fortzufahren, oder füge einen anderen hinzu.';

  @override
  String get accountAdd => 'Einen Account hinzufügen';

  @override
  String get accountRemoveDescription =>
      'Dadurch wird die gespeicherte Sitzung für diesen Account entfernt.';

  @override
  String accountSignOutTitle(String identifier) {
    return 'Von $identifier abmelden?';
  }

  @override
  String get accountExpired => 'Abgelaufen';

  @override
  String accountSessionExpiredNotice(String name) {
    return 'Deine Sitzung für $name ist abgelaufen. Melde dich erneut an.';
  }

  @override
  String get accountManageTitle => 'Accounts verwalten';

  @override
  String get accountSwitchFailed =>
      'Accountwechsel fehlgeschlagen. Bitte versuche es erneut.';

  @override
  String get profileTabMenuSwitchAccounts => 'Accounts wechseln';

  @override
  String get profileTabMenuFriends => 'Freunde';

  @override
  String get statusChangeSheetTitle => 'Status festlegen';

  @override
  String get statusOnlineStatusSection => 'Online-Status';

  @override
  String get statusOnline => 'Online';

  @override
  String get statusIdle => 'Inaktiv';

  @override
  String get statusDnd => 'Bitte nicht stören';

  @override
  String get statusInvisible => 'Unsichtbar';

  @override
  String get statusOffline => 'Offline';

  @override
  String get statusUntilIChangeIt => 'Bis ich es ändere';

  @override
  String get statusDontClear => 'Nicht löschen';

  @override
  String get statusFor10Seconds => 'Für 10 Sekunden';

  @override
  String get statusClearAfter10Seconds => '10 Sekunden';

  @override
  String get statusClearAfter15Minutes => '15 Minuten';

  @override
  String get statusClearAfter30Minutes => '30 Minuten';

  @override
  String get statusClearAfter1Hour => '1 Stunde';

  @override
  String get statusClearAfter3Hours => '3 Stunden';

  @override
  String get statusClearAfter4Hours => '4 Stunden';

  @override
  String get statusClearAfter8Hours => '8 Stunden';

  @override
  String get statusClearAfter24Hours => '24 Stunden';

  @override
  String get statusClearAfter3Days => '3 Tage';

  @override
  String get statusDndDescription =>
      'Du erhältst keine Benachrichtigungen auf dem Desktop';

  @override
  String get statusInvisibleDescription => 'Du wirst als offline angezeigt';

  @override
  String get customStatusSetTitle => 'Eigenen Status festlegen';

  @override
  String get customStatusCurrentHint => 'Eigener Status';

  @override
  String get customStatusClear => 'Eigenen Status löschen';

  @override
  String get customStatusPlaceholder => 'Was gibt\'s Neues?';

  @override
  String get customStatusChooseEmoji => 'Emoji auswählen';

  @override
  String get customStatusClearAfter => 'Löschen nach';

  @override
  String get customStatusSave => 'Speichern';

  @override
  String get accountActive => 'Aktiver Account';

  @override
  String get signOut => 'Abmelden';

  @override
  String get suspendedTemporaryTitle => 'Account gesperrt';

  @override
  String get suspendedBannedTitle => 'Account dauerhaft gesperrt';

  @override
  String get suspendedClosedTitle => 'Account geschlossen';

  @override
  String get suspendedWhatHappened => 'Was passiert ist';

  @override
  String get suspendedWhy => 'Warum';

  @override
  String get suspendedHowWeDecided => 'So haben wir entschieden';

  @override
  String get suspendedHowToAppeal => 'So legst du Einspruch ein';

  @override
  String suspendedNoteFromTeam(String statement) {
    return 'Hinweis von unserem Team: $statement';
  }

  @override
  String suspendedDecisionId(String decisionId) {
    return 'Entscheidungs-ID: $decisionId';
  }

  @override
  String suspendedRule(String title) {
    return 'Regel: $title';
  }

  @override
  String suspendedAppealNoDeadline(String email) {
    return 'Wenn du denkst, dass wir uns geirrt haben, schreib eine E-Mail an $email und gib deinen Benutzernamen an.';
  }

  @override
  String suspendedAppealNoEmail(String email, String deadline) {
    return 'Wenn du denkst, dass wir uns geirrt haben, schreib bis zum $deadline eine E-Mail an $email. Gib die Entscheidungs-ID und deinen Benutzernamen an. Einsprüche sind kostenlos, und jeder wird von einer Person geprüft.';
  }

  @override
  String suspendedAppealWithEmail(String email, String deadline) {
    return 'Wenn du denkst, dass wir uns geirrt haben, schreib bis zum $deadline eine E-Mail an $email. Schreib nach Möglichkeit von der E-Mail-Adresse deines Accounts und gib die Entscheidungs-ID an. Einsprüche sind kostenlos, und jeder wird von einer Person geprüft.';
  }

  @override
  String suspendedDeletionRequest(String email) {
    return 'Wenn du möchtest, dass wir deinen Account und deine Daten löschen, schreib von der Adresse deines Accounts eine E-Mail an $email.';
  }

  @override
  String suspendedDeletionRequestNoEmail(String email) {
    return 'Wenn du möchtest, dass wir deinen Account und deine Daten löschen, schreib eine E-Mail an $email und gib deinen Benutzernamen an.';
  }

  @override
  String get suspendedBackToLogin => 'Zurück zum Login';

  @override
  String get forgotPasswordTitle => 'Passwort vergessen?';

  @override
  String get forgotPasswordDescription =>
      'Gib deine E-Mail-Adresse ein, und wir senden dir einen Link zum Zurücksetzen deines Passworts.';

  @override
  String get forgotPasswordSubmit => 'Zurücksetzungslink senden';

  @override
  String get forgotPasswordSentTitle => 'Prüfe deine E-Mails';

  @override
  String get forgotPasswordSentDescription =>
      'Wir haben Anweisungen zum Zurücksetzen des Passworts an deine E-Mail-Adresse gesendet. Bitte überprüfe deinen Posteingang und folge dem Link, um dein Passwort zurückzusetzen.';

  @override
  String get forgotPasswordBackToLogin => 'Zurück zum Login';

  @override
  String get resetPasswordTitle => 'Neues Passwort festlegen';

  @override
  String get resetPasswordDescription =>
      'Gib unten dein neues Passwort ein, um den Zurücksetzungsvorgang abzuschließen.';

  @override
  String get resetPasswordNewPassword => 'Neues Passwort';

  @override
  String get resetPasswordConfirm => 'Neues Passwort bestätigen';

  @override
  String get resetPasswordSubmit => 'Passwort zurücksetzen';

  @override
  String get resetPasswordMismatch => 'Passwörter stimmen nicht überein.';

  @override
  String get recoverAccountTitle => 'Konto wiederherstellen';

  @override
  String get recoverAccountDescription =>
      'Gib deinen Benutzernamen und den Wiederherstellungsschlüssel aus deinem Wiederherstellungskit ein und wähle dann ein neues Passwort.';

  @override
  String get recoverAccountNoKit =>
      'Kein Wiederherstellungsschlüssel? Frage einen Administrator dieser Instanz nach einem Link zum Zurücksetzen des Passworts.';

  @override
  String get recoveryKitTitle => 'Dein Wiederherstellungskit';

  @override
  String get recoveryKitCreatedDescription =>
      'Wenn du dein Passwort vergisst, ist dieses Kit der einzige Weg zurück in dein Konto. Bewahre es sicher auf, zum Beispiel in einem Passwort-Manager oder als ausgedruckte Kopie.';

  @override
  String get recoveryKitReplacedDescription =>
      'Dein altes Wiederherstellungsset funktioniert nicht mehr. Bewahre dieses neue sicher auf.';

  @override
  String get recoveryKitRecoveredDescription =>
      'Dein Passwort wurde zurückgesetzt. Dein altes Recovery Kit ist nicht mehr gültig. Bewahre dieses neue sicher auf.';

  @override
  String get recoveryKitWarning =>
      'Jeder mit diesem Schlüssel kann dein Passwort zurücksetzen. Teile ihn niemals.';

  @override
  String get recoveryKitKeyLabel => 'Wiederherstellungsschlüssel';

  @override
  String recoveryKitDocumentTitle(String productName) {
    return '$productName Wiederherstellungsschlüssel';
  }

  @override
  String get recoveryKitDocumentIntro =>
      'Bewahre diese Seite gut auf. Wenn du dein Passwort vergisst, kannst du sie verwenden, um wieder auf dein Konto zuzugreifen. Jeder, der diesen Wiederherstellungsschlüssel hat, kann dein Passwort zurücksetzen. Teile ihn also niemals.';

  @override
  String get recoveryKitInstanceLabel => 'Instanz';

  @override
  String get recoveryKitCreatedAtLabel => 'Erstellt';

  @override
  String get recoveryKitQrCaption =>
      'Scanne, um die Wiederherstellungsseite mit deinen ausgefüllten Daten zu öffnen.';

  @override
  String get recoveryKitStepsTitle => 'So stellen Sie Ihr Konto wieder her';

  @override
  String recoveryKitStepOpen(String recoverUrl) {
    return 'Gehe zu $recoverUrl oder scanne den QR-Code.';
  }

  @override
  String get recoveryKitStepEnter =>
      'Gib deinen Benutzernamen und diesen Wiederherstellungsschlüssel ein.';

  @override
  String get recoveryKitStepPassword =>
      'Wähle ein neues Passwort. Du erhältst ein neues Recovery Kit und dieses hier wird ungültig.';

  @override
  String get recoveryKitBackupCodesTitle => 'Zwei-Faktor-Backup-Codes';

  @override
  String get recoveryKitBackupCodesNote =>
      'Jeder Code funktioniert einmal anstelle deiner Authentifizierungs-App.';

  @override
  String get recoveryKitBackupCodesFailed =>
      'Deine Backup-Codes konnten nicht geladen werden.';

  @override
  String get recoveryKitIncludeBackupCodes =>
      'Meine Backup-Codes für die Zwei-Faktor-Authentifizierung in das gespeicherte Bild aufnehmen';

  @override
  String get recoveryKitCopy => 'Kopieren';

  @override
  String get recoveryKitCopied => 'Wiederherstellungsschlüssel kopiert';

  @override
  String get recoveryKitSaveImage => 'Bild speichern';

  @override
  String get recoveryKitSaved => 'Wiederherstellungskit gespeichert';

  @override
  String get recoveryKitSavedToPhotos =>
      'Wiederherstellungskit in Fotos gespeichert';

  @override
  String get recoveryKitSaveFailed =>
      'Das Wiederherstellungskit konnte nicht gespeichert werden. Versuche es erneut oder kopiere stattdessen den Schlüssel.';

  @override
  String get recoveryKitAcknowledge =>
      'Ich habe mein Wiederherstellungspaket irgendwo sicher abgelegt';

  @override
  String get recoveryKitCreateFailed =>
      'Wiederherstellungsschlüssel konnte nicht erstellt werden. Du kannst ihn später in deinen Kontoeinstellungen erstellen.';

  @override
  String get recoveryKitSectionTitle => 'Wiederherstellungskit';

  @override
  String get recoveryKitSectionDescription =>
      'Damit kannst du dein Passwort zurücksetzen, falls du es vergisst.';

  @override
  String get recoveryKitNone => 'Du hast noch kein Wiederherstellungspaket';

  @override
  String recoveryKitCreatedRelative(String time) {
    return 'Erstellt $time';
  }

  @override
  String get recoveryKitCreate => 'Wiederherstellungspaket erstellen';

  @override
  String get recoveryKitCreateNew => 'Neues Kit erstellen';

  @override
  String get recoveryKitReplaceTitle =>
      'Neues Wiederherstellungspaket erstellen?';

  @override
  String get recoveryKitReplaceDescription =>
      'Dein aktuelles Kit funktioniert nicht mehr, sobald das neue erstellt wurde.';

  @override
  String get recoveryKitReminderTitle =>
      'Wiederherstellungsschlüssel speichern';

  @override
  String get recoveryKitReminderBody =>
      'Dein Konto hat keine E-Mail-Adresse. Wenn du dein Passwort vergisst, ist ein Wiederherstellungskit der einzige Weg zurück. Das dauert nur eine Minute.';

  @override
  String get registerUsernameSignInHint =>
      'Du meldest dich mit diesem Benutzernamen an. Wähle einen, den du dir merken kannst.';

  @override
  String get registerUsernameTaken =>
      'Dieser Benutzername ist bereits vergeben';

  @override
  String get registerUsernameAvailable => 'Dieser Benutzername ist verfügbar';

  @override
  String get claimAccountUsernameDescription =>
      'Beanspruche dein Konto, indem du einen Benutzernamen und ein Passwort wählst. Du meldest dich damit an, wähle also welche, die du dir merken kannst.';

  @override
  String get unclaimedAccountDescriptionUsername =>
      'Dein Konto ist noch nicht beansprucht. Ohne Benutzername und Passwort kannst du dich nicht von anderen Geräten aus anmelden und könntest den Zugriff auf dein Konto verlieren. Beanspruche dein Konto jetzt, um es zu sichern.';

  @override
  String get registerTitle => 'Account erstellen';

  @override
  String get registerDisplayName => 'Anzeigename (optional)';

  @override
  String get registerDisplayNameHint => 'Wie sollen dich andere nennen?';

  @override
  String get registerUsername => 'Benutzername (optional)';

  @override
  String get registerUsernameHint =>
      'Für einen zufälligen Benutzernamen leer lassen';

  @override
  String get registerUsernameTagHint =>
      'Eine 4-stellige Kennung wird automatisch hinzugefügt, um die Einzigartigkeit zu gewährleisten';

  @override
  String get registerDateOfBirth => 'Geburtsdatum';

  @override
  String get registerDateOfBirthDone => 'Fertig';

  @override
  String get registerDateOfBirthNotSet => 'Nicht festgelegt';

  @override
  String get registerMonth => 'Monat';

  @override
  String get registerDay => 'Tag';

  @override
  String get registerYear => 'Jahr';

  @override
  String registerConsentLinks(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Ich stimme den <terms>Nutzungsbedingungen</terms> und der <privacy>Datenschutzerklärung</privacy> zu',
      'terms': 'Ich stimme den <terms>Nutzungsbedingungen</terms> zu',
      'other': 'Ich stimme der <privacy>Datenschutzerklärung</privacy> zu',
    });
    return '$_temp0';
  }

  @override
  String get registerConsentBuiltInRules =>
      'Ich stimme zu, dass diese Instanz keine anstößigen Inhalte und keine missbräuchlichen Nutzer duldet und dass ihre Administratoren Inhalte und Accounts entfernen können, die gegen diese Regeln verstoßen.';

  @override
  String get registerConfirmPassword => 'Passwort bestätigen';

  @override
  String get registerSubmit => 'Account erstellen';

  @override
  String get registerHaveAccount => 'Du hast bereits einen Account? ';

  @override
  String get registerPendingApproval =>
      'Deine Accountanfrage wartet auf Genehmigung. Du kannst dich anmelden, nachdem ein Admin sie genehmigt hat.';

  @override
  String get registerClosed =>
      'Die Registrierung ist derzeit geschlossen. Verwende einen Registrierungslink von einem Admin, um einen Account zu erstellen.';

  @override
  String get passkeyNoCredentials =>
      'Keine Passkeys für diese App gefunden. Melde dich stattdessen mit E-Mail und Passwort an.';

  @override
  String get passkeyNoCredentialsForAccount =>
      'Auf diesem Gerät gibt es keinen Passkey für diesen Account. Verwende das Gerät oder den Passwortmanager, in dem du ihn gespeichert hast.';

  @override
  String get passkeyDeviceNotSupported =>
      'Passkeys werden auf diesem Gerät nicht unterstützt.';

  @override
  String get passkeyDomainNotAssociated =>
      'Passkeys sind für diese App nicht konfiguriert. Melde dich stattdessen mit E-Mail und Passwort an.';

  @override
  String get passkeyTimeout =>
      'Passkey-Authentifizierung Zeitüberschreitung. Bitte versuche es erneut.';

  @override
  String get passkeyFailed =>
      'Die Passkey-Authentifizierung ist fehlgeschlagen. Bitte versuche es erneut.';

  @override
  String get errorUnableToCreateAccount =>
      'Account konnte nicht erstellt werden. Bitte versuche es erneut.';

  @override
  String get errorUnableToSignIn =>
      'Anmeldung derzeit nicht möglich. Bitte versuche es erneut.';

  @override
  String get errorServiceUnavailable =>
      'Diese Instanz ist vorübergehend nicht verfügbar. Versuche es gleich noch einmal.';

  @override
  String get errorInvalidEmailOrPassword =>
      'Ungültige E-Mail-Adresse oder Passwort.';

  @override
  String get errorInvalidUsernameOrPassword =>
      'Ungültiger Benutzername oder ungültiges Passwort.';

  @override
  String get errorUnableToSendResetLink =>
      'Zurücksetzungslink konnte nicht gesendet werden. Bitte versuche es erneut.';

  @override
  String get errorUnableToResetPassword =>
      'Passwort konnte nicht zurückgesetzt werden. Bitte versuche es erneut.';

  @override
  String get embedInviteJoin => 'Community beitreten';

  @override
  String get embedInviteGoTo => 'Zur Community';

  @override
  String embedInviteOnline(String count) {
    return '$count online';
  }

  @override
  String embedInviteMembers(int count, String formattedCount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$formattedCount Mitglieder',
      one: '$formattedCount Mitglied',
    );
    return '$_temp0';
  }

  @override
  String get embedInviteUnknownTitle => 'Unbekannte Einladung';

  @override
  String get embedInviteUnknownSubtitle =>
      'Versuch, eine neue Einladung anzufordern.';

  @override
  String get embedInviteUnavailable => 'Einladung nicht verfügbar';

  @override
  String get embedInviteJoinGroup => 'Gruppe beitreten';

  @override
  String get embedInviteAlreadyJoined => 'Bereits beigetreten';

  @override
  String get embedInviteDisabled => 'Einladungen deaktiviert';

  @override
  String get embedInvitePaused =>
      'Einladungen für diese Community sind pausiert.';

  @override
  String embedInvitePausedRaid(String productName) {
    return '$productName hat einen potenziellen Raid erkannt. Neue Nutzer können deshalb derzeit nicht beitreten.';
  }

  @override
  String get inviteAcceptInvitesPausedTryAgain =>
      'Diese Community hat Einladungen pausiert. Du kannst es später erneut versuchen.';

  @override
  String inviteAcceptRaidInvitesPaused(String productName) {
    return '$productName hat einen potenziellen Raid in dieser Community erkannt. Einladungen sind pausiert, daher können neue Benutzer derzeit nicht beitreten.';
  }

  @override
  String get inviteAcceptTitle => 'Du wurdest eingeladen zu';

  @override
  String get inviteAcceptJoinButton => 'Community beitreten';

  @override
  String get inviteAcceptGoToButton => 'Zur Community';

  @override
  String get inviteAcceptInvitesPaused => 'Einladungen pausiert';

  @override
  String get inviteAcceptNotFoundTitle => 'Einladung ungültig';

  @override
  String get inviteAcceptNotFoundDescription =>
      'Diese Einladung ist möglicherweise abgelaufen oder ungültig.';

  @override
  String get invalidDeepLinkTitle => 'Link konnte nicht geöffnet werden';

  @override
  String get invalidDeepLinkDescription =>
      'Dieser Link ist möglicherweise fehlerhaft, nur im Web verfügbar oder du hast keinen Zugriff darauf. Überprüfe den Link und versuche es erneut.';

  @override
  String get invalidDeepLinkGoHomeButton => 'Zur Startseite';

  @override
  String get inviteAcceptJoinGroupButton => 'Gruppe beitreten';

  @override
  String inviteAcceptGroupDmDescription(String inviterName) {
    return 'Du wurdest von $inviterName eingeladen, einer Gruppen-DM beizutreten';
  }

  @override
  String get inviteAcceptSomeone => 'jemand';

  @override
  String get mentionUnknownChannel => 'unbekannter-kanal';

  @override
  String get channelAccessDeniedTitle => 'Kanalzugriff verweigert';

  @override
  String get channelAccessDeniedDescription =>
      'Du hast keinen Zugriff auf den Kanal, in dem diese Nachricht gesendet wurde.';

  @override
  String get messageJumpLinkNoAccess => 'Kein Zugriff';

  @override
  String get okay => 'Okay';

  @override
  String get embedThemeTitle => 'Geteiltes Design';

  @override
  String get embedThemeWebOnly =>
      'Du kannst Designs nur im Web oder auf dem Desktop importieren.';

  @override
  String embedGiftVisionaryLifetime(String productName) {
    return 'Visionary (lebenslang $productName)';
  }

  @override
  String embedGiftDurationDays(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage $productName',
      one: '1 Tag $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationWeeks(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Wochen $productName',
      one: '1 Woche $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationMonths(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Monate $productName',
      one: '1 Monat $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationYears(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Jahre $productName',
      one: '1 Jahr $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftFrom(String creatorTag) {
    return 'Von $creatorTag';
  }

  @override
  String get embedGiftClaimHelp => 'Hier klicken, um dein Geschenk einzulösen!';

  @override
  String get embedGiftAlreadyRedeemed => 'Bereits eingelöst';

  @override
  String get embedGiftClaimAccountHelp =>
      'Beanspruche deinen Account, um dieses Geschenk einzulösen.';

  @override
  String get embedGiftClaim => 'Geschenk einlösen';

  @override
  String get embedGiftClaimAccount => 'Zum Einlösen Account beanspruchen';

  @override
  String get embedGiftUnknownTitle => 'Unbekanntes Geschenk';

  @override
  String get embedGiftUnknownSubtitle =>
      'Dieser Geschenkcode ist ungültig oder wurde bereits eingelöst.';

  @override
  String giftAcceptClaimSubscription(String productName) {
    return 'Fordere dein Geschenk an, um dein $productName-Abonnement zu aktivieren!';
  }

  @override
  String get giftAcceptAlreadyClaimed =>
      'Dieses Geschenk wurde bereits eingelöst.';

  @override
  String get giftAcceptLifetimeNotInApp =>
      'Dieses Geschenk kann nicht in der iOS-App eingelöst werden. Du kannst es in der Desktop-App einlösen.';

  @override
  String get giftAcceptMaybeLater => 'Vielleicht später';

  @override
  String get giftRedeemedToast => 'Geschenk eingelöst!';

  @override
  String get giftRedeemInvalidTitle => 'Ungültiger Geschenkcode';

  @override
  String get giftRedeemInvalidMessage =>
      'Dieser Code ist ungültig oder wurde bereits verwendet.';

  @override
  String get giftRedeemAlreadyRedeemedTitle => 'Geschenk bereits eingelöst';

  @override
  String get giftRedeemAlreadyRedeemedMessage =>
      'Dieser Code wurde bereits eingelöst.';

  @override
  String get giftRedeemNotFoundTitle => 'Geschenk nicht gefunden';

  @override
  String get giftRedeemNotFoundMessage => 'Dieser Code existiert nicht.';

  @override
  String get giftRedeemFailedTitle => 'Geschenk konnte nicht eingelöst werden';

  @override
  String get giftRedeemFailedMessage =>
      'Dieses Geschenk konnte nicht eingelöst werden. Bitte versuche es noch einmal.';

  @override
  String get giftVisionaryCannotRedeemTitle =>
      'Dieses Geschenk kann nicht eingelöst werden';

  @override
  String get giftVisionaryCannotRedeemMessage =>
      'Visionary-Konten können keine Plutonium-Geschenke einlösen. Kopiere stattdessen den Link, um ihn mit einem Freund zu teilen.';

  @override
  String get giftCopyLink => 'Geschenklink kopieren';

  @override
  String get privacySettings => 'Datenschutzeinstellungen';

  @override
  String get privacyDirectMessages => 'Direktnachrichten';

  @override
  String get privacyDirectMessagesDescription =>
      'Direktnachrichten von anderen Mitgliedern in dieser Community zulassen';

  @override
  String get privacyBotDirectMessages => 'Direktnachrichten von Bots';

  @override
  String get privacyBotDirectMessagesDescription =>
      'Bots aus dieser Community erlauben, dir Direktnachrichten zu senden';

  @override
  String get privacyMutualDmsDisabled =>
      'Die Community-Administratoren haben den Empfang von Direktnachrichten nur von gemeinsamen Mitgliedern in dieser Community deaktiviert.';

  @override
  String get communityDebug => 'Community-Debug';

  @override
  String get copiedToClipboard => 'In die Zwischenablage kopiert';

  @override
  String get notificationSettings => 'Benachrichtigungseinstellungen';

  @override
  String notificationMuteGuild(String guildName) {
    return '$guildName stummschalten';
  }

  @override
  String get notificationMuteDescription =>
      'Das Stummschalten einer Community verhindert, dass ungelesene Indikatoren und Benachrichtigungen angezeigt werden, es sei denn, du wirst erwähnt.';

  @override
  String get notificationCommunitySettings =>
      'Benachrichtigungseinstellungen für die Community';

  @override
  String get notificationAllMessages => 'Alle Nachrichten';

  @override
  String get notificationOnlyMentions => 'Nur Erwähnungen';

  @override
  String get notificationNothing => 'Nichts';

  @override
  String get notificationSuppressEveryone => '@everyone und @here unterdrücken';

  @override
  String get notificationSuppressRoles => 'Alle Rollenerwähnungen unterdrücken';

  @override
  String get notificationMobilePush => 'Mobile Push-Benachrichtigungen';

  @override
  String get notificationOverrides =>
      'Abweichende Benachrichtigungseinstellungen';

  @override
  String get notificationSelectChannel => 'Kanal oder Kategorie auswählen';

  @override
  String get notificationOnlyAtMentions => 'Nur @Erwähnungen';

  @override
  String get notificationMuteChannel => 'Kanal stummschalten';

  @override
  String get notificationUnmuteChannel => 'Kanal-Stummschaltung aufheben';

  @override
  String get notificationUseCategoryDefault => 'Kategorie-Standard verwenden';

  @override
  String get notificationUseCommunityDefault =>
      'Standard der Community verwenden';

  @override
  String get notificationNoCategory => 'Keine Kategorie';

  @override
  String get dmMarkAsRead => 'Als gelesen markieren';

  @override
  String get dmMuteConversation => 'DM stummschalten';

  @override
  String get dmUnmuteConversation => 'DM-Stummschaltung aufheben';

  @override
  String get dmPinDm => 'DM anpinnen';

  @override
  String get dmUnpinDm => 'Anheftung der DM aufheben';

  @override
  String get dmAlwaysShowInSidebar => 'Immer in der Seitenleiste anzeigen';

  @override
  String get dmRemoveFromAlwaysShown => 'Aus „Immer anzeigen“ entfernen';

  @override
  String get dmCloseDm => 'DM schließen';

  @override
  String get dmCloseDmConfirmTitle => 'DM schließen';

  @override
  String dmCloseDmConfirmDescription(String username) {
    return 'Möchtest du deine Direktnachricht mit $username wirklich schließen? Du kannst sie jederzeit wieder öffnen.';
  }

  @override
  String get dmDeleteMyMessagesTitle =>
      'Eigene Nachrichten in dieser Unterhaltung löschen?';

  @override
  String get dmDeleteMyMessagesDescription =>
      'Dadurch werden alle Nachrichten, die du jemals in dieser Unterhaltung gesendet hast, dauerhaft gelöscht. Dies kann nicht rückgängig gemacht werden.';

  @override
  String get dmCopyChannelId => 'Kanal-ID kopieren';

  @override
  String get dmChannelIdCopied => 'Kanal-ID kopiert';

  @override
  String get dmCopyUserId => 'Nutzer-ID kopieren';

  @override
  String get dmUserIdCopied => 'Nutzer-ID kopiert';

  @override
  String get dmViewProfile => 'Profil ansehen';

  @override
  String get dmVoiceCall => 'Sprachanruf starten';

  @override
  String get incomingVoiceCallTitle => 'Eingehender Sprachanruf';

  @override
  String get incomingVoiceCallSubtitle => 'Sprachanruf';

  @override
  String get incomingVoiceCallAccept => 'Annehmen';

  @override
  String get incomingVoiceCallDecline => 'Ablehnen';

  @override
  String get incomingVoiceCallLabel => 'Eingehender Anruf';

  @override
  String get incomingVoiceCallNotificationChannel => 'Eingehende Anrufe';

  @override
  String get missedVoiceCallNotificationChannel => 'Verpasste Anrufe';

  @override
  String get incomingVoiceCallIgnore => 'Ignorieren';

  @override
  String get directVoiceCallNotEligible =>
      'Dieser Anruf kann gerade nicht gestartet werden. Versuche es gleich noch einmal.';

  @override
  String get voiceJoinCallFailed =>
      'Verbindung zu diesem Anruf konnte nicht hergestellt werden. Überprüfe deine Verbindung und versuche es erneut.';

  @override
  String get voiceJoinIncomingCallFailed =>
      'Verbindung zu diesem Anruf konnte nicht hergestellt werden. Überprüfe deine Verbindung und versuche es erneut.';

  @override
  String get incomingVoiceRingingUpdateFailed =>
      'Dieser Anruf konnte auf dem Server nicht aktualisiert werden. Überprüfe deine Verbindung und versuche es erneut.';

  @override
  String get dmAddNote => 'Notiz hinzufügen';

  @override
  String get dmEditGroup => 'Gruppe bearbeiten';

  @override
  String get dmInviteToCommunity => 'Zur Community einladen';

  @override
  String get dmBlock => 'Blockieren';

  @override
  String get dmLeaveGroup => 'Gruppe verlassen';

  @override
  String dmInviteSentFor(String communityName) {
    return 'Einladung für $communityName gesendet';
  }

  @override
  String get dmInviteSendFailed =>
      'Einladung konnte nicht gesendet werden. Bitte versuche es erneut.';

  @override
  String dmGroupMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Mitglieder',
      one: '$count Mitglied',
    );
    return '$_temp0';
  }

  @override
  String get dmMuteFor15Min => 'Für 15 Minuten';

  @override
  String get dmMuteFor30Min => 'Für 30 Minuten';

  @override
  String get dmMuteFor1Hour => 'Für 1 Stunde';

  @override
  String get dmMuteFor3Hours => 'Für 3 Stunden';

  @override
  String get dmMuteFor4Hours => 'Für 4 Stunden';

  @override
  String get dmMuteFor8Hours => 'Für 8 Stunden';

  @override
  String get dmMuteFor24Hours => 'Für 24 Stunden';

  @override
  String get dmMuteFor3Days => 'Für 3 Tage';

  @override
  String get dmMuteForever => 'Bis ich es wieder einschalte';

  @override
  String get dmPinGroupDm => 'Gruppen-DM anpinnen';

  @override
  String get dmUnpinGroupDm => 'Anheftung der Gruppen-DM aufheben';

  @override
  String get dmUnnamedGroup => 'Unbenannte Gruppe';

  @override
  String dmOwnersGroup(String resolvedName) {
    return 'Gruppe von $resolvedName';
  }

  @override
  String get dmFavoriteDm => 'DM favorisieren';

  @override
  String get dmUnfavoriteDm => 'DM aus Favoriten entfernen';

  @override
  String get dmFavoriteGroupDm => 'Gruppen-DM favorisieren';

  @override
  String get dmUnfavoriteGroupDm => 'Gruppen-DM aus Favoriten entfernen';

  @override
  String get dmChangeFriendNickname => 'Spitznamen des Freundes ändern';

  @override
  String get dmRemoveFriend => 'Freund entfernen';

  @override
  String get dmAddFriend => 'Freund hinzufügen';

  @override
  String get dmAcceptFriendRequest => 'Freundschaftsanfrage annehmen';

  @override
  String get dmIgnoreFriendRequest => 'Freundschaftsanfrage ignorieren';

  @override
  String get dmFriendRequestSent => 'Freundschaftsanfrage gesendet';

  @override
  String get dmUnblock => 'Blockierung aufheben';

  @override
  String get dmDebugUser => 'Nutzer debuggen';

  @override
  String get dmDebugChannel => 'Kanal debuggen';

  @override
  String get dmDebugCategory => 'Kategorie debuggen';

  @override
  String get dmPinned => 'Angepinnte DM';

  @override
  String get dmUnpinned => 'Anheftung der DM aufgehoben';

  @override
  String get dmMuted => 'DM stummgeschaltet';

  @override
  String get dmUnmuted => 'DM-Stummschaltung aufgehoben';

  @override
  String get dmRemoveFriendConfirmTitle => 'Freund entfernen';

  @override
  String dmRemoveFriendConfirmDescription(String username) {
    return 'Möchtest du $username wirklich als Freund entfernen?';
  }

  @override
  String get dmBlockConfirmTitle => 'Nutzer blockieren';

  @override
  String dmBlockConfirmDescription(String username) {
    return 'Möchtest du $username wirklich blockieren? Er/Sie kann dir dann keine Nachrichten mehr senden oder Freundschaftsanfragen stellen.';
  }

  @override
  String get dmFriendRequestSentToast => 'Freundschaftsanfrage gesendet';

  @override
  String get dmAddFriends => 'Freunde hinzufügen';

  @override
  String get addFriendSheetTitle => 'Freund hinzufügen';

  @override
  String get addFriendUsernameLabel => 'Nutzername des Freundes';

  @override
  String get addFriendSendRequest => 'Anfrage senden';

  @override
  String get addFriendNoUserFound =>
      'Kein Nutzer mit diesem Nutzernamen gefunden.';

  @override
  String get addFriendInvalidUsername =>
      'Gib einen gültigen Benutzernamen ein (Benutzername#0000).';

  @override
  String get addFriendOutgoingSuccess => 'Freundschaftsanfrage gesendet';

  @override
  String get addFriendClaimTitle => 'Deinen Account beanspruchen';

  @override
  String get addFriendClaimDescription =>
      'Beanspruche deinen Account, um Freundschaftsanfragen zu senden.';

  @override
  String get addFriendVerifyTitle => 'E-Mail-Adresse bestätigen';

  @override
  String get addFriendVerifyDescription =>
      'Du musst deine E-Mail-Adresse bestätigen, bevor du Freundschaftsanfragen senden kannst.';

  @override
  String get addFriendVerifyEmail => 'E-Mail bestätigen';

  @override
  String addFriendIncomingRequests(int count) {
    return 'Eingehende Freundschaftsanfragen ($count)';
  }

  @override
  String addFriendOutgoingRequests(int count) {
    return 'Ausgehende Freundschaftsanfragen ($count)';
  }

  @override
  String get addFriendIncomingStatus => 'Eingehende Freundschaftsanfrage';

  @override
  String get addFriendOutgoingStatus => 'Freundschaftsanfrage gesendet';

  @override
  String get addFriendViewProfile => 'Profil ansehen';

  @override
  String get addFriendAccept => 'Annehmen';

  @override
  String get addFriendIgnore => 'Ignorieren';

  @override
  String get addFriendAcceptTitle => 'Freundschaftsanfrage annehmen';

  @override
  String get addFriendIgnoreTitle => 'Freundschaftsanfrage ignorieren';

  @override
  String addFriendAcceptConfirmDescription(String userName) {
    return 'Freundschaftsanfrage von $userName annehmen?';
  }

  @override
  String addFriendIgnoreConfirmDescription(String displayName) {
    return 'Freundschaftsanfrage von $displayName ignorieren?';
  }

  @override
  String get addFriendCancelRequest => 'Anfrage zurückziehen';

  @override
  String get addFriendCancelRequestFailed =>
      'Freundschaftsanfrage konnte nicht zurückgezogen werden. Bitte versuche es erneut.';

  @override
  String get addFriendNotAcceptingRequests =>
      'Diese Person nimmt derzeit keine Freundschaftsanfragen an.';

  @override
  String get addFriendUnblockFirst =>
      'Blockierung zuerst aufheben, um eine Freundschaftsanfrage zu senden.';

  @override
  String get addFriendCannotSendToSelf =>
      'Du kannst dir selbst keine Freundschaftsanfrage senden.';

  @override
  String get addFriendAlreadyFriends => 'Ihr seid bereits befreundet.';

  @override
  String get addFriendClaimToSend =>
      'Schließe die Registrierung ab, um Freundschaftsanfragen zu senden.';

  @override
  String get addFriendVerifyToSend =>
      'Bestätige deine E-Mail-Adresse, bevor du Freundschaftsanfragen sendest.';

  @override
  String get addFriendFriendsListFull =>
      'Deine Freundesliste oder die andere ist voll. Entferne jemanden und versuche es erneut.';

  @override
  String get addFriendSendFailedTitle =>
      'Freundschaftsanfrage konnte nicht gesendet werden';

  @override
  String get addFriendSendFailedMessage =>
      'Freundschaftsanfrage konnte nicht gesendet werden. Versuche es noch einmal.';

  @override
  String get userTagBot => 'BOT';

  @override
  String get userTagSystem => 'System';

  @override
  String get userTagOp => 'OP';

  @override
  String get emojiSearchPlaceholder => 'Finde dein Traum-Emoji';

  @override
  String get emojiSearchEmpty => 'Keine Emojis entsprechen deiner Suche';

  @override
  String get emojiAutocompleteDefaultLabel => 'Standard-Emoji';

  @override
  String get messageEmojiTooltipHint => 'Zum Erfahren weiterer Infos klicken';

  @override
  String emojiInfoDefaultDescription(String productName) {
    return 'Dies ist ein Standard-Emoji auf $productName.';
  }

  @override
  String get emojiInfoCustomGuildDescription =>
      'Dieses Emoji stammt aus dieser Community. Du kannst es überall verwenden.';

  @override
  String get emojiInfoCustomUnknownDescription =>
      'Dies ist ein benutzerdefiniertes Emoji aus einer Community.';

  @override
  String get emojiInfoCustomInviteRequiredDescription =>
      'Dies ist ein benutzerdefiniertes Emoji aus einer Community. Bitte den Autor um eine Einladung, um dieses Emoji zu verwenden.';

  @override
  String get emojiInfoFromHeader => 'Dieses Emoji stammt aus';

  @override
  String get emojiInfoDiscoverableCommunity => 'Unter „Entdecken“ aufgeführt';

  @override
  String get emojiInfoPrivateCommunity => 'Private Community';

  @override
  String get emojiInfoVerifiedCommunity => 'Verifizierte Community';

  @override
  String get emojiInfoAddToFavorites => 'Zu Favoriten hinzufügen';

  @override
  String get emojiInfoRemoveFromFavorites => 'Aus Favoriten entfernen';

  @override
  String get emojiFrequentlyUsed => 'Häufig verwendet';

  @override
  String get emojiTabGifs => 'GIFs';

  @override
  String get emojiTabMedia => 'Medien';

  @override
  String get emojiTabStickers => 'Sticker';

  @override
  String get emojiTabEmojis => 'Emojis';

  @override
  String get gifPickerSearch => 'GIFs suchen';

  @override
  String get gifPickerSearchKlipy => 'Klipy suchen';

  @override
  String get gifPickerSearchTenor => 'Tenor suchen';

  @override
  String get gifPickerFavorites => 'Favoriten';

  @override
  String get gifPickerFavoritesEmptyTitle => 'Noch keine Lieblings-GIFs';

  @override
  String get gifPickerFavoritesEmptyDescription =>
      'GIFs mit einem Stern versehen, um sie hier anzuzeigen.';

  @override
  String get gifPickerTrending => 'Angesagte GIFs';

  @override
  String get gifPickerNoResultsTitle => 'Keine Suchergebnisse';

  @override
  String get gifPickerNoResultsDescription => 'Anderen Suchbegriff versuchen';

  @override
  String get gifPickerLoadFailedTitle => 'GIFs konnten nicht geladen werden';

  @override
  String get gifPickerLoadFailedBody =>
      'Überprüfe deine Verbindung und versuche es erneut.';

  @override
  String get emojiCategoryPeople => 'Personen';

  @override
  String get emojiCategoryNature => 'Natur';

  @override
  String get emojiCategoryFood => 'Essen & Trinken';

  @override
  String get emojiCategoryActivity => 'Aktivitäten';

  @override
  String get emojiCategoryTravel => 'Reisen & Orte';

  @override
  String get emojiCategoryObjects => 'Objekte';

  @override
  String get emojiCategorySymbols => 'Symbole';

  @override
  String get emojiCategoryFlags => 'Flaggen';

  @override
  String emojiPlutoniumUpsellText(String emojiCount, String communityCount) {
    return 'Schalte $emojiCount aus $communityCount mit Plutonium frei.';
  }

  @override
  String get emojiPlutoniumUpsellDismiss => 'Nicht mehr anzeigen';

  @override
  String emojiPlutoniumUpsellCustomEmoji(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count benutzerdefinierte Emojis',
      one: '1 benutzerdefiniertes Emoji',
    );
    return '$_temp0';
  }

  @override
  String emojiPlutoniumUpsellCommunity(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Communitys',
      one: '1 Community',
    );
    return '$_temp0';
  }

  @override
  String get stickerPickerSearchHint => 'Finde den passenden Sticker';

  @override
  String get stickerPickerEmptyNoCommunitiesTitle => 'Keine Sticker verfügbar';

  @override
  String get stickerPickerEmptyNoCommunitiesBody =>
      'Tritt einer Community mit Stickern bei, um sie hier zu verwenden.';

  @override
  String get stickerPickerEmptyHereTitle => 'Keine Sticker verfügbar';

  @override
  String get stickerPickerEmptyHereBody =>
      'In dieser Unterhaltung sind keine Sticker verfügbar.';

  @override
  String get stickerPickerNoResultsTitle => 'Keine Sticker gefunden';

  @override
  String get stickerPickerNoResultsBody =>
      'Versuche es mit einem anderen Suchbegriff.';

  @override
  String stickerPlutoniumUpsellText(
    String stickerCount,
    String communityCount,
  ) {
    return 'Schalte mit Plutonium $stickerCount aus $communityCount frei.';
  }

  @override
  String stickerPlutoniumUpsellStickerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Sticker',
      one: '1 Sticker',
    );
    return '$_temp0';
  }

  @override
  String get externalLinkWarningTitle => 'Warnung vor externem Link';

  @override
  String externalLinkWarningLeaving(String productName) {
    return 'Du verlässt gleich $productName';
  }

  @override
  String get externalLinkWarningDescription =>
      'Externe Links können gefährlich sein. Bitte sei vorsichtig.';

  @override
  String get externalLinkWarningDestinationUrl => 'Ziel-URL:';

  @override
  String get externalLinksSectionTitle => 'Externe Links';

  @override
  String get externalLinksSectionDescription =>
      'Konfiguriere, wie externe Link-Warnungen behandelt werden.';

  @override
  String get externalLinkWarningTrustPrefix => 'Immer vertrauen ';

  @override
  String get externalLinkWarningTrustSuffix =>
      ' – diese Warnung beim nächsten Mal überspringen';

  @override
  String get externalLinkVisitSite => 'Website besuchen';

  @override
  String get externalLinkTrustAllLabel => 'Allen externen Links vertrauen';

  @override
  String get externalLinkStripTrackingLabel =>
      'Tracking-Parameter aus URLs entfernen';

  @override
  String get externalLinkStripTrackingDescription =>
      'Tracking-Parameter (wie utm_source, fbclid, gclid) werden automatisch aus Links in Nachrichten entfernt, die du sendest. Der Link wird bereinigt, bevor er andere erreicht.';

  @override
  String get externalLinkTrustAllConfirmTitle =>
      'Allen externen Links vertrauen?';

  @override
  String get externalLinkTrustAllConfirmDescription =>
      'Dadurch werden alle externen Links als vertrauenswürdig eingestuft und die Warnung für jede Domain übersprungen. Deine bestehenden vertrauenswürdigen Domains werden ersetzt. Dies ist weniger sicher.';

  @override
  String get externalLinkTrustAllConfirmAction => 'Allen vertrauen';

  @override
  String get externalLinkStopTrustingAllTitle =>
      'Allen Links nicht mehr vertrauen?';

  @override
  String get externalLinkStopTrustingAllDescription =>
      'Warnungen für externe Links werden wieder angezeigt. Vertrauenswürdige Domains müssen einzeln hinzugefügt werden.';

  @override
  String get externalLinkStopTrustingAllAction =>
      'Vertrauen für alle deaktivieren';

  @override
  String get externalLinkTrustedAllDescription =>
      'Allen externen Links wird vertraut. Warnungen werden nicht angezeigt.';

  @override
  String externalLinkTrustedDomainsDescription(int count) {
    return 'Du hast $count vertrauenswürdige Domain(s). Füge weitere hinzu, indem du das Kästchen anklickst, wenn du externe Links besuchst.';
  }

  @override
  String get externalLinkTrustAllDisabledDescription =>
      'Wenn aktiviert, werden keine Warnungen für externe Links angezeigt. Dies ist weniger sicher.';

  @override
  String get imageFileTooLarge =>
      'Bilddatei ist zu groß. Bitte wähle eine Datei, die kleiner als 10 MB ist.';

  @override
  String get animatedAvatarsRequirePlutonium =>
      'Animierte Avatare erfordern Plutonium';

  @override
  String get animatedBannersRequirePlutonium =>
      'Animierte Banner erfordern Plutonium';

  @override
  String get animatedAvifNotSupported => 'Animiertes AVIF nicht unterstützt';

  @override
  String get animatedAvifNotSupportedBody =>
      'Das Zuschneiden und Drehen von animierten AVIF-Dateien wird noch nicht unterstützt. Wenn du fortfährst, wird es in seiner ursprünglichen Form hochgeladen.';

  @override
  String get uploadAsIs => 'Wie vorhanden hochladen';

  @override
  String get croppingAnimatedNotSupported =>
      'Das Zuschneiden animierter Bilder wird noch nicht unterstützt. Die ursprüngliche Datei wird verwendet.';

  @override
  String get cropAvatar => 'Avatar zuschneiden';

  @override
  String get cropBanner => 'Banner zuschneiden';

  @override
  String get skip => 'Überspringen';

  @override
  String get crop => 'Zuschneiden';

  @override
  String get cropTouchHint =>
      'Zum Zoomen zusammenziehen, zum Verschieben ziehen';

  @override
  String get cropMouseHint =>
      'Ecken ziehen zum Ändern der Größe, innen ziehen zum Verschieben';

  @override
  String get changeYourFluxerTag => 'Benutzernamen ändern';

  @override
  String get fluxerTagDescriptionBase =>
      'Nutzernamen dürfen nur Buchstaben (a-z, A-Z), Zahlen (0-9) und Unterstriche enthalten. Bei Nutzernamen wird nicht zwischen Groß- und Kleinschreibung unterschieden.';

  @override
  String get fluxerTagDescriptionVisionary =>
      'Benutzernamen dürfen nur Buchstaben (a-z, A-Z), Zahlen (0-9) und Unterstriche enthalten. Benutzernamen sind nicht case-sensitiv. Du kannst jeden verfügbaren 4-stelligen Tag von #0000 bis #9999 auswählen.';

  @override
  String get fluxerTagDescriptionPremium =>
      'Benutzernamen dürfen nur Buchstaben (a-z, A-Z), Zahlen (0-9) und Unterstriche enthalten. Benutzernamen sind nicht case-sensitiv. Du kannst jeden verfügbaren 4-stelligen Tag von #0001 bis #9999 auswählen.';

  @override
  String validationLengthRange(int min, int max) {
    return 'Zwischen $min und $max Zeichen';
  }

  @override
  String get validationAllowedChars =>
      'Nur Buchstaben (a-z, A-Z), Zahlen (0-9) und Unterstriche (_)';

  @override
  String get fluxerTagAlreadyTaken => 'Benutzername bereits vergeben';

  @override
  String fluxerTagAlreadyTakenBody(String username, String discriminator) {
    return 'Der Benutzername $username#$discriminator ist bereits vergeben. Wenn du fortfährst, wird dein Diskriminator automatisch neu ausgewürfelt.';
  }

  @override
  String get customTagIsTemporary => 'Benutzerdefinierter Tag ist temporär';

  @override
  String customTagTemporaryBodyWithDate(String date) {
    return 'Dein benutzerdefinierter 4-stelliger Tag ist nur verfügbar, solange dein Plutonium-Abo aktiv ist. Wenn dein Abo am $date abläuft, wird dein Tag nach einer 3-tägigen Kulanzfrist auf eine zufällig zugewiesene Nummer zurückgesetzt.';
  }

  @override
  String get customTagTemporaryBody =>
      'Dein benutzerdefinierter 4-stelliger Tag ist nur verfügbar, solange dein Plutonium-Abo aktiv ist. Wenn dein Abo abläuft, wird dein Tag nach einer 3-tägigen Kulanzfrist auf eine zufällig zugewiesene Nummer zurückgesetzt.';

  @override
  String get iUnderstandContinue => 'Ich verstehe, weiter';

  @override
  String get premiumWarningPendingDiscriminator =>
      'Wenn du diesen Benutzername speicherst, wird dein benutzerdefinierter 4-stelliger Tag auf eine zufällige Nummer zurückgesetzt, wenn dein Plutonium-Abo endet. Wenn dein Abo nicht erneuert wird, hast du eine 3-tägige Kulanzfrist, bevor sich der Tag ändert.';

  @override
  String premiumWarningActiveDiscriminator(String discriminator) {
    return 'Dein benutzerdefinierter 4-stelliger Tag (#$discriminator) ist aktiv, solange dein Plutonium-Abo aktiv ist. Wenn dein Abo nach einer 3-tägigen Kulanzfrist endet oder nicht erneuert wird, wird dein Tag auf eine zufällige Nummer zurückgesetzt.';
  }

  @override
  String get premiumUpsellCustomizeTag =>
      'Passe deinen 4-stelligen Tag an oder behalte ihn, wenn du deinen Benutzernamen änderst';

  @override
  String get fluxerTagUpdated => 'Nutzername aktualisiert';

  @override
  String get fluxerTagUpdateFailed =>
      'Benutzername konnte nicht aktualisiert werden. Bitte versuche es erneut.';

  @override
  String get continueAction => 'Weiter';

  @override
  String get profileCustomizationTitle => 'Profil anpassen';

  @override
  String get profileCustomizationDescription =>
      'Bearbeite dein Profil und sieh dir eine Live-Vorschau an';

  @override
  String get usernameLabel => 'Benutzername';

  @override
  String get claimAccountToChangeFluxerTag =>
      'Beanspruche deinen Account, um deinen Benutzernamen zu ändern';

  @override
  String get changeFluxerTag => 'Benutzernamen ändern';

  @override
  String customizeTagWithPlutoniumTooltip(String discriminator) {
    return 'Passe deinen 4-stelligen Tag (#$discriminator) mit Plutonium nach Belieben an';
  }

  @override
  String get changeUsernameAndTagHint =>
      'Ändere deinen Benutzernamen und 4-stelligen Tag';

  @override
  String customTagSubscriptionWarning(String discriminator) {
    return 'Dein benutzerdefinierter Tag (#$discriminator) ist an dein Plutonium-Abo gebunden und wird zu einem zufälligen Tag, wenn es abläuft.';
  }

  @override
  String get displayNameLabel => 'Anzeigename';

  @override
  String get pronounsLabel => 'Pronomen';

  @override
  String get avatarLabel => 'Avatar';

  @override
  String get changeAvatar => 'Profilbild ändern';

  @override
  String get removeAvatar => 'Profilbild entfernen';

  @override
  String get avatarDescription =>
      'PNG, JPEG, WebP, GIF. Max. 10 MB. Empfohlen: 512×512px';

  @override
  String get bannerLabel => 'Banner';

  @override
  String get changeBanner => 'Banner ändern';

  @override
  String get removeBanner => 'Banner entfernen';

  @override
  String get bannerDescription =>
      'PNG, JPEG, WebP, GIF. Max. 10 MB. Mindestens: 960×540px (16:9)';

  @override
  String get accentColorLabel => 'Akzentfarbe';

  @override
  String get accentColorDescription =>
      'Passt die Rahmen- und Bannerfarbe deines Profils an';

  @override
  String get aboutMeLabel => 'Über mich';

  @override
  String get aboutMeHelperText =>
      'Du kannst Links, Emojis und Markdown verwenden.';

  @override
  String get aboutMePlaceholder =>
      'Doc, ich komme aus der Zukunft. Ich bin in einer Zeitmaschine hergekommen, die du erfunden hast. Und jetzt brauche ich deine Hilfe, um ins Jahr 1985 zurückzukehren.';

  @override
  String get emojiPickerTitle => 'Emoji';

  @override
  String get profileBadgesSettingsTitle => 'Abzeichen';

  @override
  String get profileBadgesSettingsDescription =>
      'Wähle, welche Abzeichen andere auf deinem Profil sehen.';

  @override
  String get profileBadgesSettingsEmpty => 'Du hast noch keine Abzeichen.';

  @override
  String get profileBadgesSettingsLoadFailed =>
      'Deine Abzeichen konnten nicht geladen werden.';

  @override
  String profileBadgesShowOnProfile(String badgeLabel) {
    return '$badgeLabel auf deinem Profil anzeigen';
  }

  @override
  String profileBadgesOverflowButton(int count) {
    return '+$count';
  }

  @override
  String get profileBadgesShowAllTooltip => 'Alle Abzeichen anzeigen';

  @override
  String profileBadgesShowAllSemantic(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count weitere Abzeichen, alle anzeigen',
      one: '+$count weiteres Abzeichen, alle anzeigen',
    );
    return '$_temp0';
  }

  @override
  String get profileBadgesVisionaryNumberNote =>
      'Wird nur angezeigt, wenn dein Visionary-Abzeichen sichtbar und nicht als Abo getarnt ist.';

  @override
  String get plutoniumBadgePrivacyTitle => 'Plutonium-Abzeichen-Datenschutz';

  @override
  String get plutoniumBadgePrivacyDescription =>
      'Lege fest, wie dein Plutonium-Abzeichen anderen angezeigt wird';

  @override
  String get hidePlutoniumBadgeLabel =>
      'Plutonium-Abzeichen komplett ausblenden';

  @override
  String get hidePlutoniumBadgeDescription =>
      'Blende dein Plutonium-Abzeichen vollständig für andere Benutzer aus';

  @override
  String get hidePlutoniumPurchaseDate => 'Plutonium-Kaufdatum ausblenden';

  @override
  String hidePlutoniumPurchaseDateWithDate(String date) {
    return 'Plutonium-Kaufdatum ausblenden ($date)';
  }

  @override
  String get hidePurchaseDateDescription =>
      'Entferne das Datum deines ersten Plutonium-Kaufs von deinem Abzeichen';

  @override
  String get maskVisionaryAsSubscription => 'Visionary als Abo tarnen';

  @override
  String get maskVisionaryDescription =>
      'Dein Visionary stattdessen als reguläres Abo anzeigen';

  @override
  String get hideVisionaryIdBadge => 'Visionary-ID-Abzeichen ausblenden';

  @override
  String hideVisionaryIdBadgeWithSequence(int sequence) {
    return 'Visionary-ID-Abzeichen ausblenden (#$sequence)';
  }

  @override
  String get hideVisionaryIdDescription =>
      'Dein Visionary-ID-Abzeichen entfernen';

  @override
  String get operatorPassName => 'Operator Pass';

  @override
  String operatorPassSince(String since) {
    return 'Operator Pass seit $since';
  }

  @override
  String get operatorPassShowBadgeOnProfile =>
      'Abzeichen auf meinem Profil anzeigen';

  @override
  String operatorPassHideDate(String operatorPassName) {
    return 'Ausblenden, seit wann du deinen $operatorPassName hast';
  }

  @override
  String get operatorPassHideCount =>
      'Ausblenden, wie viele Operator Passes du hast';

  @override
  String get avatarDescriptionNonPremium =>
      'JPEG, PNG, WebP. Max. 10 MB. Empfohlen: 512×512px. Animierte Avatare (GIF) erfordern Plutonium.';

  @override
  String get bannerPlutoniumUpsell =>
      'Passe dein Profil mit einem statischen oder animierten Bannerbild an, um es hervorzuheben.';

  @override
  String get getPlutonium => 'Plutonium erhalten';

  @override
  String get plutoniumNotAvailableTitle => 'Plutonium';

  @override
  String get plutoniumNotSoldHere =>
      'Plutonium kann in dieser Version der App nicht gekauft werden.';

  @override
  String get profilePreviewLabel => 'Vorschau';

  @override
  String get profilePreviewMessage => 'Nachricht';

  @override
  String profilePreviewMemberSince(String productName) {
    return '$productName-Mitglied seit';
  }

  @override
  String get unclaimedAccountTitle => 'Nicht beanspruchter Account';

  @override
  String get unclaimedAccountDescription =>
      'Dein Account wurde noch nicht beansprucht. Ohne E-Mail und Passwort könntest du den Zugriff verlieren. Beanspruche deinen Account jetzt, um ihn zu sichern.';

  @override
  String get claimAccount => 'Account beanspruchen';

  @override
  String get profileTypeLabel => 'Profiltyp';

  @override
  String get profileTypeGlobal => 'Globales Profil';

  @override
  String get profileTypeGuildDescription =>
      'Du bearbeitest dein Profil für diese Community. Dieses Profil ist nur in dieser Community sichtbar und überschreibt dein globales Profil.';

  @override
  String get communityNicknameLabel => 'Community-Spitzname';

  @override
  String get perGuildPremiumUpsellText =>
      'Das Anpassen deines Avatars, Banners, deiner Akzentfarbe und deines Profils für einzelne Communitys erfordert Plutonium. Community-Anzeigenamen und Pronomen sind für alle kostenlos.';

  @override
  String get avatarModeInherit => 'Globales Profil verwenden';

  @override
  String get avatarModeCustom => 'Eigenes Bild verwenden';

  @override
  String get avatarModeUnset => 'Nicht anzeigen';

  @override
  String get profileSavedToast => 'Profil aktualisiert';

  @override
  String get sudoTitle => 'Identität verifizieren';

  @override
  String get sudoDescription =>
      'Diese Aktion erfordert eine Verifizierung, um fortzufahren.';

  @override
  String get sudoAuthenticatorCode => 'Authentifizierungscode';

  @override
  String get sudoMethodPassword => 'Passwort';

  @override
  String get sudoMethodTotp => 'Authentifizierungs-App';

  @override
  String get sudoVerificationFailed =>
      'Verifizierung fehlgeschlagen. Bitte versuche es erneut.';

  @override
  String get sudoWrongPassword =>
      'Das Passwort ist falsch. Versuche es erneut.';

  @override
  String get sudoEmailCodeSend => 'Code per E-Mail senden';

  @override
  String get sudoEmailCodeSent =>
      'Wir haben einen 6-stelligen Code an deine E-Mail-Adresse gesendet.';

  @override
  String get sudoEmailCodeLabel => 'Code aus der E-Mail';

  @override
  String get sudoEmailCodeResend => 'Neuen Code senden';

  @override
  String get sudoSsoReauthHint =>
      'Melde dich erneut an, um zu bestätigen, dass du es bist.';

  @override
  String get sudoSsoReauthButtonGeneric => 'Erneut anmelden';

  @override
  String sudoSsoReauthButton(String provider) {
    return 'Mit $provider anmelden';
  }

  @override
  String get sudoSsoReauthWrongAccount =>
      'Du hast dich bei einem anderen Konto angemeldet. Melde dich mit dem Konto an, das du hier verwendest.';

  @override
  String get sudoPasskeyUnavailable =>
      'Passkeys dieser Instanz funktionieren in dieser App nicht. Verwende deine Authenticator-App oder einen Backup-Code oder bestätige im Web.';

  @override
  String get sudoPasskeyUnavailableOnLinux =>
      'Diese App kann unter Linux keine Passkeys verwenden. Bestätige diese Aktion stattdessen im Web oder auf einem anderen Gerät.';

  @override
  String get securityAccountTitle => 'Konto';

  @override
  String get securityAccountDescription =>
      'Verwalte deine E-Mail-Adresse, dein Passwort und deine Accounteinstellungen';

  @override
  String get securitySectionTitle => 'Sicherheit';

  @override
  String get securitySectionDescription =>
      'Schütze deinen Account mit Zwei-Faktor-Authentifizierung und Passkeys';

  @override
  String get securitySectionDescriptionNoPasskeys =>
      'Schütze deinen Account mit Zwei-Faktor-Authentifizierung';

  @override
  String get securityLoginEmailSectionTitle => 'E-Mail-Einstellungen';

  @override
  String securityLoginEmailSectionDescription(String productName) {
    return 'Verwalte die E-Mail-Adresse, mit der du dich bei $productName anmeldest';
  }

  @override
  String get securityLoginEmailAddressLabel => 'E-Mail-Adresse';

  @override
  String get securityLoginNoEmailSet => 'Keine E-Mail-Adresse festgelegt';

  @override
  String get securityLoginChangeEmail => 'E-Mail-Adresse ändern';

  @override
  String get securityLoginAddEmail => 'E-Mail-Adresse hinzufügen';

  @override
  String get securityLoginReveal => 'Anzeigen';

  @override
  String get securityLoginHide => 'Ausblenden';

  @override
  String get securityLoginPasswordSectionTitle => 'Passwort';

  @override
  String get securityLoginPasswordSectionDescription =>
      'Ändere dein Passwort, um deinen Account zu schützen';

  @override
  String get securityLoginCurrentPasswordLabel => 'Aktuelles Passwort';

  @override
  String securityLoginPasswordLastChanged(String date) {
    return 'Zuletzt geändert: $date';
  }

  @override
  String get securityLoginPasswordNeverChanged => 'Zuletzt geändert: Nie';

  @override
  String get securityLoginNoPasswordSet => 'Kein Passwort festgelegt';

  @override
  String get securityLoginChangePassword => 'Passwort ändern';

  @override
  String get securityLoginSetPassword => 'Passwort festlegen';

  @override
  String get passwordChangeTitle => 'Passwort ändern';

  @override
  String get passwordChangeIntroDescription =>
      'Wir senden dir einen Verifizierungscode an deine E-Mail-Adresse, um deine Identität zu bestätigen, bevor du dein Passwort änderst.';

  @override
  String get passwordChangeStart => 'Starten';

  @override
  String get passwordChangeVerifyTitle => 'E-Mail-Adresse bestätigen';

  @override
  String get passwordChangeVerifyDescription =>
      'Gib den Verifizierungscode ein, der an deine E-Mail-Adresse gesendet wurde.';

  @override
  String get passwordChangeVerificationCode => 'Bestätigungscode';

  @override
  String get passwordChangeVerify => 'Verifizieren';

  @override
  String get passwordChangeNewPasswordTitle => 'Neues Passwort festlegen';

  @override
  String get passwordChangeNewPasswordDescription =>
      'Gib unten dein neues Passwort ein.';

  @override
  String get passwordChangeNewPassword => 'Neues Passwort';

  @override
  String get passwordChangeConfirmPassword => 'Neues Passwort bestätigen';

  @override
  String get passwordChangeSubmit => 'Passwort ändern';

  @override
  String get passwordChangeSuccess => 'Passwort geändert';

  @override
  String get passwordChangePasswordsDoNotMatch =>
      'Passwörter stimmen nicht überein';

  @override
  String get passwordChangeInvalidCode => 'Ungültiger oder abgelaufener Code';

  @override
  String get emailChangeTitle => 'E-Mail-Adresse ändern';

  @override
  String get emailChangeIntroDescription =>
      'Wir senden dir Verifizierungscodes, um deine Identität zu bestätigen, bevor wir deine E-Mail-Adresse ändern.';

  @override
  String get emailChangeStart => 'Starten';

  @override
  String get emailChangeVerifyOriginalTitle => 'Aktuelle E-Mail verifizieren';

  @override
  String get emailChangeVerifyOriginalDescription =>
      'Gib den Verifizierungscode ein, der an deine aktuelle E-Mail-Adresse gesendet wurde.';

  @override
  String get emailChangeNewEmailTitle => 'Neue E-Mail-Adresse eingeben';

  @override
  String get emailChangeNewEmailDescription =>
      'Gib die neue E-Mail-Adresse ein, die du verwenden möchtest.';

  @override
  String get emailChangeNewEmailLabel => 'Neue E-Mail-Adresse';

  @override
  String get emailChangeNewEmailSubmit => 'Verifizierungscode senden';

  @override
  String get emailChangeVerifyNewTitle => 'Neue E-Mail verifizieren';

  @override
  String get emailChangeVerifyNewDescription =>
      'Gib den Verifizierungscode ein, der an deine neue E-Mail-Adresse gesendet wurde.';

  @override
  String get emailChangeSuccess => 'E-Mail-Adresse geändert';

  @override
  String get emailChangeInvalidCode => 'Ungültiger oder abgelaufener Code';

  @override
  String get resend => 'Erneut senden';

  @override
  String resendCountdown(int seconds) {
    return 'Erneut senden (${seconds}s)';
  }

  @override
  String get verificationCode => 'Bestätigungscode';

  @override
  String get verify => 'Verifizieren';

  @override
  String get enable => 'Aktivieren';

  @override
  String get disable => 'Deaktivieren';

  @override
  String get delete => 'Löschen';

  @override
  String get save => 'Speichern';

  @override
  String get securityTfaSectionTitle => 'Zwei-Faktor-Authentifizierung';

  @override
  String get securityTfaSectionDescription =>
      'Füge deinem Account eine zusätzliche Sicherheitsebene hinzu';

  @override
  String get securityTfaAuthenticatorApp => 'Authenticator-App';

  @override
  String get securityTfaAuthenticatorEnabled =>
      'Zwei-Faktor-Authentifizierung ist aktiviert';

  @override
  String get securityTfaAuthenticatorDisabled =>
      'Authenticator-App zur Generierung von Codes für die Zwei-Faktor-Authentifizierung verwenden';

  @override
  String get securityTfaBackupCodes => 'Backup-Codes';

  @override
  String get securityTfaBackupCodesDescription =>
      'Backup-Codes zur Accountwiederherstellung ansehen und verwalten';

  @override
  String get securityTfaViewCodes => 'Codes ansehen';

  @override
  String get securityPasskeysSectionTitle => 'Passkeys';

  @override
  String get securityPasskeysSectionDescription =>
      'Verwende Passkeys für die passwortlose Anmeldung und Zwei-Faktor-Authentifizierung';

  @override
  String get securityPasskeysRegistered => 'Registrierte Passkeys';

  @override
  String get securityPasskeysNone => 'Keine Passkeys registriert';

  @override
  String securityPasskeysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Passkeys',
      one: 'Passkey',
    );
    return '$count $_temp0 registriert (max. 10)';
  }

  @override
  String get securityPasskeysAdd => 'Passkey hinzufügen';

  @override
  String securityPasskeysAdded(String date) {
    return 'Hinzugefügt: $date';
  }

  @override
  String securityPasskeysLastUsed(String date) {
    return 'Zuletzt verwendet: $date';
  }

  @override
  String get securityPasskeysRename => 'Umbenennen';

  @override
  String get securityPasskeysDeleteTitle => 'Passkey löschen';

  @override
  String securityPasskeysDeleteDescription(String name) {
    return 'Möchtest du den Passkey „$name“ wirklich löschen?';
  }

  @override
  String get securityPasskeyNameTitle => 'Passkey benennen';

  @override
  String get securityPasskeyNameLabel => 'Passkey-Name';

  @override
  String get securityPasskeyNameHint =>
      'z. B. YubiKey, iPhone, Arbeitscomputer';

  @override
  String get securityClaimTitle => 'Sicherheitsfunktionen';

  @override
  String get securityClaimDescription =>
      'Beanspruche deinen Account, um Sicherheitsfunktionen wie die Zwei-Faktor-Authentifizierung und Passkeys zu nutzen.';

  @override
  String get securityVerifyEmailRequired =>
      'Du musst deine E-Mail-Adresse verifizieren, bevor du Zwei-Faktor-Authentifizierung oder Passkeys einrichten kannst.';

  @override
  String get totpEnableTitle => 'Authenticator-App einrichten';

  @override
  String get totpEnableDescription =>
      'Scanne den QR-Code mit deiner Authenticator-App, um Codes für die Zwei-Faktor-Authentifizierung zu generieren.';

  @override
  String get totpEnableCodeLabel => 'Code';

  @override
  String get totpEnableCodeHint =>
      'Gib den 6-stelligen Code aus deiner Authenticator-App ein';

  @override
  String get totpEnableSuccess =>
      'Zwei-Faktor-Authentifizierung wurde aktiviert';

  @override
  String get totpDisableTitle => 'Authenticator-App entfernen';

  @override
  String get totpDisableDescription =>
      'Gib den 6-stelligen Code aus deiner Authenticator-App ein, um die Zwei-Faktor-Authentifizierung zu deaktivieren.';

  @override
  String get totpDisableSuccess => 'Zwei-Faktor-Authentifizierung deaktiviert';

  @override
  String get backupCodesTitle => 'Backup-Codes';

  @override
  String get backupCodesWarning =>
      'Wenn du den Zugriff auf deine Authenticator-App verlierst und diese Codes nicht hast, wirst du dauerhaft von deinem Account ausgesperrt. Lade sie herunter oder kopiere sie jetzt und bewahre sie sicher auf.';

  @override
  String get backupCodesCopy => 'Kopieren';

  @override
  String get backupCodesCopied => 'Backup-Codes in die Zwischenablage kopiert';

  @override
  String get backupCodesAcknowledge =>
      'Ich habe meine Backup-Codes heruntergeladen oder kopiert und sicher aufbewahrt.';

  @override
  String get backupCodesDone => 'Fertig';

  @override
  String get dangerZoneSectionTitle => 'Gefahrenzone';

  @override
  String get dangerZoneSectionDescription =>
      'Dauerhafte und nicht rückgängig zu machende Aktionen';

  @override
  String get dangerZoneDisableTitle => 'Account deaktivieren';

  @override
  String get dangerZoneDisableDescription =>
      'Deinen Account vorübergehend deaktivieren. Du kannst ihn später durch erneutes Anmelden wieder aktivieren.';

  @override
  String get dangerZoneDeleteEntryDescription =>
      'Lösche deinen Account und deine personenbezogenen Daten. Du kannst auch deine Nachrichten löschen.';

  @override
  String get dangerZoneDeleteIntro =>
      'Dein Account, dein Profil und deine personenbezogenen Daten werden gelöscht. Nachrichten, die du nicht löschst, bleiben dort, wo du sie gesendet hast, ohne deinen Namen oder dein Profil.';

  @override
  String get dangerZoneDeleteMessagesLabel => 'Auch meine Nachrichten löschen';

  @override
  String get dangerZoneDeleteMessagesHint =>
      'Löscht zusammen mit deinem Account jede Nachricht, die du in DMs, Gruppen-DMs und Communitys gesendet hast.';

  @override
  String dangerZoneDeleteExportHint(String privacyDashboard) {
    return 'Wenn du eine Kopie deiner Daten behalten möchtest, fordere zuerst einen Export im $privacyDashboard an.';
  }

  @override
  String get dangerZoneDeleteLater => 'In 14 Tagen löschen';

  @override
  String get dangerZoneDeleteLaterHint =>
      'Du kannst die Löschung abbrechen, indem du dich innerhalb der 14 Tage anmeldest.';

  @override
  String get dangerZoneDeleteSchedule => 'Löschung planen';

  @override
  String get dangerZoneDeleteScheduleHint =>
      'Dein Account wird nach der Wartezeit dieser Instanz gelöscht. Wenn du dich vorher anmeldest, wird die Löschung abgebrochen.';

  @override
  String get dangerZoneDeleteNow => 'Jetzt löschen';

  @override
  String get dangerZoneDeleteNowConfirmTitle => 'Account jetzt löschen?';

  @override
  String get dangerZoneDeleteNowConfirmBody =>
      'Dein Account wird sofort gelöscht und kann nicht wiederhergestellt werden.';

  @override
  String get dangerZoneDeleteAppStoreBilling =>
      'Dein Plutonium-Abonnement wird über Apple abgerechnet. Das Löschen deines Accounts kündigt es nicht, kündige es daher zuerst im App Store.';

  @override
  String get dangerZoneDeleteGooglePlayBilling =>
      'Dein Plutonium-Abonnement wird über Google Play abgerechnet. Das Löschen deines Accounts kündigt es nicht, kündige es daher zuerst in Google Play.';

  @override
  String get dangerZoneDisableConfirmDescription =>
      'Das Deaktivieren deines Accounts wird dich aus allen Sitzungen abmelden. Du kannst deinen Account jederzeit wieder aktivieren, indem du dich erneut anmeldest.';

  @override
  String get dangerZoneDeleteTitle => 'Account löschen';

  @override
  String get dangerZoneDeleteCannotDeleteAccount =>
      'Account kann nicht gelöscht werden';

  @override
  String get dangerZoneDeleteOwnsCommunitiesList =>
      'Diese Communitys gehören dir. Lösche jede davon oder übertrage sie an ein anderes Mitglied, bevor du deinen Account löschst.';

  @override
  String get dangerZoneDeleteOwnedCommunitiesHelp =>
      'Tippe auf eine Community, um ihre Einstellungen zu öffnen. „Community löschen“ findest du ganz unten. Um sie abzugeben, öffne „Mitglieder“, tippe auf ein Mitglied, tippe auf die drei Punkte in seinem Profil und wähle „Eigentumsrechte übertragen“.';

  @override
  String get claimAccountTitle => 'Deinen Account beanspruchen';

  @override
  String get claimAccountDescription =>
      'Beanspruche deinen Account, indem du eine E-Mail-Adresse und ein Passwort hinzufügst. Wir senden dir einen Code, mit dem du deine E-Mail-Adresse vor dem Abschluss bestätigst.';

  @override
  String get claimAccountEmailLabel => 'E-Mail';

  @override
  String get claimAccountPasswordLabel => 'Passwort';

  @override
  String get claimAccountSendCode => 'Code senden';

  @override
  String get claimAccountVerifyDescription =>
      'Gib den Code ein, den wir dir per E-Mail geschickt haben, um sie zu verifizieren. Dein Passwort wird festgelegt, sobald der Code bestätigt wurde.';

  @override
  String get claimAccountSuccess => 'Account erfolgreich beansprucht';

  @override
  String get genericError => 'Ein Fehler ist aufgetreten';

  @override
  String get networkErrorMessage =>
      'Etwas ist schiefgelaufen. Bitte versuche es erneut.';

  @override
  String get invalidCode => 'Ungültiger Code';

  @override
  String relativeTimeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vor $count Jahren',
      one: 'vor 1 Jahr',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vor $count Monaten',
      one: 'vor 1 Monat',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vor $count Tagen',
      one: 'vor 1 Tag',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vor $count Stunden',
      one: 'vor 1 Stunde',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vor $count Minuten',
      one: 'vor 1 Minute',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vor $count Wochen',
      one: 'vor 1 Woche',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'in $count Minuten',
      one: 'in einer Minute',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'in $count Stunden',
      one: 'in einer Stunde',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'in $count Tagen',
      one: 'in 1 Tag',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'in $count Wochen',
      one: 'in 1 Woche',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'in $count Monaten',
      one: 'in einem Monat',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'in $count Jahren',
      one: 'in 1 Jahr',
    );
    return '$_temp0';
  }

  @override
  String get relativeTimeJustNow => 'gerade eben';

  @override
  String get authorizedAppsTitle => 'Autorisierte Apps';

  @override
  String authorizedAppsDescription(String productName) {
    return 'Diesen Anwendungen wurde der Zugriff auf deinen $productName-Account gewährt.';
  }

  @override
  String get authorizedAppsEmptyTitle => 'Keine autorisierten Apps';

  @override
  String get authorizedAppsEmptyDescription =>
      'Du hast noch keine Anwendungen autorisiert, auf deinen Account zuzugreifen.';

  @override
  String get authorizedAppsLoadError =>
      'Autorisierte Apps konnten nicht geladen werden';

  @override
  String authorizedAppsAuthorizedOn(String date) {
    return 'Autorisiert am $date';
  }

  @override
  String get authorizedAppsPermissionsGranted => 'Erteilte Berechtigungen';

  @override
  String get authorizedAppsRevoke => 'Widerrufen';

  @override
  String get authorizedAppsRevokeTitle => 'Anwendungszugriff entziehen';

  @override
  String authorizedAppsRevokeDescription(String appName) {
    return 'Möchtest du den Zugriff für $appName wirklich entziehen? Diese Anwendung hat dann keinen Zugriff mehr auf deinen Account.';
  }

  @override
  String get authorizedAppsScopeIdentify =>
      'Auf deine grundlegenden Profilinformationen (Benutzername, Avatar usw.) zugreifen';

  @override
  String get authorizedAppsScopeEmail => 'E-Mail-Adresse ansehen';

  @override
  String get authorizedAppsScopeGuilds =>
      'Sieh dir die Communitys an, in denen du Mitglied bist';

  @override
  String get authorizedAppsScopeConnections => 'Verbundene Accounts ansehen';

  @override
  String get authorizedAppsScopeBot =>
      'Einen Bot mit den angeforderten Berechtigungen zu einer Community hinzufügen';

  @override
  String get authorizedAppsScopeAdmin =>
      'Auf administrative Endpunkte zugreifen';

  @override
  String get applicationsTitle => 'Anwendungen';

  @override
  String get applicationsCreate => 'Anwendung erstellen';

  @override
  String get applicationsCreateSubmit => 'Erstellen';

  @override
  String get applicationsCreateClaimTooltip =>
      'Beanspruche deinen Account, um Anwendungen zu erstellen.';

  @override
  String applicationsDocsLink(String domain) {
    return 'Dokumentation lesen ($domain)';
  }

  @override
  String get applicationsLoadError =>
      'Anwendungen konnten nicht geladen werden';

  @override
  String get applicationsLoadErrorDescription =>
      'Überprüfe deine Verbindung und versuche es erneut.';

  @override
  String get applicationsEmptyTitle => 'Noch keine Anwendungen';

  @override
  String applicationsEmptyDescription(String apiName) {
    return 'Erstelle deine erste Anwendung, um mit der $apiName zu beginnen.';
  }

  @override
  String applicationsCreated(String date) {
    return 'Erstellt am $date';
  }

  @override
  String get applicationsName => 'Name der Anwendung';

  @override
  String get applicationsNameHint => 'Meine Anwendung';

  @override
  String get applicationsNameRequired => 'Anwendungsname ist erforderlich';

  @override
  String get applicationsBackToList => 'Zurück zur Liste';

  @override
  String get applicationsDetailLoadError =>
      'Diese Anwendung konnte nicht geladen werden';

  @override
  String get applicationsDetailLoadErrorDescription =>
      'Erneut versuchen oder zur Anwendungsliste zurückkehren.';

  @override
  String get applicationsId => 'Anwendungs-ID';

  @override
  String get applicationsCopyId => 'ID kopieren';

  @override
  String get applicationsSecretsTitle => 'Geheime Schlüssel und Token';

  @override
  String get applicationsSecretsDescription =>
      'Bitte sicher aufbewahren. Eine Neuerstellung unterbricht bestehende Integrationen.';

  @override
  String get applicationsClientSecret => 'Client-Geheimnis';

  @override
  String get applicationsBotToken => 'Bot-Token';

  @override
  String get applicationsRegenerate => 'Neu generieren';

  @override
  String get applicationsRegenerateClientSecretTitle =>
      'Client-Secret neu generieren?';

  @override
  String get applicationsRegenerateBotTokenTitle => 'Bot-Token neu generieren?';

  @override
  String get applicationsRegenerateClientSecretDescription =>
      'Durch die Neuerstellung wird das aktuelle Client-Secret ungültig. Aktualisiere jeden Code, der den alten Wert verwendet.';

  @override
  String get applicationsRegenerateBotTokenDescription =>
      'Durch das Neuerstellen wird der aktuelle Token ungültig. Aktualisiere jeglichen Code, der den alten Wert verwendet.';

  @override
  String get applicationsClientSecretRegenerated =>
      'Client-Geheimnis neu generiert. Aktualisiere jeglichen Code, der das alte Geheimnis verwendet.';

  @override
  String get applicationsBotTokenRegenerated =>
      'Bot-Token neu generiert. Aktualisiere jeglichen Code, der den alten Token verwendet.';

  @override
  String get applicationsRegenerateFailed =>
      'Geheimnis konnte nicht neu generiert werden';

  @override
  String get applicationsInfoTitle => 'App-Informationen';

  @override
  String get applicationsInfoDescription =>
      'Grundeinstellungen und erlaubte Weiterleitungs-URIs.';

  @override
  String get applicationsPublicBot => 'Öffentlicher Bot';

  @override
  String get applicationsPublicBotDescription =>
      'Jeder kann diesen Bot zu seinen Communitys einladen.';

  @override
  String get applicationsRequireCodeGrant => 'OAuth2-Code-Grant erforderlich';

  @override
  String get applicationsRequireCodeGrantDescription =>
      'Erfordert eine Weiterleitungs-URL und einen Autorisierungscode, wenn dieser Bot eingeladen wird.';

  @override
  String get applicationsRedirectUris => 'Weiterleitungs-URIs';

  @override
  String get applicationsAddRedirect => 'Weiterleitung hinzufügen';

  @override
  String get applicationsDeleteRedirect => 'Weiterleitungs-URI löschen';

  @override
  String get applicationsBotProfileTitle => 'Bot-Profil';

  @override
  String get applicationsBotProfileDescription =>
      'Avatar, Tag und ausführliche Profilinformationen für deinen Bot.';

  @override
  String get applicationsBotAvatar => 'Bot-Avatar';

  @override
  String get applicationsUsernameRequired => 'Nutzername ist erforderlich';

  @override
  String get applicationsUsernameTooLong =>
      'Der Benutzername darf höchstens 32 Zeichen lang sein';

  @override
  String get applicationsUsernameInvalid =>
      'Der Benutzername darf nur Buchstaben, Zahlen und Unterstriche enthalten';

  @override
  String get applicationsBotUsername => 'Bot-Benutzername';

  @override
  String get applicationsDiscriminator => 'Diskriminator';

  @override
  String get applicationsBotBio => 'Bot-Biografie';

  @override
  String get applicationsBotBioHint =>
      'Ein hilfreicher Bot, der tolle Dinge tut!';

  @override
  String get applicationsNoBotBanner => 'Kein Bot-Banner';

  @override
  String get applicationsFriendlyBot => 'Freundlicher Bot';

  @override
  String get applicationsFriendlyBotDescription =>
      'Nutzern erlauben, diesem Bot Freundschaftsanfragen zur manuellen Genehmigung zu senden.';

  @override
  String get applicationsManualFriendApproval =>
      'Manuelle Freundschaftsanfragen-Genehmigung erforderlich';

  @override
  String get applicationsManualFriendApprovalDescription =>
      'Freundschaftsanfragen an diesen Bot müssen manuell genehmigt werden.';

  @override
  String get applicationsOauthBuilderTitle => 'OAuth2-URL-Generator';

  @override
  String get applicationsOauthBuilderDescription =>
      'Erstelle eine Autorisierungs-URL mit Scopes und Berechtigungen.';

  @override
  String get applicationsScopes => 'Berechtigungen';

  @override
  String get applicationsRedirectUri => 'Weiterleitungs-URI';

  @override
  String get applicationsSelectRedirectUri => 'Weiterleitungs-URI auswählen';

  @override
  String get applicationsRedirectRequiredCodeGrant =>
      'Die Weiterleitungs-URI ist erforderlich, da dieser Bot eine OAuth2-Code-Autorisierung benötigt.';

  @override
  String get applicationsRedirectRequiredScopes =>
      'Weiterleitungs-URI ist erforderlich, wenn nicht nur der Bot-Scope verwendet wird.';

  @override
  String get applicationsBotPermissions => 'Bot-Berechtigungen';

  @override
  String get applicationsAuthorizeUrl => 'Autorisierungs-URL';

  @override
  String get applicationsAuthorizeUrlPlaceholder =>
      'Berechtigungen auswählen (und ggf. Weiterleitungs-URI)';

  @override
  String get applicationsCopyAuthorizeUrl => 'Autorisierungs-URL kopieren';

  @override
  String get applicationsCopiedUrl => 'URL in Zwischenablage kopiert';

  @override
  String get applicationsDangerTitle => 'Gefahrenzone';

  @override
  String get applicationsDangerSubtitle =>
      'Dies kann nicht rückgängig gemacht werden. Durch das Entfernen der Anwendung wird auch der Bot gelöscht.';

  @override
  String get applicationsDangerHelper =>
      'Nach dem Löschen werden die Anwendung und ihre Anmeldeinformationen dauerhaft entfernt.';

  @override
  String get applicationsDelete => 'Anwendung löschen';

  @override
  String applicationsDeleteConfirmDescription(String name) {
    return 'Möchtest du $name wirklich löschen? Diese Aktion kann nicht rückgängig gemacht werden. Alle zugehörigen Daten, einschließlich des Bot-Benutzers, werden dauerhaft gelöscht.';
  }

  @override
  String get applicationsDeleteFailed =>
      'Anwendung konnte nicht gelöscht werden';

  @override
  String get applicationsUpdated => 'Anwendung erfolgreich aktualisiert';

  @override
  String get applicationsNoChanges => 'Keine Änderungen zum Speichern';

  @override
  String get applicationsSearchBots => 'Apps & Bots';

  @override
  String get applicationsSearchBotsDescription =>
      'Anwendungen und Bots für deinen Account erstellen und verwalten';

  @override
  String get applicationsSearchInfoDescription =>
      'Anwendungsgrundlagen und Weiterleitungs-URIs bearbeiten';

  @override
  String get applicationsSearchBotProfileDescription =>
      'Avatar, Tag, Biografie und Banner des Bots sowie sein Verhalten bei Freundschaftsanfragen bearbeiten';

  @override
  String get applicationsSearchOauthDescription =>
      'Autorisierungs-URL mit Scopes, Weiterleitungen und Bot-Berechtigungen erstellen';

  @override
  String get applicationsSearchSecretsDescription =>
      'Client-Secrets und Bot-Tokens ansehen und neu generieren';

  @override
  String get applicationsSearchBotsKeyword => 'Bots';

  @override
  String get applicationsSearchDocumentation => 'Dokumentation';

  @override
  String get blockedUsersTitle => 'Blockierte Nutzer';

  @override
  String get blockedUsersDescription =>
      'Blockierte Nutzer können dir keine Freundschaftsanfragen senden oder dich direkt anschreiben.';

  @override
  String get blockedUsersEmptyTitle => 'Keine blockierten Nutzer';

  @override
  String get blockedUsersEmptyDescription =>
      'Du hast noch niemanden blockiert.';

  @override
  String get blockedUsersLoadError =>
      'Blockierte Benutzer konnten nicht geladen werden';

  @override
  String get blockedUsersUnblock => 'Blockierung aufheben';

  @override
  String get blockedUsersUnblockTitle => 'Blockierung des Nutzers aufheben';

  @override
  String blockedUsersUnblockDescription(String username) {
    return 'Möchtest du $username wirklich entsperren?';
  }

  @override
  String get blockedUsersCopyTag => 'Benutzernamen kopieren';

  @override
  String get blockedUsersCopyId => 'Nutzer-ID kopieren';

  @override
  String get userProfileLoadError => 'Profil konnte nicht geladen werden';

  @override
  String get userProfileLoading => 'Profil wird geladen';

  @override
  String get userProfileRetry => 'Erneut versuchen';

  @override
  String get userProfileMessage => 'Nachricht';

  @override
  String get userProfileVoiceCall => 'Sprachanruf';

  @override
  String get userProfileVideoCall => 'Videoanruf';

  @override
  String get userProfileEditProfile => 'Profil bearbeiten';

  @override
  String userProfileStaffBadgeTooltip(String productName) {
    return '$productName-Mitarbeiter';
  }

  @override
  String userProfileCtpBadgeTooltip(String productName) {
    return '$productName-Community-Team';
  }

  @override
  String userProfilePartnerBadgeTooltip(String productName) {
    return '$productName-Partner';
  }

  @override
  String userProfileBugHunterBadgeTooltip(String productName) {
    return '$productName-Fehlerjäger';
  }

  @override
  String userProfilePremiumSubscriberSinceTooltip(
    String premiumProductFullName,
    String date,
  ) {
    return '$premiumProductFullName-Abonnent seit $date';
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
    return '$productName Visionary seit $date';
  }

  @override
  String userProfileVisionaryIdTooltip(int sequence) {
    return 'Visionary-ID #$sequence';
  }

  @override
  String userProfileMutualFriends(int count) {
    return 'Gemeinsame Freunde ($count)';
  }

  @override
  String userProfileMutualCommunities(int count) {
    return 'Gemeinsame Communitys ($count)';
  }

  @override
  String get userProfileMutualFriendsTitle => 'Gemeinsame Freunde';

  @override
  String get userProfileMutualCommunitiesTitle => 'Gemeinsame Communitys';

  @override
  String get userProfileNoMutualFriends =>
      'Keine gemeinsamen Freunde gefunden.';

  @override
  String get userProfileNoMutualCommunities =>
      'Keine gemeinsamen Communitys gefunden.';

  @override
  String userProfileMutualCommunityNickname(String nickname) {
    return 'Anzeigename: $nickname';
  }

  @override
  String get userProfileOpenBlockedDmTitle => 'DM öffnen';

  @override
  String userProfileOpenBlockedDmDescription(String username) {
    return 'Du hast $username blockiert. Du kannst keine Nachrichten senden, es sei denn, du hebst die Blockierung auf.';
  }

  @override
  String get blockedUserComposerBarrierAction => 'Blockierung aufheben';

  @override
  String get userProfileOpenDm => 'DM öffnen';

  @override
  String get userProfileNoteTitle => 'Notiz';

  @override
  String get userProfileNoteVisibility => '(nur für dich sichtbar)';

  @override
  String get userProfileNoteSave => 'Speichern';

  @override
  String get userProfileNoteDelete => 'Löschen';

  @override
  String get userProfileMemberSince => 'Mitglied seit';

  @override
  String get userProfileAboutMe => 'Über mich';

  @override
  String get userProfileRoles => 'Rollen';

  @override
  String get memberRoleAdd => 'Rolle hinzufügen';

  @override
  String memberRoleRemove(String roleName) {
    return 'Rolle \"$roleName\" entfernen';
  }

  @override
  String get userProfileNoRolesInCommunity =>
      'Dieser Nutzer hat keine Rollen in dieser Community.';

  @override
  String memberRolesNoRolesYet(String rolesSettingsPath) {
    return 'Noch keine Rollen. Füge Rollen in $rolesSettingsPath hinzu';
  }

  @override
  String get memberRolesNoRolesAvailable => 'Keine Rollen verfügbar';

  @override
  String memberRolesNoRolesAvailableDescription(String rolesSettingsPath) {
    return 'Derzeit gibt es in dieser Community keine Rollen zum Zuweisen, aber du kannst eine neue Rolle in $rolesSettingsPath erstellen.';
  }

  @override
  String get guildSettingsTitle => 'Community-Einstellungen';

  @override
  String get guildSettingsRolesTab => 'Rollen';

  @override
  String get memberRolesConfirmOk => 'OK';

  @override
  String get userProfileLocalTime => 'Ortszeit';

  @override
  String get profileLocalTimeSettingsTitle => 'Ortszeit im Profil';

  @override
  String profileLocalTimeSettingsSummary(String productName) {
    return 'Lege deine Zeitzone einmal fest, damit $productName deinen UTC-Offset aktuell halten kann, wenn die Sommerzeit geändert wird. Andere können nur deinen UTC-Offset sehen, nicht jedoch deine genaue Zeitzone.';
  }

  @override
  String get profileLocalTimeEditButton => 'Ortszeit im Profil bearbeiten';

  @override
  String get profileLocalTimeTimezoneLabel => 'Zeitzone';

  @override
  String profileLocalTimeTimezoneHelp(String productName) {
    return 'Wähle die Zeitzone, mit der $productName deine Abweichung von UTC für die Ortszeit im Profil berechnet.';
  }

  @override
  String get profileLocalTimeSearchTimezones => 'Zeitzonen suchen';

  @override
  String get profileLocalTimeNotSet => 'Nicht festgelegt';

  @override
  String profileLocalTimePrivacyNote(
    String timezoneIdentifierExample,
    String productName,
  ) {
    return 'Andere Nutzer können nur deine aktuelle UTC-Zeitzonenverschiebung sehen, wenn du entscheidest, die lokale Zeit in deinem Profil anzuzeigen. Sie sehen nicht deinen genauen Zeitzonenbezeichner, wie z. B. $timezoneIdentifierExample. $productName speichert diesen Bezeichner nur, damit sich die Verschiebung automatisch aktualisieren kann, wenn die Sommerzeit geändert wird.';
  }

  @override
  String get profileLocalTimePrivacyEveryone => 'Jeder';

  @override
  String get profileLocalTimePrivacyEveryoneDesc =>
      'Allen, die dein vollständiges Profil sehen können, erlauben, deine Ortszeit zu sehen';

  @override
  String get profileLocalTimePrivacyFriends => 'Freunde';

  @override
  String get profileLocalTimePrivacyFriendsDesc =>
      'Erlaube deinen Freunden, deine Ortszeit zu sehen';

  @override
  String get profileLocalTimePrivacyCommunityMembers => 'Community-Mitglieder';

  @override
  String get profileLocalTimePrivacyCommunityMembersDesc =>
      'Erlaube Mitgliedern aus deinen Communitys, deine Ortszeit zu sehen';

  @override
  String get userProfileSameTimeAsYou => 'Gleiche Uhrzeit wie bei dir';

  @override
  String userProfileTimeAheadOfYou(String duration) {
    return '$duration voraus';
  }

  @override
  String userProfileTimeBehindYou(String duration) {
    return '$duration zurück';
  }

  @override
  String userProfileTimezoneDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours Stunden',
      one: '1 Stunde',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes Minuten',
      one: '1 Minute',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String userProfileTimezoneDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours Stunden',
      one: '1 Stunde',
    );
    return '$_temp0';
  }

  @override
  String userProfileTimezoneDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes Minuten',
      one: '1 Minute',
    );
    return '$_temp0';
  }

  @override
  String get userProfileCopyUsername => 'Benutzernamen kopieren';

  @override
  String get userProfileCopyUserId => 'Nutzer-ID kopieren';

  @override
  String get userProfileViewMainProfile => 'Hauptprofil anzeigen';

  @override
  String get userProfileViewCommunityProfile => 'Community-Profil ansehen';

  @override
  String get userProfileBlockUser => 'Nutzer blockieren';

  @override
  String get userProfileUnblockUser => 'Blockierung des Nutzers aufheben';

  @override
  String get userProfileRemoveFriend => 'Freund entfernen';

  @override
  String get userProfileBlockConfirmTitle => 'Nutzer blockieren';

  @override
  String userProfileBlockConfirmDescription(String username) {
    return 'Möchtest du $username wirklich blockieren?';
  }

  @override
  String get userProfileUnblockConfirmTitle =>
      'Blockierung des Nutzers aufheben';

  @override
  String userProfileUnblockConfirmDescription(String username) {
    return 'Möchtest du $username wirklich blockieren aufheben?';
  }

  @override
  String get userProfileRemoveFriendConfirmTitle => 'Freund entfernen';

  @override
  String userProfileRemoveFriendConfirmDescription(String username) {
    return 'Möchtest du $username wirklich als Freund entfernen?';
  }

  @override
  String get userProfileFailedSaveNote =>
      'Notiz konnte nicht gespeichert werden';

  @override
  String get userProfileChangeNickname => 'Spitznamen ändern';

  @override
  String get userProfileKick => 'Rauswerfen';

  @override
  String get userProfileBan => 'Bannen';

  @override
  String get userProfileTimeout => 'Timeout';

  @override
  String get userProfileRemoveTimeout => 'Timeout aufheben';

  @override
  String get userProfileTransferOwnership => 'Eigentumsrechte übertragen';

  @override
  String get userProfileReportMessage => 'Nachricht melden';

  @override
  String get userProfileReportUserProfile => 'Profil melden';

  @override
  String userProfileKickConfirmTitle(String username) {
    return '$username entfernen?';
  }

  @override
  String userProfileKickConfirmDescription(String username) {
    return 'Möchtest du $username wirklich entfernen? Die Person kann mit einer neuen Einladung wieder beitreten.';
  }

  @override
  String get userProfileRemoveTimeoutConfirmTitle => 'Zeitlimit aufheben?';

  @override
  String userProfileRemoveTimeoutConfirmDescription(String username) {
    return 'Wenn das Zeitlimit aufgehoben wird, kann $username wieder Nachrichten senden, reagieren und an Sprachkanälen teilnehmen.';
  }

  @override
  String get userProfileTransferConfirmTitle => 'Besitz übertragen?';

  @override
  String userProfileTransferConfirmDescription(String username) {
    return 'Eigentumsrechte dieser Community an $username übertragen? Das kann nicht rückgängig gemacht werden und du verlierst alle Eigentümerrechte.';
  }

  @override
  String userProfileBanSheetTitle(String username) {
    return '$username sperren';
  }

  @override
  String get userProfileBanDurationLabel => 'Dauer des Bans';

  @override
  String get userProfileBanCustomSecondsLabel =>
      'Benutzerdefinierte Dauer (Sekunden)';

  @override
  String userProfileBanCustomSecondsHelper(int min, int max) {
    return 'Jeder Wert von $min bis $max Sekunden';
  }

  @override
  String get userProfileBanDeleteHistoryLabel => 'Nachrichtenverlauf löschen';

  @override
  String get userProfileBanDeleteNone => 'Nichts löschen';

  @override
  String get userProfileBanDelete24h => 'Letzte 24 Stunden';

  @override
  String get userProfileBanDelete7d => 'Letzte 7 Tage';

  @override
  String get userProfileBanReasonLabel => 'Grund (optional)';

  @override
  String get userProfileBanReasonHint => 'Grund für den Ban eingeben';

  @override
  String get userProfileBanSubmit => 'Mitglied bannen';

  @override
  String userProfileTimeoutSheetTitle(String username) {
    return '$username stummschalten';
  }

  @override
  String get userProfileTimeoutDurationLabel => 'Timeout-Dauer';

  @override
  String get userProfileTimeoutSubmit => 'Mitglied stummschalten';

  @override
  String get userProfileNicknameLabel => 'Spitzname';

  @override
  String get userProfileNicknameHint => 'Anzeigename eingeben';

  @override
  String get userProfileNicknameSave => 'Speichern';

  @override
  String userProfileKickSuccess(String username) {
    return '$username wurde gekickt';
  }

  @override
  String userProfileBanSuccess(String username) {
    return '$username wurde gebannt';
  }

  @override
  String userProfileTimeoutSuccess(String username) {
    return '$username wurde stummgeschaltet';
  }

  @override
  String userProfileRemoveTimeoutSuccess(String username) {
    return 'Zeitlimit für $username aufgehoben';
  }

  @override
  String get userProfileNicknameSuccess => 'Spitzname aktualisiert';

  @override
  String get userProfileTransferSuccess => 'Eigentumsrechte wurden übertragen';

  @override
  String get durationPermanent => 'Dauerhaft';

  @override
  String get duration60Seconds => '60 Sekunden';

  @override
  String get duration5Minutes => '5 Minuten';

  @override
  String get duration10Minutes => '10 Minuten';

  @override
  String get duration1Hour => '1 Stunde';

  @override
  String get duration12Hours => '12 Stunden';

  @override
  String get duration1Day => '1 Tag';

  @override
  String get duration3Days => '3 Tage';

  @override
  String get duration5Days => '5 Tage';

  @override
  String get duration1Week => '1 Woche';

  @override
  String get duration2Weeks => '2 Wochen';

  @override
  String get duration1Month => '1 Monat';

  @override
  String get durationCustom => 'Benutzerdefiniert …';

  @override
  String typingIndicatorOne(String name) {
    return '$name tippt...';
  }

  @override
  String typingIndicatorTwo(String name1, String name2) {
    return '$name1 und $name2 tippen...';
  }

  @override
  String typingIndicatorThree(String name1, String name2, String name3) {
    return '$name1, $name2 und $name3 tippen...';
  }

  @override
  String get typingIndicatorMultiple => 'Mehrere Personen tippen …';

  @override
  String typingIndicatorPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Personen tippen...',
      one: '$count Person tippt...',
    );
    return '$_temp0';
  }

  @override
  String get typingIndicatorHandful =>
      'Eine Handvoll Tastatur-Krieger versammelt sich...';

  @override
  String get typingIndicatorSymphony =>
      'Eine Symphonie aus klappernden Tasten ist im Gange...';

  @override
  String get typingIndicatorFiesta =>
      'Hier ist eine ausgewachsene Tipp-Fiesta im Gange';

  @override
  String get typingIndicatorApocalypse => 'Wer, das ist eine Tipp-Apokalypse';

  @override
  String systemJoinGladYoureHere(String username) {
    return 'Schön, dass du da bist, $username!';
  }

  @override
  String systemJoinWelcomeMakeYourselfAtHome(String username) {
    return 'Willkommen, $username! Mach\'s dir bequem.';
  }

  @override
  String systemJoinHelloNiceToHaveYouHere(String username) {
    return 'Hallo, $username! Schön, dass du da bist.';
  }

  @override
  String systemJoinHelloJumpInWheneverYoureReady(String username) {
    return 'Hallo, $username! Leg los, sobald du bereit bist.';
  }

  @override
  String systemJoinHeyGreatToSeeYouHere(String username) {
    return 'Hallo $username, schön, dich hier zu sehen!';
  }

  @override
  String systemJoinHeyThereHopeYouEnjoyYourStay(String username) {
    return 'Hallo $username! Wir hoffen, dir gefällt es hier.';
  }

  @override
  String systemJoinHeyWelcomeAboard(String username) {
    return 'Hallo, $username, willkommen an Bord!';
  }

  @override
  String systemJoinGladYouMadeIt(String username) {
    return 'Schön, dass du da bist, $username!';
  }

  @override
  String systemJoinWelcomeIn(String username) {
    return 'Willkommen, $username!';
  }

  @override
  String systemJoinWelcome(String username) {
    return 'Willkommen, $username!';
  }

  @override
  String systemJoinWelcomeWereGladYoureHere(String username) {
    return 'Willkommen, $username! Wir freuen uns, dass du hier bist.';
  }

  @override
  String systemJoinWelcomeHopeYouEnjoyYourTimeHere(String username) {
    return 'Willkommen, $username! Wir hoffen, du hast hier eine gute Zeit.';
  }

  @override
  String systemJoinWelcomeYourNextConversationStartsHere(String username) {
    return 'Willkommen, $username! Deine nächste Unterhaltung beginnt hier.';
  }

  @override
  String systemJoinWelcomeWereHappyToHaveYouHere(String username) {
    return 'Willkommen, $username. Wir freuen uns, dich hier zu haben.';
  }

  @override
  String systemJoinGreatToSeeYouWelcomeIn(String username) {
    return 'Schön, dich zu sehen, $username! Willkommen.';
  }

  @override
  String systemJoinYoureHereGoodToHaveYouWithUs(String username) {
    return 'Du bist da, $username! Schön, dich bei uns zu haben.';
  }

  @override
  String systemJoinYouveArrivedLetsGetStarted(String username) {
    return 'Willkommen, $username! Lass uns anfangen.';
  }

  @override
  String get relativeTimeShortNow => 'Jetzt';

  @override
  String relativeTimeShortMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Min.',
      one: '1 Min.',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Std.',
      one: '1 Std.',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count T.',
      one: '1 T.',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Mon.',
      one: '1 Mon.',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count J.',
      one: '1 J.',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesTitle => 'Meine Geräte';

  @override
  String get linkedDevicesDescription =>
      'Alle Geräte anzeigen, die derzeit bei deinem Account angemeldet sind. Melde alle Sitzungen ab, die du nicht erkennst.';

  @override
  String get linkedDevicesCurrentDevice => 'Aktuelles Gerät';

  @override
  String get linkedDevicesOtherDevices => 'Andere Geräte';

  @override
  String get linkedDevicesEnterSelection => 'Auswahlmodus aktivieren';

  @override
  String get linkedDevicesExitSelection => 'Auswahlmodus beenden';

  @override
  String get linkedDevicesSelectAll => 'Alle auswählen';

  @override
  String get linkedDevicesClearSelection => 'Auswahl aufheben';

  @override
  String get linkedDevicesRevokeTooltip => 'Gerät entfernen';

  @override
  String get linkedDevicesSignOutAll => 'Auf allen anderen Geräten abmelden';

  @override
  String linkedDevicesSignOutN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Geräte abmelden',
      one: '1 Gerät abmelden',
    );
    return '$_temp0';
  }

  @override
  String linkedDevicesSignOutSheetTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Geräte abmelden',
      one: '1 Gerät abmelden',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetTitle =>
      'Auf allen anderen Geräten abmelden';

  @override
  String linkedDevicesSignOutSheetDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Dadurch werden die ausgewählten Geräte von deinem Account abgemeldet. Du musst dich auf diesen Geräten erneut anmelden.',
      one:
          'Dadurch wird das ausgewählte Gerät von deinem Account abgemeldet. Du musst dich auf diesem Gerät erneut anmelden.',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetDescription =>
      'Dadurch werden die ausgewählten Geräte von deinem Account abgemeldet. Du musst dich auf diesen Geräten erneut anmelden.';

  @override
  String get linkedDevicesSignOutConfirm => 'Weiter';

  @override
  String get linkedDevicesLogoutDisclaimer =>
      'Du musst dich auf allen abgemeldeten Geräten erneut anmelden';

  @override
  String get linkedDevicesLoadErrorTitle => 'Netzwerkfehler';

  @override
  String get linkedDevicesLoadErrorDescription =>
      'Wir haben Probleme, eine Verbindung zum Raum-Zeit-Kontinuum herzustellen. Bitte überprüfe deine Verbindung und versuche es erneut.';

  @override
  String linkedDevicesRevokeSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Geräte widerrufen',
      one: 'Gerät widerrufen',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesRevokeError =>
      'Abmeldung fehlgeschlagen. Versuche es erneut.';

  @override
  String get linkedDevicesUnknownOs => 'Unbekanntes Betriebssystem';

  @override
  String get linkedDevicesUnknownPlatform => 'Unbekannte Plattform';

  @override
  String get linkedDevicesViewDetails => 'Details ansehen';

  @override
  String get linkedDevicesDetailsTitle => 'Gerätedetails';

  @override
  String get linkedDevicesDetailsDevice => 'Gerät';

  @override
  String get linkedDevicesDetailsClient => 'Client';

  @override
  String get linkedDevicesDetailsLocation => 'Standort';

  @override
  String get linkedDevicesDetailsIp => 'IP-Adresse';

  @override
  String get linkedDevicesDetailsLastUsed => 'Letztmalig verwendet';

  @override
  String get linkedDevicesCurrentSession => 'Aktuelle Sitzung';

  @override
  String get linkedDevicesUnknown => 'Unbekannt';

  @override
  String get slowmodeStatusEnabled => 'Slow-Modus ist aktiviert';

  @override
  String slowmodeStatusActive(String remaining) {
    return 'Slow-Modus ist aktiv ($remaining)';
  }

  @override
  String slowmodeTooltipSetImmune(String durationLabel) {
    return 'Der Slow-Modus ist auf $durationLabel eingestellt, aber du bist davon ausgenommen.';
  }

  @override
  String slowmodeTooltipSetWait(String durationLabel) {
    return 'Der Slow-Modus ist auf $durationLabel eingestellt. Warte, bevor du eine weitere Nachricht sendest.';
  }

  @override
  String slowmodeTooltipSetChannel(String durationLabel) {
    return 'Der Slow-Modus ist für diesen Kanal auf $durationLabel eingestellt.';
  }

  @override
  String slowmodeDurationSeconds(int count) {
    return '$count Sek.';
  }

  @override
  String slowmodeDurationMinutes(int count) {
    return '$count Min.';
  }

  @override
  String slowmodeDurationHours(int count) {
    return '$count Std.';
  }

  @override
  String slowmodeDurationDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage',
      one: '1 Tag',
    );
    return '$_temp0';
  }

  @override
  String get channelNoSendPermissionHint =>
      'Du kannst in diesem Kanal keine Nachrichten senden.';

  @override
  String systemDmComposerBarrier(String productName) {
    return 'Systemankündigungen vom $productName-Team. Hier kannst du nicht antworten.';
  }

  @override
  String get channelComposerBarrierGuildSendDisabled =>
      'Nachrichten sind in dieser Community vorübergehend pausiert.';

  @override
  String get channelComposerBarrierTimedOut =>
      'Für dich gilt ein Timeout. Du kannst keine Nachrichten senden, reagieren oder am Sprachchat teilnehmen, bis er abgelaufen ist.';

  @override
  String get channelComposerBarrierUnclaimedAccount =>
      'Du musst deinen Account beanspruchen, um Nachrichten in dieser Community senden zu können.';

  @override
  String get channelComposerBarrierUnverifiedEmail =>
      'Du musst deine E-Mail-Adresse bestätigen, um Nachrichten in dieser Community senden zu können.';

  @override
  String get channelComposerBarrierAccountTooNew =>
      'Dein Account ist zu neu, um Nachrichten in dieser Community zu senden.';

  @override
  String get channelComposerBarrierNotMemberLongEnough =>
      'Du bist noch nicht lange genug Mitglied dieser Community, um Nachrichten senden zu können.';

  @override
  String get channelComposerBarrierVerifyEmail => 'E-Mail bestätigen';

  @override
  String get accountLimitedNotice =>
      'Das Senden von Nachrichten ist für deinen Account pausiert. Schau in deine E-Mails, dort erfährst du, wie es mit einem kurzen Schritt weitergeht.';

  @override
  String get messagingPausedTextDidNotGoThrough =>
      'Meine SMS ist nicht angekommen';

  @override
  String messagingPausedHelpBody(String supportEmail) {
    return 'Schreib an $supportEmail, dann sieht sich jemand aus dem Team dein Konto an. Du kannst auch auf die E-Mail antworten, die wir dir geschickt haben.';
  }

  @override
  String get messagingPausedHelpCountryLabel => 'Land, in dem du bist';

  @override
  String get messagingPausedHelpCopyDetails => 'Details kopieren';

  @override
  String get messagingPausedHelpEmailSupport => 'Support anschreiben';

  @override
  String messagingPausedHelpAccountIdLine(String accountId) {
    return 'Konto-ID: $accountId';
  }

  @override
  String messagingPausedHelpUsernameLine(String username) {
    return 'Benutzername: $username';
  }

  @override
  String messagingPausedHelpAccountCreatedLine(String createdAt) {
    return 'Konto erstellt: $createdAt';
  }

  @override
  String messagingPausedHelpCountryLine(String country) {
    return 'Land: $country';
  }

  @override
  String get chatAttachmentPayloadTooLarge =>
      'Diese Dateien sind zu groß, um sie zusammen zu senden';

  @override
  String get chatAttachmentDropToUpload =>
      'Dateien hierher ziehen zum Hochladen';

  @override
  String get chatAttachmentDropToSend =>
      'Dateien hierher ziehen zum sofortigen Senden';

  @override
  String get voiceMessageTitle => 'Sprachnachricht';

  @override
  String get voiceMessageHoldHint =>
      'Gedrückt halten zum Aufnehmen. Ziehe zum Löschen in den Papierkorb, schiebe nach oben zum Sperren oder lass los zum Senden.';

  @override
  String get voiceMessageDiscard => 'Sprachnachricht verwerfen';

  @override
  String get voiceMessageSend => 'Sprachnachricht senden';

  @override
  String get voiceMessageMicPermissionDenied =>
      'Aufnahme kann nicht gestartet werden. Mikrofonzugriff erlauben.';

  @override
  String get voiceMessageMicInUse =>
      'Verlasse den Sprachanruf, um eine Sprachnachricht aufzunehmen.';

  @override
  String get voiceMessageRecordingFailed =>
      'Aufnahme fehlgeschlagen. Versuche es erneut.';

  @override
  String get voiceMessageSendFailed =>
      'Sprachnachricht konnte nicht gesendet werden. Bitte versuche es erneut.';

  @override
  String get voiceMessagePlay => 'Wiedergabe';

  @override
  String get voiceMessagePause => 'Pause';

  @override
  String get voiceMessageSeekForward => 'Vorwärts spulen';

  @override
  String get voiceMessageSeekBackward => 'Rückwärts spulen';

  @override
  String get chatAttachmentEditTitle => 'Anhang bearbeiten';

  @override
  String get chatAttachmentFilenameLabel => 'Dateiname';

  @override
  String get chatAttachmentDescriptionLabel => 'Beschreibung';

  @override
  String get chatAttachmentDescriptionHint => 'Optionale Alternativtext';

  @override
  String get chatAttachmentSpoilerLabel => 'Als Spoiler markieren';

  @override
  String get chatAttachmentRemove => 'Anhang entfernen';

  @override
  String get chatAttachmentDownload => 'Herunterladen';

  @override
  String get chatAttachmentDownloadedToast => 'Gespeichert in Fotos';

  @override
  String get chatAttachmentDownloadFailedToast =>
      'Anhang konnte nicht heruntergeladen werden';

  @override
  String chatAttachmentDownloadPhotosAccessToast(String productName) {
    return '$productName braucht Zugriff auf deine Fotomediathek, um diesen Anhang zu speichern.';
  }

  @override
  String get chatAttachmentExpiredTooltip => 'Anhang abgelaufen';

  @override
  String chatTextualPreviewExpandLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Erweitern ($count Zeilen)',
      one: 'Erweitern ($count Zeile)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zuklappen ($count Zeilen)',
      one: 'Zuklappen ($count Zeile)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewExpandRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Erweitern ($count Zeilen)',
      one: 'Erweitern ($count Zeile)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ausblenden ($count Zeilen)',
      one: 'Ausblenden ($count Zeile)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... ($count Zeilen übrig)',
      one: '... ($count Zeile übrig)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... ($count Zeilen übrig)',
      one: '... ($count Zeile übrig)',
    );
    return '$_temp0';
  }

  @override
  String get chatTextualPreviewViewWholeFile => 'Ganze Datei ansehen';

  @override
  String get chatTextualPreviewChangeLanguage => 'Sprache ändern';

  @override
  String get chatTextualPreviewSearchLanguage => 'Sprache suchen…';

  @override
  String get chatTextualPreviewSyntaxHighlighting => 'Syntaxhervorhebung';

  @override
  String get chatTextualPreviewNoLanguagesFound => 'Keine Ergebnisse gefunden';

  @override
  String get chatTextualPreviewMoreOptions => 'Weitere Optionen';

  @override
  String get chatTextualPreviewWrapText => 'Text umbrechen';

  @override
  String chatTextualPreviewSizeError(int previewLimitKb) {
    return 'Die Datei ist zu groß für die Inline-Vorschau (Limit $previewLimitKb KB).';
  }

  @override
  String get chatTextualPreviewLoadError =>
      'Vorschau konnte nicht geladen werden.';

  @override
  String get chatTextualPreviewLanguagePlaintext => 'Nur Text';

  @override
  String get chatTextualPreviewCopy => 'Kopieren';

  @override
  String get chatAttachmentSourceGallery => 'Galerie';

  @override
  String get chatAttachmentSourceCamera => 'Kamera';

  @override
  String get chatAttachmentSourceBrowse => 'Dateien durchsuchen';

  @override
  String get chatAttachmentSpoiler => 'Spoiler';

  @override
  String get chatMediaSpoilerOverlayLabel => 'SPOILER';

  @override
  String get chatMediaSpoilerRevealLabel => 'Spoiler anzeigen';

  @override
  String get matureMediaRevealButton => 'Anzeigen';

  @override
  String get matureMediaRevealLabel => 'Sensible Medien anzeigen';

  @override
  String get matureMediaAppLockedLabel =>
      'Sensible Medien sind auf iPhone und iPad ausgeblendet.';

  @override
  String get matureMediaMinorLockedLabel =>
      'Sensible Medien sind für deinen Account ausgeblendet.';

  @override
  String get matureContentTitle => 'Nicht jugendfreie Inhalte';

  @override
  String get matureCommunityTitle => 'Community für Erwachsene';

  @override
  String get matureCategoryTitle => 'Kategorie für nicht jugendfreie Inhalte';

  @override
  String get matureChannelTitle => 'Kanal für Erwachsene';

  @override
  String get communityContentWarningTitle => 'Inhaltswarnung der Community';

  @override
  String get categoryContentWarningTitle => 'Inhaltswarnung für Kategorie';

  @override
  String get channelContentWarningTitle => 'Inhaltswarnung für Kanal';

  @override
  String get defaultContentWarningBody => 'Dieser Inhalt ist sensibel.';

  @override
  String get matureCommunityBody =>
      'Diese Community ist für nicht jugendfreie Inhalte gekennzeichnet und kann Material enthalten, das für einige Nutzer unangemessen sein könnte.';

  @override
  String get matureCategoryBody =>
      'Diese Kategorie ist für nicht jugendfreie Inhalte markiert und kann Material enthalten, das für manche Nutzer unangemessen sein könnte.';

  @override
  String get matureChannelBody =>
      'Dieser Kanal ist für nicht jugendfreie Inhalte markiert und kann Material enthalten, das für einige Nutzer unangemessen sein könnte.';

  @override
  String get matureVoiceChannelBody =>
      'Dieser Sprachkanal ist für nicht jugendfreie Inhalte gekennzeichnet und kann Material enthalten, das für einige Nutzer unangemessen sein könnte.';

  @override
  String get matureLinkChannelBody =>
      'Dieser Link-Kanal ist als nicht jugendfrei gekennzeichnet und kann Inhalte enthalten, die für manche Nutzer unangemessen sein könnten.';

  @override
  String get matureCommunityUnavailableBody =>
      'Diese Community mit nicht jugendfreien Inhalten ist für deinen Account nicht verfügbar.';

  @override
  String matureContentIosWebOptInInstanceBody(String webAddress) {
    return 'Aktiviere Communities und Kanäle mit Altersbeschränkung unter $webAddress im Browser oder in der Desktop-App. Bis dahin bleiben sie in der iOS-App ausgeblendet.';
  }

  @override
  String get matureCategoryUnavailableBody =>
      'Diese Kategorie mit nicht jugendfreien Inhalten ist für deinen Account nicht verfügbar.';

  @override
  String get matureChannelUnavailableBody =>
      'Dieser nicht jugendfreie Kanal ist für deinen Account nicht verfügbar.';

  @override
  String get matureContentAppLockedBody =>
      '18+-Inhalte sind auf iPhone und iPad deaktiviert. Um hier Communitys und Kanäle mit 18+-Kennzeichnung anzusehen, öffne OpenPak im Web oder auf dem Desktop, gehe in deinen Einstellungen zu „Datenschutz“ und aktiviere „18+-Inhalte auf iPhone und iPad erlauben“.';

  @override
  String get matureMessageHiddenPreview => 'Nachricht in einem 18+-Kanal';

  @override
  String get ageRangeUnderMinimumTitle =>
      'OpenPak ist für diesen Account nicht verfügbar';

  @override
  String get ageRangeUnderMinimumBody =>
      'Die von deinem Apple Account geteilte Altersspanne liegt unter 13. OpenPak ist nur für Personen ab 13 Jahren.';

  @override
  String get ageRangeUnderMinimumBodyGoogle =>
      'Die von deinem Google-Konto geteilte Altersgruppe liegt unter 13 Jahren. OpenPak ist nur für Personen ab 13 Jahren bestimmt.';

  @override
  String get ageRangeUnlockUnderAdult =>
      'Inhalte für Erwachsene bleiben deaktiviert, da die Altersgruppe deines Apple Accounts unter 18 liegt. Die Altersgruppe bleibt auf diesem Gerät und wird nicht an OpenPak gesendet.';

  @override
  String get ageRangeUnlockUnderAdultGoogle =>
      'Inhalte für Erwachsene bleiben deaktiviert, da die Altersgruppe deines Google-Kontos unter 18 liegt. Die Altersgruppe bleibt auf diesem Gerät und wird nicht an OpenPak gesendet.';

  @override
  String get matureMediaBlurSkipTitle =>
      'Bilder und Videos in 18+-Kanälen ohne Weichzeichner anzeigen';

  @override
  String get matureMediaBlurSkipBody =>
      'In einigen Ländern werden Bilder und Videos in 18+-Kanälen zunächst verschwommen angezeigt und erst durch Antippen sichtbar. Um das Antippen zu überspringen, kannst du die Altersgruppe deines Apple Accounts teilen. OpenPak erhält die Altersgruppe nur, wenn sie 18 oder älter ist. Eine Altersgruppe unter 18 bleibt auf diesem Gerät.';

  @override
  String get matureMediaBlurSkipBodyGoogle =>
      'In einigen Ländern werden Bilder und Videos in 18+-Kanälen zunächst verschwommen angezeigt und erst durch Antippen sichtbar. Um das Antippen zu überspringen, kannst du die Altersgruppe deines Google-Kontos teilen. OpenPak erhält die Altersgruppe nur, wenn sie 18 oder älter ist. Eine Altersgruppe unter 18 bleibt auf diesem Gerät.';

  @override
  String get matureMediaBlurSkipHelpLink => 'Mehr über 18+-Inhalte erfahren';

  @override
  String get matureMediaBlurSkipButton => 'Altersgruppe teilen';

  @override
  String get matureMediaBlurSkipFailed =>
      'OpenPak konnte deine Altersgruppe nicht verwenden. Bitte versuche es später erneut.';

  @override
  String get matureMediaBlurSkipSourceNotVerified =>
      'Google hat das Alter in deinem Google-Konto nicht verifiziert, daher kann OpenPak es nicht zum Überspringen des Weichzeichners verwenden. Du kannst Bilder und Videos weiterhin einzeln zum Anzeigen antippen.';

  @override
  String get matureMediaBlurSkipInstallFromPlayHint =>
      'Um die Altersgruppe deines Google-Kontos zu teilen, benötigst du die OpenPak-Version aus Google Play.';

  @override
  String get matureMediaBlurSkipFinishInPlayHint =>
      'Google Play erfordert noch einen weiteren Schritt, bevor eine Altersgruppe geteilt werden kann. Öffne den Play Store, schließe ihn ab, kehre zurück und tippe erneut auf \"Altersgruppe teilen\".';

  @override
  String get communityAdultsOnlyMessage =>
      'Diese Community ist nur für Erwachsene.';

  @override
  String get ageRangeUnlockDateOfBirthRequired =>
      'Für dein Konto muss ein Geburtsdatum hinterlegt sein, bevor OpenPak deine Altersgruppe verwenden kann.';

  @override
  String get matureContentProceedButton => 'Weiter';

  @override
  String get matureContentUnderstandButton => 'Ich verstehe';

  @override
  String get matureContentOpenLinkButton => 'Link öffnen';

  @override
  String get sensitiveContentFriendDmLabel => 'Direktnachrichten von Freunden';

  @override
  String get sensitiveContentNonFriendDmLabel =>
      'Direktnachrichten von anderen';

  @override
  String get sensitiveContentGuildLabel => 'Nachrichten in Community-Kanälen';

  @override
  String get sensitiveContentFilterShow => 'Anzeigen';

  @override
  String get sensitiveContentFilterBlur => 'Weichzeichnen';

  @override
  String get sensitiveContentFilterBlock => 'Blockieren';

  @override
  String get sensitiveContentResetButton => 'Zurücksetzen';

  @override
  String get sensitiveContentSaveButton => 'Speichern';

  @override
  String get sensitiveContentAppLockedHint =>
      'Um hier „Anzeigen“ zu wählen, öffne OpenPak im Web oder auf dem Desktop, gehe in deinen Einstellungen zu „Datenschutz“ und aktiviere „18+-Inhalte auf iPhone und iPad erlauben“.';

  @override
  String chatUploadingAttachmentsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Dateien',
      one: '1 Datei',
    );
    return 'Lade $_temp0 hoch';
  }

  @override
  String chatAttachmentExpiresOn(String date) {
    return 'Läuft ab am $date';
  }

  @override
  String chatAttachmentExpiresBetween(String start, String end) {
    return 'Läuft ab zwischen $start und $end';
  }

  @override
  String get connectionsTitle => 'Verbindungen';

  @override
  String connectionsDescription(String productName) {
    return 'Verknüpfe externe Accounts und Domains mit deinem $productName-Profil. Verifizierte Verbindungen werden auf deinem Profil angezeigt.';
  }

  @override
  String get connectionsEmptyTitle => 'Noch keine Verbindungen';

  @override
  String get connectionsEmptyDescriptionBluesky =>
      'Verknüpfe deinen Bluesky-Account oder verifiziere den Besitz der Domain, um ihn auf deinem Profil anzuzeigen.';

  @override
  String get connectionsEmptyDescriptionDomainOnly =>
      'Verifiziere den Domainbesitz, um sie auf deinem Profil anzuzeigen.';

  @override
  String get connectionsAddBluesky => 'Bluesky';

  @override
  String get connectionsAddDomain => 'Domain';

  @override
  String get connectionsAddBlueskyAriaLabel => 'Bluesky-Verbindung hinzufügen';

  @override
  String get connectionsAddDomainAriaLabel => 'Domain-Verbindung hinzufügen';

  @override
  String get connectionEdit => 'Bearbeiten';

  @override
  String get connectionRemove => 'Entfernen';

  @override
  String get connectionVerifiedLabel => 'Diese Verbindung wurde verifiziert.';

  @override
  String get connectionUnverifiedLabel =>
      'Diese Verbindung wurde nicht verifiziert.';

  @override
  String get connectionAddTitle => 'Verbindung hinzufügen';

  @override
  String get connectionTypeLabel => 'Verbindungstyp';

  @override
  String get connectionHandleLabel => 'Benutzername';

  @override
  String get connectionDomainLabel => 'Domain';

  @override
  String get connectionHandlePlaceholder => 'benutzername.bsky.social';

  @override
  String get connectionDomainPlaceholder => 'example.com';

  @override
  String get connectionAlreadyExists =>
      'Diese Verbindung ist bereits vorhanden.';

  @override
  String get connectionConnectBluesky => 'Mit Bluesky verbinden';

  @override
  String get connectionContinue => 'Weiter';

  @override
  String get connectionVerifyTitle => 'Verbindung verifizieren';

  @override
  String get connectionVerifyInstructions =>
      'Verwende den unten stehenden Eintrag, um den Besitz der Domain nachzuweisen.';

  @override
  String get connectionDnsRecordTitle => 'DNS-TXT-Eintrag';

  @override
  String get connectionDnsHostLabel => 'Host';

  @override
  String get connectionDnsValueLabel => 'Wert';

  @override
  String get connectionCopyHost => 'Host kopieren';

  @override
  String get connectionCopyValue => 'Wert kopieren';

  @override
  String get connectionCopied => 'Kopiert!';

  @override
  String get connectionTokenFileTitle => 'Token-Datei bereitstellen';

  @override
  String get connectionTokenFileDescription =>
      'Lade **fluxer-verification** herunter und lege es in deinem **.well-known**-Ordner ab, damit wir die Domain validieren können.';

  @override
  String get connectionTokenFileDownload => 'fluxer-verification herunterladen';

  @override
  String connectionTokenFileMeta(String dnsUrl) {
    return 'Die Datei enthält das Verifizierungstoken, das wir von **$dnsUrl** abrufen.';
  }

  @override
  String get connectionSaveTokenDialogTitle => 'fluxer-verification speichern';

  @override
  String get connectionVerifyButton => 'Verifizieren';

  @override
  String get connectionBack => 'Zurück';

  @override
  String get connectionEditTitle => 'Verbindung bearbeiten';

  @override
  String get connectionEditDescription =>
      'Wähle aus, wer diese Verbindung in deinem Profil sehen kann.';

  @override
  String get connectionVisibilityEveryone => 'Jeder';

  @override
  String get connectionVisibilityEveryoneDesc =>
      'Allen erlauben, diese Verbindung in deinem Profil zu sehen';

  @override
  String get connectionVisibilityFriends => 'Freunde';

  @override
  String get connectionVisibilityFriendsDesc =>
      'Erlaube deinen Freunden, diese Verbindung zu sehen';

  @override
  String get connectionVisibilityCommunityMembers => 'Community-Mitglieder';

  @override
  String get connectionVisibilityCommunityMembersDesc =>
      'Erlaube Mitgliedern aus deinen Communitys, diese Verbindung zu sehen';

  @override
  String get connectionRemoveTitle => 'Verbindung entfernen';

  @override
  String get connectionRemoveDescription =>
      'Möchtest du diese Verbindung wirklich entfernen? Diese Aktion kann nicht rückgängig gemacht werden.';

  @override
  String get connectionRemoveConfirm => 'Entfernen';

  @override
  String get connectionsLoadError =>
      'Verbindungen konnten nicht geladen werden';

  @override
  String get connectionsReorderError =>
      'Reihenfolge konnte nicht aktualisiert werden';

  @override
  String get connectionInitiateFailed =>
      'Verifizierung konnte nicht gestartet werden. Versuche es erneut.';

  @override
  String get connectionVerifyFailed =>
      'Konnte nicht verifizieren. Überprüfe deinen DNS-Eintrag und versuche es erneut.';

  @override
  String get connectionBlueskyAuthorizeFailed =>
      'Bluesky-Autorisierung konnte nicht gestartet werden.';

  @override
  String get connectionUpdateFailed =>
      'Verbindung konnte nicht aktualisiert werden';

  @override
  String get connectionRemoveFailed =>
      'Verbindung konnte nicht entfernt werden';

  @override
  String get connectionTokenSavedToast => 'fluxer-verification gespeichert';

  @override
  String get connectionTokenSaveFailedToast =>
      'Datei konnte nicht gespeichert werden';

  @override
  String get connectionEnterHandle => 'Gib einen Bluesky-Handle ein.';

  @override
  String get connectionEnterDomain => 'Gib eine Domain ein.';

  @override
  String get connectionsEmptyDescriptionAccounts =>
      'Verknüpfe deine Konten oder bestätige die Inhaberschaft einer Domain, um sie in deinem Profil anzuzeigen.';

  @override
  String connectionsAddProviderAriaLabel(String providerName) {
    return '$providerName-Verknüpfung hinzufügen';
  }

  @override
  String connectionConnectWithProvider(String providerName) {
    return 'Mit $providerName verbinden';
  }

  @override
  String connectionProviderInstructions(String providerName) {
    return '$providerName wird in deinem Browser geöffnet. Melde dich dort an, um dein Konto zu verknüpfen.';
  }

  @override
  String connectionProviderAuthorizeFailed(String providerName) {
    return 'Autorisierung für $providerName konnte nicht gestartet werden.';
  }

  @override
  String get connectionUnavailable => 'Nicht mehr verfügbar';

  @override
  String get lookAndFeelThemeSectionTitle => 'Design';

  @override
  String get lookAndFeelThemeSectionDescription =>
      'Wähle die Systemdarstellung oder eine dunkle, kohlefarbene oder helle Darstellung.';

  @override
  String get lookAndFeelHdrSectionTitle => 'Hoher Dynamikbereich';

  @override
  String get lookAndFeelHdrSectionDescription =>
      'Lege fest, wie HDR-Bilder auf HDR-fähigen Monitoren angezeigt werden.';

  @override
  String get lookAndFeelHdrFullName => 'Voller Dynamikbereich';

  @override
  String get lookAndFeelHdrFullDescription =>
      'HDR-Bilder mit voller Helligkeit und vollem Farbumfang anzeigen.';

  @override
  String get lookAndFeelHdrStandardName => 'Standardbereich';

  @override
  String get lookAndFeelHdrStandardDescription =>
      'HDR-Bilder auf den Standardbereich tonemappen, wodurch die Spitzenhelligkeit reduziert wird.';

  @override
  String get lookAndFeelHdrDisplayModeLabel => 'HDR-Anzeigemodus';

  @override
  String get lookAndFeelThemeDark => 'Dunkles Design';

  @override
  String get lookAndFeelThemeDarkLegacy => 'Dunkles Design (Legacy)';

  @override
  String get lookAndFeelThemeCoal => 'Kohle-Design';

  @override
  String get lookAndFeelThemeLight => 'Helles Design';

  @override
  String get lookAndFeelThemeSystem => 'Systemdesign';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesLabel =>
      'Design auf allen Geräten synchronisieren';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesDescription =>
      'Wenn aktiviert, werden Designänderungen auf allen deinen Geräten synchronisiert. Wenn deaktiviert, verwendet dieses Gerät seine eigene Designeinstellung.';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesSystemDescription =>
      'Das Systemdesign deaktiviert die Synchronisierung automatisch, um deine Systemeinstellungen auf diesem Gerät zu verfolgen.';

  @override
  String get lookAndFeelUseSystemDynamicColorsLabel =>
      'Material-You-Farben verwenden';

  @override
  String get lookAndFeelUseSystemDynamicColorsDescription =>
      'Passe das Design an die Systemfarben deines Geräts an.';

  @override
  String get lookAndFeelThemeSyncFailed =>
      'Das Theme konnte nicht mit deinem Account synchronisiert werden. Bitte versuche es erneut.';

  @override
  String get lookAndFeelThemeColorsTitle => 'Designfarben';

  @override
  String get lookAndFeelThemeColorsConfigureDescription =>
      'Passe einzelne Designfarben für dieses Gerät an.';

  @override
  String lookAndFeelThemeColorsEditingMode(String mode) {
    return '$mode wird bearbeitet';
  }

  @override
  String get lookAndFeelThemeColorsSyncSectionTitle =>
      'Theme-Studio-Synchronisierung';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioLabel =>
      'Farben aus dem Theme Studio verwenden';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioDescription =>
      'Wenn aktiviert, werden Farbänderungen aus dem Theme Studio auf dem Desktop auf diesem Gerät übernommen. Wenn deaktiviert, behält dieses Gerät seine eigenen Farben.';

  @override
  String get lookAndFeelThemeColorsSyncToStudioLabel =>
      'Farbänderungen an das Theme Studio senden';

  @override
  String get lookAndFeelThemeColorsSyncToStudioDescription =>
      'Wenn aktiviert, werden Farben, die du hier änderst, mit dem Theme Studio auf deinen anderen Geräten synchronisiert. Wenn deaktiviert, behält das Theme Studio auf dem Desktop seine eigenen Farben.';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioOffBanner =>
      'Farbänderungen aus dem Theme Studio auf dem Desktop werden auf diesem Gerät nicht übernommen.';

  @override
  String get lookAndFeelThemeColorsEssentialSectionTitle => 'Wichtigste Farben';

  @override
  String get lookAndFeelThemeColorsChatBackgroundWallpaperNote =>
      'Wenn du ein Chat-Hintergrundbild eingestellt hast, ist diese Farbe nicht sichtbar.';

  @override
  String lookAndFeelThemeColorsResetForMode(String mode) {
    return 'Alle Farben für $mode zurücksetzen';
  }

  @override
  String get lookAndFeelThemeColorsResetConfirmTitle =>
      'Designfarben zurücksetzen?';

  @override
  String lookAndFeelThemeColorsResetConfirmBody(String mode) {
    return 'Dadurch werden deine eigenen Farbanpassungen für $mode auf diesem Gerät entfernt.';
  }

  @override
  String get lookAndFeelThemeColorsGroupBrandButtons => 'Marke & Schaltflächen';

  @override
  String get lookAndFeelThemeColorsGroupChatSurfaces => 'Chat & Nachrichten';

  @override
  String get lookAndFeelThemeColorsGroupSidebars =>
      'Seitenleisten & Navigation';

  @override
  String get lookAndFeelThemeColorsGroupText => 'Text';

  @override
  String get lookAndFeelThemeColorsGroupHeaders => 'Kopfzeilen';

  @override
  String get lookAndFeelThemeColorsGroupStatus => 'Status';

  @override
  String get lookAndFeelThemeColorsGroupEmbedsMarkup =>
      'Einbettungen & Erwähnungen';

  @override
  String get lookAndFeelThemeColorsGroupAccentsAlerts => 'Akzente & Hinweise';

  @override
  String get lookAndFeelThemeColorsGroupControls => 'Flächen & Bedienelemente';

  @override
  String get lookAndFeelChatFontScalingTitle =>
      'Skalierung der Chat-Schriftart';

  @override
  String get lookAndFeelChatFontScalingDescription =>
      'Passe die Schriftgröße im Chatbereich an.';

  @override
  String get lookAndFeelChatFontSizeLabel => 'Schriftgröße im Chat';

  @override
  String get lookAndFeelAppZoomTitle => 'App-Zoomstufe';

  @override
  String get lookAndFeelAppZoomDescription =>
      'Zoomstufe der Anwendung anpassen.';

  @override
  String get lookAndFeelChatWallpaperTitle => 'Chat-Hintergrund';

  @override
  String get lookAndFeelChatWallpaperDescription =>
      'Wähle einen Hintergrund für Chats. Dieser bleibt auf diesem Gerät.';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyTooltip =>
      'Diese Einstellung bleibt auf diesem Gerät';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyToast =>
      'Das Chat-Hintergrundbild wird nur auf diesem Gerät gespeichert und nicht mit anderen Geräten synchronisiert.';

  @override
  String get lookAndFeelChatWallpaperDefaultLabel => 'Standard';

  @override
  String get lookAndFeelChatWallpaperCustomLabel => 'Benutzerdefiniertes Bild';

  @override
  String get lookAndFeelChatWallpaperStarfieldLabel => 'Sternenfeld';

  @override
  String lookAndFeelChatWallpaperColorLabel(String id) {
    return 'Farbe $id';
  }

  @override
  String lookAndFeelChatWallpaperGradientLabel(String id) {
    return 'Verlauf $id';
  }

  @override
  String get lookAndFeelChatWallpaperDimLabel => 'Hintergrund abdunkeln';

  @override
  String get lookAndFeelChatWallpaperPickFailed =>
      'Das Bild konnte nicht als Hintergrund festgelegt werden.';

  @override
  String get lookAndFeelMessagesSectionTitle => 'Nachrichten';

  @override
  String get lookAndFeelMessagesSectionDescription =>
      'Wähle aus, wie Nachrichten in Chat-Kanälen angezeigt werden.';

  @override
  String get lookAndFeelMessageGroupSpacingLabel =>
      'Abstand zwischen Nachrichtengruppen';

  @override
  String lookAndFeelMessageGroupSpacingValue(int spacing) {
    return '${spacing}px';
  }

  @override
  String lookAndFeelPixelsAccessibleValue(int value) {
    return '$value Pixel';
  }

  @override
  String get lookAndFeelMessageDisplayModeLabel =>
      'Anzeigemodus für Nachrichten';

  @override
  String get lookAndFeelMessageDisplayComfyName => 'Komfortabel';

  @override
  String get lookAndFeelMessageDisplayComfyDescription =>
      'Großzügiges Layout mit klarer visueller Trennung zwischen Nachrichten.';

  @override
  String get lookAndFeelMessageDisplayDenseName => 'Kompakt';

  @override
  String get lookAndFeelMessageDisplayDenseDescription =>
      'Maximiert die sichtbaren Nachrichten bei minimalem Abstand.';

  @override
  String get lookAndFeelHideUserAvatarsLabel => 'Benutzer-Avatare ausblenden';

  @override
  String get lookAndFeelInterfaceTitle => 'Oberfläche';

  @override
  String get lookAndFeelInterfaceDescription =>
      'Oberflächenelemente und Verhalten anpassen.';

  @override
  String get lookAndFeelChannelTypingIndicatorsTitle =>
      'Tipp-Indikatoren in der Kanalliste';

  @override
  String get lookAndFeelChannelTypingIndicatorsDescription =>
      'Wähle aus, wie Tipp-Indikatoren in der Kanalliste angezeigt werden, wenn jemand in einem Kanal tippt.';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsName =>
      'Tipp-Indikator + Avatare';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsDescription =>
      'Tipp-Indikator mit Benutzer-Avataren in der Kanalliste anzeigen';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyName => 'Nur Tipp-Indikator';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyDescription =>
      'Nur die Tippanzeige ohne Avatare anzeigen';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenName => 'Ausgeblendet';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenDescription =>
      'Tipp-Indikatoren in der Kanalliste nicht anzeigen';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorLabel =>
      'Tippen im ausgewählten Kanal anzeigen';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorDescription =>
      'Wenn deaktiviert (Standard), werden Tipp-Indikatoren nicht im aktuell angezeigten Kanal angezeigt.';

  @override
  String get lookAndFeelTypingIndicatorPreviewChannelName => 'allgemein';

  @override
  String get lookAndFeelKeyboardHintsTitle => 'Tastaturhinweise';

  @override
  String get lookAndFeelKeyboardHintsDescription =>
      'Lege fest, ob Tastaturkürzel-Hinweise in Tooltips angezeigt werden.';

  @override
  String get lookAndFeelHideKeyboardHintsLabel =>
      'Tastaturhinweise in Tooltips ausblenden';

  @override
  String get lookAndFeelHideKeyboardHintsDescription =>
      'Wenn aktiviert, werden Kürzel-Badges in Tooltip-Popups ausgeblendet.';

  @override
  String get lookAndFeelGuildSidebarTitle => 'Server-Seitenleiste';

  @override
  String get lookAndFeelGuildSidebarDescription =>
      'Konfiguriere, wie die Server-Seitenleiste Direktnachrichten anzeigt.';

  @override
  String guildUnavailableOutageTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count Communitys sind aufgrund einer Störung des Fluxkondensators vorübergehend nicht verfügbar.',
      one:
          '1 Community ist aufgrund einer Störung des Fluxkondensators vorübergehend nicht verfügbar.',
    );
    return '$_temp0';
  }

  @override
  String get communityTemporarilyUnavailable =>
      'Community vorübergehend nicht verfügbar';

  @override
  String get guildUnavailableDescription =>
      'Etwas ist schiefgelaufen. Wir arbeiten daran.';

  @override
  String get guildNotFoundTitle =>
      'Das ist nicht die Community, die du suchst.';

  @override
  String get guildNotFoundDescription =>
      'Die gesuchte Community wurde möglicherweise gelöscht oder du hast keinen Zugriff darauf.';

  @override
  String guildStaffOnlyAccessibleNagbar(
    String communityName,
    String productName,
  ) {
    return '$communityName ist derzeit nur für $productName-Mitarbeiter zugänglich';
  }

  @override
  String get guildNavbarTemporarilyUnavailable =>
      'vorübergehend nicht verfügbar';

  @override
  String get lookAndFeelCollapseDMsLabel => 'DMs in Ordner einklappen';

  @override
  String lookAndFeelCollapseDMsDescription(String productName) {
    return 'Wenn aktiviert, werden ungelesene DMs in der Server-Seitenleiste in einem Ordner auf der $productName-Schaltfläche eingeklappt. Klicke auf die $productName-Schaltfläche, während du dich auf der DMs-Seite befindest, um den Ordner ein- oder auszuklappen.';
  }

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelLabel =>
      'Communitys im zuletzt besuchten Kanal öffnen';

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelDescription =>
      'Wenn du auf eine Community tippst, gelangst du direkt zum Kanal, den du dort zuletzt angesehen hast. Wische nach rechts, um die Kanalliste zu sehen.';

  @override
  String get lookAndFeelChannelListSectionTitle => 'Kanalliste';

  @override
  String get lookAndFeelChannelListSectionDescription =>
      'Lege das Verhalten der Ungelesen-Anzeige für stummgeschaltete Kanäle in Kanallisten fest.';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsLabel =>
      'Markierung für ungelesene Nachrichten bei stummgeschalteten Kanälen anzeigen';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsDescription =>
      'Wenn aktiviert, zeigen stummgeschaltete Kanäle einen verblassten ungelesenen Indikator auf der linken Seite an. Erwähnungen erscheinen unabhängig von dieser Einstellung.';

  @override
  String get lookAndFeelActiveNowSectionTitle => 'Jetzt aktiv';

  @override
  String get lookAndFeelActiveNowSectionDescription =>
      'Lege fest, wie „Jetzt aktiv“ in der App angezeigt wird.';

  @override
  String get lookAndFeelShowActiveNowLabel =>
      '„Jetzt aktiv“ auf dem Startbildschirm anzeigen';

  @override
  String get lookAndFeelShowActiveNowDescription =>
      'Zeige „Jetzt aktiv“ auf dem Startbildschirm an, um Freunde zu sehen, die gerade in einem Sprachkanal aktiv sind. Du siehst eine Vorschau, den Kanal-Kontext, wer bereits da ist und eine schnelle Möglichkeit, beizutreten.';

  @override
  String get lookAndFeelFavoritesSectionTitle => 'Favoriten';

  @override
  String get lookAndFeelFavoritesSectionDescription =>
      'Lege die Sichtbarkeit von Favoriten in der gesamten App fest.';

  @override
  String get lookAndFeelEnableFavoritesLabel => 'Favoriten aktivieren';

  @override
  String get lookAndFeelEnableFavoritesDescription =>
      'Wenn aktiviert, kannst du Kanäle zu Favoriten hinzufügen und sie werden im Abschnitt „Favoriten“ angezeigt. Wenn deaktiviert, werden alle favoritenbezogenen UI-Elemente (Schaltflächen, Menüpunkte) ausgeblendet. Deine vorhandenen Favoriten bleiben erhalten.';

  @override
  String get favoritesTitle => 'Favoriten';

  @override
  String get favoritesEmptyTitle => 'Noch keine Favoriten';

  @override
  String get favoritesEmptyDescription =>
      'Markiere Kanäle im Chat-Header, um sie hier zu behalten.';

  @override
  String get favoritesWelcomeTitle => 'Willkommen bei Favoriten';

  @override
  String get favoritesWelcomeDescription =>
      'Dein persönlicher Bereich für schnellen Zugriff auf deine Lieblingskanäle, DMs und Gruppen. Tippe auf den Stern bei einem beliebigen Kanal, um ihn hier hinzuzufügen.';

  @override
  String get favoritesWelcomeTip =>
      'Nichts für dich? Du kannst es jederzeit deaktivieren.';

  @override
  String get favoritesDisableButton => 'Favoriten deaktivieren';

  @override
  String get favoritesAddedToast => 'Zu Favoriten hinzugefügt';

  @override
  String get favoritesRemovedToast => 'Aus Favoriten entfernt';

  @override
  String get favoritesHiddenToast => 'Favoriten ausgeblendet';

  @override
  String get favoritesMute => 'Favoriten stummschalten';

  @override
  String get favoritesUnmute => 'Stummschaltung der Favoriten aufheben';

  @override
  String get favoritesHeaderMenu => 'Favoriten-Menü';

  @override
  String get favoritesCreateCategory => 'Kategorie erstellen';

  @override
  String get favoritesCategoryNameLabel => 'Kategoriename';

  @override
  String get favoritesHideMutedChannels => 'Stummgeschaltete Kanäle ausblenden';

  @override
  String get favoritesShowMutedChannels => 'Stummgeschaltete Kanäle anzeigen';

  @override
  String get favoritesSetNickname => 'Anzeigename festlegen';

  @override
  String get favoritesNicknameLabel => 'Spitzname';

  @override
  String get favoritesSaveNickname => 'Anzeigename speichern';

  @override
  String get favoritesMoveToCategory => 'In Kategorie verschieben';

  @override
  String get favoritesUncategorized => 'Nicht kategorisiert';

  @override
  String get favoritesOtherCategory => 'Sonstiges';

  @override
  String get favoritesRemoveFromFavorites => 'Aus Favoriten entfernen';

  @override
  String get favoritesAddToFavorites => 'Zu Favoriten hinzufügen';

  @override
  String get favoritesAddToSavedMedia =>
      'Zu \"Gespeicherte Medien\" hinzufügen';

  @override
  String get favoritesRemoveFromSavedMedia =>
      'Aus den gespeicherten Medien entfernen';

  @override
  String get favoritesAddToUrlOnlyGifFavorites =>
      'Zu den URL-basierten GIF-Favoriten hinzufügen';

  @override
  String get favoritesRemoveFromUrlOnlyGifFavorites =>
      'Aus der Liste der per URL gespeicherten GIFs entfernen';

  @override
  String get savedMediaAddTitle => 'Zu \"Gespeicherte Medien\" hinzufügen';

  @override
  String get savedMediaFormNameLabel => 'Name';

  @override
  String get savedMediaFormNameHint => 'Meine tollen Medien';

  @override
  String get savedMediaFormAltTextLabel => 'Alternativtext';

  @override
  String get savedMediaFormAltTextHint => 'Medien beschreiben';

  @override
  String get savedMediaFormTagsLabel => 'Tags';

  @override
  String get savedMediaFormTagsHint => 'lustig, Reaktion, Arbeit';

  @override
  String get savedMediaSaveError =>
      'Gespeicherte Medien konnten nicht aktualisiert werden.';

  @override
  String get savedMediaNameRequired => 'Name ist erforderlich.';

  @override
  String get savedMediaEdit => 'Bearbeiten';

  @override
  String get savedMediaEditTitle => 'Gespeicherte Medien bearbeiten';

  @override
  String get savedMediaDeleteTitle => 'Gespeicherte Medien löschen';

  @override
  String savedMediaDeleteConfirm(String name) {
    return '„$name“ aus deinen gespeicherten Medien entfernen?';
  }

  @override
  String get savedMediaDeleteFailed =>
      'Gespeicherte Medien konnten nicht gelöscht werden.';

  @override
  String get savedMediaSearchHint => 'Gespeicherte Medien suchen';

  @override
  String get savedMediaUnavailableTitle =>
      'Gespeicherte Medien nicht verfügbar';

  @override
  String get savedMediaUnavailableBody => 'Versuch es später noch einmal.';

  @override
  String get savedMediaEmptyTitle => 'Keine gespeicherten Medien';

  @override
  String get savedMediaEmptyBody =>
      'Speichere Medien aus Nachrichten, um sie hier zu sehen.';

  @override
  String get savedMediaNoResultsTitle => 'Keine Ergebnisse';

  @override
  String get savedMediaNoResultsBody =>
      'Versuche es mit einem anderen Suchbegriff oder Filter.';

  @override
  String get savedMediaFilterAll => 'Alle';

  @override
  String get savedMediaFilterImages => 'Bilder';

  @override
  String get savedMediaFilterVideos => 'Videos';

  @override
  String get savedMediaFilterAudio => 'Audio';

  @override
  String get savedMediaFilterGifs => 'GIFs';

  @override
  String get savedMediaGifBadge => 'GIF';

  @override
  String get gifFavoriteFirstTimeTitle =>
      'Wie sollen wir deine GIF-Favoriten speichern?';

  @override
  String get gifFavoriteFirstTimeDescription =>
      'Du kannst markierte GIFs als Favoriten nur mit URL speichern oder sie in deine gespeicherten Medien hochladen. Wähle die Option, die am besten zu deiner Nutzung passt. Du kannst dies jederzeit in Einstellungen > Erweitert > Medien ändern.';

  @override
  String get gifFavoriteFirstTimeUrlOnlyDetails =>
      'URL-Favoriten (Standard): synchronisiert über deine Geräte, kein Upload, zählt nicht zum gespeicherten Speicherplatz. Die Originalmedien können verschwinden, wenn der Host sie entfernt.';

  @override
  String get gifFavoriteFirstTimeSavedMediaDetails =>
      'Gespeicherte Medien: hochgeladen, tagbar, durchsuchbar und persistent, aber sie zählen zu deinem Limit für gespeicherte Medien.';

  @override
  String get gifFavoriteFirstTimeHint => 'Wir fragen nur einmal.';

  @override
  String get gifFavoriteFirstTimeUseUrlOnly => 'Nur URL verwenden (empfohlen)';

  @override
  String get gifFavoriteFirstTimeUseSavedMedia =>
      'Gespeicherte Medien verwenden';

  @override
  String get favoritesHideConfirmTitle => 'Favoriten ausblenden';

  @override
  String get favoritesHideConfirmDescription =>
      'Dies blendet alle Favoriten-bezogenen UI-Elemente aus, einschließlich Schaltflächen und Menüpunkte. Deine vorhandenen Favoriten bleiben erhalten und können jederzeit unter Einstellungen > Erweitert > Darstellung wieder aktiviert werden.';

  @override
  String get favoritesDirectMessageSubtitle => 'Direktnachricht';

  @override
  String get messagesMediaDisplayGroupTitle => 'Anzeige';

  @override
  String get messagesMediaDisplayGroupDescription =>
      'Lege fest, wie Nachrichten, Medien und andere Inhalte angezeigt werden.';

  @override
  String get messagesMediaMediaGroupTitle => 'Medien';

  @override
  String get messagesMediaMediaGroupDescription =>
      'Passe Medien-Größen und Schaltflächen an.';

  @override
  String get messagesMediaInputGroupTitle => 'Eingabe';

  @override
  String get messagesMediaInputGroupDescription =>
      'Passe die Einstellungen für die Nachrichteneingabe an.';

  @override
  String get messagesMediaSidebarGroupTitle => 'Seitenleiste';

  @override
  String get messagesMediaSidebarGroupDescription =>
      'Konfiguriere, wie die Community-Seitenleiste angezeigt wird.';

  @override
  String get messagesMediaDefaultHideMutedChannelsLabel =>
      'Stummgeschaltete Kanäle standardmäßig ausblenden';

  @override
  String get messagesMediaDefaultHideMutedChannelsDescription =>
      'Blendet stummgeschaltete Kanäle in der Seitenleiste automatisch aus, wenn du neuen Communitys beitrittst';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableTitle =>
      'Stummgeschaltete Kanäle standardmäßig ausblenden?';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableDescription =>
      'In neuen Communitys, denen du beitrittst, werden stummgeschaltete Kanäle automatisch ausgeblendet. Möchtest du diese Einstellung auch auf alle deine bestehenden Communitys anwenden?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableTitle =>
      'Stummgeschaltete Kanäle nicht mehr standardmäßig ausblenden?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableDescription =>
      'In neuen Communitys, denen du beitrittst, werden stummgeschaltete Kanäle nicht mehr automatisch ausgeblendet. Möchtest du stummgeschaltete Kanäle auch in all deinen bestehenden Communitys anzeigen?';

  @override
  String get messagesMediaDefaultHideMutedChannelsApplyAllAction =>
      'Auf alle Communitys anwenden';

  @override
  String get messagesMediaDefaultHideMutedChannelsShowAllAction =>
      'In allen Communitys anzeigen';

  @override
  String get messagesMediaDefaultHideMutedChannelsNewOnlyAction =>
      'Nur neue Communitys';

  @override
  String get messagesMediaDisplaySectionTitle => 'Medienanzeige';

  @override
  String get messagesMediaDisplaySectionDescription =>
      'Lege fest, wie Bilder, Videos und andere Medien angezeigt werden. Alle Medien werden in der Größe angepasst und konvertiert. Extrem große Dateien, die nicht in eine Vorschau komprimiert werden können, werden unabhängig von diesen Einstellungen nicht eingebettet.';

  @override
  String get messagesMediaDisplayInlineEmbedLabel =>
      'Wenn als Links zum Chat gepostet';

  @override
  String messagesMediaDisplayInlineAttachmentLabel(String productName) {
    return 'Beim direkten Hochladen zu $productName';
  }

  @override
  String get messagesMediaLinkPreviewsSectionTitle => 'Link-Vorschauen';

  @override
  String get messagesMediaLinkPreviewsSectionDescription =>
      'Lege fest, wie Website-Links im Chat in der Vorschau angezeigt werden';

  @override
  String get messagesMediaLinkPreviewsToggleLabel =>
      'Einbettungen und Website-Vorschauen anzeigen';

  @override
  String get messagesMediaReactionsSectionTitle => 'Reaktionen';

  @override
  String get messagesMediaReactionsSectionDescription =>
      'Emoji-Reaktionen auf Nachrichten konfigurieren';

  @override
  String get messagesMediaReactionsToggleLabel =>
      'Emoji-Reaktionen in Nachrichten anzeigen';

  @override
  String get messagesMediaSpoilersSectionTitle => 'Spoiler-Inhalt';

  @override
  String get messagesMediaSpoilersSectionDescription =>
      'Steuern, wie Spoiler-Inhalt angezeigt wird';

  @override
  String get messagesMediaSpoilersRadioLabel => 'Spoiler-Inhalt anzeigen';

  @override
  String get messagesMediaSpoilersOnClickName => 'Beim Klicken';

  @override
  String get messagesMediaSpoilersOnClickDescription =>
      'Spoiler-Inhalt beim Antippen anzeigen';

  @override
  String get messagesMediaSpoilersIfModeratorName =>
      'In Kanälen, die ich moderiere';

  @override
  String get messagesMediaSpoilersIfModeratorDescription =>
      'Spoiler-Inhalt immer in Kanälen anzeigen, in denen du die Berechtigung „Nachrichten verwalten“ hast';

  @override
  String get messagesMediaSpoilersAlwaysName => 'Immer';

  @override
  String get messagesMediaSpoilersAlwaysDescription =>
      'Spoiler-Inhalte immer anzeigen';

  @override
  String get messagesMediaSizeSectionTitle => 'Medien-Größen-Einstellungen';

  @override
  String get messagesMediaSizeSectionDescription =>
      'Passe die maximale Anzeigegröße für eingebettete und angehängte Medien an. Kleinere Größen verbrauchen weniger Speicherplatz, während größere Größen mehr Details anzeigen.';

  @override
  String get messagesMediaSizeEmbedLabel => 'Medien aus Links (Embeds)';

  @override
  String get messagesMediaSizeAttachmentLabel => 'Hochgeladene Anhänge';

  @override
  String get messagesMediaSizeCompactName => 'Kompakt (400x300)';

  @override
  String get messagesMediaSizeCompactDescription => 'Kleinere Mediengröße';

  @override
  String get messagesMediaSizeComfortableName => 'Bequem (550x400)';

  @override
  String get messagesMediaSizeComfortableDescription =>
      'Größere Mediengröße mit mehr Details';

  @override
  String get messagesMediaGifsSectionTitle => 'GIF-Verhalten';

  @override
  String get messagesMediaGifsSectionDescription =>
      'Steuern, wie GIFs in den Chat eingefügt werden';

  @override
  String get messagesMediaGifsAutoSendLabel =>
      'GIFs nach Auswahl automatisch senden';

  @override
  String get messagesMediaCameraUploadsSectionTitle => 'Kamera-Uploads';

  @override
  String get messagesMediaCameraUploadsSectionDescription =>
      'Wähle aus, ob Fotos und Videos, die mit der In-App-Kamera aufgenommen werden, auf deinem Gerät gespeichert werden sollen';

  @override
  String get messagesMediaCameraUploadsSaveToDeviceLabel =>
      'Auf Gerät speichern';

  @override
  String get messagesMediaAutocompleteSectionTitle =>
      'Ausdruck-Autovervollständigung (Doppelpunkt-Autovervollständigung)';

  @override
  String get messagesMediaAutocompleteSectionDescription =>
      'Steuern Sie, was in der Ausdruck-Autovervollständigung angezeigt wird, wenn Sie einen Doppelpunkt eingeben. Passen Sie an, welche Vorschläge angezeigt werden, um Ihren Vorlieben zu entsprechen.';

  @override
  String get messagesMediaAutocompleteDefaultEmojisLabel =>
      'Standard-Emojis in der Ausdrucksvervollständigung anzeigen';

  @override
  String get messagesMediaAutocompleteCustomEmojisLabel =>
      'Eigene Emojis in der Ausdrucksvervollständigung anzeigen';

  @override
  String get messagesMediaAutocompleteStickersLabel =>
      'Sticker in der Ausdrucks-Autovervollständigung anzeigen';

  @override
  String get messagesMediaAutocompleteSavedMediaLabel =>
      'Gespeicherte Medien in der Ausdrucksvervollständigung anzeigen';

  @override
  String get accessibilitySaturationTitle => 'Sättigung';

  @override
  String get accessibilityVisualGroupTitle => 'Visuell';

  @override
  String get accessibilityAlwaysUnderlineLinksLabel =>
      'Links immer unterstreichen';

  @override
  String get accessibilityShowAltTextOnImagesLabel =>
      'Alternativtext bei Bildern anzeigen';

  @override
  String get accessibilityShowAltTextOnImagesDescription =>
      'Alternativtext unter Bildern anzeigen, wenn verfügbar.';

  @override
  String get accessibilityDimStrikethroughTextLabel =>
      'Durchgestrichenen Text abdunkeln';

  @override
  String get accessibilityDmMessagePreviewGroupTitle =>
      'DM-Nachrichtenvorschauen';

  @override
  String get accessibilityDmMessagePreviewModeLabel =>
      'Modus für DM-Nachrichtenvorschauen';

  @override
  String get accessibilityDmMessagePreviewAllName => 'Alle Nachrichten';

  @override
  String get accessibilityDmMessagePreviewAllDescription =>
      'Nachrichtenvorschauen für alle DMs anzeigen';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyName =>
      'Nur ungelesene DMs';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyDescription =>
      'Nachrichtenvorschauen nur für DMs mit ungelesenen Nachrichten anzeigen';

  @override
  String get accessibilityDmMessagePreviewNoneName => 'Keine';

  @override
  String get accessibilityDmMessagePreviewNoneDescription =>
      'Keine Nachrichtenvorschauen in der DM-Liste anzeigen';

  @override
  String get accessibilityScreenReaderGroupTitle => 'Bildschirmleser';

  @override
  String accessibilityScreenReaderGroupDescription(String productName) {
    return 'Steuere, wie $productName mit Screenreadern funktioniert.';
  }

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesLabel =>
      'Neue Nachrichten ankündigen';

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesDescription =>
      'Bildschirmleser neue Nachrichten ankündigen lassen, sobald sie im geöffneten Kanal eingehen. Benachrichtigungstöne sind davon nicht betroffen.';

  @override
  String get accessibilityTtsGroupTitle => 'Text-to-Speech';

  @override
  String get accessibilityTtsGroupDescription =>
      'Wähle eine Geschwindigkeit für den vorgelesenen Text aus.';

  @override
  String get accessibilityTtsSpeechPlaybackSpeedLabel =>
      'Wiedergabegeschwindigkeit für Sprache';

  @override
  String get accessibilityTtsPlaySampleLabel => 'Beispiel abspielen';

  @override
  String get accessibilityTtsSilenceSampleLabel => 'Beispiel stummschalten';

  @override
  String get accessibilityPreviewButtonLabel => 'Vorschau-Button';

  @override
  String accessibilityPreviewLinksMessage(String linkPreviewExampleUrl) {
    return 'So werden Links angezeigt: $linkPreviewExampleUrl';
  }

  @override
  String get accessibilityPreviewUserName => 'Vorschau-Benutzer';

  @override
  String get accessibilityKeyboardGroupTitle => 'Tastatur';

  @override
  String get accessibilityShowTextareaFocusRingLabel =>
      'Fokusring im Texteingabefeld anzeigen';

  @override
  String get accessibilityEscapeExitsKeyboardModeLabel =>
      'Escape-Taste beendet den Tastaturmodus';

  @override
  String get accessibilityShowContextMenuShortcutsLabel =>
      'Tastenkombinationen im Kontextmenü anzeigen';

  @override
  String get accessibilityConfirmBeforeStartingCallsLabel =>
      'Vor Anrufen bestätigen';

  @override
  String get accessibilityAnimationGroupTitle => 'Animation';

  @override
  String get accessibilityReducedMotionActiveNote =>
      'Reduzierte Bewegung ist aktiviert, daher sind Inhaltsanimationen standardmäßig pausiert. Du kannst sie aber jederzeit wieder aktivieren, um sie abzuspielen.';

  @override
  String get accessibilityPlayAnimatedEmojisLabel =>
      'Animierte Emojis abspielen';

  @override
  String get accessibilityAutoPlayGifsMobileLabel =>
      'GIFs automatisch abspielen';

  @override
  String accessibilityAutoPlayGifsDesktopLabel(String productName) {
    return 'GIFs automatisch abspielen, wenn $productName fokussiert ist';
  }

  @override
  String get accessibilityPlayingDespiteReducedMotion =>
      'Wird trotz reduzierter Bewegung wiedergegeben.';

  @override
  String get accessibilityPausedEmojiByReducedMotion =>
      'Angehalten durch reduzierte Bewegung. Einschalten, um animierte Emojis weiterhin abzuspielen.';

  @override
  String get accessibilityPausedGifByReducedMotion =>
      'Angehalten durch reduzierte Bewegung. Einschalten, damit GIFs weiter abgespielt werden.';

  @override
  String get accessibilityStickerAnimationsTitle => 'Sticker-Animationen';

  @override
  String get accessibilityStickerAnimationPreferenceLabel =>
      'Sticker-Animationseinstellungen';

  @override
  String get accessibilityStickerAlwaysAnimateName => 'Immer animieren';

  @override
  String get accessibilityStickerAlwaysAnimateDescription =>
      'Sticker werden immer animiert';

  @override
  String get accessibilityStickerAnimateOnInteractionName =>
      'Animation bei Interaktion';

  @override
  String get accessibilityStickerAnimateOnPressDescription =>
      'Sticker werden animiert, wenn du sie antippst';

  @override
  String get accessibilityStickerAnimateOnHoverDescription =>
      'Sticker werden animiert, wenn du mit der Maus darüberfährst oder mit ihnen interagierst';

  @override
  String get accessibilityStickerNeverAnimateName => 'Nie animieren';

  @override
  String get accessibilityStickerNeverAnimateDescription =>
      'Sticker werden nie animiert';

  @override
  String get accessibilityStickersAlwaysDespiteReducedMotion =>
      'Immer animiert, obwohl Bewegung reduziert ist.';

  @override
  String get accessibilityStickersReducedMotionHint =>
      'Bei reduzierter Bewegung werden Sticker nur bei Interaktion animiert. Wähle „Immer animieren“, um dies zu überschreiben.';

  @override
  String get accessibilityStickersDefaultsOnMobile =>
      'Standardmäßig werden Animationen auf Mobilgeräten bei Interaktion abgespielt, um Akkulaufzeit zu sparen.';

  @override
  String get accessibilityMotionGroupTitle => 'Bewegung';

  @override
  String get accessibilitySyncReducedMotionWithSystemLabel =>
      'Reduzierte Bewegung mit Systemeinstellungen synchronisieren';

  @override
  String get accessibilitySyncReducedMotionWithSystemDescription =>
      'Verwende die Einstellung für reduzierte Bewegung dieses Geräts oder passe sie unten an.';

  @override
  String get accessibilityReducedMotionOverrideLabel => 'Bewegung reduzieren';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedLabel =>
      'Auch ohne Fokus vollständig interaktiv bleiben';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedDescription =>
      'Hover-Effekte und Nachrichtenaktions-Schaltflächen aktiv halten, auch wenn das Fenster nicht fokussiert ist.';

  @override
  String get accessibilityReducedMotionOverrideSyncedDescription =>
      'Deaktiviert Animationen und Übergänge. Derzeit über deine Systemeinstellungen gesteuert.';

  @override
  String get accessibilityReducedMotionOverrideManualDescription =>
      'Animationen und Übergänge in der App deaktivieren.';

  @override
  String get accessibilityReducedMotionAnimationTabHint =>
      'Animierte Emojis, GIFs und Sticker bleiben im Tab „Animation“ unter deiner Kontrolle.';

  @override
  String get accessibilityConfirmStartCallTitle => 'Anruf starten?';

  @override
  String get accessibilityConfirmStartCallDescription =>
      'Möchtest du diesen Anruf wirklich starten?';

  @override
  String get accessibilityConfirmStartCallConfirmLabel => 'Anruf starten';

  @override
  String get accessibilityTtsSampleDescription =>
      'Höre den Beispielsatz in der von dir gewählten Geschwindigkeit.';

  @override
  String get accessibilityTtsSampleText =>
      'Doc, ich komme aus der Zukunft. Ich bin in einer Zeitmaschine hierhergekommen, die du erfunden hast. Jetzt brauche ich deine Hilfe, um zurück ins Jahr 1985 zu gelangen.';

  @override
  String get accessibilityTtsUnsupportedDescription =>
      'Sprachsynthese ist auf diesem Gerät nicht verfügbar.';

  @override
  String get accessibilityTtsPlaybackFailedDescription =>
      'Sprachwiedergabe fehlgeschlagen. Versuche es noch einmal oder prüfe, ob die Audioausgabe funktioniert.';

  @override
  String get ttsSubstitutionUnknownUser => 'unbekannter Nutzer';

  @override
  String get ttsSubstitutionUnknownRole => 'unbekannte Rolle';

  @override
  String get ttsSubstitutionUnknownChannel => 'unbekannter Kanal';

  @override
  String get ttsSubstitutionCodeBlock => 'Codeblock';

  @override
  String get ttsSubstitutionSpoiler => 'Spoiler';

  @override
  String ttsSubstitutionEmoji(String emojiName) {
    return 'Emoji \"$emojiName\"';
  }

  @override
  String ttsSubstitutionSlashCommand(String commandName) {
    return 'Slash $commandName';
  }

  @override
  String ttsAuthorSaid(String authorName, String formatted) {
    return '$authorName sagte: $formatted';
  }

  @override
  String ttsReplyingToSaid(
    String replyAuthorName,
    String authorName,
    String formatted,
  ) {
    return 'Antwort auf $replyAuthorName: $authorName sagte: $formatted';
  }

  @override
  String ttsAuthorDescription(String authorName, String description) {
    return '$authorName von $description';
  }

  @override
  String get ttsSentSticker => 'hat einen Sticker gesendet';

  @override
  String get ttsSentAttachment => 'hat einen Anhang gesendet';

  @override
  String ttsSentAttachments(int count) {
    return '$count Anhänge gesendet';
  }

  @override
  String get ttsSentEmbed => 'hat eine Einbettung gesendet';

  @override
  String messageScreenReaderAnnouncement(String author, String summary) {
    return '$author hat $summary gesendet';
  }

  @override
  String get dmListSentAnAttachment => 'Hat einen Anhang gesendet';

  @override
  String systemPreviewPinnedMessage(String username) {
    return '$username hat eine Nachricht in diesem Kanal angepinnt.';
  }

  @override
  String systemPreviewAddedToGroup(String username, String userName) {
    return '$username hat $userName zur Gruppe hinzugefügt.';
  }

  @override
  String systemPreviewAddedSomeoneToGroup(String username) {
    return '$username hat jemanden zur Gruppe hinzugefügt.';
  }

  @override
  String systemPreviewHasLeftGroup(String username) {
    return '$username hat die Gruppe verlassen.';
  }

  @override
  String systemPreviewRemovedFromGroup(String username, String userName) {
    return '$username hat $userName aus der Gruppe entfernt.';
  }

  @override
  String systemPreviewRemovedSomeoneFromGroup(String username) {
    return '$username hat jemanden aus der Gruppe entfernt.';
  }

  @override
  String systemPreviewChangedChannelNameTo(String username, String newName) {
    return '$username hat den Kanalnamen in „$newName“ geändert.';
  }

  @override
  String systemPreviewChangedChannelName(String username) {
    return '$username hat den Kanalnamen geändert.';
  }

  @override
  String systemPreviewChangedChannelIcon(String username) {
    return '$username hat das Kanalbild geändert.';
  }

  @override
  String systemPreviewStartedCall(String username) {
    return '$username hat einen Anruf gestartet.';
  }

  @override
  String get systemCallJoinTheCall => 'Anruf beitreten';

  @override
  String systemCallStartedThatLasted(String username, String duration) {
    return '$username hat einen Anruf gestartet, der $duration dauerte.';
  }

  @override
  String systemCallMissedWithDuration(String username, String duration) {
    return 'Du hast einen Anruf von $username verpasst, der $duration dauerte.';
  }

  @override
  String systemCallMissed(String username) {
    return 'Du hast einen Anruf von $username verpasst.';
  }

  @override
  String get systemCallDurationFewSeconds => 'ein paar Sekunden';

  @override
  String get systemCallDurationMinute => 'eine Minute';

  @override
  String get systemCallDurationOneYear => '1 Jahr';

  @override
  String get systemCallDurationOneMonth => '1 Monat';

  @override
  String get systemCallDurationOneWeek => '1 Woche';

  @override
  String get systemCallDurationOneDay => '1 Tag';

  @override
  String get systemCallDurationOneHour => '1 Stunde';

  @override
  String systemCallDurationYears(int count) {
    return '$count Jahre';
  }

  @override
  String systemCallDurationMonths(int count) {
    return '$count Monate';
  }

  @override
  String systemCallDurationWeeks(int count) {
    return '$count Wochen';
  }

  @override
  String systemCallDurationDays(int count) {
    return '$count Tage';
  }

  @override
  String systemCallDurationHours(int count) {
    return '$count Stunden';
  }

  @override
  String systemCallDurationMinutes(int count) {
    return '$count Minuten';
  }

  @override
  String systemUnknownMessage(String productName) {
    return 'Aktualisiere $productName, um diese Nachricht anzuzeigen.';
  }

  @override
  String get voiceConnectionConfirmTitle => 'Sprachverbindung bestätigen';

  @override
  String voiceConnectionConfirmDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Du bist bereits von $count anderen Geräten mit diesem Sprachkanal verbunden. Was möchtest du tun?',
      one:
          'Du bist bereits von 1 anderen Gerät mit diesem Sprachkanal verbunden. Was möchtest du tun?',
    );
    return '$_temp0';
  }

  @override
  String voiceConnectionConfirmLimitDescription(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other:
          'Du nutzt bereits alle $limit erlaubten Verbindungen für diesen Sprachkanal. Wechsle auf dieses Gerät oder brich ab.',
      one:
          'Du nutzt bereits die einzige erlaubte Verbindung für diesen Sprachkanal. Wechsle auf dieses Gerät oder brich ab.',
    );
    return '$_temp0';
  }

  @override
  String get voiceConnectionConfirmSwitch => 'Auf dieses Gerät wechseln';

  @override
  String get voiceConnectionConfirmJustJoin =>
      'Einfach beitreten (andere Verbindungen beibehalten)';

  @override
  String get voiceConnectionConfirmDoNothing =>
      'Nichts tun, ich möchte nicht beitreten';

  @override
  String get voiceJoinFailedTitle => 'Konnte Stimme nicht beitreten';

  @override
  String get voiceMultiDeviceDisconnectFailed =>
      'Deine anderen Geräte konnten nicht getrennt werden. Versuche es gleich noch einmal.';

  @override
  String get voiceChannelJoin => 'Sprachkanal beitreten';

  @override
  String get voiceCallJoin => 'Anruf beitreten';

  @override
  String get voiceChannelJoinConnect => 'Mit Sprachchat verbinden';

  @override
  String get voiceChannelNoConnectPermission =>
      'Du hast keine Berechtigung, diesem Sprachkanal beizutreten';

  @override
  String get voiceChannelE2eeEncrypted =>
      'Mikrofon-, Kamera- und Bildschirmfreigabeinhalte sind Ende-zu-Ende-verschlüsselt.';

  @override
  String get voiceCallE2eeEncrypted =>
      'Mikrofon-, Kamera- und Bildschirmfreigabeinhalte sind Ende-zu-Ende-verschlüsselt.';

  @override
  String get voiceChannelE2eeBroken =>
      'Die Ende-zu-Ende-Verschlüsselung ist nicht verfügbar, da ein nicht unterstützter Teilnehmer in diesem Sprachkanal ist.';

  @override
  String get voiceCallE2eeBroken =>
      'Die Ende-zu-Ende-Verschlüsselung ist nicht verfügbar, da ein nicht unterstützter Teilnehmer in diesem Anruf ist.';

  @override
  String get voiceE2eeUpdateRequired =>
      'Dieser Client muss aktualisiert werden, bevor er diesem verschlüsselten Anruf beitritt.';

  @override
  String get voiceMicPublishFailedStayConnected =>
      'Dein Mikrofon konnte nicht gestartet werden. Du bist noch im Anruf.';

  @override
  String get voiceChannelStatusConnecting => 'Verbindung wird hergestellt …';

  @override
  String get voiceParticipantTooltipMobileDevice => 'Mobilgerät';

  @override
  String get voiceParticipantTooltipDesktopDevice => 'Desktop-Gerät';

  @override
  String get voiceParticipantTooltipCommunityMuted =>
      'Von der Community stummgeschaltet';

  @override
  String get voiceParticipantTooltipMuted => 'Stummgeschaltet';

  @override
  String get voiceParticipantTooltipCommunityDeafened =>
      'Von der Community taubgeschaltet';

  @override
  String get voiceParticipantTooltipDeafened => 'Ton ausgeschaltet';

  @override
  String voiceParticipantTooltipConnection(String connectionId) {
    return 'Verbindung: $connectionId';
  }

  @override
  String voiceChannelParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Teilnehmer',
      one: '1 Teilnehmer',
    );
    return '$_temp0';
  }

  @override
  String get voiceChannelLeave => 'Verlassen';

  @override
  String get voiceControlMute => 'Stummschalten';

  @override
  String get voiceControlUnmute => 'Stummschaltung aufheben';

  @override
  String get voiceControlDeafen => 'Ton ausschalten';

  @override
  String get voiceControlUndeafen => 'Ton einschalten';

  @override
  String get voiceControlVideo => 'Video';

  @override
  String get voiceControlMoreOptions => 'Weitere Optionen';

  @override
  String get voiceControlInputSettings => 'Eingabeeinstellungen';

  @override
  String get voiceControlOutputSettings => 'Ausgabeeinstellungen';

  @override
  String get voiceControlCameraSettings => 'Kameraeinstellungen';

  @override
  String get voiceControlScreenShareSettings =>
      'Bildschirmfreigabe-Einstellungen';

  @override
  String get voiceControlStartScreenShare => 'Bildschirm teilen';

  @override
  String get voiceControlStopScreenShare => 'Freigabe beenden';

  @override
  String get voiceControlFlipCamera => 'Kamera wechseln';

  @override
  String get voiceControlScreenShare => 'Bildschirm teilen';

  @override
  String get voiceScreenShareNotificationText => 'Bildschirm wird geteilt.';

  @override
  String get voiceControlDisconnect => 'Trennen';

  @override
  String get voiceInChat => 'Im Sprachchat';

  @override
  String get voiceConnectionFailed => 'Verbindung fehlgeschlagen';

  @override
  String get voiceConnectionRetry => 'Erneut versuchen';

  @override
  String get voiceConnectionDismiss => 'Schließen';

  @override
  String get voiceCallControlsSheetLabel => 'Anrufsteuerung';

  @override
  String get voiceCallBarOpenCallHint => 'Öffnet den Anruf';

  @override
  String get voiceParticipantSpeaking => 'Spricht';

  @override
  String get voiceParticipantOptionsAction => 'Teilnehmeroptionen';

  @override
  String voiceParticipantOtherDevicesLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weitere Geräte anzeigen',
      one: '1 weiteres Gerät anzeigen',
    );
    return '$_temp0';
  }

  @override
  String voiceParticipantOptionsFor(String name) {
    return 'Teilnehmeroptionen für $name';
  }

  @override
  String get voiceParticipantCollapseDevices => 'Geräte einklappen';

  @override
  String get voiceFocusShowMembers => 'Mitglieder anzeigen';

  @override
  String get voiceFocusHideMembers => 'Mitglieder ausblenden';

  @override
  String get voiceFocusResizeMembersRow => 'Größe der Mitgliederleiste ändern';

  @override
  String get voicePipReturnToCallLabel => 'Zum Anruf zurückkehren';

  @override
  String voiceAnnounceUserJoined(String name) {
    return '$name ist beigetreten';
  }

  @override
  String voiceAnnounceUserLeft(String name) {
    return '$name hat den Anruf verlassen';
  }

  @override
  String voiceAnnounceUsersJoined(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Personen sind beigetreten',
      one: '1 Person ist beigetreten',
    );
    return '$_temp0';
  }

  @override
  String voiceAnnounceUsersLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Personen haben den Anruf verlassen',
      one: '1 Person hat den Anruf verlassen',
    );
    return '$_temp0';
  }

  @override
  String get voiceAnnounceSomeone => 'Jemand';

  @override
  String get voiceAnnounceConnected => 'Mit Sprachkanal verbunden';

  @override
  String get voiceAnnounceReconnecting =>
      'Sprachverbindung wird wiederhergestellt';

  @override
  String get voiceAnnounceReconnected => 'Sprachverbindung wiederhergestellt';

  @override
  String get voiceAnnounceDisconnected => 'Sprachverbindung getrennt';

  @override
  String get voiceAnnounceMoved => 'Jetzt in einem anderen Sprachkanal';

  @override
  String get voiceAnnounceServerMuted =>
      'Ein Moderator hat dich stummgeschaltet';

  @override
  String get voiceAnnounceServerUnmuted =>
      'Ein Moderator hat deine Stummschaltung aufgehoben';

  @override
  String get voiceAnnounceServerDeafened =>
      'Ein Moderator hat deinen Ton deaktiviert';

  @override
  String get voiceAnnounceServerUndeafened =>
      'Ein Moderator hat deinen Ton wieder aktiviert';

  @override
  String get voiceAnnounceMicMuted => 'Mikrofon stummgeschaltet';

  @override
  String get voiceAnnounceMicUnmuted => 'Mikrofon aktiviert';

  @override
  String get accessibilityAnnounceCallJoinsAndLeavesLabel =>
      'Beitritte und Austritte im Anruf ansagen';

  @override
  String get accessibilityAnnounceCallJoinsAndLeavesDescription =>
      'Lässt Screenreader ansagen, wer deinem Sprachanruf beitritt oder ihn verlässt. Verbindungsänderungen und Moderationsaktionen werden immer angesagt.';

  @override
  String get voiceConnectionDisconnected => 'Getrennt';

  @override
  String voicePingMs(int currentLatency) {
    return 'Ping: $currentLatency ms';
  }

  @override
  String get voiceMeasuringLatency => 'Latenz wird gemessen …';

  @override
  String voiceJumpToChannel(String channelSourceLabel) {
    return 'Zu $channelSourceLabel springen';
  }

  @override
  String get shellResizeSidebar => 'Größe der Seitenleiste ändern';

  @override
  String get voiceConnectionTitle => 'Sprachverbindung';

  @override
  String get voiceConnectionAdvancedStats => 'Erweitert';

  @override
  String get voiceShowCallAvatars => 'Anruf-Avatare anzeigen';

  @override
  String get voiceShowConnectionId => 'Verbindungs-ID anzeigen';

  @override
  String get voiceAudioProcessing => 'Audioverarbeitung';

  @override
  String get voiceConnectionSessionSection => 'Sitzung';

  @override
  String get voiceConnectionDurationLabel => 'Dauer';

  @override
  String get voiceConnectionParticipantsLabel => 'Teilnehmer';

  @override
  String get voiceConnectionNetworkSection => 'Netzwerk';

  @override
  String get voiceConnectionPingLabel => 'Anpingen';

  @override
  String get voiceConnectionJitterLabel => 'Jitter';

  @override
  String get voiceConnectionSendLabel => 'Senden';

  @override
  String get voiceConnectionReceiveLabel => 'Empfangen';

  @override
  String get voiceConnectionUnavailable => '—';

  @override
  String voiceConnectionDuration(int minutes, int seconds) {
    return '${minutes}m ${seconds}s';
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
    return '$bandwidth kbit/s';
  }

  @override
  String get userAreaMuteMicrophone => 'Mikrofon stummschalten';

  @override
  String get userAreaUnmuteMicrophone =>
      'Stummschaltung des Mikrofons aufheben';

  @override
  String get userAreaUserSettings => 'Benutzereinstellungen';

  @override
  String get voiceParticipantMenuViewProfile => 'Profil ansehen';

  @override
  String get voiceParticipantMenuReport => 'Melden';

  @override
  String get voiceParticipantMenuFocus => 'Diese Person fokussieren';

  @override
  String get voiceParticipantMenuUnfocus => 'Fokus aufheben';

  @override
  String get voiceParticipantMenuCommunityMute => 'Community-Stummschaltung';

  @override
  String get voiceParticipantMenuCommunityDeafen =>
      'Ton in der Community ausschalten';

  @override
  String get voiceParticipantMenuUserVolume => 'Nutzerlautstärke';

  @override
  String get voiceParticipantMenuStreamVolume => 'Stream-Lautstärke';

  @override
  String get voiceParticipantMenuStopStreaming => 'Streaming beenden';

  @override
  String get voiceControlChat => 'Chat';

  @override
  String get voiceCallViewModeLabel => 'Anzeigen';

  @override
  String get voiceCallViewModeGrid => 'Raster';

  @override
  String get voiceCallViewModeFocus => 'Fokus';

  @override
  String get voicePanelSettingsSectionTitle => 'Sprachchat-Einstellungen';

  @override
  String get voicePanelUseEarpieceLabel => 'Mit Ohrhörer verwenden';

  @override
  String get voiceOutputRouteSpeaker => 'Lautsprecher';

  @override
  String get voiceOutputRouteEarpiece => 'Hörer';

  @override
  String get voiceOutputRouteHeadset => 'Kopfhörer';

  @override
  String get voiceOutputRouteBluetooth => 'Bluetooth';

  @override
  String get voiceOutputRouteBluetoothLe => 'Bluetooth LE';

  @override
  String get voiceOutputRouteHearingAid => 'Hörgerät';

  @override
  String get voiceOutputRouteUsb => 'USB-Headset';

  @override
  String get voiceChangeAudioOutputLabel => 'Audioausgabe ändern';

  @override
  String get voicePanelOnlyShowVideosLabel => 'Nur Videos anzeigen';

  @override
  String get voicePanelOnlyShowVideosDescription =>
      'Nur Teilnehmer anzeigen, die ihre Kamera eingeschaltet haben.';

  @override
  String get voicePanelShowOwnCameraLabel => 'Eigene Kamera anzeigen';

  @override
  String get voicePrioritizeSpeakersLabel => 'Sprecher priorisieren';

  @override
  String get voiceTextChatShow => 'Chat anzeigen';

  @override
  String voiceTextChatShowUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ungelesenen Nachrichten',
      one: '1 ungelesener Nachricht',
    );
    return 'Chat anzeigen mit $_temp0';
  }

  @override
  String get voiceCameraPermissionRequired =>
      'Kamera-Berechtigung ist für Video erforderlich.';

  @override
  String get voiceMicPermissionRequired =>
      'Erlaube den Mikrofonzugriff, um in diesem Anruf die Stummschaltung aufzuheben.';

  @override
  String get voiceErrorScreenShareToggle =>
      'Bildschirmfreigabe konnte nicht gestartet werden. Bitte versuche es erneut.';

  @override
  String get voiceErrorScreenSharePermissionDenied =>
      'Berechtigung zur Bildschirmfreigabe wurde verweigert.';

  @override
  String get voiceErrorScreenShareUnsupported =>
      'Bildschirmfreigabe ist auf diesem Gerät nicht verfügbar.';

  @override
  String get voiceWatchStream => 'Stream ansehen';

  @override
  String get voiceStopWatching => 'Ansehen beenden';

  @override
  String get voiceStopWatchingCurrentStreamTooltip =>
      'Aktuellen Stream nicht mehr ansehen';

  @override
  String get voiceScreenShareEnterFullscreenTooltip => 'Vollbild';

  @override
  String get voiceScreenShareExitFullscreenTooltip => 'Vollbild beenden';

  @override
  String get voiceScreenSharePickerTitle => 'Inhalt zum Teilen auswählen';

  @override
  String get voiceScreenSharePickerChangeTitle => 'Streamquelle ändern';

  @override
  String get voiceScreenSharePickerApplicationsTab => 'Anwendungen';

  @override
  String get voiceScreenSharePickerEntireScreenTab => 'Gesamter Bildschirm';

  @override
  String get voiceScreenSharePickerShareAction => 'Bildschirm teilen';

  @override
  String get voiceScreenSharePickerWindowFallback => 'App-Fenster';

  @override
  String get voiceScreenSharePickerDisplayFallback => 'Bildschirm';

  @override
  String get voiceScreenSharePickerNoWindowsTitle =>
      'Keine Anwendungsfenster gefunden';

  @override
  String get voiceScreenSharePickerNoWindowsBody =>
      'Öffne ein Anwendungsfenster und versuche es erneut.';

  @override
  String get voiceScreenSharePickerNoDisplaysTitle =>
      'Keine Bildschirme gefunden';

  @override
  String get voiceScreenSharePickerNoDisplaysBody =>
      'Schließe einen Bildschirm an und versuche es erneut.';

  @override
  String get voiceScreenSharePickerLoadFailed =>
      'Freigabefähige Quellen konnten nicht geladen werden.';

  @override
  String get voiceScreenSharePickerStreamSettings => 'Stream-Einstellungen';

  @override
  String get voiceScreenSharePickerSmootherVideo => 'Flüssigeres Video';

  @override
  String get voiceScreenSharePickerClearerText => 'Schärferer Text';

  @override
  String get voiceScreenShareAudioEntireSystem => 'Gesamtes System';

  @override
  String get voiceScreenShareAudioNone => 'Kein Audio';

  @override
  String get voiceScreenSharePickerCheckingPermission =>
      'Berechtigung zur Bildschirmaufnahme wird geprüft...';

  @override
  String get voiceScreenSharePickerPermissionRequired =>
      'Berechtigung zur Bildschirmaufnahme erforderlich';

  @override
  String voiceScreenSharePickerPermissionBody(String productName) {
    return 'Öffne Systemeinstellungen → Datenschutz & Sicherheit → Bildschirmaufnahme und erlaube $productName.';
  }

  @override
  String get voiceScreenSharePickerPermissionWaiting =>
      'Warte noch auf Zugriff auf die Bildschirmaufnahme';

  @override
  String voiceScreenSharePickerPermissionRelaunchBody(String productName) {
    return 'Erlaube $productName unter Bildschirmaufnahme in den Systemeinstellungen. Falls bereits erlaubt, starte $productName neu, damit macOS die Änderung übernimmt.';
  }

  @override
  String get voiceScreenShareHidePreviewThumbnail => 'Vorschaubild ausblenden';

  @override
  String get voiceScreenShareChangeStream => 'Stream ändern';

  @override
  String get voiceScreenShareStreamQuality => 'Stream-Qualität';

  @override
  String get voiceScreenShareResolution => 'Auflösung';

  @override
  String get voiceScreenShareEndTooltip => 'Bildschirmfreigabe beenden';

  @override
  String get voiceScreenShareConfigureTooltip =>
      'Bildschirmfreigabe konfigurieren oder beenden';

  @override
  String voiceVideoZoomLevel(String scale) {
    return 'Zoom $scale';
  }

  @override
  String get voiceOwnScreenShareTitle => 'Du sendest';

  @override
  String get voiceOwnScreenShareSubtitle =>
      'Dein Stream ist für Teilnehmer live.';

  @override
  String get voiceBlockedParticipantVideoHidden =>
      'Video von jemandem, den du blockiert hast';

  @override
  String get voiceLiveBadge => 'Live';

  @override
  String get dmVoiceViewCall => 'Anruf ansehen';

  @override
  String get dmVoiceCallFullScreen => 'Vollbild';

  @override
  String get dmVoiceCallFullScreenTooltip => 'Anruf im Vollbildmodus öffnen';

  @override
  String get dmVoiceStripStatusConnecting => 'Verbindung wird hergestellt …';

  @override
  String get dmVoiceStripStatusInCall => 'Im Anruf';

  @override
  String get dmVoiceEmbeddedFallbackTitle => 'Sprachanruf';

  @override
  String get dmVoiceCallBarConnecting => 'Verbindung wird hergestellt …';

  @override
  String get dmVoiceCallBarDirectPrimary => 'Direkter Anruf';

  @override
  String get dmVoiceCallBarGroupPrimary => 'Gruppenanruf';

  @override
  String get dmVoiceCallBarIssueFallback => 'Sprachproblem';

  @override
  String get dmVoiceFullscreenTitle => 'Sprachanruf';

  @override
  String get voiceCallBarGuildConnectedFallback => 'Sprachkanal beigetreten';

  @override
  String get notificationsPageTitle => 'Benachrichtigungen';

  @override
  String get notificationsFilterUnreads => 'Ungelesene';

  @override
  String get notificationsFilterMentions => 'Erwähnungen';

  @override
  String get notificationsBookmarksTooltip => 'Lesezeichen';

  @override
  String get notificationsMentionFilterTooltip => 'Erwähnungen filtern';

  @override
  String get notificationsMentionFiltersTitle => 'Erwähnungsfilter';

  @override
  String get notificationsMentionIncludeEveryone =>
      '@everyone und @here-Erwähnungen einschließen';

  @override
  String get notificationsMentionIncludeRoles =>
      'Rollen-Erwähnungen einschließen';

  @override
  String get notificationsMentionIncludeGuilds =>
      'Alle Community-Erwähnungen einbeziehen';

  @override
  String get notificationsNoUnreadTitle => 'Keine ungelesenen Nachrichten';

  @override
  String get notificationsNoUnreadBody => 'Du bist auf dem neuesten Stand.';

  @override
  String get notificationsNoMentionsTitle => 'Keine neuen Erwähnungen';

  @override
  String get notificationsNoMentionsBody =>
      'Alle @-Erwähnungen von dir erscheinen hier für 7 Tage.';

  @override
  String get notificationsMentionsEndTitle => 'Du hast das Ende erreicht';

  @override
  String get notificationsMentionsEndBody =>
      'Du hast alle deine letzten Erwähnungen gesehen. Keine Sorge, hier werden bald mehr erscheinen.';

  @override
  String get notificationsJump => 'Springen';

  @override
  String get notificationsRemoveMentionTooltip => 'Erwähnung entfernen';

  @override
  String get notificationsViewAllUnread => 'Alle ungelesenen anzeigen';

  @override
  String get notificationsMarkAsRead => 'Als gelesen markieren';

  @override
  String get notificationsExpand => 'Erweitern';

  @override
  String get notificationsCollapse => 'Einklappen';

  @override
  String get notificationsMessageUnavailable =>
      'Diese Nachricht konnte nicht geladen werden.';

  @override
  String notificationsMentionedYouIn(String author, String place) {
    return '$author hat dich in $place erwähnt:';
  }

  @override
  String notificationsRepliedToYouIn(String author, String place) {
    return '$author hat dir in $place geantwortet:';
  }

  @override
  String notificationsMentionedYou(String author) {
    return '$author hat dich erwähnt:';
  }

  @override
  String notificationsRepliedToYou(String author) {
    return '$author hat dir geantwortet:';
  }

  @override
  String notificationsMentionPlace(String server, String channel) {
    return '$server – $channel';
  }

  @override
  String get notificationsSendReply => 'Antworten';

  @override
  String get notificationsRecentActivity => 'Letzte Aktivität';

  @override
  String get notificationsRemoveNotification => 'Benachrichtigung entfernen';

  @override
  String characterCounterRemaining(int remaining) {
    return '$remaining Zeichen übrig';
  }

  @override
  String get characterCounterTooLong => 'Nachricht ist zu lang';

  @override
  String characterCounterTooLongToast(int maxLength) {
    final intl.NumberFormat maxLengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String maxLengthString = maxLengthNumberFormat.format(maxLength);

    return 'Nachrichten können bis zu $maxLengthString Zeichen lang sein. Kürze diese Nachricht, um sie zu senden.';
  }

  @override
  String characterCounterRemainingPlutoniumUpsell(
    int remaining,
    String productName,
    int premiumMaxLength,
  ) {
    return '$remaining Zeichen übrig. Hol dir $productName, um bis zu $premiumMaxLength Zeichen zu schreiben.';
  }

  @override
  String get chatMessageFailedToSend =>
      'Nachricht konnte nicht gesendet werden';

  @override
  String get chatMessageFailedToSendTapForOptions =>
      'Nachricht konnte nicht gesendet werden. Tippe für Optionen.';

  @override
  String chatSendFailureDmRestricted(String settingsPath) {
    return 'Deine Nachricht konnte nicht zugestellt werden. Das liegt meist daran, dass du keine Community mit dem Empfänger teilst oder der Empfänger nur Direktnachrichten von Freunden akzeptiert. Möglicherweise musst du auch deine eigenen Datenschutzeinstellungen für Direktnachrichten in $settingsPath anpassen.';
  }

  @override
  String get chatSendFailureUnclaimedDm =>
      'Deine Nachricht konnte nicht zugestellt werden. Du musst deinen Account beanspruchen, um Direktnachrichten senden zu können.';

  @override
  String get chatSendFailureUnclaimedGeneral =>
      'Deine Nachricht konnte nicht zugestellt werden. Du musst deinen Account beanspruchen, um Nachrichten senden zu können.';

  @override
  String get chatSendFailureContentBlocked =>
      'Deine Nachricht konnte nicht zugestellt werden, da sie von unseren Sicherheitssystemen als bedenklich eingestuft wurde. Falls du denkst, dass dies ein Fehler ist, kontaktiere bitte den Support.';

  @override
  String get chatSendFailureContentBlockedSelfHosted =>
      'Deine Nachricht konnte nicht zugestellt werden, da sie von unseren Sicherheitssystemen als bedenklich eingestuft wurde. Falls du denkst, dass dies ein Fehler ist, kontaktiere bitte die Administratoren dieser Instanz.';

  @override
  String get chatSendFailureNsfwEmojiSticker =>
      'Deine Nachricht konnte nicht zugestellt werden, da sie jugendgefährdende Emoji oder Sticker enthält, die in diesem Kontext nicht erlaubt sind.';

  @override
  String get chatClientSystemOnlyYouCanSee =>
      'Nur du kannst diese Nachricht sehen.';

  @override
  String get chatClientSystemDismiss => 'Schließen';

  @override
  String get privacyDashboardCommunicationSection => 'Kommunikation';

  @override
  String get privacyDashboardProfilePrivacySection => 'Profil-Datenschutz';

  @override
  String get privacyDashboardFriendsAndDirectMessagesSection =>
      'Freunde und Direktnachrichten';

  @override
  String get privacyDashboardActivitySharingSection => 'Aktivitätsfreigabe';

  @override
  String get privacyDashboardSensitiveContentSection => 'Sensible Inhalte';

  @override
  String get privacyDashboardDataExportSection => 'Datenexport';

  @override
  String get privacyDashboardDataDeletionSection => 'Datenlöschung';

  @override
  String get privacyDashboardProfilePrivacyTitle =>
      'Wer dein vollständiges Profil sehen kann';

  @override
  String get privacyDashboardProfilePrivacyAllCommunities =>
      'Freunde und alle Communitys';

  @override
  String get privacyDashboardProfilePrivacyAllCommunitiesDesc =>
      'Dein vollständiges Profil ist für Freunde und für alle in deinen Communitys sichtbar';

  @override
  String get privacyDashboardProfilePrivacySmallCommunities =>
      'Nur Freunde und kleine Communitys';

  @override
  String get privacyDashboardProfilePrivacySmallCommunitiesDesc =>
      'Dein vollständiges Profil ist für Freunde und Mitglieder deiner Communitys mit 200 oder weniger Mitgliedern sichtbar';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnly => 'Nur Freunde';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnlyDesc =>
      'Dein vollständiges Profil ist nur für deine Freunde sichtbar';

  @override
  String get privacyDashboardFriendRequestsTitle => 'Freundschaftsanfragen';

  @override
  String get privacyDashboardFriendRequestsEveryone => 'Jeder';

  @override
  String get privacyDashboardFriendRequestsFriendsOfFriends =>
      'Freunde von Freunden';

  @override
  String get privacyDashboardFriendRequestsCommunityMembers =>
      'Community-Mitglieder';

  @override
  String get privacyDashboardDirectMessagesTitle => 'Direktnachrichten';

  @override
  String get privacyDashboardDirectMessagesMembers =>
      'Direktnachrichten von Community-Mitgliedern zulassen';

  @override
  String get privacyDashboardDirectMessagesBots =>
      'Direktnachrichten von Community-Bots zulassen';

  @override
  String get privacyDashboardIncomingCallsTitle => 'Eingehende Anrufe';

  @override
  String get privacyDashboardAllowedCallers => 'Erlaubte Anrufer';

  @override
  String get privacyDashboardIncomingCallNobodyDesc =>
      'Alle eingehenden Anrufe blockieren';

  @override
  String get privacyDashboardIncomingCallFriendsOnlyDesc =>
      'Nur Freunde dürfen dich anrufen (empfohlen)';

  @override
  String get privacyDashboardIncomingCallCustomDesc =>
      'Freunde plus zusätzliche Gruppen, die du auswählst';

  @override
  String get privacyDashboardIncomingCallEveryoneDesc =>
      'Erlaube jedem, dich anzurufen, auch Fremden';

  @override
  String get privacyDashboardAdditionalGroups => 'Zusätzliche Gruppen';

  @override
  String get privacyDashboardRingBehavior => 'Klingelverhalten';

  @override
  String get privacyDashboardSilentCalls => 'Lautlose Anrufe von allen';

  @override
  String get privacyDashboardGroupDmTitle =>
      'Wer dich zu Gruppenchats hinzufügen kann';

  @override
  String get privacyDashboardAllowedInvites => 'Erlaubte Einladungen';

  @override
  String get privacyDashboardGroupDmNobodyDesc =>
      'Lass dich nicht ohne deine Zustimmung zu Gruppenchats hinzufügen';

  @override
  String get privacyDashboardGroupDmFriendsOnlyDesc =>
      'Nur Freunde dürfen dich ohne Anfrage hinzufügen (empfohlen)';

  @override
  String get privacyDashboardGroupDmCustomDesc =>
      'Freunde und zusätzliche Gruppen können dich hinzufügen';

  @override
  String get privacyDashboardGroupDmEveryoneDesc =>
      'Jeder kann dich zu Gruppenchats hinzufügen, ohne zu fragen';

  @override
  String get privacyDashboardVoiceActivityTitle =>
      'Sprachaktivität unter „Jetzt aktiv“';

  @override
  String get privacyDashboardShareVoiceActivity =>
      'Sprachaktivität mit Freunden teilen';

  @override
  String get privacyDashboardVoiceActivityEnableTitle =>
      'Sprachaktivität mit allen Freunden teilen?';

  @override
  String get privacyDashboardVoiceActivityDisableTitle =>
      'Sprachaktivität nicht mehr mit allen Freunden teilen?';

  @override
  String get privacyDashboardVoiceActivityEnableDesc =>
      'Du bist dabei, deine Sprachaktivität mit all deinen Freunden – auch zukünftigen – zu teilen. Dadurch erhalten alle eine Benachrichtigung und die Einstellung kann erst in 24 Stunden wieder geändert werden.';

  @override
  String get privacyDashboardVoiceActivityDisableDesc =>
      'Du bist dabei, deine Sprachaktivität nicht mehr mit deinen aktuellen und zukünftigen Freunden zu teilen. Dadurch wird eine Benachrichtigung an alle gesendet und die Einstellung kann erst in 24 Stunden wieder geändert werden.';

  @override
  String get privacyDashboardVoiceActivityEnableConfirm =>
      'Ja, mit allen Freunden teilen';

  @override
  String get privacyDashboardVoiceActivityDisableConfirm =>
      'Ja, Teilen beenden';

  @override
  String privacyDashboardVoiceActivityCooldown(String time) {
    return 'Wieder verfügbar in $time';
  }

  @override
  String get privacyDashboardVoiceActivityUpdated =>
      'Sprachaktivitätsfreigabe aktualisiert';

  @override
  String get privacyDashboardVoiceActivityUpdateFailed =>
      'Freigabe der Sprachaktivität konnte derzeit nicht aktualisiert werden';

  @override
  String get privacyDashboardDataExportDesc =>
      'Erstelle ein herunterladbares Archiv deiner Accountdaten, einschließlich Nachrichten und Anhang-URLs. Die meisten Leute möchten alles, aber du kannst den Umfang unten einschränken.';

  @override
  String get privacyDashboardExportMyData => 'Meine Daten exportieren';

  @override
  String get privacyDashboardDataDeletionDesc =>
      'Entfernt dauerhaft Nachrichten, die du in DMs, Gruppen-DMs und Communitys gesendet hast. Der Vorgang läuft im Hintergrund und du erhältst eine DM, wenn er abgeschlossen ist.';

  @override
  String get privacyDashboardDeleteMyMessages => 'Meine Nachrichten löschen';

  @override
  String get privacyDashboardDmConfirmAllowMembersTitle =>
      'Direktnachrichten von Community-Mitgliedern zulassen?';

  @override
  String get privacyDashboardDmConfirmBlockMembersTitle =>
      'Direktnachrichten von Community-Mitgliedern blockieren?';

  @override
  String get privacyDashboardDmConfirmAllowBotsTitle =>
      'Sollen Bots dir Direktnachrichten senden dürfen?';

  @override
  String get privacyDashboardDmConfirmBlockBotsTitle =>
      'Bots am Senden von Direktnachrichten hindern?';

  @override
  String get privacyDashboardDmConfirmAllowMembersDesc =>
      'Möchtest du auch Direktnachrichten von Mitgliedern deiner bestehenden Communitys zulassen?';

  @override
  String get privacyDashboardDmConfirmBlockMembersDesc =>
      'Möchtest du auch Direktnachrichten von Mitgliedern deiner bestehenden Communitys blockieren?';

  @override
  String get privacyDashboardDmConfirmAllowBotsDesc =>
      'Möchtest du auch Bots aus deinen bestehenden Communitys erlauben, dir Direktnachrichten zu senden?';

  @override
  String get privacyDashboardDmConfirmBlockBotsDesc =>
      'Möchtest du auch Bots aus deinen bestehenden Communitys blockieren?';

  @override
  String get privacyDashboardDmConfirmPerCommunityHint =>
      'Du kannst diese Einstellung auch pro Community ändern, indem du lange auf den Community-Namen drückst und \"Privatsphäre-Einstellungen\" auswählst.';

  @override
  String get privacyDashboardDmConfirmAllowAll =>
      'Für alle Communitys zulassen';

  @override
  String get privacyDashboardDmConfirmBlockAll =>
      'Für alle Communitys blockieren';

  @override
  String get privacyDashboardDmConfirmSkip => 'Diesen Schritt überspringen';

  @override
  String get privacyDashboardDataRequestGoBack => 'Zurück';

  @override
  String get privacyDashboardDataRequestExportTitle =>
      'Meine Daten exportieren';

  @override
  String get privacyDashboardDataRequestDeleteTitle =>
      'Meine Nachrichten löschen';

  @override
  String get privacyDashboardDataRequestExportSuccess =>
      'Wir verarbeiten deine Anfrage so schnell wie möglich. Du erhältst eine E-Mail, sobald dein Export fertig ist.';

  @override
  String get privacyDashboardDataRequestDeleteSuccess =>
      'Wir bearbeiten dies so schnell wie möglich. Du erhältst eine DM von uns, wenn es erledigt ist.';

  @override
  String get privacyDashboardDataRequestScopeTitle => 'Was enthalten sein soll';

  @override
  String get privacyDashboardDataRequestExportEverything => 'Alles';

  @override
  String get privacyDashboardDataRequestExportEverythingDesc =>
      'Exportiert jede Nachricht, die du jemals gesendet hast, sowie alle deine Accounteinstellungen, Mitgliedschaften und Metadaten.';

  @override
  String get privacyDashboardDataRequestExportCustom =>
      'Benutzerdefinierte Auswahl';

  @override
  String get privacyDashboardDataRequestExportCustomDesc =>
      'Wähle aus, welche Arten von Konversationen, Communitys und Zeiträume im Archiv enthalten sein sollen.';

  @override
  String get privacyDashboardDataRequestDeleteSelected =>
      'Auswählen, was einbezogen werden soll';

  @override
  String get privacyDashboardDataRequestDeleteSelectedDesc =>
      'Wähle aus, welche Arten von Unterhaltungen bereinigt werden sollen.';

  @override
  String get privacyDashboardDataRequestDeleteInaccessible =>
      'Nur Orte, auf die ich nicht mehr zugreifen kann';

  @override
  String get privacyDashboardDataRequestDeleteInaccessibleDesc =>
      'Nur Nachrichten aus Communitys und Gruppen-DMs löschen, die du verlassen hast oder aus denen du entfernt wurdest.';

  @override
  String get privacyDashboardDataRequestKindsTitle => 'Welche Unterhaltungen';

  @override
  String get privacyDashboardDataRequestKindsBody =>
      'Wähle die Art von Unterhaltungen aus, die du einbeziehen möchtest.';

  @override
  String get privacyDashboardDataRequestKindDms => 'Offene DMs';

  @override
  String get privacyDashboardDataRequestKindDmsClosed => 'Geschlossene DMs';

  @override
  String get privacyDashboardDataRequestKindGroupDms => 'Gruppen-DMs';

  @override
  String get privacyDashboardDataRequestKindCommunities => 'Communitys';

  @override
  String get privacyDashboardDataRequestCommunitiesTitle => 'Welche Communitys';

  @override
  String get privacyDashboardDataRequestGuildFilterMode => 'Community-Filter';

  @override
  String get privacyDashboardDataRequestGuildFilterExclude =>
      'Alle außer ausgewählten einschließen';

  @override
  String get privacyDashboardDataRequestGuildFilterInclude =>
      'Nur die ausgewählten';

  @override
  String get privacyDashboardDataRequestCommunitiesEmpty =>
      'Du bist derzeit in keiner Community.';

  @override
  String get privacyDashboardDataRequestWhenTitle => 'Zeitraum';

  @override
  String get privacyDashboardDataRequestDateMode => 'Zeitraum';

  @override
  String get privacyDashboardDataRequestAllTime => 'Gesamter Zeitraum';

  @override
  String get privacyDashboardDataRequestCustomRange =>
      'Benutzerdefinierter Bereich';

  @override
  String get privacyDashboardDataRequestStartDate => 'Startdatum';

  @override
  String get privacyDashboardDataRequestEndDate => 'Enddatum';

  @override
  String get privacyDashboardDataRequestDateHelper =>
      'Lass ein Feld leer, um den Zeitraum an dieser Seite nicht zu begrenzen.';

  @override
  String get privacyDashboardDataRequestNeedInclusion =>
      'Wähle mindestens eine Konversationsart aus, die einbezogen werden soll.';

  @override
  String get privacyDashboardDataRequestDateRangeError =>
      'Das Startdatum muss vor dem Enddatum liegen.';

  @override
  String get privacyDashboardDataRequestConfirmTitle =>
      'Überprüfen und bestätigen';

  @override
  String get privacyDashboardDataRequestExportConfirmEverything =>
      'Wir erstellen ein herunterladbares Archiv aller Nachrichten, die du jemals gesendet hast, und schicken dir eine E-Mail, sobald es fertig ist. Der Download-Link in dieser E-Mail läuft nach 7 Tagen ab.';

  @override
  String get privacyDashboardDataRequestExportConfirmCustom =>
      'Wir erstellen ein herunterladbares Archiv, das den unten stehenden Filtern entspricht, und schicken dir eine E-Mail, sobald es fertig ist. Der Download-Link in dieser E-Mail läuft nach 7 Tagen ab.';

  @override
  String get privacyDashboardDataRequestDeleteConfirm =>
      'Die Nachrichten, die den unten stehenden Filtern entsprechen, werden dauerhaft gelöscht. Dies kann nicht rückgängig gemacht werden.';

  @override
  String get privacyDashboardDataRequestDeleteDanger =>
      'Sobald dies beginnt, gibt es keine Wiederherstellung mehr. Wir senden dir eine Direktnachricht, wenn es abgeschlossen ist.';

  @override
  String get privacyDashboardDataRequestRequestExport => 'Export anfordern';

  @override
  String get privacyDashboardDataRequestDeleteMessages => 'Nachrichten löschen';

  @override
  String get privacyDashboardDataRequestSummaryScope => 'Umfang';

  @override
  String get privacyDashboardDataRequestSummaryConversations =>
      'Unterhaltungen';

  @override
  String get privacyDashboardDataRequestSummaryCommunities => 'Communitys';

  @override
  String get privacyDashboardDataRequestSummaryTimeRange => 'Zeitraum';

  @override
  String get privacyDashboardDataRequestSummaryNone => 'Keine';

  @override
  String privacyDashboardDataRequestSummaryFrom(String start) {
    return 'Ab $start';
  }

  @override
  String privacyDashboardDataRequestSummaryUntil(String end) {
    return 'Bis $end';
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
      other: '$count Communitys',
      one: '$count Community',
    );
    return 'Alle außer $_temp0';
  }

  @override
  String privacyDashboardDataRequestSummaryGuildInclude(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Communitys',
      one: '$count Community',
    );
    return 'Nur $_temp0';
  }

  @override
  String get privacyDashboardDataRequestSummaryDmsOpen =>
      'Offene Direktnachrichten';

  @override
  String get privacyDashboardDataRequestSummaryDmsClosed =>
      'Geschlossene Direktnachrichten';

  @override
  String get privacyDashboardDataRequestSummaryDmsBoth =>
      'Direktnachrichten (offen und geschlossen)';

  @override
  String get privacyDashboardDataRequestSummaryGroupDms => 'Gruppen-DMs';

  @override
  String get privacyDashboardDataRequestSummaryCommunitiesIncluded =>
      'Communitys';

  @override
  String privacyDashboardDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours Stunden',
      one: '$hours Stunde',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes Minuten',
      one: '$minutes Minute',
    );
    return '$_temp0 und $_temp1';
  }

  @override
  String privacyDashboardDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours Stunden',
      one: '$hours Stunde',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes Minuten',
      one: '$minutes Minute',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds Sekunden',
      one: '$seconds Sekunde',
    );
    return '$_temp0';
  }

  @override
  String get privacyDashboardLoadFailed =>
      'Datenschutzeinstellungen konnten nicht geladen werden';

  @override
  String get privacyDashboardRetry => 'Erneut versuchen';

  @override
  String get privacyDashboardSensitiveContentSaveFailed =>
      'Einstellungen für sensible Inhalte konnten nicht gespeichert werden.';

  @override
  String get privacyDashboardDataRequestFailed =>
      'Anfrage konnte nicht abgeschlossen werden.';

  @override
  String get chatMessageDeleteFailed =>
      'Nachricht konnte nicht gelöscht werden';

  @override
  String get chatMessageAddReaction => 'Reaktion hinzufügen';

  @override
  String get chatMessageOtherReaction => 'Andere Reaktion…';

  @override
  String get doubleTapReactionHint => 'Tippe doppelt auf eine Nachricht für';

  @override
  String get doubleTapEditHint =>
      'Tippe doppelt auf deine eigene Nachricht, um sie zu bearbeiten';

  @override
  String get doubleTapReactionEdit => 'Bearbeiten';

  @override
  String get doubleTapReactionEditTitle => 'Standard bearbeiten';

  @override
  String get doubleTapReactionEditSubtitle => 'Doppeltipp-Emoji auswählen';

  @override
  String get messagesMediaGesturesSectionTitle => 'Gesten';

  @override
  String get messagesMediaGesturesSectionDescription =>
      'Doppeltippen und Wischen bei Nachrichten konfigurieren.';

  @override
  String get messagesMediaGesturesReactionLabel => 'Reaktions-Emoji';

  @override
  String get messagesMediaGesturesReactionDescription =>
      'Wird verwendet, wenn Doppeltippen eine Reaktion hinzufügt.';

  @override
  String get messagesMediaGesturesDoubleTapActionLabel =>
      'Aktion bei Doppeltippen';

  @override
  String get messagesMediaGesturesDoubleTapActionReactName =>
      'Reaktion hinzufügen';

  @override
  String get messagesMediaGesturesDoubleTapActionReactDescription =>
      'Fügt dein Standard-Emoji für Doppeltippen als Reaktion hinzu.';

  @override
  String get messagesMediaGesturesDoubleTapActionEditName =>
      'Nachricht bearbeiten';

  @override
  String get messagesMediaGesturesDoubleTapActionEditDescription =>
      'Öffnet den Editor bei Nachrichten, die du gesendet hast. Andere Nachrichten bleiben unverändert.';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneName => 'Nichts';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneDescription =>
      'Doppeltippen ist deaktiviert.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftLabel =>
      'Von rechts nach links wischen';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyName =>
      'Zum Antworten wischen';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyDescription =>
      'Wische über eine Nachricht, um zu antworten, und halte gedrückt, um deine eigenen Nachrichten zu bearbeiten.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsName =>
      'Kanaldetails anzeigen';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsDescription =>
      'Wische über eine Nachricht oder tippe auf die Kanalkopfzeile, um die Kanaldetails in einem Seitenbereich zu öffnen.';

  @override
  String get chatMessageEdit => 'Nachricht bearbeiten';

  @override
  String get chatMessageReply => 'Antworten';

  @override
  String get notificationReplyPlaceholder => 'Nachricht';

  @override
  String get notificationReplyFailed => 'Antwort konnte nicht gesendet werden';

  @override
  String get notificationMarkReadFailed =>
      'Konnte nicht als gelesen markiert werden';

  @override
  String get notificationChannelMessages => 'Nachrichten';

  @override
  String get notificationChannelDirectMessages => 'Direktnachrichten';

  @override
  String get notificationChannelForumPosts => 'Neue Forumsbeiträge';

  @override
  String get notificationChannelMessagesSilent => 'Nachrichten ohne Ton';

  @override
  String get notificationChannelDirectMessagesSilent =>
      'Direktnachrichten ohne Ton';

  @override
  String get notificationChannelDescription => 'Nachrichten und Hinweise';

  @override
  String get notificationNewMessageFallback => 'Neue Nachricht';

  @override
  String get notificationLocalUserName => 'Ich';

  @override
  String get notificationGroupDmTitle => 'Gruppen-DM';

  @override
  String get notificationUnknownSender => 'Unbekannt';

  @override
  String notificationAttachmentPreview(String filename) {
    return 'Anhang: $filename';
  }

  @override
  String notificationStickerPreview(String name) {
    return 'Sticker: $name';
  }

  @override
  String get notificationOpenAction => 'Öffnen';

  @override
  String get chatMessageForward => 'Weiterleiten';

  @override
  String get forwardMessageTitle => 'Nachricht weiterleiten';

  @override
  String get forwardSearchHint => 'Kanäle oder Direktnachrichten suchen';

  @override
  String get forwardDirectMessagesSection => 'Direktnachrichten';

  @override
  String get forwardCommentHint => 'Kommentar hinzufügen (optional)';

  @override
  String forwardSendButton(int count, int limit) {
    return 'Senden ($count/$limit)';
  }

  @override
  String get forwardEmptyState => 'Keine Kanäle gefunden';

  @override
  String get forwardSuccessToast => 'Nachricht weitergeleitet';

  @override
  String get forwardCommentSlowmodeDisabled =>
      'Kommentare sind nicht verfügbar, da in einem ausgewählten Kanal der Zeitlimit-Modus aktiviert ist.';

  @override
  String get forwardSendSlowmodeBlocked =>
      'Warten, bis die Wartezeit des Slow-Modus in einem oder mehreren ausgewählten Kanälen abgelaufen ist.';

  @override
  String get slowmodeRateLimitedTitle => 'Slow-Modus aktiv';

  @override
  String slowmodeRateLimitedMessage(String duration) {
    return 'Der Langsam-Modus ist aktiv – warte $duration, bevor du eine weitere Nachricht sendest.';
  }

  @override
  String get chatAttachmentDropSlowmodeDisabled =>
      'Direkter Upload ist während des Zeitlimits deaktiviert.';

  @override
  String get shareMediaTitle => 'Teilen mit';

  @override
  String get shareMediaMessageHint => 'Eine optionale Nachricht hinzufügen…';

  @override
  String get shareMediaSendButton => 'Senden';

  @override
  String get shareMediaSuccessToast => 'Medien geteilt';

  @override
  String shareMediaPartialSuccessToast(int count) {
    return 'An $count Ziele gesendet';
  }

  @override
  String get shareMediaFailedToast => 'Medienfreigabe fehlgeschlagen';

  @override
  String get forwardDestinationNoSendPermission =>
      'Du kannst hier keine Nachrichten senden';

  @override
  String get forwardDestinationNoEmbedPermission =>
      'Du kannst hier keine Links einbetten';

  @override
  String get forwardDestinationNoAttachPermission =>
      'Du kannst hier keine Dateien anhängen';

  @override
  String get forwardDestinationGuildSendDisabled =>
      'Das Senden von Nachrichten ist in dieser Community deaktiviert';

  @override
  String get forwardDestinationTimedOut =>
      'Du bist in dieser Community im Zeitlimit';

  @override
  String forwardDestinationSlowmodeCoolingDown(String remaining) {
    return 'Zeitlimit-Modus – warte $remaining';
  }

  @override
  String get chatMessageCopyText => 'Nachricht kopieren';

  @override
  String get chatMessageCopyEmbedText => 'Embed-Text kopieren';

  @override
  String get chatMessageTranslate => 'Übersetzen';

  @override
  String chatMessageTranslatedFrom(String language) {
    return 'Übersetzt aus $language';
  }

  @override
  String get chatMessageSeeOriginal => 'Original anzeigen';

  @override
  String get chatMessageSeeTranslation => 'Übersetzung anzeigen';

  @override
  String get chatMessageTranslating => 'Übersetze…';

  @override
  String get chatMessageTranslateFailed =>
      'Diese Nachricht konnte nicht übersetzt werden.';

  @override
  String get chatMessageTranslateUnavailable =>
      'Übersetzung ist auf diesem Gerät nicht verfügbar.';

  @override
  String get chatMessageSpeak => 'Nachricht vorlesen';

  @override
  String get chatMessageStopSpeaking => 'Vorlesen beenden';

  @override
  String get chatMessagePin => 'Nachricht anpinnen';

  @override
  String get chatMessageUnpin => 'Anheftung der Nachricht aufheben';

  @override
  String get chatMessageUnpinIt => 'Anheftung aufheben';

  @override
  String get chatMessageBookmark => 'Nachricht als Lesezeichen speichern';

  @override
  String get chatMessageRemoveBookmark => 'Lesezeichen entfernen';

  @override
  String get chatMessageMarkAsUnread => 'Als ungelesen markieren';

  @override
  String get chatMessageCopyMessageLink => 'Nachrichtenlink kopieren';

  @override
  String get chatMessageOpenLink => 'Link öffnen';

  @override
  String get chatMessageCopyLink => 'Link kopieren';

  @override
  String get chatMessageCopyMessageId => 'Nachrichten-ID kopieren';

  @override
  String get chatMessageViewReactions => 'Reaktionen ansehen';

  @override
  String get chatMessageRemoveAllReactions => 'Alle Reaktionen entfernen';

  @override
  String get chatMessageDebug => 'Nachricht debuggen';

  @override
  String get messageAlertNote => 'Notiz';

  @override
  String get messageAlertTip => 'Tipp';

  @override
  String get messageAlertImportant => 'Wichtig';

  @override
  String get messageAlertWarning => 'Warnung';

  @override
  String get messageAlertCaution => 'Vorsicht';

  @override
  String get chatMessageDebugSheetTitle => 'Nachricht debuggen';

  @override
  String get chatMessageDebugCopyJson => 'JSON kopieren';

  @override
  String get chatMessageDebugJsonCopiedToast =>
      'Nachrichten-JSON in die Zwischenablage kopiert';

  @override
  String get chatReactionsSheetTitle => 'Reaktionen';

  @override
  String get chatReactionsSheetEmpty => 'Noch niemand hat damit reagiert.';

  @override
  String get chatReactionAddFailed =>
      'Reaktion konnte nicht hinzugefügt werden';

  @override
  String get chatReactionRemoveFailed =>
      'Reaktion konnte nicht entfernt werden';

  @override
  String get chatMessageReport => 'Nachricht melden';

  @override
  String get reportFlowTitleMessage => 'Nachricht melden';

  @override
  String get reportFlowTitleUserProfile => 'Profil melden';

  @override
  String get reportFlowTitleCommunity => 'Community melden';

  @override
  String get reportFlowSummaryTitle => 'Überprüfe deine Meldung';

  @override
  String get reportFlowSummarySubtitle =>
      'Stell sicher, dass das so richtig ist, bevor du es abschickst.';

  @override
  String reportFlowDisclaimer(String guidelines) {
    return 'Melde nur, was du ehrlich für einen Regelverstoß hältst. Missbrauch von Meldungen verstößt gegen unsere $guidelines.';
  }

  @override
  String get reportFlowCommunityGuidelinesLink => 'Community-Richtlinien';

  @override
  String get reportFlowDisclaimerNoLink =>
      'Melde nur, was du ehrlich für einen Regelverstoß hältst, und sende bitte dieselbe Meldung nicht zweimal.';

  @override
  String get reportFlowReceived =>
      'OpenPak Community hat deine Meldung erhalten.';

  @override
  String get reportFlowMessagePrivacy =>
      'In einer Direktnachricht werden nur die ausgewählte Nachricht und ihre Anhänge geteilt. In einem Community-Kanal kann die Meldung auch benachbarte Nachrichten enthalten.';

  @override
  String get reportFlowSelectedMessage => 'Nachricht, die du meldest';

  @override
  String get reportFlowSelectedPerson => 'Person, die du meldest';

  @override
  String get reportFlowSelectedCommunity => 'Community, die du meldest';

  @override
  String get reportFlowReportCategory => 'Deine Antworten';

  @override
  String get reportFlowSubmit => 'Meldung senden';

  @override
  String get reportFlowBack => 'Zurück';

  @override
  String get reportFlowNext => 'Weiter';

  @override
  String get reportFlowDone => 'Fertig';

  @override
  String get reportFlowThankYouTitle => 'Meldung gesendet';

  @override
  String get reportFlowThankYouNoReportTitle => 'Danke für deinen Hinweis';

  @override
  String reportFlowThankYouBody(String productName) {
    return 'Das $productName-Sicherheitsteam prüft deine Meldung. Wir geben nicht preis, dass sie von dir kommt.';
  }

  @override
  String get reportFlowThankYouBodySelfHosted =>
      'Die Administratoren dieser Instanz prüfen deine Meldung. Wir geben nicht preis, dass sie von dir kommt.';

  @override
  String get reportFlowThankYouNoReportBody =>
      'Danke, dass du uns Bescheid gibst. Das verstößt für sich genommen nicht gegen unsere Regeln, daher haben wir keine Meldung gesendet. Wenn es sich gegen jemanden richtet oder diskriminierende Ausdrücke verwendet, melde es erneut und wähle „Missbräuchliche oder schädliche Inhalte“.';

  @override
  String get reportFlowThankYouNoReportBodyShort =>
      'Danke, dass du uns Bescheid gibst. Das verstößt für sich genommen nicht gegen unsere Regeln, daher haben wir keine Meldung gesendet.';

  @override
  String get reportFlowMoreYouCanDo => 'Deine Optionen';

  @override
  String reportFlowBlockName(String name) {
    return '$name blockieren';
  }

  @override
  String get reportFlowBlockDescription =>
      'Blendet die Nachrichten dieser Person aus und verhindert, dass sie dir schreibt';

  @override
  String get reportFlowBlockButton => 'Blockieren';

  @override
  String get reportFlowBlockedButton => 'Blockiert';

  @override
  String get reportFlowUrgentBanner =>
      'Wenn jemand in unmittelbarer Gefahr ist, wende dich zuerst an die örtlichen Notdienste.';

  @override
  String get reportFlowLoadFailed =>
      'Das Formular für die Meldung konnte nicht geladen werden.';

  @override
  String get reportFlowTryAgain => 'Erneut versuchen';

  @override
  String get reportFlowOutdated =>
      'Das Formular für die Meldung wurde geändert. Bitte beginne erneut.';

  @override
  String get reportFlowAlreadyReported =>
      'Du hast diese Nachricht bereits gemeldet.';

  @override
  String get reportFlowAlreadyReportedProfile =>
      'Du hast dieses Profil heute bereits gemeldet.';

  @override
  String get reportFlowAlreadyReportedCommunity =>
      'Du hast diese Community bereits gemeldet.';

  @override
  String get reportFlowRateLimited =>
      'Du sendest Meldungen zu schnell. Versuche es später erneut.';

  @override
  String get reportFlowSubmitFailed =>
      'Deine Meldung wurde nicht gesendet. Versuche es noch einmal.';

  @override
  String get reportFlowAccountSetupRequired =>
      'Beanspruche deinen Account und bestätige deine E-Mail-Adresse, um Meldungen zu senden.';

  @override
  String get chatMessageSuppressEmbeds => 'Einbettungen unterdrücken';

  @override
  String get chatMessageUnsuppressEmbeds => 'Einbettungen wieder anzeigen';

  @override
  String get chatMessageDelete => 'Nachricht löschen';

  @override
  String get chatMessageDeleteConfirmTitle => 'Nachricht löschen';

  @override
  String get chatMessageDeleteConfirmDescription =>
      'Möchtest du diese Nachricht wirklich löschen?';

  @override
  String get chatMessageDeleteAttachment => 'Anhang löschen';

  @override
  String get chatMessageDeleteAttachmentConfirmDescription =>
      'Möchtest du diesen Anhang wirklich löschen?';

  @override
  String get chatMessageEditAttachmentAltText => 'Alternativtext bearbeiten';

  @override
  String get chatMessageMore => 'Mehr';

  @override
  String get chatEditingMessage => 'Nachricht bearbeiten';

  @override
  String get chatReplyOriginalDeleted => 'Originalnachricht wurde gelöscht';

  @override
  String get chatReplyOriginalFailedToLoad =>
      'Originalnachricht konnte nicht geladen werden';

  @override
  String get chatReplyAttachedMedia => 'Nachricht enthält Medienanhang';

  @override
  String chatBlockedMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count blockierte Nachrichten',
      one: '1 blockierte Nachricht',
    );
    return '$_temp0';
  }

  @override
  String chatSpammerMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count potenziell Spam-Nachrichten',
      one: '1 potenziell Spam-Nachricht',
    );
    return '$_temp0';
  }

  @override
  String get chatReplyHiddenBlockedAuthor =>
      'Antwort ausgeblendet, da der ursprüngliche Autor blockiert ist.';

  @override
  String get chatReplyHiddenSpammerAuthor =>
      'Antwort ausgeblendet, da der ursprüngliche Autor als Spammer markiert ist.';

  @override
  String get devMarkAsSpamLocally => 'Lokal als Spam markieren';

  @override
  String get devIgnoreSpamFlag => 'Spam-Markierung ignorieren';

  @override
  String get chatMessagesLoadError =>
      'Nachrichten konnten nicht geladen werden.';

  @override
  String get dmEmptyStateTitle => 'Noch keine Nachrichten';

  @override
  String get dmEmptyStateBody =>
      'Sende eine Nachricht, um die Unterhaltung zu beginnen.';

  @override
  String get chatMessagesFailedToLoad =>
      'Nachrichten konnten nicht geladen werden';

  @override
  String get chatReplyMentionOverrideTitle =>
      'Erwähnungspräferenz überschreiben?';

  @override
  String chatReplyMentionPrefersMentionBody(String authorNickname) {
    return '$authorNickname möchte bei Antworten eine @-Erwähnung erhalten. Trotzdem ohne Erwähnung senden?';
  }

  @override
  String chatReplyMentionPrefersNoMentionBody(String authorNickname) {
    return '$authorNickname bevorzugt Antworten ohne @-Erwähnung. Trotzdem mit Erwähnung senden?';
  }

  @override
  String get chatReplyMentionIgnorePreference => 'Präferenz ignorieren';

  @override
  String get chatReplyMentionDisableTooltip =>
      'Klicken, um das Pingen des Nutzers, dem du antwortest, zu deaktivieren.';

  @override
  String get chatReplyMentionEnableTooltip =>
      'Klicken, um den Nutzer, dem du antwortest, zu pingen.';

  @override
  String chatReplyMentionWantsMentionTooltip(String authorNickname) {
    return '$authorNickname möchte bei Antworten mit @erwähnt werden.';
  }

  @override
  String chatReplyMentionWantsNoMentionTooltip(String authorNickname) {
    return '$authorNickname möchte bei Antworten nicht mit @erwähnt werden.';
  }

  @override
  String chatReplyMentionLikesMentionTooltip(String authorNickname) {
    return '$authorNickname bevorzugt @Erwähnungen bei Antworten, ist aber einverstanden, wenn du sie ausschaltest.';
  }

  @override
  String chatReplyMentionLikesNoMentionTooltip(String authorNickname) {
    return '$authorNickname bevorzugt Antworten ohne @Erwähnung, ist aber einverstanden, wenn du sie einschaltest.';
  }

  @override
  String get chatReplyMentionConfirmTurnOffTooltip =>
      'Du wirst vor dem Ausschalten um Bestätigung gebeten.';

  @override
  String get chatReplyMentionConfirmTurnOnTooltip =>
      'Du wirst vor dem Einschalten um Bestätigung gebeten.';

  @override
  String get chatReplyMentionAccessibilityLabel =>
      'Antwortenden Benutzer erwähnen';

  @override
  String get chatReplyMentionOn => 'AN';

  @override
  String get chatReplyMentionOff => 'AUS';

  @override
  String chatReplyingTo(String authorName) {
    return 'Antwort an $authorName';
  }

  @override
  String chatForwardedFrom(String source) {
    return 'Weitergeleitet aus $source';
  }

  @override
  String get chatForwardedLabel => 'Weitergeleitet';

  @override
  String get chatForwardedFromLabel => 'Weitergeleitet aus';

  @override
  String get chatReplyCancel => 'Antwort abbrechen';

  @override
  String get chatEditMessageHint => 'Nachricht bearbeiten';

  @override
  String get chatEditNoChanges => 'Keine Änderungen zum Speichern';

  @override
  String get chatEditFailed => 'Deine Nachricht wurde nicht aktualisiert';

  @override
  String get chatEditFailedEditAgain => 'Erneut bearbeiten';

  @override
  String get chatChannelNotReady =>
      'Dieser Kanal ist noch nicht bereit. Versuchen Sie es in einem Moment erneut.';

  @override
  String get chatMessageEdited => '(bearbeitet)';

  @override
  String get chatMessageSilent => 'Dies war eine @silent-Nachricht.';

  @override
  String chatMessageTimestampToday(String time) {
    return 'Heute um $time';
  }

  @override
  String chatMessageTimestampYesterday(String time) {
    return 'Gestern um $time';
  }

  @override
  String get mediaViewerImagePreview => 'Bildvorschau';

  @override
  String get mediaViewerClose => 'Medienbetrachter schließen';

  @override
  String get mediaViewerOpenInBrowser => 'Im Browser öffnen';

  @override
  String get mediaViewerOptions => 'Medienoptionen';

  @override
  String get mediaViewerCopyLink => 'Link kopieren';

  @override
  String get mediaViewerForward => 'Weiterleiten';

  @override
  String get mediaViewerZoomIn => 'Vergrößern';

  @override
  String get mediaViewerZoomOut => 'Verkleinern';

  @override
  String get mediaViewerPreviousAttachment => 'Vorheriger Anhang';

  @override
  String get mediaViewerNextAttachment => 'Nächster Anhang';

  @override
  String mediaViewerAttachmentIndex(int current, int total) {
    return '$current/$total';
  }

  @override
  String mediaViewerAttachmentThumbnail(int index) {
    return 'Anhang $index';
  }

  @override
  String get mediaViewerDismissBackdrop => 'Schließen';

  @override
  String get videoPlayerPlay => 'Wiedergabe';

  @override
  String get videoPlayerPause => 'Pause';

  @override
  String get videoPlayerVolume => 'Lautstärke';

  @override
  String videoPlayerPlaybackSpeed(String speed) {
    return 'Wiedergabegeschwindigkeit ${speed}x';
  }

  @override
  String get videoPlayerFullScreen => 'Vollbild';

  @override
  String get chatAttachmentVideoToggleControls => 'Videosteuerung umschalten';

  @override
  String get chatAttachmentVideoMute => 'Video stummschalten';

  @override
  String get chatAttachmentVideoUnmute => 'Video-Ton einschalten';

  @override
  String get chatAttachmentVideoPlay => 'Video abspielen';

  @override
  String get chatAttachmentVideoPause => 'Video anhalten';

  @override
  String get chatAttachmentVideoProgress => 'Videofortschritt';

  @override
  String get chatVideoPlaybackFailed =>
      'Dieses Video konnte nicht abgespielt werden.';

  @override
  String get chatImageCouldNotLoad => 'Bild konnte nicht geladen werden.';

  @override
  String get composerAutocompleteRoleMentionDescription =>
      'Benachrichtige Nutzer mit dieser Rolle, die die Berechtigung haben, diesen Kanal anzuzeigen.';

  @override
  String get composerAutocompleteSuggestions => 'Vorschläge';

  @override
  String get composerAutocompleteCommandsHeading => 'Befehle';

  @override
  String get composerAutocompleteChoicesHeading => 'Auswahl';

  @override
  String get composerAutocompleteOptionalArgumentsHeading =>
      'Optionale Argumente';

  @override
  String get composerAutocompleteMediaHeading => 'Medien';

  @override
  String get composerAutocompleteStickersHeading => 'Sticker';

  @override
  String get composerAutocompleteEmojisHeading => 'Emojis';

  @override
  String get composerAutocompleteGifsHeading => 'GIFs';

  @override
  String get composerAutocompleteNoGifs => 'Keine GIFs gefunden';

  @override
  String get composerCommandShrugDescription =>
      'Fügt ¯\\_(ツ)_/¯ zu deiner Nachricht hinzu.';

  @override
  String get composerCommandTableflipDescription =>
      'Fügt (╯°□°)╯︵ ┻━┻ an deine Nachricht an.';

  @override
  String get composerCommandUnflipDescription =>
      'Fügt ┬─┬ ノ( ゜-゜ノ) zu deiner Nachricht hinzu.';

  @override
  String get composerCommandMeDescription =>
      'Aktionsnachricht senden (wird kursiv angezeigt).';

  @override
  String get composerCommandSpoilerDescription =>
      'Spoiler-Nachricht senden (wird in Spoiler-Tags verpackt).';

  @override
  String get composerCommandTtsDescription =>
      'Text-to-Speech-Nachricht senden.';

  @override
  String get composerCommandNickDescription =>
      'Ändere deinen Spitznamen in dieser Community.';

  @override
  String get composerCommandKickDescription =>
      'Ein Mitglied aus dieser Community entfernen.';

  @override
  String get composerCommandBanDescription =>
      'Ein Mitglied aus dieser Community bannen.';

  @override
  String get composerCommandMsgDescription =>
      'Direktnachricht an einen Nutzer senden.';

  @override
  String get composerCommandSavedDescription => 'Gespeichertes Medium senden.';

  @override
  String get composerCommandStickerDescription => 'Sticker senden.';

  @override
  String get composerCommandGifDescription => 'GIF suchen und senden.';

  @override
  String get composerCommandMemberOption =>
      'Das Mitglied, das angesprochen werden soll.';

  @override
  String get composerCommandReasonOption => 'Grund (optional).';

  @override
  String get composerCommandMessageOption =>
      'Die Nachricht, die gesendet werden soll.';

  @override
  String get composerCommandQueryOption => 'Wonach gesucht werden soll.';

  @override
  String get composerCommandNicknameOption =>
      'Dein neuer Spitzname. Lass das Feld leer, um ihn zurückzusetzen.';

  @override
  String get composerCommandDeleteMessagesOption =>
      'Wie viele der letzten Nachrichten des Mitglieds gelöscht werden sollen.';

  @override
  String get composerCommandDeleteMessagesNone => 'Nichts löschen';

  @override
  String composerCommandDeleteMessagesDays(int count) {
    return 'Vorherige $count Tage';
  }

  @override
  String get composerCommandDeleteMessagesOneDay => 'Letzte 24 Stunden';

  @override
  String get composerCommandOptionRequired =>
      'Diese Option ist erforderlich. Bitte gib einen Wert an.';

  @override
  String get composerCommandClear => 'Befehl löschen';

  @override
  String composerCommandNicknameChanged(
    String previousNickname,
    String newNickname,
  ) {
    return 'Du hast deinen Spitznamen in dieser Community von **$previousNickname** zu **$newNickname** geändert.';
  }

  @override
  String get composerCommandUnknownUser => 'Unbekannter Nutzer';

  @override
  String composerCommandMsgFailed(String username) {
    return 'Nachricht an **$username** konnte nicht gesendet werden. Möglicherweise sind Direktnachrichten für diese Person deaktiviert oder du wurdest blockiert.';
  }

  @override
  String composerCommandOptionalMore(int count) {
    return '+ $count mehr';
  }

  @override
  String get addGuildModalTitle => 'Community hinzufügen';

  @override
  String get addGuildModalLandingDescription =>
      'Erstelle eine neue Community oder tritt einer bestehenden bei.';

  @override
  String get addGuildCreateCommunity => 'Community erstellen';

  @override
  String get addGuildJoinCommunity => 'Community beitreten';

  @override
  String get addGuildImportDiscordTemplate => 'Discord-Vorlage importieren';

  @override
  String get addGuildJoinTitle => 'Einer Community beitreten';

  @override
  String get addGuildJoinDescription =>
      'Gib den Einladungslink ein, um einer Community beizutreten.';

  @override
  String get addGuildInviteLinkLabel => 'Einladungslink';

  @override
  String get addGuildJoinSubmit => 'Community beitreten';

  @override
  String get addGuildInviteInvalid =>
      'Diese Einladung ist ungültig oder abgelaufen.';

  @override
  String get addGuildCreateTitle => 'Community erstellen';

  @override
  String get addGuildCreateDescription =>
      'Erstelle eine Community, in der du und deine Freunde chatten können.';

  @override
  String get addGuildCreateNameLabel => 'Community-Name';

  @override
  String get addGuildCreateSubmit => 'Community erstellen';

  @override
  String get addGuildCreateFailed =>
      'Konnte die Community nicht erstellen. Bitte versuche es erneut.';

  @override
  String get addGuildCreateClaimTitle => 'Deinen Account beanspruchen';

  @override
  String get addGuildCreateClaimDescription =>
      'Du musst zuerst deinen Account beanspruchen, bevor du eine Community erstellen kannst.';

  @override
  String get addGuildCreateVerifyTitle => 'E-Mail-Adresse bestätigen';

  @override
  String get addGuildCreateVerifyDescription =>
      'Du musst deine E-Mail-Adresse bestätigen, bevor du eine Community erstellen kannst.';

  @override
  String get addGuildCreateAnimatedIconUnsupported =>
      'Animierte Symbole werden beim Erstellen einer neuen Community nicht unterstützt. Verwende ein statisches Bild.';

  @override
  String get addGuildCreateGuidelinesBefore =>
      'Mit dem Erstellen einer Community stimmst du zu, die ';

  @override
  String addGuildCreateGuidelinesLink(String productName) {
    return '$productName Community-Richtlinien';
  }

  @override
  String get addGuildCreateSingleCommunityBlocked =>
      'Auf dieser Instanz gibt es nur eine Community. Zusätzliche Communities können nicht erstellt werden.';

  @override
  String get addGuildCreateChangeIcon => 'Symbol ändern';

  @override
  String get addGuildCreateIconLabel => 'Community-Icon';

  @override
  String get addGuildCreateIconHint =>
      'PNG, JPEG, WebP, AVIF, HEIC, HEIF, JXL, SVG. Max. 10 MB. Empfohlen: 512×512px';

  @override
  String get addGuildImportDescription =>
      'Füge eine Discord-Vorlagen-URL ein, um deren Struktur in eine neue Community zu importieren.';

  @override
  String get addGuildImportUrlLabel => 'Vorlagen-URL';

  @override
  String get addGuildImportUrlInvalid =>
      'Gib eine gültige Discord-Vorlagen-URL oder einen gültigen Code ein.';

  @override
  String get addGuildImportFetchFailed =>
      'Die Community-Vorlage konnte nicht abgerufen werden. Die Vorlage existiert möglicherweise nicht oder der externe Dienst ist nicht verfügbar.';

  @override
  String get addGuildImportInvalidResponse =>
      'Das sieht nicht wie eine gültige Vorlagenantwort aus.';

  @override
  String get addGuildImportTemplateLabel => 'Vorlage';

  @override
  String addGuildImportTemplateStats(
    int textChannelCount,
    int voiceChannelCount,
    int categoryCount,
    int roleCount,
  ) {
    return '$textChannelCount Text, $voiceChannelCount Sprach, $categoryCount Kategorien, $roleCount Rollen';
  }

  @override
  String get addGuildImportRemoveIcon => 'Symbol entfernen';

  @override
  String get addGuildImportTemplateInvalid =>
      'Die Community-Vorlagendaten sind ungültig oder fehlerhaft.';

  @override
  String get chatMessageRemoveAllReactionsConfirmTitle =>
      'Alle Reaktionen entfernen';

  @override
  String get chatMessageRemoveAllReactionsConfirmDescription =>
      'Möchten Sie wirklich alle Reaktionen von dieser Nachricht entfernen?';

  @override
  String get chatMessagePinConfirm => 'Anpinnen';

  @override
  String get chatMessagePinConfirmDescription =>
      'Diese Nachricht für alle sichtbar im Kanal anpinnen.';

  @override
  String get chatMessageUnpinConfirmTitle => 'Anheftung der Nachricht aufheben';

  @override
  String get chatMessageUnpinConfirmDescription =>
      'Diesen Pin in die Vergangenheit schicken?';

  @override
  String systemPinMessage(
    String username,
    String messageLink,
    String allPinsLink,
  ) {
    return '$username hat $messageLink in diesem Kanal angepinnt. Alle angepinnten Nachrichten anzeigen: $allPinsLink.';
  }

  @override
  String get systemPinMessageMessageLink => 'eine Nachricht';

  @override
  String get systemPinMessageAllPinsLink => 'alle angepinnten Nachrichten';

  @override
  String get channelPinsEmptyTitle => 'Keine angepinnten Nachrichten';

  @override
  String get channelPinsEmptyDescription =>
      'Angepinnte Nachrichten werden hier angezeigt.';

  @override
  String get channelDetailsFallbackTitle => 'Details';

  @override
  String channelDetailsGroupDmSubtitle(int count) {
    return 'Gruppen-DM · $count Mitglieder';
  }

  @override
  String channelDetailsCloseDmDescription(String name) {
    return 'Gespräch mit $name schließen?';
  }

  @override
  String channelDetailsLeaveGroupDescription(String name) {
    return 'Gruppe verlassen $name?';
  }

  @override
  String get channelDetailsChannelSettingsTitle => 'Kanaleinstellungen';

  @override
  String get channelDetailsGroupSettingsTitle => 'Gruppeneinstellungen';

  @override
  String get channelDetailsDmSettingsTitle => 'DM-Einstellungen';

  @override
  String get channelDetailsInvitePeople => 'Leute einladen';

  @override
  String get channelDetailsCopyLink => 'Link kopieren';

  @override
  String get channelMenuCopyChannelLink => 'Kanallink kopieren';

  @override
  String get channelMenuCopyRedirectLink => 'Weiterleitungslink kopieren';

  @override
  String get channelDetailsAddFriendsToGroup => 'Freunde zur Gruppe hinzufügen';

  @override
  String get channelDetailsGroupInvites => 'Gruppeneinladungen';

  @override
  String get channelDetailsEditChannel => 'Kanal bearbeiten';

  @override
  String get channelDetailsDeleteChannel => 'Kanal löschen';

  @override
  String get channelSettingsEditCategory => 'Kategorie bearbeiten';

  @override
  String get channelSettingsTabOverview => 'Übersicht';

  @override
  String get channelSettingsTabPermissions => 'Berechtigungen';

  @override
  String get channelSettingsTabInvites => 'Einladungen';

  @override
  String get channelSettingsTabWebhooks => 'Webhooks';

  @override
  String get channelSettingsDeleteChannel => 'Kanal löschen';

  @override
  String channelSettingsDeleteChannelConfirm(String channelName) {
    return 'Möchtest du $channelName wirklich löschen? Das kann nicht rückgängig gemacht werden.';
  }

  @override
  String channelSettingsDeleteCategoryConfirm(String categoryName) {
    return 'Möchtest du $categoryName wirklich löschen? Das kann nicht rückgängig gemacht werden.';
  }

  @override
  String get channelSettingsDeleteCategory => 'Kategorie löschen';

  @override
  String get channelSettingsChannelUpdated => 'Kanal aktualisiert';

  @override
  String get channelSettingsChannelName => 'Kanalname';

  @override
  String get channelSettingsCategoryName => 'Kategoriename';

  @override
  String get channelSettingsMyCategory => 'Meine Kategorie';

  @override
  String get categoryExpandCategory => 'Kategorie erweitern';

  @override
  String get categoryCollapseCategory => 'Kategorie einklappen';

  @override
  String get categoryExpandAllCategories => 'Alle Kategorien erweitern';

  @override
  String get categoryCollapseAllCategories => 'Alle Kategorien einklappen';

  @override
  String get categoryMuteCategory => 'Kategorie stummschalten';

  @override
  String get categoryUnmuteCategory => 'Kategorie-Stummschaltung aufheben';

  @override
  String get categoryCopyCategoryId => 'Kategorie-ID kopieren';

  @override
  String get categoryIdCopied => 'Kategorie-ID kopiert';

  @override
  String get channelSettingsChannelNamePlaceholder => 'Allgemein';

  @override
  String get channelSettingsUrl => 'URL';

  @override
  String get channelSettingsUrlPlaceholder => 'https://example.com';

  @override
  String get channelSettingsTopic => 'Thema';

  @override
  String get channelSettingsTopicPlaceholder =>
      'Thema zu diesem Kanal hinzufügen';

  @override
  String get channelSettingsInsertEmoji => 'Emoji einfügen';

  @override
  String get channelSettingsTopicTooLongTitle => 'Kanalthema ist zu lang.';

  @override
  String get channelSettingsTopicTooLongMessage =>
      'Kürze das Thema und versuche es erneut.';

  @override
  String get channelSettingsSlowmode => 'Slow-Modus';

  @override
  String channelSettingsSlowmodeDescription(
    String bypassSlowmodePermissionLabel,
  ) {
    return 'Wartezeit zwischen Nachrichten. \"$bypassSlowmodePermissionLabel\" kann diese umgehen.';
  }

  @override
  String get channelSettingsSlowmodeOff => 'Aus';

  @override
  String channelSettingsSlowmodeSeconds(int seconds) {
    return '$seconds Sekunden';
  }

  @override
  String channelSettingsSlowmodeMinutes(int minutes) {
    return '$minutes Minuten';
  }

  @override
  String channelSettingsSlowmodeHours(int hours) {
    return '$hours Stunden';
  }

  @override
  String channelSettingsSlowmodeOneMinute(int oneMinute) {
    return '$oneMinute Minute';
  }

  @override
  String channelSettingsSlowmodeOneHour(int oneHour) {
    return '$oneHour Stunde';
  }

  @override
  String get channelSettingsVoiceQuality => 'Sprachqualität';

  @override
  String get channelSettingsVoiceQualityDescription =>
      'Höhere Bitrate = bessere Qualität und höherer Bandbreitenverbrauch.';

  @override
  String channelSettingsVoiceQualityKbps(int kilobits) {
    return '$kilobits kbps';
  }

  @override
  String get channelSettingsParticipantLimit => 'Teilnehmerlimit';

  @override
  String get channelSettingsParticipantLimitDescription =>
      'Maximale Mitglieder, die gleichzeitig beitreten können. 0 bedeutet unbegrenzt.';

  @override
  String channelSettingsParticipantLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Teilnehmer',
      one: '1 Teilnehmer',
      zero: '∞ Keine Beschränkung',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsConnectionLimit => 'Verbindungslimit';

  @override
  String get channelSettingsConnectionLimitDescription =>
      'Maximale aktive Verbindungen, die ein Mitglied in diesem Kanal aufrechterhalten kann.';

  @override
  String channelSettingsConnectionLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Verbindungen',
      one: '1 Verbindung',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsVoiceRegion => 'Sprachregion';

  @override
  String get channelSettingsVoiceRegionDescription =>
      'Wähle eine Sprachregion für diesen Kanal. Automatisch verwendet die nächstgelegene Region.';

  @override
  String get channelSettingsVoiceRegionAutomatic => 'Automatisch';

  @override
  String get channelSettingsVoiceRegionsLoadFailed =>
      'Sprachregionen konnten nicht geladen werden';

  @override
  String get channelSettingsVoiceRegionsLoadFailedDescription =>
      'Versuch es später noch einmal.';

  @override
  String channelSettingsMatureContentSectionDescription(String scopeLevel) {
    return 'Überschreibe die Einstellung auf $scopeLevel-Ebene für diesen Kanal. Inhalte für Erwachsene werden vor dem Betreten hinter einem Tor angezeigt.';
  }

  @override
  String get channelSettingsMatureContentInherit => 'Übernehmen';

  @override
  String get channelSettingsMatureContentOn => 'An';

  @override
  String get channelSettingsMatureContentOff => 'Aus';

  @override
  String get channelSettingsMatureContentOnDescription =>
      'Kennzeichnet diesen Kanal als für ein erwachsenes Publikum bestimmt.';

  @override
  String get channelSettingsMatureContentOffDescription =>
      'Lass diesen Kanal für Inhalte für Erwachsene unbeschränkt.';

  @override
  String channelSettingsMatureContentInheritsOn(String inheritedSourceLabel) {
    return 'Übernommen von $inheritedSourceLabel: an';
  }

  @override
  String channelSettingsMatureContentInheritsOff(String inheritedSourceLabel) {
    return 'Übernommen von $inheritedSourceLabel: aus';
  }

  @override
  String get channelSettingsMatureContentCategoryScope => 'Kategorie';

  @override
  String get channelSettingsMatureContentCommunityScope => 'Community';

  @override
  String get channelSettingsContentWarningToggle =>
      'In diesem Kanal eine Inhaltswarnung anzeigen';

  @override
  String get channelSettingsContentWarningToggleDescription =>
      'Zeigt eine Zustimmungsaufforderung an, bevor dieser Kanal betreten wird.';

  @override
  String get channelSettingsContentWarningText =>
      'Benutzerdefinierter Warntext';

  @override
  String get channelSettingsContentWarningDefault =>
      'Dieser Inhalt ist sensibel.';

  @override
  String get channelSettingsUnknownRole => 'Unbekannte Rolle';

  @override
  String get channelSettingsUnknownUser => 'Unbekannter Nutzer';

  @override
  String get channelSettingsEveryoneRole => '@everyone';

  @override
  String get channelSettingsPermissionsAccessOverrides =>
      'Zugriffsüberschreibungen';

  @override
  String channelSettingsPermissionsEditAccessFor(String name) {
    return 'Zugriff für $name bearbeiten';
  }

  @override
  String get channelSettingsPermissionsBackToOverrides =>
      'Zurück zu den Überschreibungen';

  @override
  String get channelSettingsPermissionsConfigureBaseAccess =>
      'Basiszugriff für diesen Kanal konfigurieren';

  @override
  String get channelSettingsPermissionsConfigureRoleOverrides =>
      'Berechtigungsüberschreibungen für diese Rolle konfigurieren';

  @override
  String get channelSettingsPermissionsConfigureMemberOverrides =>
      'Berechtigungsüberschreibungen für dieses Mitglied konfigurieren';

  @override
  String get channelSettingsPermissionsSearchPlaceholder =>
      'Berechtigungen suchen …';

  @override
  String get channelSettingsPermissionsChannelAccessUpdated =>
      'Kanalzugriff aktualisiert';

  @override
  String get channelSettingsPermissionsTitle => 'Zugriffskontrolle';

  @override
  String get channelSettingsPermissionsSyncedWithParentPrefix =>
      'Dieser Kanal ist mit der übergeordneten Kategorie synchronisiert ';

  @override
  String get channelSettingsPermissionsSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentPrefix =>
      'Dieser Kanal ist nicht mit der übergeordneten Kategorie synchronisiert ';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsSyncWithCategory =>
      'Mit Kategorie synchronisieren';

  @override
  String get channelSettingsPermissionsSyncedWithParentToast =>
      'Kanal mit übergeordneter Kategorie synchronisiert';

  @override
  String get channelSettingsPermissionsAddOverride =>
      'Berechtigungsüberschreibung hinzufügen';

  @override
  String get channelSettingsPermissionsSearchRolesOrMembers =>
      'Rollen oder Mitglieder suchen …';

  @override
  String get channelSettingsDeleteInvite => 'Einladung löschen';

  @override
  String get channelSettingsDeleteInviteConfirm =>
      'Diese Einladung löschen? Kann nicht rückgängig gemacht werden.';

  @override
  String get channelSettingsCopyInviteCode => 'Einladungscode kopieren';

  @override
  String get channelSettingsCopyInviteUrl => 'Einladungs-URL kopieren';

  @override
  String get channelSettingsWebhookCreated => 'Webhook erstellt';

  @override
  String get channelSettingsWebhookCreateFailed =>
      'Webhook konnte nicht erstellt werden';

  @override
  String get channelSettingsCreateWebhook => 'Webhook erstellen';

  @override
  String get channelSettingsInvitesDescription =>
      'Einladungslinks für diesen Kanal verwalten.';

  @override
  String get channelSettingsInvitesCreate => 'Einladung erstellen';

  @override
  String get channelSettingsInvitesEmpty => 'Keine Einladungslinks';

  @override
  String get channelSettingsInvitesEmptyDescription =>
      'Dieser Kanal hat noch keine Einladungslinks. Erstelle einen, um Leute in diesen Kanal einzuladen.';

  @override
  String get channelSettingsInvitesLoadFailedDescription =>
      'Beim Laden der Einladungslinks für diesen Kanal ist ein Fehler aufgetreten. Versuche es erneut.';

  @override
  String get channelSettingsWebhooksDescription =>
      'Eingehende Webhooks verwalten, die Nachrichten in diesen Kanal posten können.';

  @override
  String get channelSettingsWebhooksEmpty => 'Keine Webhooks';

  @override
  String get channelSettingsWebhooksEmptyDescription =>
      'Für diesen Kanal sind keine Webhooks konfiguriert. Erstelle einen Webhook, damit externe Anwendungen Nachrichten posten können.';

  @override
  String get channelSettingsWebhooksUnsupported =>
      'Dieser Kanal unterstützt keine Webhooks.';

  @override
  String channelSettingsWebhooksPermissionRequired(String permission) {
    return 'Du benötigst die Berechtigung \"$permission\", um Webhooks für diesen Kanal anzuzeigen und zu bearbeiten.';
  }

  @override
  String get channelSettingsWebhooksLoadFailedTitle =>
      'Webhooks konnten nicht geladen werden';

  @override
  String get channelSettingsWebhooksLoadFailedDescription =>
      'Beim Laden der Webhooks für diesen Kanal ist ein Fehler aufgetreten. Versuche es erneut.';

  @override
  String channelSettingsWebhooksCreatedBy(String creator, String date) {
    return 'Erstellt von $creator am $date';
  }

  @override
  String get channelSettingsWebhooksAvatar => 'Avatar';

  @override
  String get channelSettingsWebhooksUploadImage => 'Bild hochladen';

  @override
  String get channelSettingsWebhooksRemove => 'Entfernen';

  @override
  String get channelSettingsWebhooksName => 'Name';

  @override
  String get channelSettingsWebhooksNamePlaceholder => 'Webhook-Name';

  @override
  String get channelSettingsWebhooksChannel => 'Kanal';

  @override
  String get channelSettingsWebhooksUrl => 'Webhook-URL';

  @override
  String get channelSettingsWebhooksCopyUrl => 'Webhook-URL kopieren';

  @override
  String get channelSettingsWebhooksDelete => 'Webhook löschen';

  @override
  String get channelSettingsWebhooksDeleteFailed =>
      'Webhook konnte nicht gelöscht werden';

  @override
  String get channelSettingsWebhooksDeleteConfirm =>
      'Diesen Webhook löschen? Das kann nicht rückgängig gemacht werden.';

  @override
  String get channelSettingsWebhookTryAgainInAMoment =>
      'Versuch es später noch einmal.';

  @override
  String get channelMenuOpenChat => 'Chat öffnen';

  @override
  String get channelMenuDuplicateChannel => 'Kanal duplizieren';

  @override
  String channelDuplicateHelper(String channelName) {
    return 'Der neue Kanal übernimmt die Berechtigungen von $channelName.';
  }

  @override
  String channelDuplicateVoiceHelper(String channelName) {
    return 'Der neue Sprachkanal übernimmt die Berechtigungen, das Benutzerlimit und die Bitrate von $channelName.';
  }

  @override
  String get channelMenuMoveToCategory => 'In Kategorie verschieben';

  @override
  String get channelMenuNoCategory => 'Keine Kategorie';

  @override
  String get channelMoveCategoryFullTitle => 'Kategorie voll';

  @override
  String channelMoveCategoryFullMessage(int maxChannelsPerCategory) {
    return 'Diese Kategorie enthält bereits die maximale Anzahl von $maxChannelsPerCategory Kanälen.';
  }

  @override
  String get channelMenuResetMatureContentAgreeState =>
      'Vereinbarung zu nicht jugendfreien Inhalten zurücksetzen';

  @override
  String get channelMenuDeleteMyMessagesTitle =>
      'Eigene Nachrichten in diesem Kanal löschen?';

  @override
  String get channelMenuDeleteMyMessagesDescription =>
      'Dadurch werden alle Nachrichten, die du jemals in diesem Kanal gesendet hast, dauerhaft gelöscht. Dies kann nicht rückgängig gemacht werden.';

  @override
  String get channelMenuDeleteMyMessagesConfirm => 'Meine Nachrichten löschen';

  @override
  String get channelMenuDeletedYourMessages =>
      'Deine Nachrichten wurden gelöscht';

  @override
  String get channelMenuCouldNotDeleteYourMessages =>
      'Nachrichten konnten nicht gelöscht werden';

  @override
  String get channelDetailsSystemMessage => 'Systemnachricht';

  @override
  String get channelDetailsTextChannel => 'Textkanal';

  @override
  String get channelDetailsVoiceChannel => 'Sprachkanal';

  @override
  String get channelDetailsCategory => 'Kategorie';

  @override
  String get channelDetailsLinkChannel => 'Kanal verknüpfen';

  @override
  String get channelDetailsGenericChannel => 'Kanal';

  @override
  String get channelDetailsMutedConversation =>
      'Unterhaltungen stummgeschaltet';

  @override
  String get channelDetailsUnmutedConversation =>
      'Unterhaltung stummgeschaltet';

  @override
  String get channelDetailsMutedChannel => 'Kanal stummgeschaltet';

  @override
  String get channelDetailsUnmutedChannel => 'Kanal stummgeschaltet';

  @override
  String get channelDetailsNotificationSettingsUpdated =>
      'Benachrichtigungseinstellungen aktualisiert';

  @override
  String get channelDetailsTabMembers => 'Mitglieder';

  @override
  String get channelDetailsTabPins => 'Angepinnte Nachrichten';

  @override
  String get channelDetailsActionMute => 'Stummschalten';

  @override
  String get channelDetailsActionUnmute => 'Stummschaltung aufheben';

  @override
  String get channelDetailsActionSearch => 'Suchen';

  @override
  String get channelDetailsActionMore => 'Mehr';

  @override
  String get channelDetailsMembersEmptyTitle => 'Keine Mitglieder vorhanden';

  @override
  String get channelDetailsMembersEmptyBody =>
      'Mitglieder werden hier angezeigt, sobald die Community-Daten geladen wurden.';

  @override
  String get memberListPermissionDeniedTitle =>
      'Mitglieder können nicht angezeigt werden';

  @override
  String get memberListPermissionDeniedBody =>
      'Du kannst die Mitglieder dieses Kanals in dieser Community nicht sehen';

  @override
  String get memberListUnavailableTitle => 'Mitgliederliste nicht verfügbar';

  @override
  String get memberListUnavailableBody =>
      'Mitgliederlisten sind in dieser Community vorübergehend nicht verfügbar';

  @override
  String get channelDetailsPinsLoadFailedTitle =>
      'Pins konnten nicht geladen werden';

  @override
  String get channelDetailsPinsGuildEndHint =>
      'Mitglieder mit der Berechtigung \"Nachrichten anheften\" können Nachrichten anheften, die für alle sichtbar sind.';

  @override
  String get channelDetailsPinsDmEndHint =>
      'Du kannst Nachrichten in diesem Chat für alle anpinnen.';

  @override
  String get channelDetailsPinsEndReached => 'Du hast das Ende erreicht';

  @override
  String get channelHeaderPinnedMessages => 'Angepinnte Nachrichten';

  @override
  String get channelHeaderPinnedMessagesUnread =>
      'Angeheftete Nachrichten, ungelesen';

  @override
  String get channelHeaderMemberList => 'Mitgliederliste';

  @override
  String get channelHeaderInbox => 'Posteingang';

  @override
  String get channelHeaderNotificationSettingsMuted =>
      'Benachrichtigungseinstellungen, stummgeschaltet';

  @override
  String get channelHeaderOpenDetails => 'Kanaldetails öffnen';

  @override
  String get channelDetailsSearchTitle => 'Suchen';

  @override
  String get channelDetailsSearchHint => 'Nachrichten suchen';

  @override
  String get channelDetailsSearchFilterFrom => 'Von';

  @override
  String get channelDetailsSearchFilterHas => 'Enthält';

  @override
  String get channelDetailsSearchFilterIn => 'In';

  @override
  String get channelDetailsSearchFilterMentions => 'Erwähnungen';

  @override
  String get channelDetailsSearchFilterMore => 'Mehr';

  @override
  String get channelDetailsSearchMoreFiltersActive => 'Aktiv';

  @override
  String channelDetailsSearchChannelsCount(int count) {
    return '$count Kanäle';
  }

  @override
  String channelDetailsSearchUsersCount(int count) {
    return '$count Nutzer';
  }

  @override
  String get channelDetailsSearchAuthorTypeUser => 'Benutzer';

  @override
  String get channelDetailsSearchAuthorTypeBot => 'Bot';

  @override
  String get channelDetailsSearchAuthorTypeWebhook => 'Webhook';

  @override
  String get channelDetailsSearchFilterByChannel => 'Nach Kanal filtern';

  @override
  String get channelDetailsSearchChannelsHint => 'Kanäle suchen';

  @override
  String get channelDetailsSearchChannelsEmpty => 'Keine Kanäle gefunden';

  @override
  String get channelDetailsSearchMoreFiltersPinned => 'Angeheftet';

  @override
  String get channelDetailsSearchPinnedTrue => 'Nur angeheftete';

  @override
  String get channelDetailsSearchPinnedFalse => 'Ohne angeheftete';

  @override
  String get channelDetailsSearchClearFilter => 'Löschen';

  @override
  String get channelDetailsSearchMoreFiltersAuthorType => 'Art des Autors';

  @override
  String get channelDetailsSearchMoreFiltersDate => 'Datum';

  @override
  String get channelDetailsSearchMoreFiltersDateMode => 'Datumsmodus';

  @override
  String get channelDetailsSearchMoreFiltersPickDate => 'Datum auswählen';

  @override
  String get channelDetailsSearchMoreFiltersLink => 'Link-Hostname';

  @override
  String get channelDetailsSearchMoreFiltersFileName => 'Dateiname enthält';

  @override
  String get channelDetailsSearchMoreFiltersFileType => 'Dateiendung';

  @override
  String get channelDetailsSearchContentPoll => 'Umfrage';

  @override
  String get channelDetailsSearchContentPollDescription =>
      'Nachrichten mit einer Umfrage';

  @override
  String get channelDetailsSearchContentForward => 'Weiterleiten';

  @override
  String get channelDetailsSearchContentForwardDescription =>
      'Weitergeleitete Nachrichten';

  @override
  String get channelDetailsSearchFilterSort => 'Sortieren';

  @override
  String get channelHeaderSearchFiltersTitle => 'Suchfilter';

  @override
  String get channelHeaderSearchRecentTitle => 'Letzte Suchanfragen';

  @override
  String get channelHeaderSearchUsersTitle => 'Nutzer';

  @override
  String get channelHeaderSearchChannelsTitle => 'Kanäle';

  @override
  String get channelHeaderSearchValuesTitle => 'Werte';

  @override
  String get channelHeaderSearchDatesTitle => 'Daten';

  @override
  String get channelHeaderSearchDefaultBadge => 'Standard';

  @override
  String get channelHeaderSearchClearHistory => 'Löschen';

  @override
  String get channelSearchRemoveRecent => 'Aus den letzten Suchen entfernen';

  @override
  String get channelSearchFiltersButton => 'Filter';

  @override
  String get channelSearchFilterMenuTitle => 'Ergebnisse filtern';

  @override
  String get channelSearchFilterFromLabel => 'Von einer bestimmten Person';

  @override
  String get channelSearchFilterMentionsLabel =>
      'Erwähnt eine bestimmte Person';

  @override
  String get channelSearchFilterHasLabel =>
      'Enthält einen Link, eine Datei oder eine Einbettung';

  @override
  String get channelSearchFilterInLabel => 'In einem bestimmten Kanal';

  @override
  String get channelSearchFilterDuringLabel => 'An einem Datum gesendet';

  @override
  String get channelSearchFilterBeforeLabel => 'Vor einem Datum gesendet';

  @override
  String get channelSearchFilterAfterLabel => 'Nach einem Datum gesendet';

  @override
  String get channelSearchFilterPinnedLabel =>
      'Angeheftet oder nicht angeheftet';

  @override
  String get channelSearchFilterAuthorTypeLabel => 'Nach Art des Autors';

  @override
  String get channelSearchDateToday => 'Heute';

  @override
  String get channelSearchDateYesterday => 'Gestern';

  @override
  String get channelSearchTabMessages => 'Nachrichten';

  @override
  String get channelSearchTabImages => 'Bilder';

  @override
  String get channelSearchTabPins => 'Angepinnte Nachrichten';

  @override
  String get channelSearchTabLinks => 'Links';

  @override
  String get channelSearchTabFiles => 'Dateien';

  @override
  String channelSearchTabCount(String label, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$label ($countString)';
  }

  @override
  String get channelSearchOpenFailedTitle =>
      'Suchergebnis konnte nicht geöffnet werden';

  @override
  String get channelSearchOpenFailedBody =>
      'Diese Nachricht existiert nicht mehr oder du hast den Zugriff auf die Unterhaltung verloren.';

  @override
  String get channelSearchErrorTitle => 'Fehler';

  @override
  String get channelSearchErrorFallback =>
      'Bei der Suche ist ein Fehler aufgetreten.';

  @override
  String get channelSearchLoadMoreFailed =>
      'Weitere Ergebnisse konnten nicht geladen werden.';

  @override
  String get channelSearchTryAgain => 'Erneut versuchen';

  @override
  String get channelSearchNothingToSearchTitle => 'Nichts zu suchen';

  @override
  String channelSearchNothingToSearchBody(String query) {
    return 'Kein Teil von $query konnte angewendet werden. Korrigiere den unterstrichenen Wert oder gib einen Suchbegriff ein.';
  }

  @override
  String channelSearchPageLimitNotice(int maxPages) {
    final intl.NumberFormat maxPagesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String maxPagesString = maxPagesNumberFormat.format(maxPages);

    return 'Es können nur die ersten $maxPagesString Ergebnisseiten angezeigt werden. Versuche eine genauere Suche.';
  }

  @override
  String uiPaginationGoToPage(int page) {
    return 'Zu Seite $page gehen';
  }

  @override
  String get uiPaginationJumpToPage => 'Zu Seite springen';

  @override
  String get uiPaginationPageInputLabel => 'Zu Seite gehen';

  @override
  String channelSearchScopeStatus(String label) {
    return 'Suchbereich: $label';
  }

  @override
  String channelSearchSortStatus(String label) {
    return 'Sortierung: $label';
  }

  @override
  String get channelHeaderSearchFilterDescFrom => 'ein Nutzer';

  @override
  String get channelHeaderSearchFilterDescMentions => 'ein Nutzer';

  @override
  String get channelHeaderSearchFilterDescHas =>
      'Link, Einbettung, Bild, Video, Ton, Datei, Sticker, …';

  @override
  String get channelHeaderSearchFilterDescBefore => 'ein Datum oder Zeitraum';

  @override
  String get channelHeaderSearchFilterDescOn => 'ein Datum oder Zeitraum';

  @override
  String get channelHeaderSearchFilterDescDuring => 'ein Datum oder Zeitraum';

  @override
  String get channelHeaderSearchFilterDescAfter => 'ein Datum oder Zeitraum';

  @override
  String get channelHeaderSearchFilterDescIn => 'ein Kanal';

  @override
  String get channelHeaderSearchFilterDescPinned => 'wahr oder falsch';

  @override
  String get channelHeaderSearchFilterDescAuthorType =>
      'Nutzer, Bot oder Webhook';

  @override
  String get channelHeaderSearchFilterDescLinkFrom =>
      'ein Hostname, z. B. example.com';

  @override
  String get channelHeaderSearchFilterDescFileName =>
      'Teil des Dateinamens eines Anhangs';

  @override
  String get channelHeaderSearchFilterDescFileType =>
      'eine Dateierweiterung, z. B. png';

  @override
  String get channelHeaderSearchFilterDescSort => 'Zeitstempel oder Relevanz';

  @override
  String get channelHeaderSearchFilterDescOrder => 'auf- oder absteigend';

  @override
  String get channelHeaderSearchFilterDescExcludeUser =>
      'einen Nutzer ausschließen';

  @override
  String channelHeaderSearchFilterDescExcludeHas(String values) {
    return '$values ausschließen';
  }

  @override
  String get channelHeaderSearchFilterDescExcludeIn =>
      'einen Kanal ausschließen';

  @override
  String get channelHeaderSearchFilterDescExcludeLink =>
      'einen Hostnamen ausschließen, z. B. example.com';

  @override
  String get channelHeaderSearchFilterDescExcludeFileName =>
      'Teil des Dateinamens eines Anhangs ausschließen';

  @override
  String get channelHeaderSearchFilterDescExcludeFileType =>
      'eine Dateierweiterung ausschließen, z. B. png';

  @override
  String channelHeaderSearchScopeButtonLabel(String label) {
    return 'Suchbereich: $label';
  }

  @override
  String get channelHeaderSearchSuggestionsLabel => 'Suchvorschläge';

  @override
  String get channelHeaderSearchShortcutsHint =>
      'Pfeiltasten blättern durch Vorschläge. Eingabe wählt aus, Escape leert, Tab geht weiter.';

  @override
  String channelHeaderSearchSuggestionsAvailable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Vorschläge verfügbar',
      one: '1 Vorschlag verfügbar',
    );
    return '$_temp0';
  }

  @override
  String channelHeaderSearchSuggestionPosition(int position, int total) {
    return 'Vorschlag $position von $total';
  }

  @override
  String get channelHeaderSearchUnnamedChannel => 'Unbenannt';

  @override
  String get channelSearchDateNow => 'Jetzt';

  @override
  String channelDetailsSearchResultCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Ergebnisse',
      one: '1 Ergebnis',
    );
    return '$_temp0';
  }

  @override
  String get channelDetailsSearchFilterByUser => 'Nach Nutzer filtern';

  @override
  String get channelDetailsSearchFilterByContent => 'Nach Inhalt filtern';

  @override
  String get channelDetailsSearchSortBy => 'Suchergebnisse sortieren nach';

  @override
  String get channelDetailsSearchIn => 'Suchen in';

  @override
  String get channelDetailsSearchEmptyTitle => 'In dieser Unterhaltung suchen';

  @override
  String get channelDetailsSearchEmptyBody =>
      'Gib Text, einen Autor oder einen Inhaltsfilter ein, um Nachrichten zu finden.';

  @override
  String get channelDetailsSearchIndexingTitle =>
      'Nachrichten werden indiziert';

  @override
  String get channelDetailsSearchIndexingBody =>
      'Versuche es kurz darauf erneut, sobald die Suche diesen Bereich indiziert hat.';

  @override
  String get channelDetailsSearchNoResultsTitle => 'Keine Ergebnisse';

  @override
  String get channelDetailsSearchNoResultsBody =>
      'Versuche es mit anderen Suchbegriffen oder Filtern.';

  @override
  String get channelDetailsMembersOnline => 'Online';

  @override
  String get channelDetailsMembersOffline => 'Offline';

  @override
  String get channelDetailsMemberYou => 'Du';

  @override
  String get channelDetailsSearchUsersHint => 'Nutzer suchen';

  @override
  String get channelDetailsSearchUsersTypeToSearch =>
      'Tippe, um Mitglieder zu suchen';

  @override
  String get channelDetailsSearchUsersEmpty => 'Keine Benutzer gefunden';

  @override
  String get channelDetailsSearchUsersNoAvailable => 'Keine Benutzer verfügbar';

  @override
  String get channelDetailsDone => 'Fertig';

  @override
  String get channelDetailsHasFilterPrompt =>
      'Nachrichten anzeigen, die Folgendes enthalten:';

  @override
  String get channelDetailsRetry => 'Erneut versuchen';

  @override
  String get channelDetailsPinnedMessageTitle => 'Angeheftete Nachricht';

  @override
  String get channelDetailsSearchResultTitle => 'Suchergebnis';

  @override
  String get channelDetailsJumpToMessage => 'Zur Nachricht springen';

  @override
  String get channelDetailsUnpinMessage => 'Anheftung der Nachricht aufheben';

  @override
  String get channelDetailsCopyMessageLink => 'Nachrichtenlink kopieren';

  @override
  String get channelDetailsCopyMessageId => 'Nachrichten-ID kopieren';

  @override
  String get channelDetailsMessageUnpinned =>
      'Anheftung der Nachricht aufgehoben';

  @override
  String get channelDetailsSearchScopeCurrentCommunity => 'Aktuelle Community';

  @override
  String get channelDetailsSearchScopeCurrentDm => 'Aktuelle DM';

  @override
  String get channelDetailsSearchScopeAllCommunities => 'Alle Communitys';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuild =>
      'Nur Direktnachrichten';

  @override
  String get channelDetailsSearchScopeAllDms => 'Alle DMs';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuild => 'Nur offene DMs';

  @override
  String get channelDetailsSearchScopeOpenDms => 'Offene DMs';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunities =>
      'Alle DMs + Communitys';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunities =>
      'Offene DMs + Communitys';

  @override
  String get channelDetailsSearchScopeCurrentCommunityDescription =>
      'Nur in dieser Community suchen';

  @override
  String get channelDetailsSearchScopeCurrentDmDescription =>
      'Nur in der aktuellen DM suchen';

  @override
  String get channelDetailsSearchScopeAllCommunitiesDescription =>
      'In allen Communities, in denen du dich gerade befindest';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuildDescription =>
      'Nur in allen DMs, in denen du jemals warst';

  @override
  String get channelDetailsSearchScopeAllDmsDescription =>
      'In allen DMs, in denen du jemals warst';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuildDescription =>
      'In all deinen offenen DMs';

  @override
  String get channelDetailsSearchScopeOpenDmsDescription =>
      'In allen offenen Direktnachrichten';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunitiesDescription =>
      'In allen DMs, in denen du je warst + allen Communities, in denen du gerade bist';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunitiesDescription =>
      'In allen offenen Direktnachrichten + allen Communities, in denen du gerade bist';

  @override
  String get channelDetailsSearchSortNewest => 'Neueste zuerst';

  @override
  String get channelDetailsSearchSortOldest => 'Älteste zuerst';

  @override
  String get channelDetailsSearchSortRelevance => 'Relevanteste';

  @override
  String get channelDetailsSearchSortNewestDescription =>
      'Neueste Nachrichten zuerst anzeigen';

  @override
  String get channelDetailsSearchSortOldestDescription =>
      'Älteste Nachrichten zuerst anzeigen';

  @override
  String get channelDetailsSearchSortRelevanceDescription =>
      'Relevanteste Nachrichten zuerst anzeigen';

  @override
  String get channelDetailsSearchContentImage => 'Bild-Upload';

  @override
  String get channelDetailsSearchContentVideo => 'Video-Upload';

  @override
  String get channelDetailsSearchContentAudio => 'Audio-Upload';

  @override
  String get channelDetailsSearchContentFile => 'Dateiupload';

  @override
  String get channelDetailsSearchContentLink => 'Link';

  @override
  String get channelDetailsSearchContentEmbed => 'Linkvorschau oder Einbettung';

  @override
  String get channelDetailsSearchContentSticker => 'Sticker';

  @override
  String get channelDetailsSearchContentImageDescription =>
      'Nur hochgeladene Bilder';

  @override
  String get channelDetailsSearchContentVideoDescription =>
      'Nur hochgeladene Videos';

  @override
  String get channelDetailsSearchContentAudioDescription =>
      'Nur hochgeladene Audiodateien';

  @override
  String get channelDetailsSearchContentFileDescription =>
      'Beliebiger hochgeladener Anhang';

  @override
  String get channelDetailsSearchContentLinkDescription =>
      'URL im Nachrichtentext eingegeben';

  @override
  String get channelDetailsSearchContentEmbedDescription =>
      'Abgerufene Vorschauen und Rich Embeds, keine Uploads';

  @override
  String get channelDetailsSearchContentStickerDescription =>
      'Sticker an die Nachricht angehängt';

  @override
  String channelDetailsSearchContentTypesCount(int count) {
    return '$count Typen';
  }

  @override
  String get personalNotesTitle => 'Persönliche Notizen';

  @override
  String get personalNotesSubtitle =>
      'Dein privater Bereich für Gedanken und Erinnerungen';

  @override
  String groupDmWelcome(String displayName) {
    return 'Willkommen bei $displayName. Füge Freunde hinzu, um die Gruppe zu beleben.';
  }

  @override
  String get groupDmWelcomeEditGroup => 'Gruppe bearbeiten';

  @override
  String get groupDmWelcomeAddFriends => 'Freunde zur Gruppe hinzufügen';

  @override
  String get dmGroupInvites => 'Einladungen';

  @override
  String get groupDmEditTitle => 'Gruppe bearbeiten';

  @override
  String get groupDmGroupName => 'Gruppenname';

  @override
  String get groupDmMyGroup => 'Meine Gruppe';

  @override
  String get groupDmGroupNameMaxLength =>
      'Der Gruppenname darf 100 Zeichen nicht überschreiten';

  @override
  String get groupDmGroupIcon => 'Gruppensymbol';

  @override
  String get groupDmUploadIcon => 'Symbol hochladen';

  @override
  String get groupDmChangeIcon => 'Symbol ändern';

  @override
  String get groupDmRemoveIcon => 'Symbol entfernen';

  @override
  String get groupDmUpdated => 'Gruppe aktualisiert';

  @override
  String get groupDmUpdateFailed =>
      'Konnte die Gruppe nicht aktualisieren. Versuche es erneut.';

  @override
  String get groupDmAnimatedIconNotSupported =>
      'Animierte Symbole werden nicht unterstützt. Verwende ein statisches Bild.';

  @override
  String get groupDmAnimatedIconNotSupportedTitle =>
      'Animierte Symbole werden nicht unterstützt';

  @override
  String get groupDmIconFileTooLargeTitle => 'Die Symboldatei ist zu groß';

  @override
  String groupDmIconFileTooLargeBody(String maxSize) {
    return 'Das Symbol ist zu groß. Wähle eine Datei, die kleiner als $maxSize ist.';
  }

  @override
  String get groupDmUnsupportedIconFormat => 'Nicht unterstütztes Symbolformat';

  @override
  String get groupDmUnsupportedIconFormatBody =>
      'Nicht unterstützter Dateityp.';

  @override
  String get groupDmInvalidImage => 'Ungültiges Bild';

  @override
  String get groupDmInvalidImageBody =>
      'Das Bild ist ungültig. Versuche es mit einem anderen.';

  @override
  String get groupDmAddFriends => 'Hinzufügen';

  @override
  String get groupDmOrSendInvite =>
      'oder sende eine Einladung an einen Freund:';

  @override
  String get groupDmGenerateInviteLink => 'Einladungslink erstellen';

  @override
  String get groupDmCreateInvite => 'Erstellen';

  @override
  String get groupDmInviteExpires24Hours =>
      'Deine Einladung läuft in 24 Stunden ab';

  @override
  String get groupDmAddFriendFailed =>
      'Dieser Freund konnte der Gruppe nicht hinzugefügt werden. Bitte versuche es erneut.';

  @override
  String get groupDmGroupFull =>
      'Diese Gruppe ist voll. Entferne jemanden, bevor du weitere Personen hinzufügst.';

  @override
  String get groupDmRateLimited =>
      'Du bist zu schnell. Warte einen Moment und versuch es noch einmal.';

  @override
  String get groupDmCreateInviteFailedBody =>
      'Einladungslink konnte nicht erstellt werden. Bitte versuche es erneut.';

  @override
  String get guildNavbarCreateInviteFailed =>
      'Ein Einladungslink konnte nicht erstellt werden. Bitte versuche es erneut.';

  @override
  String get guildNavbarCreateInviteMissingPermissions =>
      'Du hast keine Berechtigung, in diesem Kanal eine Einladung zu erstellen.';

  @override
  String get guildNavbarCreateInviteMaxInvites =>
      'Diese Community hat ihr Einladungs­limit erreicht.';

  @override
  String get groupDmCopyInviteFailed =>
      'Einladungslink konnte nicht kopiert werden';

  @override
  String get groupDmInvitesOwnerOnly =>
      'Nur der Gruppeneigentümer kann Einladungen verwalten.';

  @override
  String get groupDmNoInvitesCreated => 'Noch keine Einladungen erstellt';

  @override
  String get groupDmLoadingInvites => 'Einladungen werden geladen …';

  @override
  String get groupDmInvitesLoadFailed =>
      'Einladungen konnten nicht geladen werden. Bitte versuche es erneut.';

  @override
  String get groupDmInvitesRevokeConfirm =>
      'Einladung widerrufen? Dies kann nicht rückgängig gemacht werden.';

  @override
  String get groupDmInviteRevoked => 'Einladung widerrufen';

  @override
  String get groupDmRemoveFromGroup => 'Aus Gruppe entfernen';

  @override
  String groupDmRemoveFromGroupConfirm(String userName) {
    return '$userName aus der Gruppe entfernen?';
  }

  @override
  String get groupDmRemoveFromGroupAction => 'Entfernen';

  @override
  String get groupDmRemovedFromGroup => 'Aus Gruppe entfernt';

  @override
  String groupDmRemoveFromGroupFailed(String userName) {
    return '$userName ist noch in der Gruppe. Versuche es gleich noch einmal.';
  }

  @override
  String groupDmInviteCreatedByExpires(String name, String time) {
    return 'Erstellt von $name. Läuft ab in $time.';
  }

  @override
  String channelWelcomeDescription(String channelName) {
    return 'Das ist der Anfang von $channelName.';
  }

  @override
  String get personalNotesComposerHint => 'Schreib dir selbst eine Nachricht';

  @override
  String channelComposerHint(String channelName) {
    return 'Nachricht an #$channelName';
  }

  @override
  String dmComposerHint(String recipientName) {
    return 'Nachricht an @$recipientName';
  }

  @override
  String groupDmNamedComposerHint(String groupName) {
    return 'Nachricht an $groupName';
  }

  @override
  String get groupDmComposerHint => 'Nachrichtengruppe';

  @override
  String get composerHint => 'Nachricht';

  @override
  String get composerOpenExpressionPicker => 'Emoji- und Medienauswahl öffnen';

  @override
  String get composerShowKeyboard => 'Tastatur anzeigen';

  @override
  String get composerCloseAttachmentPanel => 'Anhängeauswahl schließen';

  @override
  String get composerSendMessage => 'Nachricht senden';

  @override
  String get chatAttachmentPanelPhotos => 'Fotos';

  @override
  String get chatAttachmentPanelFiles => 'Dateien';

  @override
  String get chatAttachmentLibraryPermissionTitle =>
      'Zugriff auf die Fotomediathek erforderlich';

  @override
  String get chatAttachmentLibraryPermissionBody =>
      'Erlaube den Zugriff auf die Fotomediathek, um aktuelle Fotos und Videos anzuzeigen und anzuhängen.';

  @override
  String get chatAttachmentLibraryPermissionSettings => 'Einstellungen öffnen';

  @override
  String get chatAttachmentLibraryLimitedBody =>
      'Hier werden nur Fotos und Videos angezeigt, die du zum Teilen ausgewählt hast.';

  @override
  String get chatAttachmentLibraryLimitedManage => 'Verwalten';

  @override
  String messageAccessibilityLabel(String author, String summary) {
    return '$author, $summary';
  }

  @override
  String get messageAccessibilitySendingSuffix => ', wird gesendet';

  @override
  String get messageAccessibilityFailedSuffix =>
      ', konnte nicht gesendet werden';

  @override
  String get messageAccessibilityAttachmentSummary => 'ein Anhang';

  @override
  String messageAccessibilityAttachmentsSummary(int count) {
    return '$count Anhänge';
  }

  @override
  String get messageAccessibilityImageSummary => 'ein Bild';

  @override
  String get messageAccessibilityVideoSummary => 'ein Video';

  @override
  String get messageAccessibilityAudioSummary => 'eine Audiodatei';

  @override
  String messageAccessibilityStickerSummary(String name) {
    return 'Sticker $name';
  }

  @override
  String messageAccessibilityFileSummary(String filename) {
    return 'Datei $filename';
  }

  @override
  String get messageAccessibilitySpoilerAttachmentSummary =>
      'Ein Spoiler-Anhang';

  @override
  String get messageAccessibilityEmbedSummary => 'eine Einbettung';

  @override
  String get messageAccessibilityEmptySummary => 'eine Nachricht';

  @override
  String get personalNotesPrivateSpace => 'Dein privater Bereich';

  @override
  String get purgePersonalNotes => 'Persönliche Notizen löschen';

  @override
  String get purgePersonalNotesConfirmDescription =>
      'Dadurch werden alle Nachrichten und Anhänge in deinen persönlichen Notizen dauerhaft gelöscht. Dies kann nicht rückgängig gemacht werden.';

  @override
  String get purgePersonalNotesConfirmButton => 'Leeren';

  @override
  String purgePersonalNotesSuccess(int count) {
    return '$count Nachrichten aus persönlichen Notizen gelöscht';
  }

  @override
  String get purgePersonalNotesAlreadyEmpty =>
      'Persönliche Notizen waren bereits leer';

  @override
  String get purgePersonalNotesFailed =>
      'Persönliche Notizen konnten nicht geleert werden';

  @override
  String get userSettingsGroupYourAccount => 'Dein Account';

  @override
  String get userSettingsGroupBilling => 'Abrechnung';

  @override
  String get userSettingsGroupApplication => 'App';

  @override
  String get userSettingsGroupDeveloper => 'Entwickler';

  @override
  String get userSettingsGroupStaffOnly => 'Nur für Mitarbeitende';

  @override
  String get userSettingsSearchPlaceholder => 'Einstellungen durchsuchen...';

  @override
  String get userSettingsSearchClear => 'Suche löschen';

  @override
  String get userSettingsSearchNoResults => 'Keine Einstellungen gefunden';

  @override
  String get userSettingsCopyLinkToSection => 'Link zum Abschnitt kopieren';

  @override
  String get userSettingsCopyLinkToPage => 'Link zur Seite kopieren';

  @override
  String userSettingsJumpLinkPremiumPage(String productName) {
    return '$productName-Seite';
  }

  @override
  String get userSettingsNavProfile => 'Profil';

  @override
  String get userSettingsNavSecurityLogin => 'Sicherheit & Anmeldung';

  @override
  String get userSettingsNavFluxerPlutonium => 'OpenPak Plutonium';

  @override
  String get userSettingsNavGiftsAndCodes => 'Geschenke';

  @override
  String get giftSettingsClaimAccountTitle => 'Deinen Account beanspruchen';

  @override
  String get giftSettingsClaimAccountDescription =>
      'Fordere dein Konto an, um Plutonium-Geschenkeinlösungscodes einzulösen oder zu verwalten.';

  @override
  String get giftSettingsRedeemTitle => 'Geschenk einlösen';

  @override
  String get giftSettingsRedeemDescription =>
      'Gib einen Geschenkcode ein, um Plutonium für dein Konto einzulösen.';

  @override
  String get giftSettingsRedeemPlaceholder => 'Geschenkcode eingeben …';

  @override
  String get giftSettingsRedeemButton => 'Einlösen';

  @override
  String get giftSettingsRedeemSuccess =>
      'Plutonium erfolgreich eingelöst. Viel Spaß damit.';

  @override
  String get giftSettingsPurchasedTitle => 'Gekaufte Geschenke';

  @override
  String get giftSettingsPurchasedDescription =>
      'Verwalte deine gekauften Plutonium-Geschenke. Teile die Geschenk-URL mit jemand Besonderem oder löse sie selbst ein!';

  @override
  String get giftSettingsEmptyTitle => 'Noch keine Geschenke';

  @override
  String get giftSettingsEmptyDescription =>
      'Kaufe ein Plutonium-Geschenk im Plutonium-Tab, um es mit Freunden zu teilen.';

  @override
  String get giftSettingsGoToPlutonium => 'Zu Plutonium gehen';

  @override
  String get giftSettingsLoadFailedTitle =>
      'Geschenkinventar konnte nicht geladen werden';

  @override
  String get giftSettingsLoadFailedDescription => 'Später erneut versuchen.';

  @override
  String get giftSettingsTryAgain => 'Erneut versuchen';

  @override
  String get giftSettingsGiftUrl => 'Geschenk-URL';

  @override
  String get giftSettingsCopy => 'Kopieren';

  @override
  String get giftSettingsCopied => 'Kopiert';

  @override
  String giftSettingsPurchasedDate(String date) {
    return 'Gekauft am $date';
  }

  @override
  String giftSettingsRedeemedDate(String date) {
    return 'Eingelöst am $date';
  }

  @override
  String giftSettingsRedeemedBy(String name) {
    return 'Eingelöst von $name';
  }

  @override
  String get giftSettingsAlreadyRedeemed => 'Dieses Geschenk wurde eingelöst';

  @override
  String get giftSettingsRedeemForYourself => 'Für dich einlösen';

  @override
  String get giftSettingsShareWithFriend => 'Mit einem Freund teilen';

  @override
  String get giftLinkExpiredMessage => 'Dieser Geschenklink ist abgelaufen.';

  @override
  String get giftForSomeoneElse =>
      'Dieses Geschenk ist für jemand anderen bestimmt.';

  @override
  String giftCommunityMembersOnly(String communityName) {
    return 'Nur Mitglieder von $communityName können dieses Geschenk einlösen.';
  }

  @override
  String get giftCommunityMembersOnlyUnknown =>
      'Nur Mitglieder der Community, für die dieses Geschenk bestimmt ist, können es einlösen.';

  @override
  String giftNonPremiumOnlyMessage(String productName) {
    return 'Dieses Geschenk ist für Nutzer, die $productName noch nicht haben.';
  }

  @override
  String giftForUser(String name) {
    return 'Für $name';
  }

  @override
  String giftForCommunityMembers(String communityName) {
    return 'Für Mitglieder von $communityName';
  }

  @override
  String get giftForAnyone => 'Jeder mit dem Link';

  @override
  String giftOnlyWithoutPremium(String productName) {
    return 'Nur Personen ohne $productName';
  }

  @override
  String get giftBusy =>
      'Jemand löst dieses Geschenk gerade ein. Versuche es gleich noch einmal.';

  @override
  String get giftUpdateFailedTitle =>
      'Geschenk konnte nicht aktualisiert werden';

  @override
  String get giftUpdateFailedMessage => 'Versuche es gleich noch einmal.';

  @override
  String get giftManage => 'Geschenk verwalten';

  @override
  String giftLinkExpiresInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Link läuft in $count Minuten ab',
      one: 'Link läuft in 1 Minute ab',
    );
    return '$_temp0';
  }

  @override
  String giftLinkExpiresInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Link läuft in $count Stunden ab',
      one: 'Link läuft in 1 Stunde ab',
    );
    return '$_temp0';
  }

  @override
  String giftLinkExpiresInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Link läuft in $count Tagen ab',
      one: 'Link läuft in 1 Tag ab',
    );
    return '$_temp0';
  }

  @override
  String get giftLinkExpiredShort => 'Link abgelaufen';

  @override
  String get giftNewLinkMade =>
      'Neuer Link erstellt. Der alte Link funktioniert nicht mehr.';

  @override
  String giftLengthDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage',
      one: '1 Tag',
    );
    return '$_temp0';
  }

  @override
  String giftLengthWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Wochen',
      one: '1 Woche',
    );
    return '$_temp0';
  }

  @override
  String giftLengthMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Monate',
      one: '1 Monat',
    );
    return '$_temp0';
  }

  @override
  String giftLengthYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Jahre',
      one: '1 Jahr',
    );
    return '$_temp0';
  }

  @override
  String get giftInventoryReadyTitle => 'Bereit zum Senden';

  @override
  String get giftInventoryReadyDescription =>
      'Niemand kann diese einlösen, bis du sie versendest.';

  @override
  String giftInventoryReadyCount(int count) {
    return '$count bereit';
  }

  @override
  String giftInventoryReadyMenuTitle(String length, int count) {
    return '$length, $count bereit';
  }

  @override
  String giftInventorySentMenuTitleForUser(String length, String name) {
    return '$length für $name';
  }

  @override
  String giftInventorySentMenuTitleForCommunity(
    String length,
    String communityName,
  ) {
    return '$length für Mitglieder von $communityName';
  }

  @override
  String giftInventorySentMenuTitleForAnyone(String length) {
    return '$length, jeder mit dem Link';
  }

  @override
  String get giftInventorySendOne => 'Eines senden';

  @override
  String get giftInventorySendSeveral => 'Mehrere senden';

  @override
  String get giftInventoryCopyLinks => 'Links kopieren';

  @override
  String get giftInventoryDownloadLinks => 'Links herunterladen';

  @override
  String get giftInventoryLinksSaved => 'Geschenklinks gespeichert';

  @override
  String get giftInventoryMoreActions => 'Weitere Aktionen';

  @override
  String get giftInventoryRedeemOneForYourself =>
      'Eines für dich selbst einlösen';

  @override
  String get giftInventoryRedeemConfirmTitle =>
      'Dieses Geschenk für dich selbst einlösen?';

  @override
  String giftInventoryRedeemConfirmBody(String duration) {
    return 'Es fügt deinem Konto $duration hinzu und du kannst es danach niemandem mehr senden.';
  }

  @override
  String get giftInventorySentTitle => 'Gesendet';

  @override
  String get giftInventoryClaimedTitle => 'Eingelöst';

  @override
  String get giftInventoryClaimedDescription =>
      'In den letzten 7 Tagen eingelöste Geschenke.';

  @override
  String giftInventoryClaimedBy(String name, String date) {
    return 'Eingelöst von $name am $date';
  }

  @override
  String giftInventoryClaimedOn(String date) {
    return 'Eingelöst am $date';
  }

  @override
  String get giftInventoryCopyLink => 'Link kopieren';

  @override
  String get giftInventoryEdit => 'Bearbeiten';

  @override
  String get giftInventoryNewLink => 'Neuer Link';

  @override
  String get giftInventoryStopLink => 'Link deaktivieren';

  @override
  String get giftInventoryLinkStopped =>
      'Link deaktiviert. Das Geschenk ist wieder bereit zum Senden.';

  @override
  String get giftInventoryCantBeClaimed =>
      'Kann derzeit nicht eingelöst werden. Bearbeite es, um jemand anderen auszuwählen.';

  @override
  String get giftInventoryLinkCopied => 'Geschenklink kopiert';

  @override
  String get giftSendTitle => 'Geschenk senden';

  @override
  String giftSendDurationTitle(String duration) {
    return '$duration senden';
  }

  @override
  String get giftEditTitle => 'Geschenk bearbeiten';

  @override
  String get giftSendGiftField => 'Geschenk';

  @override
  String giftSendReadyOption(String duration, int count) {
    return '$duration, $count bereit';
  }

  @override
  String get giftSendWhoCanClaim => 'Wer es einlösen kann';

  @override
  String get giftSendSpecificPerson => 'Eine bestimmte Person';

  @override
  String get giftSendCommunityMembers => 'Mitglieder einer Community';

  @override
  String get giftSendPersonField => 'Person';

  @override
  String get giftSendChoosePerson => 'Person auswählen';

  @override
  String get giftSendSearchPeople => 'Personen suchen';

  @override
  String get giftSendNoPeople => 'Keine Personen gefunden';

  @override
  String get giftSendCommunityField => 'Community';

  @override
  String get giftSendChooseCommunity => 'Community auswählen';

  @override
  String get giftSendAnyoneNote =>
      'Jeder, der den Link sieht, kann ihn einlösen – auch per Skript.';

  @override
  String get giftSendLinkExpires => 'Link läuft ab';

  @override
  String get giftSendKeepCurrent => 'Aktuellen behalten';

  @override
  String get giftSendNever => 'Nie';

  @override
  String get giftSendOneHour => '1 Stunde';

  @override
  String get giftSendOneDay => '1 Tag';

  @override
  String get giftSendSevenDays => '7 Tage';

  @override
  String get giftSendThirtyDays => '30 Tage';

  @override
  String giftSendPostInChannel(String channelName) {
    return 'In #$channelName posten';
  }

  @override
  String get giftSendSend => 'Senden';

  @override
  String get giftSendAsDm => 'Als DM senden';

  @override
  String get giftSendAnother => 'Weiteres senden';

  @override
  String get giftSendBuyMore => 'Mehr kaufen';

  @override
  String get giftSendBuyGift => 'Geschenk kaufen';

  @override
  String get giftSendNoGiftsReady =>
      'Du hast keine Geschenke bereit zum Senden.';

  @override
  String get giftSendSentTitle => 'Geschenk gesendet';

  @override
  String get giftSendLinkCopiedTitle => 'Geschenklink kopiert';

  @override
  String get giftSendLinkReadyTitle => 'Geschenklink bereit';

  @override
  String get giftSendNotDelivered =>
      'Der Geschenklink ist bereit, konnte aber nicht gesendet werden. Kopiere ihn und sende ihn selbst.';

  @override
  String get giftSendCopy => 'Kopieren';

  @override
  String get giftSendUpdated => 'Geschenk aktualisiert';

  @override
  String get giftSendSave => 'Speichern';

  @override
  String get giftSendCancel => 'Abbrechen';

  @override
  String get giftSendDone => 'Fertig';

  @override
  String get giftSendHowMany => 'Wie viele';

  @override
  String giftSendMakeLinks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Links erstellen',
      one: '1 Link erstellen',
    );
    return '$_temp0';
  }

  @override
  String giftSendLinksReadyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Links bereit',
      one: '1 Link bereit',
    );
    return '$_temp0';
  }

  @override
  String giftSendFewerReady(int requested) {
    String _temp0 = intl.Intl.pluralLogic(
      requested,
      locale: localeName,
      other:
          'Du hast $requested Geschenke gewählt, aber es waren weniger bereit.',
      one: 'Du hast 1 Geschenk gewählt, aber es waren weniger bereit.',
    );
    return '$_temp0';
  }

  @override
  String get giftSendDownload => 'Herunterladen';

  @override
  String get giftSendPostFailedTitle => 'Geschenk konnte nicht gepostet werden';

  @override
  String get giftSendPostFailedMessage => 'Versuche es gleich noch einmal.';

  @override
  String get giftQuantityLabel => 'Wie viele';

  @override
  String get giftQuantityDecrease => 'Ein Geschenk weniger';

  @override
  String get giftQuantityIncrease => 'Ein Geschenk mehr';

  @override
  String giftPurchaseTitle(String productName) {
    return '$productName verschenken';
  }

  @override
  String get giftPurchaseLength => 'Laufzeit des Geschenks';

  @override
  String get giftPurchaseOneYear => '1 Jahr';

  @override
  String get giftPurchaseSixMonths => '6 Monate';

  @override
  String get giftPurchaseOneMonth => '1 Monat';

  @override
  String giftPurchaseSavePercent(int percent) {
    return '$percent% sparen';
  }

  @override
  String giftPurchaseBuyGifts(int count, String total) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Geschenke für $total kaufen',
      one: '1 Geschenk für $total kaufen',
    );
    return '$_temp0';
  }

  @override
  String get giftPurchaseUnavailable =>
      'Geschenke sind derzeit nicht verfügbar.';

  @override
  String giftChatSendToPerson(int count, String length, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Deine $count Geschenke an $name senden?',
      one: 'Dein Geschenk ($length) an $name senden?',
    );
    return '$_temp0';
  }

  @override
  String giftChatSendHere(int count, String length) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Deine $count Geschenke hier senden?',
      one: 'Dein Geschenk ($length) hier senden?',
    );
    return '$_temp0';
  }

  @override
  String get giftChatSend => 'Senden';

  @override
  String get giftChatNotNow => 'Nicht jetzt';

  @override
  String get giftCsvLength => 'Laufzeit';

  @override
  String get giftCsvLink => 'Link';

  @override
  String get giftCsvRules => 'Wer es einlösen kann';

  @override
  String get giftCsvExpires => 'Link läuft ab';

  @override
  String get giftCsvStatus => 'Status';

  @override
  String get giftCsvNotClaimed => 'Noch nicht eingelöst';

  @override
  String get giftCsvClaimed => 'Eingelöst';

  @override
  String get giftCsvReady => 'Bereit zum Senden';

  @override
  String get giftCsvNever => 'Nie';

  @override
  String get premiumMonthly => 'Monatlich';

  @override
  String get premiumYearly => 'Jährlich';

  @override
  String get premiumBuyGift => 'Geschenk kaufen';

  @override
  String get premiumScrollPrompt =>
      'Scrolle nach unten, um alle Vorteile von Plutonium anzuzeigen';

  @override
  String get premiumFreeVsPlutonium => 'Kostenlos vs. Plutonium';

  @override
  String get premiumFreeColumn => 'Kostenlos';

  @override
  String get premiumGiftBannerOne =>
      'Du hast einen neuen Geschenkcode, der auf dich wartet!';

  @override
  String premiumGiftBannerMany(int count) {
    return 'Du hast $count neue Geschenkcodes, die auf dich warten!';
  }

  @override
  String get premiumViewGifts => 'Geschenke ansehen';

  @override
  String get premiumReadyToUpgrade => 'Bereit zum Upgrade?';

  @override
  String get premiumReadyToBuyGift => 'Möchtest du ein Geschenk kaufen?';

  @override
  String get premiumManageSubscription => 'Abonnement verwalten';

  @override
  String get premiumRedeemGiftCode => 'Geschenkcode einlösen';

  @override
  String get premiumGiftBadge => 'Geschenk';

  @override
  String get premiumCancelSubscriptionTitle => 'Abo kündigen?';

  @override
  String get premiumCancelSubscriptionBody =>
      'Du behältst deine Vorteile bis zum nächsten Verlängerungsdatum. Danach hast du eine Übergangsfrist von 3 Tagen, um erneut zu abonnieren und deinen Abo-Verlauf zu behalten.';

  @override
  String get premiumCancelSubscriptionConfirm => 'Abo kündigen';

  @override
  String get premiumPurchaseHistoryTitle => 'Kaufhistorie';

  @override
  String get premiumPurchaseHistoryDescription =>
      'Deine letzten Rechnungen. Um die Zahlungsmethode für dein Abonnement zu ändern, füge eine hinzu oder wähle eine im Abrechnungsportal aus und lege sie als Standard fest.';

  @override
  String get premiumManagePaymentMethods => 'Zahlungsmethoden verwalten';

  @override
  String get premiumSelfServeRefundButton => 'Letzte Zahlung zurückerstatten';

  @override
  String premiumDisclaimerAgreement(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Mit dem Kauf stimmst du den <terms>Nutzungsbedingungen</terms> und der <privacy>Datenschutzerklärung</privacy> zu.',
      'terms':
          'Mit dem Kauf stimmst du den <terms>Nutzungsbedingungen</terms> zu.',
      'other':
          'Mit dem Kauf stimmst du der <privacy>Datenschutzerklärung</privacy> zu.',
    });
    return '$_temp0';
  }

  @override
  String premiumDisclaimerAgreementPast(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'Mit dem Kauf hast du den <terms>Nutzungsbedingungen</terms> und der <privacy>Datenschutzerklärung</privacy> zugestimmt.',
      'terms':
          'Mit dem Kauf hast du den <terms>Nutzungsbedingungen</terms> zugestimmt.',
      'other':
          'Mit dem Kauf hast du der <privacy>Datenschutzerklärung</privacy> zugestimmt.',
    });
    return '$_temp0';
  }

  @override
  String instanceLegalLinksList(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          '<terms>Nutzungsbedingungen</terms> und <privacy>Datenschutzerklärung</privacy>',
      'terms': '<terms>Nutzungsbedingungen</terms>',
      'other': '<privacy>Datenschutzerklärung</privacy>',
    });
    return '$_temp0';
  }

  @override
  String premiumActiveUntil(String date) {
    return 'Aktiv bis zum $date';
  }

  @override
  String get premiumSubscriptionCanceling => 'Wird gekündigt';

  @override
  String premiumCancelsOn(String date) {
    return 'Wird am $date gekündigt. Die Vorteile bleiben bis dahin aktiv.';
  }

  @override
  String get premiumReactivateSubscription => 'Reaktivieren';

  @override
  String premiumGiftedUntil(String date) {
    return 'Geschenkt bis zum $date. Erneuert sich nicht automatisch.';
  }

  @override
  String get premiumGiftGraceEnded =>
      'Deine Geschenkzeit ist abgelaufen. Abonniere, um Plutonium weiterhin nutzen zu können.';

  @override
  String get premiumGiftTimeAddedAfterSubscription =>
      'Du wirst jetzt abgerechnet. Deine verbleibende Geschenkzeit wird nach deiner bezahlten Laufzeit hinzugefügt, damit nichts davon verloren geht.';

  @override
  String get premiumComparisonFeatureColumn => 'Funktion';

  @override
  String get premiumDisclaimerRefund =>
      'Rückerstattungen kannst du innerhalb von 3 Tagen nach Zahlung und einmal alle 30 Tage selbst anfordern. Die Rückerstattung eines Abos kündigt es. Käufer aus der EU/dem EWR verzichten beim Bezahlen auf ihr 14-tägiges Widerrufsrecht, um sofort auf Inhalte zugreifen zu können. Verwende den Rückerstattungsbutton in der App statt einer Rückbuchung. Rückbuchungen können deinen Account dauerhaft einschränken. Stripe wickelt Zahlungen sicher ab. Wir sehen niemals deine vollständige Kartennummer.';

  @override
  String get premiumTermsOfService => 'Nutzungsbedingungen';

  @override
  String get premiumPrivacyPolicy => 'Datenschutzerklärung';

  @override
  String get premiumCheckoutStartFailedTitle =>
      'Kauf konnte nicht gestartet werden';

  @override
  String get premiumCheckoutStartFailedBody =>
      'Beim Starten des Bezahlvorgangs ist ein Fehler aufgetreten. Bitte versuche es gleich noch einmal.';

  @override
  String get premiumPlanUnavailable =>
      'Dieser Tarif ist nicht verfügbar. Kontaktiere den Support.';

  @override
  String get premiumPlanUnavailableSelfHosted =>
      'Dieser Tarif ist nicht verfügbar. Kontaktiere die Administratoren dieser Instanz.';

  @override
  String premiumDistributionPriceNote(String percent) {
    return 'Die Preise in dieser Version der App sind etwas höher, weil $percent jeder Zahlung in die Kosten für ihren Vertrieb gehen.';
  }

  @override
  String get premiumCompletePaymentTitle => 'Zahlung abschließen';

  @override
  String get premiumCompletePaymentBody =>
      'Du wirst jetzt zu Stripe weitergeleitet, um die Zahlung abzuschließen. Kehre zu OpenPak zurück, sobald du fertig bist.';

  @override
  String get premiumChoosePaymentMethodTitle => 'Zahlungsmethode auswählen';

  @override
  String get premiumPixPaymentPromptDescription =>
      'Mit Pix automatisch bezahlen, um wiederkehrende Abbuchungen direkt von deinem brasilianischen Bankkonto zu autorisieren. Oder wähle Karte verwenden, um deine Kreditkarte auf dem nächsten Bildschirm von Stripe einzugeben.';

  @override
  String get premiumUsePix => 'Mit Pix bezahlen';

  @override
  String get premiumUpiPaymentPromptDescription =>
      'Zahle mit UPI, um ein RBI-konformes E-Mandat von deiner indischen Bank einzurichten. Oder wähle Karte verwenden, um deine Kreditkarte auf dem nächsten Bildschirm von Stripe einzugeben.';

  @override
  String get premiumUseUpi => 'UPI verwenden';

  @override
  String get premiumUseCard => 'Karte verwenden';

  @override
  String get premiumCustomerPortalOpenFailedTitle =>
      'Das Abrechnungsportal konnte nicht geöffnet werden';

  @override
  String get premiumCustomerPortalOpenFailedBody =>
      'Beim Öffnen des Abrechnungsportals ist ein Fehler aufgetreten. Bitte versuche es gleich erneut.';

  @override
  String get premiumAlreadyVisionaryTitle => 'Du hast bereits Visionary';

  @override
  String get premiumAlreadyVisionaryBody =>
      'Visionary beinhaltet bereits permanenten Zugang, daher ist kein wiederkehrendes Abo nötig. Du kannst trotzdem Geschenke für andere kaufen.';

  @override
  String get premiumExistingSubscriptionTitle => 'Abo ist bereits vorhanden';

  @override
  String get premiumExistingSubscriptionBody =>
      'Wir haben ein bestehendes OpenPak Plutonium-Abonnement für dieses Konto gefunden. Verwalte es im sicheren Abrechnungsportal, um Zahlungsdetails zu aktualisieren oder den Verlängerungsstatus zu überprüfen. Wenn du gerade bezahlt hast, warte eine Minute und öffne diese Seite erneut.';

  @override
  String get premiumPurchasesDisabledTitle => 'Käufe nicht verfügbar';

  @override
  String premiumPurchasesDisabledBody(String supportEmail) {
    return 'Käufe sind für dieses Konto deaktiviert. Kontaktiere $supportEmail, falls dies falsch aussieht.';
  }

  @override
  String get premiumPurchasesDisabledBodySelfHosted =>
      'Käufe sind für dieses Konto deaktiviert. Kontaktiere die Administratoren dieser Instanz, falls dies falsch aussieht.';

  @override
  String get premiumClaimAccountToPurchase =>
      'Fordere dein Konto an, um OpenPak Plutonium zu kaufen.';

  @override
  String get premiumVerifyEmailToPurchase =>
      'Du musst deine E-Mail verifizieren, bevor du OpenPak Plutonium kaufen kannst.';

  @override
  String get premiumPerkCommunities => 'Communitys';

  @override
  String get premiumPerkMessageCharacterLimit => 'Nachrichten-Zeichenlimit';

  @override
  String get premiumPerkBookmarkedMessages => 'Nachrichten mit Lesezeichen';

  @override
  String get premiumPerkFileUploadSize => 'Dateigröße für Uploads';

  @override
  String get premiumPerkUseAnimatedEmojis => 'Animierte Emojis verwenden';

  @override
  String get premiumPerkVideoQuality => 'Videoqualität';

  @override
  String get premiumPerkAnimatedAvatarsBanners =>
      'Animierte Avatare und Profilbanner';

  @override
  String get premiumPerkEarlyAccess => 'Früher Zugriff auf neue Funktionen';

  @override
  String get premiumPerkVideoQualityRestricted => '720p/30fps';

  @override
  String get premiumPerkVideoQualityStock => 'Bis zu 4K/60fps';

  @override
  String storePlutoniumPriceLine(String monthly, String yearly) {
    return '$monthly oder $yearly';
  }

  @override
  String get storePlutoniumPriceOr => 'oder';

  @override
  String get storePlutoniumManageHeading => 'Dein Abonnement';

  @override
  String get storePlutoniumCompareProfile =>
      'Ein separates Profil für jede Community';

  @override
  String get storePlutoniumCompareBadge =>
      'Abonnenten-Abzeichen auf deinem Profil';

  @override
  String get storePlutoniumCompareBackgrounds =>
      'Gespeicherte Hintergründe für Videoanrufe';

  @override
  String get storePlutoniumCompareCommunities =>
      'Communitys, denen du beitreten kannst';

  @override
  String get storePlutoniumCompareCharacters =>
      'Zeichen in einer einzelnen Nachricht';

  @override
  String get storePlutoniumCompareBookmarks =>
      'Nachrichten, die du als Lesezeichen speichern kannst';

  @override
  String get storePlutoniumCompareUpload =>
      'Größte Datei, die du hochladen kannst';

  @override
  String get storePlutoniumCompareSavedMedia =>
      'Medienobjekte, die du für später speichern kannst';

  @override
  String get storePlutoniumCompareAnimatedEmoji =>
      'Animierte Emojis in Nachrichten verwenden';

  @override
  String get storePlutoniumCompareCustomEmoji =>
      'Benutzerdefinierte Emojis und Sticker in jeder Community verwenden';

  @override
  String get storePlutoniumCompareAvatar =>
      'Animierter Avatar und Profilbanner';

  @override
  String get storePlutoniumCompareThemes =>
      'Benutzerdefinierte Themes für die App';

  @override
  String get premiumPageTagFootnoteTags =>
      'Du kannst nur einen Tag wählen, den noch niemand sonst mit demselben Benutzernamen hat. Bei Benutzernamen wird nicht zwischen Groß- und Kleinschreibung unterschieden, daher gelten Mina#4821 und mina#4821 als identisch.';

  @override
  String premiumPageTagFootnoteVisionary(String productName) {
    return 'Der Tag #0000 ist für $productName-Visionary-Mitglieder reserviert.';
  }

  @override
  String get storePlutoniumLearnVisionary => 'Mehr über Visionary erfahren.';

  @override
  String premiumPageSummaryLead(String productName) {
    return 'Ein Abo unterstützt $productName und schaltet Folgendes frei';
  }

  @override
  String premiumPageSummaryFiles(String size) {
    return 'Uploads bis zu $size';
  }

  @override
  String premiumPageSummaryMessages(int count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nachrichten mit bis zu $countText Zeichen senden',
      one: 'Nachrichten mit bis zu $countText Zeichen senden',
    );
    return '$_temp0';
  }

  @override
  String get storePlutoniumHighlightEmoji =>
      'Benutzerdefinierte Emojis und Sticker in jedem Chat';

  @override
  String get storePlutoniumHighlightProfile =>
      'Animiertes Profil, Abzeichen und benutzerdefinierte 4-stellige Nummer';

  @override
  String get storePlutoniumHighlightCommunityProfile =>
      'Ein separates Profil für jede Community';

  @override
  String get storePlutoniumHighlightsMore => 'Und mehr';

  @override
  String get storePlutoniumRenewsThroughPlay =>
      'Verlängert sich automatisch über Google Play, bis du kündigst.';

  @override
  String get storePlutoniumRenewsThroughAppStore =>
      'Verlängert sich automatisch über den App Store, bis du kündigst.';

  @override
  String get storePlutoniumAppleEula =>
      'Apples Standard-Nutzungsbedingungen (EULA)';

  @override
  String get storePlutoniumRestorePurchases => 'Käufe wiederherstellen';

  @override
  String get storePlutoniumRestoreDone =>
      'Dein Plutonium-Abonnement wurde wiederhergestellt.';

  @override
  String get storePlutoniumRestoreNothing =>
      'Für diesen Apple Account gibt es kein Plutonium-Abonnement, das wiederhergestellt werden kann.';

  @override
  String get storePlutoniumRestoreFailed =>
      'Käufe konnten nicht wiederhergestellt werden. Versuche es gleich noch einmal.';

  @override
  String get storePlutoniumAlreadySubscribed =>
      'Du hast bereits ein OpenPak Plutonium-Abonnement.';

  @override
  String get storePlutoniumOwnedByOtherAccount =>
      'Der Apple Account auf diesem Gerät bezahlt Plutonium bereits für einen anderen OpenPak-Account.';

  @override
  String get storePlutoniumClaimFailedTitle =>
      'Plutonium wurde nicht hinzugefügt';

  @override
  String get storePlutoniumClaimFailedBody =>
      'Der App Store hat deinen Kauf bestätigt, aber Plutonium konnte diesem Account nicht hinzugefügt werden. Tippe auf „Käufe wiederherstellen“, um es erneut zu versuchen, oder kontaktiere den Support, wenn es weiterhin nicht funktioniert.';

  @override
  String get storePlutoniumWaiting =>
      'Kauf erhalten. Plutonium wird hier angezeigt, sobald es aktiviert ist.';

  @override
  String get storePlutoniumApprovalPending =>
      'Dein Kauf wartet auf Genehmigung. Plutonium wird deinem Account hinzugefügt, sobald er genehmigt ist.';

  @override
  String get storePlutoniumLoadFailed =>
      'Plutonium-Tarife konnten nicht geladen werden. Prüfe deine Verbindung und versuche es erneut.';

  @override
  String get storePlutoniumRetry => 'Erneut versuchen';

  @override
  String premiumPageYearlyPrice(String price) {
    return '$price/Jahr';
  }

  @override
  String premiumPageMonthlyPrice(String price) {
    return '$price/Monat';
  }

  @override
  String premiumPagePriceSaving(int percent) {
    return 'Bei jährlicher Zahlung zahlst du $percent % weniger als bei monatlicher Zahlung.';
  }

  @override
  String premiumPagePlanSaving(int percent) {
    return '$percent % sparen';
  }

  @override
  String get premiumPageSubscribeYearly => 'Jährlich abonnieren';

  @override
  String get premiumPageSubscribeMonthly => 'Monatlich abonnieren';

  @override
  String get premiumPageRedeemGiftCode => 'Geschenkcode einlösen';

  @override
  String premiumPageGift(String premiumProductName) {
    return '$premiumProductName verschenken';
  }

  @override
  String premiumPageHeroLead(String premiumProductName, String productName) {
    return '$premiumProductName ist der wichtigste Weg, wie Menschen $productName unterstützen. Im Gegenzug erhältst du höhere Limits und ein paar Extras für dein eigenes Konto.';
  }

  @override
  String premiumPagePremiumInfoLink(String premiumProductName) {
    return 'Mehr über $premiumProductName erfahren';
  }

  @override
  String premiumPageMemberThanks(String premiumProductName) {
    return 'Du bist $premiumProductName-Mitglied. Danke, dass du eine unabhängige Kommunikationsplattform unterstützt.';
  }

  @override
  String premiumPageMember(String premiumProductName) {
    return 'Du bist $premiumProductName-Mitglied.';
  }

  @override
  String premiumPageGiftedThanks(String premiumProductName, String date) {
    return 'Jemand hat dir $premiumProductName geschenkt. Deine Vorteile bleiben bis zum $date aktiv.';
  }

  @override
  String premiumPageLapsed(String premiumProductName) {
    return 'Deine $premiumProductName-Vorteile sind abgelaufen. Abonniere erneut, um sie wieder freizuschalten.';
  }

  @override
  String get premiumPageGrace =>
      'Wir konnten dein Abonnement nicht verlängern. Aktualisiere deine Zahlungsmethode, um deine Vorteile zu behalten.';

  @override
  String premiumPageGiftGrace(String premiumProductName) {
    return 'Deine geschenkte Laufzeit ist abgelaufen. Abonniere, um $premiumProductName zu behalten.';
  }

  @override
  String get premiumPageAboutCompany =>
      'OpenPak wird von OpenPak Platform AB entwickelt, einem kleinen unabhängigen Unternehmen in Schweden. Wir haben kein Risikokapital und werden auch keines annehmen. OpenPak wird von den Menschen finanziert, die es nutzen und sich entscheiden, es zu unterstützen.';

  @override
  String get premiumPageAboutFounderRole => 'Gründer von OpenPak';

  @override
  String premiumPageAboutLink(String productName, String premiumProductName) {
    return 'Warum es bei $productName $premiumProductName gibt';
  }

  @override
  String premiumPageAddsTitle(String premiumProductName) {
    return 'Was $premiumProductName hinzufügt';
  }

  @override
  String premiumPageShowcaseStream(String resolution, String fps) {
    return 'Bildschirmfreigabe in bis zu $resolution mit $fps FPS';
  }

  @override
  String premiumPageShowcaseStreamIos(String resolution, String fps) {
    return 'Bildschirmfreigabe in bis zu $resolution mit $fps FPS in der Desktop-App';
  }

  @override
  String premiumPageShowcaseUpload(String size) {
    return 'Dateien bis zu $size senden';
  }

  @override
  String premiumPageStreamBadge(String resolution, String fps) {
    return '$resolution $fps FPS';
  }

  @override
  String premiumPageVideoQualityValue(String resolution, String fps) {
    return '$resolution mit $fps FPS';
  }

  @override
  String get premiumPagePerkCustomTag =>
      'Wähle die 4-stellige Zahl nach deinem Benutzernamen';

  @override
  String get premiumPagePerkScreenShare => 'Bildschirmfreigabe-Qualität';

  @override
  String get premiumPagePerkCamera => 'Kameraqualität';

  @override
  String get premiumPagePerkEntranceSound =>
      'Ein Beitrittston, der beim Betreten eines Sprachkanals abgespielt wird';

  @override
  String get premiumPageTagFootnoteMarker =>
      'Fußnote zu benutzerdefinierten Tags';

  @override
  String get premiumPageFreeTitle => 'Kostenlos für alle';

  @override
  String get premiumPageFreeAccountTitle => 'Dein Konto';

  @override
  String get premiumPageFreeCommunityTitle => 'Jede Community';

  @override
  String premiumPageFreeCommunities(int count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bis zu $countText Communities beitreten',
      one: 'Bis zu $countText Community beitreten',
    );
    return '$_temp0';
  }

  @override
  String premiumPageFreeMessageLength(int count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nachrichten bis zu $countText Zeichen lang',
      one: 'Nachrichten bis zu $countText Zeichen lang',
    );
    return '$_temp0';
  }

  @override
  String get premiumPageFreeCalls =>
      'Sprach- und Videoanrufe sowie Bildschirmfreigabe';

  @override
  String premiumPageFreeEmojis(int count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText benutzerdefinierte Emojis',
      one: '$countText benutzerdefiniertes Emoji',
    );
    return '$_temp0';
  }

  @override
  String premiumPageFreeStickers(int count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText Sticker',
      one: '$countText Sticker',
    );
    return '$_temp0';
  }

  @override
  String get premiumPageFreeRoleIcons => 'Rollensymbole';

  @override
  String get premiumPageFreeAnimatedIcon => 'Ein animiertes Symbol und Banner';

  @override
  String premiumPageFreeRoles(int count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText Rollen',
      one: '$countText Rolle',
    );
    return '$_temp0';
  }

  @override
  String premiumPageFreeChannels(int count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText Kanäle',
      one: '$countText Kanal',
    );
    return '$_temp0';
  }

  @override
  String premiumPageFreeNoBoosts(String premiumProductName) {
    return 'Es gibt keine Boosts. $premiumProductName betrifft nur dein eigenes Konto.';
  }

  @override
  String premiumPageSupportTitle(String productName) {
    return 'Weitere Möglichkeiten, $productName zu unterstützen';
  }

  @override
  String premiumPageSupportLead(String productName) {
    return 'Wenn dir Open Source und Self-Hosting besonders am Herzen liegen, sind der Operator Pass und Spenden gute Möglichkeiten, $productName zu unterstützen.';
  }

  @override
  String get premiumPageOperatorPassBody =>
      'Ein einmaliger Kauf mit nummeriertem Zertifikat.';

  @override
  String get premiumPageDonateTitle => 'Spenden';

  @override
  String get premiumPageDonateBody =>
      'Spende einen beliebigen Betrag – einmalig, monatlich oder jährlich.';

  @override
  String premiumPageClosing(String productName) {
    return 'Wenn du dich entscheidest, $productName zu unterstützen – vielen Dank.';
  }

  @override
  String get premiumPageClosingGift =>
      'Deine verbleibende geschenkte Laufzeit wird nach deiner bezahlten Laufzeit hinzugefügt.';

  @override
  String get storePlutoniumVisionaryStatus =>
      'Visionary beinhaltet bereits dauerhaften Zugriff, daher ist kein wiederkehrendes Abonnement nötig.';

  @override
  String get userSettingsNavPrivacyDashboard => 'Datenschutz-Dashboard';

  @override
  String get userSettingsNavAuthorizedApps => 'Autorisierte Apps';

  @override
  String get userSettingsNavBlockedUsers => 'Blockierte Nutzer';

  @override
  String get userSettingsNavLinkedDevices => 'Verknüpfte Geräte';

  @override
  String get userSettingsNavConnections => 'Verbindungen';

  @override
  String get userSettingsNavLookAndFeel => 'Darstellung';

  @override
  String get userSettingsNavAccessibility => 'Bedienungshilfen';

  @override
  String get userSettingsNavChat => 'Chat';

  @override
  String get userSettingsNavAudioAndVideo => 'Audio & Video';

  @override
  String get userSettingsNavShortcuts => 'Tastenkombinationen';

  @override
  String get audioAndVideoAudioSectionTitle => 'Audio';

  @override
  String get audioAndVideoAudioSectionDescription =>
      'Mikrofon, Lautsprecher und Sprachverarbeitung einrichten.';

  @override
  String get audioAndVideoVideoSectionTitle => 'Video';

  @override
  String get audioAndVideoVideoSectionDescription =>
      'Lege die Qualität deiner Kamera und Bildschirmfreigabe fest.';

  @override
  String get audioAndVideoInCallBehaviorSectionTitle =>
      'Verhalten während des Anrufs';

  @override
  String get audioAndVideoInCallBehaviorSectionDescription =>
      'Bestätigungsaufforderungen während Sprach- und Videoanrufen steuern.';

  @override
  String get audioAndVideoInputAndOutputTitle => 'Ein- und Ausgabe';

  @override
  String get audioAndVideoInputDeviceLabel => 'Eingabegerät';

  @override
  String get audioAndVideoOutputDeviceLabel => 'Ausgabegerät';

  @override
  String get audioAndVideoDefaultDeviceLabel => 'Standard';

  @override
  String get audioAndVideoUseSpeakerLabel => 'Lautsprecher verwenden';

  @override
  String get audioAndVideoUseSpeakerDescription =>
      'Wenn ausgeschaltet, wird Audio über den Hörer oder angeschlossene Kopfhörer wiedergegeben.';

  @override
  String get audioAndVideoInputVolumeLabel => 'Eingabelautstärke';

  @override
  String get audioAndVideoOutputVolumeLabel => 'Ausgabelautstärke';

  @override
  String get audioAndVideoVoiceProcessingSectionTitle => 'Sprachverarbeitung';

  @override
  String get audioAndVideoFocusedVoiceLabel => 'Fokussierter Sprachchat';

  @override
  String get audioAndVideoFocusedVoiceDescription =>
      'Empfohlen. Filtert dein Mikrofonsignal für klare Sprache.';

  @override
  String get audioAndVideoDirectInputLabel => 'Direkteingabe';

  @override
  String get audioAndVideoDirectInputDescription =>
      'Sendet dein Audio unverändert. Am besten geeignet, wenn du externe Audiosoftware verwendest.';

  @override
  String get audioAndVideoCustomProfileLabel => 'Benutzerdefiniert';

  @override
  String get audioAndVideoCustomProfileDescription =>
      'Jede Einstellung selbst anpassen: Rauschunterdrückung, Echokompensation und Verstärkung.';

  @override
  String get audioAndVideoNoiseSuppressionSectionTitle => 'Rauschunterdrückung';

  @override
  String get audioAndVideoNoiseSuppressionNoneLabel => 'Keine';

  @override
  String get audioAndVideoEchoCancellationLabel => 'Echo-Unterdrückung';

  @override
  String get audioAndVideoAutomaticGainControlLabel =>
      'Automatische Lautstärkeregelung';

  @override
  String get audioAndVideoAutoGainControlDescription =>
      'Gleicht deine Mikrofonlautstärke aus, damit du nicht zu leise bist.';

  @override
  String get audioAndVideoNoiseSuppressionGateLabel => 'Noise Gate';

  @override
  String get audioAndVideoNoiseSuppressionNoneDescription =>
      'Behält alle Hintergrundgeräusche bei.';

  @override
  String get audioAndVideoNoiseSuppressionStandardDescription =>
      'Reduziert gleichmäßige Geräusche wie Lüfter.';

  @override
  String get audioAndVideoNoiseSuppressionGateDescription =>
      'Schaltet dein Mikrofon stumm, solange du still bist. Entfernt beim Sprechen keine Geräusche.';

  @override
  String get audioAndVideoNoiseSuppressionRnnoiseDescription =>
      'Empfohlen. Entfernt Geräusche wie Tippen und Lüfter, während du sprichst.';

  @override
  String audioAndVideoNoiseSuppressionFallback(
    String requested,
    String effective,
  ) {
    return '$requested konnte nicht gestartet werden. Stattdessen wird $effective verwendet.';
  }

  @override
  String get audioAndVideoEchoCancellationDescription =>
      'Verhindert, dass der Ton deiner Lautsprecher über dein Mikrofon zurückgesendet wird.';

  @override
  String get voiceAudioProcessingDirectInput =>
      'Audioverarbeitung (Direkteingang, roh)';

  @override
  String get voiceAudioProcessingFocusedVoice =>
      'Audioverarbeitung (Fokussierte Stimme)';

  @override
  String get voiceAudioProcessingCustomEnhanced =>
      'Audioverarbeitung (Benutzerdefiniert, erweitert)';

  @override
  String get voiceAudioProcessingCustom =>
      'Audioverarbeitung (Benutzerdefiniert)';

  @override
  String get voiceAudioProcessingCustomNoSuppression =>
      'Audioverarbeitung (Benutzerdefiniert, ohne Unterdrückung)';

  @override
  String audioAndVideoExternalProcessorWarning(String processor) {
    return 'Anscheinend verwendest du $processor. Wenn OpenPaks Verarbeitung zusätzlich aktiv ist, kann das zu Pumpen oder Verzerrungen führen. Der Direkteingang leitet dein Audio unverändert weiter.';
  }

  @override
  String get audioAndVideoSwitchToDirectInput => 'Auf Direkteingang umschalten';

  @override
  String get audioAndVideoMicTestSectionTitle => 'Mikrofon-Test';

  @override
  String get audioAndVideoMicTestStartLabel => 'Mikrofontest starten';

  @override
  String get audioAndVideoMicTestStopLabel => 'Mikrofontest beenden';

  @override
  String get audioAndVideoCameraLabel => 'Kamera';

  @override
  String get audioAndVideoMirrorCameraLabel => 'Kamera spiegeln';

  @override
  String get audioAndVideoCameraQualitySectionTitle => 'Kameraqualität';

  @override
  String get audioAndVideoCameraQuality480pLabel => '480p';

  @override
  String get audioAndVideoCameraQuality720pLabel => '720p';

  @override
  String get audioAndVideoCameraQuality1080pLabel => '1080p';

  @override
  String get audioAndVideoScreenShareQualitySectionTitle =>
      'Qualität der Bildschirmfreigabe';

  @override
  String get audioAndVideoFrameRateSectionTitle => 'Bildrate';

  @override
  String get audioAndVideoFrameRate15Label => '15 Bilder/Sek.';

  @override
  String get audioAndVideoFrameRate30Label => '30 Bilder/Sek.';

  @override
  String get audioAndVideoFrameRate60Label => '60 Bilder/Sek.';

  @override
  String get audioAndVideoFrameRate120Label => '120 FPS';

  @override
  String get audioAndVideoQuality1440pLabel => '1440p';

  @override
  String get audioAndVideoQualitySourceLabel => 'Quelle';

  @override
  String get audioAndVideoStreamingModeSectionTitle => 'Streaming-Modus';

  @override
  String get audioAndVideoStreamingModeGaming => 'Gaming';

  @override
  String get audioAndVideoStreamingModeScreenShare => 'Bildschirmfreigabe';

  @override
  String get audioAndVideoStreamingModeCustom => 'Benutzerdefiniert';

  @override
  String audioAndVideoStreamingModeGamingDescription(
    int frameRate,
    String resolution,
  ) {
    return 'Flüssige $frameRate FPS mit bis zu $resolution';
  }

  @override
  String audioAndVideoStreamingModeScreenShareDescription(
    String resolution,
    int frameRate,
  ) {
    return 'Scharfer Text mit bis zu $resolution, $frameRate FPS';
  }

  @override
  String get audioAndVideoStreamingModeCustomDescription =>
      'Stell deine eigenen Werte ein';

  @override
  String audioAndVideoScreenSharePresetOwned(String preset) {
    return 'Festgelegt durch die Voreinstellung „$preset“. Wenn du hier einen Wert auswählst, wird auf Benutzerdefiniert umgestellt.';
  }

  @override
  String audioAndVideoScreenShareSavedNeedsPremium(
    String savedResolution,
    int savedFrameRate,
    String premiumProductName,
    String resolution,
    int frameRate,
  ) {
    return 'Deine gespeicherte Einstellung $savedResolution mit $savedFrameRate FPS erfordert $premiumProductName, daher wird stattdessen $resolution mit $frameRate FPS verwendet.';
  }

  @override
  String get audioAndVideoScreenShareGroupTitle => 'Bildschirmfreigabe';

  @override
  String audioAndVideoScreenShareUpsellTitle(String premiumProductName) {
    return 'HD-Bildschirmfreigabe mit $premiumProductName freischalten';
  }

  @override
  String get audioAndVideoScreenShareUpsellDescription =>
      'Teile deinen Bildschirm in Full HD (1080p), Quad HD (1440p) oder nativer Quellauflösung mit bis zu 60 FPS.';

  @override
  String get audioAndVideoScreenShareUpsellDescriptionMobile =>
      'Teile deinen Bildschirm in 1080p in der App sowie in Quad HD (1440p) oder nativer Quellauflösung mit bis zu 60 FPS in der Desktop-App.';

  @override
  String audioAndVideoGetPremium(String premiumProductName) {
    return '$premiumProductName holen';
  }

  @override
  String get audioAndVideoAdvancedVideoSettingsLabel =>
      'Erweiterte Videoeinstellungen';

  @override
  String get audioAndVideoOpenAdvancedMediaSettings =>
      'Erweiterte Medieneinstellungen öffnen';

  @override
  String audioAndVideoHighFrameRateRequiresPremium(String premiumProductName) {
    return 'Bildraten über 30 FPS erfordern $premiumProductName';
  }

  @override
  String audioAndVideoInstanceScreenShareLimit(
    String resolution,
    int frameRate,
  ) {
    return 'Diese Instanz erlaubt derzeit Bildschirmfreigaben bis zu $resolution mit $frameRate FPS.';
  }

  @override
  String get audioAndVideoIosScreenShareLimit =>
      'Die Bildschirmfreigabe unter iOS ist auf 1080p begrenzt.';

  @override
  String get audioAndVideoScreenShareBitrateLabel => 'Bitrate';

  @override
  String get audioAndVideoScreenShareBitrateDescription =>
      'Bei Automatisch passt sich die Bitrate an deine Auflösung und Bildrate an. Höhere Werte halten schnelle Bewegungen schärfer und benötigen mehr Upload-Bandbreite.';

  @override
  String get audioAndVideoScreenShareBitrateAutomatic => 'Automatisch';

  @override
  String audioAndVideoScreenShareBitrateMbps(String bitrate) {
    return '$bitrate Mbps';
  }

  @override
  String get audioAndVideoSkipHideOwnCameraConfirmLabel =>
      'Nicht fragen, wenn ich meine Kamera ausblende';

  @override
  String get audioAndVideoSkipHideOwnScreenshareConfirmLabel =>
      'Nicht fragen, wenn ich meinen Bildschirm freigebe';

  @override
  String get userSettingsNavNotifications => 'Benachrichtigungen';

  @override
  String get notificationsGeneralSectionTitle => 'Allgemein';

  @override
  String get notificationsEnableNotificationsLabel =>
      'Benachrichtigungen aktivieren';

  @override
  String notificationsEnableNotificationsDescription(String productName) {
    return 'Benachrichtigungen erhalten, wenn du Nachrichten empfängst. Möglicherweise musst du Benachrichtigungen für $productName in deinen Geräteeinstellungen zulassen. Um Benachrichtigungen pro Kanal/Community zu steuern, öffne die Benachrichtigungseinstellungen über das Menü einer Community.';
  }

  @override
  String get notificationsEnableDesktopNotificationsLabel =>
      'Desktop-Benachrichtigungen aktivieren';

  @override
  String get notificationsEnableDesktopNotificationsDescription =>
      'Verwendet die Benachrichtigungszentrale des Betriebssystems. Für Benachrichtigungseinstellungen pro Kanal/Community klicke mit der rechten Maustaste auf ein Community-Symbol und öffne die Benachrichtigungseinstellungen.';

  @override
  String get notificationsPushInactiveTimeoutLabel =>
      'Inaktivitäts-Timeout für Push-Benachrichtigungen';

  @override
  String notificationsPushInactiveTimeoutDescription(String productName) {
    return '$productName verhindert, dass Push-Benachrichtigungen an deine mobilen Geräte gesendet werden, während du an deinem Computer aktiv bist. Wähle aus, wie lange du am Desktop inaktiv sein musst, bevor du Push-Benachrichtigungen erhältst.';
  }

  @override
  String notificationsPushInactiveTimeoutOneMinute(int oneMinute) {
    return '$oneMinute Minute';
  }

  @override
  String notificationsPushInactiveTimeoutMinutes(int minutes) {
    return '$minutes Minuten';
  }

  @override
  String get notificationsMentionPreferenceSectionTitle =>
      'Erwähnungspräferenz';

  @override
  String get notificationsReplyMentionPreferenceAriaLabel =>
      'Erwähnungspräferenz für Antworten';

  @override
  String get notificationsMentionNoPreferenceName => 'Keine Präferenz';

  @override
  String get notificationsMentionNoPreferenceBody =>
      'Andere entscheiden selbst, ob sie dich bei Antworten @erwähnen.';

  @override
  String get notificationsMentionPreferMentionName => '@-Erwähnung bevorzugen';

  @override
  String get notificationsMentionPreferMentionBody =>
      'Antworten @erwähnen dich standardmäßig. Andere können dies ohne Warnung ausschalten.';

  @override
  String get notificationsMentionPreferMentionWarnName =>
      '@Erwähnung bevorzugen (mit Warnung)';

  @override
  String get notificationsMentionPreferMentionWarnBody =>
      'Antworten @erwähnen dich standardmäßig. Andere sehen ein Schloss auf der @-Schaltfläche und werden vor dem Ausschalten um Bestätigung gebeten.';

  @override
  String get notificationsMentionPreferNoMentionName =>
      'Keine @-Erwähnungen bevorzugen';

  @override
  String get notificationsMentionPreferNoMentionBody =>
      'Antworten @erwähnen dich standardmäßig nicht. Andere können dies ohne Warnung einschalten.';

  @override
  String get notificationsMentionPreferNoMentionWarnName =>
      'Keine @Erwähnung bevorzugen (mit Warnung)';

  @override
  String get notificationsMentionPreferNoMentionWarnBody =>
      'Antworten @erwähnen dich standardmäßig nicht. Andere sehen ein Schloss auf der @-Schaltfläche und werden vor dem Einschalten um Bestätigung gebeten.';

  @override
  String get notificationsMentionPreferenceSearchWarning => 'Warnung';

  @override
  String get notificationsMentionPreferenceSearchLock => 'Schloss';

  @override
  String get notificationsTtsSectionTitle =>
      'Text-to-Speech-Benachrichtigungen';

  @override
  String get notificationsTtsEnableCommandLabel =>
      '/tts-Sprachwiedergabe aktivieren';

  @override
  String get notificationsTtsEnableCommandDescription =>
      'Lass /tts deine Nachricht vorlesen. Wenn du die Einstellung deaktivierst, werden diese Befehle als normaler Text angezeigt.';

  @override
  String get notificationsTtsAccessibilityLinkPrefix =>
      'Wiedergabegeschwindigkeit anpassen in ';

  @override
  String get notificationsTtsAccessibilityLinkLabel => 'Bedienungshilfen';

  @override
  String get notificationsTtsAccessibilityLinkSuffix => '.';

  @override
  String get notificationsTtsAutoNarrationTitle =>
      'Automatische Nachrichtenvorlesefunktion';

  @override
  String get notificationsTtsAutoNarrationDescription =>
      'Wandelt eingehende Inhalte in Sprache um, unabhängig davon, ob sie von /tts stammen.';

  @override
  String get notificationsTtsModeAllChannelsName => 'Jeder Kanal';

  @override
  String get notificationsTtsModeAllChannelsDescription =>
      'Jede eingehende Nachricht vorlesen lassen, egal welcher Kanal geöffnet ist.';

  @override
  String get notificationsTtsModeCurrentChannelName => 'Nur aktiver Kanal';

  @override
  String get notificationsTtsModeCurrentChannelDescription =>
      'Liest nur den Kanal vor, den du gerade ansiehst. Die Vorlesefunktion folgt dir beim Wechsel zwischen Kanälen.';

  @override
  String get notificationsTtsModeNeverName => 'Nie automatisch';

  @override
  String get notificationsTtsModeNeverDescription =>
      'Bleibe stumm, es sei denn, jemand führt /tts manuell aus.';

  @override
  String get notificationsTtsModeAriaLabel => 'Alle Nachrichten laut vorlesen';

  @override
  String get notificationsSoundsSectionTitle => 'Töne';

  @override
  String get notificationsMasterVolumeLabel => 'Gesamtlautstärke';

  @override
  String get notificationsMasterVolumeDescription =>
      'Legt die Lautstärke für alle Soundeffekte fest. Einzelne Sound-Einstellungen ignorieren dies.';

  @override
  String get notificationsResetToDefaultVolume =>
      'Lautstärke auf Standard zurücksetzen';

  @override
  String get notificationsDisableAllSoundsLabel =>
      'Alle Benachrichtigungstöne deaktivieren';

  @override
  String get notificationsDisableAllSoundsDescription =>
      'Deine bestehenden Benachrichtigungston-Einstellungen bleiben erhalten.';

  @override
  String get notificationsSoundCooldownLabel => 'Stille Folgenachrichten';

  @override
  String get notificationsSoundCooldownDescription =>
      'Nur die erste Nachricht in einer Unterhaltung spielt einen Ton ab. Kurz darauf folgende Nachrichten kommen lautlos an, bis du die Unterhaltung öffnest. Solange die App geöffnet ist, spielen Nachrichten mit deiner Erwähnung immer einen Ton ab.';

  @override
  String get notificationsSoundCooldownDurationLabel => 'Stumm bleiben für';

  @override
  String get notificationsShowMoreSoundEffects => 'Mehr Soundeffekte anzeigen';

  @override
  String get notificationsShowFewerSoundEffects =>
      'Weniger Soundeffekte anzeigen';

  @override
  String get notificationsPreviewSound => 'Ton vorhören';

  @override
  String get notificationsPerSoundVolumeTitle => 'Lautstärke pro Ton';

  @override
  String get notificationsPerSoundVolumeDescription =>
      'Lege eigene Lautstärken für einzelne Töne fest. Töne ohne eigene Einstellung verwenden die Gesamtlautstärke.';

  @override
  String notificationsPerSoundVolumeOverrideDescription(int overrideCount) {
    return 'Aktive benutzerdefinierte Lautstärkeüberschreibungen für Sounds: $overrideCount.';
  }

  @override
  String notificationsFollowingMasterVolume(int effectiveValue) {
    return 'Master folgen • $effectiveValue%';
  }

  @override
  String notificationsResetSoundToMasterVolume(String label) {
    return '$label auf Gesamtlautstärke zurücksetzen';
  }

  @override
  String get notificationsResetAllOverrides =>
      'Alle Überschreibungen zurücksetzen';

  @override
  String notificationsMuteSound(String label) {
    return '$label stummschalten';
  }

  @override
  String notificationsUnmuteSound(String label) {
    return 'Stummschaltung von $label aufheben';
  }

  @override
  String get notificationsSoundMessage =>
      'Benachrichtigungen für Community-Nachrichten';

  @override
  String get notificationsSoundDirectMessage =>
      'Benachrichtigungen für Direktnachrichten';

  @override
  String get notificationsSoundSameChannelMessage =>
      'Benachrichtigungen für Nachrichten im aktuellen Kanal';

  @override
  String get notificationsSoundMute => 'Im Sprachchat stummschalten';

  @override
  String get notificationsSoundUnmute => 'Stummschaltung aufheben';

  @override
  String get notificationsSoundDeaf => 'Ton im Sprachchat ausschalten';

  @override
  String get notificationsSoundUndeaf => 'Ton im Sprachchat einschalten';

  @override
  String get notificationsSoundUserJoin => 'Nutzer tritt Kanal bei';

  @override
  String get notificationsSoundUserLeave => 'Nutzer verlässt Kanal';

  @override
  String get notificationsSoundUserMove => 'Nutzer hat Kanal verschoben';

  @override
  String get notificationsSoundViewerJoin => 'Zuschauer tritt Stream bei';

  @override
  String get notificationsSoundViewerLeave => 'Zuschauer verlässt Stream';

  @override
  String get notificationsSoundVoiceDisconnect => 'Sprachanruf getrennt';

  @override
  String get notificationsSoundIncomingRing => 'Eingehender Anruf';

  @override
  String get notificationsSoundCameraOn => 'Kamera an';

  @override
  String get notificationsSoundCameraOff => 'Kamera aus';

  @override
  String get notificationsSoundScreenShareStart => 'Bildschirmfreigabe starten';

  @override
  String get notificationsSoundScreenShareStop => 'Bildschirmfreigabe beenden';

  @override
  String get notificationsAfkTimeoutSyncFailed =>
      'Push-Benachrichtigungszeitlimit konnte nicht aktualisiert werden. Versuche es erneut.';

  @override
  String get notificationsMentionPreferenceSyncFailed =>
      'Aktualisierung der Erwähnungseinstellungen fehlgeschlagen. Bitte versuche es erneut.';

  @override
  String get notificationsPermissionDeniedTitle =>
      'Benachrichtigungen blockiert';

  @override
  String get notificationsEnableNotificationsPermissionDenied =>
      'Benachrichtigungen konnten nicht aktiviert werden. Erlaube Benachrichtigungsberechtigungen, um fortzufahren.';

  @override
  String get notificationsPushDeliveryProviderLabel => 'Push-Anbieter';

  @override
  String get notificationsPushDeliveryDistributorLabel => 'Distributor';

  @override
  String get notificationsPushDeliveryDistributorNone => 'Nicht ausgewählt';

  @override
  String get notificationsPushDeliveryDistributorSheetTitle =>
      'Distributor auswählen';

  @override
  String get notificationsPushDeliveryDistributorPickAccessibility =>
      'Push-Distributor ändern';

  @override
  String get notificationsPushDeliveryGatewayLabel => 'Gateway';

  @override
  String get notificationsPushDeliveryBackgroundLabel =>
      'Hintergrundzustellung';

  @override
  String get notificationsPushDeliveryBackgroundRestricted => 'Eingeschränkt';

  @override
  String get notificationsPushDeliveryBackgroundAllowAccessibility =>
      'Hintergrundzustellung eingeschränkt. Erlaube OpenPak die Ausführung im Hintergrund, damit Benachrichtigungen rechtzeitig ankommen';

  @override
  String get notificationsPushDeliveryRelayLabel => 'OpenPak-Push-Relay';

  @override
  String get notificationsPushDeliveryRelayInUse => 'Aktiv';

  @override
  String get notificationsPushDeliveryRelayOff => 'Aus';

  @override
  String get notificationsPushDeliveryRelayNotUsed => 'Nicht verwendet';

  @override
  String get notificationsPushRelaySectionTitle =>
      'Relais für Push-Benachrichtigungen';

  @override
  String notificationsPushRelaySectionDescription(String pushProvider) {
    return '$pushProvider liefert Push-Benachrichtigungen nur über den eigenen Dienst aus, daher laufen Pushes für dieses Gerät über das OpenPak-Relais.';
  }

  @override
  String get notificationsPushRelayConsentLabel =>
      'OpenPak-Push-Relais verwenden';

  @override
  String get notificationsPushRelayConsentDescription =>
      'Wenn du das ausschaltest, wird die Push-Registrierung dieses Geräts entfernt, sodass es keine Push-Benachrichtigungen mehr erhält.';

  @override
  String get pushRelayConsentTitle => 'Relais für Push-Benachrichtigungen';

  @override
  String pushRelayConsentDescription(String pushProvider) {
    return '$pushProvider liefert Push-Benachrichtigungen nur über den eigenen Dienst aus, daher laufen Pushes für dieses Gerät über das OpenPak-Relais.';
  }

  @override
  String get pushRelayConsentNoticePrefix => 'Stimme dem ';

  @override
  String get pushRelayConsentNoticeLink => 'Datenschutzhinweis zum Push-Relais';

  @override
  String get pushRelayConsentNoticeSuffix =>
      ' zu, um Push-Benachrichtigungen auf diesem Gerät zu aktivieren. Du musst nur einmal pro Gerät zustimmen.';

  @override
  String get pushRelayConsentAgree => 'Zustimmen und fortfahren';

  @override
  String get pushRelayConsentDecline => 'Später';

  @override
  String pushRelayConsentDeclinedToast(String settingLabel) {
    return 'Push-Benachrichtigungen bleiben für dieses Konto auf diesem Gerät deaktiviert. Du kannst sie später über „$settingLabel“ in den Benachrichtigungseinstellungen aktivieren.';
  }

  @override
  String get pushRelayConsentDeclinedToastAction => 'Einstellungen öffnen';

  @override
  String get userSettingsNavLanguageAndTime => 'Sprache & Uhrzeit';

  @override
  String get languageAndTimeLanguageSectionTitle =>
      'Sprache der Benutzeroberfläche';

  @override
  String get languageAndTimeLanguageSectionDescription =>
      'Wähle die Sprache, die in der gesamten App verwendet wird';

  @override
  String get languageAndTimeTimeFormatSectionTitle => 'Zeitformat';

  @override
  String get languageAndTimeTimeFormatSectionDescription =>
      'Wähle aus, wie Uhrzeiten in der App angezeigt werden';

  @override
  String get languageAndTimeTimeFormatSelectionLabel => 'Zeitanzeige auswählen';

  @override
  String get languageAndTimeTimeFormatAuto => 'Automatisch';

  @override
  String get languageAndTimeTimeFormat12Hour => '12-Stunden-Format';

  @override
  String get languageAndTimeTimeFormat24Hour => '24-Stunden-Format';

  @override
  String languageAndTimeTimeFormatAppLanguage(String format) {
    return 'Zeitformat der App-Sprache: $format';
  }

  @override
  String languageAndTimeTimeFormatSystemLocale(String format) {
    return 'Zeitformat des Systems: $format';
  }

  @override
  String get languageAndTimeUseSystemLocaleForTimeFormat =>
      'Systemeinstellungen für das Zeitformat verwenden';

  @override
  String get languageAndTimeTimeFormatSyncFailed =>
      'Zeitformat konnte nicht aktualisiert werden';

  @override
  String get userSettingsNavDefaultApps => 'Standard-Apps';

  @override
  String get defaultAppsWebBrowserSectionTitle => 'Webbrowser';

  @override
  String get defaultAppsWebBrowserSectionDescription =>
      'Wähle, welcher Browser geöffnet wird, wenn du auf einen Link tippst.';

  @override
  String get defaultAppsWebBrowserNativeAppNote =>
      'Wenn eine App für eine Website installiert ist, werden Links zuerst in dieser App geöffnet.';

  @override
  String get defaultAppsWebBrowserInApp => 'In-App-Browser';

  @override
  String get defaultAppsWebBrowserExternal => 'Externer Browser';

  @override
  String get userSettingsNavAppIcon => 'App-Symbol';

  @override
  String get appIconSectionTitle => 'App-Symbol';

  @override
  String get appIconSectionDescription =>
      'Wähle aus, welches Symbol auf deinem Startbildschirm angezeigt wird.';

  @override
  String get appIconSectionDescriptionAndroid =>
      'Wähle aus, welches Symbol auf deinem Startbildschirm erscheint. Beim Ändern des Symbols wird die App neu gestartet.';

  @override
  String get appIconAndroidChangeTitle => 'App-Symbol ändern?';

  @override
  String get appIconAndroidChangeDescription =>
      'OpenPak wird neu gestartet, um das neue Symbol auf dem Startbildschirm zu übernehmen.';

  @override
  String get appIconAndroidChangeConfirm => 'Symbol ändern';

  @override
  String get appIconOptionDefault => 'Standard';

  @override
  String get appIconOptionStarfield => 'Sternenfeld';

  @override
  String get appIconOptionSweden => 'Schweden';

  @override
  String get appIconOptionGreyscale => 'Graustufen';

  @override
  String get appIconOptionRainbow => 'Regenbogen';

  @override
  String get appIconOptionWaves => 'Wellen';

  @override
  String get appIconOptionChromaticAberration => 'Chromatische Aberration';

  @override
  String get appIconOptionDefaultBrutalist => 'Brutalistisch';

  @override
  String get appIconOptionGreyscaleBrutalist => 'Graustufen brutalistisch';

  @override
  String get appIconUnsupported =>
      'Das Ändern des App-Symbols ist auf diesem Gerät nicht verfügbar.';

  @override
  String get userSettingsNavAdvanced => 'Erweitert';

  @override
  String get advancedPerformanceReportingTitle => 'Leistungsberichte';

  @override
  String get advancedCrashReportingSectionDescription =>
      'Hilf OpenPak, Fehler in dieser App zu beheben, indem du Absturz- und Leistungsdaten teilst. Diese Option ist standardmäßig deaktiviert.';

  @override
  String get advancedPerformanceReportingLabel =>
      'Absturz- und Leistungsberichte senden';

  @override
  String get advancedCrashReportingDescription =>
      'Berichte gehen an den Fehler-Tracker von OpenPak, auch wenn du bei einer anderen Instanz angemeldet bist. Sie sind mit einer zufälligen ID dieser Installation verknüpft und enthalten weder deine Konto-ID noch Instanznamen oder Nachrichteninhalte.';

  @override
  String get observabilityReportingConsentTitle => 'Hilf, Abstürze zu beheben';

  @override
  String get observabilityReportingConsentSubtitle =>
      'OpenPak wurde unerwartet beendet. Ein Absturzbericht hilft uns, das Problem schneller zu finden und zu beheben.';

  @override
  String get observabilityReportingConsentBody =>
      'Berichte enthalten Absturzprotokolle, Fehler, Leistungsdaten, Zeitmessungen von Netzwerkanfragen sowie die Bildschirme und Tipps, die zu einem Problem geführt haben, verknüpft mit einer zufälligen ID für diese Installation. Sie enthalten nie Nachrichteninhalte und gehen nur an OpenPaks eigenes Fehlertracking. Du kannst das jederzeit deaktivieren.';

  @override
  String observabilityReportingConsentEnableLater(String reportingToggle) {
    return 'Um dies später zu aktivieren, öffne Einstellungen → Erweitert → $reportingToggle.';
  }

  @override
  String get observabilityReportingConsentAgree => 'Absturzberichte senden';

  @override
  String get observabilityReportingConsentDecline => 'Nicht mehr fragen';

  @override
  String get observabilityReportingConsentNotNow => 'Später';

  @override
  String get advancedSettingsConfigure => 'Konfigurieren';

  @override
  String get advancedSettingsCategoryPrivacy => 'Datenschutz';

  @override
  String get advancedSettingsCategoryAppearance => 'Erscheinungsbild';

  @override
  String get advancedSettingsCategoryAccessibility => 'Bedienungshilfen';

  @override
  String get advancedSettingsCategoryChat => 'Chat';

  @override
  String get advancedSettingsCategoryMedia => 'Medien';

  @override
  String get advancedSettingsCategoryVoice => 'Sprachanruf';

  @override
  String get advancedSettingsCategoryDeveloper => 'Entwickler';

  @override
  String get advancedSettingEnableTextSelectionLabel =>
      'Textauswahl aktivieren';

  @override
  String get advancedSettingEnableTextSelectionDescription =>
      'Erlaubt die Textauswahl in der App';

  @override
  String get advancedSettingVideoSeekThumbnailsLabel =>
      'Video-Vorschau für die Zeitleiste aktivieren';

  @override
  String get advancedSettingVideoSeekThumbnailsDescription =>
      'Vorschaubild oder aktuelles Einzelbild beim Spulen im Video';

  @override
  String get advancedSettingHapticFeedbackLabel => 'Haptisches Feedback';

  @override
  String get advancedSettingHapticFeedbackDescription =>
      'Vibrationsfeedback für Tippen und Aktionen. Wird nicht geräteübergreifend synchronisiert.';

  @override
  String get advancedSettingShowNekoLabel => 'Neko anzeigen';

  @override
  String get advancedSettingShowNekoDescription =>
      'Neko-Katze, die deinem Mauszeiger folgt';

  @override
  String get advancedSettingShowNekoDescriptionTouch =>
      'Neko in deiner Chat-Eingabe anzeigen';

  @override
  String get advancedSettingMobileSplashZoomAnimationLabel =>
      'Splash-Zoom-Animation';

  @override
  String get advancedSettingMobileSplashZoomAnimationDescription =>
      'Das Logo beim Verlassen des Startbildschirms verkleinern';

  @override
  String get advancedSettingSplashQuotesLabel =>
      'Zitate auf dem Startbildschirm';

  @override
  String get advancedSettingSplashQuotesDescription =>
      'Zeigt ein zufälliges Zitat auf dem Startbildschirm. Wird nicht zwischen Geräten synchronisiert.';

  @override
  String get advancedSettingKeyboardHintsLabel => 'Tastaturhinweise';

  @override
  String get advancedSettingKeyboardHintsDescription =>
      'Tastenkombinationshinweise in Tooltips anzeigen';

  @override
  String get advancedSettingEnableFavoritesLabel => 'Favoriten aktivieren';

  @override
  String get advancedSettingEnableFavoritesDescription =>
      'Favoriten in der gesamten App anzeigen';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorLabel =>
      'Verhalten beim Beitreten von Sprachkanälen';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorDescription =>
      'Bestätigung oder Doppelklick zum Beitreten zu einem Sprachkanal in der Community';

  @override
  String get advancedSettingRequireDoubleClickJoinLabel =>
      'Doppelklick zum Beitreten von Sprachkanälen erforderlich';

  @override
  String get advancedSettingConfirmBeforeJoiningVoiceLabel =>
      'Vor Beitritt zu Sprachkanälen bestätigen';

  @override
  String get advancedSettingAutoSendGifsLabel =>
      'GIFs nach Auswahl automatisch senden';

  @override
  String get advancedSettingAutoSendGifsDescription =>
      'GIFs aus der Auswahl ohne Bestätigung automatisch senden';

  @override
  String get advancedSettingSaveGifFavoritesLabel =>
      'GIF-Favoriten als gespeicherte Medien sichern';

  @override
  String get advancedSettingSaveGifFavoritesDescription =>
      'Auswählen, wie mit Stern markierte GIF-Favoriten gespeichert werden';

  @override
  String get advancedSettingMediaButtonsLabel => 'Medien-Buttons';

  @override
  String get advancedSettingMediaButtonsDescription =>
      'Passe an, welche Schaltflächen und Anzeigen auf Medienanhängen und -einbettungen angezeigt werden';

  @override
  String get advancedSettingPreuploadAttachmentsLabel =>
      'Anhänge vor dem Senden hochladen';

  @override
  String get advancedSettingPreuploadAttachmentsDescription =>
      'Beginne mit dem Hochladen von Anhängen, sobald diese zum Nachrichtenfeld hinzugefügt wurden';

  @override
  String get advancedSettingStripTrackingLabel =>
      'Tracking-Parameter aus URLs entfernen';

  @override
  String get advancedSettingStripTrackingDescription =>
      'Tracking-Parameter automatisch aus URLs in deinen gesendeten Nachrichten entfernen';

  @override
  String get advancedSettingTrustAllLinksLabel =>
      'Allen externen Links vertrauen';

  @override
  String get advancedSettingSearchEnginesLabel => 'Suchmaschinen';

  @override
  String get advancedSettingSearchEnginesDescription =>
      'Suchmaschinen konfigurieren, die bei der Auswahl von Text verwendet werden';

  @override
  String get advancedSettingTranslatorsLabel => 'Übersetzer';

  @override
  String get advancedSettingTranslatorsDescription =>
      'Konfiguriere die verwendeten Übersetzungsdienste für den ausgewählten Text';

  @override
  String get advancedSettingReverseImageSearchLabel => 'Bilderrückwärtssuche';

  @override
  String get advancedSettingReverseImageSearchDescription =>
      'Anbieter für die Bilderrückwärtssuche';

  @override
  String get advancedSettingMessageActionBarLabel =>
      'Nachrichten-Aktionsleiste';

  @override
  String get advancedSettingMessageActionBarDescription =>
      'Die Aktionsleiste anpassen, die beim Bewegen des Mauszeigers über Nachrichten angezeigt wird';

  @override
  String get advancedSettingExpressionAutocompleteLabel =>
      'Ausdrucksvervollständigung';

  @override
  String get advancedSettingExpressionAutocompleteDescription =>
      'Wähle aus, was angezeigt wird, wenn du einen Doppelpunkt im Nachrichtenfeld eingibst';

  @override
  String get advancedSettingInputButtonsLabel =>
      'Schaltflächen für die Nachrichteneingabe';

  @override
  String get advancedSettingInputButtonsDescription =>
      'Wähle aus, welche Schaltflächen im Eingabefeld für Nachrichten angezeigt werden sollen';

  @override
  String get advancedSettingScrollToBottomOnSendLabel =>
      'Beim Senden einer Nachricht nach unten scrollen';

  @override
  String get advancedSettingScrollToBottomOnSendDescription =>
      'Wähle, wie sich der Chat nach dem Senden einer Nachricht bewegt';

  @override
  String get advancedSettingSkipMarkAllAsReadLabel =>
      'Bestätigung für \"Alle als gelesen markieren\" überspringen';

  @override
  String get advancedSettingSkipMarkAllAsReadDescription =>
      'Alle ungelesenen Posteingangskanäle sofort als gelesen markieren, ohne Bestätigung';

  @override
  String get advancedSettingHideMutedChannelsLabel =>
      'Stummgeschaltete Kanäle standardmäßig ausblenden';

  @override
  String get advancedSettingHideMutedChannelsDescription =>
      'Stummgeschaltete Kanäle in den Community-Seitenleisten ausblenden';

  @override
  String get advancedSettingShowGifIndicatorLabel => 'GIF-Indikator anzeigen';

  @override
  String get advancedSettingShowAttachmentExpiryLabel =>
      'Ablaufanzeige für Anhänge zeigen';

  @override
  String get advancedSettingShowMediaDeleteLabel => 'Löschen-Button anzeigen';

  @override
  String get advancedSettingShowMediaDownloadLabel =>
      'Download-Button anzeigen';

  @override
  String get advancedSettingShowMediaFavoriteLabel =>
      'Favoriten-Button anzeigen';

  @override
  String get advancedSettingShowSuppressEmbedsLabel =>
      'Schaltfläche „Einbettungen unterdrücken“ anzeigen';

  @override
  String get advancedSettingShowMessageActionBarLabel =>
      'Nachrichten-Aktionsleiste anzeigen';

  @override
  String get advancedSettingShowOnlyMoreButtonLabel =>
      'Nur die Schaltfläche \"Mehr\" anzeigen';

  @override
  String get advancedSettingShowQuickReactionsLabel =>
      'Schnelle Reaktionen anzeigen';

  @override
  String get advancedSettingEnableShiftToExpandLabel =>
      'Umschalttaste zum Erweitern aktivieren';

  @override
  String get advancedSettingShowDefaultEmojisAutocompleteLabel =>
      'Standard-Emojis in der Ausdrucksvervollständigung anzeigen';

  @override
  String get advancedSettingShowCustomEmojisAutocompleteLabel =>
      'Eigene Emojis in der Ausdrucksvervollständigung anzeigen';

  @override
  String get advancedSettingShowStickersAutocompleteLabel =>
      'Sticker in der Ausdrucks-Autovervollständigung anzeigen';

  @override
  String get advancedSettingShowSavedMediaAutocompleteLabel =>
      'Gespeicherte Medien in der Ausdrucksvervollständigung anzeigen';

  @override
  String get advancedSettingShowGifsButtonLabel => 'GIF-Schaltfläche anzeigen';

  @override
  String get advancedSettingShowMediaButtonLabel => 'Medien-Button anzeigen';

  @override
  String get advancedSettingShowStickersButtonLabel =>
      'Sticker-Button anzeigen';

  @override
  String get advancedSettingShowEmojiButtonLabel => 'Emoji-Taste anzeigen';

  @override
  String get advancedSettingShowSendButtonLabel => 'Senden-Button anzeigen';

  @override
  String get advancedSettingNewDeviceAlertsLabel =>
      'Benachrichtigungen für neue Geräte anzeigen';

  @override
  String get advancedSettingNewDeviceAlertsDescription =>
      'Bei neuen Audiogeräten nachfragen';

  @override
  String get advancedSettingConnectionVolumeControlsLabel =>
      'Verbindungslautstärkeregelung';

  @override
  String get advancedSettingConnectionVolumeControlsDescription =>
      'Lautstärkeregler für einzelne Geräte der Teilnehmer in Sprachchat-Menüs anzeigen';

  @override
  String get advancedSettingScreenSharePreviewBehaviorLabel =>
      'Verhalten der Bildschirmfreigabe-Vorschau';

  @override
  String get advancedSettingScreenSharePreviewBehaviorDescription =>
      'Vorschau-, Popout- und Stream-Thumbnail-Verhalten';

  @override
  String get advancedSettingScreenShareCodecLabel =>
      'Codec für Bildschirmfreigabe';

  @override
  String get advancedSettingScreenShareCodecDescription =>
      'Videocodec für Bildschirmfreigabe';

  @override
  String get advancedSettingScreenShareCodecAuto => 'Automatisch (empfohlen)';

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
      'Bildschirmfreigabe-Vorschau im Hintergrund pausieren';

  @override
  String get advancedSettingHideStreamPreviewLabel =>
      'Vorschaubild meines Streams ausblenden';

  @override
  String get advancedSettingDeveloperModeLabel => 'Entwicklermodus aktivieren';

  @override
  String get advancedSettingDeveloperModeDescription =>
      'Entwicklermodus aktivieren';

  @override
  String get advancedSettingDefaultSearchEngineLabel => 'Standardsuchmaschine';

  @override
  String get advancedSettingDefaultSearchEngineDescription =>
      'Wähle, welche Suchmaschine standardmäßig verwendet wird, wenn du ausgewählten Text suchst.';

  @override
  String get advancedSettingBuiltInSearchEnginesLabel =>
      'Integrierte Suchmaschinen';

  @override
  String get advancedSettingBuiltInSearchEnginesDescription =>
      'Integrierte Suchmaschinen aktivieren oder deaktivieren. Aktivierte Suchmaschinen erscheinen im Kontextmenü der Nachricht, wenn Text ausgewählt ist.';

  @override
  String get advancedSettingCustomSearchEnginesLabel =>
      'Benutzerdefinierte Suchmaschinen';

  @override
  String advancedSettingCustomSearchEnginesDescription(Object query) {
    return 'Füge eigene Suchmaschinen mit einem benutzerdefinierten URL-Muster hinzu. Verwende „$query“ als Platzhalter für den Suchtext.';
  }

  @override
  String get advancedSettingAddSearchEngineLabel => 'Suchmaschine hinzufügen';

  @override
  String get advancedSettingEnableAtLeastOneSearchEngineLabel =>
      'Aktiviere mindestens eine Suchmaschine unten.';

  @override
  String get advancedSettingRemoveSearchEngineLabel => 'Suchmaschine entfernen';

  @override
  String get advancedSettingDefaultTranslatorLabel => 'Standard-Übersetzer';

  @override
  String get advancedSettingDefaultTranslatorDescription =>
      'Wähle, welcher Übersetzer standardmäßig verwendet wird, wenn du ausgewählten Text übersetzt.';

  @override
  String get advancedSettingBuiltInTranslatorsLabel => 'Integrierte Übersetzer';

  @override
  String get advancedSettingBuiltInTranslatorsDescription =>
      'Integrierte Übersetzer aktivieren oder deaktivieren. Aktivierte Übersetzer erscheinen im Nachrichten-Kontextmenü, wenn Text ausgewählt ist.';

  @override
  String get advancedSettingCustomTranslatorsLabel =>
      'Benutzerdefinierte Übersetzer';

  @override
  String advancedSettingCustomTranslatorsDescription(Object query) {
    return 'Füge eigene Übersetzer mit einem benutzerdefinierten URL-Muster hinzu. Verwende „$query“ als Platzhalter für den zu übersetzenden Text.';
  }

  @override
  String get advancedSettingAddTranslatorLabel => 'Übersetzer hinzufügen';

  @override
  String get advancedSettingEnableAtLeastOneTranslatorLabel =>
      'Aktiviere mindestens einen Übersetzer unten.';

  @override
  String get advancedSettingRemoveTranslatorLabel => 'Übersetzer entfernen';

  @override
  String get advancedSettingDefaultReverseImageSearchLabel =>
      'Standard-Rückwärtssuche für Bilder';

  @override
  String get advancedSettingDefaultReverseImageSearchDescription =>
      'Wähle, welcher Dienst standardmäßig für die Bilderrückwärtssuche verwendet wird.';

  @override
  String get advancedSettingBuiltInReverseImageSearchLabel =>
      'Integrierte Bilderrückwärtssuche';

  @override
  String get advancedSettingBuiltInReverseImageSearchDescription =>
      'Integrierte Anbieter für die Bilderrückwärtssuche aktivieren oder deaktivieren. Aktivierte Anbieter erscheinen in den Optionen von Bildern.';

  @override
  String get advancedSettingCustomReverseImageSearchLabel =>
      'Benutzerdefinierte Bilderrückwärtssuche';

  @override
  String advancedSettingCustomReverseImageSearchDescription(Object url) {
    return 'Füge eigene Anbieter für die umgekehrte Bildersuche mit einem benutzerdefinierten URL-Muster hinzu. Verwende \'$url\' als Platzhalter für die Bild-URL.';
  }

  @override
  String get advancedSettingAddReverseImageSearchLabel =>
      'Rückwärtssuche für Bilder hinzufügen';

  @override
  String searchProviderSearchWith(String engine) {
    return 'Mit $engine suchen';
  }

  @override
  String searchProviderTranslateWith(String engine) {
    return 'Mit $engine übersetzen';
  }

  @override
  String get advancedSettingEnableAtLeastOneReverseImageSearchLabel =>
      'Aktiviere unten mindestens einen Anbieter für die Bilderrückwärtssuche.';

  @override
  String get advancedSettingRemoveReverseImageSearchLabel =>
      'Bilderrückwärtssuche entfernen';

  @override
  String get advancedSettingAddSearchEngineTitle => 'Suchmaschine hinzufügen';

  @override
  String get advancedSettingEditSearchEngineTitle => 'Suchmaschine bearbeiten';

  @override
  String get advancedSettingAddTranslatorTitle =>
      'Übersetzungsanbieter hinzufügen';

  @override
  String get advancedSettingEditTranslatorTitle =>
      'Übersetzungsanbieter bearbeiten';

  @override
  String get advancedSettingAddReverseImageSearchTitle =>
      'Suchmaschine für die Bilderrückwärtssuche hinzufügen';

  @override
  String get advancedSettingEditReverseImageSearchTitle =>
      'Suchmaschine für die Bilderrückwärtssuche bearbeiten';

  @override
  String get advancedSettingSearchProviderNameLabel => 'Name';

  @override
  String get advancedSettingSearchProviderUrlLabel => 'URL-Muster';

  @override
  String get advancedSettingSearchProviderNameTextPlaceholder =>
      'Meine Suchmaschine';

  @override
  String get advancedSettingSearchProviderNameTranslatePlaceholder =>
      'Mein Übersetzer';

  @override
  String get advancedSettingSearchProviderNameImagePlaceholder =>
      'Meine Bilderrückwärtssuche';

  @override
  String advancedSettingSearchProviderUrlTextHint(Object query) {
    return 'Gib \'$query\' ein, wo der Suchtext eingefügt werden soll.';
  }

  @override
  String advancedSettingSearchProviderUrlTranslateHint(Object query) {
    return 'Verwende „$query“, wo der zu übersetzende Text eingefügt werden soll.';
  }

  @override
  String advancedSettingSearchProviderUrlImageHint(Object url) {
    return 'Verwende \'$url\', um die Bild-URL einzufügen.';
  }

  @override
  String get advancedSettingSearchProviderNameRequired =>
      'Name ist erforderlich.';

  @override
  String get advancedSettingSearchProviderUrlRequired =>
      'URL-Muster ist erforderlich.';

  @override
  String advancedSettingSearchProviderUrlMustContainQuery(Object query) {
    return 'Das URL-Muster muss den Platzhalter „$query“ enthalten.';
  }

  @override
  String advancedSettingSearchProviderUrlMustContainUrl(Object url) {
    return 'Das URL-Muster muss den Platzhalter \"$url\" enthalten.';
  }

  @override
  String get advancedSettingSearchProviderUrlMustBeValid =>
      'Das URL-Muster muss eine gültige URL sein.';

  @override
  String get advancedSettingAddSearchProviderAction => 'Hinzufügen';

  @override
  String get advancedSettingEditSearchProviderAction => 'Bearbeiten';

  @override
  String get advancedSettingRemoveSearchProviderConfirmAction => 'Entfernen';

  @override
  String advancedSettingRemoveSearchProviderConfirmDescription(
    String engineName,
  ) {
    return 'Möchtest du $engineName wirklich entfernen?';
  }

  @override
  String get userSettingsNavApplications => 'Anwendungen';

  @override
  String get userSettingsNavAppLogs => 'App-Protokolle';

  @override
  String get userSettingsNavFluxerAppPrivacyPolicy =>
      'Datenschutzerklärung der OpenPak-App';

  @override
  String get userSettingsTitle => 'Einstellungen';

  @override
  String get userSettingsCopyAppInfo => 'App-Infos kopieren';

  @override
  String get userSettingsNavDeveloperTools => 'Entwicklertools';

  @override
  String get userSettingsNavLimitsConfig => 'Limits-Konfiguration';

  @override
  String get userSettingsNavFeatureFlags => 'Feature Flags';

  @override
  String get userSettingsNavHelp => 'Hilfe und Support';

  @override
  String get userSettingsNavWhatsNew => 'Neuigkeiten';

  @override
  String get userSettingsJoinFluxerLabs => 'OpenPak Labs beitreten';

  @override
  String get userSettingsGiveFeedback => 'Feedback geben';

  @override
  String get userSettingsNavAppLicenses => 'App-Lizenzen';

  @override
  String get userSettingsAppLicensesDescription =>
      'Open-Source-Software, die von dieser App verwendet wird. Diese App wurde mit Flutter erstellt.';

  @override
  String get userSettingsAppLicensesLoadError =>
      'App-Lizenzen konnten nicht geladen werden.';

  @override
  String userSettingsAppLicensesPackageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Lizenzen',
      one: '1 Lizenz',
    );
    return '$_temp0';
  }

  @override
  String get userSettingsNavLogOut => 'Abmelden';

  @override
  String get userSettingsLogOutConfirmTitle => 'Abmelden?';

  @override
  String get userSettingsLogOutConfirmDescription =>
      'Du kannst dich jederzeit wieder anmelden.';

  @override
  String get quickSwitcherTabSearch => 'Suchen';

  @override
  String get quickSwitcherTabFriends => 'Freunde';

  @override
  String get quickSwitcherSearchPlaceholder =>
      'Nach Kanälen, Personen oder Communitys suchen';

  @override
  String get quickSwitcherSearchFriends => 'Freunde suchen';

  @override
  String get quickSwitcherNoMatchesFound => 'Keine Treffer gefunden';

  @override
  String get quickSwitcherEmptyHint =>
      'Versuch einen anderen Namen oder nutze die Präfixe @ / # / ! / *, um die Ergebnisse zu filtern.';

  @override
  String get quickSwitcherTitle => 'Schnellwechsel';

  @override
  String quickSwitcherFooterPrefixHint(
    String peoplePrefix,
    String textChannelPrefix,
    String voiceChannelPrefix,
    String communityPrefix,
  ) {
    return 'Beginne Suchen mit $peoplePrefix $textChannelPrefix $voiceChannelPrefix $communityPrefix, um Ergebnisse einzugrenzen.';
  }

  @override
  String get discoverySidebarApps => 'Apps';

  @override
  String get discoverySidebarThemes => 'Designs';

  @override
  String get discoverySidebarComingSoon => 'Bald verfügbar';

  @override
  String discoverySidebarComingSoonItem(String itemLabel) {
    return '$itemLabel, bald verfügbar';
  }

  @override
  String get quickSwitcherSectionPeople => 'Personen';

  @override
  String get quickSwitcherSectionTextChannels => 'Textkanäle';

  @override
  String get quickSwitcherSectionVoiceChannels => 'Sprachkanäle';

  @override
  String get quickSwitcherSectionCommunities => 'Communitys';

  @override
  String get quickSwitcherHomeLabel => 'Startseite';

  @override
  String get quickSwitcherDirectMessagesLabel => 'Direktnachrichten';

  @override
  String get quickSwitcherFavoritesLabel => 'Favoriten';

  @override
  String get quickSwitcherUserSettingsLabel => 'Benutzereinstellungen';

  @override
  String get quickSwitcherNotificationsLabel => 'Benachrichtigungen';

  @override
  String get quickSwitcherBookmarksLabel => 'Lesezeichen';

  @override
  String get savedMessagesEmptyTitle => 'Keine Lesezeichen';

  @override
  String get savedMessagesEmptyBody =>
      'Nachrichten als Lesezeichen speichern, um sie später wiederzufinden.';

  @override
  String get savedMessagesEndBody => 'Hier gibt es nichts weiter zu sehen.';

  @override
  String get savedMessagesRemoveTooltip => 'Lesezeichen entfernen';

  @override
  String get savedMessagesAddedToast => 'Zu Lesezeichen hinzugefügt';

  @override
  String get savedMessagesRemovedToast => 'Aus Lesezeichen entfernt';

  @override
  String get quickSwitcherMentionsLabel => 'Erwähnungen';

  @override
  String get quickSwitcherFriendsEmptyTitle => 'Noch keine Freunde';

  @override
  String get quickSwitcherFriendsEmptyHint =>
      'Füge einen Freund hinzu, um loszulegen.';

  @override
  String get quickSwitcherFriendsNoMatchTitle =>
      'Keine Freunde entsprechen der Suche';

  @override
  String get quickSwitcherFriendsNoMatchHint => 'Anderen Namen versuchen.';

  @override
  String get uiClose => 'Schließen';

  @override
  String get chatJumpToBottom => 'Zum Ende springen';

  @override
  String get chatUnreadDividerNew => 'Neu';

  @override
  String get uiConfirm => 'Bestätigen';

  @override
  String get uiUnderstood => 'Verstanden';

  @override
  String get uiLoading => 'Lädt';

  @override
  String get uiSearch => 'Suchen';

  @override
  String get uiStartCall => 'Anruf starten';

  @override
  String get uiStartVideoCall => 'Videoanruf starten';

  @override
  String get uiPlay => 'Wiedergabe';

  @override
  String get uiPause => 'Pause';

  @override
  String get uiDownload => 'Herunterladen';

  @override
  String get uiMoreActions => 'Weitere Aktionen';

  @override
  String get uiUnsavedChanges => 'Ungespeicherte Änderungen';

  @override
  String get uiReset => 'Zurücksetzen';

  @override
  String get uiUnsavedChangesCareful =>
      'Achtung – du hast ungespeicherte Änderungen';

  @override
  String get uiSaveChanges => 'Änderungen speichern';

  @override
  String get uiOpenColorPicker => 'Farbwähler öffnen';

  @override
  String get uiSelectPlaceholder => 'Auswählen';

  @override
  String get uiSearchPlaceholder => 'Suchen';

  @override
  String get uiNoOptionsFound => 'Keine Optionen gefunden';

  @override
  String get uiDismissNotification => 'Benachrichtigung schließen';

  @override
  String get uiColorPickerTitle => 'Farbauswahl';

  @override
  String get mentionConfirmTitle => 'Alle erwähnen?';

  @override
  String mentionConfirmEveryoneBody(int count) {
    return 'Dies benachrichtigt $count Mitglieder. Fortfahren?';
  }

  @override
  String mentionConfirmHereBody(int count) {
    return 'Dies benachrichtigt $count Mitglieder, die online sind. Fortfahren?';
  }

  @override
  String mentionConfirmRoleBody(int count, String roleName) {
    return 'Dies benachrichtigt $count Mitglieder mit der Rolle $roleName. Fortfahren?';
  }

  @override
  String get mentionConfirmButton => 'Erwähnen';

  @override
  String get composerEmojiUnavailable =>
      'Dieses Emoji kannst du hier nicht verwenden.';

  @override
  String get instanceUrlLabel => 'Instanz-URL';

  @override
  String get instanceUrlPlaceholder =>
      'Instanz-URL eingeben (z. B. community.openpak.org)';

  @override
  String get instanceUrlHelper =>
      'Nutze community.openpak.org für die offizielle Instanz oder die genaue URL einer selbst gehosteten Instanz.';

  @override
  String get resetToDefaultInstance => 'Auf OpenPak zurücksetzen';

  @override
  String get instanceConnect => 'Verbinden';

  @override
  String get instanceConnecting => 'Verbindung wird hergestellt …';

  @override
  String get instanceConnectFailed => 'Verbindung zur Instanz fehlgeschlagen';

  @override
  String instanceConnectFailedDomain(String domain) {
    return 'Verbindung zu $domain konnte nicht hergestellt werden. Versuche es noch einmal.';
  }

  @override
  String get instanceInvalidDiscoveryResponse =>
      'Die Konfiguration dieser Instanz konnte nicht gelesen werden. Überprüfe die Adresse und versuche es erneut.';

  @override
  String instanceOutdatedForClient(String domain) {
    return 'Diese Instanz ist für diese App veraltet. Bitte die Betreiber von $domain, OpenPak zu aktualisieren.';
  }

  @override
  String instanceRequiresNewerClient(String domain) {
    return '$domain verwendet eine neuere Version von OpenPak als diese App. Aktualisiere die App und versuche es dann erneut.';
  }

  @override
  String instanceInsecureConnection(String domain) {
    return '$domain verwendet keine sichere Verbindung (https). OpenPak verbindet sich über http nur mit Instanzen in deinem lokalen Netzwerk.';
  }

  @override
  String get instanceCompatibilityTitle =>
      'Diese Instanz kann nicht verwendet werden';

  @override
  String get instanceCompatibilityRetry => 'Erneut versuchen';

  @override
  String get instanceCompatibilityUpdateApp => 'App aktualisieren';

  @override
  String get instanceCompatibilityStatusPagePrompt =>
      'Auf der Statusseite findest du Neuigkeiten.';

  @override
  String get instanceCompatibilityStatusPageLink => 'Statusseite';

  @override
  String get recentInstances => 'Kürzliche Instanzen';

  @override
  String removeRecentInstance(String domain) {
    return '$domain aus kürzlichen Instanzen entfernen';
  }

  @override
  String get instanceSheetTitle => 'Mit Instanz verbinden';

  @override
  String get changeInstance => 'Ändern';

  @override
  String get instanceConnectionRequired =>
      'Verbinde dich mit der Instanz, um dich anzumelden';

  @override
  String get guildNavbarDirectMessages => 'Direktnachrichten';

  @override
  String get guildNavbarExploreDiscoverableCommunities =>
      'Communitys entdecken';

  @override
  String get discoveryExplore => 'Entdecken';

  @override
  String get discoveryExplorePublicCommunities =>
      'Öffentliche Communitys entdecken';

  @override
  String get discoveryListingSubheading =>
      'Möchtest du deine Community hier auflisten? Bewirb dich, wenn du die Anforderungen in den Einstellungen deiner Community > Entdecken erfüllst.';

  @override
  String get discoverySearchCommunities => 'Communitys suchen';

  @override
  String get discoveryFilterByLanguage => 'Nach Sprache filtern';

  @override
  String discoveryFilteringByLanguage(String language) {
    return 'Gefiltert nach $language';
  }

  @override
  String discoverySearchResultsFor(String query) {
    return 'Suchergebnisse für „$query“';
  }

  @override
  String get discoveryAllLanguages => 'Alle Sprachen';

  @override
  String get discoveryAllCategories => 'Alle';

  @override
  String get discoveryCategoryGaming => 'Gaming';

  @override
  String get discoveryCategoryMusic => 'Musik';

  @override
  String get discoveryCategoryEntertainment => 'Unterhaltung';

  @override
  String get discoveryCategoryEducation => 'Bildung';

  @override
  String get discoveryCategoryScienceAndTechnology => 'Wissenschaft & Technik';

  @override
  String get discoveryCategoryContentCreator => 'Content Creator';

  @override
  String get discoveryCategoryAnimeAndManga => 'Anime & Manga';

  @override
  String get discoveryCategoryMoviesAndTv => 'Filme & TV';

  @override
  String get discoveryCategoryOther => 'Sonstiges';

  @override
  String get discoveryNoCommunitiesMatch => 'Keine Communitys gefunden.';

  @override
  String get discoveryJoinCommunity => 'Community beitreten';

  @override
  String get discoveryOpenCommunity => 'Community öffnen';

  @override
  String get discoveryPublicCommunity => 'Öffentliche Community';

  @override
  String discoveryPreviewCommunity(String communityName) {
    return 'Vorschau von $communityName';
  }

  @override
  String get discoveryJoined => 'Beigetreten';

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
      other: '$countString Mitglieder',
      one: '1 Mitglied',
    );
    return '$_temp0';
  }

  @override
  String get discoveryNoDescription => 'Keine Beschreibung.';

  @override
  String get discoveryCommunities => 'Communitys';

  @override
  String get discoveryJoinErrorGenericTitle =>
      'Dieser Community konnte nicht beigetreten werden';

  @override
  String get discoveryJoinErrorGenericMessage =>
      'Es ist ein Fehler aufgetreten. Bitte versuche es gleich erneut.';

  @override
  String get discoveryJoinErrorFullTitle => 'Diese Community ist voll';

  @override
  String get discoveryJoinErrorFullMessage =>
      'Diese Community hat ihre Mitgliederbegrenzung erreicht, daher kannst du ihr im Moment nicht beitreten.';

  @override
  String get discoveryJoinErrorMaxGuildsTitle =>
      'Du bist der maximalen Anzahl an Communitys beigetreten';

  @override
  String get discoveryJoinErrorMaxGuildsMessage =>
      'Du bist der maximalen Anzahl von Communitys beigetreten. Verlasse eine und versuche es erneut.';

  @override
  String get discoveryJoinErrorBannedTitle =>
      'Du kannst dieser Community nicht beitreten';

  @override
  String get discoveryJoinErrorBannedMessage =>
      'Du wurdest aus dieser Community ausgeschlossen.';

  @override
  String get discoveryJoinErrorNotAvailableTitle =>
      'Diese Community ist nicht mehr verfügbar';

  @override
  String get discoveryJoinErrorNotAvailableMessage =>
      'Sie ist möglicherweise nicht mehr unter „Entdecken“ aufgeführt oder hat neue Beitritte deaktiviert. Aktualisiere die Seite, dann wird sie nicht mehr angezeigt.';

  @override
  String get discoveryJoinErrorRateLimitTitle => 'Du bist zu schnell';

  @override
  String get discoveryJoinErrorRateLimitMessage =>
      'Bitte warte einen Moment und versuche es erneut.';

  @override
  String get guildNavbarAddCommunity => 'Community hinzufügen';

  @override
  String get guildNavbarHelp => 'Hilfe';

  @override
  String get scrollIndicatorNew => 'Neu';

  @override
  String get scrollIndicatorNewMessages => 'Neue Nachrichten';

  @override
  String guildNavbarCollapseFolder(String folderName) {
    return '$folderName einklappen';
  }

  @override
  String get guildNavbarGuildSelected => 'ausgewählt';

  @override
  String get guildNavbarGuildUnread => 'ungelesen';

  @override
  String guildNavbarGuildMentions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Erwähnungen',
      one: '1 Erwähnung',
    );
    return '$_temp0';
  }

  @override
  String get navigationItemMuted => 'stummgeschaltet';

  @override
  String get authShowPassword => 'Passwort anzeigen';

  @override
  String get authHidePassword => 'Passwort ausblenden';

  @override
  String get authCheckStillWorking => 'Wird noch bearbeitet…';

  @override
  String get authVerificationFailed =>
      'Verifizierung konnte nicht abgeschlossen werden. Versuche es erneut.';

  @override
  String get chatLoadingMessages => 'Nachrichten werden geladen';

  @override
  String get friendsMessageFriend => 'Nachricht';

  @override
  String get friendsFriendActions => 'Aktionen für Freunde';

  @override
  String get friendsAcceptRequest => 'Freundschaftsanfrage annehmen';

  @override
  String get friendsDeclineRequest => 'Freundschaftsanfrage ablehnen';

  @override
  String get friendsCancelRequest => 'Freundschaftsanfrage zurückziehen';

  @override
  String get friendsOpenInbox => 'Posteingang';

  @override
  String get friendsPageTitle => 'Meine Freunde';

  @override
  String get friendsActiveNowTitle => 'Jetzt aktiv';

  @override
  String get friendsActiveNowEmptyTitle => 'Gerade ist es ruhig hier …';

  @override
  String get friendsActiveNowEmptyBody =>
      'Wenn Freunde in Sprachkanälen aktiv sind, wird ihre Aktivität hier angezeigt.';

  @override
  String get friendsTabOnline => 'Online';

  @override
  String get friendsTabAll => 'Alle';

  @override
  String get friendsTabPending => 'Ausstehend';

  @override
  String get friendsTabBlocked => 'Blockiert';

  @override
  String get friendsSearchOnline => 'Online-Freunde suchen';

  @override
  String get friendsSearchAll => 'Freunde suchen';

  @override
  String get friendsSearchPending => 'Ausstehende Anfragen suchen';

  @override
  String get friendsSearchBlocked => 'Blockierte Nutzer durchsuchen';

  @override
  String get friendsEmptySearchTitle => 'Keine Freunde entsprechen der Suche';

  @override
  String get friendsEmptySearchBody =>
      'Versuch einen anderen Namen oder überprüf die Schreibweise.';

  @override
  String get friendsEmptyOnlineTitle => 'Keine Freunde online';

  @override
  String get friendsEmptyOnlineBody =>
      'Wenn sie online sind, erscheinen sie hier.';

  @override
  String get friendsEmptyAllTitle => 'Noch keine Freunde';

  @override
  String get friendsEmptyAllBody =>
      'Wo wir hingehen, brauchen wir mehr Freunde.';

  @override
  String get friendsEmptyPendingTitle => 'Keine ausstehenden Anfragen';

  @override
  String get friendsEmptyPendingBody =>
      'Ausstehende Freundschaftsanfragen werden hier angezeigt.';

  @override
  String get friendsEmptyBlockedBody => 'Du hast niemanden blockiert.';

  @override
  String get friendsOutgoingStatus => 'Ausgehende Freundschaftsanfrage';

  @override
  String get friendsBlockedStatus => 'Blockiert';

  @override
  String get profileRemoveFriend => 'Freund entfernen';

  @override
  String get profileUnblockUser => 'Blockierung des Nutzers aufheben';

  @override
  String get profileAcceptFriendRequest => 'Freundschaftsanfrage annehmen';

  @override
  String get profileCancelFriendRequest => 'Freundschaftsanfrage zurückziehen';

  @override
  String get profileSendFriendRequest => 'Freund hinzufügen';

  @override
  String get accountOverflowMenu => 'Kontooptionen';

  @override
  String get navHome => 'Startseite';

  @override
  String get navNotifications => 'Benachrichtigungen';

  @override
  String get navYou => 'Du';

  @override
  String get guildFolderSettingsTitle => 'Ordnereinstellungen';

  @override
  String get guildFolderNameLabel => 'Ordnername';

  @override
  String get guildFolderColorLabel => 'Ordnerfarbe';

  @override
  String get guildFolderShowIconWhenCollapsed =>
      'Symbol anzeigen, wenn eingeklappt';

  @override
  String get guildFolderIconLabel => 'Ordnersymbol';

  @override
  String get guildFolderDelete => 'Ordner löschen';

  @override
  String get guildFolderIconFolder => 'Ordner';

  @override
  String get guildFolderIconStar => 'Stern';

  @override
  String get guildFolderIconHeart => 'Herz';

  @override
  String get guildFolderIconBookmark => 'Lesezeichen';

  @override
  String get guildFolderIconGameController => 'Gamecontroller';

  @override
  String get guildFolderIconShield => 'Schild';

  @override
  String get guildFolderIconMusicNote => 'Musiknote';

  @override
  String get guildFolderMarkAsRead => 'Ordner als gelesen markieren';

  @override
  String get guildBulkMuteCommunities => 'Communitys stummschalten';

  @override
  String get guildBulkUnmuteCommunities =>
      'Stummschaltung der Communitys aufheben';

  @override
  String get guildBulkCommunityNotificationSettings =>
      'Benachrichtigungseinstellungen für die Community';

  @override
  String get guildBulkCommunityPrivacySettings =>
      'Datenschutzeinstellungen der Community';

  @override
  String get guildBulkAllowEveryoneAndHere => '@everyone und @here erlauben';

  @override
  String get guildBulkAllowRoleMentions => 'Rollen-Erwähnungen zulassen';

  @override
  String get guildBulkEnableMobilePush =>
      'Mobile Push-Benachrichtigungen aktivieren';

  @override
  String get guildBulkDisableMobilePush =>
      'Mobile Push-Benachrichtigungen deaktivieren';

  @override
  String get guildBulkAllowDirectMessages => 'Direktnachrichten erlauben';

  @override
  String get guildBulkBlockDirectMessages => 'Direktnachrichten blockieren';

  @override
  String get guildBulkAllowBotDirectMessages =>
      'Direktnachrichten von Bots zulassen';

  @override
  String get guildBulkBlockBotDirectMessages =>
      'Direktnachrichten von Bots blockieren';

  @override
  String get guildNavbarGroupDm => 'Gruppen-DM';

  @override
  String get guildNavbarCreateChannel => 'Kanal erstellen';

  @override
  String get guildNavbarChannelType => 'Kanaltyp';

  @override
  String get guildNavbarTextChannel => 'Textkanal';

  @override
  String get guildNavbarTextChannelDescription =>
      'Nachrichten, Bilder, GIFs und Emojis senden';

  @override
  String get guildNavbarVoiceChannel => 'Sprachkanal';

  @override
  String get guildNavbarVoiceChannelDescription =>
      'Gemeinsam per Sprache, Video und Bildschirmfreigabe abhängen';

  @override
  String get guildNavbarLinkChannel => 'Kanal verknüpfen';

  @override
  String get guildNavbarLinkChannelDescription =>
      'Schneller Zugriff auf eine externe Website oder Ressource';

  @override
  String get guildNavbarNameLabel => 'Name';

  @override
  String get guildNavbarNewChannelHint => 'neuer-kanal';

  @override
  String get guildNavbarUrlLabel => 'URL';

  @override
  String get guildNavbarUrlHint => 'https://example.com';

  @override
  String get guildNavbarChannelTypeSelection => 'Kanaltyp auswählen';

  @override
  String get guildNavbarPrivateChannel => 'Privater Kanal';

  @override
  String get guildNavbarPrivateChannelDescription =>
      'Nur ausgewählte Mitglieder und Rollen können diesen Kanal sehen.';

  @override
  String get guildNavbarAddMembersOrRoles =>
      'Mitglieder oder Rollen hinzufügen';

  @override
  String get guildNavbarAddMembersOrRolesHint =>
      'Mitglieder oder Rollen suchen';

  @override
  String get guildNavbarCreateCategory => 'Kategorie erstellen';

  @override
  String get guildNavbarNewCategoryHint => 'Neue Kategorie';

  @override
  String guildNavbarInviteFriendsTo(String communityName) {
    return 'Freunde zu $communityName einladen';
  }

  @override
  String guildNavbarInviteRecipientsChannel(String channelName) {
    return 'Empfänger gelangen zu #$channelName';
  }

  @override
  String get guildNavbarInvitesPausedWarning =>
      'Einladungen wurden in dieser Community von einem Admin pausiert. Du kannst diesen Einladungslink zwar erstellen, er kann aber erst angenommen werden, wenn Einladungen wieder aktiviert sind.';

  @override
  String get guildNavbarSearchFriends => 'Freunde suchen';

  @override
  String get guildNavbarNoFriendsYet => 'Noch keine Freunde';

  @override
  String get guildNavbarNoResults => 'Keine Ergebnisse';

  @override
  String get guildNavbarInviteLinkPrompt =>
      'Oder sende einen Einladungslink an einen Freund:';

  @override
  String get guildNavbarInviteLink => 'Einladungslink';

  @override
  String get guildNavbarCopy => 'Kopieren';

  @override
  String get guildNavbarCopied => 'Kopiert!';

  @override
  String get guildNavbarInviteExpiresSevenDays =>
      'Dein Einladungslink läuft in 7 Tagen ab.';

  @override
  String get guildNavbarInviteNeverExpires =>
      'Dieser Einladungslink läuft nie ab.';

  @override
  String guildNavbarInviteExpiresIn(String duration) {
    return 'Dein Einladungslink läuft in $duration ab.';
  }

  @override
  String get guildNavbarEditInviteLink => 'Einladungslink bearbeiten';

  @override
  String get guildNavbarInviteLinkSettings =>
      'Einstellungen zum Einladungslink';

  @override
  String get guildNavbarExpireAfter => 'Läuft ab nach';

  @override
  String get guildNavbarMaxUses => 'Max. Anzahl der Nutzungen';

  @override
  String get guildNavbarGrantTemporaryMembership =>
      'Temporäre Mitgliedschaft gewähren';

  @override
  String get guildNavbarTemporaryMembershipDescription =>
      'Mitglieder werden entfernt, wenn sie offline gehen, es sei denn, eine Rolle ist zugewiesen';

  @override
  String get guildNavbarCreateNewLink => 'Neuen Link erstellen';

  @override
  String get guildNavbarSent => 'Gesendet';

  @override
  String get guildNavbarInvite => 'Einladen';

  @override
  String get guildNavbarLeaveCommunityTitle => 'Community verlassen';

  @override
  String get guildNavbarLeaveCommunityDescription =>
      'Möchtest du diese Community wirklich verlassen? Du kannst dann keine Nachrichten mehr sehen.';

  @override
  String get guildNavbarLeaveCommunityConfirm => 'Community verlassen';

  @override
  String get guildNavbarDeleteMyMessagesTitle =>
      'Eigene Nachrichten in dieser Community löschen?';

  @override
  String get guildNavbarDeleteMyMessagesDescription =>
      'Alle deine Nachrichten hier, in jedem Kanal, dauerhaft löschen. Kann nicht rückgängig gemacht werden.';

  @override
  String get guildNavbarDeleteMyMessagesConfirm => 'Meine Nachrichten löschen';

  @override
  String get guildNavbarDeletedYourMessages => 'Deine Nachrichten gelöscht';

  @override
  String get guildNavbarCouldNotDeleteYourMessages =>
      'Nachrichten konnten nicht gelöscht werden';

  @override
  String get guildNavbarRemoveOverride => 'Überschreibung entfernen';

  @override
  String guildNavbarMutedUntil(String formattedDate) {
    return 'Stummgeschaltet bis $formattedDate';
  }

  @override
  String get channelMutedHint => 'Stummgeschaltet';

  @override
  String guildNavbarStaffOnlyAccessible(String productName) {
    return 'Nur für $productName-Mitarbeiter zugänglich';
  }

  @override
  String get guildNavbarInvitesPaused =>
      'Einladungen sind in dieser Community derzeit pausiert';

  @override
  String get guildNavbarInvitesPausedRaid =>
      'Einladungen sind nach einem vermuteten Raid pausiert';

  @override
  String get guildNavbarDurationNever => 'nie';

  @override
  String get guildNavbarDuration30Minutes => '30 Minuten';

  @override
  String get guildNavbarDuration1Hour => '1 Stunde';

  @override
  String get guildNavbarDuration6Hours => '6 Stunden';

  @override
  String get guildNavbarDuration12Hours => '12 Stunden';

  @override
  String get guildNavbarDuration1Day => '1 Tag';

  @override
  String get guildNavbarDuration7Days => '7 Tage';

  @override
  String guildNavbarDurationSeconds(int count) {
    return '$count Sekunden';
  }

  @override
  String get guildNavbarNever => 'Nie';

  @override
  String get guildNavbarNoLimit => 'Kein Limit';

  @override
  String get guildNavbarOneUse => '1 Nutzung';

  @override
  String guildNavbarUses(int count) {
    return '$count Nutzungen';
  }

  @override
  String get guildMenuMarkAsRead => 'Als gelesen markieren';

  @override
  String get guildMenuInviteMembers => 'Mitglieder einladen';

  @override
  String get guildMenuCommunitySettings => 'Community-Einstellungen';

  @override
  String get guildMenuEditCommunityProfile => 'Community-Profil bearbeiten';

  @override
  String get guildMenuUnmuteCommunity => 'Community-Stummschaltung aufheben';

  @override
  String get guildMenuMuteCommunity => 'Community stummschalten';

  @override
  String get guildMenuHideMutedChannels => 'Stummgeschaltete Kanäle ausblenden';

  @override
  String get guildMenuDebugCommunity => 'Community debuggen';

  @override
  String get guildMenuCopyCommunityId => 'Community-ID kopieren';

  @override
  String get guildMenuReportCommunity => 'Community melden';

  @override
  String guildMenuMutedUntil(String formattedTime) {
    return 'Bis $formattedTime';
  }

  @override
  String get guildMenuSettingsGeneral => 'Allgemein';

  @override
  String get guildMenuSettingsRoles => 'Rollen & Berechtigungen';

  @override
  String get guildMenuSettingsEmoji => 'Emojis';

  @override
  String get guildMenuSettingsStickers => 'Sticker';

  @override
  String get guildMenuSettingsSafetyModeration => 'Sicherheit & Moderation';

  @override
  String get guildMenuSettingsActivityLog => 'Aktivitätsprotokoll';

  @override
  String get guildMenuSettingsWebhooks => 'Webhooks';

  @override
  String get guildMenuSettingsDiscovery => 'Entdecken';

  @override
  String get guildMenuSettingsMembers => 'Mitglieder';

  @override
  String get guildMenuSettingsInviteLinks => 'Einladungen';

  @override
  String get guildMenuSettingsBans => 'Gebannte Nutzer';

  @override
  String get guildMenuSettingsChannels => 'Kanäle';

  @override
  String get guildSettingsNoPermission =>
      'Du hast keine Berechtigung, diesen Einstellungsbereich anzuzeigen.';

  @override
  String get guildSettingsOverviewIconTitle => 'Symbol';

  @override
  String get guildSettingsOverviewBannerTitle => 'Banner';

  @override
  String get guildSettingsOverviewNameTitle => 'Name';

  @override
  String get guildSettingsOverviewNameHint => 'Meine tolle Community';

  @override
  String get guildSettingsCreateRole => 'Rolle erstellen';

  @override
  String get guildSettingsRolesListTitle => 'Rollen';

  @override
  String get guildSettingsRolesNewRole => 'Neue Rolle';

  @override
  String get guildSettingsRolesDeleteRole => 'Rolle löschen';

  @override
  String get guildSettingsRolesBackToRoles => 'Zurück zu Rollen';

  @override
  String get guildSettingsBackToSettings => 'Zurück zu den Einstellungen';

  @override
  String guildSettingsRolesEditTitle(String name) {
    return '\"$name\" bearbeiten';
  }

  @override
  String get guildSettingsRolesEditSubtitle =>
      'Rollen-Einstellungen und Berechtigungen konfigurieren';

  @override
  String get guildSettingsRolesDisplaySection => 'Anzeige';

  @override
  String get guildSettingsRolesRoleName => 'Rollenname';

  @override
  String get guildSettingsRolesRoleColor => 'Rollenfarbe';

  @override
  String get guildSettingsRolesRoleColorHelper =>
      'Gib eine Farbe ein (Hex, rgb(), hsl() oder Name) oder verwende die Farbauswahl.';

  @override
  String get guildSettingsRolesShowSeparately => 'Diese Rolle separat anzeigen';

  @override
  String get guildSettingsRolesShowSeparatelyHelper =>
      'Listet Mitglieder mit dieser Rolle in einem eigenen Abschnitt in der Mitgliederliste auf.';

  @override
  String get guildSettingsRolesAllowMentions =>
      'Erwähnungen für diese Rolle zulassen';

  @override
  String guildSettingsRolesAllowMentionsHelper(String permission) {
    return 'Mitglieder mit der Berechtigung \"$permission\" können Rollen immer erwähnen, unabhängig von dieser Einstellung.';
  }

  @override
  String get guildSettingsRolesRoleIcon => 'Rollensymbol';

  @override
  String get guildSettingsRolesRoleIconHelper =>
      'Lade ein Bild hoch oder wähle ein Emoji. Neben dem Namen eines Mitglieds erscheint das Symbol seiner höchsten Rolle, die ein Symbol hat.';

  @override
  String guildSettingsRolesRoleIconUploadHint(
    String formats,
    String minimumSize,
    String maxSize,
  ) {
    return '$formats. Mindestens $minimumSize, höchstens $maxSize.';
  }

  @override
  String get guildSettingsRolesRoleIconUploadAccessibility =>
      'Rollensymbol hochladen';

  @override
  String guildSettingsRolesRoleIconCurrentEmojiAccessibility(String emojiName) {
    return 'Aktuelles Rollensymbol, $emojiName';
  }

  @override
  String get guildSettingsRolesRoleIconCurrentImageAccessibility =>
      'Aktuelles Rollensymbol, hochgeladenes Bild';

  @override
  String get guildSettingsRolesRoleIconChooseEmoji => 'Emoji auswählen';

  @override
  String get guildSettingsRolesRoleIconUploadImage => 'Bild hochladen';

  @override
  String get guildSettingsRolesRoleIconRemove => 'Symbol entfernen';

  @override
  String get guildSettingsRolesRoleIconAnimatedError =>
      'Animierte Symbole werden nicht unterstützt. Verwende ein statisches Bild.';

  @override
  String guildSettingsRolesRoleIconUnsupportedTypeError(String formats) {
    return 'Dieser Dateityp wird nicht unterstützt. Unterstützte Typen sind $formats.';
  }

  @override
  String get guildSettingsRolesRoleIconLoadError =>
      'Dieses Bild konnte nicht geladen werden. Versuch es mit einem anderen.';

  @override
  String get guildSettingsRolesRoleIconUsagePreviewMessage =>
      'So werden Nachrichten angezeigt';

  @override
  String roleIconAccessibilityLabel(String roleName) {
    return 'Rollensymbol, $roleName';
  }

  @override
  String get roleIconCropTitle => 'Rollensymbol zuschneiden';

  @override
  String get roleIconCropSave => 'Symbol speichern';

  @override
  String get roleIconCropSkip => 'Zuschneiden überspringen';

  @override
  String get roleIconCropFailed =>
      'Zuschneiden des Symbols fehlgeschlagen. Bitte versuche es erneut.';

  @override
  String roleIconCropDescription(int minimumWidth, int minimumHeight) {
    return 'Ziehe, um das Rollensymbol neu zu positionieren, und verwende das Mausrad oder die Pinch-Geste zum Zoomen. Die empfohlene Mindestgröße beträgt $minimumWidth×$minimumHeight Pixel.';
  }

  @override
  String get guildSettingsRolesClearPermissionsHelp =>
      'Mit dieser Schaltfläche kannst du schnell alle Berechtigungen löschen.';

  @override
  String get guildSettingsRolesClearPermissions => 'Berechtigungen löschen';

  @override
  String get guildSettingsRolesPermissionsSection => 'Berechtigungen';

  @override
  String get guildSettingsRolesSearchPermissions => 'Berechtigungen suchen';

  @override
  String get guildSettingsRolesDenseLayout => 'Kompakte Ansicht';

  @override
  String get guildSettingsRolesComfyLayout => 'Komfortables Layout';

  @override
  String get guildSettingsRolesSingleColumn => 'Einspaltig';

  @override
  String get guildSettingsRolesTwoColumns => 'Zwei Spalten';

  @override
  String get guildSettingsRolesNoPermissionsFound =>
      'Keine Berechtigungen gefunden';

  @override
  String get guildSettingsRolesHoistOrder => 'Anzeigereihenfolge';

  @override
  String get guildSettingsRolesResetHoistOrder => 'Auf Standard zurücksetzen';

  @override
  String get guildSettingsRolesHoistOrderHelp =>
      'Ziehe Rollen, um die Reihenfolge in der Mitgliederliste anzupassen.';

  @override
  String get guildSettingsRolesNoHoistedRoles =>
      'Keine hervorgehobenen Rollen. Aktiviere \"Rolle separat anzeigen\" für eine Rolle, um sie hier zu sehen.';

  @override
  String guildSettingsRolesNeedManageRolesPermission(String permission) {
    return 'Du benötigst die Berechtigung \"$permission\", um diese Berechtigungen zu bearbeiten.';
  }

  @override
  String get guildSettingsRolesCannotEditHigherRole =>
      'Du kannst keine Rolle bearbeiten, die auf oder über deiner höchsten Rolle ist';

  @override
  String get guildSettingsRolesCannotGrantPermission =>
      'Du kannst keine Berechtigung erteilen, die du selbst nicht hast';

  @override
  String get guildSettingsRolesCannotRemoveOwnPermission =>
      'Du kannst diese Berechtigung nicht entfernen, da du sie dir selbst entziehen würdest';

  @override
  String get guildSettingsRolesUpdatedSuccess =>
      'Rollen erfolgreich aktualisiert';

  @override
  String get guildSettingsRolesCreatedSuccess => 'Rolle erfolgreich erstellt';

  @override
  String get guildSettingsRolesDeletedSuccess => 'Rolle erfolgreich gelöscht';

  @override
  String get guildSettingsRolesHoistResetSuccess =>
      'Reihenfolge der Rollenanzeige auf Standard zurückgesetzt';

  @override
  String get guildSettingsRolesNameRequiredTitle =>
      'Rollenname ist erforderlich';

  @override
  String get guildSettingsRolesNameRequiredBody =>
      'Bitte gib der Rolle einen Namen, bevor du speicherst.';

  @override
  String get guildSettingsRolesCreateFailedTitle =>
      'Rolle konnte nicht erstellt werden';

  @override
  String get guildSettingsRolesUpdateFailedTitle =>
      'Rollen konnten nicht aktualisiert werden';

  @override
  String get guildSettingsRolesDeleteFailedTitle =>
      'Rolle konnte nicht gelöscht werden';

  @override
  String guildSettingsRolesDeleteFailedBody(String name) {
    return '„$name“ konnte nicht gelöscht werden. Versuche es erneut.';
  }

  @override
  String get guildSettingsRolesResetHoistFailedTitle =>
      'Reihenfolge konnte nicht zurückgesetzt werden';

  @override
  String get guildSettingsRolesTryAgainInAMoment =>
      'Versuch es später noch einmal.';

  @override
  String guildSettingsRolesDeleteConfirm(String name) {
    return 'Möchtest du die Rolle $name wirklich löschen? Mitglieder mit dieser Rolle werden sie nicht mehr haben.';
  }

  @override
  String get permissionCategoryCommunityWide => 'Gesamte Community';

  @override
  String get permissionCategoryMessagesMedia => 'Nachrichten & Medien';

  @override
  String get permissionCategoryModeration => 'Moderation';

  @override
  String get permissionCategoryChannelAccess => 'Kanalzugriff';

  @override
  String get permissionCategoryChannelManagement => 'Kanalverwaltung';

  @override
  String get permissionCategoryAudioVideo => 'Audio & Video';

  @override
  String get permissionAdministrator => 'Administrator';

  @override
  String get permissionAdministratorDescription =>
      'Gewährt alle Berechtigungen und umgeht Kanalbeschränkungen. Hochsensibel.';

  @override
  String get permissionViewActivityLog => 'Aktivitätsprotokoll ansehen';

  @override
  String get permissionViewActivityLogDescription =>
      'Das Aktivitätsprotokoll der Community mit Änderungen und Moderationsaktionen lesen.';

  @override
  String get permissionManageCommunity => 'Community verwalten';

  @override
  String get permissionManageCommunityDescription =>
      'Globale Einstellungen wie Name, Beschreibung und Symbol bearbeiten.';

  @override
  String get permissionManageRoles => 'Rollen verwalten';

  @override
  String get permissionManageRolesDescription =>
      'Rollen erstellen, bearbeiten oder löschen, die unter deiner höchsten Rolle liegen. Ermöglicht auch das Bearbeiten von Kanalberechtigungsüberschreibungen.';

  @override
  String get permissionManageChannels => 'Kanäle verwalten';

  @override
  String get permissionManageChannel => 'Kanal verwalten';

  @override
  String get permissionManageChannelDescription =>
      'Diesen Kanal umbenennen und seine Einstellungen bearbeiten.';

  @override
  String get permissionManagePermissions => 'Berechtigungen verwalten';

  @override
  String get permissionManagePermissionsDescription =>
      'Berechtigungsüberschreibungen für Rollen und Mitglieder in diesem Kanal bearbeiten.';

  @override
  String get permissionManageWebhooksChannelDescription =>
      'Webhooks für diesen Kanal erstellen, bearbeiten oder löschen.';

  @override
  String get permissionViewChannelMembersChannelDescription =>
      'Mitgliederliste dieses Kanals ansehen.';

  @override
  String get permissionCreateInviteLinksChannelDescription =>
      'Einladungslinks für diesen Kanal verwalten.';

  @override
  String get permissionOverwriteDeny => 'Ablehnen';

  @override
  String get permissionOverwriteInherit => 'Neutral (übernehmen)';

  @override
  String get permissionOverwriteAllow => 'Zulassen';

  @override
  String get permissionOverwriteSetAllHelp =>
      'Mit diesen Schaltflächen kannst du schnell alle Berechtigungen festlegen.';

  @override
  String get permissionManageChannelsDescription =>
      'Kanäle und Kategorien erstellen, bearbeiten oder löschen.';

  @override
  String get permissionKickMembers => 'Mitglieder entfernen';

  @override
  String get permissionBanMembers => 'Mitglieder bannen';

  @override
  String get permissionCreateInviteLinks => 'Einladungslinks erstellen';

  @override
  String get permissionChangeOwnNickname => 'Eigenen Spitznamen ändern';

  @override
  String get permissionChangeOwnNicknameDescription =>
      'Deinen Spitznamen aktualisieren.';

  @override
  String get permissionManageNicknames => 'Spitznamen verwalten';

  @override
  String get permissionManageNicknamesDescription =>
      'Spitznamen anderer Mitglieder ändern.';

  @override
  String get permissionCreateEmojiStickers => 'Emojis und Sticker erstellen';

  @override
  String get permissionCreateEmojiStickersDescription =>
      'Neue Emojis und Sticker hochladen und eigene Kreationen verwalten.';

  @override
  String get permissionManageEmojiStickers => 'Emoji und Sticker verwalten';

  @override
  String get permissionManageEmojiStickersDescription =>
      'Emojis und Sticker bearbeiten oder löschen, die von anderen Mitgliedern erstellt wurden.';

  @override
  String get permissionManageWebhooks => 'Webhooks verwalten';

  @override
  String get permissionManageWebhooksDescription =>
      'Webhooks erstellen, bearbeiten oder löschen.';

  @override
  String get permissionSendMessages => 'Nachrichten senden';

  @override
  String get permissionSendTtsMessages => 'TTS-Nachrichten senden';

  @override
  String get permissionSendTtsMessagesDescription =>
      'Text-to-Speech-Nachrichten senden.';

  @override
  String get permissionManageMessages => 'Nachrichten verwalten';

  @override
  String get permissionManageMessagesDescription =>
      'Nachrichten anderer Mitglieder löschen. Das Anpinnen wird separat gesteuert.';

  @override
  String get permissionPinMessages => 'Nachrichten anpinnen';

  @override
  String get permissionEmbedLinks => 'Links einbetten';

  @override
  String get permissionAttachFiles => 'Dateien anhängen';

  @override
  String get permissionMentionEveryone =>
      '@everyone/@here und @Rolle verwenden';

  @override
  String get permissionMentionEveryoneDescription =>
      'Alle oder eine beliebige Rolle erwähnen (auch wenn die Rolle nicht als erwähnbar festgelegt ist).';

  @override
  String get permissionUseExternalEmoji => 'Externe Emojis verwenden';

  @override
  String get permissionUseExternalEmojiDescription =>
      'Emojis aus anderen Communitys verwenden.';

  @override
  String get permissionUseExternalStickers => 'Externe Sticker verwenden';

  @override
  String get permissionAddReactions => 'Reaktionen hinzufügen';

  @override
  String get permissionAddReactionsDescription =>
      'Neue Reaktionen zu Nachrichten hinzufügen.';

  @override
  String get permissionBypassSlowmode => 'Slowmode umgehen';

  @override
  String get permissionBypassSlowmodeDescription =>
      'Nachrichten-Ratenbegrenzungen pro Kanal ignorieren.';

  @override
  String get permissionTimeOutMembers => 'Timeouts für Mitglieder verhängen';

  @override
  String get permissionTimeOutMembersDescription =>
      'Mitglieder für einen bestimmten Zeitraum am Senden von Nachrichten, Reagieren und Beitreten zu Sprachkanälen hindern.';

  @override
  String get permissionViewChannel => 'Kanal ansehen';

  @override
  String get permissionViewChannelMembers => 'Kanalmitglieder anzeigen';

  @override
  String get permissionViewChannelMembersDescription =>
      'Die Mitgliederliste für Kanäle in dieser Community ansehen.';

  @override
  String get permissionConnect => 'Verbinden';

  @override
  String get permissionSpeak => 'Sprechen';

  @override
  String get permissionStreamVideo => 'Video streamen';

  @override
  String get permissionUseVoiceActivity => 'Sprachaktivierung nutzen';

  @override
  String get permissionUseVoiceActivityDescription =>
      'Ohne diese Berechtigung ist Push-to-Talk erforderlich.';

  @override
  String get permissionPrioritySpeaker => 'Prioritätssprecher';

  @override
  String get permissionMuteMembers => 'Mitglieder stummschalten';

  @override
  String get permissionDeafenMembers => 'Ton für Mitglieder ausschalten';

  @override
  String get permissionMoveMembers => 'Mitglieder verschieben';

  @override
  String get permissionMoveMembersDescription =>
      'Ziehe Mitglieder zwischen Kanälen, auf die sie zugreifen können.';

  @override
  String get permissionSetVoiceRegion => 'Sprachregion festlegen';

  @override
  String get permissionManageThreads => 'Threads verwalten';

  @override
  String get permissionManageThreadsDescription =>
      'Threads umbenennen, archivieren, sperren und löschen, ihren Slowmode festlegen und private Threads ansehen.';

  @override
  String get permissionCreatePublicThreads => 'Öffentliche Threads erstellen';

  @override
  String get permissionCreatePublicThreadsDescription =>
      'Threads starten, die alle sehen können, die den Kanal ansehen können.';

  @override
  String get permissionCreatePrivateThreads => 'Private Threads erstellen';

  @override
  String get permissionCreatePrivateThreadsDescription =>
      'Threads starten, denen man nur auf Einladung beitreten kann.';

  @override
  String get permissionSendMessagesInThreads => 'Nachrichten in Threads senden';

  @override
  String get permissionSendMessagesInThreadsDescription =>
      'Nachrichten in Threads und Forenbeiträgen senden.';

  @override
  String get permissionCreatePosts => 'Beiträge erstellen';

  @override
  String get permissionCreatePostsDescription =>
      'Erlaubt Mitgliedern, Beiträge in diesem Kanal zu erstellen.';

  @override
  String get permissionSendMessagesInPosts => 'Nachrichten in Beiträgen senden';

  @override
  String get permissionSendMessagesInPostsDescription =>
      'Erlaubt Mitgliedern, Nachrichten in Beiträgen zu senden.';

  @override
  String get permissionManagePosts => 'Beiträge verwalten';

  @override
  String get permissionManagePostsDescription =>
      'Erlaubt Mitgliedern, Beiträge umzubenennen, zu schließen, zu sperren, anzuheften und zu löschen sowie ihre Tags zu bearbeiten.';

  @override
  String get threadErrorArchived => 'Dieser Thread ist archiviert.';

  @override
  String get threadErrorLocked =>
      'Dieser Thread ist gesperrt. Nur Moderatoren können darin posten oder ihn wieder öffnen.';

  @override
  String get threadErrorAlreadyCreated =>
      'Für diese Nachricht gibt es bereits einen Thread.';

  @override
  String get threadErrorMaxActiveThreads =>
      'Diese Community hat ihr Limit an aktiven Threads erreicht.';

  @override
  String get threadErrorMaxMembers =>
      'Dieser Thread hat sein Mitgliederlimit erreicht.';

  @override
  String get threadErrorMaxPinnedPosts =>
      'In diesem Forum kann nur ein Beitrag angeheftet werden.';

  @override
  String get threadErrorMaxForumTags =>
      'Ein Forum kann höchstens 20 Tags haben.';

  @override
  String get threadErrorTagNamesUnique => 'Tag-Namen müssen eindeutig sein.';

  @override
  String get threadErrorNoTagsForEveryone =>
      'Füge einen Tag hinzu, den alle verwenden können, bevor du Tags verpflichtend machst.';

  @override
  String get threadErrorTagRequired =>
      'Wähle mindestens einen Tag für diesen Beitrag.';

  @override
  String get threadErrorUnknownTag =>
      'Einer der ausgewählten Tags existiert nicht mehr.';

  @override
  String get threadErrorInvalidNotificationSettings =>
      'Diese Benachrichtigungseinstellungen sind für einen Thread nicht gültig.';

  @override
  String get threadErrorSearchIndexNotReady =>
      'Die Beiträge werden noch indexiert. Versuche es gleich noch einmal.';

  @override
  String get threadErrorInvalidChannelType =>
      'Diese Aktion ist in diesem Kanal nicht verfügbar.';

  @override
  String get threadCreate => 'Thread erstellen';

  @override
  String get threadName => 'Thread-Name';

  @override
  String get threadNameRequired => 'Gib dem Thread einen Namen.';

  @override
  String get threadNewThreadPlaceholder => 'Neuer Thread';

  @override
  String get threadPrivate => 'Privater Thread';

  @override
  String get threadPrivateDescription =>
      'Nur Personen, die du einlädst, und Moderatoren können diesen Thread sehen.';

  @override
  String get threadStarterMessage => 'Nachricht';

  @override
  String get threadStarterMessagePlaceholder =>
      'Nachricht eingeben, um das Gespräch zu beginnen!';

  @override
  String threadCreateCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Du kannst in $seconds Sekunden einen weiteren Thread starten.',
      one: 'Du kannst in 1 Sekunde einen weiteren Thread starten.',
    );
    return '$_temp0';
  }

  @override
  String threadCreateFailed(String detail) {
    return 'Thread konnte nicht gestartet werden: $detail';
  }

  @override
  String get threadBrowserTitle => 'Threads';

  @override
  String get threadBrowserActive => 'Aktiv';

  @override
  String get threadBrowserArchived => 'Geschlossen';

  @override
  String get threadBrowserJoined => 'Beigetreten';

  @override
  String get threadBrowserOtherActive => 'Andere aktive Threads';

  @override
  String get threadBrowserPublic => 'Öffentliche Threads';

  @override
  String get threadBrowserPrivate => 'Private Threads';

  @override
  String get threadBrowserEmpty =>
      'Es gibt keine Threads. Mit einem Thread, einem temporären Textkanal, bleibt ein Gespräch beim Thema.';

  @override
  String get threadBrowserArchivedEmpty =>
      'Es gibt keine geschlossenen Threads.';

  @override
  String get threadBrowserLoadMore => 'Mehr laden';

  @override
  String get threadBrowserSearch => 'Threads durchsuchen';

  @override
  String get threadBrowserSearchEmpty => 'Keine Threads gefunden';

  @override
  String get threadBrowserSearchEmptyHint =>
      'Versuche einen anderen Namen oder schau im anderen Tab nach.';

  @override
  String get threadBrowserSearchFailed =>
      'Threads konnten nicht durchsucht werden. Versuche es später erneut.';

  @override
  String get threadBrowserSearchIndexing =>
      'Die Suche wird für diese Community vorbereitet. Versuche es gleich noch einmal ...';

  @override
  String threadMessageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Nachrichten',
      one: '1 Nachricht',
    );
    return '$_temp0';
  }

  @override
  String get threadFailedToMentionSomeRoles =>
      'Einige erwähnte Rollen wurden diesem Thread nicht hinzugefügt.';

  @override
  String get threadMembers => 'Thread-Mitglieder';

  @override
  String threadMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Mitglieder',
      one: '1 Mitglied',
    );
    return '$_temp0';
  }

  @override
  String get threadMembersEmpty =>
      'Diesem Thread ist noch niemand beigetreten.';

  @override
  String threadRemoveMember(String name) {
    return '$name aus dem Thread entfernen';
  }

  @override
  String get threadJoin => 'Thread beitreten';

  @override
  String get threadLeave => 'Thread verlassen';

  @override
  String get threadJoinNotice =>
      'Tritt diesem Thread bei, um ihn in deiner Kanalliste zu verfolgen und Benachrichtigungen zu erhalten.';

  @override
  String get threadArchivedNotice =>
      'Dieser Thread ist geschlossen. Wenn du eine Nachricht sendest, wird er wieder geöffnet.';

  @override
  String get threadLockedNotice =>
      'Dieser Thread ist gesperrt. Nur Moderatoren können Nachrichten senden.';

  @override
  String get threadArchive => 'Thread schließen';

  @override
  String get threadUnarchive => 'Thread wieder öffnen';

  @override
  String get threadLock => 'Thread sperren';

  @override
  String get threadUnlock => 'Thread entsperren';

  @override
  String get threadDelete => 'Thread löschen';

  @override
  String threadDeleteConfirm(String threadName) {
    return 'Möchtest du $threadName wirklich löschen? Das kann nicht rückgängig gemacht werden.';
  }

  @override
  String get threadDeleted => 'Thread gelöscht';

  @override
  String get threadMarkAsRead => 'Als gelesen markieren';

  @override
  String get threadMute => 'Thread stummschalten';

  @override
  String get threadUnmute => 'Stummschaltung des Threads aufheben';

  @override
  String get threadMuted => 'Thread stummgeschaltet';

  @override
  String get threadUnmuted => 'Thread-Stummschaltung aufgehoben';

  @override
  String get threadNotificationSettings => 'Benachrichtigungseinstellungen';

  @override
  String get threadNotificationParentDefault => 'Kanalstandard verwenden';

  @override
  String get threadCopyLink => 'Link kopieren';

  @override
  String get threadCopyId => 'Thread-ID kopieren';

  @override
  String get threadMoreOptions => 'Weitere Optionen';

  @override
  String get threadSettings => 'Thread-Einstellungen';

  @override
  String get threadSettingsSaved => 'Thread-Einstellungen gespeichert';

  @override
  String get threadAutoArchive => 'Nach Inaktivität ausblenden';

  @override
  String get threadAutoArchiveDescription =>
      'Nach dieser Zeit ohne Aktivität wird der Thread nicht mehr in der Kanalliste angezeigt.';

  @override
  String get threadDefaultAutoArchive =>
      'Standardmäßig nach Inaktivität ausblenden';

  @override
  String get threadDefaultAutoArchiveDescription =>
      'Nach dieser Zeit ohne Aktivität werden neue Threads nicht mehr in der Kanalliste angezeigt.';

  @override
  String get threadDefaultSlowmode => 'Standard-Slowmode für Threads';

  @override
  String get threadAutoArchiveOneHour => '1 Stunde';

  @override
  String get threadAutoArchiveOneDay => '24 Stunden';

  @override
  String get threadAutoArchiveThreeDays => '3 Tage';

  @override
  String get threadAutoArchiveOneWeek => '1 Woche';

  @override
  String get threadInvitable => 'Jeder kann einladen';

  @override
  String get threadInvitableDescription =>
      'Mitglieder dieses privaten Threads können weitere Personen hinzufügen.';

  @override
  String threadStartedBy(String name) {
    return 'Gestartet von $name';
  }

  @override
  String get threadStarterDeleted => 'Originalnachricht wurde gelöscht.';

  @override
  String systemThreadCreated(
    String username,
    String threadLink,
    String allThreadsLink,
  ) {
    return '$username hat einen Thread gestartet: $threadLink. Siehe $allThreadsLink.';
  }

  @override
  String get systemThreadCreatedAllThreadsLink => 'alle Threads';

  @override
  String get systemThreadCreatedThreadFallback => 'einen Thread';

  @override
  String systemPreviewThreadCreated(String username) {
    return '$username hat einen Thread gestartet.';
  }

  @override
  String get guildSettingsEmojiEmpty =>
      'Noch keine benutzerdefinierten Emojis.';

  @override
  String get guildSettingsStickersEmpty =>
      'Noch keine benutzerdefinierten Sticker.';

  @override
  String get guildSettingsModerationVerificationTitle =>
      'Mitgliederverifizierung';

  @override
  String get guildSettingsModerationVerificationDescription =>
      'Lege fest, welche Voraussetzungen Mitglieder erfüllen müssen, bevor sie Nachrichten posten oder Community-Mitgliedern DMs senden können.';

  @override
  String get guildSettingsModerationVerificationRolesBypass =>
      'Mitglieder mit Rollen können diese Prüfungen umgehen. Für öffentliche Bereiche empfehlen wir, die Verifizierung zu aktivieren.';

  @override
  String get guildSettingsModerationVerificationDiscoveryNote =>
      'Unter „Entdecken“ aufgeführte Communitys brauchen mindestens eine verifizierte E-Mail-Adresse. Solange deine Community unter „Entdecken“ aufgeführt ist, kannst du „Keine“ nicht auswählen.';

  @override
  String get guildSettingsModerationMatureTitle =>
      'Nicht jugendfreie Inhalte und Inhaltswarnungen';

  @override
  String get guildSettingsModerationMatureSectionDescription =>
      'Konfiguriere die Kennzeichnung altersbeschränkter Inhalte und optionale Inhaltswarnungen für Mitglieder.';

  @override
  String get guildSettingsModerationMatureToggle => 'Nicht jugendfreie Inhalte';

  @override
  String get guildSettingsModerationMatureToggleDescription =>
      'Markiere diese Community als altersbeschränkte Inhalte enthaltend.';

  @override
  String get guildSettingsVerificationNone => 'Keine';

  @override
  String get guildSettingsVerificationNoneDescription =>
      'Keine Verifizierung erforderlich.';

  @override
  String get guildSettingsVerificationLow => 'Niedrig';

  @override
  String get guildSettingsVerificationLowDescription =>
      'Erfordert eine verifizierte E-Mail-Adresse.';

  @override
  String get guildSettingsVerificationMedium => 'Mittel';

  @override
  String get guildSettingsVerificationMediumDescription =>
      'Erfordert eine verifizierte E-Mail-Adresse und einen Account, der mindestens 5 Minuten alt ist.';

  @override
  String get guildSettingsVerificationHigh => 'Hoch';

  @override
  String get guildSettingsVerificationHighDescription =>
      'Erfordert alles, was in „Mittel“ enthalten ist, plus eine Mitgliedschaft in der Community von mindestens 10 Minuten.';

  @override
  String get guildSettingsAuditLogDescription =>
      'Moderatoraktionen in der Community verfolgen.';

  @override
  String get guildSettingsAuditLogEmpty => 'Noch keine Protokolle';

  @override
  String get guildSettingsAuditLogEmptyDescription =>
      'Moderationsaktionen und Community-Änderungen werden hier angezeigt.';

  @override
  String get guildSettingsAuditLogFilterAllUsers => 'Alle Nutzer';

  @override
  String get guildSettingsAuditLogFilterAllActions => 'Alle Aktionen';

  @override
  String get guildSettingsAuditLogNoReason => 'Es wurde kein Grund angegeben.';

  @override
  String get guildSettingsAuditLogUnknownUser => 'Unbekannter Nutzer';

  @override
  String get guildSettingsAuditLogReason => 'Grund';

  @override
  String get guildSettingsAuditLogSomeone => 'jemand';

  @override
  String get guildSettingsAuditLogSomething => 'etwas';

  @override
  String get guildSettingsAuditLogUnknownEntity => 'unbekannte Entität';

  @override
  String get guildSettingsAuditLogNothing => 'nichts';

  @override
  String get guildSettingsAuditLogUnknownTarget => 'Unbekanntes Ziel';

  @override
  String get auditLogActionGuildUpdate => 'Community aktualisiert';

  @override
  String get auditLogActionChannelCreate => 'Kanal erstellt';

  @override
  String get auditLogActionChannelUpdate => 'Kanal aktualisiert';

  @override
  String get auditLogActionChannelDelete => 'Kanal gelöscht';

  @override
  String get auditLogActionThreadCreate => 'Thread erstellt';

  @override
  String get auditLogActionThreadUpdate => 'Thread aktualisiert';

  @override
  String get auditLogActionThreadDelete => 'Thread gelöscht';

  @override
  String get auditLogActionChannelOverwriteCreate =>
      'Kanal-Berechtigung hinzugefügt';

  @override
  String get auditLogActionChannelOverwriteUpdate =>
      'Kanal-Berechtigung aktualisiert';

  @override
  String get auditLogActionChannelOverwriteDelete =>
      'Kanal-Berechtigung entfernt';

  @override
  String get auditLogActionMemberKick => 'Mitglied entfernt';

  @override
  String get auditLogActionMemberPrune => 'Mitglieder bereinigt';

  @override
  String get auditLogActionMemberBanAdd => 'Mitglied gebannt';

  @override
  String get auditLogActionMemberBanRemove => 'Mitglied entbannt';

  @override
  String get auditLogActionMemberUpdate => 'Mitglied aktualisiert';

  @override
  String get auditLogActionMemberRoleUpdate => 'Mitgliederrollen aktualisiert';

  @override
  String get auditLogActionMemberMove => 'Mitglied verschoben';

  @override
  String get auditLogActionMemberDisconnect =>
      'Sprachverbindung des Mitglieds getrennt';

  @override
  String get auditLogActionBotAdd => 'Bot hinzugefügt';

  @override
  String get auditLogActionRoleCreate => 'Rolle erstellt';

  @override
  String get auditLogActionRoleUpdate => 'Rolle aktualisiert';

  @override
  String get auditLogActionRoleDelete => 'Rolle gelöscht';

  @override
  String get auditLogActionInviteCreate => 'Einladung erstellt';

  @override
  String get auditLogActionInviteUpdate => 'Einladung aktualisiert';

  @override
  String get auditLogActionInviteDelete => 'Einladung gelöscht';

  @override
  String get auditLogActionWebhookCreate => 'Webhook erstellt';

  @override
  String get auditLogActionWebhookUpdate => 'Webhook aktualisiert';

  @override
  String get auditLogActionWebhookDelete => 'Webhook gelöscht';

  @override
  String get auditLogActionEmojiCreate => 'Emoji erstellt';

  @override
  String get auditLogActionEmojiUpdate => 'Emoji aktualisiert';

  @override
  String get auditLogActionEmojiDelete => 'Emoji gelöscht';

  @override
  String get auditLogActionStickerCreate => 'Sticker erstellt';

  @override
  String get auditLogActionStickerUpdate => 'Sticker aktualisiert';

  @override
  String get auditLogActionStickerDelete => 'Sticker gelöscht';

  @override
  String get auditLogActionMessageDelete => 'Nachricht gelöscht';

  @override
  String get auditLogActionMessageBulkDelete => 'Nachrichten gelöscht';

  @override
  String get auditLogActionMessagePin => 'Nachricht angepinnt';

  @override
  String get auditLogActionMessageUnpin => 'Anheftung der Nachricht aufgehoben';

  @override
  String auditLogSummaryGuildUpdate(String actor) {
    return '$actor hat die Community-Einstellungen aktualisiert.';
  }

  @override
  String auditLogSummaryChannelCreate(String actor, String target) {
    return '$actor hat den Kanal $target erstellt.';
  }

  @override
  String auditLogSummaryChannelUpdate(String actor, String target) {
    return '$actor hat den Kanal $target aktualisiert.';
  }

  @override
  String auditLogSummaryChannelDelete(String actor, String target) {
    return '$actor hat den Kanal $target gelöscht.';
  }

  @override
  String auditLogSummaryThreadCreate(String actor, String target) {
    return '$actor hat den Thread $target gestartet.';
  }

  @override
  String auditLogSummaryThreadUpdate(String actor, String target) {
    return '$actor hat den Thread $target aktualisiert.';
  }

  @override
  String auditLogSummaryThreadDelete(String actor, String target) {
    return '$actor hat den Thread $target gelöscht.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreate(String actor, String target) {
    return '$actor hat Kanalberechtigungen für $target hinzugefügt.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor hat Kanalberechtigungen für $target in $channel hinzugefügt.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdate(String actor, String target) {
    return '$actor hat Kanalberechtigungen für $target aktualisiert.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor hat Kanalberechtigungen für $target in $channel aktualisiert.';
  }

  @override
  String auditLogSummaryChannelOverwriteDelete(String actor, String target) {
    return '$actor hat die Berechtigungen für den Kanal für $target entfernt.';
  }

  @override
  String auditLogSummaryChannelOverwriteDeleteInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor hat die Berechtigungen für den Kanal für $target in $channel entfernt.';
  }

  @override
  String auditLogSummaryMemberKick(String actor, String target) {
    return '$actor hat $target gekickt.';
  }

  @override
  String auditLogSummaryMemberBanAdd(String actor, String target) {
    return '$actor hat $target gebannt.';
  }

  @override
  String auditLogSummaryMemberBanRemove(String actor, String target) {
    return '$actor hat $target entbannt.';
  }

  @override
  String auditLogSummaryMemberUpdate(String actor, String target) {
    return '$actor hat $target aktualisiert.';
  }

  @override
  String auditLogSummaryMemberRoleUpdate(String actor, String target) {
    return '$actor hat die Rollen für $target aktualisiert.';
  }

  @override
  String auditLogSummaryMemberPrune(String actor) {
    return '$actor hat inaktive Mitglieder bereinigt.';
  }

  @override
  String auditLogSummaryMemberPruneDays(String actor, int days) {
    return '$actor hat Mitglieder bereinigt, die $days Tage inaktiv waren.';
  }

  @override
  String auditLogSummaryMemberMove(String actor, String target) {
    return '$actor hat $target in einen anderen Sprachkanal verschoben.';
  }

  @override
  String auditLogSummaryMemberMoveToChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor hat $target nach $channel verschoben.';
  }

  @override
  String auditLogSummaryMemberDisconnect(String actor, String target) {
    return '$actor hat $target vom Sprachkanal getrennt.';
  }

  @override
  String auditLogSummaryBotAdd(String actor, String target) {
    return '$actor hat den Bot $target hinzugefügt.';
  }

  @override
  String auditLogSummaryRoleCreate(String actor, String target) {
    return '$actor hat die Rolle $target erstellt.';
  }

  @override
  String auditLogSummaryRoleUpdate(String actor, String target) {
    return '$actor hat die Rolle $target aktualisiert.';
  }

  @override
  String auditLogSummaryRoleDelete(String actor, String target) {
    return '$actor hat die Rolle $target gelöscht.';
  }

  @override
  String auditLogSummaryInviteCreate(String actor, String target) {
    return '$actor hat die Einladung $target erstellt.';
  }

  @override
  String auditLogSummaryInviteCreateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor hat die Einladung $target für $channel erstellt.';
  }

  @override
  String auditLogSummaryInviteUpdate(String actor, String target) {
    return '$actor hat die Einladung $target aktualisiert.';
  }

  @override
  String auditLogSummaryInviteUpdateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor hat die Einladung $target für $channel aktualisiert.';
  }

  @override
  String auditLogSummaryInviteDelete(String actor, String target) {
    return '$actor hat die Einladung $target gelöscht.';
  }

  @override
  String auditLogSummaryInviteDeleteForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor hat die Einladung $target für $channel gelöscht.';
  }

  @override
  String auditLogSummaryWebhookCreate(String actor, String target) {
    return '$actor hat den Webhook $target erstellt.';
  }

  @override
  String auditLogSummaryWebhookUpdate(String actor, String target) {
    return '$actor hat den Webhook $target aktualisiert.';
  }

  @override
  String auditLogSummaryWebhookDelete(String actor, String target) {
    return '$actor hat den Webhook $target gelöscht.';
  }

  @override
  String auditLogSummaryEmojiCreate(String actor, String target) {
    return '$actor hat das Emoji $target hinzugefügt.';
  }

  @override
  String auditLogSummaryEmojiUpdate(String actor, String target) {
    return '$actor hat das Emoji $target aktualisiert.';
  }

  @override
  String auditLogSummaryEmojiDelete(String actor, String target) {
    return '$actor hat das Emoji $target gelöscht.';
  }

  @override
  String auditLogSummaryStickerCreate(String actor, String target) {
    return '$actor hat den Sticker $target hinzugefügt.';
  }

  @override
  String auditLogSummaryStickerUpdate(String actor, String target) {
    return '$actor hat den Sticker $target aktualisiert.';
  }

  @override
  String auditLogSummaryStickerDelete(String actor, String target) {
    return '$actor hat den Sticker $target gelöscht.';
  }

  @override
  String auditLogSummaryMessageDelete(String actor) {
    return '$actor hat eine Nachricht gelöscht.';
  }

  @override
  String auditLogSummaryMessageDeleteInChannel(String actor, String channel) {
    return '$actor hat eine Nachricht in $channel gelöscht.';
  }

  @override
  String auditLogSummaryMessageBulkDelete(String actor) {
    return '$actor hat mehrere Nachrichten gelöscht.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCount(String actor, int count) {
    return '$actor hat $count Nachrichten gelöscht.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteInChannel(
    String actor,
    String channel,
  ) {
    return '$actor hat mehrere Nachrichten in $channel gelöscht.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCountInChannel(
    String actor,
    int count,
    String channel,
  ) {
    return '$actor hat $count Nachrichten in $channel gelöscht.';
  }

  @override
  String auditLogSummaryMessagePin(String actor) {
    return '$actor hat eine Nachricht angepinnt.';
  }

  @override
  String auditLogSummaryMessagePinInChannel(String actor, String channel) {
    return '$actor hat eine Nachricht in $channel angepinnt.';
  }

  @override
  String auditLogSummaryMessageUnpin(String actor) {
    return '$actor hat eine Nachricht entpinnt.';
  }

  @override
  String auditLogSummaryMessageUnpinInChannel(String actor, String channel) {
    return '$actor hat eine Nachricht in $channel entpinnt.';
  }

  @override
  String auditLogSummaryDefault(String actor, String target) {
    return '$actor hat eine Audit-Aktion für $target durchgeführt.';
  }

  @override
  String auditLogChangeUpdatedFromTo(
    String field,
    String oldValue,
    String newValue,
  ) {
    return '$field von $oldValue auf $newValue aktualisiert.';
  }

  @override
  String auditLogChangeSetTo(String field, String newValue) {
    return '$field auf $newValue gesetzt.';
  }

  @override
  String auditLogChangeCleared(String field, String oldValue) {
    return '$field gelöscht (war $oldValue).';
  }

  @override
  String auditLogChangeUpdated(String field) {
    return '$field aktualisiert.';
  }

  @override
  String auditLogChangeRenamedCommunity(String name) {
    return 'Die Community wurde in $name umbenannt.';
  }

  @override
  String get auditLogChangeUpdatedCommunityIcon =>
      'Das Community-Icon wurde aktualisiert.';

  @override
  String get auditLogChangePausedInvites => 'Einladungen pausiert.';

  @override
  String get auditLogChangeResumedInvites => 'Einladungen fortgesetzt.';

  @override
  String get auditLogChangeTurnedOnDetachedBanner =>
      'Abgesetztes Banner aktiviert.';

  @override
  String get auditLogChangeTurnedOffDetachedBanner =>
      'Abgesetztes Banner deaktiviert.';

  @override
  String get auditLogChangeAllowedFlexibleChannelNames =>
      'Flexible Textkanalnamen zugelassen.';

  @override
  String get auditLogChangeDisallowedFlexibleChannelNames =>
      'Flexible Textkanalnamen nicht mehr zugelassen.';

  @override
  String get auditLogChangeHidOwnerCrown =>
      'Krone des Community-Eigentümers ausgeblendet.';

  @override
  String get auditLogChangeShowedOwnerCrown =>
      'Krone des Community-Eigentümers wieder eingeblendet.';

  @override
  String get auditLogChangeAllowedEmojiCloning =>
      'Anderen das Klonen der Emojis dieser Community erlaubt.';

  @override
  String get auditLogChangeStoppedEmojiCloning =>
      'Anderen das Klonen der Emojis dieser Community nicht mehr erlaubt.';

  @override
  String get auditLogChangeAllowedStickerCloning =>
      'Anderen das Klonen der Sticker dieser Community erlaubt.';

  @override
  String get auditLogChangeStoppedStickerCloning =>
      'Anderen das Klonen der Sticker dieser Community nicht mehr erlaubt.';

  @override
  String auditLogChangeRenamedChannel(String name) {
    return 'Der Kanal wurde in $name umbenannt.';
  }

  @override
  String get auditLogChangeClearedTopic => 'Das Thema wurde gelöscht.';

  @override
  String auditLogChangeUpdatedTopic(String topic) {
    return 'Das Thema wurde zu $topic geändert.';
  }

  @override
  String get auditLogChangeEnabledMatureContent =>
      'Erwachseneninhalte aktiviert.';

  @override
  String get auditLogChangeDisabledMatureContent =>
      'Erwachseneninhalte deaktiviert.';

  @override
  String auditLogChangeSetNickname(String nickname) {
    return 'Anzeigename auf $nickname gesetzt.';
  }

  @override
  String auditLogChangeRemovedNickname(String nickname) {
    return 'Anzeigename $nickname entfernt.';
  }

  @override
  String get auditLogChangeMutedMember => 'Mitglied stummgeschaltet.';

  @override
  String get auditLogChangeUnmutedMember => 'Mitglied entstummgeschaltet.';

  @override
  String get auditLogChangeDeafenedMember => 'Mitglied taubgeschaltet.';

  @override
  String get auditLogChangeUndeafenedMember => 'Mitglied enttaubgeschaltet.';

  @override
  String auditLogChangeAddedRoles(String roles) {
    return '$roles hinzugefügt.';
  }

  @override
  String auditLogChangeRemovedRoles(String roles) {
    return '$roles entfernt.';
  }

  @override
  String auditLogChangeRoleEmojiSet(String emoji) {
    return 'Das Rollensymbol wurde auf $emoji gesetzt';
  }

  @override
  String auditLogChangeRoleEmojiChanged(String oldEmoji, String newEmoji) {
    return 'Das Rollensymbol wurde von $oldEmoji zu $newEmoji geändert';
  }

  @override
  String get auditLogChangeRoleEmojiRemoved =>
      'Das Rollensymbol wurde entfernt';

  @override
  String get auditLogChangeRoleIconSet =>
      'Ein benutzerdefiniertes Rollensymbol festgelegt';

  @override
  String get auditLogChangeRoleIconChanged =>
      'Das benutzerdefinierte Rollensymbol wurde geändert';

  @override
  String get auditLogChangeRoleIconRemoved =>
      'Das benutzerdefinierte Rollensymbol wurde entfernt';

  @override
  String auditLogOptionChannel(String value) {
    return 'Kanal: $value.';
  }

  @override
  String auditLogOptionMessage(String value) {
    return 'Nachricht: $value.';
  }

  @override
  String auditLogOptionInvitedBy(String value) {
    return 'Eingeladen von $value.';
  }

  @override
  String auditLogOptionDeletedMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Nachrichten gelöscht.',
      one: '1 Nachricht gelöscht.',
    );
    return '$_temp0';
  }

  @override
  String auditLogOptionRemovedMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Mitglieder entfernt.',
      one: '1 Mitglied entfernt.',
    );
    return '$_temp0';
  }

  @override
  String get auditLogOptionInviteNeverExpires =>
      'Diese Einladung läuft nie ab.';

  @override
  String get auditLogOptionTemporaryMembership =>
      'Gewährt temporäre Mitgliedschaft.';

  @override
  String get auditLogOptionPermanentMembership =>
      'Gewährt permanente Mitgliedschaft.';

  @override
  String get guildSettingsWebhooksDescription =>
      'Alle für deine Community konfigurierten Webhooks ansehen und verwalten.';

  @override
  String get guildSettingsWebhooksEmpty => 'Keine Webhooks';

  @override
  String guildSettingsWebhooksEmptyDescription(String channelSettingsPath) {
    return 'Diese Community hat noch keine Webhooks. Gehe zu $channelSettingsPath, um einen zu erstellen.';
  }

  @override
  String guildSettingsWebhooksPermissionRequired(String permission) {
    return 'Du benötigst die Berechtigung \"$permission\", um Webhooks für diese Community anzuzeigen und zu bearbeiten.';
  }

  @override
  String get guildSettingsWebhooksLoadFailedTitle =>
      'Webhooks konnten nicht geladen werden';

  @override
  String get guildSettingsWebhooksLoadFailedDescription =>
      'Beim Laden der Webhooks ist ein Fehler aufgetreten. Versuche es noch einmal.';

  @override
  String get guildSettingsWebhooksUpdated => 'Webhooks aktualisiert';

  @override
  String get guildSettingsWebhooksUpdateFailed =>
      'Webhooks konnten nicht aktualisiert werden';

  @override
  String get guildSettingsUnknownChannel => 'Unbekannter Kanal';

  @override
  String get guildSettingsCopiedUrl => 'URL in Zwischenablage kopiert';

  @override
  String get guildSettingsDiscoveryDescription =>
      'Führe deine Community unter „Entdecken“ auf, damit andere sie finden und ihr beitreten können.';

  @override
  String get guildSettingsDiscoveryNotEnoughMembersTitle =>
      'Nicht genügend Mitglieder';

  @override
  String guildSettingsDiscoveryNotEligible(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Mitglieder',
      one: '$count Mitglied',
    );
    return 'Deine Community braucht mindestens $_temp0, bevor sie unter „Entdecken“ aufgeführt werden kann.';
  }

  @override
  String get guildSettingsDiscoveryStatusLabel => 'Status:';

  @override
  String get guildSettingsDiscoveryStatusPending => 'Ausstehend';

  @override
  String get guildSettingsDiscoveryStatusApproved => 'Genehmigt';

  @override
  String get guildSettingsDiscoveryStatusRejected => 'Abgelehnt';

  @override
  String get guildSettingsDiscoveryStatusRemoved => 'Entfernt';

  @override
  String guildSettingsDiscoveryReason(String reason) {
    return 'Grund: $reason';
  }

  @override
  String get guildSettingsDiscoveryApprovedInfo =>
      'Deine Community ist unter „Entdecken“ aufgeführt. Du kannst die Details deines Eintrags unten aktualisieren oder ihn zurückziehen, um ihn zu entfernen.';

  @override
  String get guildSettingsDiscoveryPendingInfo =>
      'Dein Antrag wartet auf Prüfung. Du kannst die Details deines Eintrags weiterhin aktualisieren oder den Antrag zurückziehen.';

  @override
  String get guildSettingsDiscoveryCategory => 'Kategorie';

  @override
  String get guildSettingsDiscoveryCategoryHelp =>
      'Wähle die Kategorie, die deine Community am besten beschreibt. Du kannst dies jederzeit ändern.';

  @override
  String get guildSettingsDiscoveryPrimaryLanguage => 'Primäre Sprache';

  @override
  String get guildSettingsDiscoveryPrimaryLanguageHelp =>
      'Die Sprache, die die meisten Mitglieder deiner Community sprechen. Damit werden die Ergebnisse unter „Entdecken“ gefiltert.';

  @override
  String get guildSettingsDiscoveryDescriptionField => 'Beschreibung';

  @override
  String get guildSettingsDiscoveryDescriptionPlaceholder =>
      'Beschreibe, worum es in deiner Community geht';

  @override
  String get guildSettingsDiscoveryDescriptionRequired =>
      'Eine Beschreibung ist erforderlich.';

  @override
  String guildSettingsDiscoveryDescriptionMinLength(int minLength) {
    return 'Beschreibung muss mindestens $minLength Zeichen lang sein.';
  }

  @override
  String guildSettingsDiscoveryDescriptionMaxLength(int maxLength) {
    return 'Die Beschreibung darf nicht länger als $maxLength Zeichen sein.';
  }

  @override
  String get guildSettingsDiscoveryTags => 'Eigene Tags';

  @override
  String guildSettingsDiscoveryTagsHelp(int maxTags) {
    return 'Bis zu $maxTags Tags helfen anderen, deine Community zu finden. Sie erscheinen, wenn jemand unter „Entdecken“ sucht.';
  }

  @override
  String get guildSettingsDiscoveryTagsHint =>
      'Tag hinzufügen und Enter drücken';

  @override
  String get guildSettingsDiscoveryAddTag => 'Hinzufügen';

  @override
  String guildSettingsDiscoveryRemoveTag(String tag) {
    return 'Tag \"$tag\" entfernen';
  }

  @override
  String get guildSettingsDiscoveryTagErrorTitle =>
      'Tag konnte nicht hinzugefügt werden';

  @override
  String guildSettingsDiscoveryTagRequirements(int maxLength) {
    return 'Tags müssen 2 bis $maxLength alphanumerische Zeichen lang sein.';
  }

  @override
  String guildSettingsDiscoveryTagLimit(int maxTags) {
    return 'Du kannst nur bis zu $maxTags Tags hinzufügen.';
  }

  @override
  String get guildSettingsDiscoveryApply => 'Anwenden';

  @override
  String get guildSettingsDiscoverySave => 'Speichern';

  @override
  String get guildSettingsDiscoveryWithdraw => 'Zurückziehen';

  @override
  String get guildSettingsDiscoveryApplicationSent =>
      'Antrag für „Entdecken“ gesendet';

  @override
  String get guildSettingsDiscoveryListingUpdated =>
      'Eintrag unter „Entdecken“ aktualisiert';

  @override
  String get guildSettingsDiscoveryApplicationWithdrawn =>
      'Antrag für „Entdecken“ zurückgezogen';

  @override
  String get guildSettingsDiscoveryWithdrawErrorTitle =>
      'Bewerbung konnte nicht zurückgezogen werden';

  @override
  String get guildSettingsDiscoveryWithdrawErrorDescription =>
      'Versuch es später noch einmal.';

  @override
  String get guildSettingsMembersSearchHint => 'Nach Nutzername oder ID suchen';

  @override
  String guildSettingsMembersResultsTitle(int count) {
    return '$count Mitglieder';
  }

  @override
  String get guildMembersRecentTitle => 'Neue Mitglieder';

  @override
  String guildMembersShowingCount(int displayedCount, int totalCount) {
    return 'Zeigt $displayedCount von insgesamt $totalCount Mitgliedern an';
  }

  @override
  String get guildMembersSort => 'Sortieren';

  @override
  String get guildSettingsMembersSortNewest => 'Neueste zuerst';

  @override
  String get guildMembersSortOldest => 'Älteste zuerst';

  @override
  String get guildMembersColumnName => 'Name';

  @override
  String get guildMembersColumnMemberSince => 'Mitglied seit';

  @override
  String guildMembersColumnJoinedProduct(String productName) {
    return 'Beigetreten bei $productName';
  }

  @override
  String get guildMembersColumnJoinMethod => 'Beitrittsmethode';

  @override
  String get guildMembersColumnRoles => 'Rollen';

  @override
  String get guildMembersFilterMemberSince => 'Nach Beitrittsdatum filtern';

  @override
  String get guildMembersFilterJoinedProduct =>
      'Nach Erstellungsdatum des Accounts filtern';

  @override
  String get guildMembersFilterJoinMethod => 'Nach Beitrittsmethode filtern';

  @override
  String get guildMembersFilterRoles => 'Nach Rollen filtern';

  @override
  String get guildMembersFilterAll => 'Alle';

  @override
  String get guildMembersFilterPast1Hour => 'Letzte Stunde';

  @override
  String get guildMembersFilterPast24Hours => 'Letzte 24 Stunden';

  @override
  String get guildMembersFilterPast7Days => 'Letzte 7 Tage';

  @override
  String get guildMembersFilterPast2Weeks => 'Letzte 2 Wochen';

  @override
  String get guildMembersFilterPast3Weeks => 'Letzte 3 Wochen';

  @override
  String get guildMembersFilterPast4Weeks => 'Letzte 4 Wochen';

  @override
  String get guildMembersFilterPast3Months => 'Letzte 3 Monate';

  @override
  String get guildMembersFilterCustomRange => 'Benutzerdefinierter Bereich …';

  @override
  String get guildMembersDateRangeTitle => 'Benutzerdefinierter Datumsbereich';

  @override
  String get guildMembersDateAfter => 'Nach Datum';

  @override
  String get guildMembersDateBefore => 'Vor Datum';

  @override
  String get guildMembersClearAll => 'Alle löschen';

  @override
  String get guildMembersRowsPerPage => 'Zeilen pro Seite';

  @override
  String get guildMembersEmptySearch => 'Niemand entspricht dieser Suche.';

  @override
  String get guildMembersLoadError =>
      'Beim Laden der Mitglieder ist ein Fehler aufgetreten. Bitte versuche es später noch einmal.';

  @override
  String get guildMembersIndexing => 'Mitglieder werden indiziert…';

  @override
  String get guildMembersJoinSourceCreator => 'Community-Ersteller';

  @override
  String get guildMembersJoinSourceInvite => 'Einladen';

  @override
  String guildMembersJoinSourceInviteCode(String code) {
    return 'Einladung ($code)';
  }

  @override
  String guildMembersJoinSourceInvitedBy(String name) {
    return 'Eingeladen von $name';
  }

  @override
  String get guildMembersJoinSourceVanityUrl => 'Vanity-URL';

  @override
  String get guildMembersJoinSourceBotInvite => 'Bot-Einladung';

  @override
  String get guildMembersJoinSourcePlatformAdmin => 'Plattform-Admin';

  @override
  String get guildMembersJoinSourceDiscovery => 'Entdecken';

  @override
  String get guildMembersJoinMethodUnknown => 'Unbekannt';

  @override
  String get guildMembersCommunityOwner => 'Community-Eigentümer';

  @override
  String get guildMembersViewAllRoles => 'Alle Rollen ansehen';

  @override
  String get guildMembersJoinedJustNow => 'Gerade eben';

  @override
  String guildMembersJoinedMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vor $count Minuten',
      one: 'vor 1 Minute',
    );
    return '$_temp0';
  }

  @override
  String guildMembersJoinedHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'vor $count Stunden',
      one: 'vor 1 Stunde',
    );
    return '$_temp0';
  }

  @override
  String get guildMembersChannelListLabel => 'Mitglieder';

  @override
  String get guildSettingsInvitesTitle => 'Einladungen';

  @override
  String get guildSettingsInvitesDescription =>
      'Alle Einladungen für diese Community ansehen. Um eine neue Einladung zu erstellen, gehe zu einem Kanal und nutze den Einladungs-Button.';

  @override
  String get guildSettingsInvitesEmpty => 'Keine Einladungslinks';

  @override
  String get guildSettingsInvitesEmptyDescription =>
      'Diese Community hat noch keine Einladungslinks. Gehe zu einem Kanal und erstelle eine Einladung, um Leute einzuladen.';

  @override
  String get guildSettingsInvitesLoadFailedTitle =>
      'Einladungen konnten nicht geladen werden';

  @override
  String get guildSettingsInvitesLoadFailedDescription =>
      'Beim Laden der Einladungen ist ein Fehler aufgetreten. Versuche es noch einmal.';

  @override
  String get guildSettingsInvitesTryAgain => 'Erneut versuchen';

  @override
  String get guildSettingsInvitesShowCreatedDate =>
      'Erstellungsdatum statt Ablaufdatum anzeigen';

  @override
  String get guildSettingsInvitesPauseInvites => 'Einladungen pausieren';

  @override
  String get guildSettingsInvitesEnableInvites => 'Einladungen aktivieren';

  @override
  String get guildSettingsInvitesPauseForCommunityTitle =>
      'Einladungen für diese Community pausieren';

  @override
  String get guildSettingsInvitesEnableForCommunityTitle =>
      'Einladungen für diese Community aktivieren';

  @override
  String get guildSettingsInvitesPauseConfirmDescription =>
      'Einladungen pausieren? Neue Nutzer können über Einladungslinks nicht beitreten, bis du sie wieder aktivierst. Bestehende Mitglieder sind davon nicht betroffen.';

  @override
  String get guildSettingsInvitesEnableConfirmDescription =>
      'Einladungen aktivieren? Nutzer können dieser Community dann wieder über Einladungslinks beitreten.';

  @override
  String get guildSettingsInvitesPause => 'Pausieren';

  @override
  String get guildSettingsInvitesPausedForCommunity =>
      'Einladungen für diese Community sind pausiert.';

  @override
  String guildSettingsInvitesPausedBecauseRaid(String productName) {
    return 'Einladungen sind pausiert, da $productName einen potenziellen Raid erkannt hat. Neue Benutzer können derzeit nicht beitreten.';
  }

  @override
  String get guildSettingsInvitesLabelInviter => 'Einladende Person:';

  @override
  String get guildSettingsInvitesLabelChannel => 'Kanal:';

  @override
  String get guildSettingsInvitesLabelCode => 'Code:';

  @override
  String get guildSettingsInvitesLabelUses => 'Nutzungen:';

  @override
  String get guildSettingsInvitesLabelCreated => 'Erstellt:';

  @override
  String get guildSettingsInvitesLabelExpires => 'Läuft ab:';

  @override
  String get guildSettingsInvitesUnknown => 'Unbekannt';

  @override
  String get guildSettingsInvitesNoCategory => 'Keine Kategorie';

  @override
  String get guildSettingsInvitesExpired => 'Abgelaufen';

  @override
  String get guildSettingsInvitesNever => 'Nie';

  @override
  String get guildSettingsInvitesCopyLink => 'Einladungslink kopieren';

  @override
  String get guildSettingsInvitesRevoke => 'Einladung widerrufen';

  @override
  String get guildSettingsInvitesRevokeFailedTitle =>
      'Einladung konnte nicht widerrufen werden';

  @override
  String get guildSettingsInvitesRevokeFailedDescription =>
      'Der Link funktioniert möglicherweise noch. Versuche es gleich erneut.';

  @override
  String get guildSettingsBansDescription =>
      'Gebannte Nutzer ansehen und verwalten.';

  @override
  String get guildSettingsBansSearchHint => 'Bans durchsuchen';

  @override
  String get guildSettingsBansEmpty => 'Keine gebannten Nutzer.';

  @override
  String get guildSettingsBanExpiresLabel => 'Läuft ab';

  @override
  String get guildSettingsBansNoSearchResults =>
      'Keine Bans gefunden, die deiner Suche entsprechen.';

  @override
  String get guildSettingsBanDetailsTitle => 'Details zum Ban';

  @override
  String get guildSettingsBanViewDetails => 'Details ansehen';

  @override
  String get guildSettingsBannedOn => 'Gebannt am';

  @override
  String get guildSettingsBannedBy => 'Gebannt von';

  @override
  String get guildSettingsRevokeBanTitle => 'Ban aufheben';

  @override
  String guildSettingsRevokeBanDescription(String displayName) {
    return 'Möchtest du die Sperre für $displayName wirklich widerrufen? Die Person kann der Community dann wieder beitreten.';
  }

  @override
  String guildSettingsRevokeBanSuccess(String displayName) {
    return 'Sperre für $displayName widerrufen';
  }

  @override
  String get guildSettingsCommunitySettings => 'Community-Einstellungen';

  @override
  String get guildSettingsDeleteCommunity => 'Community löschen';

  @override
  String get guildSettingsDeleteCommunityConfirm =>
      'Möchtest du diese Community wirklich löschen? Diese Aktion kann nicht rückgängig gemacht werden. Alle Kanäle, Nachrichten und Einstellungen werden dauerhaft gelöscht.';

  @override
  String get guildSettingsCommunityDeleted => 'Community gelöscht';

  @override
  String get guildSettingsDeleteCommunityFailed =>
      'Diese Community konnte nicht gelöscht werden';

  @override
  String get guildSettingsCategoryExpressions => 'Ausdrücke';

  @override
  String get guildSettingsCategoryCommunity => 'Community';

  @override
  String get guildSettingsCategoryIntegrations => 'Integrationen';

  @override
  String get guildSettingsCategoryPeople => 'Personen';

  @override
  String get guildSettingsOverviewBrandingTitle => 'Branding';

  @override
  String get guildSettingsOverviewBrandingDescription =>
      'Aktualisiere dein Icon, deinen Namen, dein Banner und den Einladungshintergrund';

  @override
  String get guildSettingsOverviewBannerUpload => 'Banner hochladen';

  @override
  String get guildSettingsOverviewIdleTitle => 'Inaktivitätseinstellungen';

  @override
  String get guildSettingsOverviewIdleDescription =>
      'AFK-Kanal und Timeout konfigurieren';

  @override
  String get guildSettingsOverviewSystemTitle => 'System & Willkommen';

  @override
  String get guildSettingsOverviewSystemDescription =>
      'Ziel für System- und Willkommensnachrichten auswählen';

  @override
  String get guildSettingsOverviewNotificationsTitle =>
      'Standardbenachrichtigungen';

  @override
  String get guildSettingsOverviewNotificationsLargeGuild =>
      'Communitys mit über 250 Mitgliedern werden automatisch auf die Einstellung „Nur Erwähnungen“ gesetzt. Deine ursprüngliche Einstellung bleibt erhalten und wird wiederhergestellt, wenn die Community weniger als 250 Mitglieder hat.';

  @override
  String get guildSettingsOverviewFlexibleNames =>
      'Flexible Textkanalnamen erlauben';

  @override
  String get guildSettingsOverviewHideOwnerCrown =>
      'Krone des Community-Eigentümers ausblenden';

  @override
  String get guildSettingsOverviewDetachedBanner => 'Abgesetztes Banner';

  @override
  String get guildSettingsOverviewDetachedBannerHint =>
      'Zeigt das Banner in einem eigenen Bereich unterhalb des Community-Headers an.';

  @override
  String get guildSettingsOverviewUploadIcon => 'Symbol hochladen';

  @override
  String get guildSettingsOverviewRemoveImage => 'Entfernen';

  @override
  String get guildSettingsOverviewSplashTitle => 'Hintergrund für Einladung';

  @override
  String get guildSettingsOverviewEmbedSplashTitle =>
      'Hintergrund für Chat-Einbettungen';

  @override
  String get guildSettingsOverviewUploadBackground => 'Hintergrund hochladen';

  @override
  String get guildSettingsOverviewNoCommunityBanner => 'Kein Community-Banner';

  @override
  String get guildSettingsOverviewNoInviteBackground =>
      'Kein Einladungshintergrund';

  @override
  String get guildSettingsOverviewInvitePreviewTitle => 'Vorschau';

  @override
  String get guildSettingsOverviewInvitePreviewHint =>
      'So sieht deine Einladung für Besucher aus.';

  @override
  String get guildSettingsOverviewTextChannelNamesTitle => 'Textkanalnamen';

  @override
  String get guildSettingsOverviewOwnerCrownTitle =>
      'Community-Eigentümer-Krone';

  @override
  String get guildSettingsOverviewOwnerCrownDescription =>
      'Lege fest, ob das Kronen-Icon neben dem Community-Besitzer angezeigt wird';

  @override
  String get guildSettingsSplashCardAlignment => 'Kartenausrichtung';

  @override
  String get guildSettingsSplashAlignmentCenter => 'Zentrieren';

  @override
  String get guildSettingsSplashAlignmentLeft => 'Links';

  @override
  String get guildSettingsSplashAlignmentRight => 'Rechts';

  @override
  String get guildSettingsSplashAlignmentHint =>
      'Gilt nur für breite Bildschirme.';

  @override
  String get permissionReadMessageHistory => 'Nachrichtenverlauf lesen';

  @override
  String guildSettingsOverviewMessageHistoryTitle(String permission) {
    return 'Ändere, was Benutzer ohne \"$permission\" sehen können';
  }

  @override
  String guildSettingsOverviewMessageHistoryDescription(String permission) {
    return 'Verwende ein separates Modal, um ein Datum für den Nachrichtenverlaufsschwellenwert für Mitglieder festzulegen, die nicht über die Berechtigung \"$permission\" verfügen.';
  }

  @override
  String get guildSettingsOverviewMessageHistoryOpen =>
      'Einstellungen zum Stichtag für den Nachrichtenverlauf öffnen';

  @override
  String get guildSettingsMessageHistoryThresholdTitle =>
      'Stichtag für den Nachrichtenverlauf';

  @override
  String get guildSettingsMessageHistoryThresholdEnable =>
      'Nachrichtenverlauf-Grenzwert aktivieren';

  @override
  String get guildSettingsMessageHistoryThresholdDate => 'Stichtag';

  @override
  String get guildSettingsMessageHistoryThresholdDateHint =>
      'Mitglieder ohne Nachrichtenverlauf lesen können Nachrichten anzeigen, die nach diesem Datum gesendet wurden.';

  @override
  String get guildSettingsMessageHistoryThresholdUpdated =>
      'Stichtag für den Nachrichtenverlauf aktualisiert';

  @override
  String get guildSettingsOverviewFlexibleNamesHint =>
      'Großbuchstaben und Leerzeichen in Textkanalnamen zulassen. Wenn diese Option deaktiviert ist, sind nur Kleinbuchstaben, Bindestriche und Unterstriche erlaubt.';

  @override
  String get guildSettingsOverviewHideOwnerCrownHint =>
      'Blendet das Kronen-Icon neben dem Community-Besitzer auf allen Oberflächen aus.';

  @override
  String get guildSettingsAnimatedIconRequiresFeature =>
      'Animierte Icons erfordern die Community-Funktion \"Animiertes Icon\".';

  @override
  String get guildSettingsAnimatedBannerRequiresFeature =>
      'Animierte Banner erfordern die Community-Funktion \"Animierter Banner\".';

  @override
  String get guildSettingsAfkChannel => 'AFK- / Inaktivitätskanal';

  @override
  String get guildSettingsAfkChannelHint =>
      'Verschiebe Mitglieder in diesen Kanal, wenn sie AFK sind.';

  @override
  String get guildSettingsNoAfkChannel => 'Kein AFK-Kanal';

  @override
  String get guildSettingsAfkTimeout => 'AFK-Timeout';

  @override
  String get guildSettingsAfkTimeout1Min => '1 Minute';

  @override
  String get guildSettingsAfkTimeout5Min => '5 Minuten';

  @override
  String get guildSettingsAfkTimeout15Min => '15 Minuten';

  @override
  String get guildSettingsAfkTimeout30Min => '30 Minuten';

  @override
  String get guildSettingsAfkTimeout1Hour => '1 Stunde';

  @override
  String guildSettingsAfkTimeoutSeconds(int seconds) {
    return '$seconds Sekunden';
  }

  @override
  String get guildSettingsSystemChannel => 'Zielkanal';

  @override
  String get guildSettingsSystemChannelHint =>
      'Willkommens- und Systemnachrichten werden hier angezeigt.';

  @override
  String get guildSettingsNoSystemChannel => 'Kein Systemkanal';

  @override
  String get guildSettingsHideJoinMessages => 'Beitrittsnachrichten ausblenden';

  @override
  String get guildSettingsHideJoinMessagesHint =>
      'Unterdrückt Beitrittsnachrichten im Zielkanal.';

  @override
  String get guildSettingsDefaultNotifications =>
      'Standard-Benachrichtigungseinstellungen';

  @override
  String get guildSettingsNotificationsAll => 'Alle Nachrichten';

  @override
  String get guildSettingsNotificationsAllDescription =>
      'Benachrichtige bei allen Nachrichten';

  @override
  String get guildSettingsNotificationsMentions => 'Nur Erwähnungen';

  @override
  String get guildSettingsNotificationsMentionsDescription =>
      'Benachrichtige nur bei Erwähnungen';

  @override
  String get guildSettingsOverviewSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Max. 10 MB. Minimum: 960×540px (16:9)';

  @override
  String get guildSettingsOverviewEmbedSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. Max. 10 MB. Minimum: 960×540px (16:9). Wird in Einladungs-Embeds im Chat angezeigt.';

  @override
  String get guildSettingsModerationContentFilterTitle => 'Inhaltsfilter';

  @override
  String get guildSettingsModerationContentFilterDescription =>
      'Nachrichten in Kanälen, die nicht als nicht jugendfrei markiert sind, automatisch auf explizite Inhalte prüfen.';

  @override
  String get guildSettingsModerationContentFilterDiscoveryNote =>
      'Unter „Entdecken“ aufgeführte Communitys müssen die Nachrichten aller Mitglieder prüfen. Solange deine Community unter „Entdecken“ aufgeführt ist, kannst du diese Einstellung nicht ändern.';

  @override
  String get guildSettingsContentFilterOff => 'Aus';

  @override
  String get guildSettingsContentFilterOffDescription =>
      'Community selbst moderieren lassen';

  @override
  String get guildSettingsContentFilterNoRole =>
      'Mitglieder ohne Rollen filtern';

  @override
  String get guildSettingsContentFilterNoRoleDescription =>
      'Für die meisten Communitys empfohlen';

  @override
  String get guildSettingsContentFilterAll => 'Alle filtern';

  @override
  String get guildSettingsContentFilterAllDescription =>
      'Maximaler Schutz für familienfreundliche Bereiche';

  @override
  String get guildSettingsContentWarningToggle => 'Inhaltswarnung anzeigen';

  @override
  String get guildSettingsContentWarningToggleDescription =>
      'Schaltet eine Zustimmungsaufforderung vor dem Betreten eines Kanals um.';

  @override
  String get guildSettingsContentWarningText => 'Benutzerdefinierter Warntext';

  @override
  String get guildSettingsContentWarningTextPlaceholder =>
      'Dieser Inhalt ist sensibel.';

  @override
  String get guildSettingsModeration2faTitle => '2FA-Anforderung';

  @override
  String get guildSettingsModeration2faDescription =>
      'Fordere Zwei-Faktor-Authentifizierung für Moderatoren an, bevor sie verbannen, kicken, stumm schalten oder Nachrichten entfernen können.';

  @override
  String get guildSettingsModeration2faSwitchLabel =>
      '2FA für Moderationsaktionen erforderlich';

  @override
  String get guildSettingsModeration2faEnableFirstTooltip =>
      'Aktiviere die 2FA für deinen Account, um diese Einstellung zu ändern';

  @override
  String get guildSettingsEmojiSearchHint => 'Emojis suchen';

  @override
  String get guildSettingsEmojiUploadTitle => 'Emoji hochladen';

  @override
  String get guildSettingsEmojiSlotsTitle => 'Emoji-Slots';

  @override
  String get guildSettingsEmojiDropZone => 'Emoji-Dateien hierher ziehen';

  @override
  String get guildSettingsEmojiLoadFailed =>
      'Emojis konnten nicht geladen werden. Bitte versuche es später noch einmal.';

  @override
  String get guildSettingsEmojiSearchEmpty =>
      'Keine Emojis gefunden, die deiner Suche entsprechen.';

  @override
  String get guildSettingsEmojiSlotsFull =>
      'Du hast die maximale Anzahl an Emojis erreicht. Lösche vorhandene Emojis, um Platz zu schaffen.';

  @override
  String guildSettingsEmojiUploadRequirements(String maxSize) {
    return 'Emoji-Namen müssen mindestens 2 Zeichen lang sein und können Buchstaben, Zahlen und Unterstriche enthalten. Emojis dürfen $maxSize nicht überschreiten. Statische Bilder werden automatisch auf 128x128 Pixel skaliert und komprimiert. Animierte Emojis und SVGs müssen bereits die Größenbeschränkung einhalten.';
  }

  @override
  String get guildSettingsEmojiSomeFailedTitle =>
      'Einige Emojis konnten nicht hinzugefügt werden';

  @override
  String get guildSettingsEmojiRenameTitle => 'Emoji umbenennen';

  @override
  String get guildSettingsEmojiRenameHint =>
      '2–32 Zeichen, Buchstaben, Zahlen, Unterstriche.';

  @override
  String get guildSettingsEmojiColumnName => 'Name';

  @override
  String get guildSettingsEmojiColumnUploader => 'Hochgeladen von';

  @override
  String get guildSettingsEmojiDeleteTitle => 'Emoji löschen';

  @override
  String guildSettingsEmojiDeleteBody(String name) {
    return 'Löschen Sie :$name:? Dies kann nicht rückgängig gemacht werden.';
  }

  @override
  String get guildSettingsEmojiPurgeLabel =>
      'Dieses Emoji aus Speicher und CDN löschen';

  @override
  String get guildSettingsEmojiNameTooShort =>
      'Der Emoji-Name muss mindestens 2 Zeichen lang sein';

  @override
  String get guildSettingsEmojiNameTooLong =>
      'Der Emoji-Name darf höchstens 32 Zeichen lang sein';

  @override
  String get guildSettingsEmojiInvalidNameTitle => 'Ungültiger Emoji-Name';

  @override
  String get guildSettingsEmojiRenameFailedTitle =>
      'Emoji konnte nicht umbenannt werden';

  @override
  String get guildSettingsEmojiDeleteFailedTitle =>
      'Emoji konnte nicht gelöscht werden';

  @override
  String get guildSettingsCloneEmojiTitle =>
      'Anderen erlauben, deine Emojis zu klonen';

  @override
  String get guildSettingsCloneEmojiDescription =>
      'Wenn aktiviert, können Mitglieder anderer Communitys den In-App-\"Klonen\"-Shortcut für deine benutzerdefinierten Emojis verwenden. Dies hindert sie nicht daran, das Bild zu speichern und selbst hochzuladen.';

  @override
  String get guildSettingsCloneStickerTitle =>
      'Anderen erlauben, deine Sticker zu klonen';

  @override
  String get guildSettingsCloneStickerDescription =>
      'Wenn aktiviert, können Mitglieder anderer Communitys die In-App-\"Klonen\"-Verknüpfung für deine benutzerdefinierten Sticker verwenden. Dies hindert sie nicht daran, das Bild zu speichern und selbst hochzuladen.';

  @override
  String guildSettingsClonePermissionHint(String permission) {
    return 'Nur Mitglieder mit der Berechtigung \"$permission\" können dies ändern.';
  }

  @override
  String get guildSettingsCloneEmojiUpdateFailed =>
      'Emoji-Klonen konnte nicht aktualisiert werden';

  @override
  String get guildSettingsCloneStickerUpdateFailed =>
      'Sticker-Klonen konnte nicht aktualisiert werden';

  @override
  String guildSettingsNonAnimatedEmoji(int count) {
    return 'Nicht animierte Emojis ($count)';
  }

  @override
  String guildSettingsAnimatedEmoji(int count) {
    return 'Animierte Emojis ($count)';
  }

  @override
  String get guildSettingsStickersSearchHint => 'Sticker suchen';

  @override
  String get guildSettingsStickerSlotsTitle => 'Sticker-Slots';

  @override
  String get guildSettingsStickerUploadTitle => 'Sticker hochladen';

  @override
  String get guildSettingsStickerDropZone =>
      'Ziehe eine Sticker-Datei hierher (immer nur eine)';

  @override
  String get guildSettingsStickerDensity => 'Sticker-Dichte';

  @override
  String get guildSettingsStickerDensityCozy => 'Gemütlich';

  @override
  String get guildSettingsStickerDensityCompact => 'Kompakt';

  @override
  String get guildSettingsStickersLoadFailedTitle =>
      'Sticker konnten nicht geladen werden';

  @override
  String get guildSettingsStickersLoadFailedBody =>
      'Beim Laden der Sticker ist ein Fehler aufgetreten. Bitte versuche es erneut.';

  @override
  String get guildSettingsStickersSearchEmpty =>
      'Keine Sticker gefunden, die deiner Suche entsprechen.';

  @override
  String get guildSettingsStickerSlotsFull =>
      'Du hast die maximale Anzahl an Stickern erreicht. Lösche vorhandene Sticker, um Platz zu schaffen.';

  @override
  String guildSettingsStickerUploadRequirements(String maxSize) {
    return 'Sticker werden mit 320x320 Pixeln gespeichert und dürfen $maxSize nicht überschreiten. Statische Bilder werden automatisch skaliert und komprimiert. Animierte Sticker und SVGs müssen bereits die Größenbeschränkung einhalten.';
  }

  @override
  String get guildSettingsStickerAddTitle => 'Sticker hinzufügen';

  @override
  String get guildSettingsStickerEditTitle => 'Sticker bearbeiten';

  @override
  String get guildSettingsStickerNameLabel => 'Name';

  @override
  String get guildSettingsStickerNameHint => 'Mein toller Sticker';

  @override
  String get guildSettingsStickerDescriptionLabel => 'Beschreibung';

  @override
  String get guildSettingsStickerDescriptionHint => 'Sticker beschreiben';

  @override
  String guildSettingsStickerTagsLabel(int count, int limit) {
    return 'Tags ($count/$limit)';
  }

  @override
  String get guildSettingsStickerTagHint => 'Tag hinzufügen';

  @override
  String get guildSettingsStickerTagAdd => 'Hinzufügen';

  @override
  String get guildSettingsStickerNameRequired => 'Name ist erforderlich';

  @override
  String get guildSettingsStickerNameTooShort =>
      'Name muss mindestens 2 Zeichen lang sein';

  @override
  String get guildSettingsStickerNameTooLong =>
      'Name muss aus maximal 30 Zeichen bestehen';

  @override
  String get guildSettingsStickerDescriptionTooLong =>
      'Beschreibung muss 500 Zeichen oder weniger haben';

  @override
  String get guildSettingsStickerCreateFailedTitle =>
      'Sticker konnte nicht erstellt werden';

  @override
  String get guildSettingsStickerDeleteTitle => 'Sticker löschen';

  @override
  String guildSettingsStickerDeleteBody(String name) {
    return '„$name“ löschen? Das kann nicht rückgängig gemacht werden.';
  }

  @override
  String get guildSettingsStickerPurgeLabel =>
      'Diesen Sticker aus Speicher und CDN löschen';

  @override
  String get guildSettingsStickerDeleteFailedTitle =>
      'Dieser Sticker konnte nicht gelöscht werden';

  @override
  String guildSettingsWebhooksInfo(String channelSettingsPath) {
    return 'Um einen Webhook zu erstellen, öffne $channelSettingsPath. Du kannst alle vorhandenen Webhooks hier weiterhin bearbeiten und organisieren.';
  }

  @override
  String get guildSettingsBannedUsersTitle => 'Gebannte Nutzer';

  @override
  String get guildSettingsInvitesTableInviter => 'Einlader';

  @override
  String get guildSettingsInvitesTableChannel => 'Kanal';

  @override
  String get guildSettingsInvitesTableCode => 'Code';

  @override
  String get guildSettingsInvitesTableUses => 'Nutzungen';

  @override
  String get guildSettingsInvitesTableCreated => 'Erstellt';

  @override
  String get guildSettingsInvitesTableExpires => 'Läuft ab';

  @override
  String get guildSettingsAuditLogFilterUser => 'Nach Nutzer filtern';

  @override
  String get guildSettingsAuditLogFilterAction => 'Nach Aktion filtern';

  @override
  String get createDm => 'Neue Direktnachricht';

  @override
  String get createGroupDm => 'Gruppen-DM erstellen';

  @override
  String get createDmNewMessage => 'Neue Nachricht';

  @override
  String get createDmSelectFriends => 'Freunde auswählen';

  @override
  String get createDmChooseFriendsSubtitle => 'Wähle Freunde zum Chatten aus.';

  @override
  String get createDmSearchFriends => 'Freunde suchen';

  @override
  String get createDmNoFriendsFound => 'Keine Freunde gefunden';

  @override
  String get createDmNoFriendsYet => 'Du hast noch keine Freunde';

  @override
  String get createDmClaimToStartDms =>
      'Beanspruche deinen Account, um DMs zu beginnen.';

  @override
  String get createDmVerifyToStartDms =>
      'Bestätige deine E-Mail-Adresse, um DMs zu starten.';

  @override
  String get createDmVerifyYourEmail => 'E-Mail-Adresse bestätigen';

  @override
  String get createDmNewGroup => 'Neue Gruppe';

  @override
  String createDmCreateGroupWithRecipient(String userName) {
    return 'Neue Gruppe mit $userName erstellen';
  }

  @override
  String get createDmConfirmNewGroup => 'Neue Gruppe bestätigen';

  @override
  String get createDmCreateNewGroup => 'Neue Gruppe erstellen';

  @override
  String createDmRemoveFriend(String displayName) {
    return '$displayName entfernen';
  }

  @override
  String get createDmDuplicateGroupDescription =>
      'Du hast bereits eine Gruppe mit diesen Nutzern. Möchtest du wirklich eine neue erstellen? Das ist auch in Ordnung!';

  @override
  String get createDmNoActivityYet => 'Noch keine Aktivität';

  @override
  String get createDmSomeUsersCantBeAdded =>
      'Einige Nutzer können nicht hinzugefügt werden';

  @override
  String get createDmCreateWithoutThem => 'Ohne sie erstellen';

  @override
  String get createDmUnaddableIntro =>
      'Die folgenden Personen können dieser Gruppen-DM nicht hinzugefügt werden:';

  @override
  String createDmUnaddableProceed(int count) {
    return 'Die Gruppen-DM mit den verbleibenden $count Empfänger(n) erstellen und die anderen überspringen?';
  }

  @override
  String get createDmUnaddableNoneRemaining =>
      'Keine verbleibenden Empfänger, um eine Gruppen-DM zu erstellen.';

  @override
  String get createDmUnaddableUserNotFound => 'Nutzer nicht gefunden';

  @override
  String get createDmUnaddableBlocked =>
      'Du kannst diesem Nutzer keine Nachricht senden';

  @override
  String get createDmUnaddableNotFriends => 'Nicht auf deiner Freundesliste';

  @override
  String get createDmUnaddableGroupDisabled =>
      'Erlaubt nicht, zu Gruppen-DMs hinzugefügt zu werden';

  @override
  String get dmListMessagesTitle => 'Nachrichten';

  @override
  String get dmListDirectMessagesTitle => 'Direktnachrichten';

  @override
  String get dmListFriendsButton => 'Freunde';

  @override
  String get keybindsSearchShortcuts => 'Tastenkombinationen suchen';

  @override
  String get keybindSectionDefaults => 'Standard';

  @override
  String get keybindSectionMessages => 'Nachrichten';

  @override
  String get keybindSectionNavigation => 'Navigation';

  @override
  String get keybindSectionDragAndDrop => 'Ziehen und ablegen';

  @override
  String get keybindSectionChat => 'Chat';

  @override
  String get keybindSectionVoiceAndVideo => 'Sprach- und Videoanrufe';

  @override
  String get keybindSectionMisc => 'Verschiedenes';

  @override
  String get keybindActionShowShortcutsList => 'Tastenkombinationen anzeigen';

  @override
  String get keybindActionCopyText => 'Text kopieren';

  @override
  String get keybindActionMarkUnread => 'Als ungelesen markieren';

  @override
  String get keybindActionFocusTextarea => 'Textfeld fokussieren';

  @override
  String get keybindActionSwitchCommunities => 'Zwischen Communitys wechseln';

  @override
  String get keybindActionSwitchChannels => 'Zwischen Kanälen wechseln';

  @override
  String get keybindActionHistoryBack => 'Im Kanalverlauf zurückgehen';

  @override
  String get keybindActionHistoryForward =>
      'Im Kanalverlauf vorwärts navigieren';

  @override
  String get keybindActionJumpUnreadChannels =>
      'Zwischen ungelesenen Kanälen springen';

  @override
  String get keybindActionJumpMentionChannels =>
      'Zwischen ungelesenen Kanälen mit Erwähnungen springen';

  @override
  String get keybindActionJumpCurrentCall => 'Zum aktuellen Anruf springen';

  @override
  String get keybindActionToggleLastGuildDms =>
      'Zwischen letzter Community und DMs wechseln';

  @override
  String get keybindActionPreviousCommunityOrDms =>
      'Zur vorherigen Community oder zu DMs wechseln';

  @override
  String get keybindActionNextCommunityOrDms =>
      'Zur nächsten Community oder zu DMs wechseln';

  @override
  String get keybindActionGoToDms => 'Zu Direktnachrichten';

  @override
  String get keybindActionGoToFirstCommunity => 'Zur ersten Community';

  @override
  String get keybindActionGoToSecondCommunity => 'Zur zweiten Community';

  @override
  String get keybindActionGoToThirdCommunity => 'Zur dritten Community';

  @override
  String get keybindActionGoToFourthCommunity => 'Zur vierten Community';

  @override
  String get keybindActionGoToFifthCommunity => 'Zur fünften Community gehen';

  @override
  String get keybindActionGoToSixthCommunity => 'Zur sechsten Community';

  @override
  String get keybindActionGoToSeventhCommunity => 'Zur siebten Community';

  @override
  String get keybindActionGoToEighthCommunity => 'Zur achten Community gehen';

  @override
  String get keybindActionToggleQuickSwitcher => 'Schnellwechsler umschalten';

  @override
  String get keybindActionCreateOrJoinCommunity =>
      'Eine Community erstellen oder einer beitreten';

  @override
  String get keybindActionStartDragAndDrop => 'Ziehen und Ablegen starten';

  @override
  String get keybindActionMove => 'Verschieben';

  @override
  String get keybindActionDropItem => 'Objekt ablegen';

  @override
  String get keybindActionCancel => 'Abbrechen';

  @override
  String get keybindActionMarkCommunityRead =>
      'Community als gelesen markieren';

  @override
  String get keybindActionMarkChannelRead => 'Kanal als gelesen markieren';

  @override
  String get keybindActionStartGroupDm => 'Gruppen-DM starten';

  @override
  String get keybindActionTogglePinnedMessages =>
      'Angepinnte Nachrichten umschalten';

  @override
  String get keybindActionToggleInbox => 'Posteingang umschalten';

  @override
  String get keybindActionMarkTopInboxRead =>
      'Obersten Posteingangskanal als gelesen markieren';

  @override
  String get keybindActionMarkAllInboxRead =>
      'Alle Posteingangskanäle als gelesen markieren';

  @override
  String get keybindActionToggleMemberList =>
      'Mitgliederliste oder Sprachchat ein-/ausblenden';

  @override
  String get keybindActionToggleEmojiPicker => 'Emoji-Auswahl ein-/ausschalten';

  @override
  String get keybindActionToggleGifPicker => 'GIF-Auswahl ein-/ausschalten';

  @override
  String get keybindActionToggleStickerPicker =>
      'Sticker-Auswahl ein-/ausblenden';

  @override
  String get keybindActionScrollChatUp => 'Chat nach oben scrollen';

  @override
  String get keybindActionScrollChatDown => 'Chat nach unten scrollen';

  @override
  String get keybindActionJumpOldestUnread =>
      'Zur ältesten ungelesenen Nachricht springen';

  @override
  String get keybindActionFocusComposer => 'Textfeld fokussieren';

  @override
  String get keybindActionUploadFile => 'Datei hochladen';

  @override
  String get keybindActionCopyChannelLink => 'Kanallink kopieren';

  @override
  String get keybindActionToggleSavedMedia => 'Gespeicherte Medien umschalten';

  @override
  String get keybindActionSendVoiceMessage => 'Sprachnachricht senden';

  @override
  String get keybindActionAnswerCall => 'Eingehenden Anruf annehmen';

  @override
  String get keybindActionDeclineCall => 'Eingehenden Anruf ablehnen';

  @override
  String get keybindActionStartDmCall =>
      'Anruf in einer DM oder einer Gruppe starten';

  @override
  String get keybindActionToggleSoundboard => 'Soundboard umschalten';

  @override
  String get keybindActionToggleCompactCallView =>
      'Kompakte Anrufansicht erweitern oder minimieren';

  @override
  String get keybindActionPushToTalkPriority => 'Push-to-Talk (Priorität)';

  @override
  String get keybindActionVoiceActivityPriority => 'Sprachaktivitätspriorität';

  @override
  String get keybindActionOpenHelp => 'Hilfe öffnen';

  @override
  String get keybindActionSearchMessages => 'Nachrichten suchen';

  @override
  String get keybindActionOpenContextMenu => 'Kontextmenü öffnen';

  @override
  String get keybindActionOpenSettings => 'Einstellungen öffnen';

  @override
  String get keybindActionOpenThemeStudio => 'Designstudio-Pop-out öffnen';

  @override
  String get keybindActionZoomIn => 'Vergrößern';

  @override
  String get keybindActionZoomOut => 'Verkleinern';

  @override
  String get keybindActionZoomReset => 'Zoom zurücksetzen';

  @override
  String get clipboardPasteFailed =>
      'Konnte nicht einfügen. Die Zwischenablage war leer oder für diese App gesperrt.';

  @override
  String get homeQuickActionDms => 'Direktnachrichten';

  @override
  String get assistantNeedsLogin => 'Öffne OpenPak und melde dich zuerst an.';

  @override
  String get assistantNotInVoice => 'Du bist in keinem Anruf.';

  @override
  String get assistantNotFound => 'OpenPak konnte das nicht finden.';

  @override
  String get assistantDmsDisabled =>
      'Direktnachrichten sind auf dieser Instanz deaktiviert.';

  @override
  String get assistantFailed => 'OpenPak konnte das nicht abschließen.';

  @override
  String get assistantOkMuted => 'Stummgeschaltet.';

  @override
  String get assistantOkUnmuted => 'Stummschaltung aufgehoben.';

  @override
  String get assistantOkLeftVoice => 'Sprachkanal verlassen.';

  @override
  String get assistantOkJoinedVoice => 'Sprachkanal wird betreten.';

  @override
  String get assistantOkStartedCall => 'Anruf wird gestartet.';

  @override
  String assistantOkStatusSet(String status) {
    return 'Status auf $status gesetzt.';
  }

  @override
  String get assistantOkOpened => 'OpenPak wird geöffnet.';

  @override
  String get assistantOkMessageSent => 'Nachricht gesendet.';

  @override
  String get assistantOkCustomStatusSet => 'Eigener Status aktualisiert.';

  @override
  String get assistantOkCustomStatusCleared => 'Eigener Status gelöscht.';

  @override
  String get guildNavbarAnnouncementChannel => 'Ankündigungskanal';

  @override
  String get guildNavbarAnnouncementChannelDescription =>
      'Veröffentliche Updates, denen andere Communitys in ihren eigenen Kanälen folgen können';

  @override
  String get channelDetailsAnnouncementChannel => 'Ankündigungskanal';

  @override
  String get channelSettingsAnnouncementChannel => 'Ankündigungskanal';

  @override
  String get channelSettingsAnnouncementChannelDescription =>
      'Ermöglicht anderen Communitys, diesem Kanal zu folgen und Kopien deiner Veröffentlichungen zu erhalten.';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotes =>
      'Moderatoren können anonyme Stimmen sehen';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotesDescription =>
      'Mitglieder mit der Berechtigung „Stimmen bei anonymen Umfragen sehen“ können sehen, wer bei anonymen Umfragen in diesem Kanal abgestimmt hat. Umfragen behalten die Einstellung, die beim Erstellen aktiv war.';

  @override
  String get channelSettingsStopAnnouncementTitle =>
      'Kein Ankündigungskanal mehr?';

  @override
  String channelSettingsStopAnnouncementBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count Kanäle folgen diesem Kanal. Wenn du ihn in einen Textkanal umwandelst, werden diese Verknüpfungen entfernt.',
      one:
          '1 Kanal folgt diesem Kanal. Wenn du ihn in einen Textkanal umwandelst, wird diese Verknüpfung entfernt.',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsStopAnnouncementUnknown =>
      'Wenn du diesen Kanal in einen Textkanal umwandelst, folgt ihm kein Kanal mehr.';

  @override
  String get channelSettingsConvertChannel => 'Umwandeln';

  @override
  String get channelSettingsConvertFailed =>
      'Kanal konnte nicht umgewandelt werden';

  @override
  String get channelSettingsChannelHasFollowers =>
      'Diesem Kanal folgen noch andere Kanäle. Entferne diese Verknüpfungen, bevor du ihn umwandelst.';

  @override
  String get channelMenuFollow => 'Kanal folgen';

  @override
  String get channelFollowTitle => 'Diesem Kanal folgen';

  @override
  String get channelFollowBody =>
      'Wähle, wohin die veröffentlichten Nachrichten gesendet werden sollen. Du kannst jederzeit in den Community-Einstellungen → Webhooks entfolgen.';

  @override
  String get channelFollowCommunity => 'Community';

  @override
  String get channelFollowChannel => 'Kanal';

  @override
  String get channelFollowAgeWarning =>
      'Dies ist ein Kanal mit Altersbeschränkung. Updates können nur an Kanäle mit Altersbeschränkung gesendet werden.';

  @override
  String get channelFollowContentWarning =>
      'Dieser Kanal hat eine Inhaltswarnung. Updates können nur an Kanäle mit einer Inhaltswarnung oder einer Altersbeschränkung gesendet werden.';

  @override
  String get channelFollowHiddenHint =>
      'Communitys und Kanäle, in denen du Webhooks nicht verwalten kannst, sind ausgeblendet.';

  @override
  String get channelFollowEmpty =>
      'Du kannst in keiner Community Webhooks verwalten. Bitte einen Admin, diesem Kanal zu folgen.';

  @override
  String get channelFollowSubmit => 'Folgen';

  @override
  String get channelFollowFailed => 'Diesem Kanal konnte nicht gefolgt werden.';

  @override
  String get channelFollowSuccessTitle => 'Updates sind unterwegs!';

  @override
  String channelFollowSuccessBody(String sourceName, String targetName) {
    return 'Nachrichten, die in $sourceName veröffentlicht werden, erscheinen in #$targetName.';
  }

  @override
  String get channelFollowSuccessDismiss => 'Verstanden!';

  @override
  String get channelFollowBarrier =>
      'Folge diesem Kanal, um diese Ankündigungen in einem Kanal deiner Wahl zu erhalten.';

  @override
  String get channelHeaderFollow => 'Kanal folgen';

  @override
  String get chatMessagePublish => 'Veröffentlichen';

  @override
  String get chatMessagePublished => 'Veröffentlicht';

  @override
  String get chatMessagePublishConfirmTitle => 'Nachricht veröffentlichen?';

  @override
  String get chatMessagePublishConfirmBody =>
      'Dadurch wird eine Kopie an jeden Kanal gesendet, der diesem folgt.';

  @override
  String get chatMessagePublishedToast => 'Nachricht veröffentlicht';

  @override
  String get chatMessageAlreadyPublished =>
      'Diese Nachricht ist bereits veröffentlicht.';

  @override
  String get chatMessagePublishFailedTitle =>
      'Nachricht konnte nicht veröffentlicht werden';

  @override
  String get chatMessagePublishFailedBody =>
      'Etwas ist schiefgelaufen. Versuche es gleich noch einmal.';

  @override
  String get chatMessagePublishLimitTitle => 'Langsamer';

  @override
  String chatMessagePublishLimitBody(String duration) {
    return 'Du kannst in $duration wieder veröffentlichen.';
  }

  @override
  String get chatMessagePublishLimitUnknown =>
      'Du veröffentlichst zu schnell. Versuche es gleich noch einmal.';

  @override
  String get chatMessageDeletePublished =>
      'Dadurch werden auch die Kopien entfernt, die an Kanäle gesendet wurden, die diesem Kanal folgen.';

  @override
  String get chatMessageEditPublishedTitle =>
      'Veröffentlichte Nachricht bearbeiten?';

  @override
  String get chatMessageEditPublishedBody =>
      'Dies aktualisiert die Kopien, die an Kanäle gesendet wurden, die diesem Kanal folgen.';

  @override
  String get chatMessageEditPublishedSave => 'Speichern';

  @override
  String get chatMessageEditLimitTitle => 'Langsamer';

  @override
  String chatMessageEditLimitBody(String duration) {
    return 'Du kannst diese veröffentlichte Nachricht in $duration erneut bearbeiten.';
  }

  @override
  String get chatMessageEditLimitUnknown =>
      'Du bearbeitest diese veröffentlichte Nachricht zu schnell. Versuche es gleich noch einmal.';

  @override
  String get chatMessageOriginalDeleted => '[Originalnachricht gelöscht]';

  @override
  String get userTagCommunity => 'Community';

  @override
  String systemFollowAdd(String username, String source) {
    return '$username lässt diesen Kanal jetzt $source folgen. Dort veröffentlichte Nachrichten erscheinen hier.';
  }

  @override
  String systemPreviewFollowAdd(String username, String source) {
    return '$username lässt diesen Kanal jetzt $source folgen.';
  }

  @override
  String get publishNudgeNotSent => 'Noch nicht an Follower gesendet.';

  @override
  String get publishNudgeHideForever => 'Nicht mehr anzeigen';

  @override
  String get publishNudgeDismiss => 'Schließen';

  @override
  String get channelSettingsFollowedChannels => 'Gefolgte Kanäle';

  @override
  String get channelSettingsFollowedChannelsDescription =>
      'Ankündigungskanäle, denen dieser Kanal folgt. Entfolge, um keine Kopien mehr zu erhalten.';

  @override
  String get guildSettingsFollowedChannelsDescription =>
      'Ankündigungskanäle, denen Kanäle in dieser Community folgen.';

  @override
  String channelSettingsFollowedFrom(String guildName, String channelName) {
    return 'Von $guildName #$channelName';
  }

  @override
  String get channelSettingsFollowedPaused =>
      'Updates sind pausiert, da der Quellkanal nicht mehr verfügbar ist.';

  @override
  String channelSettingsUnfollowTitle(String name) {
    return '$name entfolgen?';
  }

  @override
  String get channelSettingsUnfollowBody =>
      'Dieser Kanal empfängt dann keine Kopien mehr von diesem Ankündigungskanal.';

  @override
  String get channelSettingsUnfollow => 'Entfolgen';

  @override
  String get crosspostCommunityTitle => 'Community';

  @override
  String get crosspostGoToCommunity => 'Zur Community';

  @override
  String get crosspostJoinCommunity => 'Community beitreten';

  @override
  String get crosspostSourceFailed =>
      'Diese Community konnte nicht geladen werden. Versuche es gleich noch einmal.';

  @override
  String crosspostMembers(int count) {
    return '$count Mitglieder';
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
      other: '$count Minuten',
      one: '1 Minute',
    );
    return '$_temp0';
  }

  @override
  String durationSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Sekunden',
      one: '1 Sekunde',
    );
    return '$_temp0';
  }

  @override
  String get channelUnsupportedTitle => 'Nicht unterstützter Kanaltyp';

  @override
  String get channelUnsupportedBody =>
      'Diese Version der App unterstützt diesen Kanaltyp nicht.';

  @override
  String get channelDetailsUnsupportedChannel => 'Nicht unterstützter Kanal';

  @override
  String get forumChannelTypeForum => 'Forum';

  @override
  String get forumChannelTypeForumDescription =>
      'Beiträge nach Thema und Schlagwörtern organisiert';

  @override
  String get forumChannelTypeMedia => 'Medien';

  @override
  String get forumChannelTypeMediaDescription =>
      'Beiträge rund um Bilder und Videos';

  @override
  String get forumNewPost => 'Neuer Beitrag';

  @override
  String get forumNewMediaPost => 'Neuer Medienbeitrag';

  @override
  String get forumSearchPosts => 'Beiträge durchsuchen';

  @override
  String get forumViewOptions => 'Sortieren und Ansicht';

  @override
  String get forumSearchIndexing =>
      'Die Suche wird für diese Community noch vorbereitet. Beiträge erscheinen hier, sobald sie bereit ist.';

  @override
  String get forumNoPosts => 'Noch keine Beiträge';

  @override
  String get forumNoPostsHint =>
      'Sei der Erste, der hier eine Unterhaltung beginnt.';

  @override
  String get forumNoSearchResults => 'Keine Beiträge entsprechen deiner Suche';

  @override
  String get forumNoSearchResultsHint =>
      'Versuche andere Wörter oder lösche den Tag-Filter.';

  @override
  String get forumCreateFirstPost => 'Ersten Beitrag erstellen';

  @override
  String get forumOlderPosts => 'Ältere Beiträge';

  @override
  String get forumPostsLoadFailed =>
      'Die Beiträge konnten nicht geladen werden.';

  @override
  String get forumRetry => 'Erneut versuchen';

  @override
  String get forumPostPinned => 'Angepinnt';

  @override
  String get forumPostLocked => 'Gesperrt';

  @override
  String get forumPostArchived => 'Archiviert';

  @override
  String get forumPostNewBadge => 'Neu';

  @override
  String get forumPostStarterDeleted =>
      'Die ursprüngliche Nachricht wurde gelöscht.';

  @override
  String get forumPostBlockedAuthor =>
      'Beitrag von jemandem, den du blockiert hast';

  @override
  String get threadBlockedAuthor =>
      'Thread von jemandem, den du blockiert hast';

  @override
  String forumPostSnippet(String author, String content) {
    return '$author: $content';
  }

  @override
  String forumPostNewMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count neue Nachrichten',
      one: '$count neue Nachricht',
    );
    return '$_temp0';
  }

  @override
  String forumPostNewMessagesShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count neu',
      one: '1 neu',
    );
    return '$_temp0';
  }

  @override
  String get forumPostHasNewMessagesShort => 'Neu';

  @override
  String get forumPostHasNewMessages => 'Neue Nachrichten';

  @override
  String get forumPostReact => 'Standardreaktion hinzufügen';

  @override
  String get forumOpenPost => 'Beitrag öffnen';

  @override
  String get forumEditTags => 'Tags bearbeiten';

  @override
  String get forumSaveTags => 'Tags speichern';

  @override
  String forumTagsLimitHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wähle bis zu $count Tags.',
      one: 'Wähle bis zu 1 Tag.',
    );
    return '$_temp0';
  }

  @override
  String get forumPinPost => 'Beitrag anheften';

  @override
  String get forumUnpinPost => 'Anheftung des Beitrags aufheben';

  @override
  String get forumMarkPostRead => 'Als gelesen markieren';

  @override
  String get forumReportPost => 'Beitrag melden';

  @override
  String get forumCopyPostLink => 'Link kopieren';

  @override
  String get forumPostGuidelines => 'Richtlinien für Beiträge';

  @override
  String get forumGuidelinesPlaceholder =>
      'Erkläre, was hier gepostet werden soll und wie.';

  @override
  String get forumPostTitle => 'Titel';

  @override
  String get forumPostMessage => 'Nachricht';

  @override
  String get forumPostMessagePlaceholder =>
      'Schreib die erste Nachricht deines Beitrags';

  @override
  String get forumPostMediaPlaceholder => 'Bildunterschrift hinzufügen';

  @override
  String get forumPostTags => 'Tags';

  @override
  String get forumPostTagsRequired => 'Tags (erforderlich)';

  @override
  String get forumPostAddMedia => 'Medien hinzufügen';

  @override
  String get forumPostAddFile => 'Datei hinzufügen';

  @override
  String get forumPostRemoveAttachment => 'Anhang entfernen';

  @override
  String get forumPostSubmit => 'Posten';

  @override
  String get forumPostTitleRequired => 'Gib deinem Beitrag einen Titel.';

  @override
  String get forumPostMediaRequired =>
      'Füge mindestens ein Bild oder Video hinzu, um hier zu posten.';

  @override
  String get forumPostContentRequired =>
      'Schreib eine Nachricht oder füge eine Datei hinzu.';

  @override
  String get forumSortLatestActivity => 'Kürzlich aktiv';

  @override
  String get forumSortCreationTime => 'Erstellungsdatum';

  @override
  String get forumLayoutList => 'Listenansicht';

  @override
  String get forumLayoutGallery => 'Galerieansicht';

  @override
  String get forumNewPostsUnread => 'Neue Beiträge als ungelesen anzeigen';

  @override
  String get forumNewPostsUnreadDescription =>
      'Diesen Kanal als ungelesen markieren, wenn jemand einen Beitrag erstellt.';

  @override
  String get forumPostSlowmode => 'Slowmode für Beiträge';

  @override
  String forumPostSlowmodeDescription(String bypassSlowmodePermissionLabel) {
    return 'Wartezeit zwischen dem Erstellen von Beiträgen. \"$bypassSlowmodePermissionLabel\" kann diese umgehen.';
  }

  @override
  String get forumMessageSlowmode => 'Slowmode für Nachrichten in Beiträgen';

  @override
  String get forumMessageSlowmodeDescription =>
      'Slowmode, der für Nachrichten in neuen Beiträgen gilt.';

  @override
  String get forumDefaultAutoArchive => 'Nach Inaktivität ausblenden';

  @override
  String get forumDefaultAutoArchiveDescription =>
      'Neue Beiträge werden nach dieser Zeit ohne Aktivität archiviert.';

  @override
  String get forumDefaultReaction => 'Standardreaktion';

  @override
  String get forumSetDefaultReaction => 'Emoji auswählen';

  @override
  String get forumChangeDefaultReaction => 'Ändern';

  @override
  String get forumRemoveDefaultReaction => 'Entfernen';

  @override
  String get forumDefaultSortOrder => 'Standard-Sortierung';

  @override
  String get forumDefaultLayout => 'Standardlayout';

  @override
  String get forumTagMatchSetting => 'Tag-Filter';

  @override
  String get forumTagMatchSome => 'Einem der ausgewählten Tags entsprechen';

  @override
  String get forumTagMatchAll => 'Allen ausgewählten Tags entsprechen';

  @override
  String get forumRequireTag => 'Tags verpflichtend';

  @override
  String get forumRequireTagDescription =>
      'Beim Erstellen eines Beitrags muss mindestens ein Tag ausgewählt werden.';

  @override
  String get forumHideMediaDownloads => 'Medien-Download-Optionen ausblenden';

  @override
  String get forumHideMediaDownloadsDescription =>
      '„Herunterladen“, „Im Browser öffnen“ und „Link kopieren“ für Bilder und Videos in Beiträgen ausblenden.';

  @override
  String forumTagsTitle(int count, int max) {
    return 'Tags ($count/$max)';
  }

  @override
  String get forumTagsDescription =>
      'Tags helfen dabei, Beiträge zu finden und zu filtern. Moderierte Tags können nur Moderatoren vergeben.';

  @override
  String get forumCreateTag => 'Tag erstellen';

  @override
  String get forumEditTag => 'Tag bearbeiten';

  @override
  String get forumSaveTag => 'Tag speichern';

  @override
  String get forumDeleteTag => 'Tag löschen';

  @override
  String get forumTagName => 'Tag-Name';

  @override
  String get forumTagEmoji => 'Emoji';

  @override
  String get forumTagRemoveEmoji => 'Emoji entfernen';

  @override
  String get forumTagModerated => 'Nur Moderatoren können ihn vergeben';

  @override
  String get forumTagModeratedDescription =>
      'Nur Mitglieder, die Threads verwalten können, können diesen Tag vergeben oder entfernen.';

  @override
  String get forumTagModeratedBadge => 'Moderiert';

  @override
  String forumPostCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Du kannst in $seconds Sekunden wieder posten.',
      one: 'Du kannst in 1 Sekunde wieder posten.',
    );
    return '$_temp0';
  }

  @override
  String get voiceP2pStartTitle => 'Im P2P-Modus starten?';

  @override
  String voiceP2pStartDescription(int maxParticipants) {
    return 'Audio und Video werden direkt zwischen den Teilnehmenden übertragen, mit geringerer Latenz. Andere Teilnehmende können deine IP-Adresse sehen. Bis zu $maxParticipants Personen können teilnehmen. Wer keine direkte Verbindung herstellen kann, kann erst teilnehmen, wenn jemand zu einem Standardanruf wechselt.';
  }

  @override
  String get voiceP2pStartConfirm => 'Im P2P-Modus starten';

  @override
  String get voiceP2pStartStandard => 'Standardanruf starten';

  @override
  String get voiceP2pJoinTitle => 'An einem P2P-Anruf teilnehmen?';

  @override
  String voiceP2pJoinDescription(int maxParticipants) {
    return 'Bei diesem Anruf verbinden sich die Teilnehmenden direkt. Andere Teilnehmende können deine IP-Adresse sehen. Bis zu $maxParticipants Personen können teilnehmen. Wenn du keine direkte Verbindung herstellen kannst, kannst du erst teilnehmen, wenn jemand zu einem Standardanruf wechselt.';
  }

  @override
  String voiceP2pPinnedJoinDescription(int maxParticipants) {
    return 'In diesem Kanal sind nur P2P-Anrufe erlaubt. Die Teilnehmenden verbinden sich direkt und können deine IP-Adresse sehen. Bis zu $maxParticipants Personen können teilnehmen. Wenn du keine direkte Verbindung herstellen kannst, kannst du nicht teilnehmen.';
  }

  @override
  String get voiceP2pJoinConfirm => 'Beitreten';

  @override
  String get voiceP2pAlwaysAgreeLabel => 'Nicht mehr fragen, immer zustimmen';

  @override
  String get voiceP2pAlwaysAgreeSettingLabel => 'P2P-Anrufen immer zustimmen';

  @override
  String get voiceP2pAlwaysAgreeSettingDescription =>
      'P2P-Anrufen ohne Nachfrage beitreten. Andere Teilnehmende können deine IP-Adresse sehen.';

  @override
  String get voiceP2pIndicatorLabel => 'P2P';

  @override
  String get voiceP2pIndicatorDescription =>
      'Direkte Verbindung. Medien sind zwischen den Teilnehmern verschlüsselt.';

  @override
  String get voiceP2pSwitchToStandard => 'Zum Standardanruf wechseln';

  @override
  String get voiceP2pSwitchToStandardDescription =>
      'Alle im Anruf wechseln zu einem Standardanruf über den Server.';

  @override
  String get voiceP2pPeerFailedDescription =>
      'Es konnte keine direkte Verbindung hergestellt werden. Verlasse den Anruf oder lass alle zu einem Standardanruf wechseln.';

  @override
  String get voiceP2pUnavailableError =>
      'P2P-Anrufe sind derzeit nicht verfügbar.';

  @override
  String get voiceP2pConsentRequiredError =>
      'Dieser Anruf ist ein P2P-Anruf und braucht deine Zustimmung zum Beitreten.';

  @override
  String get voiceChannelFullError => 'Dieser Anruf ist voll.';

  @override
  String get voiceP2pScreenShareUnavailable =>
      'Bildschirmfreigabe von diesem Gerät ist in P2P-Anrufen nicht verfügbar.';

  @override
  String get channelMenuJoinP2p => 'P2P-Anruf starten';

  @override
  String get channelSettingsRtcP2pLabel => 'Nur P2P-Anrufe';

  @override
  String channelSettingsRtcP2pDescription(int maxParticipants) {
    return 'Die Teilnehmenden verbinden sich direkt und können gegenseitig ihre IP-Adressen sehen. Alle müssen vor dem Beitreten zustimmen. Bis zu $maxParticipants Personen können teilnehmen.';
  }

  @override
  String voiceP2pPeerFailedTitle(String name) {
    return 'Keine direkte Verbindung zu $name möglich';
  }

  @override
  String get favoritesRenameCategory => 'Kategorie umbenennen';

  @override
  String get friendAcceptFailedTitle =>
      'Freundschaftsanfrage konnte nicht angenommen werden';

  @override
  String get friendAcceptUnavailable =>
      'Diese Freundschaftsanfrage ist nicht mehr verfügbar. Aktualisiere die Seite und versuche es erneut.';

  @override
  String get friendAcceptClaimToAccept =>
      'Schließe die Registrierung ab, um Freundschaftsanfragen anzunehmen.';

  @override
  String get friendAcceptFailedMessage =>
      'Freundschaftsanfrage konnte nicht angenommen werden. Bitte versuche es erneut.';

  @override
  String get friendCancelFailedTitle =>
      'Freundschaftsanfrage konnte nicht zurückgezogen werden';

  @override
  String get friendIgnoreFailedTitle =>
      'Freundschaftsanfrage konnte nicht ignoriert werden';

  @override
  String get friendIgnoreFailedMessage =>
      'Freundschaftsanfrage konnte nicht ignoriert werden. Bitte versuche es erneut.';

  @override
  String get friendRemoveFailedTitle => 'Freund konnte nicht entfernt werden';

  @override
  String get friendRemoveFailedMessage =>
      'Freund konnte nicht entfernt werden. Bitte versuche es noch einmal.';

  @override
  String get userBlockFailedTitle => 'Nutzer konnte nicht blockiert werden';

  @override
  String get userBlockSystemAccount =>
      'Dieser Account kann nicht blockiert werden.';

  @override
  String get userBlockFailedMessage =>
      'Nutzer konnte nicht blockiert werden. Versuche es noch einmal.';

  @override
  String get userUnblockFailedTitle =>
      'Blockierung des Nutzers konnte nicht aufgehoben werden';

  @override
  String get userUnblockFailedMessage =>
      'Blockierung dieses Nutzers konnte nicht aufgehoben werden. Bitte versuche es erneut.';

  @override
  String friendCancelRequestConfirmDescription(String userName) {
    return 'Freundschaftsanfrage an $userName zurückziehen?';
  }

  @override
  String get errorSomethingWentWrongTitle => 'Etwas ist schiefgelaufen';

  @override
  String get errorUnexpectedTryAgain =>
      'Es ist ein unerwarteter Fehler aufgetreten. Bitte versuche es noch einmal.';

  @override
  String get errorTwoFactorRequiredTitle =>
      'Zwei-Faktor-Authentifizierung erforderlich';

  @override
  String get errorTwoFactorRequiredMessage =>
      'Diese Community erfordert eine Zwei-Faktor-Authentifizierung für Moderationsaktionen. Richte 2FA für dein Konto ein, um fortzufahren.';

  @override
  String get errorTwoFactorRequiredSetUp => '2FA einrichten';

  @override
  String get memberRolesUpdateFailed =>
      'Die Rollen dieses Mitglieds konnten nicht aktualisiert werden. Versuche es erneut.';

  @override
  String get errorMessagingPausedTitle =>
      'Das Senden von Nachrichten ist pausiert';

  @override
  String get errorMessagingPausedMessage =>
      'Das Senden von Nachrichten ist für deinen Account pausiert. Schau in deine E-Mails, dort erfährst du, wie es mit einem kurzen Schritt weitergeht.';

  @override
  String get errorFeatureDisabledTitle => 'Funktion vorübergehend deaktiviert';

  @override
  String get errorFeatureDisabledMessage =>
      'Diese Funktion ist pausiert. Versuche es später erneut.';

  @override
  String get dmErrorStartConversationTitle =>
      'Konversation konnte nicht gestartet werden';

  @override
  String get dmErrorCannotMessageMessage =>
      'Möglicherweise akzeptiert die Person keine Nachrichten von dir, oder ihr teilt euch keine Community mehr.';

  @override
  String get dmErrorUnknownUserMessage =>
      'Dieser Benutzer existiert nicht mehr. Aktualisiere die Seite und versuche es erneut.';

  @override
  String get dmErrorClaimMessage =>
      'Du musst deinen Account beanspruchen, bevor du eine Direktnachricht starten kannst.';

  @override
  String get dmErrorVerifyEmailMessage =>
      'Du musst deine E-Mail-Adresse bestätigen, bevor du eine Direktnachricht starten kannst.';

  @override
  String get dmErrorTooManyRecipientsTitle =>
      'Diese Gruppe hat zu viele Mitglieder';

  @override
  String get dmErrorTooManyRecipientsMessage =>
      'Du hast mehr Personen hinzugefügt, als eine Gruppen-DM erlaubt. Entferne ein paar und versuche es erneut.';

  @override
  String get dmErrorMaxGroupDmsTitle =>
      'Du hast die Gruppen-DM-Grenze erreicht';

  @override
  String get dmErrorMaxGroupDmsMessage =>
      'Du oder jemand, den du hinzufügst, hat bereits die maximale Anzahl offener Gruppen-DMs erreicht. Verlasse eine und versuche es erneut.';

  @override
  String get groupDmAddFailedTitle => 'Hinzufügen zur Gruppe fehlgeschlagen';

  @override
  String get groupDmInviteFailedTitle =>
      'Einladungslink konnte nicht erstellt werden';

  @override
  String get dmCloseFailedTitle => 'DM konnte nicht geschlossen werden';

  @override
  String get groupDmLeaveFailedTitle => 'Gruppe konnte nicht verlassen werden';

  @override
  String get inviteJoinFailedTitle =>
      'Der Community konnte nicht beigetreten werden';

  @override
  String get inviteErrorPausedMessage =>
      'Admins haben Einladungen pausiert – du kannst jetzt nicht beitreten.';

  @override
  String get inviteErrorAtCapacityTitle => 'Community voll';

  @override
  String get inviteErrorAtCapacityMessage =>
      'Diese Community hat die maximale Mitgliederanzahl erreicht und nimmt zurzeit keine neuen Mitglieder auf.';

  @override
  String get inviteErrorPresenceTitle => 'Gateway-Verbindung erforderlich';

  @override
  String get inviteErrorPresenceMessage =>
      'Temporäre Einladungen erfordern eine Live-Verbindung. Überprüfe deine Verbindung und versuche es erneut.';

  @override
  String get inviteErrorBannedTitle => 'Du wurdest gebannt';

  @override
  String get inviteErrorBannedMessage =>
      'Du wurdest aus dieser Community gebannt und kannst ihr nicht beitreten.';

  @override
  String get inviteErrorIpBannedTitle => 'Deine IP-Adresse ist gebannt';

  @override
  String get inviteErrorIpBannedMessage =>
      'Deine IP-Adresse wurde in dieser Community gebannt und du kannst ihr nicht beitreten.';

  @override
  String get inviteErrorClaimTitle => 'Accountverifizierung erforderlich';

  @override
  String get inviteErrorClaimMessage =>
      'Füge deinem Account zuerst eine E-Mail-Adresse und ein Passwort hinzu.';

  @override
  String get leaveCommunityFailedTitle =>
      'Community konnte nicht verlassen werden';

  @override
  String get leaveCommunityFailedMessage =>
      'Verlassen derzeit nicht möglich. Bitte versuche es gleich noch einmal.';

  @override
  String get chatSendFailedTitle => 'Deine Nachricht wurde nicht gesendet';

  @override
  String get chatSendFailedMessage =>
      'Versuche, deine Nachricht noch einmal zu senden.';

  @override
  String get chatSendTooQuickTitle => 'Du sendest zu schnell Nachrichten';

  @override
  String get chatRateLimitedMessage =>
      'Langsamer – warte einen Moment, bevor du es erneut versuchst.';

  @override
  String get chatMatureContentTitle => 'Inhalte für Erwachsene nicht erlaubt';

  @override
  String get chatMatureContentGuildMessage =>
      'Dieser Kanal ist nicht für nicht jugendfreie Inhalte markiert. Nicht jugendfreie Inhalte können nur in Kanälen gesendet werden, die dafür markiert sind. Bitte einen Moderator, diesen Kanal bei Bedarf zu aktualisieren.';

  @override
  String chatMatureContentDmMessage(String settingsPath) {
    return 'Du oder die Person, mit der du chattest, hast dich entschieden, sensible Medien in Direktnachrichten zu blockieren. Jeder von euch kann dies in $settingsPath ändern.';
  }

  @override
  String get chatMatureContentGroupDmMessage =>
      'Diese Gruppe ist nicht für Inhalte für Erwachsene markiert. Der Gruppenbesitzer kann „Inhalte für Erwachsene“ in den Gruppeneinstellungen aktivieren, wenn alle in der Gruppe 18 Jahre oder älter sind.';

  @override
  String get chatFileTooLargeTitle => 'Datei zu groß';

  @override
  String chatFileTooLargeMessage(String maxSize) {
    return 'Eine oder mehrere Dateien, die du hochladen möchtest, überschreiten die maximale Größe von $maxSize pro Datei.';
  }

  @override
  String get chatHeavyTitle => 'Uff, ganz schön viel';

  @override
  String get chatReactionsHeavyMessage =>
      'An dieser Nachricht hängt ganz schön viel. Einige Reaktionen müssen entfernt werden, bevor du weitere hinzufügen kannst.';

  @override
  String get chatReactionTimedOut =>
      'Du kannst keine neuen Reaktionen hinzufügen, solange dein Timeout aktiv ist.';

  @override
  String chatTooManyAttachmentsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Dateien',
      one: '$count Datei',
    );
    return 'Du kannst nur $_temp0 auf einmal hochladen. Versuche es mit weniger Dateien erneut.';
  }

  @override
  String get chatEditTooQuickTitle => 'Du bearbeitest Nachrichten zu schnell';

  @override
  String get chatEditFailedMessage =>
      'Versuche, deine Nachricht noch einmal zu bearbeiten.';

  @override
  String get chatDeleteTooQuickTitle => 'Du löschst Nachrichten zu schnell';

  @override
  String get chatDeleteTooQuickMessage =>
      'Warte einen Moment, bevor du weitere Nachrichten löschst.';

  @override
  String get chatDeleteFailedTitle => 'Nachricht konnte nicht gelöscht werden';

  @override
  String get chatDeleteFailedMessage =>
      'Versuche, diese Nachricht noch einmal zu löschen.';

  @override
  String get chatAttachmentDeleteFailedTitle =>
      'Anhang konnte nicht gelöscht werden';

  @override
  String get chatAttachmentDeleteFailedMessage =>
      'Versuche noch einmal, diesen Anhang zu löschen.';

  @override
  String get chatAltTextFailedTitle =>
      'Alternativtext konnte nicht aktualisiert werden';

  @override
  String get chatAltTextUnknownMessage =>
      'Diese Nachricht existiert nicht mehr.';

  @override
  String get chatAltTextNoPermission =>
      'Du kannst diese Nachricht nicht bearbeiten.';

  @override
  String get chatAltTextUnavailable =>
      'Bearbeiten ist vorübergehend nicht verfügbar. Bitte versuche es später noch einmal.';

  @override
  String get chatAltTextFailedMessage =>
      'Alternativtext konnte nicht aktualisiert werden. Bitte versuche es erneut.';

  @override
  String get chatPinFailedTitle => 'Nachricht konnte nicht angepinnt werden';

  @override
  String get chatUnpinFailedTitle =>
      'Anheftung der Nachricht konnte nicht aufgehoben werden';

  @override
  String get chatPinFailedMessage =>
      'Es ist ein Fehler aufgetreten. Bitte versuche es später erneut.';

  @override
  String get chatPinBlockedMessage =>
      'Du kannst mit diesem Nutzer gerade nicht interagieren.';

  @override
  String get bookmarkLimitTitle => 'Lesezeichen-Limit erreicht';

  @override
  String bookmarkLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Lesezeichen',
      one: '$count Lesezeichen',
    );
    return 'Du hast $_temp0. Entferne eins, um ein weiteres hinzuzufügen.';
  }

  @override
  String get savedMediaLimitTitle =>
      'Maximale Anzahl gespeicherter Medien erreicht';

  @override
  String savedMediaLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gespeicherten Medienelementen',
      one: '$count gespeicherten Medienelement',
    );
    return 'Du hast das Limit von $_temp0 erreicht. Entferne eins, um ein weiteres hinzuzufügen.';
  }

  @override
  String get errorContentBlockedTitle => 'Inhalt blockiert';

  @override
  String get errorContentBlockedMessage =>
      'Deine Aktion konnte nicht abgeschlossen werden, da sie von unseren Sicherheitssystemen als bedenklich eingestuft wurde. Wenn du glaubst, dass dies ein Fehler ist, kontaktiere bitte den Support.';

  @override
  String get errorContentBlockedSelfHostedMessage =>
      'Deine Aktion konnte nicht abgeschlossen werden, da sie von unseren Sicherheitssystemen als bedenklich eingestuft wurde. Wenn du glaubst, dass dies ein Fehler ist, kontaktiere bitte die Administratoren dieser Instanz.';

  @override
  String get channelDeletedToast => 'Kanal gelöscht';

  @override
  String get categoryDeletedToast => 'Kategorie gelöscht';

  @override
  String get channelDeleteNoPermissionTitle => 'Du kannst dies nicht löschen';

  @override
  String get channelDeleteNoPermissionChannel =>
      'Du hast keine Berechtigung, diesen Kanal zu löschen.';

  @override
  String get channelDeleteNoPermissionCategory =>
      'Du hast keine Berechtigung, diese Kategorie zu löschen.';

  @override
  String get channelDeleteAlreadyDeletedTitle => 'Bereits gelöscht';

  @override
  String get channelDeleteAlreadyDeletedChannel =>
      'Dieser Kanal existiert nicht mehr. Er wurde möglicherweise bereits gelöscht.';

  @override
  String get channelDeleteAlreadyDeletedCategory =>
      'Diese Kategorie existiert nicht mehr. Sie wurde möglicherweise bereits gelöscht.';

  @override
  String get channelDeleteFailedChannelTitle =>
      'Kanal konnte nicht gelöscht werden';

  @override
  String get channelDeleteFailedCategoryTitle =>
      'Kategorie konnte nicht gelöscht werden';

  @override
  String get channelPermissionsUpdateFailedTitle =>
      'Kanalberechtigungen konnten nicht aktualisiert werden';

  @override
  String get channelSettingsSaveFailedTitle =>
      'Kanaleinstellungen konnten nicht gespeichert werden';

  @override
  String get emojiSlotsFullTitle => 'Keine Emoji-Slots verfügbar';

  @override
  String get stickerSlotsFullTitle => 'Keine Sticker-Slots verfügbar';

  @override
  String get emojiSomeFailedMessage =>
      'Überprüfe diese Dateien und versuche es noch einmal mit kleineren oder einfacheren Bildern.';

  @override
  String get emojiNameInvalidCharacters =>
      'Emoji-Namen dürfen nur Buchstaben, Zahlen und Unterstriche enthalten.';

  @override
  String get emojiErrorGoneTitle => 'Dieses Emoji existiert nicht mehr';

  @override
  String get emojiRenameGoneMessage =>
      'Es wurde möglicherweise gelöscht. Der Name wurde auf den vorherigen Wert zurückgesetzt.';

  @override
  String get emojiRenameNoPermissionTitle =>
      'Du kannst dieses Emoji nicht umbenennen';

  @override
  String get emojiRenameNoPermissionMessage =>
      'Du hast keine Berechtigung, dieses Emoji umzubenennen. Der Name wurde auf den vorherigen Zustand zurückgesetzt.';

  @override
  String get emojiRenameRateLimitedMessage =>
      'Bitte warte einen Moment und versuche die Umbenennung erneut.';

  @override
  String get emojiRenameFailedMessage =>
      'Der Name wurde auf den vorherigen Zustand zurückgesetzt. Bitte versuche es in Kürze erneut.';

  @override
  String get emojiDeleteGoneMessage =>
      'Es sieht so aus, als wäre es bereits gelöscht worden.';

  @override
  String get emojiDeleteNoPermissionTitle =>
      'Du kannst dieses Emoji nicht löschen';

  @override
  String get emojiDeleteNoPermissionMessage =>
      'Du hast keine Berechtigung, dieses Emoji zu löschen.';

  @override
  String get emojiDeleteRateLimitedMessage =>
      'Bitte warte einen Moment und versuche dann erneut, es zu löschen.';

  @override
  String get stickerTooLargeTitle => 'Sticker ist zu groß';

  @override
  String stickerTooLargeMessage(String maxSize) {
    return 'Der Upload-Dienst hat diesen Sticker abgelehnt, da er größer als $maxSize ist. Versuche es mit einer kleineren Datei, einem einfacheren Bild oder einer kürzeren Animation.';
  }

  @override
  String get stickerCreateFailedMessage =>
      'Beim Vorbereiten dieses Stickers ist ein Fehler aufgetreten. Versuche es mit einer anderen Datei oder versuche es später noch einmal.';

  @override
  String get stickerUpdateFailedTitle =>
      'Dieser Sticker konnte nicht aktualisiert werden';

  @override
  String get moderationTimeoutFailed =>
      'Timeout für das Mitglied konnte nicht verhängt werden. Bitte versuche es erneut.';

  @override
  String get moderationRemoveTimeoutFailed =>
      'Timeout konnte nicht aufgehoben werden. Bitte versuche es noch einmal.';

  @override
  String get moderationKickFailed =>
      'Mitglied konnte nicht entfernt werden. Bitte versuche es noch einmal.';

  @override
  String get moderationBanFailed =>
      'Mitglied konnte nicht gebannt werden. Bitte versuche es noch einmal.';

  @override
  String get transferOwnershipFailedTitle =>
      'Übertragung der Eigentumsrechte fehlgeschlagen';

  @override
  String transferOwnershipFailedMessage(String username) {
    return 'Die Eigentümerschaft konnte gerade nicht an $username übertragen werden.';
  }

  @override
  String get revokeBanFailedTitle => 'Ban konnte nicht aufgehoben werden';

  @override
  String get voiceModerationNoPermissionTitle => 'Das kannst du nicht tun';

  @override
  String get voiceModerationNoPermissionMessage =>
      'Du hast keine Berechtigung, dies für dieses Mitglied zu tun.';

  @override
  String get voiceModerationLeftTitle => 'Die Person hat den Anruf verlassen';

  @override
  String get voiceModerationLeftMessage =>
      'Dieses Mitglied ist nicht mehr mit dem Sprachkanal verbunden.';

  @override
  String get voiceModerationUnknownMemberTitle => 'Mitglied nicht gefunden';

  @override
  String get voiceModerationUnknownMemberMessage =>
      'Dieses Mitglied ist nicht mehr in der Community. Aktualisiere die Seite und versuche es erneut.';

  @override
  String get voiceJoinTimedOut =>
      'Du kannst nicht beitreten, solange dein Timeout aktiv ist.';

  @override
  String get voiceJoinClaimAccount =>
      'Beanspruche deinen Account, um diesem Sprachkanal beizutreten.';

  @override
  String get voiceJoinClaimAccountDirectCall =>
      'Beanspruche deinen Account, um 1:1-Anrufe zu starten oder daran teilzunehmen.';

  @override
  String get voiceJoinUserLimit =>
      'Dieser Sprachkanal hat sein Nutzerlimit erreicht. Versuche es später erneut oder tritt einem anderen Kanal bei.';

  @override
  String get voiceJoinConnectionLimit =>
      'Du hast die Verbindungsgrenze dieses Sprachkanals erreicht.';

  @override
  String get voiceJoinChannelUnavailable =>
      'Dieser Sprachkanal ist nicht mehr verfügbar.';

  @override
  String get avatarUploadFailedTitle =>
      'Avatar konnte nicht hochgeladen werden';

  @override
  String get bannerUploadFailedTitle =>
      'Banner konnte nicht hochgeladen werden';

  @override
  String get animatedImageUseStatic =>
      'Lade stattdessen ein statisches Bild hoch.';

  @override
  String get passkeyDeleteFailedTitle => 'Passkey konnte nicht gelöscht werden';

  @override
  String get premiumPaymentsUnavailableTitle =>
      'Zahlungen sind nicht verfügbar';

  @override
  String get premiumPaymentsUnavailableMessage =>
      'Zahlungen sind vorübergehend nicht verfügbar. Bitte versuche es gleich erneut.';

  @override
  String get premiumNoSubscriptionTitle => 'Kein aktives Abo';

  @override
  String get premiumNoSubscriptionMessage =>
      'Wir konnten kein aktives Abo für diesen Account finden. Aktualisiere die Seite und versuche es erneut.';

  @override
  String get premiumAlreadyCancelingTitle => 'Kündigung bereits geplant';

  @override
  String get premiumAlreadyCancelingMessage =>
      'Dein Abo ist bereits so eingestellt, dass es am Ende deines Abrechnungszeitraums gekündigt wird.';

  @override
  String get premiumNotCancelingTitle => 'Abo wird nicht gekündigt';

  @override
  String get premiumNotCancelingMessage =>
      'Dein Abo ist nicht zur Kündigung vorgemerkt, daher gibt es nichts zu reaktivieren.';

  @override
  String get premiumCancelFailedTitle => 'Abo konnte nicht gekündigt werden';

  @override
  String get premiumCancelFailedMessage =>
      'Beim Kündigen deines Abonnements ist ein Fehler aufgetreten. Bitte versuche es gleich noch einmal.';

  @override
  String get premiumReactivateFailedTitle =>
      'Abonnement konnte nicht reaktiviert werden';

  @override
  String get premiumReactivateFailedMessage =>
      'Beim Reaktivieren deines Abonnements ist ein Fehler aufgetreten. Bitte versuche es in Kürze erneut.';

  @override
  String get premiumRefundConfirmTitle => 'Deinen letzten Kauf erstatten?';

  @override
  String get premiumRefundConfirmBody =>
      'Dadurch wird deine letzte Rechnung erstattet und ein damit verbundenes Abo gekündigt. Du kannst 30 Tage lang keine weitere Rückerstattung selbst anfordern.';

  @override
  String get premiumRefundConfirm => 'Kauf erstatten';

  @override
  String get premiumRefundIssuedToast =>
      'Rückerstattung veranlasst. Es kann einige Werktage dauern, bis sie angezeigt wird.';

  @override
  String get premiumRefundOutsideWindowTitle =>
      'Außerhalb des Rückerstattungszeitraums';

  @override
  String get premiumRefundOutsideWindowMessage =>
      'Dein jüngster Kauf liegt nicht mehr innerhalb des Rückerstattungszeitraums. Kontaktiere den Support bei Abrechnungsproblemen.';

  @override
  String get premiumRefundCooldownTitle =>
      'Du hast vor Kurzem eine Rückerstattung vorgenommen';

  @override
  String get premiumRefundCooldownMessage =>
      'Du hast vor Kurzem bereits selbst eine Rückerstattung angefordert. Sobald die Wartezeit vorbei ist, kannst du eine weitere anfordern.';

  @override
  String get premiumRefundNothingTitle => 'Nichts zu erstatten';

  @override
  String get premiumRefundNothingMessage =>
      'Wir konnten auf diesem Account keinen kürzlich getätigten Kauf finden, der erstattet werden könnte.';

  @override
  String get premiumRefundFailedTitle => 'Kauf konnte nicht erstattet werden';

  @override
  String get premiumRefundFailedMessage =>
      'Bei der Rückerstattung ist ein Fehler aufgetreten. Kontaktiere den Support, falls dies weiterhin passiert.';

  @override
  String get premiumVerifyEmailTitle =>
      'Verifiziere zuerst deine E-Mail-Adresse';

  @override
  String premiumVerifyEmailBody(String productName) {
    return 'Du musst deine E-Mail-Adresse bestätigen, bevor du $productName kaufen kannst.';
  }

  @override
  String get premiumCheckoutBlockedTitle => 'Kaufabwicklung nicht verfügbar';

  @override
  String premiumCheckoutBlockedBody(String supportEmail) {
    return 'Käufe sind für diesen Account gesperrt. Wenn du Hilfe benötigst, wende dich an $supportEmail.';
  }

  @override
  String get premiumCheckoutBlockedBodySelfHosted =>
      'Käufe sind für diesen Account gesperrt.';

  @override
  String splashGatewayUnreachable(String domain) {
    return 'Keine Verbindung zu $domain. Prüfe deine Internetverbindung und versuche es erneut.';
  }

  @override
  String get appLockSettingTitle => 'App-Sperre';

  @override
  String get appLockConfigure => 'Einrichten';

  @override
  String get appLockSettingDescription =>
      'OpenPak fragt nach deiner PIN, nachdem die App für die gewählte Zeit im Hintergrund war. Die App-Sperre gilt für alle Konten auf diesem Gerät.';

  @override
  String get appLockTimeoutLabel => 'Sperren nach';

  @override
  String get appLockTimeoutImmediately => 'Sofort';

  @override
  String get appLockTimeoutThirtySeconds => '30 Sekunden';

  @override
  String get appLockTimeoutOneMinute => '1 Minute';

  @override
  String get appLockTimeoutFiveMinutes => '5 Minuten';

  @override
  String get appLockTimeoutFifteenMinutes => '15 Minuten';

  @override
  String get appLockTimeoutOneHour => '1 Stunde';

  @override
  String get appLockTurnOff => 'App-Sperre ausschalten';

  @override
  String get appLockTurnOffConfirmTitle => 'App-Sperre ausschalten?';

  @override
  String get appLockTurnOffConfirmBody =>
      'OpenPak öffnet sich dann ohne nach deiner PIN zu fragen.';

  @override
  String get appLockEnterCurrentPinTitle => 'PIN eingeben';

  @override
  String appLockEnterCurrentPinSubtitle(int digits) {
    return 'Gib deine aktuelle $digits-stellige PIN ein, um fortzufahren.';
  }

  @override
  String get appLockSetPinTitle => 'PIN festlegen';

  @override
  String appLockCreatePinSubtitle(int digits) {
    return 'Wähle eine $digits-stellige PIN.';
  }

  @override
  String get appLockConfirmPinSubtitle =>
      'Gib die PIN zur Bestätigung erneut ein';

  @override
  String get appLockPinMismatch =>
      'Die PINs stimmen nicht überein. Versuche es erneut.';

  @override
  String get appLockTooManyAttemptsShort =>
      'Zu viele Versuche. Warte kurz, bevor du es erneut versuchst.';

  @override
  String get appLockUnlockTitle => 'OpenPak entsperren';

  @override
  String appLockUnlockSubtitlePin(int digits) {
    return 'Gib deine $digits-stellige PIN ein';
  }

  @override
  String appLockCooldownMessage(String time) {
    return 'Zu viele Versuche. Versuche es in $time erneut.';
  }

  @override
  String get appLockWrongPin => 'Falsche PIN';

  @override
  String get appLockForgotPin => 'PIN vergessen? Abmelden';

  @override
  String get appLockSignOutConfirmTitle =>
      'Abmelden und App-Sperre ausschalten?';

  @override
  String get appLockSignOutConfirmBody =>
      'Alle Konten auf diesem Gerät werden abgemeldet und die App-Sperre wird ausgeschaltet.';

  @override
  String get appLockBiometricReason => 'OpenPak entsperren';

  @override
  String get appLockPinFieldLabel => 'PIN';

  @override
  String get appLockBiometricFailed =>
      'Das hat nicht gepasst. Versuche es erneut.';

  @override
  String get appLockBiometricFaceId => 'Face ID';

  @override
  String get appLockBiometricFaceUnlock => 'Gesichtserkennung';

  @override
  String get appLockBiometricFingerprint => 'Fingerabdruck';

  @override
  String get appLockBiometricTouchId => 'Touch ID';

  @override
  String get appLockBiometricGeneric => 'Biometrie';

  @override
  String appLockUseBiometric(String method) {
    return '$method verwenden';
  }

  @override
  String appLockUnlockSubtitleWithBiometric(String method) {
    return 'Verwende $method oder gib deine PIN ein';
  }

  @override
  String appLockBiometricSwitchLabel(String method) {
    return 'Mit $method entsperren';
  }

  @override
  String get appLockSetPinButton => 'PIN festlegen';

  @override
  String get appLockChangePinButton => 'PIN ändern';

  @override
  String get appLockRowDescription =>
      'Zum Öffnen von OpenPak eine PIN verlangen';

  @override
  String appLockRowDescriptionEnabled(String duration) {
    return 'An. Sperrt nach $duration im Hintergrund.';
  }

  @override
  String get appLockRowDescriptionEnabledImmediately =>
      'An. Sperrt sofort, wenn du OpenPak verlässt.';

  @override
  String appLockRowDescriptionWithBiometric(String method) {
    return 'Zum Öffnen von OpenPak eine PIN oder $method verlangen';
  }

  @override
  String get appLockBiometricSwitchHint => 'Deine PIN funktioniert weiterhin';

  @override
  String appLockBiometricEither(String first, String second) {
    return '$first oder $second';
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
  String get oxygenUpdateAvailable => 'Update verfügbar';

  @override
  String get oxygenUpdating => 'Wird aktualisiert…';

  @override
  String oxygenUpdatingProgress(int percent) {
    return 'Wird aktualisiert… $percent%';
  }

  @override
  String get desktopDownloadsView => 'Downloads anzeigen';

  @override
  String desktopDownloadsViewActive(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Downloads laufen',
      one: '$countString Download läuft',
    );
    return 'Downloads anzeigen. $_temp0';
  }

  @override
  String get desktopDownloadsTitle => 'Downloads';

  @override
  String get desktopDownloadsClear => 'Liste leeren';

  @override
  String get desktopDownloadsShowInFolder => 'Im Ordner anzeigen';

  @override
  String get desktopDownloadsCancel => 'Download abbrechen';

  @override
  String get desktopDownloadsRemove => 'Aus Liste entfernen';

  @override
  String get desktopDownloadsCompleted => 'Abgeschlossen';

  @override
  String get desktopDownloadsCancelled =>
      'Abgebrochen. Die unvollständige Datei wurde gelöscht.';

  @override
  String get desktopDownloadsFileMissing =>
      'Die Datei wurde verschoben oder gelöscht.';

  @override
  String get desktopDownloadsFailed => 'Fehlgeschlagen';

  @override
  String get desktopDownloadsStarting => 'Wird gestartet';

  @override
  String desktopDownloadsProgress(String progress, String total) {
    return '$progress von $total';
  }

  @override
  String get desktopDownloadCompleteToast => 'Download abgeschlossen';

  @override
  String desktopTrayShow(String productName) {
    return '$productName anzeigen';
  }

  @override
  String desktopTrayHide(String productName) {
    return '$productName ausblenden';
  }

  @override
  String desktopBadgeUnreadMessages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Ungelesene Nachrichten: $countString';
  }

  @override
  String get desktopTrayOpenSettings => 'Einstellungen öffnen';

  @override
  String get desktopTrayStatus => 'Status';

  @override
  String get desktopTrayAccounts => 'Konten';

  @override
  String get desktopTrayMuteMic => 'Mikrofon stummschalten';

  @override
  String get desktopTrayUnmuteMic => 'Mikrofon aktivieren';

  @override
  String get desktopTrayDeafen => 'Ton ausschalten';

  @override
  String get desktopTrayUndeafen => 'Ton einschalten';

  @override
  String desktopTrayDisconnectFrom(String channel) {
    return 'Von $channel trennen';
  }

  @override
  String get desktopTrayDisconnectVoice => 'Sprachverbindung trennen';

  @override
  String get desktopTrayCheckForUpdates => 'Nach Updates suchen';

  @override
  String desktopTrayUpdateNow(String productName) {
    return '$productName jetzt aktualisieren';
  }

  @override
  String get desktopTrayCopyBuildInfo => 'Build-Infos kopieren';

  @override
  String desktopTrayRestart(String productName) {
    return '$productName neu starten';
  }

  @override
  String desktopTrayQuit(String productName) {
    return '$productName beenden';
  }

  @override
  String get userSettingsNavDesktop => 'Desktop';

  @override
  String get desktopSettingsWindowSectionTitle => 'Desktop-Fenster';

  @override
  String get desktopSettingsShowTrayIcon => 'Symbol im Infobereich anzeigen';

  @override
  String get desktopSettingsShowMenuBarIcon =>
      'Symbol in der Menüleiste anzeigen';

  @override
  String get desktopSettingsMinimizeToTray => 'In den Infobereich minimieren';

  @override
  String get desktopSettingsMinimizeToMenuBar => 'In die Menüleiste minimieren';

  @override
  String get desktopSettingsCloseToTray => 'In den Infobereich schließen';

  @override
  String get desktopSettingsCloseToMenuBar => 'In die Menüleiste schließen';

  @override
  String get desktopSettingsLaunchAtLogin => 'Bei Anmeldung starten';

  @override
  String get desktopSettingsStartMinimized => 'Minimiert starten';

  @override
  String get desktopSettingsStartMinimizedTrayDescription =>
      'Beim Start nach der Anmeldung im Infobereich statt als Fenster öffnen';

  @override
  String get desktopSettingsStartMinimizedMenuBarDescription =>
      'Beim Start nach der Anmeldung in der Menüleiste statt als Fenster öffnen';

  @override
  String get desktopSettingsRememberWindowState =>
      'Fenstergröße und -position merken';

  @override
  String get desktopSettingsColoredTrayIcon =>
      'Farbiges Infobereich-Symbol verwenden';

  @override
  String get desktopSettingsColoredTrayIconDescription =>
      'Das vollfarbige Symbol statt eines einfarbigen Symbols passend zur Taskleiste anzeigen.';

  @override
  String get desktopSettingsUnreadLauncherBadge =>
      'App-Symbol bei ungelesenen Nachrichten markieren';

  @override
  String get desktopSettingsUnreadLauncherBadgeDescription =>
      'Linux-Taskleisten können nur eine Zahl anzeigen, daher werden ungelesene Nachrichten ohne Erwähnungen als 1 angezeigt. Erwähnungen zeigen immer ihre genaue Anzahl.';

  @override
  String get desktopSettingsDarkTaskbarBadge =>
      'Dunkles Taskleisten-Badge verwenden';

  @override
  String get desktopSettingsDarkTaskbarBadgeDescription =>
      'Das Badge für ungelesene Nachrichten auf dem Taskleisten-Symbol dunkelgrau statt rot darstellen.';

  @override
  String get desktopSettingsUseNativeTitleBar => 'Native Titelleiste verwenden';

  @override
  String get desktopSettingsRestartRequiredDescription =>
      'Wird nach einem Neustart der App wirksam.';

  @override
  String get desktopSettingsTrayIconColorTitle =>
      'Farbe des Infobereich-Symbols';

  @override
  String get desktopSettingsTrayIconColorColoredNotice =>
      'Deaktiviere das farbige Infobereich-Symbol, um hier eine Farbe zu wählen.';

  @override
  String get desktopSettingsTrayIconColorAuto => 'An Taskleiste anpassen';

  @override
  String get desktopSettingsTrayIconColorAutoDescription =>
      'Wählt Weiß oder Schwarz passend zur Farbe deiner Taskleiste oder Leiste.';

  @override
  String get desktopSettingsTrayIconColorWhite => 'Weiß';

  @override
  String get desktopSettingsTrayIconColorBlack => 'Schwarz';

  @override
  String get desktopBadgeUnreadMessagesNoCount => 'Ungelesene Nachrichten';

  @override
  String get notificationsInAppLabel => 'In-App-Benachrichtigungen anzeigen';

  @override
  String get notificationsInAppDescription =>
      'Zeigt oben in der App ein Banner an, wenn während der Nutzung eine neue Nachricht eingeht.';

  @override
  String get inAppNotificationSemanticsHint =>
      'Zum Öffnen doppeltippen. Nach links wischen für die nächste Benachrichtigung.';

  @override
  String get notificationsUnreadMessageBadgeLabel =>
      'Badge für ungelesene Nachrichten aktivieren';

  @override
  String get keybindActionPushToTalk => 'Push-to-Talk';

  @override
  String get keybindActionPushToMute => 'Push-to-Mute';

  @override
  String get keybindActionToggleVoiceActivity =>
      'Sprachaktivierung / Push-to-Talk umschalten';

  @override
  String get keybindRecorderSemanticLabel => 'Tastenkombination aufzeichnen';

  @override
  String get keybindRecorderRecording =>
      'Tastenkombination oder Maustaste drücken…';

  @override
  String get keybindRecorderUnassigned => 'Nicht zugewiesen';

  @override
  String get keybindMouseButtonLeft => 'Linke Maustaste';

  @override
  String get keybindMouseButtonMiddle => 'Mittlere Maustaste';

  @override
  String get keybindMouseButtonRight => 'Rechte Maustaste';

  @override
  String get keybindMouseButtonBack => 'Zurück-Maustaste';

  @override
  String get keybindMouseButtonForward => 'Vorwärts-Maustaste';

  @override
  String keybindMouseButtonNumber(int button) {
    return 'Maustaste $button';
  }

  @override
  String get keybindsCustomSectionTitle => 'Eigene Tastenkombinationen';

  @override
  String get keybindsCustomSectionDescription =>
      'Füge eigene Tastenkombinationen hinzu. Eine eigene Tastenkombination ersetzt das integrierte Kürzel für dieselbe Aktion.';

  @override
  String get keybindsAddKeybind => 'Tastenkombination hinzufügen';

  @override
  String get keybindsRemoveKeybind => 'Tastenkombination entfernen';

  @override
  String get keybindsChooseAction => 'Aktion auswählen';

  @override
  String get keybindsDisableBuiltinLabel =>
      'Integrierte Tastenkürzel deaktivieren';

  @override
  String get keybindsDisableBuiltinDescription =>
      'Es funktionieren nur deine eigenen Tastenkombinationen.';

  @override
  String get keybindsSyncAcrossDevicesLabel =>
      'Tastenkombinationen geräteübergreifend synchronisieren';

  @override
  String get keybindsSyncAcrossDevicesDescription =>
      'Dieselben eigenen Tastenkombinationen und Push-to-Talk-Einstellungen auf allen Geräten verwenden, die mit diesem Konto angemeldet sind.';

  @override
  String get audioAndVideoInputModeTitle => 'Eingabemodus';

  @override
  String get audioAndVideoPushToTalkLabel => 'Push-to-Talk';

  @override
  String get audioAndVideoPushToTalkDescription =>
      'Dein Mikrofon überträgt nur, solange du die Push-to-Talk-Taste gedrückt hältst und die App fokussiert ist.';

  @override
  String get audioAndVideoPushToTalkKeybindLabel => 'Push-to-Talk-Taste';

  @override
  String get audioAndVideoReleaseDelayLabel => 'Nachlaufzeit';

  @override
  String get audioAndVideoReleaseDelayDescription =>
      'Wie lange dein Mikrofon nach dem Loslassen der Taste noch aktiv bleibt.';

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
      'Aktivitätsschwelle automatisch festlegen';

  @override
  String get audioAndVideoAutoActivityThresholdDescription =>
      'Ausschalten, um selbst festzulegen, wie laut du sein musst, bevor dein Mikrofon überträgt.';

  @override
  String get audioAndVideoActivityThresholdLabel => 'Aktivitätsschwelle';

  @override
  String get audioAndVideoActivityThresholdDescription =>
      'Dein Mikrofon überträgt, wenn dein Eingangspegel über diesem Wert liegt. Nutze den Mikrofontest, um deinen Pegel zu prüfen.';

  @override
  String get audioAndVideoShowConnectionIdsLabel => 'Verbindungs-IDs anzeigen';

  @override
  String get audioAndVideoShowConnectionIdsDescription =>
      'Zeigt die Verbindungs-ID im Sprachverbindungs-Panel an – hilfreich beim Melden von Anrufproblemen.';

  @override
  String get advancedSettingDisableScreenSharePipLabel =>
      'Bild-in-Bild-Fenster für Bildschirmfreigaben deaktivieren';

  @override
  String get advancedSettingScreenShareAv1OptInLabel =>
      'AV1-Bildschirmfreigabe erlauben';

  @override
  String get advancedSettingScreenShareHevcOptInLabel =>
      'H.265-(HEVC-)Bildschirmfreigabe erlauben';

  @override
  String get advancedSettingScreenShareOptInDescription =>
      'Standardmäßig deaktiviert, da dies bei Zuschauern zu Kompatibilitätsproblemen führen kann.';

  @override
  String get entranceSoundSectionTitle => 'Beitrittston';

  @override
  String get entranceSoundSectionDescription =>
      'Spielt einen kurzen Ton für alle ab, wenn du einem Sprachkanal beitrittst.';

  @override
  String get entranceSoundUnavailable =>
      'Benutzerdefinierte Beitrittstöne sind für dein Konto nicht verfügbar.';

  @override
  String get entranceSoundLoadFailed =>
      'Deine Beitrittstöne konnten nicht geladen werden.';

  @override
  String get entranceSoundUploadFailed =>
      'Dieser Ton konnte nicht hochgeladen werden. Verwende einen MP3-, OGG-, M4A- oder WAV-Clip mit bis zu 5,2 Sekunden.';

  @override
  String get entranceSoundUpdateFailed =>
      'Dein Beitrittston konnte nicht aktualisiert werden.';

  @override
  String get entranceSoundTooLarge => 'Diese Datei ist größer als 1 MB.';

  @override
  String get entranceSoundAppliesTo => 'Gilt für';

  @override
  String get entranceSoundScopeGlobal => 'Alle Communities und DMs';

  @override
  String get entranceSoundScopeGlobalDescription =>
      'Wird standardmäßig verwendet, sofern kein Community- oder DM-Ton ihn überschreibt.';

  @override
  String get entranceSoundScopeGuilds => 'Alle Communities';

  @override
  String get entranceSoundScopeGuildsDescription =>
      'Wird in Communities verwendet, die keinen eigenen Ton haben.';

  @override
  String get entranceSoundScopeDms => 'Direktnachrichten';

  @override
  String get entranceSoundScopeDmsDescription =>
      'Wird für alle Direktnachrichten-Anrufe verwendet.';

  @override
  String get entranceSoundScopeGuildDescription =>
      'Wird nur in dieser Community verwendet.';

  @override
  String get entranceSoundNone => 'Kein Ton';

  @override
  String entranceSoundDuration(String seconds) {
    return '$seconds s';
  }

  @override
  String get entranceSoundPreview => 'Ton abspielen';

  @override
  String get entranceSoundDelete => 'Aus Bibliothek löschen';

  @override
  String get entranceSoundUpload => 'Neu hochladen';

  @override
  String entranceSoundLibraryCount(int count, int max) {
    return 'Bibliothek: $count von $max';
  }

  @override
  String get streamerModeSectionTitle => 'Streamer-Modus';

  @override
  String get streamerModeSectionDescription =>
      'Blende persönliche Daten aus und schalte Benachrichtigungen stumm, während du streamst oder deinen Bildschirm teilst.';

  @override
  String get streamerModeEnableLabel => 'Streamer-Modus aktivieren';

  @override
  String get streamerModeAutoEnableLabel =>
      'Streamer-Modus automatisch aktivieren';

  @override
  String get streamerModeAutoEnableDescription =>
      'Wird automatisch aktiviert, wenn OBS oder XSplit läuft.';

  @override
  String get streamerModeHidePersonalLabel =>
      'Persönliche Informationen ausblenden';

  @override
  String get streamerModeHidePersonalDescription =>
      'Blendet deine E-Mail-Adresse, Profilverknüpfungen und Notizen aus.';

  @override
  String get streamerModeHideInviteLinksLabel => 'Einladungslinks ausblenden';

  @override
  String get streamerModeHideInviteLinksDescription =>
      'Einladungslinks werden ausgeblendet, können aber weiterhin kopiert werden.';

  @override
  String get streamerModeDisableSoundsLabel => 'Alle Soundeffekte deaktivieren';

  @override
  String get streamerModeDisableNotificationsLabel =>
      'Benachrichtigungen deaktivieren';

  @override
  String get streamerModeNagbarMessage =>
      'Streamer-Modus ist aktiv. Persönliche Daten sind ausgeblendet.';

  @override
  String get streamerModeNagbarDisable => 'Ausschalten';

  @override
  String get languageAndTimeRegionalFormatTitle => 'Regionales Format';

  @override
  String get languageAndTimeRegionalFormatDescription =>
      'Datum, Uhrzeit und Zahlen folgen diesem Format. Preise bleiben in der Währung deines Abrechnungslandes.';

  @override
  String get languageAndTimeRegionalFormatSearch => 'Formate suchen…';

  @override
  String get languageAndTimeRegionalFormatSameAsLanguage => 'Wie Sprache';

  @override
  String get languageAndTimeRegionalFormatSystem => 'Systemformat';

  @override
  String get languageAndTimeDateFormatTitle => 'Datumsformat';

  @override
  String get languageAndTimeDateFormatAuto => 'Automatisch';

  @override
  String get languageAndTimeDateFormatIso => 'ISO 8601';

  @override
  String get languageAndTimeDateFormatDayFirst => 'Tag zuerst';

  @override
  String get languageAndTimeDateFormatMonthFirst => 'Monat zuerst';

  @override
  String get languageAndTimeFormatSyncFailed =>
      'Dein Format konnte nicht gespeichert werden. Versuche es erneut.';

  @override
  String get advancedSettingSequentialFileSendLabel =>
      'Dateinachrichten der Reihe nach senden';

  @override
  String get advancedSettingSequentialFileSendDescription =>
      'Wartet, bis frühere Uploads abgeschlossen sind, damit Nachrichten mit Dateien in der gesendeten Reihenfolge ankommen.';

  @override
  String get advancedSettingKeepAttachmentsOnEmptyEditLabel =>
      'Anhänge beim Leeren einer Bearbeitung behalten';

  @override
  String get advancedSettingKeepAttachmentsOnEmptyEditDescription =>
      'Beim Speichern einer Bearbeitung ohne Text bleiben die Anhänge erhalten, statt dass nichts passiert.';

  @override
  String get advancedSettingDoubleClickActionsLabel =>
      'Nachricht doppelklicken zum Bearbeiten oder Antworten';

  @override
  String get advancedSettingDoubleClickActionsDescription =>
      'Doppelklicke auf deine eigene Nachricht zum Bearbeiten oder auf eine fremde Nachricht zum Antworten.';

  @override
  String get messagesMediaConvertEmoticonsLabel =>
      'Emoticons in Emojis umwandeln';

  @override
  String get messagesMediaConvertEmoticonsDescription =>
      'Wandelt Text wie :) beim Senden einer Nachricht in 🙂 um.';

  @override
  String get languageAndTimeSpellcheckTitle => 'Rechtschreibprüfung';

  @override
  String get languageAndTimeSpellcheckLabel => 'Rechtschreibprüfung aktivieren';

  @override
  String get languageAndTimeSpellcheckDescription =>
      'Unterstreicht falsch geschriebene Wörter beim Tippen von Nachrichten.';

  @override
  String get securityPasskeyTwoFactorLabel =>
      'Passkey als zweiten Faktor verlangen';

  @override
  String get securityPasskeyTwoFactorDescription =>
      'Fragt bei der Anmeldung nach deinem Passwort zusätzlich nach einem Passkey.';

  @override
  String get securityPasskeyTwoFactorFailed =>
      'Passkey-Zwei-Faktor-Authentifizierung konnte nicht aktualisiert werden.';

  @override
  String get advancedSettingShowHelpButtonLabel =>
      'Hilfecenter-Schaltfläche anzeigen';

  @override
  String get advancedSettingShowHelpButtonDescription =>
      'Zeigt die Fragezeichen-Schaltfläche unten in der Community-Liste an.';

  @override
  String get advancedSettingsCategoryExperimental => 'Experimentell';

  @override
  String get advancedSettingHideBlockedMessagesLabel =>
      'Nachrichten blockierter Nutzer ausblenden';

  @override
  String get advancedSettingHideBlockedMessagesDescription =>
      'Blockierte Nachrichten werden aus dem Chat entfernt, statt als eingeklappte Zeile zu erscheinen.';

  @override
  String get accessibilityAnimateGifPickerLabel =>
      'GIFs in der GIF-Auswahl abspielen';

  @override
  String get guildVanityUrlTitle => 'Benutzerdefinierte URL';

  @override
  String get guildVanityUrlDescription =>
      'Gib deiner Community einen eigenen Einladungslink. Lass das Feld leer, um ihn zu entfernen.';

  @override
  String get guildVanityUrlHint => 'deine-community';

  @override
  String get guildVanityUrlSave => 'Speichern';

  @override
  String guildVanityUrlUses(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Nutzungen',
      one: '1 Nutzung',
    );
    return '$_temp0';
  }

  @override
  String get guildVanityUrlSaved => 'Benutzerdefinierte URL gespeichert.';

  @override
  String get guildVanityUrlRemoved =>
      'Deine benutzerdefinierte URL wurde entfernt.';

  @override
  String get guildVanityUrlSaveFailed =>
      'Benutzerdefinierte URL konnte nicht gespeichert werden. Sie ist möglicherweise bereits vergeben.';

  @override
  String get guildVanityUrlLoadFailed =>
      'Benutzerdefinierte URL konnte nicht geladen werden. Versuche es erneut.';

  @override
  String get guildVanityUrlTooShort =>
      'Die benutzerdefinierte URL muss mindestens 2 Zeichen lang sein.';

  @override
  String get guildVanityUrlTooLong =>
      'Die benutzerdefinierte URL darf höchstens 32 Zeichen lang sein.';

  @override
  String get guildVanityUrlInvalidCharacters =>
      'Die benutzerdefinierte URL darf nur Buchstaben, Ziffern und Bindestriche dazwischen enthalten.';

  @override
  String get operatorPassWallTitle => 'Operators-Wand';

  @override
  String get operatorPassWallShowMeLabel => 'Mich an der Wand anzeigen';

  @override
  String get operatorPassWallSendChangesLabel =>
      'Profiländerungen an die Wand senden';

  @override
  String get operatorPassWallReleaseListLabel =>
      'Meinen Namen zur jährlichen Operators-Liste hinzufügen';

  @override
  String get operatorPassWallReleaseListDescription =>
      'Jede jährliche Liste erscheint in den Versionshinweisen einer OpenPak-Version und in einer Datei im Quellcode. Frühere Versionen und Kopien anderer lassen sich nicht zurückrufen.';

  @override
  String get operatorPassLabsTitle => 'OpenPak Labs';

  @override
  String get operatorPassLabsDescription =>
      'Dein Pass schaltet #operators in OpenPak Labs frei, wo du dich über Self-Hosting, Bots und die API austauschen kannst.';

  @override
  String get operatorPassShowOperatorsLabel => '#operators anzeigen';

  @override
  String get operatorPassShowOperatorsDescription =>
      'Wenn du dies ausschaltest, verlierst du den Zugriff auf #operators, bis du es wieder einschaltest.';

  @override
  String get operatorPassGreetingLabel =>
      'Mich in #operators willkommen heißen';

  @override
  String get operatorPassGreetingDescription =>
      'Wir begrüßen dich einmalig namentlich in #operators, kurz nachdem dein Pass zugestellt wurde oder du dies aktivierst.';

  @override
  String get operatorPassUpdateFailed =>
      'Deine Operator-Pass-Einstellungen konnten nicht aktualisiert werden.';

  @override
  String get macPermissionMicrophone => 'Mikrofon';

  @override
  String get macPermissionCamera => 'Kamera';

  @override
  String get macPermissionScreenRecording => 'Bildschirmaufnahme';

  @override
  String get macPermissionInputMonitoring => 'Eingabeüberwachung';

  @override
  String get macPermissionMicrophonePurpose =>
      'Damit andere dich in Anrufen hören können.';

  @override
  String get macPermissionCameraPurpose =>
      'Damit andere dich im Video sehen können.';

  @override
  String get macPermissionScreenRecordingPurpose =>
      'Damit du deinen Bildschirm oder ein Fenster teilen kannst.';

  @override
  String get macPermissionInputMonitoringPurpose =>
      'Damit Push-to-Talk und Tastenkombinationen auch in anderen Apps funktionieren.';

  @override
  String get macPermissionAllow => 'Erlauben';

  @override
  String get macPermissionOpenSystemSettings => 'Systemeinstellungen öffnen';

  @override
  String macPermissionQuitPromptAdvice(String productName) {
    return 'Wenn macOS fragt, ob $productName beendet und erneut geöffnet werden soll, wähle Später.';
  }

  @override
  String get macPermissionAllowed => 'Erlaubt';

  @override
  String get macPermissionNotAllowed => 'Nicht erlaubt';

  @override
  String get macPermissionNotNow => 'Nicht jetzt';

  @override
  String get macPermissionRelaunchToApply => 'Neu starten zum Anwenden';

  @override
  String macPermissionProgress(int current, int total) {
    return 'Schritt $current von $total';
  }

  @override
  String get macPermissionsSettingsTitle => 'macOS-Berechtigungen';

  @override
  String macPermissionsSettingsDescription(String productName) {
    return 'Überprüfe die Berechtigungen, die $productName für Sprache, Video, Bildschirmfreigabe und Tastenkombinationen nutzt.';
  }

  @override
  String audioAndVideoEnablePlatformPermission(String permissionName) {
    return 'Berechtigung „$permissionName“ aktivieren';
  }

  @override
  String audioAndVideoPushToTalkPermissionLimited(
    String productName,
    String permissionName,
  ) {
    return 'Push-to-Talk funktioniert nur, solange $productName fokussiert ist, bis „$permissionName“ aktiviert wird.';
  }

  @override
  String get audioAndVideoPushToTalkGlobalDescription =>
      'Dein Mikrofon überträgt nur, solange du die Push-to-Talk-Taste gedrückt hältst.';

  @override
  String get mediaPermissionBlockedMicrophoneTitle =>
      'Mikrofonberechtigung erforderlich';

  @override
  String get mediaPermissionBlockedCameraTitle =>
      'Kameraberechtigung erforderlich';

  @override
  String get mediaPermissionBlockedScreenTitle =>
      'Berechtigung zur Bildschirmaufnahme erforderlich';

  @override
  String mediaPermissionBlockedMicrophoneBody(String productName) {
    return '$productName benötigt Zugriff auf dein Mikrofon. Erlaube den Mikrofonzugriff in den Datenschutzeinstellungen deines Betriebssystems und starte die App neu.';
  }

  @override
  String mediaPermissionBlockedCameraBody(String productName) {
    return '$productName benötigt Zugriff auf deine Kamera. Erlaube den Kamerazugriff in den Datenschutzeinstellungen deines Betriebssystems und starte die App neu.';
  }

  @override
  String mediaPermissionBlockedScreenBody(String productName) {
    return '$productName benötigt Zugriff auf die Bildschirmaufnahme. Erlaube die Bildschirmaufnahme in den Datenschutzeinstellungen deines Betriebssystems und starte die App neu.';
  }

  @override
  String get messageAuthorMenuMention => 'Erwähnen';

  @override
  String get messageAuthorMenuCopyWebhookId => 'Webhook-ID kopieren';

  @override
  String reactionTooltipReactedBy(String emojiName, String reactors) {
    return '$emojiName – Reaktion von $reactors';
  }

  @override
  String reactionTooltipOthers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weitere Personen',
      one: '1 weitere Person',
    );
    return '$_temp0';
  }

  @override
  String reactionTooltipListPair(String first, String second) {
    return '$first und $second';
  }

  @override
  String reactionTooltipListMany(String items, String last) {
    return '$items und $last';
  }

  @override
  String get reactionTooltipViewAll => 'Klicken, um alle Reaktionen anzuzeigen';

  @override
  String get emojiMenuFavorite => 'Emoji zu Favoriten hinzufügen';

  @override
  String get emojiMenuUnfavorite => 'Emoji aus Favoriten entfernen';

  @override
  String get emojiMenuCopyUrl => 'Emoji-URL kopieren';

  @override
  String get emojiMenuOpenInBrowser => 'Emoji im Browser öffnen';

  @override
  String get emojiMenuCopyId => 'Emoji-ID kopieren';

  @override
  String get stickerMenuFavorite => 'Sticker zu Favoriten hinzufügen';

  @override
  String get stickerMenuUnfavorite => 'Sticker aus Favoriten entfernen';

  @override
  String get stickerMenuCopyId => 'Sticker-ID kopieren';

  @override
  String get stickerMenuCopyUrl => 'Sticker-URL kopieren';

  @override
  String get stickerMenuOpenInBrowser => 'Sticker im Browser öffnen';

  @override
  String get emojiMenuCloneTo => 'Emoji klonen nach…';

  @override
  String get stickerMenuCloneTo => 'Sticker klonen nach…';

  @override
  String get expressionMenuEmojiSlotsFull => 'Emoji-Plätze voll';

  @override
  String get expressionMenuStickerSlotsFull => 'Sticker-Plätze voll';

  @override
  String emojiClonedToast(String sourceName, String targetName) {
    return ':$sourceName: nach $targetName geklont';
  }

  @override
  String stickerClonedToast(String stickerName, String targetName) {
    return 'Sticker $stickerName nach $targetName geklont';
  }

  @override
  String get gifPickerImportFavorites => 'GIFs importieren';

  @override
  String get gifPickerExportFavorites => 'GIF-URLs exportieren';

  @override
  String get gifExportFailed => 'GIF-URLs konnten nicht exportiert werden';

  @override
  String get gifImportTitle => 'Lieblings-GIFs importieren';

  @override
  String get gifImportUrlsLabel => 'GIF-URLs';

  @override
  String get gifImportInstructions =>
      'Füge unten GIF-URLs ein, eine pro Zeile.';

  @override
  String get gifImportLimitReached =>
      'Du hast das Limit für Lieblings-GIFs erreicht.';

  @override
  String get gifImportStart => 'Importieren';

  @override
  String get gifImportCancel => 'Import abbrechen';

  @override
  String get gifImportClose => 'Schließen';

  @override
  String get gifImportDone => 'Fertig';

  @override
  String get gifImportMore => 'Weitere importieren';

  @override
  String get gifImportBackground =>
      'Du kannst dieses Fenster schließen. Der Import läuft im Hintergrund weiter.';

  @override
  String gifImportProgress(
    int processedCount,
    int totalCount,
    int importedCount,
  ) {
    return 'Importiere… $processedCount / $totalCount verarbeitet, $importedCount hinzugefügt.';
  }

  @override
  String gifImportComplete(int importedCount) {
    String _temp0 = intl.Intl.pluralLogic(
      importedCount,
      locale: localeName,
      other: 'Import abgeschlossen. $importedCount GIFs hinzugefügt.',
      one: 'Import abgeschlossen. 1 GIF hinzugefügt.',
    );
    return '$_temp0';
  }

  @override
  String gifImportCompleteWithSkipped(int importedCount, int skippedCount) {
    String _temp0 = intl.Intl.pluralLogic(
      importedCount,
      locale: localeName,
      other:
          'Import abgeschlossen. $importedCount GIFs hinzugefügt, $skippedCount übersprungen (Duplikate oder Limit erreicht).',
      one:
          'Import abgeschlossen. 1 GIF hinzugefügt, $skippedCount übersprungen (Duplikate oder Limit erreicht).',
    );
    return '$_temp0';
  }

  @override
  String get mediaViewerDownload => 'Medien herunterladen';

  @override
  String get mediaViewerRotateClockwise => 'Im Uhrzeigersinn drehen';

  @override
  String get mediaViewerRotateCounterclockwise =>
      'Gegen den Uhrzeigersinn drehen';

  @override
  String get mediaViewerResetPosition => 'Medienposition zurücksetzen';

  @override
  String get keybindActionReplyAdjacent =>
      'Auf Nachricht darüber oder darunter antworten';

  @override
  String get keybindActionEditAdjacent =>
      'Eigene Nachricht darüber oder darunter bearbeiten';

  @override
  String get keybindActionToggleEmbeds =>
      'Unterdrückung von Einbettungen umschalten';

  @override
  String get chatMediaUrlCopied => 'URL in die Zwischenablage kopiert';

  @override
  String get chatMediaMoreActions => 'Weitere Medienaktionen';

  @override
  String get chatMediaReverseImageSearch => 'Rückwärtssuche für Bild';

  @override
  String get chatMediaCopyAttachmentId => 'Anhang-ID kopieren';

  @override
  String get chatMessageRemoveReactions => 'Reaktionen entfernen';

  @override
  String get searchProviderDefaultHint => 'Standard';

  @override
  String get searchProviderPickerWebSearchTitle =>
      'Anbieter für Websuche wählen';

  @override
  String get searchProviderPickerReverseImageTitle =>
      'Anbieter für Bild-Rückwärtssuche wählen';

  @override
  String get searchProviderPickerTranslationTitle =>
      'Übersetzungsanbieter wählen';

  @override
  String get searchProviderPickerWebSearchLabel => 'Websuchanbieter';

  @override
  String get searchProviderPickerReverseImageLabel =>
      'Anbieter für Bild-Rückwärtssuche';

  @override
  String get searchProviderPickerTranslationLabel => 'Übersetzungsanbieter';

  @override
  String searchProviderPickerWebSearchDescription(
    String productName,
    String settingsPath,
  ) {
    return 'Wähle, wo $productName nach markiertem Text suchen soll. Wir merken uns deine Auswahl. Du kannst sie später unter $settingsPath ändern oder einen eigenen Anbieter hinzufügen.';
  }

  @override
  String searchProviderPickerReverseImageDescription(
    String productName,
    String settingsPath,
  ) {
    return 'Wähle, wohin $productName Bilder für die Rückwärtssuche senden soll. Wir merken uns deine Auswahl. Du kannst sie später unter $settingsPath ändern oder einen eigenen Anbieter hinzufügen.';
  }

  @override
  String searchProviderPickerTranslationDescription(
    String productName,
    String settingsPath,
  ) {
    return 'Wähle, wohin $productName markierten Text zur Übersetzung senden soll. Wir merken uns deine Auswahl. Du kannst sie später unter $settingsPath ändern oder einen eigenen Anbieter hinzufügen.';
  }

  @override
  String searchProviderPickerSettingsPath(String settings, String section) {
    return '$settings > $section';
  }

  @override
  String get searchProviderPickerSearchAction => 'Suchen';

  @override
  String get chatMessageCopySelection => 'Kopieren';

  @override
  String get chatMessageSearchWeb => 'Im Web suchen';

  @override
  String chatMediaCopy(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'image': 'Bild kopieren',
      'gif': 'GIF kopieren',
      'gifv': 'GIF kopieren',
      'video': 'Video kopieren',
      'audio': 'Audio kopieren',
      'file': 'Link kopieren',
      'other': 'Medien kopieren',
    });
    return '$_temp0';
  }

  @override
  String chatMediaCopyLink(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'image': 'Bildlink kopieren',
      'gif': 'GIF-Link kopieren',
      'gifv': 'GIF-Link kopieren',
      'video': 'Videolink kopieren',
      'audio': 'Audiolink kopieren',
      'file': 'Dateilink kopieren',
      'other': 'Link kopieren',
    });
    return '$_temp0';
  }

  @override
  String chatMediaOpenLink(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'image': 'Bildlink öffnen',
      'gif': 'GIF-Link öffnen',
      'gifv': 'GIF-Link öffnen',
      'video': 'Videolink öffnen',
      'audio': 'Audiolink öffnen',
      'file': 'Dateilink öffnen',
      'other': 'Link öffnen',
    });
    return '$_temp0';
  }

  @override
  String chatMediaDownload(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'image': 'Bild herunterladen',
      'gif': 'GIF herunterladen',
      'gifv': 'GIF herunterladen',
      'video': 'Video herunterladen',
      'audio': 'Audio herunterladen',
      'file': 'Datei herunterladen',
      'other': 'Medien herunterladen',
    });
    return '$_temp0';
  }

  @override
  String chatMessagePressShortcutToReact(String shortcut) {
    return '$shortcut drücken zum Reagieren';
  }

  @override
  String get railMenuMarkAllDmsRead => 'Alle DMs als gelesen markieren';

  @override
  String get railMenuShowInlineDmList => 'Inline-DM-Liste anzeigen';

  @override
  String get railMenuCollapseInlineDmList => 'Inline-DM-Liste einklappen';

  @override
  String get railMenuShowUnreadDmCountWhenCollapsed =>
      'Anzahl ungelesener DMs im eingeklappten Zustand anzeigen';

  @override
  String get railMenuShowIncomingFriendRequestCount =>
      'Anzahl eingehender Freundschaftsanfragen anzeigen';

  @override
  String get railMenuMarkAllCommunitiesRead =>
      'Alle Communities als gelesen markieren';

  @override
  String get railMenuMuteDms => 'DMs stummschalten';

  @override
  String get railMenuUnmuteDms => 'Stummschaltung für DMs aufheben';

  @override
  String get railMenuDmNotificationSettings =>
      'DM-Benachrichtigungseinstellungen';

  @override
  String get railMenuDmPrivacySettings => 'DM-Datenschutzeinstellungen';

  @override
  String get railMenuIncomingCallsNobody => 'Eingehende Anrufe: niemand';

  @override
  String get railMenuIncomingCallsFriendsOnly =>
      'Eingehende Anrufe: nur Freunde';

  @override
  String get railMenuIncomingCallsEveryone => 'Eingehende Anrufe: alle';

  @override
  String get railMenuGroupChatAddsNobody =>
      'Hinzufügen zu Gruppenchats: niemand';

  @override
  String get railMenuGroupChatAddsFriendsOnly =>
      'Hinzufügen zu Gruppenchats: nur Freunde';

  @override
  String get railMenuGroupChatAddsEveryone =>
      'Hinzufügen zu Gruppenchats: alle';

  @override
  String get railMenuHideHelpButton => 'Hilfecenter-Schaltfläche ausblenden';

  @override
  String get channelHeaderShowMembers => 'Mitglieder anzeigen';

  @override
  String get channelHeaderHideMembers => 'Mitglieder ausblenden';

  @override
  String get channelHeaderMembersUnavailable =>
      'Mitgliederliste bei dieser Bildschirmbreite nicht verfügbar';

  @override
  String chatInlineEditEscapeHint(String action) {
    return 'Escape zum $action';
  }

  @override
  String chatInlineEditEnterHint(String action) {
    return 'Enter zum $action';
  }

  @override
  String get chatInlineEditCancelAction => 'Abbrechen';

  @override
  String get chatInlineEditSaveAction => 'Speichern';

  @override
  String chatReplyJumpToMessage(String authorName) {
    return 'Zur Nachricht von $authorName springen';
  }

  @override
  String get composerPlusMenuOpen => 'Menü öffnen';

  @override
  String get composerPlusUploadFile => 'Datei hochladen';

  @override
  String get composerPlusUploadAsFile => 'Nachricht als Datei hochladen';

  @override
  String get composerPlusSendGift => 'Geschenk senden';

  @override
  String get composerPlusSendVoiceMessage => 'Sprachnachricht senden';

  @override
  String get composerPlusCustomize => 'Anpassen';

  @override
  String get composerPlusCannotUploadFiles =>
      'Du kannst in diesem Kanal keine Dateien hochladen.';

  @override
  String get composerPendingStickerRemove => 'Sticker entfernen';

  @override
  String uploadDropTitle(String destination) {
    return 'Hochladen in $destination';
  }

  @override
  String uploadDropDirectTitle(String destination) {
    return 'Direkt hochladen in $destination';
  }

  @override
  String get uploadDropDescription =>
      'Du kannst vor dem Hochladen Kommentare hinzufügen. Halte Umschalttaste gedrückt zum direkten Hochladen.';

  @override
  String get uploadDropDirectDescription =>
      'Dateien werden sofort ohne Vorschau gesendet.';

  @override
  String get uploadDropSlowmodeDescription =>
      'Du kannst vor dem Hochladen Kommentare hinzufügen. Direktes Hochladen ist im Langsammodus deaktiviert.';

  @override
  String get uploadDropDirectActive => 'Direkt-Upload aktiv';

  @override
  String get uploadDropHoldHint => 'Gedrückt halten für Sofort-Upload';

  @override
  String get userMenuViewProfile => 'Profil anzeigen';

  @override
  String get userMenuMention => 'Erwähnen';

  @override
  String get userMenuMessage => 'Nachricht senden';

  @override
  String get userMenuStartVoiceCall => 'Sprachanruf starten';

  @override
  String get userMenuAddNote => 'Notiz hinzufügen';

  @override
  String get userMenuChangeFriendNickname => 'Spitznamen des Freundes ändern';

  @override
  String get userMenuInviteToCommunity => 'In Community einladen';

  @override
  String get userMenuAddFriend => 'Freund hinzufügen';

  @override
  String get userMenuFriendRequestSent => 'Freundschaftsanfrage gesendet';

  @override
  String get userMenuAcceptFriendRequest => 'Freundschaftsanfrage annehmen';

  @override
  String get userMenuIgnoreFriendRequest => 'Freundschaftsanfrage ignorieren';

  @override
  String get userMenuCancelFriendRequest => 'Freundschaftsanfrage abbrechen';

  @override
  String get userMenuRemoveFriend => 'Freund entfernen';

  @override
  String get userMenuReportMessage => 'Nachricht melden';

  @override
  String get userMenuReportProfile => 'Profil melden';

  @override
  String get userMenuBlock => 'Blockieren';

  @override
  String get userMenuUnblock => 'Blockierung aufheben';

  @override
  String get userMenuRemoveFromThread => 'Aus Thread entfernen';

  @override
  String get userMenuDebugUser => 'Nutzer debuggen';

  @override
  String get userMenuDebugMember => 'Mitglied debuggen';

  @override
  String get userMenuCopyUserId => 'Nutzer-ID kopieren';

  @override
  String get confirmShiftSkipTipLabel => 'Profi-Tipp:';

  @override
  String confirmShiftSkipTipBody(String key) {
    return 'Halte $key beim Auswählen dieser Aktion gedrückt, um diese Bestätigung zu überspringen.';
  }

  @override
  String get confirmShiftKeyLabel => 'Umschalt';

  @override
  String get roleMenuCopyId => 'Rollen-ID kopieren';

  @override
  String get roleMenuDuplicate => 'Rolle duplizieren';

  @override
  String roleDuplicateName(String name) {
    return '$name (Kopie)';
  }

  @override
  String get userProfileEditNoteLabel => 'Notiz bearbeiten';

  @override
  String get userProfileLimitedNotice =>
      'Dieser Nutzer hat sein Profil eingeschränkt. Einige Angaben sind für Personen ausgeblendet, die nicht befreundet sind.';

  @override
  String get userProfileVoiceInVoice => 'Im Sprachkanal';

  @override
  String get userProfileVoiceStreaming => 'Streamt';

  @override
  String get userProfileVoiceJoin => 'Sprachkanal beitreten';

  @override
  String get userProfileVoiceOpen => 'Sprachkanal öffnen';

  @override
  String get userProfileVoiceActivityCall => 'Anruf';

  @override
  String userProfileVoiceOtherCalls(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Und $count weitere Anrufe',
      one: 'Und 1 weiterer Anruf',
    );
    return '$_temp0';
  }

  @override
  String get userProfileCopyAvatarUrl => 'Avatar-URL kopieren';

  @override
  String get userProfileOpenAvatar => 'Avatar im Browser öffnen';

  @override
  String get userProfileReverseSearchAvatar => 'Rückwärtssuche für Avatar';

  @override
  String get userProfileCopyBannerUrl => 'Banner-URL kopieren';

  @override
  String get userProfileOpenBanner => 'Banner im Browser öffnen';

  @override
  String get userProfileReverseSearchBanner => 'Rückwärtssuche für Banner';

  @override
  String get userProfileTabOverview => 'Übersicht';

  @override
  String userProfileTabMutualGroups(int count) {
    return 'Gemeinsame Gruppen ($count)';
  }

  @override
  String userProfileTabMutualPlaces(int count) {
    return 'Gemeinsame Orte ($count)';
  }

  @override
  String userProfileGroupMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Mitglieder',
      one: '1 Mitglied',
    );
    return '$_temp0';
  }

  @override
  String get userProfileVoiceNoPreview => 'Noch keine Vorschau';

  @override
  String get userProfileVoiceWatching => 'Schaut zu';

  @override
  String get userProfileVoiceCannotJoin =>
      'Du kannst diesem Sprachkanal nicht beitreten';

  @override
  String get userProfileNotePlaceholder =>
      'Klicken, um eine Notiz hinzuzufügen';

  @override
  String get userProfileMutualPlacesTitle => 'Gemeinsame Orte';

  @override
  String get userProfileMutualGroupsTitle => 'Gemeinsame Gruppen';

  @override
  String get keybindCheatsheetTitle => 'Tastenkombinationen';

  @override
  String get keybindSectionAccounts => 'Konten';

  @override
  String get keybindActionSwitchVoiceChannel => 'Sprachkanal wechseln';

  @override
  String get keybindActionToggleDownloads => 'Downloads-Panel umschalten';

  @override
  String get keybindActionOpenAccountSwitcher => 'Kontowechsel öffnen';

  @override
  String get keybindActionSwitchAccountNext => 'Zum nächsten Konto wechseln';

  @override
  String get keybindActionSwitchAccountPrevious =>
      'Zum vorherigen Konto wechseln';

  @override
  String get keybindActionSwitchAccountRecent =>
      'Zum letzten Konto zurückwechseln';

  @override
  String get keybindActionJumpOtherAccountMention =>
      'Zur neuesten Erwähnung in einem anderen Konto springen';

  @override
  String get keybindActionSearchOtherAccounts => 'Andere Konten durchsuchen';

  @override
  String keybindActionSwitchAccountSlot(int slot) {
    return 'Zu Konto $slot wechseln';
  }

  @override
  String get keybindsNoOtherAccountMentions =>
      'Keine neuen Erwähnungen in deinen anderen Konten.';

  @override
  String get quickSwitcherSectionOtherAccounts => 'Andere Konten';

  @override
  String get quickSwitcherSearchingAllUsers => 'Suche nach allen Nutzern';

  @override
  String quickSwitcherSearchingCommunityUsers(String communityName) {
    return 'Suche nach Nutzern in $communityName';
  }

  @override
  String quickSwitcherAccountOnHost(String accountName, String host) {
    return '$accountName auf $host';
  }

  @override
  String get quickSwitcherAccountSessionExpired => 'Sitzung abgelaufen';

  @override
  String get quickSwitcherSectionPreviousChannels => 'Vorherige Kanäle';

  @override
  String get quickSwitcherSectionUnreadChannels => 'Ungelesene Kanäle';

  @override
  String get quickSwitcherSearchingTextChannels => 'Suche nach Textkanälen';

  @override
  String get quickSwitcherSearchingVoiceChannels => 'Suche nach Sprachkanälen';

  @override
  String get quickSwitcherSearchingCommunities => 'Suche nach Communities';

  @override
  String get quickSwitcherGoToMessage => 'Zur Nachricht gehen';

  @override
  String get quickSwitcherOpenLink => 'Link öffnen';

  @override
  String get quickSwitcherSearchingPeople => 'Suche nach Personen...';

  @override
  String quickSwitcherSuggestionForQuery(
    String query,
    String label,
    int position,
    int count,
  ) {
    return 'Vorschlag für $query: $label, $position von $count';
  }

  @override
  String quickSwitcherSuggestion(String label, int position, int count) {
    return 'Vorschlag: $label, $position von $count';
  }

  @override
  String quickSwitcherResultPosition(int position, int count) {
    return '$position von $count';
  }

  @override
  String get quickSwitcherRecentChannelsEmpty =>
      'Deine zuletzt besuchten Kanäle erscheinen hier';

  @override
  String get quickSwitcherNoOtherAccounts =>
      'Es sind keine anderen Konten angemeldet';

  @override
  String get keybindsMoreOptions => 'Weitere Tastenkombination-Optionen';

  @override
  String get keybindsCustomOptions => 'Optionen für eigene Tastenkombination';

  @override
  String get keybindsSetCustom => 'Eigene Tastenkombination festlegen';

  @override
  String keybindsSetCustomFor(String label) {
    return 'Eigene Tastenkombination für „$label“ festlegen';
  }

  @override
  String get keybindsDisableBuiltin =>
      'Integrierte Tastenkombination deaktivieren';

  @override
  String get keybindsReEnableBuiltin =>
      'Integrierte Tastenkombination wieder aktivieren';

  @override
  String get keybindsResetToBuiltin => 'Auf Standard zurücksetzen';

  @override
  String keybindsResetActionToBuiltin(String label) {
    return '„$label“ auf Standard zurücksetzen';
  }

  @override
  String get keybindsAddAnotherCustom =>
      'Weitere eigene Tastenkombination hinzufügen';

  @override
  String get keybindsGlobalKeybind => 'Globale Tastenkombination';

  @override
  String get keybindsDeleteKeybind => 'Tastenkombination löschen';

  @override
  String get keybindsResetToDefaults => 'Auf Standard zurücksetzen';

  @override
  String get keybindsResetAllTitle => 'Alle Tastenkombinationen zurücksetzen?';

  @override
  String get keybindsResetAllDescription =>
      'Dadurch werden alle eigenen Tastenkombinationen entfernt und alle integrierten wieder aktiviert. Dies kann nicht rückgängig gemacht werden.';

  @override
  String keybindsConflictsWith(String label) {
    return 'Konflikt mit $label';
  }

  @override
  String get keybindsUnassignedAction => '(nicht zugewiesen)';

  @override
  String get keybindsNoCustomYet => 'Noch keine eigenen Tastenkombinationen.';

  @override
  String get keybindsNoCustomMatch =>
      'Keine eigenen Tastenkombinationen entsprechen dieser Suche.';

  @override
  String get keybindsNoDefaultsMatch =>
      'Keine Tastenkombinationen entsprechen dieser Suche.';

  @override
  String get keybindsChipOverridden => 'Überschrieben';

  @override
  String get keybindsChipDisabled => 'Deaktiviert';

  @override
  String get keybindsChipUnassigned => 'Nicht zugewiesen';

  @override
  String get keybindsPausedWhileRecording =>
      'Tastenkombinationen sind während der Aufzeichnung pausiert.';

  @override
  String get keybindRecorderClear => 'Tastenkombination löschen';

  @override
  String get keybindsChooseActionHint => 'Wähle eine Aktion aus.';

  @override
  String get accountSwitcherSlotHint =>
      'Drücke 1 bis 9, um direkt zu wechseln.';

  @override
  String get accountSwitcherOpenHint => 'Jederzeit öffnen mit';

  @override
  String get accountSwitcherManageHint =>
      'Wähle ein Konto zum Verwalten oder ziehe Konten, um sie neu anzuordnen.';

  @override
  String get accountSwitcherDone => 'Fertig';

  @override
  String get accountSwitcherCurrentAccount => 'Aktuelles Konto';

  @override
  String accountSwitcherSlotPosition(int slot) {
    return 'Drücke $slot';
  }

  @override
  String get accountSwitcherMoveLeft => 'Nach links verschieben';

  @override
  String get accountSwitcherMoveRight => 'Nach rechts verschieben';

  @override
  String accountSwitcherMoved(String displayName, int position, int count) {
    return '$displayName auf Position $position von $count verschoben';
  }

  @override
  String get accountSwitcherSearch => 'Konten durchsuchen';

  @override
  String accountSwitcherNoMatches(String query) {
    return 'Keine Konten entsprechen „$query“.';
  }

  @override
  String userAreaPushToTalkOn(String pushToTalkHint) {
    return 'Push-to-Talk ist aktiv. Halte $pushToTalkHint zum Sprechen gedrückt.';
  }

  @override
  String get userAreaPushToTalkOnNoKey =>
      'Push-to-Talk ist aktiv. Halte deine Push-to-Talk-Taste zum Sprechen gedrückt.';

  @override
  String get voiceMutedByModerators => 'Von Moderatoren stummgeschaltet';

  @override
  String get voiceDeafenedByModerators => 'Ton von Moderatoren deaktiviert';

  @override
  String get voiceNoSpeakPermission =>
      'Du darfst in diesem Kanal nicht sprechen';

  @override
  String get voiceMenuInputProfile => 'Eingabeprofil';

  @override
  String get voiceMenuInputLevel => 'Eingangspegel';

  @override
  String get voiceMenuVideoSettings => 'Videoeinstellungen';

  @override
  String get voiceMenuPreviewCamera => 'Kameravorschau';

  @override
  String get voiceMenuShowMyScreenShare => 'Meine Bildschirmfreigabe anzeigen';

  @override
  String get voiceMenuVoiceRegionFailed =>
      'Sprachregion konnte nicht geändert werden.';

  @override
  String get voiceMenuMoveTo => 'Verschieben nach…';

  @override
  String get voiceMenuSwitchTo => 'Wechseln zu…';

  @override
  String get voiceMenuMuteEntranceSound => 'Beitrittston stummschalten';

  @override
  String get voiceMenuEntranceSoundVolume => 'Lautstärke des Beitrittstons';

  @override
  String get voiceMenuDisableVideoLocally => 'Video lokal deaktivieren';

  @override
  String get voiceMenuShowNonVideoParticipants =>
      'Teilnehmer ohne Video anzeigen';

  @override
  String voiceMenuDevices(int count) {
    return 'Geräte ($count)';
  }

  @override
  String get voiceMenuThisDevice => 'Dieses Gerät';

  @override
  String get voiceMenuDesktopDevice => 'Desktop';

  @override
  String get voiceMenuMobileDevice => 'Mobilgerät';

  @override
  String get voiceMenuMuteDevice => 'Gerät stummschalten';

  @override
  String get voiceMenuDeafenDevice => 'Ton auf Gerät deaktivieren';

  @override
  String get voiceMenuTurnOffDeviceCamera => 'Gerätekamera ausschalten';

  @override
  String get voiceMenuTurnOffDeviceStream => 'Gerätestream beenden';

  @override
  String get voiceMenuDisconnectDevice => 'Gerät trennen';

  @override
  String get voiceMenuCopyDeviceId => 'Geräte-ID kopieren';

  @override
  String voiceMenuExpandDevices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weitere Geräte ausklappen',
      one: '1 weiteres Gerät ausklappen',
    );
    return '$_temp0';
  }

  @override
  String get voiceMenuCollapseDevices => 'Geräte einklappen';

  @override
  String get voiceStreamDoubleClickTip =>
      'Doppelklicke auf jemanden, um den Stream anzusehen.';

  @override
  String get voicePipResize => 'Bild-in-Bild-Größe ändern';

  @override
  String get voicePipDisableScreenSharePopouts =>
      'Bild-in-Bild-Fenster für Bildschirmfreigaben deaktivieren';

  @override
  String get voicePipDisableScreenSharePopoutsTitle =>
      'Bild-in-Bild-Fenster für Bildschirmfreigaben deaktivieren?';

  @override
  String voicePipDisableScreenSharePopoutsDescription(String settingsPath) {
    return 'Dadurch öffnen sich Bild-in-Bild-Fenster für Bildschirmfreigaben nicht mehr automatisch. Du kannst sie unter $settingsPath wieder aktivieren.';
  }

  @override
  String get voicePipDisableScreenSharePopoutsConfirm => 'Fenster deaktivieren';

  @override
  String get voiceScreenShareShareAudio => 'Audio teilen';

  @override
  String get voiceScreenSharePreviewsEnabled =>
      'Vorschauen für Bildschirmfreigaben sind aktiviert.';

  @override
  String get voiceScreenSharePreviewsDisabled =>
      'Vorschauen für Bildschirmfreigaben sind deaktiviert.';

  @override
  String get voiceScreenSharePreviewsDisable => 'Deaktivieren';

  @override
  String get voiceScreenSharePreviewsEnable => 'Aktivieren';

  @override
  String get voiceScreenSharePreviewsLearnMore =>
      'Mehr über Bildschirmfreigabe-Vorschauen';

  @override
  String get voiceScreenSharePreviewsTitle => 'Bildschirmfreigabe-Vorschauen';

  @override
  String get voiceScreenSharePreviewsToggleDescription =>
      'Vorschaubilder für Bildschirmfreigaben hochladen.';

  @override
  String voiceScreenSharePreviewsInfoGuild(String productName) {
    return 'Wenn Vorschauen aktiviert sind, lädt $productName gelegentlich JPEG-Einzelbilder deiner Bildschirmfreigabe hoch, damit Personen mit Verbindungsberechtigung in diesem Sprachkanal vor dem Zuschauen ein Vorschaubild sehen können.';
  }

  @override
  String voiceScreenSharePreviewsInfoGroupDm(String productName) {
    return 'Wenn Vorschauen aktiviert sind, lädt $productName gelegentlich JPEG-Einzelbilder deiner Bildschirmfreigabe hoch, damit andere Personen in dieser Gruppen-DM vor dem Zuschauen ein Vorschaubild sehen können.';
  }

  @override
  String voiceScreenSharePreviewsInfoDm(String productName) {
    return 'Wenn Vorschauen aktiviert sind, lädt $productName gelegentlich JPEG-Einzelbilder deiner Bildschirmfreigabe hoch, damit die andere Person in dieser DM vor dem Zuschauen ein Vorschaubild sehen kann.';
  }

  @override
  String voiceScreenSharePreviewsPrivacyGuild(String productName) {
    return 'Vorschaubilder werden von $productName vorübergehend zur Auslieferung gespeichert und sind nicht Ende-zu-Ende-verschlüsselt. Andere benötigen weiterhin die Berechtigung zum Verbinden, müssen deinen Stream aber nicht aktiv ansehen.';
  }

  @override
  String voiceScreenSharePreviewsPrivacyGroupDm(String productName) {
    return 'Vorschaubilder werden von $productName vorübergehend zur Auslieferung gespeichert und sind nicht Ende-zu-Ende-verschlüsselt. Personen in dieser Gruppen-DM müssen deinen Stream nicht aktiv ansehen, um das Vorschaubild zu sehen.';
  }

  @override
  String voiceScreenSharePreviewsPrivacyDm(String productName) {
    return 'Vorschaubilder werden von $productName vorübergehend zur Auslieferung gespeichert und sind nicht Ende-zu-Ende-verschlüsselt. Deaktiviere Vorschauen, wenn keine Einzelbilder deiner Bildschirmfreigabe als Vorschaubild hochgeladen werden sollen.';
  }

  @override
  String get voiceScreenSharePreviewsDisableBody =>
      'Durch das Deaktivieren werden zukünftige Vorschau-Uploads gestoppt. Bestehende Vorschaubilder bleiben möglicherweise sichtbar, bis der Stream endet oder die Vorschau aktualisiert wird.';

  @override
  String get stageAudienceHeading => 'Zuhörer';

  @override
  String get stageNotStarted => 'Diese Bühne hat noch nicht begonnen';

  @override
  String get stageEnded => 'Diese Bühne ist beendet';

  @override
  String get stageJoin => 'Beitreten';

  @override
  String get stageStart => 'Live gehen';

  @override
  String get stageEnd => 'Bühne beenden';

  @override
  String get stageEndConfirmTitle => 'Bühne beenden?';

  @override
  String get stageEndConfirmBody =>
      'Alle Teilnehmer der Bühne werden getrennt.';

  @override
  String get stageEditTopic => 'Thema ändern';

  @override
  String get stageTopicLabel => 'Thema';

  @override
  String get stageTopicPlaceholder => 'Frag mich alles über das nächste Update';

  @override
  String get stageTopicRequired => 'Das Thema darf nicht leer sein.';

  @override
  String stageTopicTooLong(int max) {
    return 'Das Thema darf höchstens $max Zeichen lang sein.';
  }

  @override
  String get stageNotifyEveryone => 'Alle in dieser Community erwähnen';

  @override
  String get stageNotifyEveryoneDescription =>
      'Alle erhalten eine Benachrichtigung, wenn du live gehst.';

  @override
  String get stageSaveTopic => 'Speichern';

  @override
  String get stageRequestToSpeak => 'Hand heben';

  @override
  String get stageCancelRequest => 'Hand senken';

  @override
  String get stageMoveToAudience => 'Zu den Zuhörern verschieben';

  @override
  String get stageInviteToSpeak => 'Auf die Bühne einladen';

  @override
  String get stageCancelInvite => 'Einladung abbrechen';

  @override
  String get stageDismissRequest => 'Verwerfen';

  @override
  String get stageInvitedStatus => 'Zum Sprechen eingeladen';

  @override
  String get stageSpeakersFull => 'Die Bühne ist voll.';

  @override
  String get stageRequestQueueFull =>
      'Zu viele Personen bitten derzeit um das Wort.';

  @override
  String get stageNotLive => 'Diese Bühne ist nicht live.';

  @override
  String get stageUnavailable =>
      'Bühnen sind in dieser Community derzeit nicht verfügbar.';

  @override
  String get stageNotInStage => 'Dieses Mitglied ist nicht mehr auf der Bühne.';

  @override
  String get stageRequestClock =>
      'Die Uhr deines Geräts geht zu weit vor. Überprüfe Datum und Uhrzeit und hebe dann erneut die Hand.';

  @override
  String get stageJoinFull =>
      'Diese Bühne ist derzeit voll. Versuche es in Kürze erneut.';

  @override
  String get stageJoinClientUnsupported =>
      'Dieser Bühne kann über diese Verbindung noch nicht beigetreten werden. Starte OpenPak neu und versuche es erneut.';

  @override
  String get channelTypeStage => 'Bühne';

  @override
  String get stageChannelLabel => 'Bühnenkanal';

  @override
  String get createChannelTypeStageDescription =>
      'Veranstalte Gespräche und Events für ein großes Publikum';

  @override
  String get channelA11yStageKind => 'Bühnenkanal';

  @override
  String get channelA11yStageLive => 'live';

  @override
  String duplicateChannelStageHelper(String channel) {
    return 'Der neue Bühnenkanal übernimmt Berechtigungen, Teilnehmerlimit und Bitrate von $channel.';
  }

  @override
  String systemStageStartedWithTopic(String username, String topic) {
    return '$username hat die Bühne $topic gestartet.';
  }

  @override
  String systemStageStarted(String username) {
    return '$username hat die Bühne gestartet.';
  }

  @override
  String systemStageEnded(String username) {
    return '$username hat die Bühne beendet.';
  }

  @override
  String systemStageEndedWithTopic(String username, String topic) {
    return '$username hat die Bühne $topic beendet.';
  }

  @override
  String get systemStageEndedAutomatically => 'Die Bühne wurde beendet.';

  @override
  String systemStageEndedAutomaticallyWithTopic(String topic) {
    return 'Die Bühne $topic wurde beendet.';
  }

  @override
  String systemStageSpeaker(String username) {
    return '$username ist jetzt auf der Bühne.';
  }

  @override
  String systemStageRaiseHand(String username) {
    return '$username hat die Hand gehoben.';
  }

  @override
  String systemStageTopic(String username, String topic) {
    return '$username hat das Bühnenthema geändert zu $topic.';
  }

  @override
  String get permissionRequestToSpeak => 'Um das Wort bitten';

  @override
  String get permissionRequestToSpeakDescription =>
      'In Bühnenkanälen um das Wort bitten. Bühnenmoderatoren entscheiden, wer sprechen darf.';

  @override
  String get permissionRequestToSpeakChannelDescription =>
      'Auf dieser Bühne um das Wort bitten. Bühnenmoderatoren entscheiden, wer sprechen darf.';

  @override
  String get permissionModerateStage => 'Bühne moderieren';

  @override
  String get permissionModerateStageDescription =>
      'Erlaubt Mitgliedern, Sprecher einzuladen, Sprecher zurück ins Publikum zu verschieben, das Thema zu ändern und Bühnen in Bühnenkanälen zu starten oder zu beenden. Erlaubt nicht das Bearbeiten oder Löschen von Kanälen.';

  @override
  String get permissionModerateStageChannelDescription =>
      'Erlaubt Mitgliedern, Sprecher einzuladen, Sprecher zurück ins Publikum zu verschieben, das Thema zu ändern und diese Bühne zu starten oder zu beenden. Erlaubt nicht das Bearbeiten oder Löschen des Kanals.';

  @override
  String get permissionCategoryStage => 'Bühne';

  @override
  String get auditLogActionStageInstanceCreate => 'Bühne gestartet';

  @override
  String get auditLogActionStageInstanceUpdate => 'Bühne aktualisiert';

  @override
  String get auditLogActionStageInstanceDelete => 'Bühne beendet';

  @override
  String auditLogSummaryStageInstanceCreate(String actor, String channel) {
    return '$actor hat die Bühne in $channel gestartet.';
  }

  @override
  String auditLogSummaryStageInstanceUpdate(String actor, String channel) {
    return '$actor hat die Bühne in $channel aktualisiert.';
  }

  @override
  String auditLogSummaryStageInstanceDelete(String actor, String channel) {
    return '$actor hat die Bühne in $channel beendet.';
  }

  @override
  String get stageJoinAsSpeaker => 'Als Sprecher beitreten';

  @override
  String get stageJoinAsAudience => 'Als Zuhörer beitreten';

  @override
  String stageAudienceCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Zuhörer',
      one: '$countString Zuhörer',
      zero: 'Noch niemand hört zu',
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
      other: '$countString auf der Bühne',
      one: '$countString auf der Bühne',
    );
    return '$_temp0';
  }

  @override
  String get stageSpeakersHeading => 'Auf der Bühne';

  @override
  String get stageNobodySpeaking => 'Niemand ist auf der Bühne.';

  @override
  String get stageNobodyListening => 'Noch niemand hört zu';

  @override
  String get stageWaitingToStart => 'Warten auf den Start der Bühne.';

  @override
  String get stageEndedEmpty => 'Diese Bühne wurde beendet.';

  @override
  String stageOneSpeaking(String name) {
    return '$name spricht';
  }

  @override
  String stageTwoSpeaking(String first, String second) {
    return '$first und $second sprechen';
  }

  @override
  String stageManySpeaking(String first, String second, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString weitere Personen',
      one: '$countString weitere Person',
    );
    return '$first, $second und $_temp0 sprechen';
  }

  @override
  String get stageSpeakOnStage => 'Auf die Bühne gehen';

  @override
  String get stageAcceptInvite => 'Auf die Bühne gehen';

  @override
  String get stageDeclineInvite => 'Weiter zuhören';

  @override
  String get stageMute => 'Bühne stummschalten';

  @override
  String get stageUnmute => 'Stummschaltung der Bühne aufheben';

  @override
  String get stageMoreOptions => 'Weitere Bühnenoptionen';

  @override
  String get stageRoleListening => 'Hört zu';

  @override
  String get stageRoleHandRaised => 'Hand gehoben';

  @override
  String get stageRoleSpeaker => 'Sprecher';

  @override
  String get stageRequestsToSpeak => 'Gehobene Hände';

  @override
  String get stageNoRequests => 'Noch keine Anfragen';

  @override
  String get stageNoRequestsDescription =>
      'Wenn ein Zuhörer die Hand hebt, erscheint er hier.';

  @override
  String get stageAllowRequests => 'Alle dürfen die Hand heben';

  @override
  String get stageShowRequests => 'Anfragen anzeigen';

  @override
  String get stageHideRequests => 'Anfragen ausblenden';

  @override
  String get stageInviteSent => 'Einladung gesendet';

  @override
  String get stageRaiseHandDisabled => 'Handheben ist deaktiviert';

  @override
  String get stageLeaveTheStage => 'Bühne verlassen';

  @override
  String get stageEndForEveryone => 'Bühne für alle beenden';

  @override
  String get stageEndConfirmStayBody =>
      'Alle auf der Bühne hören wieder zu und niemand wird getrennt.';

  @override
  String get stageEndTooTitle => 'Möchtest du die Bühne auch beenden?';

  @override
  String get stageEndTooBody => 'Du bist der letzte Moderator auf der Bühne.';

  @override
  String get stageJustDisconnect => 'Nein, nur trennen';

  @override
  String get stageDisconnectAndEnd => 'Trennen und beenden';

  @override
  String get stageInvitedNotice => 'Ein Moderator lädt dich auf die Bühne ein';

  @override
  String stageAudienceInvitedLabel(String name) {
    return '$name, auf die Bühne eingeladen';
  }

  @override
  String stageAudienceHandLabel(String name) {
    return '$name, Hand gehoben';
  }

  @override
  String get stageModeratorsOnlyLine =>
      'Nur Bühnenmoderatoren können dies sehen.';

  @override
  String get stageDismissMessage => 'Nachricht ausblenden';

  @override
  String stageCollapseSection(String section) {
    return '$section einklappen';
  }

  @override
  String stageExpandSection(String section) {
    return '$section ausklappen';
  }

  @override
  String stageInvitedNotification(String channel, String topic) {
    return 'Ein Moderator lädt dich in $channel auf die Bühne ein, um über $topic zu sprechen.';
  }

  @override
  String stageInvitedNotificationNoTopic(String channel) {
    return 'Ein Moderator lädt dich in $channel auf die Bühne ein.';
  }

  @override
  String get stageMovedToAudienceToast =>
      'Ein Moderator hat dich zurück zu den Zuhörern verschoben.';

  @override
  String get stageStartDescription =>
      'Alle können zuhören, sobald es live ist.';

  @override
  String get stageJoinWithoutStarting => 'Zuerst Mikrofontest';

  @override
  String get stageJoinWithoutStartingDescription =>
      'Beitreten, ohne live zu gehen.';

  @override
  String get stageJoinAndWait => 'Du kannst jetzt beitreten und warten.';

  @override
  String get stageChat => 'Chat';

  @override
  String get stageFullScreen => 'Vollbild';

  @override
  String get stageExitFullScreen => 'Vollbild beenden';

  @override
  String stageSpeakerTileLabel(String name) {
    return '$name, auf der Bühne';
  }

  @override
  String stageSpeakerTileMutedLabel(String name) {
    return '$name, auf der Bühne, stummgeschaltet';
  }

  @override
  String get stageModerator => 'Bühnenmoderator';

  @override
  String get stageLiveNow => 'Diese Bühne ist live';

  @override
  String get stageListenIn => 'Zuhören';

  @override
  String get stageLiveCardDismiss => 'Diese Bühne ausblenden';

  @override
  String stageSpeakerAndOthers(String name, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString weitere Personen',
      one: '$countString weitere Person',
    );
    return '$name und $_temp0';
  }

  @override
  String stageCurrentlySpeaking(String name) {
    return '$name ist auf der Bühne.';
  }

  @override
  String stagePeopleSpeaking(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Personen sind auf der Bühne.',
      one: '$countString Person ist auf der Bühne.',
    );
    return '$_temp0';
  }

  @override
  String get stageInvite => 'Einladen';

  @override
  String get stageInAStage => 'Auf einer Bühne';

  @override
  String get stageOpen => 'Bühne öffnen';

  @override
  String get stageCantJoin => 'Du kannst dieser Bühne nicht beitreten';

  @override
  String get stageJoinConfirmBody => 'Dieser Bühne als Zuhörer beitreten?';

  @override
  String stageOtherDevicesPrompt(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Du bist bereits auf $countString anderen Geräten auf dieser Bühne. Was möchtest du tun?',
      one:
          'Du bist bereits auf $countString anderem Gerät auf dieser Bühne. Was möchtest du tun?',
    );
    return '$_temp0';
  }

  @override
  String stageOtherDevicesLimitPrompt(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other:
          'Du nutzt bereits alle $limit erlaubten Verbindungen für diese Bühne. Wechsle auf dieses Gerät oder brich ab.',
      one:
          'Du bist bereits auf einem anderen Gerät auf dieser Bühne. Wechsle auf dieses Gerät oder brich ab.',
    );
    return '$_temp0';
  }

  @override
  String get a11yRecording => 'Aufnahme läuft';

  @override
  String a11yMoreOptionsFor(String name) {
    return 'Weitere Optionen für $name';
  }

  @override
  String get a11yMoreOptions => 'Weitere Optionen';

  @override
  String get a11yOpensMenu => 'Öffnet ein Menü';

  @override
  String get channelA11yTextKind => 'Textkanal';

  @override
  String get channelA11yVoiceKind => 'Sprachkanal';

  @override
  String get channelA11yAnnouncementKind => 'Ankündigungskanal';

  @override
  String get channelA11yForumKind => 'Forum';

  @override
  String get channelA11yMediaKind => 'Medienkanal';

  @override
  String get channelA11yLinkKind => 'Link';

  @override
  String get channelA11yThreadKind => 'Thread';

  @override
  String get channelA11yPrivateThreadKind => 'privater Thread';

  @override
  String get channelA11yAgeRestricted => 'altersbeschränkt';

  @override
  String get channelA11yPrivate => 'privat';

  @override
  String get channelA11yCannotConnect => 'keine Verbindung möglich';

  @override
  String get channelA11yEncrypted => 'Ende-zu-Ende-verschlüsselt';

  @override
  String get channelA11yTyping => 'jemand tippt';

  @override
  String get channelA11yConnected => 'du bist verbunden';

  @override
  String channelA11yVoiceCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Personen im Sprachkanal',
      one: '1 Person im Sprachkanal',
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

    return '$countString von $limitString Personen im Sprachkanal';
  }

  @override
  String get a11yPopup => 'Popup';

  @override
  String navA11yStageCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Personen auf der Bühne',
      one: '1 Person auf der Bühne',
    );
    return '$_temp0';
  }

  @override
  String get navA11yCameraOn => 'Kamera an';

  @override
  String get messageA11yEdited => 'bearbeitet';

  @override
  String get messageA11yPinned => 'angepinnt';

  @override
  String get messageA11ySilent => 'lautlos';

  @override
  String messageA11yReactions(String list) {
    return 'Reaktionen: $list';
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
    return 'Link öffnen: $target';
  }

  @override
  String messageA11yViewProfile(String name) {
    return 'Profil von $name anzeigen';
  }

  @override
  String messageA11yNewMessagesLoaded(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString weitere Nachrichten geladen',
      one: '1 weitere Nachricht geladen',
    );
    return '$_temp0';
  }

  @override
  String messageA11yDateDivider(String date) {
    return 'Nachrichten vom $date';
  }

  @override
  String get settingsA11yColorHue => 'Farbton';

  @override
  String settingsA11yColorHueValue(int degrees) {
    final intl.NumberFormat degreesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String degreesString = degreesNumberFormat.format(degrees);

    return '$degreesString Grad';
  }

  @override
  String get settingsA11yColorArea => 'Sättigung und Helligkeit';

  @override
  String settingsA11yColorAreaValue(int saturation, int brightness) {
    final intl.NumberFormat saturationNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String saturationString = saturationNumberFormat.format(saturation);
    final intl.NumberFormat brightnessNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String brightnessString = brightnessNumberFormat.format(brightness);

    return 'Sättigung $saturationString %, Helligkeit $brightnessString %';
  }

  @override
  String get settingsA11yColorBrighter => 'Helligkeit erhöhen';

  @override
  String get settingsA11yColorDarker => 'Helligkeit verringern';

  @override
  String get pickerA11ySkinToneDefault => 'Standard-Hautton';

  @override
  String get pickerA11ySkinToneLight => 'Heller Hautton';

  @override
  String get pickerA11ySkinToneMediumLight => 'Mittelheller Hautton';

  @override
  String get pickerA11ySkinToneMedium => 'Mittlerer Hautton';

  @override
  String get pickerA11ySkinToneMediumDark => 'Mitteldunkler Hautton';

  @override
  String get pickerA11ySkinToneDark => 'Dunkler Hautton';

  @override
  String get pickerA11ySkinTone => 'Hautton';

  @override
  String get pickerA11yEmojiPicker => 'Emoji-Auswahl';

  @override
  String pickerA11yReactWith(String emoji) {
    return 'Mit $emoji reagieren';
  }

  @override
  String pickerA11yRemoveStickerNamed(String name) {
    return 'Sticker $name entfernen';
  }

  @override
  String get pickerA11yExpand => 'Erweitern';

  @override
  String get pickerA11yCollapse => 'Einklappen';

  @override
  String pickerA11yFavoritedItem(String name) {
    return '$name, Favorit';
  }

  @override
  String pickerA11ySavedMediaItem(String name, String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'image': '$name, Bild',
      'gif': '$name, GIF',
      'video': '$name, Video',
      'audio': '$name, Audio',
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

    return 'Foto, $positionString von $totalString';
  }

  @override
  String pickerA11yGalleryVideo(int position, int total) {
    final intl.NumberFormat positionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String positionString = positionNumberFormat.format(position);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Video, $positionString von $totalString';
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

    return 'Video, $duration, $positionString von $totalString';
  }

  @override
  String get navA11yCommunityOptionsHint => 'Öffnet Community-Optionen';

  @override
  String composerA11yUploading(String filename) {
    return '$filename wird hochgeladen';
  }

  @override
  String composerA11yUploadComplete(String filename) {
    return '$filename hochgeladen';
  }

  @override
  String composerA11yUploadFailed(String filename) {
    return 'Upload fehlgeschlagen: $filename';
  }

  @override
  String composerA11yReplyingTo(String name) {
    return 'Antwort an $name';
  }

  @override
  String get composerA11yEditingMessage => 'Nachricht wird bearbeitet';

  @override
  String composerA11ySuggestionCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Vorschläge',
      one: '1 Vorschlag',
      zero: 'Keine Vorschläge',
    );
    return '$_temp0';
  }

  @override
  String get composerA11yRecordVoiceMessage => 'Sprachnachricht aufnehmen';

  @override
  String get composerA11yRecordVoiceMessageHint =>
      'Startet eine freihändige Aufnahme';

  @override
  String get voiceA11yAnnounceConnecting =>
      'Verbindung zum Sprachkanal wird hergestellt';

  @override
  String get voiceA11yAnnouncePoorConnection => 'Schlechte Verbindung';

  @override
  String get voiceA11yAnnounceConnectionRecovered => 'Verbindung verbessert';

  @override
  String voiceA11yAnnounceCameraOn(String name) {
    return '$name hat die Kamera eingeschaltet';
  }

  @override
  String voiceA11yAnnounceCameraOff(String name) {
    return '$name hat die Kamera ausgeschaltet';
  }

  @override
  String voiceA11yAnnounceScreenShareStarted(String name) {
    return '$name teilt jetzt den Bildschirm';
  }

  @override
  String voiceA11yAnnounceScreenShareStopped(String name) {
    return '$name hat die Bildschirmfreigabe beendet';
  }

  @override
  String get voiceA11yAnnounceDeafened => 'Ton deaktiviert';

  @override
  String get voiceA11yAnnounceUndeafened => 'Ton wieder aktiviert';

  @override
  String get stageA11yNowSpeaker => 'Du bist jetzt Sprecher';

  @override
  String get stageA11yNowAudience => 'Du bist jetzt im Publikum';

  @override
  String get stageA11yHandLowered => 'Hand gesenkt';

  @override
  String get stageA11yRequestDeclined =>
      'Deine Bitte um das Wort wurde abgelehnt';

  @override
  String get stageA11yInviteDeclined => 'Einladung abgelehnt';

  @override
  String get stageA11yInviteWithdrawn =>
      'Deine Einladung zum Sprechen wurde zurückgezogen';

  @override
  String stageA11yLive(String topic) {
    return 'Die Bühne ist live: $topic';
  }

  @override
  String stageA11yTopicChanged(String topic) {
    return 'Bühnenthema geändert zu $topic';
  }

  @override
  String stageA11yRaisedHand(String name) {
    return '$name hat die Hand gehoben';
  }

  @override
  String stageA11yRaisedHands(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Personen haben die Hand gehoben',
      one: '$countString Person hat die Hand gehoben',
    );
    return '$_temp0';
  }

  @override
  String stageA11yInviteSentTo(String name) {
    return 'Einladung an $name gesendet';
  }

  @override
  String stageA11yMovedToAudienceName(String name) {
    return '$name wurde ins Publikum verschoben';
  }

  @override
  String stageA11yInviteToSpeak(String name) {
    return '$name zum Sprechen einladen';
  }

  @override
  String stageA11yMoveToAudience(String name) {
    return '$name ins Publikum verschieben';
  }

  @override
  String stageA11yCancelInvite(String name) {
    return 'Einladung von $name abbrechen';
  }

  @override
  String stageA11yDismissRequest(String name) {
    return 'Anfrage von $name verwerfen';
  }

  @override
  String get stageA11yYou => 'du';

  @override
  String stageA11yHeadingCount(String label, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$label, $countString';
  }

  @override
  String stageA11yTitleLive(String title) {
    return '$title, live';
  }

  @override
  String stageA11yLiveStageHeading(String name) {
    return '$name, Live-Bühne';
  }

  @override
  String get stageA11yLoadingListeners => 'Zuhörer werden geladen';

  @override
  String get stageA11yDismissInvite => 'Einladung ausblenden';

  @override
  String stageA11yLiveCard(String topic, String channel) {
    return 'Diese Bühne ist live, $topic, $channel';
  }

  @override
  String get stageA11yNowLive => 'Die Bühne ist live';

  @override
  String settingsA11yPermissionStateButton(String permission, String state) {
    return '$permission, $state';
  }

  @override
  String get settingsA11yMoveUp => 'Nach oben verschieben';

  @override
  String get settingsA11yMoveDown => 'Nach unten verschieben';

  @override
  String get messageA11yReadSpoilers => 'Spoiler vorlesen';

  @override
  String navA11yPendingFriendRequests(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ausstehende Freundschaftsanfragen',
      one: '1 ausstehende Freundschaftsanfrage',
    );
    return '$_temp0';
  }

  @override
  String get navA11yPinned => 'angepinnt';

  @override
  String get navA11yBotTag => 'Bot';

  @override
  String get navA11yKindUser => 'Nutzer';

  @override
  String get navA11yKindGroupDm => 'Gruppennachricht';

  @override
  String get navA11yKindCommunity => 'Community';

  @override
  String get navA11yKindAccount => 'Konto';

  @override
  String navA11yQuickSwitcherResultCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Ergebnisse',
      one: '1 Ergebnis',
    );
    return '$_temp0';
  }

  @override
  String get settingsA11yLocked => 'Gesperrt';

  @override
  String get settingsA11yShowPresets => 'Voreinstellungen anzeigen';

  @override
  String get settingsA11yLevelSilent => 'Stumm';

  @override
  String get settingsA11yLevelLow => 'Niedrig';

  @override
  String get settingsA11yLevelMedium => 'Mittel';

  @override
  String get settingsA11yLevelHigh => 'Hoch';

  @override
  String get voiceA11yConnectionGood => 'gut';

  @override
  String get voiceA11yConnectionFair => 'mäßig';

  @override
  String get voiceA11yConnectionPoor => 'schlecht';

  @override
  String voiceA11yConnectionQuality(String quality, int latency) {
    final intl.NumberFormat latencyNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String latencyString = latencyNumberFormat.format(latency);

    return 'Verbindung: $quality, $latencyString ms';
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

    return 'Seite $pageString von $countString';
  }

  @override
  String get voiceA11yStageMediaBlocked =>
      'Auf dieser Bühne derzeit nicht verfügbar';

  @override
  String get voiceControlVideoNoPermission =>
      'Du kannst deine Kamera in diesem Kanal nicht einschalten';

  @override
  String get voiceControlScreenShareNoPermission =>
      'Du kannst deinen Bildschirm in diesem Kanal nicht teilen';

  @override
  String settingsA11yKeybindRecordFor(String action) {
    return 'Tastenkombination für $action aufzeichnen';
  }

  @override
  String settingsA11yKeybindClearFor(String action) {
    return 'Tastenkombination für $action löschen';
  }

  @override
  String get settingsA11yKeybindEnabled => 'Tastenkombination aktiviert';

  @override
  String settingsA11yKeybindEnabledFor(String action) {
    return 'Tastenkombination für $action aktiviert';
  }

  @override
  String get settingsA11yExpressionName => 'Name';

  @override
  String settingsA11yRename(String name) {
    return '$name umbenennen';
  }

  @override
  String get voiceA11yPipMoveTopLeft => 'Nach oben links verschieben';

  @override
  String get voiceA11yPipMoveTopRight => 'Nach oben rechts verschieben';

  @override
  String get voiceA11yPipMoveBottomLeft => 'Nach unten links verschieben';

  @override
  String get voiceA11yPipMoveBottomRight => 'Nach unten rechts verschieben';

  @override
  String voiceA11yScreenOf(String name) {
    return 'Bildschirm von $name';
  }

  @override
  String settingsA11yPercent(int value) {
    final intl.NumberFormat valueNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String valueString = valueNumberFormat.format(value);

    return '$valueString %';
  }

  @override
  String settingsA11ySoundVolume(String sound) {
    return 'Lautstärke für $sound';
  }

  @override
  String get voiceA11yYou => 'du';

  @override
  String get voiceA11yCameraOn => 'Kamera an';

  @override
  String get voiceA11ySharingScreen => 'teilt Bildschirm';

  @override
  String get voiceA11yFocused => 'fokussiert';

  @override
  String get voiceA11yMuteStream => 'Stream stummschalten';

  @override
  String voiceA11yMuteStreamOf(String name) {
    return 'Stream von $name stummschalten';
  }

  @override
  String get settingsWallpaperPresetSlate => 'Schiefer';

  @override
  String get settingsWallpaperPresetNavy => 'Marineblau';

  @override
  String get settingsWallpaperPresetForest => 'Waldgrün';

  @override
  String get settingsWallpaperPresetBurgundy => 'Burgunder';

  @override
  String get settingsWallpaperPresetPlum => 'Pflaume';

  @override
  String get settingsWallpaperPresetTeal => 'Petrol';

  @override
  String get settingsWallpaperPresetCharcoal => 'Anthrazit';

  @override
  String get settingsWallpaperPresetIndigo => 'Indigo';

  @override
  String get settingsWallpaperPresetDusk => 'Dämmerung';

  @override
  String get settingsWallpaperPresetOcean => 'Ozean';

  @override
  String get settingsWallpaperPresetEmber => 'Glut';

  @override
  String get settingsWallpaperPresetAurora => 'Polarlicht';

  @override
  String get settingsWallpaperPresetMidnight => 'Mitternacht';

  @override
  String get settingsWallpaperPresetGrape => 'Traube';

  @override
  String get navA11yMoveUp => 'Nach oben verschieben';

  @override
  String get navA11yMoveDown => 'Nach unten verschieben';

  @override
  String get navA11yAddToFolder => 'Zu Ordner hinzufügen…';

  @override
  String get navA11yChooseFolder => 'Ordner auswählen';

  @override
  String get navA11yRemoveFromFolder => 'Aus Ordner entfernen';

  @override
  String get navA11yFolder => 'Ordner';

  @override
  String get navA11yFolderContainsCurrent => 'enthält die aktuelle Community';

  @override
  String get navA11yInvitesPaused => 'Einladungen pausiert';

  @override
  String get navA11yGuildVoiceActive => 'Personen im Sprachkanal';

  @override
  String get navA11yGuildStreaming => 'jemand streamt';

  @override
  String get navA11yGuildVideoActive => 'Video an';

  @override
  String get navA11yGuildStageLive => 'Bühne live';

  @override
  String get navA11yUnreadMentions => 'Erwähnungen';

  @override
  String get navA11yJumpToUnreadAbove => 'Springt zum ungelesenen Eintrag oben';

  @override
  String get navA11yJumpToUnreadBelow =>
      'Springt zum ungelesenen Eintrag unten';

  @override
  String get navA11yShowChat => 'Chat anzeigen';

  @override
  String get navA11yWindowMinimize => 'Minimieren';

  @override
  String get navA11yWindowMaximize => 'Maximieren';

  @override
  String get navA11yWindowRestore => 'Wiederherstellen';

  @override
  String get navA11yFilterActive => 'gefiltert';

  @override
  String navA11yPage(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Seite $pageString';
  }

  @override
  String get navA11yMorePages => 'Weitere Seiten';

  @override
  String get navA11yViewFullProfile => 'Öffnet vollständiges Profil';

  @override
  String get navA11yProfileBanner => 'Profilbanner';

  @override
  String get navA11ySignInPage => 'Anmeldeseite';

  @override
  String get navA11yAllPermissions => 'Alle Berechtigungen';

  @override
  String get uiA11yEightCharacterCodeHint => '8-stelliger Code';

  @override
  String mediaA11yHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Stunden',
      one: '1 Stunde',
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
      other: '$countString Minuten',
      one: '1 Minute',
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
      other: '$countString Sekunden',
      one: '1 Sekunde',
    );
    return '$_temp0';
  }

  @override
  String mediaA11yPositionOfDuration(String position, String duration) {
    return '$position von $duration';
  }

  @override
  String get mediaA11ySeekBar => 'Wiedergabeposition';

  @override
  String mediaA11yPlayVideoNamed(String name) {
    return 'Video abspielen: $name';
  }

  @override
  String mediaA11yGridImage(String name, int position, int total) {
    final intl.NumberFormat positionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String positionString = positionNumberFormat.format(position);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$name, Bild $positionString von $totalString';
  }

  @override
  String mediaA11yGridVideo(String name, int position, int total) {
    final intl.NumberFormat positionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String positionString = positionNumberFormat.format(position);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$name, Video $positionString von $totalString';
  }

  @override
  String chatA11yReactionChip(String emoji, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Reaktionen',
      one: '1 Reaktion',
    );
    return '$emoji, $_temp0';
  }

  @override
  String get chatA11yShowWhoReacted => 'Anzeigen, wer reagiert hat';

  @override
  String get chatA11ySpoilerRevealed => 'Spoiler aufgedeckt';

  @override
  String get chatA11ySpoilerHidden => 'Spoiler, verborgen';

  @override
  String get mediaA11yEmbedImage => 'Bild';

  @override
  String mediaA11yEmbedImageNamed(String title) {
    return 'Bild: $title';
  }

  @override
  String get uiA11yShowDetails => 'Details anzeigen';

  @override
  String uiA11yEmojiNamed(String name) {
    return '$name-Emoji';
  }

  @override
  String get uiA11yRecoveryKeyHint => '32 Zeichen in 8 Gruppen zu je 4';

  @override
  String forumA11yReactionCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Reaktionen',
      one: '1 Reaktion',
    );
    return '$_temp0';
  }

  @override
  String get forumA11yYouReacted => 'Du hast reagiert';

  @override
  String get forumA11yRemoveReaction => 'Standardreaktion entfernen';

  @override
  String get uiColorHexHelper =>
      'Gib eine Hex-Farbe ein oder nutze den Farbwähler.';

  @override
  String get uiColorInvalid =>
      'Ungültige Farbe. Versuche einen Hex-Wert wie #FF5733.';

  @override
  String voiceA11yStreamVolumeMuted(int value) {
    final intl.NumberFormat valueNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String valueString = valueNumberFormat.format(value);

    return 'Stummgeschaltet, $valueString %';
  }

  @override
  String get voiceA11yPages => 'Seiten';

  @override
  String voiceA11yPipWidth(int width) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);

    return '$widthString Pixel breit';
  }

  @override
  String get navA11yConnectionVerified => 'verifiziert';

  @override
  String get navA11yConnectionUnverified => 'nicht verifiziert';

  @override
  String get stageDeclineInviteToSpeak => 'Einladung zum Sprechen ablehnen';

  @override
  String stageJoinChannelLabel(String channel) {
    return '$channel beitreten';
  }

  @override
  String get stageStartTitle => 'Bereit, live zu gehen?';

  @override
  String get stageStartSubtitle =>
      'Andere sehen das Thema in der Kanalliste und auf der Bühne.';

  @override
  String stageInvitedDialogBody(String channel) {
    return 'Alle in $channel werden dich hören können.';
  }

  @override
  String get stageMusicTurnOff => 'Musik ausschalten';

  @override
  String get stageMusicTurnOn => 'Musik einschalten';

  @override
  String get stageMusicLive => 'Musik ist aus, während die Bühne live ist';

  @override
  String get stageMusicDeafened =>
      'Musik ist aus, während dein Ton deaktiviert ist';

  @override
  String get stageMusicMicOn =>
      'Musik ist aus, während dein Mikrofon aktiv ist';

  @override
  String get stageMusicStreamer => 'Musik ist im Streamer-Modus aus';

  @override
  String get stageMusicMenu => 'Hintergrundmusik';

  @override
  String get stageShowMyOwnCamera => 'Meine eigene Kamera anzeigen';

  @override
  String get stageNobodyOnStageLine => 'Niemand ist auf der Bühne';

  @override
  String stageTwoSpeakers(String first, String second) {
    return '$first und $second';
  }

  @override
  String get stageLiveCardOpenStage => 'Bühne öffnen';

  @override
  String get stageLiveCardViewing => 'Du siehst diese Bühne an';

  @override
  String get stageLiveCardListening => 'Du hörst zu';

  @override
  String get stageLiveCardOnStage => 'Du bist auf der Bühne';

  @override
  String get stageLiveCardShowAgain => 'Wieder anzeigen';

  @override
  String stageLiveCardEndedAt(String time) {
    return 'Beendet um $time';
  }

  @override
  String get stageLiveCardHidden => 'Aus der Liste ausgeblendet';

  @override
  String get stageLiveCardNoTopic => 'Noch kein Thema';

  @override
  String get stageLiveCardJoining => 'Beitreten…';

  @override
  String get stageWelcomeTitle => 'Du bist als Zuhörer beigetreten';

  @override
  String get stageWelcomeBody =>
      'Du bist vorerst zum Zuhören hier. Hebe die Hand, wenn du etwas sagen möchtest, dann kann ein Moderator dich auf die Bühne holen.';

  @override
  String get stageWelcomeConfirm => 'Zuhören starten';

  @override
  String get stageInStageStatus => 'Auf der Bühne';

  @override
  String get stagePanelVideo => 'Video';

  @override
  String get stagePanelScreen => 'Bildschirm';

  @override
  String get stageCameraSpeakersOnly =>
      'Nur Personen auf der Bühne können die Kamera einschalten';

  @override
  String get stageScreenSpeakersOnly =>
      'Nur Personen auf der Bühne können ihren Bildschirm teilen';

  @override
  String get stageWaitingTitle => 'Warten auf den Start der Bühne';

  @override
  String get stageWaitingModerator => 'Geh live, sobald du bereit bist.';

  @override
  String get stageWaitingListener => 'Ein Moderator startet sie in Kürze.';

  @override
  String stageWaitingOne(String name) {
    return '$name wartet';
  }

  @override
  String stageWaitingTwo(String first, String second) {
    return '$first und $second warten';
  }

  @override
  String stageWaitingMany(String name, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString weitere Personen',
      one: '$countString weitere Person',
    );
    return '$name und $_temp0 warten';
  }

  @override
  String get settingsAlwaysShowCallControlsLabel =>
      'Anrufsteuerung immer anzeigen';

  @override
  String get settingsAlwaysShowCallControlsDescription =>
      'Lässt Anrufsteuerung und Kachel-Schaltflächen während Anrufen sichtbar, statt sie bei Inaktivität auszublenden.';

  @override
  String get navA11yTyping => 'tippt';

  @override
  String get composerPlusCreatePoll => 'Umfrage erstellen';

  @override
  String get pollCreateTitle => 'Umfrage erstellen';

  @override
  String get pollCreatePost => 'Veröffentlichen';

  @override
  String get pollCreateQuestionLabel => 'Frage';

  @override
  String get pollCreateQuestionHint => 'Was möchtest du fragen?';

  @override
  String get pollCreateQuestionRequired => 'Gib eine Frage ein.';

  @override
  String get pollCreateAnswersLabel => 'Antworten';

  @override
  String pollCreateAnswerHint(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Antwort $numberString';
  }

  @override
  String get pollCreateAnswerRequired => 'Füge mindestens eine Antwort hinzu.';

  @override
  String get pollCreateAddAnswer => 'Antwort hinzufügen';

  @override
  String pollCreateRemoveAnswer(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Antwort $numberString entfernen';
  }

  @override
  String get pollCreateAddEmoji => 'Emoji hinzufügen';

  @override
  String get pollCreateAddEmojiToQuestion => 'Emoji zur Frage hinzufügen';

  @override
  String get pollCreateChangeEmoji => 'Emoji ändern';

  @override
  String get pollCreateRemoveEmoji => 'Emoji entfernen';

  @override
  String get pollCreateDurationLabel => 'Dauer';

  @override
  String get pollCreateAllowMultiple => 'Mehrere Antworten erlauben';

  @override
  String get pollCreateVotesLabel => 'Stimmen';

  @override
  String get pollCreateVotesPublic => 'Öffentlich';

  @override
  String get pollCreateVotesAnonymous => 'Anonym';

  @override
  String get pollCreateMoreOptions => 'Weitere Optionen';

  @override
  String get pollCreateShowResultsLabel => 'Ergebnisse anzeigen';

  @override
  String get pollCreateResultsAlways => 'Immer';

  @override
  String get pollCreateResultsAlwaysHint =>
      'Alle sehen die Stimmenzahlen, solange die Umfrage offen ist.';

  @override
  String get pollCreateResultsAfterVoting => 'Nach der Abstimmung';

  @override
  String get pollCreateResultsAfterVotingHint =>
      'Teilnehmer sehen die Stimmenzahlen, sobald sie abgestimmt haben.';

  @override
  String get pollCreateResultsAfterEnd => 'Wenn die Umfrage endet';

  @override
  String get pollCreateResultsAfterEndHint =>
      'Stimmenzahlen bleiben verborgen, bis die Umfrage endet.';

  @override
  String get pollCreateResultsSummaryAlways => 'Ergebnisse immer sichtbar';

  @override
  String get pollCreateResultsSummaryAfterVoting =>
      'Ergebnisse nach Abstimmung sichtbar';

  @override
  String get pollCreateResultsSummaryAfterEnd =>
      'Ergebnisse nach Ende sichtbar';

  @override
  String pollCreateSummaryWithMultiple(String results) {
    return '$results, mehrere Antworten erlaubt';
  }

  @override
  String get pollCreateSettingsFixed =>
      'Nach dem Veröffentlichen nicht mehr änderbar.';

  @override
  String pollDurationHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Stunden',
      one: '$countString Stunde',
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
      other: '$countString Tage',
      one: '$countString Tag',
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
      other: '$countString Wochen',
      one: '$countString Woche',
    );
    return '$_temp0';
  }

  @override
  String get pollSelectOneAnswer => 'Eine Antwort auswählen';

  @override
  String get pollSelectMultipleAnswers =>
      'Eine oder mehrere Antworten auswählen';

  @override
  String get pollPrivacyPublic =>
      'Öffentliche Umfrage. Alle in diesem Kanal können sehen, wie du abstimmst.';

  @override
  String get pollPrivacyModerators =>
      'Anonyme Umfrage. Moderatoren können sehen, wie du abstimmst, andere Mitglieder nicht.';

  @override
  String get pollPrivacyAnonymous =>
      'Anonyme Umfrage. Andere Mitglieder und Moderatoren können nicht sehen, wie du abstimmst.';

  @override
  String get pollPrivacyAnonymousGroup =>
      'Anonyme Umfrage. Andere Personen in dieser Gruppe können nicht sehen, wie du abstimmst.';

  @override
  String get pollPrivacySmallGroup =>
      'In einer kleinen Gruppe kann das Ändern der Anzahl deine Stimme verraten.';

  @override
  String get pollResultsAfterVoting =>
      'Ergebnisse werden angezeigt, nachdem du abgestimmt hast.';

  @override
  String get pollResultsAfterEnd =>
      'Ergebnisse werden angezeigt, wenn die Umfrage endet.';

  @override
  String get pollClosed => 'Umfrage beendet';

  @override
  String get pollVote => 'Abstimmen';

  @override
  String get pollRemoveVote => 'Stimme entfernen';

  @override
  String get pollShowResults => 'Ergebnisse anzeigen';

  @override
  String get pollGoBack => 'Zurück';

  @override
  String pollShowVoters(String answer) {
    return 'Wähler für $answer anzeigen';
  }

  @override
  String get pollYourVote => 'Deine Stimme';

  @override
  String get pollWinningAnswer => 'Gewinnende Antwort';

  @override
  String get pollTiedForMostVotes => 'Gleichstand bei den meisten Stimmen';

  @override
  String pollVoteCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Stimmen',
      one: '$countString Stimme',
    );
    return '$_temp0';
  }

  @override
  String get pollNoVotesYet => 'Noch keine Stimmen';

  @override
  String pollAnswerVotes(String answer, String votes) {
    return '$answer, $votes';
  }

  @override
  String get pollLessThanAMinuteLeft => 'Weniger als eine Minute übrig';

  @override
  String pollMinutesLeft(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString Minuten übrig',
      one: '$countString Minute übrig',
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
      other: '$countString Stunden übrig',
      one: '$countString Stunde übrig',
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
      other: '$countString Tage übrig',
      one: '$countString Tag übrig',
    );
    return '$_temp0';
  }

  @override
  String get pollEnd => 'Umfrage jetzt beenden';

  @override
  String get pollEndTitle => 'Umfrage jetzt beenden?';

  @override
  String get pollEndBody =>
      'Die Abstimmung endet sofort und alle sehen das Endergebnis.';

  @override
  String get pollEndConfirm => 'Umfrage beenden';

  @override
  String get pollEndFailed =>
      'Die Umfrage konnte nicht beendet werden. Versuche es erneut.';

  @override
  String get pollVoteTimedOut =>
      'Während eines Timeouts kannst du nicht an Umfragen teilnehmen.';

  @override
  String get pollVoteEnded => 'Diese Umfrage ist bereits beendet.';

  @override
  String get pollVoteUnknownAnswer =>
      'Diese Antwort gehört nicht zu dieser Umfrage.';

  @override
  String get pollVoteSingleAnswer => 'Diese Umfrage erlaubt nur eine Antwort.';

  @override
  String get pollVoteLimitReached =>
      'Diese Antwort hat bereits die maximale Stimmenzahl erreicht.';

  @override
  String get pollVoteFailed =>
      'Deine Stimme konnte nicht gezählt werden. Versuche es erneut.';

  @override
  String get pollVoteAddEmail =>
      'Füge eine E-Mail-Adresse hinzu, um an Umfragen teilzunehmen.';

  @override
  String get pollVoteConfirmEmail =>
      'Bestätige deine E-Mail-Adresse, um an Umfragen teilzunehmen.';

  @override
  String get pollsUnavailable =>
      'Umfragen sind für dein Konto nicht verfügbar.';

  @override
  String get pollResultTied => 'Unentschieden';

  @override
  String get pollResultTiedAnswers => 'Gleichauf liegende Antworten';

  @override
  String pollResultTiedPercent(String percent) {
    return 'Je $percent';
  }

  @override
  String get pollResultNoVotes => 'Es gab keine Stimmen';

  @override
  String get pollResultViewPoll => 'Umfrage ansehen';

  @override
  String systemPollClosed(String username, String question) {
    return 'Die Umfrage $question von $username wurde beendet.';
  }

  @override
  String notificationPollPreview(String question) {
    return 'Umfrage: $question';
  }

  @override
  String notificationPollClosedPreview(String question) {
    return 'Umfrage beendet: $question';
  }

  @override
  String get permissionCreatePolls => 'Umfragen erstellen';

  @override
  String get permissionCreatePollsDescription =>
      'Umfragen veröffentlichen, über die Mitglieder abstimmen können.';

  @override
  String get permissionCreatePollsChannelDescription =>
      'Umfragen in diesem Kanal veröffentlichen.';

  @override
  String get permissionSeeVotesOnAnonymousPolls =>
      'Stimmen bei anonymen Umfragen sehen';

  @override
  String get permissionSeeVotesOnAnonymousPollsDescription =>
      'Sehen, wer bei anonymen Umfragen für welche Antwort gestimmt hat, in Kanälen, in denen „Moderatoren können anonyme Stimmen sehen“ aktiviert ist.';

  @override
  String get permissionSeeVotesOnAnonymousPollsChannelDescription =>
      'Sehen, wer bei anonymen Umfragen in diesem Kanal für welche Antwort gestimmt hat, sofern „Moderatoren können anonyme Stimmen sehen“ aktiviert ist.';

  @override
  String get selfAssignableRolesPageTitle => 'Rollen';

  @override
  String get selfAssignableRolesNotAvailableTitle =>
      'Hier gibt es nichts auszuwählen';

  @override
  String get selfAssignableRolesNotAvailableBody =>
      'Diese Community hat keine Rollen, die du auswählen kannst.';

  @override
  String get selfAssignableRolesIntro =>
      'Wähle Rollen für dich selbst aus. Du kannst sie jederzeit ändern.';

  @override
  String get selfAssignableRolesEmptySectionHint =>
      'Mitglieder können diesen Abschnitt erst sehen, wenn er mindestens eine Rolle enthält.';

  @override
  String get selfAssignableRolesPickOne => 'Eine auswählen';

  @override
  String selfAssignableRolesPickUpTo(int count) {
    return 'Bis zu $count auswählen';
  }

  @override
  String get selfAssignableRolesLockedSectionHint =>
      'Nur Mitglieder mit einer erforderlichen Rolle können diesen Abschnitt sehen.';

  @override
  String get selfAssignableRolesNoSectionsForEditors =>
      'Füge einen Abschnitt mit Text und Rollen hinzu, damit Mitglieder diese Rollen hier auswählen können.';

  @override
  String get selfAssignableRolesNoRolesToPick =>
      'Derzeit gibt es keine Rollen zur Auswahl.';

  @override
  String get selfAssignableRolesAddSection => 'Abschnitt hinzufügen';

  @override
  String get selfAssignableRolesEditSections => 'Abschnitte bearbeiten';

  @override
  String get selfAssignableRolesCantPickYetTitle =>
      'Du kannst noch keine Rollen auswählen';

  @override
  String get selfAssignableRolesAccountTooNew =>
      'Dein Konto ist noch zu neu, um in dieser Community Rollen auszuwählen.';

  @override
  String get selfAssignableRolesNotMemberLongEnough =>
      'Du bist noch nicht lange genug Mitglied dieser Community, um Rollen auszuwählen.';

  @override
  String get selfAssignableRolesTimedOut =>
      'Während eines Timeouts kannst du keine Rollen auswählen.';

  @override
  String get selfAssignableRolesFinishAccount =>
      'Schließe die Einrichtung deines Kontos ab, um in dieser Community Rollen auszuwählen.';

  @override
  String get selfAssignableRolesRoleElevated =>
      'Rollen mit Moderations- oder Admin-Berechtigungen können nicht selbst zuweisbar sein.';

  @override
  String get selfAssignableRolesRoleAboveModerators =>
      'Selbst zuweisbare Rollen müssen unterhalb aller Rollen mit Moderationsberechtigungen stehen.';

  @override
  String selfAssignableRolesSectionNumber(int sectionNumber) {
    return 'Abschnitt $sectionNumber';
  }

  @override
  String selfAssignableRolesMoveSectionUp(int sectionNumber) {
    return 'Abschnitt $sectionNumber nach oben verschieben';
  }

  @override
  String selfAssignableRolesMoveSectionDown(int sectionNumber) {
    return 'Abschnitt $sectionNumber nach unten verschieben';
  }

  @override
  String selfAssignableRolesDeleteSection(int sectionNumber) {
    return 'Abschnitt $sectionNumber löschen';
  }

  @override
  String selfAssignableRolesAddRoleToSection(int sectionNumber) {
    return 'Rolle zu Abschnitt $sectionNumber hinzufügen';
  }

  @override
  String selfAssignableRolesAddRequiredRoleToSection(int sectionNumber) {
    return 'Rolle zu den erforderlichen Rollen von Abschnitt $sectionNumber hinzufügen';
  }

  @override
  String get selfAssignableRolesCantOpenSection =>
      'Einige Rollen in diesem Abschnitt stehen über deiner höchsten Rolle. Du kannst ihn nicht für weitere Mitglieder öffnen.';

  @override
  String get selfAssignableRolesSectionTextPlaceholder =>
      'Erkläre Mitgliedern, wofür diese Rollen gedacht sind';

  @override
  String selfAssignableRolesRemoveRoleFromSection(String roleName) {
    return '$roleName aus diesem Abschnitt entfernen';
  }

  @override
  String selfAssignableRolesMoveRole(String roleName) {
    return '$roleName verschieben';
  }

  @override
  String selfAssignableRolesRoleDescriptionLabel(String roleName) {
    return 'Beschreibung für $roleName';
  }

  @override
  String get selfAssignableRolesRoleDescriptionPlaceholder =>
      'Beschreibung (optional)';

  @override
  String get selfAssignableRolesAddAtLeastOneRole =>
      'Füge mindestens eine Rolle hinzu.';

  @override
  String get selfAssignableRolesRoleLimitLabel => 'Mitglieder können auswählen';

  @override
  String get selfAssignableRolesRoleLimitAny => 'Beliebig viele Rollen';

  @override
  String get selfAssignableRolesRoleLimitOne => 'Nur eine Rolle';

  @override
  String selfAssignableRolesRoleLimitUpTo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Rollen',
      one: '$count Rolle',
    );
    return 'Bis zu $_temp0';
  }

  @override
  String get selfAssignableRolesRequiredRolesLabel =>
      'Nur anzeigen für Mitglieder mit';

  @override
  String get selfAssignableRolesEveryoneCanSee =>
      'Alle können diesen Abschnitt sehen.';

  @override
  String selfAssignableRolesStopRequiringRole(String roleName) {
    return '$roleName nicht mehr voraussetzen';
  }

  @override
  String get selfAssignableRolesNoSectionsYet =>
      'Noch keine Abschnitte. Füge einen hinzu, damit Mitglieder sich selbst Rollen geben können.';

  @override
  String get selfAssignableRolesNoRolesToAdd => 'Keine Rollen zum Hinzufügen';

  @override
  String get selfAssignableRolesSwitchLabel => 'Selbst zuweisbare Rollen';

  @override
  String get selfAssignableRolesSwitchDescription =>
      'Mitglieder können auf der Rollen-Seite selbst Rollen auswählen.';

  @override
  String get selfAssignableRolesRoleIsSelfAssignable =>
      'Mitglieder können diese Rolle auf der Rollen-Seite auswählen.';

  @override
  String get selfAssignableRolesRoleBlockedElevated =>
      'Diese Rolle steht auf der Rollen-Seite, kann aber von Mitgliedern nicht ausgewählt werden, solange sie Moderationsberechtigungen besitzt.';

  @override
  String get selfAssignableRolesRoleBlockedAboveModerators =>
      'Diese Rolle steht auf der Rollen-Seite, kann aber erst ausgewählt werden, wenn sie unterhalb aller Rollen mit Moderationsberechtigungen steht.';

  @override
  String get selfAssignableRolesPageLinkHint => 'Öffnet die Rollen-Seite';

  @override
  String get auditLogGuildSelfAssignableRolesTurnedOn =>
      'Selbst zuweisbare Rollen aktiviert';

  @override
  String get auditLogGuildSelfAssignableRolesTurnedOff =>
      'Selbst zuweisbare Rollen deaktiviert';

  @override
  String get auditLogGuildSelfAssignableRoleSectionsChanged =>
      'Abschnitte für selbst zuweisbare Rollen geändert';

  @override
  String get selfAssignableRolesSectionDescriptionLabel => 'Beschreibung';

  @override
  String get selfAssignableRolesAddRole => 'Rolle hinzufügen';

  @override
  String get selfAssignableRolesRolesLabel => 'Rollen';

  @override
  String auditLogSummaryMemberOwnRolesUpdate(String actor) {
    return '$actor hat die eigenen Rollen aktualisiert.';
  }

  @override
  String auditLogSummaryMemberSelfAssignedRolesUpdate(String actor) {
    return '$actor hat die selbst zugewiesenen Rollen aktualisiert.';
  }

  @override
  String selfAssignableRolesSectionOptions(int sectionNumber) {
    return 'Optionen für Abschnitt $sectionNumber';
  }

  @override
  String get selfAssignableRolesEditRoleHint =>
      'Beschreibung bearbeiten oder entfernen';

  @override
  String favoriteItemsAutoNameImageFrom(String name) {
    return 'Bild von $name';
  }

  @override
  String favoriteItemsAutoNameGifFrom(String name) {
    return 'GIF von $name';
  }

  @override
  String favoriteItemsAutoNameVideoFrom(String name) {
    return 'Video von $name';
  }

  @override
  String favoriteItemsAutoNameAudioFrom(String name) {
    return 'Audio von $name';
  }

  @override
  String favoriteItemsAutoNameStickerFrom(String name) {
    return 'Sticker von $name';
  }

  @override
  String favoriteItemsAutoNameLinkFrom(String name) {
    return 'Link von $name';
  }

  @override
  String get favoriteItemsKindImage => 'Bild';

  @override
  String get favoriteItemsKindGif => 'GIF';

  @override
  String get favoriteItemsKindVideo => 'Video';

  @override
  String get favoriteItemsKindAudio => 'Audio';

  @override
  String get favoriteItemsKindSticker => 'Sticker';

  @override
  String get favoriteItemsKindLink => 'Link';

  @override
  String get favoriteItemsAddedToast => 'Zu Favoriten hinzugefügt';

  @override
  String get favoriteItemsOpenAction => 'Öffnen';

  @override
  String get favoriteItemsRemovedToast => 'Aus Favoriten entfernt';

  @override
  String favoriteItemsRemovedManyToast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Favoriten entfernt',
      one: '$count Favorit entfernt',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsUndo => 'Rückgängig';

  @override
  String get favoriteItemsCouldNotAdd =>
      'Konnte nicht zu Favoriten hinzugefügt werden. Versuche es erneut.';

  @override
  String get favoriteItemsCouldNotRemove =>
      'Konnte nicht aus Favoriten entfernt werden. Versuche es erneut.';

  @override
  String favoriteItemsCouldNotRemoveMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count Favoriten konnten nicht entfernt werden. Versuche es erneut.',
      one: '$count Favorit konnte nicht entfernt werden. Versuche es erneut.',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsCouldNotSave =>
      'Deine Änderungen konnten nicht gespeichert werden. Versuche es erneut.';

  @override
  String favoriteItemsRestoredToast(String name) {
    return '$name wiederhergestellt';
  }

  @override
  String favoriteItemsRestoreMismatch(String name) {
    return '$name konnte nicht wiederhergestellt werden. Die Kopie auf diesem Computer ist eine andere Datei.';
  }

  @override
  String favoriteItemsRestoreTooLarge(String name, String limit) {
    return '$name ist zu groß zum Wiederherstellen. Das Limit liegt bei $limit.';
  }

  @override
  String favoriteItemsRestoreFailed(String name) {
    return '$name konnte nicht wiederhergestellt werden. Versuche es erneut.';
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
  String get favoriteItemsAddToFavorites => 'Zu Favoriten hinzufügen';

  @override
  String get favoriteItemsRemoveFromFavorites => 'Aus Favoriten entfernen';

  @override
  String get favoritesChannelsTitle => 'Favorisierte Kanäle';

  @override
  String get favoritesAddToFavoriteChannels =>
      'Zu favorisierten Kanälen hinzufügen';

  @override
  String get favoritesRemoveFromFavoriteChannels =>
      'Aus favorisierten Kanälen entfernen';

  @override
  String get emojiMenuPinToTop => 'Oben anpinnen';

  @override
  String get emojiMenuUnpinFromTop => 'Von oben lösen';

  @override
  String get stickerMenuPinToTop => 'Oben anpinnen';

  @override
  String get stickerMenuUnpinFromTop => 'Von oben lösen';

  @override
  String get bookmarksSearchPlaceholder => 'Lesezeichen durchsuchen';

  @override
  String get bookmarksOnlyWithFiles => 'Nur mit Dateien';

  @override
  String get bookmarksNoLongerAvailable => 'Nicht mehr verfügbar';

  @override
  String get bookmarksEditedAfterSave => 'Nach dem Speichern bearbeitet';

  @override
  String bookmarksSavedOn(String date) {
    return 'Gespeichert am $date';
  }

  @override
  String bookmarksCopyTakenOn(String date) {
    return 'Kopie erstellt am $date';
  }

  @override
  String get bookmarksPoll => 'Umfrage';

  @override
  String get bookmarksFromAdultChannel => 'Aus einem 18+-Kanal';

  @override
  String get bookmarksEditLabel => 'Bezeichnung bearbeiten';

  @override
  String get bookmarksAddALabel => 'Bezeichnung hinzufügen';

  @override
  String get bookmarksPartialSearch =>
      'Es wurden nur deine neuesten Lesezeichen durchsucht.';

  @override
  String get bookmarksLoadFailed => 'Lesezeichen konnten nicht geladen werden';

  @override
  String get bookmarksCouldNotChange =>
      'Das Lesezeichen konnte nicht geändert werden. Versuche es erneut.';

  @override
  String get bookmarksEmptyTitle => 'Noch keine Lesezeichen';

  @override
  String get bookmarksEndTitle => 'Du bist am Ende angelangt';

  @override
  String get bookmarksEndText => 'Das waren alle.';

  @override
  String get bookmarksCopyText => 'Text kopieren';

  @override
  String get bookmarksLostAccess =>
      'Du hast den Zugriff auf diese gespeicherte Nachricht verloren. Entfernen?';

  @override
  String get bookmarksRemove => 'Entfernen';

  @override
  String bookmarksJumpTo(String name) {
    return 'Zu $name springen';
  }

  @override
  String bookmarksGroupMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Mitglieder',
      one: '$count Mitglied',
    );
    return '$_temp0';
  }

  @override
  String get bookmarksDirectMessage => 'Direktnachricht';

  @override
  String bookmarksLabel(String label) {
    return 'Bezeichnung: $label';
  }

  @override
  String get favoriteItemsTab => 'Favoriten';

  @override
  String get favoriteItemsSearchPlaceholder => 'Favoriten durchsuchen';

  @override
  String get favoriteItemsOptions => 'Favoriten-Optionen';

  @override
  String get favoriteItemsSend => 'Senden';

  @override
  String get favoriteItemsRename => 'Umbenennen';

  @override
  String get favoriteItemsEditTags => 'Tags bearbeiten';

  @override
  String get favoriteItemsCopyLink => 'Link kopieren';

  @override
  String get favoriteItemsJumpToMessage => 'Zur Nachricht springen';

  @override
  String get favoriteItemsShowInFolder => 'Im Ordner anzeigen';

  @override
  String get favoriteItemsDownload => 'Herunterladen';

  @override
  String get favoriteItemsDownloadFailed =>
      'Konnte nicht heruntergeladen werden. Versuche es erneut.';

  @override
  String get favoriteItemsRestore => 'Wiederherstellen';

  @override
  String get favoriteItemsUploadAgain => 'Erneut hochladen';

  @override
  String get favoriteItemsFileMissing => 'Datei fehlt';

  @override
  String favoriteItemsNamedFileMissing(String name) {
    return '$name, Datei fehlt';
  }

  @override
  String favoriteItemsMeta(String kind, String detail) {
    return '$kind, $detail';
  }

  @override
  String favoriteItemsAddedOn(String date) {
    return 'Hinzugefügt am $date';
  }

  @override
  String favoriteItemsRestoreItem(String name) {
    return '$name wiederherstellen';
  }

  @override
  String favoriteItemsSendItem(String name) {
    return '$name senden';
  }

  @override
  String get favoriteItemsName => 'Name';

  @override
  String get favoriteItemsTags => 'Tags';

  @override
  String get favoriteItemsAltText => 'Alternativtext';

  @override
  String get favoriteItemsAltTextPlaceholder =>
      'Beschreibe es für Menschen mit Screenreadern';

  @override
  String get favoriteItemsTagsPlaceholder => 'Tags mit Kommas trennen';

  @override
  String get favoriteItemsSortBy => 'Sortieren nach';

  @override
  String get favoriteItemsType => 'Typ';

  @override
  String get favoriteItemsExport => 'Favoriten exportieren';

  @override
  String get favoriteItemsImport => 'Favoriten importieren';

  @override
  String get favoriteItemsSettings => 'Favoriten-Einstellungen';

  @override
  String get favoriteItemsOpenFavorites => 'Favoriten öffnen';

  @override
  String get favoriteItemsEmptyTitle => 'Noch keine Favoriten';

  @override
  String get favoriteItemsEmptyHintDesktop =>
      'Fahre über ein Medium und wähle den Stern oder klicke mit der rechten Maustaste darauf';

  @override
  String get favoriteItemsEmptyHintTouch =>
      'Halte ein Medium gedrückt und tippe auf „Zu Favoriten hinzufügen“';

  @override
  String get favoriteItemsNoResults => 'Keine Ergebnisse';

  @override
  String get favoriteItemsTryAnotherSearch =>
      'Versuche ein anderes Wort oder zeige alle Typen an.';

  @override
  String get favoriteItemsTryAnotherWord => 'Versuche ein anderes Wort.';

  @override
  String get favoriteItemsCheckConnection =>
      'Überprüfe deine Verbindung und versuche es erneut.';

  @override
  String get favoriteItemsLoadFailed =>
      'Favoriten konnten nicht geladen werden';

  @override
  String get favoriteItemsLoadStale =>
      'Favoriten konnten nicht aktualisiert werden. Die angezeigten Einträge sind möglicherweise veraltet.';

  @override
  String get favoriteItemsTryAgain => 'Erneut versuchen';

  @override
  String get favoriteItemsDone => 'Fertig';

  @override
  String favoriteItemsResultsFor(int count, String query) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Ergebnisse für „$query“ in Namen und Tags',
      one: '$count Ergebnis für „$query“ in Namen und Tags',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsFirstTitle => 'Dein erster Favorit ist da';

  @override
  String get favoriteItemsFirstText =>
      'Alles, was du hinzufügst, erscheint in diesem Tab. Wähle einen Eintrag zum Senden aus oder benenne ihn über das Menü um und füge Tags hinzu.';

  @override
  String get favoriteItemsFirstTextTouch =>
      'Alles, was du hinzufügst, erscheint in diesem Tab. Tippe einen Eintrag zum Senden an oder halte ihn gedrückt zum Umbenennen oder Taggen.';

  @override
  String get favoriteItemsUploadFile => 'Datei hochladen';

  @override
  String get favoriteItemsDropToAdd =>
      'Dateien hier ablegen, um sie zu Favoriten hinzuzufügen';

  @override
  String favoriteItemsUploadingOne(String name, double percent) {
    final intl.NumberFormat percentNumberFormat =
        intl.NumberFormat.percentPattern(localeName);
    final String percentString = percentNumberFormat.format(percent);

    return '$name wird hochgeladen ($percentString)';
  }

  @override
  String favoriteItemsUploadingMany(int done, int total, double percent) {
    final intl.NumberFormat percentNumberFormat =
        intl.NumberFormat.percentPattern(localeName);
    final String percentString = percentNumberFormat.format(percent);

    return 'Lade $done von $total hoch ($percentString)';
  }

  @override
  String get favoriteItemsUploadingSpoken =>
      'Dateien werden zu Favoriten hochgeladen';

  @override
  String favoriteItemsUploaded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Dateien zu Favoriten hinzugefügt',
      one: '$count Datei zu Favoriten hinzugefügt',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsUploadAlreadyFavorite(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Dateien waren bereits in deinen Favoriten',
      one: '$count Datei war bereits in deinen Favoriten',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsUploadTooLarge(String name, String limit) {
    return '$name ist zu groß für Favoriten. Das Limit liegt bei $limit.';
  }

  @override
  String favoriteItemsUploadUnsupported(String name) {
    return '$name kann nicht zu Favoriten hinzugefügt werden. Wähle eine Bild-, GIF-, Video- oder Audiodatei.';
  }

  @override
  String favoriteItemsUploadFailed(String name) {
    return '$name konnte nicht zu Favoriten hinzugefügt werden. Versuche es erneut.';
  }

  @override
  String get favoriteItemsUploadCancelled => 'Upload abgebrochen';

  @override
  String get favoriteItemsAddFromLink => 'Per Link hinzufügen';

  @override
  String get favoriteItemsLinkLabel => 'Link';

  @override
  String get favoriteItemsLinkAdd => 'Hinzufügen';

  @override
  String get favoriteItemsLinkInvalid =>
      'Gib einen Link ein, der mit http:// oder https:// beginnt.';

  @override
  String favoriteItemsOpenPreview(String title) {
    return '$title öffnen';
  }

  @override
  String get favoriteItemsGotIt => 'Verstanden';

  @override
  String favoriteItemsShowingNewest(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Zeige Ergebnisse aus deinen neuesten $countString Favoriten';
  }

  @override
  String get favoriteItemsFilterAll => 'Alle Favoriten';

  @override
  String get favoriteItemsFilterImages => 'Bilder';

  @override
  String get favoriteItemsFilterGifs => 'GIFs';

  @override
  String get favoriteItemsFilterVideos => 'Videos';

  @override
  String get favoriteItemsFilterStickers => 'Sticker';

  @override
  String get favoriteItemsFilterLinks => 'Links';

  @override
  String get favoriteItemsFilterAudio => 'Audio';

  @override
  String get favoriteItemsRecentlyUsed => 'Zuletzt verwendet';

  @override
  String get favoriteItemsSortAdded => 'Zuletzt hinzugefügt';

  @override
  String get favoriteItemsSortName => 'Name';

  @override
  String get favoriteItemsSortSize => 'Größe';

  @override
  String get favoriteItemsToggleShortcut => 'Favoriten umschalten';

  @override
  String get favoriteItemsShowButton => 'Favoriten-Schaltfläche anzeigen';

  @override
  String get favoriteItemsPinned => 'Angepinnt';

  @override
  String get favoriteItemsCopiesOnThisComputer => 'Kopien auf diesem Computer';

  @override
  String get favoriteItemsCopiesOffTitle =>
      'Kopien auf diesem Computer sind aus';

  @override
  String get favoriteItemsCopiesOffDetail =>
      'Speichere eine Kopie jedes Favoriten in einem Ordner deiner Wahl.';

  @override
  String favoriteItemsCopiesCopying(int done, int total) {
    final intl.NumberFormat doneNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String doneString = doneNumberFormat.format(done);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Kopiere $doneString von $totalString';
  }

  @override
  String get favoriteItemsCopiesUpToDateTitle =>
      'Kopien auf diesem Computer sind aktuell';

  @override
  String get favoriteItemsCopiesUpToDate => 'Aktuell';

  @override
  String favoriteItemsCopiesCountAndSize(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Dateien, $size',
      one: '$count Datei, $size',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsCopiesUpToDateCopied(String when) {
    return 'Aktuell, zuletzt kopiert $when';
  }

  @override
  String get favoriteItemsCopiesPausedTitle => 'Kopieren pausiert';

  @override
  String get favoriteItemsCopiesPausedDetail =>
      'In den Favoriten-Einstellungen fortsetzen';

  @override
  String get favoriteItemsCopiesOfflineTitle => 'Warten auf eine Verbindung';

  @override
  String get favoriteItemsCopiesOfflineDetail =>
      'Das Kopieren wird fortgesetzt, sobald du wieder online bist';

  @override
  String get favoriteItemsCopiesDiskFull =>
      'Dein Speicher ist voll. Gib etwas Speicherplatz frei und versuche es erneut.';

  @override
  String get favoriteItemsCopiesMissingFolder =>
      'OpenPak kann den Ordner nicht finden. Schließe das Laufwerk wieder an oder wähle einen anderen Ordner.';

  @override
  String get favoriteItemsCopiesNoPermission =>
      'OpenPak darf nicht in diesen Ordner schreiben. Wähle einen anderen Ordner oder ändere seine Berechtigungen.';

  @override
  String get favoriteItemsCopiesOtherAccount =>
      'Dieser Ordner enthält Favoriten eines anderen Kontos. Wähle einen anderen Ordner.';

  @override
  String get favoriteItemsOpenFolder => 'Ordner öffnen';

  @override
  String get favoriteItemsChooseFolder => 'Ordner wählen';

  @override
  String get favoriteItemsCopiesPause => 'Pausieren';

  @override
  String get favoriteItemsCopiesResume => 'Fortsetzen';

  @override
  String get favoriteItemsCopiesOnThisPhone => 'Kopien auf diesem Telefon';

  @override
  String get favoriteItemsCopiesOffTitlePhone =>
      'Kopien auf diesem Telefon sind aus';

  @override
  String get favoriteItemsCopiesOffDetailPhone =>
      'Speichere eine Kopie jedes Favoriten auf diesem Telefon.';

  @override
  String get favoriteItemsCopiesUpToDateTitlePhone =>
      'Kopien auf diesem Telefon sind aktuell';

  @override
  String get favoriteItemsKeepCopiesPhone =>
      'Kopien auf diesem Telefon behalten';

  @override
  String get favoriteItemsKeepCopiesTextPhone =>
      'OpenPak speichert jeden Favoriten als Datei auf diesem Telefon und aktualisiert die Kopien, wenn du Favoriten hinzufügst oder entfernst. Falls die Originaldatei nicht mehr verfügbar ist, kannst du sie aus dieser Kopie wiederherstellen.';

  @override
  String get favoriteItemsCopiesTurnedOffPhone =>
      'Das Kopieren ist ausgeschaltet. Die bereits auf diesem Telefon vorhandenen Kopien bleiben erhalten.';

  @override
  String get favoriteItemsCopiesRemovedNotePhone =>
      'Wenn du einen Favoriten entfernst, bleibt seine Kopie auf diesem Telefon 30 Tage lang erhalten und wird danach gelöscht.';

  @override
  String get favoriteItemsCopiesDiskFullPhone =>
      'Der Speicher dieses Telefons ist voll. Gib etwas Speicherplatz frei und versuche es erneut.';

  @override
  String get favoriteItemsCopiesSaveFailedPhone =>
      'OpenPak konnte keine Kopien auf diesem Telefon speichern. Versuche es erneut.';

  @override
  String favoriteItemsRestoreMismatchPhone(String name) {
    return '$name konnte nicht wiederhergestellt werden. Die Kopie auf diesem Telefon ist eine andere Datei.';
  }

  @override
  String favoriteItemsRestoreBannerPhone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Die Originaldateien von $count Favoriten sind nicht mehr verfügbar. Du kannst sie aus den Kopien auf diesem Telefon wiederherstellen.',
      one:
          'Die Originaldatei von $count Favorit ist nicht mehr verfügbar. Du kannst sie aus der Kopie auf diesem Telefon wiederherstellen.',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsCopiesStorageUsed => 'Belegter Speicher';

  @override
  String get favoriteItemsKeepCopies => 'Kopien auf diesem Computer behalten';

  @override
  String get favoriteItemsKeepCopiesText =>
      'OpenPak speichert jeden Favoriten als Datei in einem von dir gewählten Ordner und aktualisiert den Ordner, wenn du Favoriten hinzufügst oder entfernst. Falls die Originaldatei nicht mehr verfügbar ist, kannst du sie aus dieser Kopie wiederherstellen.';

  @override
  String get favoriteItemsCopiesTurnedOff =>
      'Das Kopieren ist ausgeschaltet. Dein Ordner und die darin enthaltenen Dateien bleiben erhalten.';

  @override
  String get favoriteItemsCopiesRemovedNote =>
      'Wenn du einen Favoriten entfernst, wird seine Kopie in den Ordner „Removed“ innerhalb dieses Ordners verschoben und nach 30 Tagen gelöscht.';

  @override
  String get favoriteItemsCopiesStatus => 'Status';

  @override
  String get favoriteItemsCopiesFiles => 'Dateien';

  @override
  String get favoriteItemsCopiesOnDisk => 'Auf dem Datenträger';

  @override
  String get favoriteItemsCopiesLastCopied => 'Zuletzt kopiert';

  @override
  String get favoriteItemsCopiesNever => 'Noch nicht';

  @override
  String get favoriteItemsRestoreBannerTitle => 'Fehlende Dateien';

  @override
  String favoriteItemsRestoreBanner(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Die Originaldateien von $count Favoriten sind nicht mehr verfügbar. Du kannst sie aus den Kopien auf diesem Computer wiederherstellen.',
      one:
          'Die Originaldatei von $count Favorit ist nicht mehr verfügbar. Du kannst sie aus der Kopie auf diesem Computer wiederherstellen.',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsRestoreAll => 'Alle wiederherstellen';

  @override
  String favoriteItemsRestoring(int done, int total) {
    return 'Stelle $done von $total wieder her';
  }

  @override
  String favoriteItemsRestoredFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Dateien wiederhergestellt',
      one: '$count Datei wiederhergestellt',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsRestoredFilesSentence(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Dateien wiederhergestellt.',
      one: '$count Datei wiederhergestellt.',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsTransferTitle => 'Exportieren und importieren';

  @override
  String get favoriteItemsTransferText =>
      'Ein Export ist eine einzelne .zip-Datei mit allen Dateien sowie einer Liste der Namen, Tags und Quellen. Beim Import werden weder die Originalnachrichten noch Links benötigt, und bereits vorhandene Einträge werden übersprungen.';

  @override
  String get favoriteItemsShowInSuggestions =>
      'Favoriten in Vorschlägen anzeigen';

  @override
  String get favoriteItemsShowInSuggestionsText =>
      'Wenn du im Nachrichtenfeld einen Doppelpunkt und ein Wort eingibst, erscheinen passende Favoriten neben den Emojis.';

  @override
  String get favoriteItemsShowButtonText =>
      'Zeigt eine Stern-Schaltfläche neben dem Nachrichtenfeld an. Wähle sie aus, um Favoriten zu öffnen.';

  @override
  String get favoriteItemsHowItWorks => 'So funktionieren Favoriten';

  @override
  String get favoriteItemsLearnMore => 'Mehr erfahren';

  @override
  String get favoriteItemsYourFavorites => 'Deine Favoriten';

  @override
  String get favoriteItemsExportPreparing => 'Favoriten werden vorbereitet';

  @override
  String get favoriteItemsImportPreparing => 'Datei wird gelesen';

  @override
  String get favoriteItemsExportRunning => 'Favoriten werden exportiert';

  @override
  String get favoriteItemsImportRunning => 'Favoriten werden importiert';

  @override
  String favoriteItemsExportProgress(int done, int total) {
    return 'Exportiere $done von $total';
  }

  @override
  String favoriteItemsImportProgress(int done, int total) {
    return 'Importiere $done von $total';
  }

  @override
  String get favoriteItemsAllTypes => 'Alle Typen';

  @override
  String get favoriteItemsSelect => 'Auswählen';

  @override
  String get favoriteItemsListView => 'Liste';

  @override
  String get favoriteItemsGridView => 'Raster';

  @override
  String get favoriteItemsLayout => 'Layout';

  @override
  String favoriteItemsSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ausgewählt',
      one: '$count ausgewählt',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsExportSelected => 'Exportieren';

  @override
  String get favoriteItemsMore => 'Mehr';

  @override
  String get favoriteItemsSelectAll => 'Alle auswählen';

  @override
  String favoriteItemsExported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Favoriten exportiert',
      one: '$count Favorit exportiert',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsExportedSentence(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Favoriten exportiert.',
      one: '$count Favorit exportiert.',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsMissingFilesSentence(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Dateien waren nicht mehr verfügbar.',
      one: '$count Datei war nicht mehr verfügbar.',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsExportFailed =>
      'Deine Favoriten konnten nicht exportiert werden. Versuche es erneut.';

  @override
  String get favoriteItemsNothingToExport =>
      'Es gibt noch keine Favoriten zum Exportieren';

  @override
  String favoriteItemsImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Favoriten importiert',
      one: '$count Favorit importiert',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsImportedSentence(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Favoriten importiert.',
      one: '$count Favorit importiert.',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsAlreadyHereSentence(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count waren bereits in deinen Favoriten.',
      one: '$count war bereits in deinen Favoriten.',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsNothingNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Nichts Neues zum Importieren. Alle $count Einträge sind bereits in deinen Favoriten.',
      one:
          'Nichts Neues zum Importieren. Dieser Eintrag ist bereits in deinen Favoriten.',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsImportSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einträge konnten nicht hinzugefügt werden',
      one: '$count Eintrag konnte nicht hinzugefügt werden',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsImportUnreadable =>
      'Diese Datei kann nicht gelesen werden. Wähle ein OpenPak-Favoritenarchiv (.zip) oder eine Liste von Links (.txt).';

  @override
  String get favoriteItemsImportNewer =>
      'Dieses Archiv wurde mit einer neueren Version von OpenPak erstellt. Aktualisiere die App und versuche es erneut.';

  @override
  String get favoriteItemsExportCancelled => 'Export abgebrochen';

  @override
  String get favoriteItemsImportCancelled => 'Import abgebrochen';

  @override
  String get favoriteItemsImportCancelledSentence => 'Import abgebrochen.';

  @override
  String favoriteItemsSentenceJoin(String first, String second) {
    return '$first $second';
  }

  @override
  String get favoriteItemsTransferBusy =>
      'Ein Export oder Import läuft noch. Versuche es erneut, sobald er abgeschlossen ist.';

  @override
  String get favoriteItemsKeywordExport => 'Exportieren';

  @override
  String get favoriteItemsKeywordImport => 'Importieren';

  @override
  String get favoriteItemsKeywordFolder => 'Ordner';

  @override
  String get favoriteItemsKeywordRestore => 'Wiederherstellen';

  @override
  String get openPakAddToCalendar => 'Zum Kalender hinzufügen';

  @override
  String get openPakAllConsoles => 'Alle Konsolen';

  @override
  String openPakGameCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Spiele',
      one: '$count Spiel',
      zero: '0 Spiele',
    );
    return '$_temp0';
  }

  @override
  String get openPakLiveNow => 'Jetzt live';

  @override
  String openPakCodeCopied(String console) {
    return 'Code für $console kopiert';
  }

  @override
  String openPakShareReview(String game) {
    return 'Öffentlich · $game\n\nPrüfe den Link zur Veranstaltung und schreibe einen neuen Beitrag. Chat- und Raumdetails bleiben hier.';
  }

  @override
  String get openPakAllGames => 'Alle Spiele';

  @override
  String get openPakBackToDay => 'Zurück zum Tag';

  @override
  String get openPakBackToMonth => 'Zurück zum Monat';

  @override
  String get openPakBrowseOpenMaker => 'OpenMaker durchsuchen';

  @override
  String get openPakCalendar => 'Kalender';

  @override
  String get openPakCancel => 'Abbrechen';

  @override
  String get openPakChooseAReminderBeforeSavingSaved =>
      'Wähle vor dem Speichern eine Erinnerung aus. Gespeicherte Events werden bei Planänderungen nicht aktualisiert.';

  @override
  String get openPakClearSearch => 'Suche leeren';

  @override
  String get openPakClose => 'Schließen';

  @override
  String get openPakCopyLink => 'Link kopieren';

  @override
  String get openPakCouldNotCopyTheCode => 'Code konnte nicht kopiert werden.';

  @override
  String get openPakCouldNotLoadGamesTryRefresh =>
      'Spiele konnten nicht geladen werden. Versuche es mit Aktualisieren.';

  @override
  String get openPakCouldNotOpenACalendarApp =>
      'Kalender-App konnte nicht geöffnet werden.';

  @override
  String get openPakCouldNotOpenTheEventPage =>
      'Event-Seite konnte nicht geöffnet werden.';

  @override
  String get openPakCouldNotOpenVideoCheckYour =>
      'Video konnte nicht geöffnet werden. Prüfe deine Verbindung.';

  @override
  String get openPakCourseHistoryBrowseOnly => 'Levelverlauf (nur ansehen)';

  @override
  String get openPakCourseMakerTagOrID => 'Level, Ersteller, Tag oder ID';

  @override
  String get openPakCupResults => 'Cup-Ergebnisse';

  @override
  String get openPakDiscussions => 'Diskussionen';

  @override
  String get openPakEnds => 'Endet';

  @override
  String get openPakEventDetails => 'Event-Details';

  @override
  String get openPakEventEnded => 'Event beendet';

  @override
  String get openPakFindAGameOrConsole => 'Spiel oder Konsole finden';

  @override
  String get openPakGames => 'Spiele';

  @override
  String get openPakHelpVideosPakka => 'Hilfevideos · Pakka';

  @override
  String get openPakHideDetails => 'Details ausblenden';

  @override
  String get openPakLinkCopied => 'Link kopiert';

  @override
  String get openPakLocalTime => 'Ortszeit';

  @override
  String get openPakNextEvent => 'Nächstes Event';

  @override
  String get openPakNextMonth => 'Nächster Monat';

  @override
  String get openPakNoEventsOnThisDay => 'Keine Events an diesem Tag.';

  @override
  String get openPakNoFeatureListYet => 'Noch keine Funktionsliste';

  @override
  String get openPakNoMatchingGames => 'Keine passenden Spiele.';

  @override
  String get openPakNoMatchingGuides => 'Keine passenden Guides.';

  @override
  String get openPakOpenComposer => 'Editor öffnen';

  @override
  String get openPakOpenDiscussion => 'Diskussion öffnen';

  @override
  String get openPakOpenPakCommunitySignInIsUnavailable =>
      'Anmeldung bei OpenPak Community ist nicht verfügbar.';

  @override
  String get openPakPasteThisLinkIntoSubscribeBy =>
      'Füge diesen Link in deiner Kalender-App unter „Per URL abonnieren“ ein. Änderungen erscheinen, sobald deine App aktualisiert.';

  @override
  String get openPakPlayerCountsUnavailable => 'Spielerzahlen nicht verfügbar.';

  @override
  String get openPakPlayingNow => 'Spielen gerade';

  @override
  String get openPakPreviousMonth => 'Vorheriger Monat';

  @override
  String get openPakRefresh => 'Aktualisieren';

  @override
  String get openPakScheduleUnavailableOrOutOfDate =>
      'Zeitplan nicht verfügbar oder veraltet. Erneut versuchen';

  @override
  String get openPakSearchOpenMaker => 'OpenMaker durchsuchen';

  @override
  String get openPakSearchGuides => 'Guides durchsuchen';

  @override
  String get openPakSelectTheLinkAndCopyIt =>
      'Markiere den Link und kopiere ihn manuell.';

  @override
  String get openPakShareToOpenVerse => 'Auf OpenVerse teilen';

  @override
  String get openPakShowDiscussions => 'Diskussionen anzeigen';

  @override
  String get openPakStageRotation => 'Arenenwechsel';

  @override
  String get openPakStarts => 'Beginnt';

  @override
  String get openPakSubscribe => 'Abonnieren';

  @override
  String get openPakToday => 'Heute';

  @override
  String get openPakUseYourOpenPakAccountToFind =>
      'Nutze dein OpenPak-Konto, um Freunde zu finden und mitzudiskutieren.';

  @override
  String openPakPlaying(String count) {
    return '$count spielen';
  }

  @override
  String openPakLocalEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Events',
      one: '$count Event',
      zero: '0 Events',
    );
    return 'Ortszeit · $_temp0';
  }

  @override
  String openPakDayEvents(String date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Events',
      one: '$count Event',
      zero: '0 Events',
    );
    return '$date, $_temp0';
  }

  @override
  String openPakCupResultsUrl(String url) {
    return 'Öffne $url für Cup-Ergebnisse.';
  }

  @override
  String openPakCopyCode(String console) {
    return '$console-Code kopieren';
  }

  @override
  String openPakSubscribeTo(String game) {
    return '$game abonnieren';
  }

  @override
  String openPakViewCup(String edition) {
    return '$edition-Cup auf OpenKart ansehen';
  }

  @override
  String openPakFeatureCount(String count, String total) {
    return 'Unterstützte Funktionen · $count von $total';
  }

  @override
  String openPakBrowserLink(String url) {
    return 'Im Browser öffnen: $url';
  }

  @override
  String get openPakShowCalendar => 'Kalender anzeigen';

  @override
  String get openPakShowGames => 'Spiele anzeigen';

  @override
  String get openPakReminders => '15-Minuten-Erinnerungen';

  @override
  String get openPakViewSchedule => 'OpenSplat-Zeitplan ansehen';

  @override
  String get openPakStatusLive => 'Live';

  @override
  String get openPakStatusBeta => 'Beta';

  @override
  String get openPakDiscussionLabel => 'Diskussion';

  @override
  String get openPakLobbyRetrying =>
      'Sitzungen nicht verfügbar. Neuer Versuch in Kürze…';

  @override
  String get openPakLobbyConnected => 'Verbundene Spieler';

  @override
  String get openPakLobbySessions => 'Spielsitzungen';

  @override
  String get openPakLobbySeats => 'Belegte Plätze';

  @override
  String get openPakLobbyServers => 'Antwortende Server';

  @override
  String get openPakLobbyTitle => 'Spiellobbys';

  @override
  String openPakLobbyChecked(String time) {
    return 'Geprüft $time';
  }

  @override
  String get openPakLobbyPending =>
      'Einige Server haben sich noch nicht gemeldet. Möglicherweise gibt es weitere Sitzungen.';

  @override
  String get openPakLobbySearch => 'Spiel finden';

  @override
  String get openPakLobbyAvailable => 'Nur freie Plätze';

  @override
  String get openPakLobbyFriends => 'Mit Freunden';

  @override
  String get openPakLobbyPublic => 'Nur öffentlich';

  @override
  String get openPakLobbyClear => 'Filter zurücksetzen';

  @override
  String get openPakLobbyUnavailable => 'Sitzungen nicht verfügbar';

  @override
  String get openPakLobbyNone => 'Keine Sitzungen gemeldet';

  @override
  String get openPakLobbyNoMatch => 'Keine passenden Sitzungen';

  @override
  String get openPakLobbyFull => 'Voll';

  @override
  String get openPakLobbyOne => '1 freier Platz';

  @override
  String openPakLobbyMany(String count) {
    return '$count freie Plätze';
  }

  @override
  String openPakLobbyPrivateCount(String count, String total) {
    return 'Privat · $count von $total Spielern';
  }

  @override
  String openPakLobbyPublicCount(String count, String total) {
    return 'Öffentlich · $count von $total Spielern';
  }

  @override
  String openPakLobbyPlaying(String count) {
    return 'Freunde spielen ($count)';
  }

  @override
  String get openPakMessagePreviews => 'Nachrichtenvorschau';

  @override
  String get openPakMessagePreviewsHint =>
      'Namen, Text und Bilder in Android-Benachrichtigungen für alle Konten auf diesem Gerät anzeigen. Beim Ausschalten werden aktuelle Benachrichtigungen gelöscht und Schnellantworten ausgeblendet.';

  @override
  String get openPakMessagePreviewsError =>
      'Die Benachrichtigungen konnten nicht vollständig aktualisiert werden. Prüfe diese Einstellung und entferne alte Benachrichtigungen.';
}
