// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'fluxer_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class FluxerLocalizationsFr extends FluxerLocalizations {
  FluxerLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get chatJumpToPresent => 'Aller aux messages récents';

  @override
  String get chatViewingOlderMessages =>
      'Vous consultez des messages plus anciens';

  @override
  String get chatNewMessagesBarJumpToFirstUnread =>
      'Aller au premier message non lu';

  @override
  String get chatNewMessagesBarMarkAsRead => 'Marquer comme lu';

  @override
  String get chatNewMessagesBarMarkRead => 'Marquer comme lu';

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

    return '$unreadCountString+ nouveaux messages depuis $compactTime';
  }

  @override
  String chatNewMessagesBarNewMessagesSince(
    int unreadCount,
    String compactTime,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount nouveaux messages',
      one: '$unreadCount nouveau message',
    );
    return '$_temp0 depuis $compactTime';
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

    return '$unreadCountString+ nouveaux depuis $shortTime';
  }

  @override
  String chatNewMessagesBarNewSince(int unreadCount, String shortTime) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '$unreadCount nouveaux',
      many: '$unreadCount nouveaux',
      one: '$unreadCount nouveau',
    );
    return '$_temp0 depuis $shortTime';
  }

  @override
  String get reconnectingBody =>
      'Un problème est survenu avec l\'instance.\nCela devrait être résolu dans une seconde !';

  @override
  String instanceUnavailableTitle(String domain) {
    return 'Impossible de joindre $domain';
  }

  @override
  String get instanceUnavailableBody =>
      'OpenPak continuera d\'essayer de se reconnecter.';

  @override
  String get instanceMaintenanceTitle => 'Indisponible pour maintenance';

  @override
  String instanceMaintenanceBody(String domain) {
    return '$domain est en cours de maintenance. OpenPak se reconnectera automatiquement dès le retour du service.';
  }

  @override
  String instanceMaintenanceExpectedBack(String time) {
    return 'Retour prévu vers $time.';
  }

  @override
  String get instanceMaintenanceDetails => 'Voir les détails de la maintenance';

  @override
  String get gatewayReconnectingToast => 'Reconnexion…';

  @override
  String get gatewayReconnectTryAgain => 'Réessayer';

  @override
  String get gatewayConnectedToast => 'Connecté';

  @override
  String get gatewayOfflineToast =>
      'Vous êtes hors ligne. OpenPak se reconnectera dès que vous serez de nouveau en ligne.';

  @override
  String get sessionExpiredToast =>
      'Votre session a expiré. Veuillez vous reconnecter.';

  @override
  String accountDeletionScheduledNotice(String date) {
    return 'Votre compte sera supprimé le $date. Si vous vous connectez avant cette date, la suppression est annulée.';
  }

  @override
  String get accountDeletionScheduledNoticeNoDate =>
      'La suppression de votre compte est programmée. Si vous vous connectez avant la date de suppression, elle est annulée.';

  @override
  String get accountDeletionImmediateNotice =>
      'Nous supprimons votre compte maintenant. Si votre compte a une adresse e-mail, nous vous enverrons un e-mail une fois la suppression terminée.';

  @override
  String get accountDeletionImmediateNoticeNoEmail =>
      'Nous supprimons votre compte maintenant.';

  @override
  String get accountDisabledNotice =>
      'Votre compte est désactivé. Reconnectez-vous quand vous voulez l\'utiliser.';

  @override
  String splashStartupFailed(String error) {
    return 'Échec du démarrage : $error';
  }

  @override
  String get retry => 'Réessayer';

  @override
  String get splashConnectionLost => 'Connexion perdue';

  @override
  String get splashViewOnStatusPage => 'Voir sur la page d\'état';

  @override
  String get splashConnectionIssuesPrompt => 'Problèmes de connexion ?';

  @override
  String get splashStatusPageLink => 'Page d\'état';

  @override
  String get splashReadIncident => 'Lire l\'incident';

  @override
  String get splashIncidentHistory => 'Historique des incidents';

  @override
  String get nagbarLearnMore => 'En savoir plus';

  @override
  String nagbarMaintenanceScheduled(String localizedTime, String duration) {
    return 'Une maintenance est prévue pour $localizedTime. Durée estimée : $duration.';
  }

  @override
  String nagbarMaintenanceInProgress(String duration) {
    return 'Maintenance en cours. Durée prévue : $duration.';
  }

  @override
  String get nagbarMaintenanceComplete => 'Maintenance terminée.';

  @override
  String nagbarUnclaimedAccountMessage(String displayName) {
    return 'Bonjour $displayName, finalisez votre inscription pour éviter de perdre l’accès à votre compte.';
  }

  @override
  String nagbarEmailVerificationMessage(String displayName) {
    return 'Salut $displayName, veuillez vérifier votre adresse e-mail.';
  }

  @override
  String get verificationResendEmail => 'Renvoyer l\'e-mail';

  @override
  String get verificationEmailSent =>
      'E-mail de vérification envoyé. Vérifiez votre boîte de réception.';

  @override
  String get verificationEmailRateLimited =>
      'Vous avez demandé trop d’e-mails de vérification. Veuillez patienter un instant et réessayer.';

  @override
  String get nagbarOpenSettings => 'Ouvrir les réglages';

  @override
  String get systemPermissionSettingsTitle => 'Activer la permission';

  @override
  String get systemPermissionSettingsOpenSettings => 'Ouvrir les réglages';

  @override
  String systemPermissionMicrophoneMessage(String productName) {
    return '$productName n\'a pas accès à votre microphone. Vous pouvez l\'activer dans les paramètres de confidentialité de votre appareil.';
  }

  @override
  String systemPermissionCameraMessage(String productName) {
    return '$productName n\'a pas accès à votre appareil photo. Vous pouvez l\'activer dans les paramètres de confidentialité de votre appareil.';
  }

  @override
  String systemPermissionPhotosMessage(String productName) {
    return '$productName n\'a pas accès à votre photothèque. Vous pouvez l\'activer dans les paramètres de confidentialité de votre appareil.';
  }

  @override
  String systemPermissionNotificationsMessage(String productName) {
    return '$productName n\'a pas l\'autorisation d\'envoyer des notifications. Vous pouvez l\'activer dans les paramètres de votre appareil.';
  }

  @override
  String nagbarPremiumGracePeriod(String productName, String graceDate) {
    return 'Votre abonnement n\'a pas pu être renouvelé, mais vous avez toujours accès aux avantages de $productName jusqu\'au $graceDate. Agissez maintenant pour ne pas perdre tous vos avantages.';
  }

  @override
  String nagbarPremiumGracePeriodNoAction(
    String productName,
    String graceDate,
  ) {
    return 'Votre abonnement $productName n\'a pas pu être renouvelé. Vous conservez vos avantages $productName jusqu\'au $graceDate.';
  }

  @override
  String nagbarPremiumExpired(String productName) {
    return 'Votre abonnement $productName a expiré. Renouvelez dès maintenant pour conserver vos avantages.';
  }

  @override
  String nagbarPremiumExpiredNoAction(String productName) {
    return 'Votre abonnement $productName a expiré.';
  }

  @override
  String get nagbarManageSubscription => 'Gérer l\'abonnement';

  @override
  String nagbarPremiumOnboardingDefault(
    String productFullName,
    String productName,
  ) {
    return 'Bienvenue sur $productFullName. Découvrez vos avantages $productName et gérez votre abonnement.';
  }

  @override
  String nagbarViewPremiumFeatures(String productName) {
    return 'Voir les fonctionnalités de $productName';
  }

  @override
  String get nagbarGiftInventoryOne =>
      'Vous avez un nouveau code cadeau qui vous attend dans votre inventaire.';

  @override
  String nagbarGiftInventoryMany(int count) {
    return 'Vous avez $count nouveaux codes cadeaux dans votre inventaire.';
  }

  @override
  String get nagbarViewGiftInventory => 'Voir l\'inventaire des cadeaux';

  @override
  String get nagbarVisionaryMfa =>
      'Activez l\'authentification à deux facteurs pour protéger votre compte Visionary.';

  @override
  String get nagbarEnableMfa => 'Activer la validation en 2 étapes';

  @override
  String nagbarGuildMfaRequirement(String communityName) {
    return 'Les actions de modération dans $communityName nécessitent l\'authentification à deux facteurs. Activez la 2FA pour expulser, bannir, exclure temporairement ou supprimer des messages ici.';
  }

  @override
  String get nagbarPushNotification =>
      'Activez les notifications pour ne manquer aucun message ni aucune mention.';

  @override
  String get nagbarEnableNotifications => 'Activer les notifications';

  @override
  String get email => 'E-mail';

  @override
  String get emailInvalid => 'Veuillez saisir une adresse e-mail valide.';

  @override
  String get password => 'Mot de passe';

  @override
  String get forgotPassword => 'Mot de passe oublié ?';

  @override
  String get logIn => 'Se connecter';

  @override
  String get logInWithPasskey => 'Se connecter avec une clé d\'accès';

  @override
  String get signInWithBrowser => 'Se connecter avec votre navigateur';

  @override
  String get signInWithBrowserPasskeyHint =>
      'Pour utiliser une clé d\'accès sur cette instance, connectez-vous avec votre navigateur.';

  @override
  String get browserSignInFailed =>
      'Impossible de vous connecter avec votre navigateur. Réessayez.';

  @override
  String get signInFinishInBrowser =>
      'Terminez la connexion dans votre navigateur. Cette fenêtre se fermera une fois l\'opération terminée.';

  @override
  String get signInBrowserOpenFailed =>
      'Impossible d\'ouvrir votre navigateur. Définissez un navigateur par défaut et réessayez.';

  @override
  String loginLegalAgreement(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'En vous connectant, vous acceptez les <terms>Conditions d\'utilisation</terms> et la <privacy>Politique de confidentialité</privacy>.',
      'terms':
          'En vous connectant, vous acceptez les <terms>Conditions d\'utilisation</terms>.',
      'other':
          'En vous connectant, vous acceptez la <privacy>Politique de confidentialité</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String continueWithSso(String provider) {
    return 'Continuer avec $provider';
  }

  @override
  String get organizationSsoProvider =>
      'Connectez-vous avec le fournisseur d\'authentification unique de votre organisation.';

  @override
  String get failedToStartSso =>
      'Échec du démarrage de l\'authentification unique (SSO)';

  @override
  String get ssoCancelled =>
      'La connexion via authentification unique a été annulée';

  @override
  String preferSso(String provider) {
    return 'Vous préférez utiliser l\'authentification unique ? Continuez avec $provider.';
  }

  @override
  String get needAccountPrompt => 'Besoin d\'un compte ? ';

  @override
  String get register => 'S\'inscrire';

  @override
  String loginHeading(String productName) {
    return 'Se connecter à $productName';
  }

  @override
  String loginNewAccountPrompt(String productName) {
    return 'Nouveau sur $productName ? ';
  }

  @override
  String get loginCreateAccountLink => 'Créer un compte';

  @override
  String get orDivider => 'OU';

  @override
  String get cancel => 'Annuler';

  @override
  String get ipAuthCheckEmail => 'Vérifiez votre e-mail';

  @override
  String ipAuthDescription(String email) {
    return 'Nous avons envoyé un lien par e-mail pour autoriser cette connexion. Veuillez ouvrir votre boîte de réception pour $email.';
  }

  @override
  String get ipAuthConnectionLost => 'Connexion perdue';

  @override
  String get ipAuthConnectionLostDescription =>
      'Nous avons perdu la connexion en attendant l\'autorisation. Veuillez réessayer.';

  @override
  String get ipAuthLinkExpired => 'Le lien de connexion a expiré';

  @override
  String get ipAuthLinkExpiredDescription =>
      'Ce lien d\'autorisation a expiré. Veuillez vous reconnecter.';

  @override
  String get ipAuthResendEmail => 'Renvoyer l\'e-mail';

  @override
  String get ipAuthResent => 'Renvoyé';

  @override
  String ipAuthResendCountdown(int seconds) {
    return '${seconds}s';
  }

  @override
  String get back => 'Retour';

  @override
  String get next => 'Suivant';

  @override
  String get create => 'Créer';

  @override
  String get mfaTitle => 'Authentification à deux facteurs';

  @override
  String get mfaChooseMethod => 'Choisissez une méthode de vérification';

  @override
  String get mfaMethodTotp => 'Application d\'authentification';

  @override
  String get mfaMethodWebauthn => 'Clé de sécurité / clé d’accès';

  @override
  String get mfaTotpDescription =>
      'Entrez le code à 6 chiffres de votre application d\'authentification ou l\'un de vos codes de secours.';

  @override
  String get mfaCodeLabel => 'Code';

  @override
  String get mfaTryAnotherMethod => 'Essayer une autre méthode';

  @override
  String get mfaPasskeyUnavailable =>
      'Les clés d\'accès de cette instance ne fonctionnent pas dans cette application, et votre compte n\'a aucune autre méthode de vérification. Connectez-vous plutôt sur le web.';

  @override
  String get mfaPasskeyUnavailableOnLinux =>
      'Cette application ne peut pas utiliser les clés d\'accès sous Linux et votre compte ne dispose d\'aucune autre méthode de vérification. Ajoutez une application d\'authentification à votre compte sur un autre appareil, puis connectez-vous ici avec son code.';

  @override
  String get mfaUseSecurityKey =>
      'Essayer plutôt une clé de sécurité / clé d\'accès';

  @override
  String get mfaUseBackupCode => 'Utiliser un code de secours';

  @override
  String get mfaUseAuthenticatorCode =>
      'Utiliser un code de l\'application d\'authentification';

  @override
  String get accountSelectorTitle => 'Choisir un compte';

  @override
  String get accountSelectorDescription =>
      'Sélectionnez un compte pour continuer ou ajoutez-en un autre.';

  @override
  String get accountAdd => 'Ajouter un compte';

  @override
  String get accountRemoveDescription =>
      'Ceci supprimera la session enregistrée pour ce compte.';

  @override
  String accountSignOutTitle(String identifier) {
    return 'Se déconnecter de $identifier ?';
  }

  @override
  String get accountExpired => 'Expiré';

  @override
  String accountSessionExpiredNotice(String name) {
    return 'Votre session pour $name a expiré. Reconnectez-vous.';
  }

  @override
  String get accountManageTitle => 'Gérer les comptes';

  @override
  String get accountSwitchFailed =>
      'Impossible de changer de compte. Veuillez réessayer.';

  @override
  String get profileTabMenuSwitchAccounts => 'Changer de compte';

  @override
  String get profileTabMenuFriends => 'Amis';

  @override
  String get statusChangeSheetTitle => 'Définir le statut';

  @override
  String get statusOnlineStatusSection => 'Statut en ligne';

  @override
  String get statusOnline => 'En ligne';

  @override
  String get statusIdle => 'Inactif';

  @override
  String get statusDnd => 'Ne pas déranger';

  @override
  String get statusInvisible => 'Invisible';

  @override
  String get statusOffline => 'Hors ligne';

  @override
  String get statusUntilIChangeIt => 'Jusqu\'à ce que je le modifie';

  @override
  String get statusDontClear => 'Ne pas effacer';

  @override
  String get statusFor10Seconds => 'Pendant 10 secondes';

  @override
  String get statusClearAfter10Seconds => '10 secondes';

  @override
  String get statusClearAfter15Minutes => '15 minutes';

  @override
  String get statusClearAfter30Minutes => '30 minutes';

  @override
  String get statusClearAfter1Hour => '1 heure';

  @override
  String get statusClearAfter3Hours => '3 heures';

  @override
  String get statusClearAfter4Hours => '4 heures';

  @override
  String get statusClearAfter8Hours => '8 heures';

  @override
  String get statusClearAfter24Hours => '24 heures';

  @override
  String get statusClearAfter3Days => '3 jours';

  @override
  String get statusDndDescription =>
      'Vous ne recevrez pas de notifications sur ordinateur';

  @override
  String get statusInvisibleDescription => 'Vous apparaîtrez hors ligne';

  @override
  String get customStatusSetTitle => 'Définir un statut personnalisé';

  @override
  String get customStatusCurrentHint => 'Statut personnalisé';

  @override
  String get customStatusClear => 'Effacer le statut personnalisé';

  @override
  String get customStatusPlaceholder => 'Quoi de neuf ?';

  @override
  String get customStatusChooseEmoji => 'Choisir un emoji';

  @override
  String get customStatusClearAfter => 'Effacer après';

  @override
  String get customStatusSave => 'Enregistrer';

  @override
  String get accountActive => 'Compte actif';

  @override
  String get signOut => 'Se déconnecter';

  @override
  String get suspendedTemporaryTitle => 'Compte suspendu';

  @override
  String get suspendedBannedTitle => 'Compte banni';

  @override
  String get suspendedClosedTitle => 'Compte fermé';

  @override
  String get suspendedWhatHappened => 'Ce qui s\'est passé';

  @override
  String get suspendedWhy => 'Pourquoi';

  @override
  String get suspendedHowWeDecided => 'Comment nous avons décidé';

  @override
  String get suspendedHowToAppeal => 'Comment contester la décision';

  @override
  String suspendedNoteFromTeam(String statement) {
    return 'Note de notre équipe : $statement';
  }

  @override
  String suspendedDecisionId(String decisionId) {
    return 'ID de la décision : $decisionId';
  }

  @override
  String suspendedRule(String title) {
    return 'Règle : $title';
  }

  @override
  String suspendedAppealNoDeadline(String email) {
    return 'Si vous pensez que nous nous sommes trompés, écrivez à $email en indiquant votre nom d\'utilisateur.';
  }

  @override
  String suspendedAppealNoEmail(String email, String deadline) {
    return 'Si vous pensez que nous nous sommes trompés, écrivez à $email au plus tard le $deadline. Indiquez l\'ID de la décision et votre nom d\'utilisateur. Les contestations sont gratuites, et une personne examine chacune d\'elles.';
  }

  @override
  String suspendedAppealWithEmail(String email, String deadline) {
    return 'Si vous pensez que nous nous sommes trompés, écrivez à $email au plus tard le $deadline. Si possible, écrivez depuis l\'adresse e-mail de votre compte, et indiquez l\'ID de la décision. Les contestations sont gratuites, et une personne examine chacune d\'elles.';
  }

  @override
  String suspendedDeletionRequest(String email) {
    return 'Pour nous demander de supprimer votre compte et vos données, écrivez à $email depuis l\'adresse de votre compte.';
  }

  @override
  String suspendedDeletionRequestNoEmail(String email) {
    return 'Pour nous demander de supprimer votre compte et vos données, écrivez à $email en indiquant votre nom d\'utilisateur.';
  }

  @override
  String get suspendedBackToLogin => 'Retour à la connexion';

  @override
  String get forgotPasswordTitle => 'Mot de passe oublié ?';

  @override
  String get forgotPasswordDescription =>
      'Saisissez votre adresse e-mail et nous vous enverrons un lien pour réinitialiser votre mot de passe.';

  @override
  String get forgotPasswordSubmit => 'Envoyer le lien de réinitialisation';

  @override
  String get forgotPasswordSentTitle => 'Vérifiez votre e-mail';

  @override
  String get forgotPasswordSentDescription =>
      'Nous avons envoyé des instructions de réinitialisation de mot de passe à votre adresse e-mail. Veuillez vérifier votre boîte de réception et suivre le lien pour réinitialiser votre mot de passe.';

  @override
  String get forgotPasswordBackToLogin => 'Retour à la connexion';

  @override
  String get resetPasswordTitle => 'Définir un nouveau mot de passe';

  @override
  String get resetPasswordDescription =>
      'Entrez votre nouveau mot de passe ci-dessous pour terminer le processus de réinitialisation.';

  @override
  String get resetPasswordNewPassword => 'Nouveau mot de passe';

  @override
  String get resetPasswordConfirm => 'Confirmer le nouveau mot de passe';

  @override
  String get resetPasswordSubmit => 'Réinitialiser le mot de passe';

  @override
  String get resetPasswordMismatch => 'Les mots de passe ne correspondent pas.';

  @override
  String get recoverAccountTitle => 'Récupérez votre compte';

  @override
  String get recoverAccountDescription =>
      'Entrez votre nom d\'utilisateur et la clé de récupération de votre kit de récupération, puis choisissez un nouveau mot de passe.';

  @override
  String get recoverAccountNoKit =>
      'Pas de kit de récupération ? Demandez à un administrateur de cette instance un lien de réinitialisation de mot de passe.';

  @override
  String get recoveryKitTitle => 'Votre kit de récupération';

  @override
  String get recoveryKitCreatedDescription =>
      'Si vous oubliez votre mot de passe, ce kit est le seul moyen de retrouver l\'accès à votre compte. Conservez-le en lieu sûr, comme dans un gestionnaire de mots de passe ou une copie imprimée.';

  @override
  String get recoveryKitReplacedDescription =>
      'Votre ancien kit de récupération ne fonctionne plus. Conservez celui-ci en lieu sûr.';

  @override
  String get recoveryKitRecoveredDescription =>
      'Votre mot de passe a été réinitialisé. Votre ancien kit de récupération ne fonctionne plus. Conservez ce nouveau kit en lieu sûr.';

  @override
  String get recoveryKitWarning =>
      'Toute personne possédant cette clé peut réinitialiser votre mot de passe. Ne la partagez jamais.';

  @override
  String get recoveryKitKeyLabel => 'Clé de récupération';

  @override
  String recoveryKitDocumentTitle(String productName) {
    return 'Kit de récupération $productName';
  }

  @override
  String get recoveryKitDocumentIntro =>
      'Conservez cette page en lieu sûr. Si vous oubliez votre mot de passe, vous pourrez l\'utiliser pour retrouver l\'accès à votre compte. Toute personne possédant cette clé de récupération pourra réinitialiser votre mot de passe, alors ne la partagez jamais.';

  @override
  String get recoveryKitInstanceLabel => 'Instance';

  @override
  String get recoveryKitCreatedAtLabel => 'Créé';

  @override
  String get recoveryKitQrCaption =>
      'Scannez pour ouvrir la page de récupération avec vos informations préremplies.';

  @override
  String get recoveryKitStepsTitle => 'Comment récupérer votre compte';

  @override
  String recoveryKitStepOpen(String recoverUrl) {
    return 'Accédez à $recoverUrl ou scannez le code QR.';
  }

  @override
  String get recoveryKitStepEnter =>
      'Entrez votre nom d\'utilisateur et cette clé de récupération.';

  @override
  String get recoveryKitStepPassword =>
      'Choisissez un nouveau mot de passe. Vous recevrez un nouveau kit de récupération et celui-ci cessera de fonctionner.';

  @override
  String get recoveryKitBackupCodesTitle => 'Codes de secours à deux facteurs';

  @override
  String get recoveryKitBackupCodesNote =>
      'Chaque code fonctionne une fois à la place de votre application d\'authentification.';

  @override
  String get recoveryKitBackupCodesFailed =>
      'Impossible de charger vos codes de sauvegarde.';

  @override
  String get recoveryKitIncludeBackupCodes =>
      'Inclure mes codes de secours d\'authentification à deux facteurs dans l\'image enregistrée';

  @override
  String get recoveryKitCopy => 'Copier';

  @override
  String get recoveryKitCopied => 'Clé de récupération copiée';

  @override
  String get recoveryKitSaveImage => 'Enregistrer l\'image';

  @override
  String get recoveryKitSaved => 'Kit de récupération enregistré';

  @override
  String get recoveryKitSavedToPhotos =>
      'Kit de récupération enregistré dans Photos';

  @override
  String get recoveryKitSaveFailed =>
      'Impossible d\'enregistrer le kit de récupération. Réessaie ou copie plutôt la clé.';

  @override
  String get recoveryKitAcknowledge =>
      'J\'ai rangé ma trousse de secours dans un endroit sûr';

  @override
  String get recoveryKitCreateFailed =>
      'Impossible de créer votre kit de récupération. Vous pourrez en créer un plus tard dans les paramètres de votre compte.';

  @override
  String get recoveryKitSectionTitle => 'Kit de récupération';

  @override
  String get recoveryKitSectionDescription =>
      'Permet de réinitialiser votre mot de passe si vous l\'oubliez.';

  @override
  String get recoveryKitNone =>
      'Vous n\'avez pas encore de kit de récupération';

  @override
  String recoveryKitCreatedRelative(String time) {
    return 'Créé le $time';
  }

  @override
  String get recoveryKitCreate => 'Créer un kit de récupération';

  @override
  String get recoveryKitCreateNew => 'Créer un nouveau kit';

  @override
  String get recoveryKitReplaceTitle =>
      'Créer un nouveau kit de récupération ?';

  @override
  String get recoveryKitReplaceDescription =>
      'Votre kit actuel cesse de fonctionner dès que le nouveau est créé.';

  @override
  String get recoveryKitReminderTitle => 'Enregistrer une trousse de secours';

  @override
  String get recoveryKitReminderBody =>
      'Votre compte n\'a pas d\'adresse e-mail. Si vous oubliez votre mot de passe, un kit de récupération est le seul moyen de revenir. Cela ne prend qu\'une minute.';

  @override
  String get registerUsernameSignInHint =>
      'Vous vous connectez avec ce nom d\'utilisateur. Choisissez-en un dont vous vous souviendrez.';

  @override
  String get registerUsernameTaken => 'Ce nom d\'utilisateur est déjà pris';

  @override
  String get registerUsernameAvailable =>
      'Ce nom d\'utilisateur est disponible';

  @override
  String get claimAccountUsernameDescription =>
      'Réclamez votre compte en choisissant un nom d\'utilisateur et un mot de passe. Vous vous connecterez avec eux, alors choisissez-en que vous n\'oublierez pas.';

  @override
  String get unclaimedAccountDescriptionUsername =>
      'Votre compte n\'est pas encore revendiqué. Sans nom d\'utilisateur et mot de passe, vous ne pourrez pas vous connecter depuis d\'autres appareils et vous pourriez perdre l\'accès à votre compte. Revendiquez votre compte maintenant pour le sécuriser.';

  @override
  String get registerTitle => 'Créer un compte';

  @override
  String get registerDisplayName => 'Nom affiché (facultatif)';

  @override
  String get registerDisplayNameHint =>
      'Comment les autres devraient-ils vous appeler ?';

  @override
  String get registerUsername => 'Nom d\'utilisateur (facultatif)';

  @override
  String get registerUsernameHint =>
      'Laisser vide pour un nom d\'utilisateur aléatoire';

  @override
  String get registerUsernameTagHint =>
      'Un tag de 4 chiffres sera ajouté automatiquement pour garantir l\'unicité';

  @override
  String get registerDateOfBirth => 'Date de naissance';

  @override
  String get registerDateOfBirthDone => 'Terminé';

  @override
  String get registerDateOfBirthNotSet => 'Non défini';

  @override
  String get registerMonth => 'Mois';

  @override
  String get registerDay => 'Jour';

  @override
  String get registerYear => 'Année';

  @override
  String registerConsentLinks(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'J\'accepte les <terms>Conditions d\'utilisation</terms> et la <privacy>Politique de confidentialité</privacy>',
      'terms': 'J\'accepte les <terms>Conditions d\'utilisation</terms>',
      'other': 'J\'accepte la <privacy>Politique de confidentialité</privacy>',
    });
    return '$_temp0';
  }

  @override
  String get registerConsentBuiltInRules =>
      'J\'accepte que cette instance ne tolère aucun contenu répréhensible ni aucun utilisateur malveillant, et que ses administrateurs puissent supprimer les contenus et les comptes qui enfreignent ces règles.';

  @override
  String get registerConfirmPassword => 'Confirmer le mot de passe';

  @override
  String get registerSubmit => 'Créer un compte';

  @override
  String get registerHaveAccount => 'Vous avez déjà un compte ? ';

  @override
  String get registerPendingApproval =>
      'Votre demande de compte est en attente d’approbation. Vous pourrez vous connecter lorsqu’un admin l’aura approuvée.';

  @override
  String get registerClosed =>
      'Les inscriptions sont actuellement fermées. Utilisez un lien d’inscription fourni par un admin pour créer un compte.';

  @override
  String get passkeyNoCredentials =>
      'Aucune clé d\'accès trouvée pour cette application. Connectez-vous avec votre e-mail et votre mot de passe à la place.';

  @override
  String get passkeyNoCredentialsForAccount =>
      'Cet appareil n\'a pas de clé d\'accès pour ce compte. Utilisez l\'appareil ou le gestionnaire de mots de passe où vous l\'avez enregistrée.';

  @override
  String get passkeyDeviceNotSupported =>
      'Les clés d\'accès ne sont pas prises en charge sur cet appareil.';

  @override
  String get passkeyDomainNotAssociated =>
      'Les clés d\'accès ne sont pas configurées pour cette application. Connectez-vous avec votre e-mail et votre mot de passe à la place.';

  @override
  String get passkeyTimeout =>
      'L\'authentification par clé d\'accès a expiré. Veuillez réessayer.';

  @override
  String get passkeyFailed =>
      'L\'authentification par clé d\'accès a échoué. Veuillez réessayer.';

  @override
  String get errorUnableToCreateAccount =>
      'Impossible de créer le compte. Veuillez réessayer.';

  @override
  String get errorUnableToSignIn =>
      'Impossible de vous connecter pour le moment. Veuillez réessayer.';

  @override
  String get errorServiceUnavailable =>
      'Cette instance est temporairement indisponible. Veuillez réessayer dans un instant.';

  @override
  String get errorInvalidEmailOrPassword =>
      'Adresse e-mail ou mot de passe invalide.';

  @override
  String get errorInvalidUsernameOrPassword =>
      'Nom d\'utilisateur ou mot de passe invalide.';

  @override
  String get errorUnableToSendResetLink =>
      'Impossible d\'envoyer le lien de réinitialisation. Veuillez réessayer.';

  @override
  String get errorUnableToResetPassword =>
      'Impossible de réinitialiser le mot de passe. Veuillez réessayer.';

  @override
  String get embedInviteJoin => 'Rejoindre la communauté';

  @override
  String get embedInviteGoTo => 'Aller à la communauté';

  @override
  String embedInviteOnline(String count) {
    return '$count en ligne';
  }

  @override
  String embedInviteMembers(int count, String formattedCount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$formattedCount membres',
      one: '$formattedCount membre',
    );
    return '$_temp0';
  }

  @override
  String get embedInviteUnknownTitle => 'Invitation inconnue';

  @override
  String get embedInviteUnknownSubtitle =>
      'Essayez de demander une nouvelle invitation.';

  @override
  String get embedInviteUnavailable => 'Invitation non disponible';

  @override
  String get embedInviteJoinGroup => 'Rejoindre le groupe';

  @override
  String get embedInviteAlreadyJoined => 'Déjà membre';

  @override
  String get embedInviteDisabled => 'Invitations désactivées';

  @override
  String get embedInvitePaused =>
      'Les invitations sont suspendues pour cette communauté.';

  @override
  String embedInvitePausedRaid(String productName) {
    return '$productName a détecté une attaque potentielle. Les nouveaux utilisateurs ne peuvent donc pas rejoindre la communauté pour le moment.';
  }

  @override
  String get inviteAcceptInvitesPausedTryAgain =>
      'Cette communauté a suspendu les invitations. Vous pourrez réessayer plus tard.';

  @override
  String inviteAcceptRaidInvitesPaused(String productName) {
    return '$productName a détecté une attaque potentielle dans cette communauté. Les invitations sont suspendues, de sorte que les nouveaux utilisateurs ne peuvent pas la rejoindre pour le moment.';
  }

  @override
  String get inviteAcceptTitle => 'Vous avez été invité(e) à rejoindre';

  @override
  String get inviteAcceptJoinButton => 'Rejoindre la communauté';

  @override
  String get inviteAcceptGoToButton => 'Aller à la communauté';

  @override
  String get inviteAcceptInvitesPaused => 'Invitations suspendues';

  @override
  String get inviteAcceptNotFoundTitle => 'Invitation invalide';

  @override
  String get inviteAcceptNotFoundDescription =>
      'Cette invitation peut être expirée ou invalide.';

  @override
  String get invalidDeepLinkTitle => 'Impossible d\'ouvrir le lien';

  @override
  String get invalidDeepLinkDescription =>
      'Ce lien est peut-être rompu, disponible uniquement sur le web, ou vous n\'y avez peut-être pas accès. Vérifiez le lien et réessayez.';

  @override
  String get invalidDeepLinkGoHomeButton => 'Aller à l\'accueil';

  @override
  String get inviteAcceptJoinGroupButton => 'Rejoindre le groupe';

  @override
  String inviteAcceptGroupDmDescription(String inviterName) {
    return 'Vous avez été invité à rejoindre un message direct de groupe par $inviterName';
  }

  @override
  String get inviteAcceptSomeone => 'quelqu\'un';

  @override
  String get mentionUnknownChannel => 'salon-inconnu';

  @override
  String get channelAccessDeniedTitle => 'Accès au salon refusé';

  @override
  String get channelAccessDeniedDescription =>
      'Vous n\'avez pas accès au salon où ce message a été envoyé.';

  @override
  String get messageJumpLinkNoAccess => 'Accès refusé';

  @override
  String get okay => 'OK';

  @override
  String get embedThemeTitle => 'Thème partagé';

  @override
  String get embedThemeWebOnly =>
      'Tu peux importer des thèmes uniquement sur le web ou sur ordinateur.';

  @override
  String embedGiftVisionaryLifetime(String productName) {
    return 'Visionnaire (à vie $productName)';
  }

  @override
  String embedGiftDurationDays(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours de $productName',
      one: '1 jour de $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationWeeks(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count semaines de $productName',
      one: '1 semaine de $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationMonths(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mois de $productName',
      one: '1 mois de $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationYears(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ans de $productName',
      one: '1 an de $productName',
    );
    return '$_temp0';
  }

  @override
  String embedGiftFrom(String creatorTag) {
    return 'De la part de $creatorTag';
  }

  @override
  String get embedGiftClaimHelp => 'Cliquez pour récupérer votre cadeau !';

  @override
  String get embedGiftAlreadyRedeemed => 'Déjà utilisé';

  @override
  String get embedGiftClaimAccountHelp =>
      'Finalisez votre inscription pour récupérer ce cadeau.';

  @override
  String get embedGiftClaim => 'Récupérer le cadeau';

  @override
  String get embedGiftClaimAccount =>
      'Finaliser l’inscription pour récupérer le cadeau';

  @override
  String get embedGiftUnknownTitle => 'Cadeau inconnu';

  @override
  String get embedGiftUnknownSubtitle =>
      'Ce code cadeau n\'est pas valide ou a déjà été utilisé.';

  @override
  String giftAcceptClaimSubscription(String productName) {
    return 'Réclamez votre cadeau pour activer votre abonnement $productName !';
  }

  @override
  String get giftAcceptAlreadyClaimed => 'Ce cadeau a déjà été récupéré.';

  @override
  String get giftAcceptLifetimeNotInApp =>
      'Ce cadeau ne peut pas être récupéré dans l\'application iOS. Vous pouvez le récupérer dans l\'application de bureau.';

  @override
  String get giftAcceptMaybeLater => 'Peut-être plus tard';

  @override
  String get giftRedeemedToast => 'Cadeau utilisé !';

  @override
  String get giftRedeemInvalidTitle => 'Code cadeau non valide';

  @override
  String get giftRedeemInvalidMessage =>
      'Ce code est invalide ou déjà utilisé.';

  @override
  String get giftRedeemAlreadyRedeemedTitle => 'Cadeau déjà utilisé';

  @override
  String get giftRedeemAlreadyRedeemedMessage => 'Ce code a déjà été utilisé.';

  @override
  String get giftRedeemNotFoundTitle => 'Cadeau introuvable';

  @override
  String get giftRedeemNotFoundMessage => 'Ce code n\'existe pas.';

  @override
  String get giftRedeemFailedTitle => 'Échec du remboursement du cadeau';

  @override
  String get giftRedeemFailedMessage =>
      'Impossible d\'utiliser ce cadeau. Veuillez réessayer.';

  @override
  String get giftVisionaryCannotRedeemTitle =>
      'Impossible de recevoir ce cadeau';

  @override
  String get giftVisionaryCannotRedeemMessage =>
      'Les comptes Visionary ne peuvent pas échanger de cadeaux Plutonium. Copiez le lien pour le partager avec un ami à la place.';

  @override
  String get giftCopyLink => 'Copier le lien cadeau';

  @override
  String get privacySettings => 'Paramètres de confidentialité';

  @override
  String get privacyDirectMessages => 'Messages privés';

  @override
  String get privacyDirectMessagesDescription =>
      'Autoriser les messages directs d\'autres membres de cette communauté';

  @override
  String get privacyBotDirectMessages => 'Messages privés des bots';

  @override
  String get privacyBotDirectMessagesDescription =>
      'Autoriser les bots de cette communauté à vous envoyer des messages directs';

  @override
  String get privacyMutualDmsDisabled =>
      'Les administrateurs de la communauté ont désactivé la réception de messages directs uniquement des membres mutuels de cette communauté.';

  @override
  String get communityDebug => 'Débogage de la communauté';

  @override
  String get copiedToClipboard => 'Copié dans le presse-papiers';

  @override
  String get notificationSettings => 'Paramètres de notification';

  @override
  String notificationMuteGuild(String guildName) {
    return 'Désactiver les notifications de $guildName';
  }

  @override
  String get notificationMuteDescription =>
      'Masquer une communauté empêche l\'affichage des indicateurs de non lus et des notifications, sauf si vous êtes mentionné';

  @override
  String get notificationCommunitySettings =>
      'Paramètres de notification de la communauté';

  @override
  String get notificationAllMessages => 'Tous les messages';

  @override
  String get notificationOnlyMentions => 'Mentions seulement';

  @override
  String get notificationNothing => 'Aucun';

  @override
  String get notificationSuppressEveryone =>
      'Supprimer les mentions @everyone et @here';

  @override
  String get notificationSuppressRoles =>
      'Supprimer toutes les @mentions de rôle';

  @override
  String get notificationMobilePush => 'Notifications push mobiles';

  @override
  String get notificationOverrides => 'Réglages de notification spécifiques';

  @override
  String get notificationSelectChannel =>
      'Sélectionner un salon ou une catégorie';

  @override
  String get notificationOnlyAtMentions => 'Uniquement les @mentions';

  @override
  String get notificationMuteChannel => 'Désactiver les notifications du salon';

  @override
  String get notificationUnmuteChannel =>
      'Réactiver les notifications du salon';

  @override
  String get notificationUseCategoryDefault =>
      'Utiliser les paramètres par défaut de la catégorie';

  @override
  String get notificationUseCommunityDefault =>
      'Utiliser les paramètres par défaut de la communauté';

  @override
  String get notificationNoCategory => 'Aucune catégorie';

  @override
  String get dmMarkAsRead => 'Marquer comme lu';

  @override
  String get dmMuteConversation => 'Désactiver les notifications du MP';

  @override
  String get dmUnmuteConversation => 'Réactiver les notifications du MP';

  @override
  String get dmPinDm => 'Épingler la conversation privée';

  @override
  String get dmUnpinDm => 'Désépingler la conversation privée';

  @override
  String get dmAlwaysShowInSidebar =>
      'Toujours afficher dans la barre latérale';

  @override
  String get dmRemoveFromAlwaysShown =>
      'Retirer de la liste des affichages permanents';

  @override
  String get dmCloseDm => 'Fermer le MP';

  @override
  String get dmCloseDmConfirmTitle => 'Fermer le MP';

  @override
  String dmCloseDmConfirmDescription(String username) {
    return 'Êtes-vous sûr de vouloir fermer votre MP avec $username ? Vous pourrez toujours le rouvrir plus tard.';
  }

  @override
  String get dmDeleteMyMessagesTitle =>
      'Supprimer vos messages dans cette conversation ?';

  @override
  String get dmDeleteMyMessagesDescription =>
      'Tous les messages que vous avez envoyés dans cette conversation seront supprimés définitivement. Cette action est irréversible.';

  @override
  String get dmCopyChannelId => 'Copier l\'identifiant du salon';

  @override
  String get dmChannelIdCopied => 'ID du salon copié';

  @override
  String get dmCopyUserId => 'Copier l\'identifiant de l\'utilisateur';

  @override
  String get dmUserIdCopied => 'ID utilisateur copié';

  @override
  String get dmViewProfile => 'Voir le profil';

  @override
  String get dmVoiceCall => 'Lancer un appel vocal';

  @override
  String get incomingVoiceCallTitle => 'Appel vocal entrant';

  @override
  String get incomingVoiceCallSubtitle => 'Appel vocal';

  @override
  String get incomingVoiceCallAccept => 'Accepter';

  @override
  String get incomingVoiceCallDecline => 'Refuser';

  @override
  String get incomingVoiceCallLabel => 'Appel entrant';

  @override
  String get incomingVoiceCallNotificationChannel => 'Appels entrants';

  @override
  String get missedVoiceCallNotificationChannel => 'Appels manqués';

  @override
  String get incomingVoiceCallIgnore => 'Ignorer';

  @override
  String get directVoiceCallNotEligible =>
      'Cet appel ne peut pas être passé pour le moment. Réessayez dans un instant.';

  @override
  String get voiceJoinCallFailed =>
      'Impossible de se connecter à cet appel. Vérifiez votre connexion et réessayez.';

  @override
  String get voiceJoinIncomingCallFailed =>
      'Impossible de rejoindre cet appel. Vérifiez votre connexion et réessayez.';

  @override
  String get incomingVoiceRingingUpdateFailed =>
      'Impossible de mettre à jour cet appel sur le serveur. Vérifiez votre connexion et réessayez.';

  @override
  String get dmAddNote => 'Ajouter une note';

  @override
  String get dmEditGroup => 'Modifier le groupe';

  @override
  String get dmInviteToCommunity => 'Inviter dans la communauté';

  @override
  String get dmBlock => 'Bloquer';

  @override
  String get dmLeaveGroup => 'Quitter le groupe';

  @override
  String dmInviteSentFor(String communityName) {
    return 'Invitation envoyée pour $communityName';
  }

  @override
  String get dmInviteSendFailed =>
      'Impossible d\'envoyer l\'invitation. Veuillez réessayer.';

  @override
  String dmGroupMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count membres',
      one: '$count membre',
    );
    return '$_temp0';
  }

  @override
  String get dmMuteFor15Min => 'Pendant 15 minutes';

  @override
  String get dmMuteFor30Min => 'Pendant 30 minutes';

  @override
  String get dmMuteFor1Hour => 'Pendant 1 heure';

  @override
  String get dmMuteFor3Hours => 'Pendant 3 heures';

  @override
  String get dmMuteFor4Hours => 'Pendant 4 heures';

  @override
  String get dmMuteFor8Hours => 'Pendant 8 heures';

  @override
  String get dmMuteFor24Hours => 'Pendant 24 heures';

  @override
  String get dmMuteFor3Days => 'Pendant 3 jours';

  @override
  String get dmMuteForever => 'Jusqu\'à ce que je le réactive';

  @override
  String get dmPinGroupDm => 'Épingler la conversation de groupe';

  @override
  String get dmUnpinGroupDm => 'Désépingler la conversation de groupe';

  @override
  String get dmUnnamedGroup => 'Groupe sans nom';

  @override
  String dmOwnersGroup(String resolvedName) {
    return 'Groupe de $resolvedName';
  }

  @override
  String get dmFavoriteDm => 'Ajouter le MP aux favoris';

  @override
  String get dmUnfavoriteDm => 'Retirer le MP des favoris';

  @override
  String get dmFavoriteGroupDm =>
      'Ajouter la conversation de groupe aux favoris';

  @override
  String get dmUnfavoriteGroupDm =>
      'Retirer la conversation de groupe des favoris';

  @override
  String get dmChangeFriendNickname => 'Modifier le surnom de l’ami';

  @override
  String get dmRemoveFriend => 'Supprimer l\'ami';

  @override
  String get dmAddFriend => 'Ajouter un ami';

  @override
  String get dmAcceptFriendRequest => 'Accepter la demande d’ami';

  @override
  String get dmIgnoreFriendRequest => 'Ignorer la demande d\'ami';

  @override
  String get dmFriendRequestSent => 'Demande d\'ami envoyée';

  @override
  String get dmUnblock => 'Débloquer';

  @override
  String get dmDebugUser => 'Déboguer l\'utilisateur';

  @override
  String get dmDebugChannel => 'Déboguer le salon';

  @override
  String get dmDebugCategory => 'Déboguer la catégorie';

  @override
  String get dmPinned => 'MP épinglé';

  @override
  String get dmUnpinned => 'MP désépinglé';

  @override
  String get dmMuted => 'Discussion en sourdine';

  @override
  String get dmUnmuted => 'Discussion non en sourdine';

  @override
  String get dmRemoveFriendConfirmTitle => 'Supprimer l\'ami';

  @override
  String dmRemoveFriendConfirmDescription(String username) {
    return 'Êtes-vous sûr de vouloir supprimer $username de vos amis ?';
  }

  @override
  String get dmBlockConfirmTitle => 'Bloquer l\'utilisateur';

  @override
  String dmBlockConfirmDescription(String username) {
    return 'Êtes-vous sûr de vouloir bloquer $username ? Il ne pourra pas vous envoyer de messages ni de demandes d\'ami.';
  }

  @override
  String get dmFriendRequestSentToast => 'Demande d\'ami envoyée';

  @override
  String get dmAddFriends => 'Ajouter des amis';

  @override
  String get addFriendSheetTitle => 'Ajouter un ami';

  @override
  String get addFriendUsernameLabel => 'Nom d\'utilisateur de l\'ami';

  @override
  String get addFriendSendRequest => 'Envoyer la demande';

  @override
  String get addFriendNoUserFound =>
      'Aucun utilisateur trouvé avec ce nom d\'utilisateur.';

  @override
  String get addFriendInvalidUsername =>
      'Entrez un nom d\'utilisateur valide (Nom d\'utilisateur#0000).';

  @override
  String get addFriendOutgoingSuccess => 'Demande d\'ami envoyée';

  @override
  String get addFriendClaimTitle => 'Finalisez votre inscription';

  @override
  String get addFriendClaimDescription =>
      'Finalisez votre inscription pour envoyer des demandes d’ami.';

  @override
  String get addFriendVerifyTitle => 'Vérifiez votre e-mail';

  @override
  String get addFriendVerifyDescription =>
      'Vous devez vérifier votre adresse e-mail avant de pouvoir envoyer des demandes d\'ami.';

  @override
  String get addFriendVerifyEmail => 'Vérifier l\'e-mail';

  @override
  String addFriendIncomingRequests(int count) {
    return 'Demandes d\'ami entrantes ($count)';
  }

  @override
  String addFriendOutgoingRequests(int count) {
    return 'Demandes d\'ami sortantes ($count)';
  }

  @override
  String get addFriendIncomingStatus => 'Demande d\'ami reçue';

  @override
  String get addFriendOutgoingStatus => 'Demande d\'ami envoyée';

  @override
  String get addFriendViewProfile => 'Voir le profil';

  @override
  String get addFriendAccept => 'Accepter';

  @override
  String get addFriendIgnore => 'Ignorer';

  @override
  String get addFriendAcceptTitle => 'Accepter la demande d’ami';

  @override
  String get addFriendIgnoreTitle => 'Ignorer la demande d\'ami';

  @override
  String addFriendAcceptConfirmDescription(String userName) {
    return 'Accepter la demande d\'ami de $userName ?';
  }

  @override
  String addFriendIgnoreConfirmDescription(String displayName) {
    return 'Ignorer la demande d\'ami de $displayName ?';
  }

  @override
  String get addFriendCancelRequest => 'Annuler la demande';

  @override
  String get addFriendCancelRequestFailed =>
      'Impossible d\'annuler la demande d\'ami. Réessayez.';

  @override
  String get addFriendNotAcceptingRequests =>
      'Cette personne n\'accepte pas les demandes d\'amis pour le moment.';

  @override
  String get addFriendUnblockFirst =>
      'Débloquez d’abord cette personne pour lui envoyer une demande d’ami.';

  @override
  String get addFriendCannotSendToSelf =>
      'Vous ne pouvez pas vous envoyer de demande d\'ami.';

  @override
  String get addFriendAlreadyFriends =>
      'Vous êtes déjà ami avec cet utilisateur.';

  @override
  String get addFriendClaimToSend =>
      'Finalisez votre inscription pour envoyer des demandes d’ami.';

  @override
  String get addFriendVerifyToSend =>
      'Vérifiez votre adresse e-mail avant d\'envoyer des demandes d\'ami.';

  @override
  String get addFriendFriendsListFull =>
      'Votre liste d’amis ou celle de cette personne est pleine. Retirez un ami et réessayez.';

  @override
  String get addFriendSendFailedTitle =>
      'Impossible d’envoyer la demande d’ami';

  @override
  String get addFriendSendFailedMessage =>
      'Impossible d\'envoyer la demande d\'ami. Veuillez réessayer.';

  @override
  String get userTagBot => 'BOT';

  @override
  String get userTagSystem => 'Système';

  @override
  String get userTagOp => 'OP';

  @override
  String get emojiSearchPlaceholder => 'Trouvez l\'emoji de vos rêves';

  @override
  String get emojiSearchEmpty => 'Aucun emoji ne correspond à votre recherche';

  @override
  String get emojiAutocompleteDefaultLabel => 'Emoji par défaut';

  @override
  String get messageEmojiTooltipHint => 'Cliquez pour en savoir plus';

  @override
  String emojiInfoDefaultDescription(String productName) {
    return 'Ceci est un emoji par défaut sur $productName.';
  }

  @override
  String get emojiInfoCustomGuildDescription =>
      'Cet emoji provient de cette communauté. Vous pouvez l\'utiliser partout.';

  @override
  String get emojiInfoCustomUnknownDescription =>
      'Ceci est un emoji personnalisé d\'une communauté.';

  @override
  String get emojiInfoCustomInviteRequiredDescription =>
      'Cet emoji personnalisé provient d\'une communauté. Demandez à l\'auteur une invitation pour utiliser cet emoji.';

  @override
  String get emojiInfoFromHeader => 'Cet emoji provient de';

  @override
  String get emojiInfoDiscoverableCommunity => 'Présente dans « Explorer »';

  @override
  String get emojiInfoPrivateCommunity => 'Communauté privée';

  @override
  String get emojiInfoVerifiedCommunity => 'Communauté vérifiée';

  @override
  String get emojiInfoAddToFavorites => 'Ajouter aux favoris';

  @override
  String get emojiInfoRemoveFromFavorites => 'Retirer des favoris';

  @override
  String get emojiFrequentlyUsed => 'Fréquemment utilisés';

  @override
  String get emojiTabGifs => 'GIF';

  @override
  String get emojiTabMedia => 'Médias';

  @override
  String get emojiTabStickers => 'Stickers';

  @override
  String get emojiTabEmojis => 'Emojis';

  @override
  String get gifPickerSearch => 'Rechercher des GIFs';

  @override
  String get gifPickerSearchKlipy => 'Rechercher sur Klipy';

  @override
  String get gifPickerSearchTenor => 'Rechercher sur Tenor';

  @override
  String get gifPickerFavorites => 'Favoris';

  @override
  String get gifPickerFavoritesEmptyTitle => 'Aucun GIF favori pour l\'instant';

  @override
  String get gifPickerFavoritesEmptyDescription =>
      'Ajoutez un GIF en favori pour le voir ici.';

  @override
  String get gifPickerTrending => 'GIF tendance';

  @override
  String get gifPickerNoResultsTitle => 'Aucun résultat';

  @override
  String get gifPickerNoResultsDescription =>
      'Essayez un autre terme de recherche';

  @override
  String get gifPickerLoadFailedTitle => 'Impossible de charger les GIFs';

  @override
  String get gifPickerLoadFailedBody =>
      'Vérifiez votre connexion et réessayez.';

  @override
  String get emojiCategoryPeople => 'Personnes';

  @override
  String get emojiCategoryNature => 'Nature';

  @override
  String get emojiCategoryFood => 'Nourriture et boissons';

  @override
  String get emojiCategoryActivity => 'Activités';

  @override
  String get emojiCategoryTravel => 'Voyages et lieux';

  @override
  String get emojiCategoryObjects => 'Objets';

  @override
  String get emojiCategorySymbols => 'Symboles';

  @override
  String get emojiCategoryFlags => 'Drapeaux';

  @override
  String emojiPlutoniumUpsellText(String emojiCount, String communityCount) {
    return 'Débloquez $emojiCount sur $communityCount avec Plutonium.';
  }

  @override
  String get emojiPlutoniumUpsellDismiss => 'Ne plus afficher';

  @override
  String emojiPlutoniumUpsellCustomEmoji(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count emojis personnalisés',
      one: '1 emoji personnalisé',
    );
    return '$_temp0';
  }

  @override
  String emojiPlutoniumUpsellCommunity(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count communautés',
      one: '1 communauté',
    );
    return '$_temp0';
  }

  @override
  String get stickerPickerSearchHint => 'Trouver le sticker parfait';

  @override
  String get stickerPickerEmptyNoCommunitiesTitle => 'Aucun sticker disponible';

  @override
  String get stickerPickerEmptyNoCommunitiesBody =>
      'Rejoignez une communauté qui a des stickers pour les utiliser ici.';

  @override
  String get stickerPickerEmptyHereTitle => 'Aucun sticker disponible';

  @override
  String get stickerPickerEmptyHereBody =>
      'Aucun sticker n\'est disponible dans cette conversation.';

  @override
  String get stickerPickerNoResultsTitle => 'Aucun sticker trouvé';

  @override
  String get stickerPickerNoResultsBody =>
      'Essayez un autre terme de recherche.';

  @override
  String stickerPlutoniumUpsellText(
    String stickerCount,
    String communityCount,
  ) {
    return 'Débloquez $stickerCount sur $communityCount avec Plutonium.';
  }

  @override
  String stickerPlutoniumUpsellStickerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stickers',
      many: '$count de stickers',
      one: '$count sticker',
    );
    return '$_temp0';
  }

  @override
  String get externalLinkWarningTitle => 'Avertissement de lien externe';

  @override
  String externalLinkWarningLeaving(String productName) {
    return 'Vous êtes sur le point de quitter $productName';
  }

  @override
  String get externalLinkWarningDescription =>
      'Les liens externes peuvent être dangereux. Soyez prudent.';

  @override
  String get externalLinkWarningDestinationUrl => 'URL de destination :';

  @override
  String get externalLinksSectionTitle => 'Liens externes';

  @override
  String get externalLinksSectionDescription =>
      'Configurez la gestion des avertissements de liens externes.';

  @override
  String get externalLinkWarningTrustPrefix => 'Toujours faire confiance à ';

  @override
  String get externalLinkWarningTrustSuffix =>
      ' — ignorer cet avertissement la prochaine fois';

  @override
  String get externalLinkVisitSite => 'Visiter le site';

  @override
  String get externalLinkTrustAllLabel =>
      'Faire confiance à tous les liens externes';

  @override
  String get externalLinkStripTrackingLabel =>
      'Supprimer les paramètres de suivi des URL';

  @override
  String get externalLinkStripTrackingDescription =>
      'Supprime automatiquement les paramètres de suivi (comme utm_source, fbclid, gclid) des URL dans les messages que vous envoyez. Nettoie le lien avant qu\'il n\'atteigne qui que ce soit d\'autre.';

  @override
  String get externalLinkTrustAllConfirmTitle =>
      'Faire confiance à tous les liens externes ?';

  @override
  String get externalLinkTrustAllConfirmDescription =>
      'Cela approuvera tous les liens externes et ignorera l\'avertissement pour chaque domaine. Vos domaines approuvés existants seront remplacés. C\'est moins sécurisé.';

  @override
  String get externalLinkTrustAllConfirmAction => 'Faire confiance à tous';

  @override
  String get externalLinkStopTrustingAllTitle =>
      'Arrêter de faire confiance à tous les liens ?';

  @override
  String get externalLinkStopTrustingAllDescription =>
      'Les avertissements de liens externes s\'afficheront à nouveau. Vous devrez ajouter les domaines de confiance un par un.';

  @override
  String get externalLinkStopTrustingAllAction =>
      'Désactiver la confiance totale';

  @override
  String get externalLinkTrustedAllDescription =>
      'Tous les liens externes sont considérés comme fiables. Aucun avertissement ne s’affichera.';

  @override
  String externalLinkTrustedDomainsDescription(int count) {
    return 'Vous avez $count domaine(s) de confiance. Ajoutez-en d\'autres en cochant la case lorsque vous visitez des liens externes.';
  }

  @override
  String get externalLinkTrustAllDisabledDescription =>
      'Lorsqu\'il est activé, aucun avertissement de lien externe ne sera affiché. C\'est moins sécurisé.';

  @override
  String get imageFileTooLarge =>
      'Le fichier image est trop volumineux. Veuillez choisir un fichier de moins de 10 Mo.';

  @override
  String get animatedAvatarsRequirePlutonium =>
      'Les avatars animés nécessitent Plutonium';

  @override
  String get animatedBannersRequirePlutonium =>
      'Les bannières animées nécessitent Plutonium';

  @override
  String get animatedAvifNotSupported => 'AVIF animé non pris en charge';

  @override
  String get animatedAvifNotSupportedBody =>
      'Le recadrage et la rotation des fichiers AVIF animés ne sont pas encore pris en charge. Si vous continuez, il sera téléchargé sous sa forme originale.';

  @override
  String get uploadAsIs => 'Télécharger tel quel';

  @override
  String get croppingAnimatedNotSupported =>
      'Le recadrage des images animées n\'est pas encore pris en charge. Le téléchargement d\'origine sera utilisé.';

  @override
  String get cropAvatar => 'Recadrer l\'avatar';

  @override
  String get cropBanner => 'Recadrer la bannière';

  @override
  String get skip => 'Passer';

  @override
  String get crop => 'Recadrer';

  @override
  String get cropTouchHint =>
      'Pincez pour zoomer, faites glisser pour repositionner';

  @override
  String get cropMouseHint =>
      'Faites glisser les coins pour redimensionner, l\'intérieur pour déplacer';

  @override
  String get changeYourFluxerTag => 'Changer votre nom d\'utilisateur';

  @override
  String get fluxerTagDescriptionBase =>
      'Les noms d\'utilisateur ne peuvent contenir que des lettres (a-z, A-Z), des chiffres (0-9) et des tirets bas. Ils ne sont pas sensibles à la casse.';

  @override
  String get fluxerTagDescriptionVisionary =>
      'Les noms d\'utilisateur ne peuvent contenir que des lettres (a-z, A-Z), des chiffres (0-9) et des underscores. Les noms d\'utilisateur ne sont pas sensibles à la casse. Vous pouvez choisir n\'importe quel tag à 4 chiffres disponible de #0000 à #9999.';

  @override
  String get fluxerTagDescriptionPremium =>
      'Les noms d\'utilisateur ne peuvent contenir que des lettres (a-z, A-Z), des chiffres (0-9) et des underscores. Les noms d\'utilisateur ne sont pas sensibles à la casse. Vous pouvez choisir n\'importe quel tag à 4 chiffres disponible de #0001 à #9999.';

  @override
  String validationLengthRange(int min, int max) {
    return 'Entre $min et $max caractères';
  }

  @override
  String get validationAllowedChars =>
      'Lettres (a-z, A-Z), chiffres (0-9) et tirets bas (_) uniquement';

  @override
  String get fluxerTagAlreadyTaken => 'Nom d\'utilisateur déjà pris';

  @override
  String fluxerTagAlreadyTakenBody(String username, String discriminator) {
    return 'Le Nom d\'utilisateur $username#$discriminator est déjà pris. Continuer reroulera automatiquement votre discriminateur.';
  }

  @override
  String get customTagIsTemporary => 'Le tag personnalisé est temporaire';

  @override
  String customTagTemporaryBodyWithDate(String date) {
    return 'Votre tag personnalisé à 4 chiffres n\'est disponible que tant que votre abonnement Plutonium est actif. Lorsque votre abonnement expirera le $date, votre tag reviendra à un numéro attribué aléatoirement après une période de grâce de 3 jours.';
  }

  @override
  String get customTagTemporaryBody =>
      'Votre tag personnalisé à 4 chiffres n\'est disponible que tant que votre abonnement Plutonium est actif. Lorsque votre abonnement expirera, votre tag reviendra à un numéro attribué aléatoirement après une période de grâce de 3 jours.';

  @override
  String get iUnderstandContinue => 'Je comprends, continuer';

  @override
  String get premiumWarningPendingDiscriminator =>
      'Si vous enregistrez ce Nom d\'utilisateur, votre tag personnalisé à 4 chiffres reviendra à un numéro aléatoire à la fin de votre abonnement Plutonium. Si votre abonnement ne parvient pas à se renouveler, vous aurez une période de grâce de 3 jours avant que le tag ne change.';

  @override
  String premiumWarningActiveDiscriminator(String discriminator) {
    return 'Votre tag personnalisé à 4 chiffres (#$discriminator) est actif tant que votre abonnement Plutonium est actif. Si votre abonnement se termine ou ne parvient pas à se renouveler après une période de grâce de 3 jours, votre tag reviendra à un numéro aléatoire.';
  }

  @override
  String get premiumUpsellCustomizeTag =>
      'Personnalisez votre tag à 4 chiffres ou conservez-le lors de la modification de votre nom d\'utilisateur';

  @override
  String get fluxerTagUpdated => 'Nom d\'utilisateur mis à jour';

  @override
  String get fluxerTagUpdateFailed =>
      'Échec de la mise à jour du Nom d\'utilisateur. Veuillez réessayer.';

  @override
  String get continueAction => 'Continuer';

  @override
  String get profileCustomizationTitle => 'Personnalisation du profil';

  @override
  String get profileCustomizationDescription =>
      'Modifiez l\'apparence de votre profil et voyez un aperçu en direct';

  @override
  String get usernameLabel => 'Nom d\'utilisateur';

  @override
  String get claimAccountToChangeFluxerTag =>
      'Finalisez votre inscription pour changer de nom d’utilisateur';

  @override
  String get changeFluxerTag => 'Changer de nom d\'utilisateur';

  @override
  String customizeTagWithPlutoniumTooltip(String discriminator) {
    return 'Personnalisez votre tag à 4 chiffres (#$discriminator) comme vous le souhaitez avec Plutonium';
  }

  @override
  String get changeUsernameAndTagHint =>
      'Modifiez votre nom d\'utilisateur et votre tag à 4 chiffres';

  @override
  String customTagSubscriptionWarning(String discriminator) {
    return 'Votre tag personnalisé (#$discriminator) est lié à votre abonnement Plutonium et sera remplacé par un tag aléatoire s\'il expire.';
  }

  @override
  String get displayNameLabel => 'Nom affiché';

  @override
  String get pronounsLabel => 'Pronoms';

  @override
  String get avatarLabel => 'Avatar';

  @override
  String get changeAvatar => 'Changer d\'avatar';

  @override
  String get removeAvatar => 'Supprimer l\'avatar';

  @override
  String get avatarDescription =>
      'PNG, JPEG, WebP, GIF. 10 Mo max. Recommandé : 512×512 px';

  @override
  String get bannerLabel => 'Bannière';

  @override
  String get changeBanner => 'Changer la bannière';

  @override
  String get removeBanner => 'Supprimer la bannière';

  @override
  String get bannerDescription =>
      'PNG, JPEG, WebP, GIF. 10 Mo max. Minimum : 960×540 px (16:9)';

  @override
  String get accentColorLabel => 'Couleur d\'accentuation';

  @override
  String get accentColorDescription =>
      'Personnalise la couleur de la bordure et de la bannière de votre profil';

  @override
  String get aboutMeLabel => 'À propos de moi';

  @override
  String get aboutMeHelperText =>
      'Vous pouvez utiliser des liens, des emojis et du Markdown.';

  @override
  String get aboutMePlaceholder =>
      'Doc, je viens du futur. Je suis arrivé ici dans une machine à voyager dans le temps que vous avez inventée. Maintenant, j\'ai besoin de votre aide pour retourner en 1985.';

  @override
  String get emojiPickerTitle => 'Emoji';

  @override
  String get profileBadgesSettingsTitle => 'Badges';

  @override
  String get profileBadgesSettingsDescription =>
      'Choisissez les badges que les autres voient sur votre profil.';

  @override
  String get profileBadgesSettingsEmpty => 'Vous n\'avez encore aucun badge.';

  @override
  String get profileBadgesSettingsLoadFailed =>
      'Impossible de charger vos badges.';

  @override
  String profileBadgesShowOnProfile(String badgeLabel) {
    return 'Afficher $badgeLabel sur votre profil';
  }

  @override
  String profileBadgesOverflowButton(int count) {
    return '+$count';
  }

  @override
  String get profileBadgesShowAllTooltip => 'Afficher tous les badges';

  @override
  String profileBadgesShowAllSemantic(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count autres badges, tout afficher',
      many: '+$count autres badges, tout afficher',
      one: '+$count autre badge, tout afficher',
    );
    return '$_temp0';
  }

  @override
  String get profileBadgesVisionaryNumberNote =>
      'Affiché uniquement quand votre badge Visionary est visible et n\'est pas affiché comme un abonnement.';

  @override
  String get plutoniumBadgePrivacyTitle => 'Confidentialité du badge Plutonium';

  @override
  String get plutoniumBadgePrivacyDescription =>
      'Contrôlez la façon dont votre badge Plutonium est affiché aux autres';

  @override
  String get hidePlutoniumBadgeLabel =>
      'Masquer entièrement le badge Plutonium';

  @override
  String get hidePlutoniumBadgeDescription =>
      'Masquez complètement votre badge Plutonium des autres utilisateurs';

  @override
  String get hidePlutoniumPurchaseDate =>
      'Masquer la date d\'achat de Plutonium';

  @override
  String hidePlutoniumPurchaseDateWithDate(String date) {
    return 'Masquer la date d\'achat de Plutonium ($date)';
  }

  @override
  String get hidePurchaseDateDescription =>
      'Supprimez la date de votre premier achat de Plutonium de votre badge';

  @override
  String get maskVisionaryAsSubscription =>
      'Afficher Visionary comme un abonnement';

  @override
  String get maskVisionaryDescription =>
      'Afficher Visionary comme un abonnement classique';

  @override
  String get hideVisionaryIdBadge => 'Masquer le badge Visionary ID';

  @override
  String hideVisionaryIdBadgeWithSequence(int sequence) {
    return 'Masquer le badge d\'ID Visionary (#$sequence)';
  }

  @override
  String get hideVisionaryIdDescription => 'Supprimer votre badge Visionary ID';

  @override
  String get operatorPassName => 'Operator Pass';

  @override
  String operatorPassSince(String since) {
    return 'Operator Pass depuis $since';
  }

  @override
  String get operatorPassShowBadgeOnProfile =>
      'Afficher le badge sur mon profil';

  @override
  String operatorPassHideDate(String operatorPassName) {
    return 'Masquer quand vous avez obtenu votre $operatorPassName';
  }

  @override
  String get operatorPassHideCount =>
      'Masquer le nombre d’Operator Pass que vous avez';

  @override
  String get avatarDescriptionNonPremium =>
      'JPEG, PNG, WebP. 10 Mo max. Recommandé : 512×512 px. Les avatars animés (GIF) nécessitent Plutonium.';

  @override
  String get bannerPlutoniumUpsell =>
      'Personnalisez votre profil avec une image de bannière statique ou animée pour qu\'il se démarque.';

  @override
  String get getPlutonium => 'Obtenir Plutonium';

  @override
  String get plutoniumNotAvailableTitle => 'Plutonium';

  @override
  String get plutoniumNotSoldHere =>
      'Plutonium ne peut pas être acheté dans cette version de l\'application.';

  @override
  String get profilePreviewLabel => 'Aperçu';

  @override
  String get profilePreviewMessage => 'Message';

  @override
  String profilePreviewMemberSince(String productName) {
    return 'Membre de $productName depuis le';
  }

  @override
  String get unclaimedAccountTitle => 'Compte non finalisé';

  @override
  String get unclaimedAccountDescription =>
      'Votre compte n\'a pas encore été revendiqué. Sans e-mail ni mot de passe, vous pourriez perdre l\'accès. Revendiquez votre compte maintenant pour le sécuriser.';

  @override
  String get claimAccount => 'Finaliser l’inscription';

  @override
  String get profileTypeLabel => 'Type de profil';

  @override
  String get profileTypeGlobal => 'Profil global';

  @override
  String get profileTypeGuildDescription =>
      'Vous modifiez votre profil spécifique à cette communauté. Ce profil ne sera visible que dans cette communauté et remplacera votre profil global.';

  @override
  String get communityNicknameLabel => 'Surnom dans la communauté';

  @override
  String get perGuildPremiumUpsellText =>
      'La personnalisation de votre avatar, bannière, couleur d\'accent et biographie pour des communautés individuelles nécessite Plutonium. Le pseudonyme et les pronoms de la communauté sont gratuits pour tous.';

  @override
  String get avatarModeInherit => 'Utiliser le profil global';

  @override
  String get avatarModeCustom => 'Utiliser une image personnalisée';

  @override
  String get avatarModeUnset => 'Ne pas afficher';

  @override
  String get profileSavedToast => 'Profil mis à jour';

  @override
  String get sudoTitle => 'Vérifiez votre identité';

  @override
  String get sudoDescription =>
      'Cette action nécessite une vérification pour continuer.';

  @override
  String get sudoAuthenticatorCode => 'Code d\'authentification';

  @override
  String get sudoMethodPassword => 'Mot de passe';

  @override
  String get sudoMethodTotp => 'Authentificateur';

  @override
  String get sudoVerificationFailed =>
      'La vérification a échoué. Veuillez réessayer.';

  @override
  String get sudoWrongPassword => 'Ce mot de passe est incorrect. Réessayez.';

  @override
  String get sudoEmailCodeSend => 'M’envoyer un code par e-mail';

  @override
  String get sudoEmailCodeSent =>
      'Nous avons envoyé un code à 6 chiffres à votre adresse e-mail.';

  @override
  String get sudoEmailCodeLabel => 'Code reçu par e-mail';

  @override
  String get sudoEmailCodeResend => 'Envoyer un nouveau code';

  @override
  String get sudoSsoReauthHint =>
      'Reconnectez-vous pour confirmer qu\'il s\'agit bien de vous.';

  @override
  String get sudoSsoReauthButtonGeneric => 'Se reconnecter';

  @override
  String sudoSsoReauthButton(String provider) {
    return 'Se connecter avec $provider';
  }

  @override
  String get sudoSsoReauthWrongAccount =>
      'Tu t\'es connecté à un autre compte. Connecte-toi avec le compte que tu utilises ici.';

  @override
  String get sudoPasskeyUnavailable =>
      'Les clés d\'accès de cette instance ne fonctionnent pas dans cette application. Utilisez votre application d\'authentification ou un code de secours, ou confirmez sur le web.';

  @override
  String get sudoPasskeyUnavailableOnLinux =>
      'Cette application ne peut pas utiliser les clés d\'accès sous Linux. Confirmez plutôt cette action sur le web ou sur un autre appareil.';

  @override
  String get securityAccountTitle => 'Compte';

  @override
  String get securityAccountDescription =>
      'Gérez votre e-mail, votre mot de passe et les paramètres de votre compte';

  @override
  String get securitySectionTitle => 'Sécurité';

  @override
  String get securitySectionDescription =>
      'Protégez votre compte avec l\'authentification à deux facteurs et les passkeys';

  @override
  String get securitySectionDescriptionNoPasskeys =>
      'Protégez votre compte avec l\'authentification à deux facteurs';

  @override
  String get securityLoginEmailSectionTitle => 'Paramètres de l\'e-mail';

  @override
  String securityLoginEmailSectionDescription(String productName) {
    return 'Gérez l\'adresse e-mail que vous utilisez pour vous connecter à $productName';
  }

  @override
  String get securityLoginEmailAddressLabel => 'Adresse e-mail';

  @override
  String get securityLoginNoEmailSet => 'Aucune adresse e-mail définie';

  @override
  String get securityLoginChangeEmail => 'Changer d\'adresse e-mail';

  @override
  String get securityLoginAddEmail => 'Ajouter un e-mail';

  @override
  String get securityLoginReveal => 'Afficher';

  @override
  String get securityLoginHide => 'Masquer';

  @override
  String get securityLoginPasswordSectionTitle => 'Mot de passe';

  @override
  String get securityLoginPasswordSectionDescription =>
      'Changez votre mot de passe pour sécuriser votre compte';

  @override
  String get securityLoginCurrentPasswordLabel => 'Mot de passe actuel';

  @override
  String securityLoginPasswordLastChanged(String date) {
    return 'Dernière modification : $date';
  }

  @override
  String get securityLoginPasswordNeverChanged =>
      'Dernière modification : Jamais';

  @override
  String get securityLoginNoPasswordSet => 'Aucun mot de passe défini';

  @override
  String get securityLoginChangePassword => 'Changer le mot de passe';

  @override
  String get securityLoginSetPassword => 'Définir le mot de passe';

  @override
  String get passwordChangeTitle => 'Changer le mot de passe';

  @override
  String get passwordChangeIntroDescription =>
      'Nous enverrons un code de vérification à votre adresse e-mail pour confirmer votre identité avant de changer votre mot de passe.';

  @override
  String get passwordChangeStart => 'Démarrer';

  @override
  String get passwordChangeVerifyTitle => 'Vérifiez votre e-mail';

  @override
  String get passwordChangeVerifyDescription =>
      'Entrez le code de vérification envoyé à votre adresse e-mail.';

  @override
  String get passwordChangeVerificationCode => 'Code de vérification';

  @override
  String get passwordChangeVerify => 'Vérifier';

  @override
  String get passwordChangeNewPasswordTitle =>
      'Définir un nouveau mot de passe';

  @override
  String get passwordChangeNewPasswordDescription =>
      'Entrez votre nouveau mot de passe ci-dessous.';

  @override
  String get passwordChangeNewPassword => 'Nouveau mot de passe';

  @override
  String get passwordChangeConfirmPassword =>
      'Confirmer le nouveau mot de passe';

  @override
  String get passwordChangeSubmit => 'Changer le mot de passe';

  @override
  String get passwordChangeSuccess => 'Mot de passe modifié';

  @override
  String get passwordChangePasswordsDoNotMatch =>
      'Les mots de passe ne correspondent pas';

  @override
  String get passwordChangeInvalidCode => 'Code invalide ou expiré';

  @override
  String get emailChangeTitle => 'Changer d\'adresse e-mail';

  @override
  String get emailChangeIntroDescription =>
      'Nous enverrons des codes de vérification pour confirmer votre identité avant de modifier votre adresse e-mail.';

  @override
  String get emailChangeStart => 'Démarrer';

  @override
  String get emailChangeVerifyOriginalTitle => 'Vérifier l\'e-mail actuel';

  @override
  String get emailChangeVerifyOriginalDescription =>
      'Entrez le code de vérification envoyé à votre adresse e-mail actuelle.';

  @override
  String get emailChangeNewEmailTitle => 'Saisir la nouvelle adresse e-mail';

  @override
  String get emailChangeNewEmailDescription =>
      'Entrez la nouvelle adresse e-mail que vous souhaitez utiliser.';

  @override
  String get emailChangeNewEmailLabel => 'Nouvelle adresse e-mail';

  @override
  String get emailChangeNewEmailSubmit => 'Envoyer le code de vérification';

  @override
  String get emailChangeVerifyNewTitle => 'Vérifier le nouvel e-mail';

  @override
  String get emailChangeVerifyNewDescription =>
      'Entrez le code de vérification envoyé à votre nouvelle adresse e-mail.';

  @override
  String get emailChangeSuccess => 'E-mail modifié';

  @override
  String get emailChangeInvalidCode => 'Code invalide ou expiré';

  @override
  String get resend => 'Renvoyer';

  @override
  String resendCountdown(int seconds) {
    return 'Renvoyer (${seconds}s)';
  }

  @override
  String get verificationCode => 'Code de vérification';

  @override
  String get verify => 'Vérifier';

  @override
  String get enable => 'Activer';

  @override
  String get disable => 'Désactiver';

  @override
  String get delete => 'Supprimer';

  @override
  String get save => 'Enregistrer';

  @override
  String get securityTfaSectionTitle => 'Authentification à deux facteurs';

  @override
  String get securityTfaSectionDescription =>
      'Ajoutez une couche de sécurité supplémentaire à votre compte';

  @override
  String get securityTfaAuthenticatorApp => 'Application d\'authentification';

  @override
  String get securityTfaAuthenticatorEnabled =>
      'L\'authentification à deux facteurs est activée';

  @override
  String get securityTfaAuthenticatorDisabled =>
      'Utiliser une application d’authentification pour générer les codes de l’authentification à deux facteurs';

  @override
  String get securityTfaBackupCodes => 'Codes de secours';

  @override
  String get securityTfaBackupCodesDescription =>
      'Afficher et gérer vos codes de secours pour la récupération de compte';

  @override
  String get securityTfaViewCodes => 'Afficher les codes';

  @override
  String get securityPasskeysSectionTitle => 'Clés d\'accès';

  @override
  String get securityPasskeysSectionDescription =>
      'Utilisez des clés d\'accès pour vous connecter sans mot de passe et pour l\'authentification à deux facteurs';

  @override
  String get securityPasskeysRegistered => 'Clés d\'accès enregistrées';

  @override
  String get securityPasskeysNone => 'Aucune clé d\'accès enregistrée';

  @override
  String securityPasskeysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'clés d\'accès',
      one: 'clé d\'accès',
    );
    return '$count $_temp0 enregistrée(s) (max 10)';
  }

  @override
  String get securityPasskeysAdd => 'Ajouter une clé d\'accès';

  @override
  String securityPasskeysAdded(String date) {
    return 'Ajoutée le : $date';
  }

  @override
  String securityPasskeysLastUsed(String date) {
    return 'Dernière utilisation : $date';
  }

  @override
  String get securityPasskeysRename => 'Renommer';

  @override
  String get securityPasskeysDeleteTitle => 'Supprimer la clé d\'accès';

  @override
  String securityPasskeysDeleteDescription(String name) {
    return 'Êtes-vous sûr de vouloir supprimer la clé d\'accès « $name » ?';
  }

  @override
  String get securityPasskeyNameTitle => 'Nommer la clé d\'accès';

  @override
  String get securityPasskeyNameLabel => 'Nom de la clé d\'accès';

  @override
  String get securityPasskeyNameHint =>
      'ex. : YubiKey, iPhone, ordinateur professionnel';

  @override
  String get securityClaimTitle => 'Fonctionnalités de sécurité';

  @override
  String get securityClaimDescription =>
      'Finalisez votre inscription pour accéder aux fonctionnalités de sécurité comme l’authentification à deux facteurs et les clés d’accès.';

  @override
  String get securityVerifyEmailRequired =>
      'Vous devez vérifier votre adresse e-mail avant de pouvoir configurer l\'authentification à deux facteurs ou les passkeys.';

  @override
  String get totpEnableTitle => 'Configurer l\'application d\'authentification';

  @override
  String get totpEnableDescription =>
      'Scannez le code QR avec votre application d\'authentification pour générer des codes pour l\'authentification à deux facteurs.';

  @override
  String get totpEnableCodeLabel => 'Code';

  @override
  String get totpEnableCodeHint =>
      'Entrez le code à 6 chiffres de votre application d\'authentification';

  @override
  String get totpEnableSuccess =>
      'L\'authentification à deux facteurs a été activée';

  @override
  String get totpDisableTitle => 'Supprimer l\'application d\'authentification';

  @override
  String get totpDisableDescription =>
      'Entrez le code à 6 chiffres de votre application d\'authentification pour désactiver l\'authentification à deux facteurs.';

  @override
  String get totpDisableSuccess =>
      'Authentification à deux facteurs désactivée';

  @override
  String get backupCodesTitle => 'Codes de secours';

  @override
  String get backupCodesWarning =>
      'Si vous perdez l\'accès à votre application d\'authentification et que vous n\'avez pas ces codes, vous serez définitivement bloqué hors de votre compte. Téléchargez-les ou copiez-les maintenant et stockez-les en lieu sûr.';

  @override
  String get backupCodesCopy => 'Copier';

  @override
  String get backupCodesCopied =>
      'Codes de secours copiés dans le presse-papiers';

  @override
  String get backupCodesAcknowledge =>
      'J\'ai téléchargé ou copié mes codes de secours et je les ai stockés en lieu sûr.';

  @override
  String get backupCodesDone => 'Terminé';

  @override
  String get dangerZoneSectionTitle => 'Zone de danger';

  @override
  String get dangerZoneSectionDescription =>
      'Actions irréversibles et destructrices';

  @override
  String get dangerZoneDisableTitle => 'Désactiver le compte';

  @override
  String get dangerZoneDisableDescription =>
      'Désactiver temporairement votre compte. Vous pourrez le réactiver plus tard en vous reconnectant.';

  @override
  String get dangerZoneDeleteEntryDescription =>
      'Supprimez votre compte et vos données personnelles. Vous pouvez aussi supprimer vos messages.';

  @override
  String get dangerZoneDeleteIntro =>
      'Votre compte, votre profil et vos données personnelles sont supprimés. Les messages que vous ne supprimez pas restent là où vous les avez envoyés, sans votre nom ni votre profil.';

  @override
  String get dangerZoneDeleteMessagesLabel => 'Supprimer aussi mes messages';

  @override
  String get dangerZoneDeleteMessagesHint =>
      'Supprime tous les messages que vous avez envoyés dans les MP, les MP de groupe et les communautés, en même temps que votre compte.';

  @override
  String dangerZoneDeleteExportHint(String privacyDashboard) {
    return 'Pour conserver une copie de vos données, demandez d\'abord une exportation dans le $privacyDashboard.';
  }

  @override
  String get dangerZoneDeleteLater => 'Supprimer dans 14 jours';

  @override
  String get dangerZoneDeleteLaterHint =>
      'Vous pouvez annuler en vous connectant pendant ces 14 jours.';

  @override
  String get dangerZoneDeleteSchedule => 'Programmer la suppression';

  @override
  String get dangerZoneDeleteScheduleHint =>
      'Votre compte est supprimé après le délai d\'attente de cette instance. Si vous vous connectez avant, la suppression est annulée.';

  @override
  String get dangerZoneDeleteNow => 'Supprimer maintenant';

  @override
  String get dangerZoneDeleteNowConfirmTitle =>
      'Supprimer votre compte maintenant ?';

  @override
  String get dangerZoneDeleteNowConfirmBody =>
      'Votre compte est supprimé immédiatement et ne pourra pas être récupéré.';

  @override
  String get dangerZoneDeleteAppStoreBilling =>
      'Votre abonnement Plutonium est facturé par Apple. La suppression de votre compte ne l\'annule pas, alors annulez-le d\'abord dans l\'App Store.';

  @override
  String get dangerZoneDeleteGooglePlayBilling =>
      'Votre abonnement Plutonium est facturé par Google Play. La suppression de votre compte ne l\'annule pas, alors annulez-le d\'abord dans Google Play.';

  @override
  String get dangerZoneDisableConfirmDescription =>
      'La désactivation de votre compte vous déconnectera de toutes les sessions. Vous pourrez réactiver votre compte à tout moment en vous reconnectant.';

  @override
  String get dangerZoneDeleteTitle => 'Supprimer le compte';

  @override
  String get dangerZoneDeleteCannotDeleteAccount =>
      'Impossible de supprimer le compte';

  @override
  String get dangerZoneDeleteOwnsCommunitiesList =>
      'Vous êtes propriétaire de ces communautés. Supprimez chacune d\'elles, ou transférez-la à un autre membre, avant de supprimer votre compte.';

  @override
  String get dangerZoneDeleteOwnedCommunitiesHelp =>
      'Touchez une communauté pour ouvrir ses paramètres. « Supprimer la communauté » se trouve en bas. Pour la céder, ouvrez « Membres », touchez un membre, touchez les trois points sur son profil et choisissez « Transférer la propriété ».';

  @override
  String get claimAccountTitle => 'Finalisez votre inscription';

  @override
  String get claimAccountDescription =>
      'Finalisez votre inscription en ajoutant une adresse e-mail et un mot de passe à votre compte. Nous vous enverrons un code pour vérifier votre adresse e-mail avant de terminer.';

  @override
  String get claimAccountEmailLabel => 'E-mail';

  @override
  String get claimAccountPasswordLabel => 'Mot de passe';

  @override
  String get claimAccountSendCode => 'Envoyer le code';

  @override
  String get claimAccountVerifyDescription =>
      'Saisissez le code que nous avons envoyé à votre adresse e-mail pour la vérifier. Votre mot de passe sera défini une fois le code confirmé.';

  @override
  String get claimAccountSuccess => 'Inscription finalisée';

  @override
  String get genericError => 'Une erreur est survenue';

  @override
  String get networkErrorMessage =>
      'Une erreur est survenue. Veuillez réessayer.';

  @override
  String get invalidCode => 'Code invalide';

  @override
  String relativeTimeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'il y a $count ans',
      one: 'il y a 1 an',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'il y a $count mois',
      one: 'il y a 1 mois',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'il y a $count jours',
      one: 'il y a 1 jour',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'il y a $count heures',
      one: 'il y a 1 heure',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'il y a $count minutes',
      one: 'il y a 1 minute',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'il y a $count semaines',
      one: 'il y a 1 semaine',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dans $count minutes',
      one: 'dans 1 minute',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dans $count heures',
      one: 'dans 1 heure',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dans $count jours',
      one: 'dans 1 jour',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dans $count semaines',
      one: 'dans 1 semaine',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dans $count mois',
      one: 'dans 1 mois',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dans $count ans',
      one: 'dans 1 an',
    );
    return '$_temp0';
  }

  @override
  String get relativeTimeJustNow => 'à l\'instant';

  @override
  String get authorizedAppsTitle => 'Applications autorisées';

  @override
  String authorizedAppsDescription(String productName) {
    return 'Ces applications ont reçu l\'autorisation d\'accéder à votre compte $productName.';
  }

  @override
  String get authorizedAppsEmptyTitle => 'Aucune application autorisée';

  @override
  String get authorizedAppsEmptyDescription =>
      'Vous n\'avez autorisé aucune application à accéder à votre compte.';

  @override
  String get authorizedAppsLoadError =>
      'Échec du chargement des applications autorisées';

  @override
  String authorizedAppsAuthorizedOn(String date) {
    return 'Autorisé le $date';
  }

  @override
  String get authorizedAppsPermissionsGranted => 'Permissions accordées';

  @override
  String get authorizedAppsRevoke => 'Révoquer';

  @override
  String get authorizedAppsRevokeTitle => 'Révoquer l\'accès à l\'application';

  @override
  String authorizedAppsRevokeDescription(String appName) {
    return 'Voulez-vous vraiment révoquer l\'accès de $appName ? Cette application n\'aura plus accès à votre compte.';
  }

  @override
  String get authorizedAppsScopeIdentify =>
      'Accéder à vos informations de profil de base (nom d\'utilisateur, avatar, etc.)';

  @override
  String get authorizedAppsScopeEmail => 'Voir votre adresse e-mail';

  @override
  String get authorizedAppsScopeGuilds =>
      'Voir les communautés dont vous êtes membre';

  @override
  String get authorizedAppsScopeConnections => 'Voir vos comptes connectés';

  @override
  String get authorizedAppsScopeBot =>
      'Ajouter un bot à une communauté avec les permissions demandées';

  @override
  String get authorizedAppsScopeAdmin =>
      'Accéder aux points d\'accès administratifs';

  @override
  String get applicationsTitle => 'Applications';

  @override
  String get applicationsCreate => 'Créer une application';

  @override
  String get applicationsCreateSubmit => 'Créer';

  @override
  String get applicationsCreateClaimTooltip =>
      'Finalisez votre inscription pour créer des applications.';

  @override
  String applicationsDocsLink(String domain) {
    return 'Lire la documentation ($domain)';
  }

  @override
  String get applicationsLoadError => 'Impossible de charger les applications';

  @override
  String get applicationsLoadErrorDescription =>
      'Vérifiez votre connexion et réessayez.';

  @override
  String get applicationsEmptyTitle => 'Aucune application pour l\'instant';

  @override
  String applicationsEmptyDescription(String apiName) {
    return 'Créez votre première application pour commencer à utiliser $apiName.';
  }

  @override
  String applicationsCreated(String date) {
    return 'Créé le $date';
  }

  @override
  String get applicationsName => 'Nom de l\'application';

  @override
  String get applicationsNameHint => 'Mon application';

  @override
  String get applicationsNameRequired => 'Le nom de l\'application est requis';

  @override
  String get applicationsBackToList => 'Retour à la liste';

  @override
  String get applicationsDetailLoadError =>
      'Impossible de charger cette application';

  @override
  String get applicationsDetailLoadErrorDescription =>
      'Réessayez ou revenez à la liste des applications.';

  @override
  String get applicationsId => 'ID de l\'application';

  @override
  String get applicationsCopyId => 'Copier l\'ID';

  @override
  String get applicationsSecretsTitle => 'Secrets et jetons';

  @override
  String get applicationsSecretsDescription =>
      'Gardez-les en sécurité. La régénération interrompra les intégrations existantes.';

  @override
  String get applicationsClientSecret => 'Secret client';

  @override
  String get applicationsBotToken => 'Jeton du bot';

  @override
  String get applicationsRegenerate => 'Régénérer';

  @override
  String get applicationsRegenerateClientSecretTitle =>
      'Régénérer le secret client ?';

  @override
  String get applicationsRegenerateBotTokenTitle =>
      'Régénérer le jeton du bot ?';

  @override
  String get applicationsRegenerateClientSecretDescription =>
      'La régénération invalidera le secret actuel. Mettez à jour tout code qui utilise l\'ancienne valeur.';

  @override
  String get applicationsRegenerateBotTokenDescription =>
      'La régénération invalidera le jeton actuel. Mettez à jour tout code qui utilise l\'ancienne valeur.';

  @override
  String get applicationsClientSecretRegenerated =>
      'Secret client régénéré. Mettez à jour tout code utilisant l\'ancien secret.';

  @override
  String get applicationsBotTokenRegenerated =>
      'Jeton du bot régénéré. Mettez à jour tout code qui utilise l\'ancien jeton.';

  @override
  String get applicationsRegenerateFailed =>
      'Impossible de régénérer le secret';

  @override
  String get applicationsInfoTitle => 'Informations sur l\'application';

  @override
  String get applicationsInfoDescription =>
      'Paramètres de base et URI de redirection autorisés.';

  @override
  String get applicationsPublicBot => 'Bot public';

  @override
  String get applicationsPublicBotDescription =>
      'Autoriser tout le monde à inviter ce bot dans ses communautés.';

  @override
  String get applicationsRequireCodeGrant =>
      'Exiger le flux OAuth2 avec code d’autorisation';

  @override
  String get applicationsRequireCodeGrantDescription =>
      'Nécessite une URI de redirection et un code d\'autorisation lors de l\'invitation de ce bot.';

  @override
  String get applicationsRedirectUris => 'URI de redirection';

  @override
  String get applicationsAddRedirect => 'Ajouter une redirection';

  @override
  String get applicationsDeleteRedirect => 'Supprimer l\'URI de redirection';

  @override
  String get applicationsBotProfileTitle => 'Profil du bot';

  @override
  String get applicationsBotProfileDescription =>
      'Avatar, tag et détails de profil enrichis pour votre bot.';

  @override
  String get applicationsBotAvatar => 'Avatar du bot';

  @override
  String get applicationsUsernameRequired => 'Le nom d\'utilisateur est requis';

  @override
  String get applicationsUsernameTooLong =>
      'Le nom d\'utilisateur doit contenir au maximum 32 caractères';

  @override
  String get applicationsUsernameInvalid =>
      'Le nom d\'utilisateur ne peut contenir que des lettres, des chiffres et des tirets bas';

  @override
  String get applicationsBotUsername => 'Nom d\'utilisateur du bot';

  @override
  String get applicationsDiscriminator => 'Numéro de distinction';

  @override
  String get applicationsBotBio => 'Bio du bot';

  @override
  String get applicationsBotBioHint =>
      'Un bot utile qui fait des choses incroyables !';

  @override
  String get applicationsNoBotBanner => 'Pas de bannière de bot';

  @override
  String get applicationsFriendlyBot => 'Bot convivial';

  @override
  String get applicationsFriendlyBotDescription =>
      'Autoriser les utilisateurs à envoyer des demandes d\'ami à ce bot pour approbation manuelle.';

  @override
  String get applicationsManualFriendApproval =>
      'Exiger l’approbation manuelle des demandes d’ami';

  @override
  String get applicationsManualFriendApprovalDescription =>
      'Les demandes d\'ami pour ce bot nécessitent une approbation manuelle.';

  @override
  String get applicationsOauthBuilderTitle => 'Générateur d\'URL OAuth2';

  @override
  String get applicationsOauthBuilderDescription =>
      'Créez une URL d\'autorisation avec des scopes et des permissions.';

  @override
  String get applicationsScopes => 'Portées';

  @override
  String get applicationsRedirectUri => 'URI de redirection';

  @override
  String get applicationsSelectRedirectUri =>
      'Sélectionner une URI de redirection';

  @override
  String get applicationsRedirectRequiredCodeGrant =>
      'Une URI de redirection est requise, car ce bot utilise le flux OAuth2 avec code d’autorisation.';

  @override
  String get applicationsRedirectRequiredScopes =>
      'Une URI de redirection est requise lorsque d’autres portées que bot sont utilisées.';

  @override
  String get applicationsBotPermissions => 'Permissions du bot';

  @override
  String get applicationsAuthorizeUrl => 'URL d\'autorisation';

  @override
  String get applicationsAuthorizeUrlPlaceholder =>
      'Sélectionner les portées et, si nécessaire, l’URI de redirection';

  @override
  String get applicationsCopyAuthorizeUrl => 'Copier l\'URL d\'autorisation';

  @override
  String get applicationsCopiedUrl => 'URL copiée dans le presse-papiers';

  @override
  String get applicationsDangerTitle => 'Zone de danger';

  @override
  String get applicationsDangerSubtitle =>
      'Cette action est irréversible. La suppression de l\'application entraîne également la suppression de son bot.';

  @override
  String get applicationsDangerHelper =>
      'Une fois supprimée, l\'application et ses identifiants sont définitivement retirés.';

  @override
  String get applicationsDelete => 'Supprimer l\'application';

  @override
  String applicationsDeleteConfirmDescription(String name) {
    return 'Voulez-vous vraiment supprimer $name ? Cette action est irréversible. Toutes les données associées, y compris l’utilisateur bot, seront définitivement supprimées.';
  }

  @override
  String get applicationsDeleteFailed =>
      'Impossible de supprimer l’application';

  @override
  String get applicationsUpdated => 'Application mise à jour avec succès';

  @override
  String get applicationsNoChanges => 'Aucune modification à enregistrer';

  @override
  String get applicationsSearchBots => 'Applications et bots';

  @override
  String get applicationsSearchBotsDescription =>
      'Créer et gérer des applications et des bots pour votre compte';

  @override
  String get applicationsSearchInfoDescription =>
      'Modifier les informations de base de l\'application et les URI de redirection';

  @override
  String get applicationsSearchBotProfileDescription =>
      'Modifier l\'avatar, le tag, la bio, la bannière et le comportement des demandes d\'amis du bot';

  @override
  String get applicationsSearchOauthDescription =>
      'Créer une URL d’autorisation avec des portées, des redirections et des permissions de bot';

  @override
  String get applicationsSearchSecretsDescription =>
      'Afficher et régénérer les secrets client et les jetons de bot';

  @override
  String get applicationsSearchBotsKeyword => 'Bots';

  @override
  String get applicationsSearchDocumentation => 'Documentation';

  @override
  String get blockedUsersTitle => 'Utilisateurs bloqués';

  @override
  String get blockedUsersDescription =>
      'Les utilisateurs bloqués ne peuvent pas vous envoyer de demandes d’ami ni de messages privés.';

  @override
  String get blockedUsersEmptyTitle => 'Aucun utilisateur bloqué';

  @override
  String get blockedUsersEmptyDescription =>
      'Vous n\'avez bloqué personne pour l\'instant.';

  @override
  String get blockedUsersLoadError =>
      'Échec du chargement des utilisateurs bloqués';

  @override
  String get blockedUsersUnblock => 'Débloquer';

  @override
  String get blockedUsersUnblockTitle => 'Débloquer l\'utilisateur';

  @override
  String blockedUsersUnblockDescription(String username) {
    return 'Voulez-vous vraiment débloquer $username ?';
  }

  @override
  String get blockedUsersCopyTag => 'Copier le nom d\'utilisateur';

  @override
  String get blockedUsersCopyId => 'Copier l\'identifiant de l\'utilisateur';

  @override
  String get userProfileLoadError => 'Impossible de charger le profil';

  @override
  String get userProfileLoading => 'Chargement du profil';

  @override
  String get userProfileRetry => 'Réessayer';

  @override
  String get userProfileMessage => 'Message';

  @override
  String get userProfileVoiceCall => 'Appel vocal';

  @override
  String get userProfileVideoCall => 'Appel vidéo';

  @override
  String get userProfileEditProfile => 'Modifier le profil';

  @override
  String userProfileStaffBadgeTooltip(String productName) {
    return 'Équipe $productName';
  }

  @override
  String userProfileCtpBadgeTooltip(String productName) {
    return 'Équipe Communauté $productName';
  }

  @override
  String userProfilePartnerBadgeTooltip(String productName) {
    return 'Partenaire $productName';
  }

  @override
  String userProfileBugHunterBadgeTooltip(String productName) {
    return 'Chasseur de bugs $productName';
  }

  @override
  String userProfilePremiumSubscriberSinceTooltip(
    String premiumProductFullName,
    String date,
  ) {
    return 'Abonné à $premiumProductFullName depuis le $date';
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
    return 'Visionnaire $productName depuis le $date';
  }

  @override
  String userProfileVisionaryIdTooltip(int sequence) {
    return 'ID Visionnaire n°$sequence';
  }

  @override
  String userProfileMutualFriends(int count) {
    return 'Amis en commun ($count)';
  }

  @override
  String userProfileMutualCommunities(int count) {
    return 'Communautés en commun ($count)';
  }

  @override
  String get userProfileMutualFriendsTitle => 'Amis en commun';

  @override
  String get userProfileMutualCommunitiesTitle => 'Communautés en commun';

  @override
  String get userProfileNoMutualFriends => 'Aucun ami en commun trouvé.';

  @override
  String get userProfileNoMutualCommunities =>
      'Aucune communauté en commun trouvée.';

  @override
  String userProfileMutualCommunityNickname(String nickname) {
    return 'Pseudo : $nickname';
  }

  @override
  String get userProfileOpenBlockedDmTitle => 'Ouvrir le MP';

  @override
  String userProfileOpenBlockedDmDescription(String username) {
    return 'Vous avez bloqué $username. Vous ne pourrez pas envoyer de messages tant que vous ne l\'aurez pas débloqué.';
  }

  @override
  String get blockedUserComposerBarrierAction => 'Débloquer';

  @override
  String get userProfileOpenDm => 'Ouvrir le MP';

  @override
  String get userProfileNoteTitle => 'Note';

  @override
  String get userProfileNoteVisibility => '(visible uniquement par vous)';

  @override
  String get userProfileNoteSave => 'Enregistrer';

  @override
  String get userProfileNoteDelete => 'Supprimer';

  @override
  String get userProfileMemberSince => 'Membre depuis';

  @override
  String get userProfileAboutMe => 'À propos de moi';

  @override
  String get userProfileRoles => 'Rôles';

  @override
  String get memberRoleAdd => 'Ajouter un rôle';

  @override
  String memberRoleRemove(String roleName) {
    return 'Retirer le rôle $roleName';
  }

  @override
  String get userProfileNoRolesInCommunity =>
      'Cet utilisateur n\'a aucun rôle dans cette communauté.';

  @override
  String memberRolesNoRolesYet(String rolesSettingsPath) {
    return 'Aucun rôle pour l\'instant. Ajoutez des rôles dans $rolesSettingsPath';
  }

  @override
  String get memberRolesNoRolesAvailable => 'Aucun rôle disponible';

  @override
  String memberRolesNoRolesAvailableDescription(String rolesSettingsPath) {
    return 'Il n’y a actuellement aucun rôle à attribuer dans cette communauté, mais vous pouvez en créer un nouveau dans $rolesSettingsPath.';
  }

  @override
  String get guildSettingsTitle => 'Paramètres de la communauté';

  @override
  String get guildSettingsRolesTab => 'Rôles';

  @override
  String get memberRolesConfirmOk => 'OK';

  @override
  String get userProfileLocalTime => 'Heure locale';

  @override
  String get profileLocalTimeSettingsTitle => 'Heure locale du profil';

  @override
  String profileLocalTimeSettingsSummary(String productName) {
    return 'Définissez votre fuseau horaire une fois pour que $productName puisse maintenir à jour votre décalage UTC lorsque l’heure d’été change. Les autres utilisateurs ne peuvent voir que votre décalage UTC, et non votre identifiant de fuseau horaire exact.';
  }

  @override
  String get profileLocalTimeEditButton => 'Modifier l\'heure locale du profil';

  @override
  String get profileLocalTimeTimezoneLabel => 'Fuseau horaire';

  @override
  String profileLocalTimeTimezoneHelp(String productName) {
    return 'Choisissez le fuseau horaire que $productName utilise pour calculer votre décalage UTC et afficher l’heure locale de votre profil.';
  }

  @override
  String get profileLocalTimeSearchTimezones =>
      'Rechercher des fuseaux horaires';

  @override
  String get profileLocalTimeNotSet => 'Non défini';

  @override
  String profileLocalTimePrivacyNote(
    String timezoneIdentifierExample,
    String productName,
  ) {
    return 'Les autres utilisateurs ne peuvent voir que votre décalage UTC actuel lorsque vous choisissez de partager l’heure locale de votre profil. Ils ne voient pas votre identifiant de fuseau horaire exact, tel que $timezoneIdentifierExample. $productName conserve cet identifiant afin que le décalage puisse être mis à jour automatiquement lors des changements d’heure d’été.';
  }

  @override
  String get profileLocalTimePrivacyEveryone => 'Tout le monde';

  @override
  String get profileLocalTimePrivacyEveryoneDesc =>
      'Autoriser toute personne pouvant consulter votre profil complet à voir votre heure locale';

  @override
  String get profileLocalTimePrivacyFriends => 'Amis';

  @override
  String get profileLocalTimePrivacyFriendsDesc =>
      'Autoriser vos amis à voir votre heure locale';

  @override
  String get profileLocalTimePrivacyCommunityMembers =>
      'Membres de la communauté';

  @override
  String get profileLocalTimePrivacyCommunityMembersDesc =>
      'Autoriser les membres de vos communautés à voir votre heure locale';

  @override
  String get userProfileSameTimeAsYou => 'Même heure que vous';

  @override
  String userProfileTimeAheadOfYou(String duration) {
    return '$duration d\'avance sur vous';
  }

  @override
  String userProfileTimeBehindYou(String duration) {
    return '$duration de retard sur vous';
  }

  @override
  String userProfileTimezoneDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours heures',
      one: '1 heure',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutes',
      one: '1 minute',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String userProfileTimezoneDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours heures',
      one: '1 heure',
    );
    return '$_temp0';
  }

  @override
  String userProfileTimezoneDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutes',
      one: '1 minute',
    );
    return '$_temp0';
  }

  @override
  String get userProfileCopyUsername => 'Copier le nom d\'utilisateur';

  @override
  String get userProfileCopyUserId => 'Copier l\'identifiant de l\'utilisateur';

  @override
  String get userProfileViewMainProfile => 'Voir le profil principal';

  @override
  String get userProfileViewCommunityProfile =>
      'Voir le profil dans la communauté';

  @override
  String get userProfileBlockUser => 'Bloquer l\'utilisateur';

  @override
  String get userProfileUnblockUser => 'Débloquer l\'utilisateur';

  @override
  String get userProfileRemoveFriend => 'Supprimer l\'ami';

  @override
  String get userProfileBlockConfirmTitle => 'Bloquer l\'utilisateur';

  @override
  String userProfileBlockConfirmDescription(String username) {
    return 'Êtes-vous sûr de vouloir bloquer $username ?';
  }

  @override
  String get userProfileUnblockConfirmTitle => 'Débloquer l\'utilisateur';

  @override
  String userProfileUnblockConfirmDescription(String username) {
    return 'Êtes-vous sûr de vouloir débloquer $username ?';
  }

  @override
  String get userProfileRemoveFriendConfirmTitle => 'Supprimer l\'ami';

  @override
  String userProfileRemoveFriendConfirmDescription(String username) {
    return 'Êtes-vous sûr de vouloir supprimer $username de vos amis ?';
  }

  @override
  String get userProfileFailedSaveNote =>
      'Échec de l\'enregistrement de la note';

  @override
  String get userProfileChangeNickname => 'Modifier le surnom';

  @override
  String get userProfileKick => 'Expulser';

  @override
  String get userProfileBan => 'Bannir';

  @override
  String get userProfileTimeout => 'Appliquer une restriction temporaire';

  @override
  String get userProfileRemoveTimeout => 'Lever la restriction temporaire';

  @override
  String get userProfileTransferOwnership => 'Transférer la propriété';

  @override
  String get userProfileReportMessage => 'Signaler le message';

  @override
  String get userProfileReportUserProfile => 'Signaler le profil';

  @override
  String userProfileKickConfirmTitle(String username) {
    return 'Expulser $username ?';
  }

  @override
  String userProfileKickConfirmDescription(String username) {
    return 'Êtes-vous sûr de vouloir expulser $username ? Il pourra rejoindre avec une nouvelle invitation.';
  }

  @override
  String get userProfileRemoveTimeoutConfirmTitle => 'Supprimer le silence ?';

  @override
  String userProfileRemoveTimeoutConfirmDescription(String username) {
    return 'La suppression du silence permettra à $username de renvoyer des messages, de réagir et de rejoindre à nouveau les salons vocaux.';
  }

  @override
  String get userProfileTransferConfirmTitle => 'Transférer la propriété ?';

  @override
  String userProfileTransferConfirmDescription(String username) {
    return 'Transférer la propriété de cette communauté à $username ? Ceci est irréversible et vous perdrez tous les privilèges de propriétaire.';
  }

  @override
  String userProfileBanSheetTitle(String username) {
    return 'Bannir $username';
  }

  @override
  String get userProfileBanDurationLabel => 'Durée du bannissement';

  @override
  String get userProfileBanCustomSecondsLabel =>
      'Durée personnalisée (secondes)';

  @override
  String userProfileBanCustomSecondsHelper(int min, int max) {
    return 'Toute valeur entre $min et $max secondes';
  }

  @override
  String get userProfileBanDeleteHistoryLabel =>
      'Supprimer l\'historique des messages';

  @override
  String get userProfileBanDeleteNone => 'Ne pas supprimer';

  @override
  String get userProfileBanDelete24h => '24 dernières heures';

  @override
  String get userProfileBanDelete7d => '7 derniers jours';

  @override
  String get userProfileBanReasonLabel => 'Raison (facultative)';

  @override
  String get userProfileBanReasonHint => 'Saisir un motif de bannissement';

  @override
  String get userProfileBanSubmit => 'Bannir le membre';

  @override
  String userProfileTimeoutSheetTitle(String username) {
    return 'Mettre en silence $username';
  }

  @override
  String get userProfileTimeoutDurationLabel =>
      'Durée de la restriction temporaire';

  @override
  String get userProfileTimeoutSubmit => 'Mettre le membre en silence';

  @override
  String get userProfileNicknameLabel => 'Surnom';

  @override
  String get userProfileNicknameHint => 'Entrez un surnom';

  @override
  String get userProfileNicknameSave => 'Enregistrer';

  @override
  String userProfileKickSuccess(String username) {
    return '$username a été expulsé(e)';
  }

  @override
  String userProfileBanSuccess(String username) {
    return '$username a été banni(e)';
  }

  @override
  String userProfileTimeoutSuccess(String username) {
    return '$username a été mis(e) en silence';
  }

  @override
  String userProfileRemoveTimeoutSuccess(String username) {
    return 'Le silence de $username a été supprimé';
  }

  @override
  String get userProfileNicknameSuccess => 'Surnom mis à jour';

  @override
  String get userProfileTransferSuccess => 'Propriété transférée';

  @override
  String get durationPermanent => 'Permanente';

  @override
  String get duration60Seconds => '60 secondes';

  @override
  String get duration5Minutes => '5 minutes';

  @override
  String get duration10Minutes => '10 minutes';

  @override
  String get duration1Hour => '1 heure';

  @override
  String get duration12Hours => '12 heures';

  @override
  String get duration1Day => '1 jour';

  @override
  String get duration3Days => '3 jours';

  @override
  String get duration5Days => '5 jours';

  @override
  String get duration1Week => '1 semaine';

  @override
  String get duration2Weeks => '2 semaines';

  @override
  String get duration1Month => '1 mois';

  @override
  String get durationCustom => 'Personnalisé…';

  @override
  String typingIndicatorOne(String name) {
    return 'Touche $name en train de taper...';
  }

  @override
  String typingIndicatorTwo(String name1, String name2) {
    return '$name1 et $name2 sont en train de taper...';
  }

  @override
  String typingIndicatorThree(String name1, String name2, String name3) {
    return '$name1, $name2 et $name3 sont en train de taper...';
  }

  @override
  String get typingIndicatorMultiple =>
      'Plusieurs personnes sont en train d\'écrire...';

  @override
  String typingIndicatorPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personnes écrivent…',
      one: '$count personne écrit…',
    );
    return '$_temp0';
  }

  @override
  String get typingIndicatorHandful =>
      'Une poignée de guerriers du clavier se préparent...';

  @override
  String get typingIndicatorSymphony =>
      'Une symphonie de clics de touches est en cours...';

  @override
  String get typingIndicatorFiesta =>
      'C\'est une véritable fiesta de frappe ici';

  @override
  String get typingIndicatorApocalypse => 'C\'est une apocalypse de frappe';

  @override
  String systemJoinGladYoureHere(String username) {
    return 'Ravi de vous voir, $username !';
  }

  @override
  String systemJoinWelcomeMakeYourselfAtHome(String username) {
    return 'Bienvenue, $username ! Faites comme chez vous.';
  }

  @override
  String systemJoinHelloNiceToHaveYouHere(String username) {
    return 'Bonjour, $username ! Nous sommes ravis de vous compter parmi nous.';
  }

  @override
  String systemJoinHelloJumpInWheneverYoureReady(String username) {
    return 'Bonjour, $username ! Rejoignez-nous quand vous voulez.';
  }

  @override
  String systemJoinHeyGreatToSeeYouHere(String username) {
    return 'Salut $username, ravi de vous voir ici !';
  }

  @override
  String systemJoinHeyThereHopeYouEnjoyYourStay(String username) {
    return 'Salut, $username ! Nous espérons que vous apprécierez votre séjour.';
  }

  @override
  String systemJoinHeyWelcomeAboard(String username) {
    return 'Salut $username, bienvenue à bord !';
  }

  @override
  String systemJoinGladYouMadeIt(String username) {
    return 'Vous voilà, $username !';
  }

  @override
  String systemJoinWelcomeIn(String username) {
    return 'Bienvenue, $username !';
  }

  @override
  String systemJoinWelcome(String username) {
    return 'Bienvenue, $username !';
  }

  @override
  String systemJoinWelcomeWereGladYoureHere(String username) {
    return 'Bienvenue, $username ! Nous sommes ravis de vous compter parmi nous.';
  }

  @override
  String systemJoinWelcomeHopeYouEnjoyYourTimeHere(String username) {
    return 'Bienvenue, $username ! Nous espérons que vous passerez un bon moment ici.';
  }

  @override
  String systemJoinWelcomeYourNextConversationStartsHere(String username) {
    return 'Bienvenue, $username ! Votre prochaine conversation commence ici.';
  }

  @override
  String systemJoinWelcomeWereHappyToHaveYouHere(String username) {
    return 'Bienvenue, $username. Nous sommes ravis de vous compter parmi nous.';
  }

  @override
  String systemJoinGreatToSeeYouWelcomeIn(String username) {
    return 'Ravi de vous revoir, $username ! Bienvenue.';
  }

  @override
  String systemJoinYoureHereGoodToHaveYouWithUs(String username) {
    return 'Vous êtes là, $username ! Content de vous avoir parmi nous.';
  }

  @override
  String systemJoinYouveArrivedLetsGetStarted(String username) {
    return 'Bienvenue, $username ! C\'est parti.';
  }

  @override
  String get relativeTimeShortNow => 'maintenant';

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
      other: '$count h',
      one: '1 h',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '${count}j',
      one: '1j',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mois',
      one: '1 mois',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '${count}a',
      one: '1a',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesTitle => 'Mes appareils';

  @override
  String get linkedDevicesDescription =>
      'Voir tous les appareils actuellement connectés à votre compte. Révoquez les sessions que vous ne reconnaissez pas.';

  @override
  String get linkedDevicesCurrentDevice => 'Appareil actuel';

  @override
  String get linkedDevicesOtherDevices => 'Autres appareils';

  @override
  String get linkedDevicesEnterSelection => 'Passer en mode sélection';

  @override
  String get linkedDevicesExitSelection => 'Quitter le mode sélection';

  @override
  String get linkedDevicesSelectAll => 'Tout sélectionner';

  @override
  String get linkedDevicesClearSelection => 'Effacer la sélection';

  @override
  String get linkedDevicesRevokeTooltip => 'Révoquer l\'appareil';

  @override
  String get linkedDevicesSignOutAll =>
      'Se déconnecter de tous les autres appareils';

  @override
  String linkedDevicesSignOutN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se déconnecter de $count appareils',
      one: 'Se déconnecter de 1 appareil',
    );
    return '$_temp0';
  }

  @override
  String linkedDevicesSignOutSheetTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se déconnecter de $count appareils',
      one: 'Se déconnecter de 1 appareil',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetTitle =>
      'Se déconnecter de tous les autres appareils';

  @override
  String linkedDevicesSignOutSheetDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Cela déconnectera les appareils sélectionnés de votre compte. Vous devrez vous reconnecter sur ces appareils.',
      one:
          'Cela déconnectera l\'appareil sélectionné de votre compte. Vous devrez vous reconnecter sur cet appareil.',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetDescription =>
      'Cela déconnectera les appareils sélectionnés de votre compte. Vous devrez vous reconnecter sur ces appareils.';

  @override
  String get linkedDevicesSignOutConfirm => 'Continuer';

  @override
  String get linkedDevicesLogoutDisclaimer =>
      'Vous devrez vous reconnecter sur tous les appareils déconnectés';

  @override
  String get linkedDevicesLoadErrorTitle => 'Erreur réseau';

  @override
  String get linkedDevicesLoadErrorDescription =>
      'Nous avons des difficultés à nous connecter au continuum espace-temps. Veuillez vérifier votre connexion et réessayer.';

  @override
  String linkedDevicesRevokeSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Appareils révoqués',
      one: 'Appareil révoqué',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesRevokeError =>
      'Impossible de se déconnecter. Réessayez.';

  @override
  String get linkedDevicesUnknownOs => 'OS inconnu';

  @override
  String get linkedDevicesUnknownPlatform => 'Plateforme inconnue';

  @override
  String get linkedDevicesViewDetails => 'Voir les détails';

  @override
  String get linkedDevicesDetailsTitle => 'Détails de l’appareil';

  @override
  String get linkedDevicesDetailsDevice => 'Appareil';

  @override
  String get linkedDevicesDetailsClient => 'Client';

  @override
  String get linkedDevicesDetailsLocation => 'Localisation';

  @override
  String get linkedDevicesDetailsIp => 'Adresse IP';

  @override
  String get linkedDevicesDetailsLastUsed => 'Dernière utilisation';

  @override
  String get linkedDevicesCurrentSession => 'Session actuelle';

  @override
  String get linkedDevicesUnknown => 'Inconnu';

  @override
  String get slowmodeStatusEnabled => 'Mode lent activé';

  @override
  String slowmodeStatusActive(String remaining) {
    return 'Mode lent actif ($remaining)';
  }

  @override
  String slowmodeTooltipSetImmune(String durationLabel) {
    return 'Le mode lent est réglé sur $durationLabel, mais vous en êtes exempt.';
  }

  @override
  String slowmodeTooltipSetWait(String durationLabel) {
    return 'Le mode lent est réglé sur $durationLabel. Attendez avant d\'envoyer un autre message.';
  }

  @override
  String slowmodeTooltipSetChannel(String durationLabel) {
    return 'Le mode lent est réglé sur $durationLabel pour ce salon.';
  }

  @override
  String slowmodeDurationSeconds(int count) {
    return '$count s';
  }

  @override
  String slowmodeDurationMinutes(int count) {
    return '$count min';
  }

  @override
  String slowmodeDurationHours(int count) {
    return '$count h';
  }

  @override
  String slowmodeDurationDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours',
      one: '1 jour',
    );
    return '$_temp0';
  }

  @override
  String get channelNoSendPermissionHint =>
      'Vous ne pouvez pas envoyer de messages dans ce salon.';

  @override
  String systemDmComposerBarrier(String productName) {
    return 'Annonces système de l\'équipe $productName. Vous ne pouvez pas répondre ici.';
  }

  @override
  String get channelComposerBarrierGuildSendDisabled =>
      'La messagerie est temporairement suspendue dans cette communauté.';

  @override
  String get channelComposerBarrierTimedOut =>
      'Vous faites l’objet d’une restriction temporaire. L’envoi de messages, les réactions et les connexions vocales sont suspendus jusqu’à sa fin.';

  @override
  String get channelComposerBarrierUnclaimedAccount =>
      'Vous devez finaliser votre inscription pour envoyer des messages dans cette communauté.';

  @override
  String get channelComposerBarrierUnverifiedEmail =>
      'Vous devez vérifier votre adresse e-mail pour envoyer des messages dans cette communauté.';

  @override
  String get channelComposerBarrierAccountTooNew =>
      'Votre compte est trop récent pour envoyer des messages dans cette communauté.';

  @override
  String get channelComposerBarrierNotMemberLongEnough =>
      'Vous n\'êtes pas membre de cette communauté depuis assez longtemps pour envoyer des messages.';

  @override
  String get channelComposerBarrierVerifyEmail => 'Vérifier l\'e-mail';

  @override
  String get accountLimitedNotice =>
      'L\'envoi de messages a été mis en pause sur votre compte. Consultez vos e-mails pour savoir comment y remédier en une étape rapide.';

  @override
  String get messagingPausedTextDidNotGoThrough => 'Mon SMS n\'est pas passé';

  @override
  String messagingPausedHelpBody(String supportEmail) {
    return 'Écrivez à $supportEmail et une personne vérifiera votre compte. Vous pouvez aussi répondre à l\'e-mail que nous vous avons envoyé.';
  }

  @override
  String get messagingPausedHelpCountryLabel => 'Pays où vous vous trouvez';

  @override
  String get messagingPausedHelpCopyDetails => 'Copier les détails';

  @override
  String get messagingPausedHelpEmailSupport => 'Écrire au support';

  @override
  String messagingPausedHelpAccountIdLine(String accountId) {
    return 'ID du compte : $accountId';
  }

  @override
  String messagingPausedHelpUsernameLine(String username) {
    return 'Nom d\'utilisateur : $username';
  }

  @override
  String messagingPausedHelpAccountCreatedLine(String createdAt) {
    return 'Compte créé : $createdAt';
  }

  @override
  String messagingPausedHelpCountryLine(String country) {
    return 'Pays : $country';
  }

  @override
  String get chatAttachmentPayloadTooLarge =>
      'Ces fichiers sont trop volumineux pour être envoyés ensemble';

  @override
  String get chatAttachmentDropToUpload =>
      'Déposez les fichiers pour les télécharger';

  @override
  String get chatAttachmentDropToSend =>
      'Déposez les fichiers pour les envoyer maintenant';

  @override
  String get voiceMessageTitle => 'Message vocal';

  @override
  String get voiceMessageHoldHint =>
      'Maintenez pour enregistrer. Faites glisser pour supprimer, balayez vers le haut pour verrouiller ou relâchez pour envoyer.';

  @override
  String get voiceMessageDiscard => 'Supprimer le message vocal';

  @override
  String get voiceMessageSend => 'Envoyer un message vocal';

  @override
  String get voiceMessageMicPermissionDenied =>
      'Impossible de démarrer l\'enregistrement. Autorisez l\'accès au microphone.';

  @override
  String get voiceMessageMicInUse =>
      'Quittez l\'appel vocal pour enregistrer un message vocal.';

  @override
  String get voiceMessageRecordingFailed =>
      'Échec de l\'enregistrement. Veuillez réessayer.';

  @override
  String get voiceMessageSendFailed =>
      'Impossible d\'envoyer le message vocal. Réessayez.';

  @override
  String get voiceMessagePlay => 'Lire';

  @override
  String get voiceMessagePause => 'Pause';

  @override
  String get voiceMessageSeekForward => 'Avancer';

  @override
  String get voiceMessageSeekBackward => 'Reculer';

  @override
  String get chatAttachmentEditTitle => 'Modifier la pièce jointe';

  @override
  String get chatAttachmentFilenameLabel => 'Nom du fichier';

  @override
  String get chatAttachmentDescriptionLabel => 'Description';

  @override
  String get chatAttachmentDescriptionHint => 'Texte alternatif facultatif';

  @override
  String get chatAttachmentSpoilerLabel => 'Marquer comme spoiler';

  @override
  String get chatAttachmentRemove => 'Supprimer la pièce jointe';

  @override
  String get chatAttachmentDownload => 'Télécharger';

  @override
  String get chatAttachmentDownloadedToast => 'Enregistré dans les photos';

  @override
  String get chatAttachmentDownloadFailedToast =>
      'Impossible de télécharger la pièce jointe';

  @override
  String chatAttachmentDownloadPhotosAccessToast(String productName) {
    return '$productName a besoin d\'accéder à votre photothèque pour enregistrer cette pièce jointe.';
  }

  @override
  String get chatAttachmentExpiredTooltip => 'Pièce jointe expirée';

  @override
  String chatTextualPreviewExpandLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Afficher ($count lignes)',
      one: 'Afficher ($count ligne)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Réduire ($count lignes)',
      one: 'Réduire ($count ligne)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewExpandRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Afficher ($count lignes)',
      one: 'Afficher ($count ligne)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Réduire ($count lignes)',
      one: 'Réduire ($count ligne)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... ($count lignes restantes)',
      one: '... ($count ligne restante)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... ($count lignes restantes)',
      one: '... ($count ligne restante)',
    );
    return '$_temp0';
  }

  @override
  String get chatTextualPreviewViewWholeFile => 'Afficher le fichier entier';

  @override
  String get chatTextualPreviewChangeLanguage => 'Changer la langue';

  @override
  String get chatTextualPreviewSearchLanguage => 'Rechercher la langue…';

  @override
  String get chatTextualPreviewSyntaxHighlighting => 'Coloration syntaxique';

  @override
  String get chatTextualPreviewNoLanguagesFound => 'Aucun résultat';

  @override
  String get chatTextualPreviewMoreOptions => 'Plus d\'options';

  @override
  String get chatTextualPreviewWrapText => 'Retour à la ligne';

  @override
  String chatTextualPreviewSizeError(int previewLimitKb) {
    return 'Le fichier est trop volumineux pour l\'aperçu intégré (limite de $previewLimitKb Ko).';
  }

  @override
  String get chatTextualPreviewLoadError => 'Impossible de charger l\'aperçu.';

  @override
  String get chatTextualPreviewLanguagePlaintext => 'Texte brut';

  @override
  String get chatTextualPreviewCopy => 'Copier';

  @override
  String get chatAttachmentSourceGallery => 'Galerie';

  @override
  String get chatAttachmentSourceCamera => 'Caméra';

  @override
  String get chatAttachmentSourceBrowse => 'Parcourir les fichiers';

  @override
  String get chatAttachmentSpoiler => 'Spoiler';

  @override
  String get chatMediaSpoilerOverlayLabel => 'SPOILER';

  @override
  String get chatMediaSpoilerRevealLabel => 'Afficher le spoiler';

  @override
  String get matureMediaRevealButton => 'Afficher';

  @override
  String get matureMediaRevealLabel => 'Afficher le média sensible';

  @override
  String get matureMediaAppLockedLabel =>
      'Les médias sensibles sont masqués sur iPhone et iPad.';

  @override
  String get matureMediaMinorLockedLabel =>
      'Les médias sensibles sont masqués pour votre compte.';

  @override
  String get matureContentTitle => 'Contenu pour adultes';

  @override
  String get matureCommunityTitle => 'Communauté réservée aux adultes';

  @override
  String get matureCategoryTitle => 'Catégorie réservée aux adultes';

  @override
  String get matureChannelTitle => 'Salon réservé aux adultes';

  @override
  String get communityContentWarningTitle =>
      'Avertissement concernant le contenu de la communauté';

  @override
  String get categoryContentWarningTitle =>
      'Avertissement relatif au contenu de la catégorie';

  @override
  String get channelContentWarningTitle =>
      'Avertissement sur le contenu du salon';

  @override
  String get defaultContentWarningBody => 'Ce contenu est sensible.';

  @override
  String get matureCommunityBody =>
      'Cette communauté est réservée aux adultes et peut contenir des éléments inappropriés pour certains utilisateurs.';

  @override
  String get matureCategoryBody =>
      'Cette catégorie est réservée aux adultes et peut contenir des éléments inappropriés pour certains utilisateurs.';

  @override
  String get matureChannelBody =>
      'Ce salon est réservé aux adultes et peut contenir des éléments inappropriés pour certains utilisateurs.';

  @override
  String get matureVoiceChannelBody =>
      'Ce salon vocal est réservé aux adultes et peut contenir des éléments inappropriés pour certains utilisateurs.';

  @override
  String get matureLinkChannelBody =>
      'Ce salon de lien est réservé aux adultes et peut ouvrir du contenu inapproprié pour certains utilisateurs.';

  @override
  String get matureCommunityUnavailableBody =>
      'Cette communauté réservée aux adultes n’est pas accessible avec votre compte.';

  @override
  String matureContentIosWebOptInInstanceBody(String webAddress) {
    return 'Activez les communautés et salons réservés aux adultes sur $webAddress depuis votre navigateur ou l\'application de bureau. Ils resteront masqués dans l\'application iOS jusque-là.';
  }

  @override
  String get matureCategoryUnavailableBody =>
      'Cette catégorie réservée aux adultes n’est pas accessible avec votre compte.';

  @override
  String get matureChannelUnavailableBody =>
      'Ce salon réservé aux adultes n’est pas accessible avec votre compte.';

  @override
  String get matureContentAppLockedBody =>
      'Le contenu 18+ est désactivé sur iPhone et iPad. Pour voir ici les communautés et les salons marqués 18+, ouvrez OpenPak sur le web ou sur ordinateur, allez dans « Confidentialité » dans vos paramètres et activez « Autoriser le contenu 18+ sur iPhone et iPad ».';

  @override
  String get matureMessageHiddenPreview => 'Message dans un salon 18+';

  @override
  String get ageRangeUnderMinimumTitle =>
      'OpenPak n\'est pas disponible sur ce compte';

  @override
  String get ageRangeUnderMinimumBody =>
      'La tranche d\'âge partagée par votre Apple Account est inférieure à 13 ans. OpenPak est réservé aux personnes âgées de 13 ans et plus.';

  @override
  String get ageRangeUnderMinimumBodyGoogle =>
      'La tranche d\'âge partagée par votre compte Google est inférieure à 13 ans. OpenPak est réservé aux personnes âgées de 13 ans et plus.';

  @override
  String get ageRangeUnlockUnderAdult =>
      'Le contenu pour adultes reste désactivé car la tranche d\'âge de votre compte Apple est inférieure à 18 ans. La tranche d\'âge reste sur cet appareil et n\'est pas envoyée à OpenPak.';

  @override
  String get ageRangeUnlockUnderAdultGoogle =>
      'Le contenu pour adultes reste désactivé car la tranche d\'âge de votre compte Google est inférieure à 18 ans. La tranche d\'âge reste sur cet appareil et n\'est pas envoyée à OpenPak.';

  @override
  String get matureMediaBlurSkipTitle =>
      'Afficher les images et vidéos des salons 18+ sans floutage';

  @override
  String get matureMediaBlurSkipBody =>
      'Dans certains pays, les images et vidéos des salons 18+ apparaissent floutées et vous devez appuyer sur chacune d\'elles pour l\'afficher. Pour éviter cela, vous pouvez partager la tranche d\'âge de votre compte Apple. OpenPak ne la reçoit que si elle est de 18 ans ou plus. Une tranche d\'âge inférieure à 18 ans reste sur cet appareil.';

  @override
  String get matureMediaBlurSkipBodyGoogle =>
      'Dans certains pays, les images et vidéos des salons 18+ apparaissent floutées et vous devez appuyer sur chacune d\'elles pour l\'afficher. Pour éviter cela, vous pouvez partager la tranche d\'âge de votre compte Google. OpenPak ne la reçoit que si elle est de 18 ans ou plus. Une tranche d\'âge inférieure à 18 ans reste sur cet appareil.';

  @override
  String get matureMediaBlurSkipHelpLink => 'En savoir plus sur le contenu 18+';

  @override
  String get matureMediaBlurSkipButton => 'Partager la tranche d\'âge';

  @override
  String get matureMediaBlurSkipFailed =>
      'OpenPak n\'a pas pu utiliser votre tranche d\'âge. Veuillez réessayer plus tard.';

  @override
  String get matureMediaBlurSkipSourceNotVerified =>
      'Google n\'a pas vérifié l\'âge indiqué sur votre compte Google, OpenPak ne peut donc pas l\'utiliser pour retirer le floutage. Vous pouvez toujours appuyer sur chaque image ou vidéo pour l\'afficher.';

  @override
  String get matureMediaBlurSkipInstallFromPlayHint =>
      'Le partage de la tranche d\'âge de votre compte Google nécessite la version d\'OpenPak issue de Google Play.';

  @override
  String get matureMediaBlurSkipFinishInPlayHint =>
      'Google Play nécessite une étape supplémentaire avant de pouvoir partager une tranche d\'âge. Ouvrez le Play Store pour la terminer, puis revenez et appuyez de nouveau sur « Partager la tranche d\'âge ».';

  @override
  String get communityAdultsOnlyMessage =>
      'Cette communauté est réservée aux adultes.';

  @override
  String get ageRangeUnlockDateOfBirthRequired =>
      'Votre compte doit comporter une date de naissance avant qu\'OpenPak puisse utiliser votre tranche d\'âge.';

  @override
  String get matureContentProceedButton => 'Continuer';

  @override
  String get matureContentUnderstandButton => 'J\'ai compris';

  @override
  String get matureContentOpenLinkButton => 'Ouvrir le lien';

  @override
  String get sensitiveContentFriendDmLabel => 'Messages privés d’amis';

  @override
  String get sensitiveContentNonFriendDmLabel =>
      'Messages privés d’autres personnes';

  @override
  String get sensitiveContentGuildLabel =>
      'Messages dans les salons de communauté';

  @override
  String get sensitiveContentFilterShow => 'Afficher';

  @override
  String get sensitiveContentFilterBlur => 'Flouter';

  @override
  String get sensitiveContentFilterBlock => 'Bloquer';

  @override
  String get sensitiveContentResetButton => 'Réinitialiser';

  @override
  String get sensitiveContentSaveButton => 'Enregistrer';

  @override
  String get sensitiveContentAppLockedHint =>
      'Pour choisir « Afficher » ici, ouvrez OpenPak sur le web ou sur ordinateur, allez dans « Confidentialité » dans vos paramètres et activez « Autoriser le contenu 18+ sur iPhone et iPad ».';

  @override
  String chatUploadingAttachmentsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fichiers',
      one: '1 fichier',
    );
    return 'Téléchargement de $_temp0';
  }

  @override
  String chatAttachmentExpiresOn(String date) {
    return 'Expire le $date';
  }

  @override
  String chatAttachmentExpiresBetween(String start, String end) {
    return 'Expire entre le $start et le $end';
  }

  @override
  String get connectionsTitle => 'Connexions';

  @override
  String connectionsDescription(String productName) {
    return 'Liez des comptes et des domaines externes à votre profil $productName. Les connexions vérifiées seront affichées sur votre profil pour que d\'autres puissent les voir.';
  }

  @override
  String get connectionsEmptyTitle => 'Aucune connexion pour l\'instant';

  @override
  String get connectionsEmptyDescriptionBluesky =>
      'Liez votre compte Bluesky ou vérifiez la propriété d\'un domaine pour les afficher sur votre profil.';

  @override
  String get connectionsEmptyDescriptionDomainOnly =>
      'Vérifiez la propriété d\'un domaine pour l\'afficher sur votre profil.';

  @override
  String get connectionsAddBluesky => 'Bluesky';

  @override
  String get connectionsAddDomain => 'Domaine';

  @override
  String get connectionsAddBlueskyAriaLabel => 'Ajouter une connexion Bluesky';

  @override
  String get connectionsAddDomainAriaLabel =>
      'Ajouter une connexion de domaine';

  @override
  String get connectionEdit => 'Modifier';

  @override
  String get connectionRemove => 'Supprimer';

  @override
  String get connectionVerifiedLabel => 'Cette connexion a été vérifiée.';

  @override
  String get connectionUnverifiedLabel =>
      'Cette connexion n\'a pas été vérifiée.';

  @override
  String get connectionAddTitle => 'Ajouter une connexion';

  @override
  String get connectionTypeLabel => 'Type de connexion';

  @override
  String get connectionHandleLabel => 'Pseudo';

  @override
  String get connectionDomainLabel => 'Domaine';

  @override
  String get connectionHandlePlaceholder => 'nomutilisateur.bsky.social';

  @override
  String get connectionDomainPlaceholder => 'example.com';

  @override
  String get connectionAlreadyExists => 'Vous avez déjà cette connexion.';

  @override
  String get connectionConnectBluesky => 'Se connecter avec Bluesky';

  @override
  String get connectionContinue => 'Continuer';

  @override
  String get connectionVerifyTitle => 'Vérifier la connexion';

  @override
  String get connectionVerifyInstructions =>
      'Utilisez l\'enregistrement ci-dessous pour prouver la propriété du domaine.';

  @override
  String get connectionDnsRecordTitle => 'Enregistrement DNS TXT';

  @override
  String get connectionDnsHostLabel => 'Hôte';

  @override
  String get connectionDnsValueLabel => 'Valeur';

  @override
  String get connectionCopyHost => 'Copier l\'hôte';

  @override
  String get connectionCopyValue => 'Copier la valeur';

  @override
  String get connectionCopied => 'Copié !';

  @override
  String get connectionTokenFileTitle => 'Fournir le fichier de jeton';

  @override
  String get connectionTokenFileDescription =>
      'Téléchargez **fluxer-verification** et placez-le dans votre dossier **.well-known** afin que nous puissions valider le domaine.';

  @override
  String get connectionTokenFileDownload => 'Télécharger fluxer-verification';

  @override
  String connectionTokenFileMeta(String dnsUrl) {
    return 'Le fichier contient le jeton de vérification que nous allons récupérer depuis **$dnsUrl**.';
  }

  @override
  String get connectionSaveTokenDialogTitle =>
      'Enregistrer fluxer-verification';

  @override
  String get connectionVerifyButton => 'Vérifier';

  @override
  String get connectionBack => 'Retour';

  @override
  String get connectionEditTitle => 'Modifier la connexion';

  @override
  String get connectionEditDescription =>
      'Choisissez qui peut voir cette connexion sur votre profil.';

  @override
  String get connectionVisibilityEveryone => 'Tout le monde';

  @override
  String get connectionVisibilityEveryoneDesc =>
      'Autoriser tout le monde à voir cette connexion sur votre profil';

  @override
  String get connectionVisibilityFriends => 'Amis';

  @override
  String get connectionVisibilityFriendsDesc =>
      'Autoriser vos amis à voir cette connexion';

  @override
  String get connectionVisibilityCommunityMembers => 'Membres de la communauté';

  @override
  String get connectionVisibilityCommunityMembersDesc =>
      'Autoriser les membres des communautés dont vous faites partie à voir cette connexion';

  @override
  String get connectionRemoveTitle => 'Supprimer la connexion';

  @override
  String get connectionRemoveDescription =>
      'Êtes-vous sûr de vouloir supprimer cette connexion ? Cette action est irréversible.';

  @override
  String get connectionRemoveConfirm => 'Supprimer';

  @override
  String get connectionsLoadError => 'Échec du chargement des connexions';

  @override
  String get connectionsReorderError => 'Échec de la mise à jour de l\'ordre';

  @override
  String get connectionInitiateFailed =>
      'Impossible de démarrer la vérification. Réessayez.';

  @override
  String get connectionVerifyFailed =>
      'Impossible de vérifier. Vérifiez votre enregistrement DNS et réessayez.';

  @override
  String get connectionBlueskyAuthorizeFailed =>
      'Impossible de démarrer l\'autorisation Bluesky.';

  @override
  String get connectionUpdateFailed =>
      'Impossible de mettre à jour la connexion';

  @override
  String get connectionRemoveFailed => 'Impossible de supprimer la connexion';

  @override
  String get connectionTokenSavedToast => 'fluxer-verification enregistré';

  @override
  String get connectionTokenSaveFailedToast =>
      'Impossible d\'enregistrer le fichier';

  @override
  String get connectionEnterHandle => 'Entrez un pseudonyme Bluesky.';

  @override
  String get connectionEnterDomain => 'Entrez un domaine.';

  @override
  String get connectionsEmptyDescriptionAccounts =>
      'Associez vos comptes ou vérifiez la propriété d\'un domaine pour les afficher sur votre profil.';

  @override
  String connectionsAddProviderAriaLabel(String providerName) {
    return 'Ajouter une connexion $providerName';
  }

  @override
  String connectionConnectWithProvider(String providerName) {
    return 'Se connecter avec $providerName';
  }

  @override
  String connectionProviderInstructions(String providerName) {
    return '$providerName s\'ouvre dans votre navigateur. Connectez-vous-y pour associer votre compte.';
  }

  @override
  String connectionProviderAuthorizeFailed(String providerName) {
    return 'Impossible de démarrer l\'autorisation $providerName.';
  }

  @override
  String get connectionUnavailable => 'Indisponible';

  @override
  String get lookAndFeelThemeSectionTitle => 'Thème';

  @override
  String get lookAndFeelThemeSectionDescription =>
      'Choisissez l\'apparence du système ou une apparence sombre, anthracite ou claire.';

  @override
  String get lookAndFeelHdrSectionTitle => 'Plage dynamique élevée';

  @override
  String get lookAndFeelHdrSectionDescription =>
      'Contrôlez la façon dont les images HDR s\'affichent sur les écrans compatibles HDR.';

  @override
  String get lookAndFeelHdrFullName => 'Plage dynamique complète';

  @override
  String get lookAndFeelHdrFullDescription =>
      'Afficher les images HDR avec la luminosité et la gamme de couleurs maximales.';

  @override
  String get lookAndFeelHdrStandardName => 'Gamme standard';

  @override
  String get lookAndFeelHdrStandardDescription =>
      'Convertir les images HDR en plage standard, réduisant ainsi la luminosité maximale.';

  @override
  String get lookAndFeelHdrDisplayModeLabel => 'Mode d\'affichage HDR';

  @override
  String get lookAndFeelThemeDark => 'Thème sombre';

  @override
  String get lookAndFeelThemeDarkLegacy => 'Ancien thème sombre';

  @override
  String get lookAndFeelThemeCoal => 'Thème charbon';

  @override
  String get lookAndFeelThemeLight => 'Thème clair';

  @override
  String get lookAndFeelThemeSystem => 'Thème du système';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesLabel =>
      'Synchroniser le thème sur tous les appareils';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesDescription =>
      'Lorsque cette option est activée, les modifications de thème seront synchronisées sur tous vos appareils. Lorsqu\'elle est désactivée, cet appareil utilisera son propre paramètre de thème.';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesSystemDescription =>
      'Le thème du système désactive automatiquement la synchronisation pour suivre les préférences de votre système sur cet appareil.';

  @override
  String get lookAndFeelUseSystemDynamicColorsLabel =>
      'Utiliser les couleurs Material You';

  @override
  String get lookAndFeelUseSystemDynamicColorsDescription =>
      'Teinter le thème avec les couleurs système de votre appareil.';

  @override
  String get lookAndFeelThemeSyncFailed =>
      'Impossible de synchroniser le thème avec votre compte. Veuillez réessayer.';

  @override
  String get lookAndFeelThemeColorsTitle => 'Couleurs du thème';

  @override
  String get lookAndFeelThemeColorsConfigureDescription =>
      'Personnalisez individuellement les couleurs du thème sur cet appareil.';

  @override
  String lookAndFeelThemeColorsEditingMode(String mode) {
    return 'Modification de $mode';
  }

  @override
  String get lookAndFeelThemeColorsSyncSectionTitle =>
      'Synchronisation avec Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioLabel =>
      'Utiliser les couleurs de Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioDescription =>
      'Lorsque cette option est activée, les modifications de couleurs faites dans Theme Studio sur ordinateur s\'appliquent à cet appareil. Lorsqu\'elle est désactivée, cet appareil conserve ses propres couleurs.';

  @override
  String get lookAndFeelThemeColorsSyncToStudioLabel =>
      'Envoyer les modifications de couleurs à Theme Studio';

  @override
  String get lookAndFeelThemeColorsSyncToStudioDescription =>
      'Lorsque cette option est activée, les couleurs que vous modifiez ici sont synchronisées avec Theme Studio sur vos autres appareils. Lorsqu\'elle est désactivée, Theme Studio sur ordinateur conserve ses propres couleurs.';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioOffBanner =>
      'Les modifications de couleurs de Theme Studio sur ordinateur ne s\'appliqueront pas à cet appareil.';

  @override
  String get lookAndFeelThemeColorsEssentialSectionTitle =>
      'Couleurs essentielles';

  @override
  String get lookAndFeelThemeColorsChatBackgroundWallpaperNote =>
      'Si vous avez défini un fond d\'écran de discussion, cette couleur ne sera pas visible.';

  @override
  String lookAndFeelThemeColorsResetForMode(String mode) {
    return 'Réinitialiser toutes les couleurs pour $mode';
  }

  @override
  String get lookAndFeelThemeColorsResetConfirmTitle =>
      'Réinitialiser les couleurs du thème ?';

  @override
  String lookAndFeelThemeColorsResetConfirmBody(String mode) {
    return 'Cela supprime vos couleurs personnalisées pour $mode sur cet appareil.';
  }

  @override
  String get lookAndFeelThemeColorsGroupBrandButtons => 'Marque et boutons';

  @override
  String get lookAndFeelThemeColorsGroupChatSurfaces =>
      'Discussion et messages';

  @override
  String get lookAndFeelThemeColorsGroupSidebars =>
      'Barres latérales et navigation';

  @override
  String get lookAndFeelThemeColorsGroupText => 'Texte';

  @override
  String get lookAndFeelThemeColorsGroupHeaders => 'En-têtes';

  @override
  String get lookAndFeelThemeColorsGroupStatus => 'Statut';

  @override
  String get lookAndFeelThemeColorsGroupEmbedsMarkup =>
      'Contenus intégrés et mentions';

  @override
  String get lookAndFeelThemeColorsGroupAccentsAlerts => 'Accents et alertes';

  @override
  String get lookAndFeelThemeColorsGroupControls => 'Surfaces et commandes';

  @override
  String get lookAndFeelChatFontScalingTitle => 'Taille de la police du chat';

  @override
  String get lookAndFeelChatFontScalingDescription =>
      'Ajuster la taille de la police dans la zone de discussion.';

  @override
  String get lookAndFeelChatFontSizeLabel => 'Taille de la police du chat';

  @override
  String get lookAndFeelAppZoomTitle => 'Niveau de zoom de l’application';

  @override
  String get lookAndFeelAppZoomDescription =>
      'Ajuster le niveau de zoom de l\'application.';

  @override
  String get lookAndFeelChatWallpaperTitle => 'Fond d\'écran du chat';

  @override
  String get lookAndFeelChatWallpaperDescription =>
      'Choisissez un arrière-plan pour le chat. Il reste sur cet appareil.';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyTooltip =>
      'Ce paramètre reste sur cet appareil';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyToast =>
      'Le fond d\'écran du chat est enregistré uniquement sur cet appareil et n\'est pas synchronisé avec d\'autres appareils.';

  @override
  String get lookAndFeelChatWallpaperDefaultLabel => 'Par défaut';

  @override
  String get lookAndFeelChatWallpaperCustomLabel => 'Image personnalisée';

  @override
  String get lookAndFeelChatWallpaperStarfieldLabel => 'Champ d\'étoiles';

  @override
  String lookAndFeelChatWallpaperColorLabel(String id) {
    return 'Couleur $id';
  }

  @override
  String lookAndFeelChatWallpaperGradientLabel(String id) {
    return 'Dégradé $id';
  }

  @override
  String get lookAndFeelChatWallpaperDimLabel => 'Estomper le fond d\'écran';

  @override
  String get lookAndFeelChatWallpaperPickFailed =>
      'Impossible de définir cette image comme fond d\'écran.';

  @override
  String get lookAndFeelMessagesSectionTitle => 'Messages';

  @override
  String get lookAndFeelMessagesSectionDescription =>
      'Choisissez comment les messages s\'affichent dans les salons de discussion.';

  @override
  String get lookAndFeelMessageGroupSpacingLabel =>
      'Espacement entre les groupes de messages';

  @override
  String lookAndFeelMessageGroupSpacingValue(int spacing) {
    return '$spacing px';
  }

  @override
  String lookAndFeelPixelsAccessibleValue(int value) {
    return '$value pixels';
  }

  @override
  String get lookAndFeelMessageDisplayModeLabel =>
      'Mode d\'affichage des messages';

  @override
  String get lookAndFeelMessageDisplayComfyName => 'Confortable';

  @override
  String get lookAndFeelMessageDisplayComfyDescription =>
      'Mise en page aérée avec une séparation visuelle claire entre les messages.';

  @override
  String get lookAndFeelMessageDisplayDenseName => 'Dense';

  @override
  String get lookAndFeelMessageDisplayDenseDescription =>
      'Optimise l\'affichage des messages avec un espacement minimal.';

  @override
  String get lookAndFeelHideUserAvatarsLabel =>
      'Masquer les avatars des utilisateurs';

  @override
  String get lookAndFeelInterfaceTitle => 'Interface';

  @override
  String get lookAndFeelInterfaceDescription =>
      'Personnaliser les éléments et les comportements de l\'interface.';

  @override
  String get lookAndFeelChannelTypingIndicatorsTitle =>
      'Indicateurs de saisie dans la liste des salons';

  @override
  String get lookAndFeelChannelTypingIndicatorsDescription =>
      'Choisissez comment les indicateurs de frappe apparaissent dans la liste des salons lorsque quelqu\'un tape dans un salon.';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsName =>
      'Indicateur de saisie + avatars';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsDescription =>
      'Afficher l\'indicateur de saisie avec les avatars des utilisateurs dans la liste des salons';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyName =>
      'Seulement l\'indicateur de saisie';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyDescription =>
      'Afficher uniquement l\'indicateur de saisie, sans les avatars';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenName => 'Masqué';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenDescription =>
      'Ne pas afficher les indicateurs de saisie dans la liste des salons';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorLabel =>
      'Afficher la frappe sur le salon sélectionné';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorDescription =>
      'Lorsqu\'elle est désactivée (par défaut), les indicateurs de frappe n\'apparaîtront pas sur le salon que vous consultez actuellement.';

  @override
  String get lookAndFeelTypingIndicatorPreviewChannelName => 'général';

  @override
  String get lookAndFeelKeyboardHintsTitle =>
      'Indications de raccourcis clavier';

  @override
  String get lookAndFeelKeyboardHintsDescription =>
      'Contrôlez si les indices de raccourcis clavier apparaissent dans les infobulles.';

  @override
  String get lookAndFeelHideKeyboardHintsLabel =>
      'Masquer les indices clavier dans les infobulles';

  @override
  String get lookAndFeelHideKeyboardHintsDescription =>
      'Lorsqu\'elle est activée, les badges de raccourcis sont masqués dans les fenêtres contextuelles d\'infobulles.';

  @override
  String get lookAndFeelGuildSidebarTitle => 'Barre latérale des serveurs';

  @override
  String get lookAndFeelGuildSidebarDescription =>
      'Configurez la façon dont la barre latérale des serveurs affiche les messages directs.';

  @override
  String guildUnavailableOutageTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count communautés sont temporairement indisponibles en raison d\'un dysfonctionnement du condensateur de flux.',
      one:
          '1 communauté est temporairement indisponible en raison d\'un dysfonctionnement du condensateur de flux.',
    );
    return '$_temp0';
  }

  @override
  String get communityTemporarilyUnavailable =>
      'Communauté temporairement indisponible';

  @override
  String get guildUnavailableDescription =>
      'Une erreur est survenue. Nous y travaillons.';

  @override
  String get guildNotFoundTitle =>
      'Ce n\'est pas la communauté que vous recherchez.';

  @override
  String get guildNotFoundDescription =>
      'La communauté que vous recherchez a peut-être été supprimée ou vous n\'y avez peut-être pas accès.';

  @override
  String guildStaffOnlyAccessibleNagbar(
    String communityName,
    String productName,
  ) {
    return '$communityName est actuellement accessible uniquement aux membres de l’équipe $productName';
  }

  @override
  String get guildNavbarTemporarilyUnavailable => 'temporairement indisponible';

  @override
  String get lookAndFeelCollapseDMsLabel => 'Réduire les MP dans un dossier';

  @override
  String lookAndFeelCollapseDMsDescription(String productName) {
    return 'Lorsqu\'elle est activée, les MP non lus dans la barre latérale des serveurs sont réduits dans un dossier sur le bouton $productName. Cliquez sur le bouton $productName lorsque vous êtes sur la page des MP pour développer ou réduire le dossier.';
  }

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelLabel =>
      'Ouvrir les communautés sur votre dernier salon';

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelDescription =>
      'Toucher une communauté vous amène directement au dernier salon que vous y avez consulté. Balayez vers la droite pour voir sa liste de salons.';

  @override
  String get lookAndFeelChannelListSectionTitle => 'Liste des salons';

  @override
  String get lookAndFeelChannelListSectionDescription =>
      'Gérer le comportement de l\'indicateur de messages non lus pour les salons mis en sourdine dans les listes de salons.';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsLabel =>
      'Afficher l\'indicateur de messages non lus sur les salons mis en sourdine';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsDescription =>
      'Lorsqu\'elle est activée, les salons mis en sourdine affichent un indicateur de non-lu atténué sur le côté gauche. Les mentions apparaissent toujours indépendamment de ce paramètre.';

  @override
  String get lookAndFeelActiveNowSectionTitle => 'Actif en ce moment';

  @override
  String get lookAndFeelActiveNowSectionDescription =>
      'Contrôlez la façon dont \"Actifs maintenant\" apparaît dans l\'application.';

  @override
  String get lookAndFeelShowActiveNowLabel =>
      'Afficher « Actif en ce moment » sur l’écran d’accueil';

  @override
  String get lookAndFeelShowActiveNowDescription =>
      'Affichez « Actif en ce moment » sur l’écran d’accueil pour retrouver vos amis actifs dans les salons vocaux. Vous verrez un aperçu, le contexte du salon, les personnes déjà présentes et un moyen de les rejoindre rapidement.';

  @override
  String get lookAndFeelFavoritesSectionTitle => 'Favoris';

  @override
  String get lookAndFeelFavoritesSectionDescription =>
      'Contrôlez la visibilité des favoris dans toute l\'application.';

  @override
  String get lookAndFeelEnableFavoritesLabel => 'Activer les favoris';

  @override
  String get lookAndFeelEnableFavoritesDescription =>
      'Lorsqu\'elle est activée, vous pouvez mettre des salons en favoris et ils apparaîtront dans la section Favoris. Lorsqu\'elle est désactivée, tous les éléments d\'interface liés aux favoris (boutons, éléments de menu) seront masqués. Vos favoris existants seront conservés.';

  @override
  String get favoritesTitle => 'Favoris';

  @override
  String get favoritesEmptyTitle => 'Aucun favori pour le moment';

  @override
  String get favoritesEmptyDescription =>
      'Étoilez des chaînes depuis l\'en-tête de chat pour les conserver ici.';

  @override
  String get favoritesWelcomeTitle => 'Bienvenue dans les favoris';

  @override
  String get favoritesWelcomeDescription =>
      'Votre espace personnel pour accéder rapidement aux salons, messages privés et groupes que vous aimez. Appuyez sur l\'étoile de n\'importe quel salon pour l\'ajouter ici.';

  @override
  String get favoritesWelcomeTip =>
      'Pas pour vous ? Désactivez-le à tout moment.';

  @override
  String get favoritesDisableButton => 'Désactiver les favoris';

  @override
  String get favoritesAddedToast => 'Ajouté aux favoris';

  @override
  String get favoritesRemovedToast => 'Retiré des favoris';

  @override
  String get favoritesHiddenToast => 'Favoris masqués';

  @override
  String get favoritesMute => 'Désactiver les notifications des favoris';

  @override
  String get favoritesUnmute => 'Réactiver les notifications des favoris';

  @override
  String get favoritesHeaderMenu => 'Menu des favoris';

  @override
  String get favoritesCreateCategory => 'Créer une catégorie';

  @override
  String get favoritesCategoryNameLabel => 'Nom de la catégorie';

  @override
  String get favoritesHideMutedChannels => 'Masquer les salons mis en sourdine';

  @override
  String get favoritesShowMutedChannels =>
      'Afficher les salons mis en sourdine';

  @override
  String get favoritesSetNickname => 'Définir un surnom';

  @override
  String get favoritesNicknameLabel => 'Surnom';

  @override
  String get favoritesSaveNickname => 'Enregistrer le surnom';

  @override
  String get favoritesMoveToCategory => 'Déplacer vers la catégorie';

  @override
  String get favoritesUncategorized => 'Non classé';

  @override
  String get favoritesOtherCategory => 'Autre';

  @override
  String get favoritesRemoveFromFavorites => 'Retirer des favoris';

  @override
  String get favoritesAddToFavorites => 'Ajouter aux favoris';

  @override
  String get favoritesAddToSavedMedia => 'Ajouter aux médias enregistrés';

  @override
  String get favoritesRemoveFromSavedMedia => 'Retirer des médias enregistrés';

  @override
  String get favoritesAddToUrlOnlyGifFavorites =>
      'Ajouter aux GIF favoris (URL uniquement)';

  @override
  String get favoritesRemoveFromUrlOnlyGifFavorites =>
      'Supprimer des favoris GIF enregistrés par URL';

  @override
  String get savedMediaAddTitle => 'Ajouter aux médias enregistrés';

  @override
  String get savedMediaFormNameLabel => 'Nom';

  @override
  String get savedMediaFormNameHint => 'Mon super média';

  @override
  String get savedMediaFormAltTextLabel => 'Texte alternatif';

  @override
  String get savedMediaFormAltTextHint => 'Décrire le média';

  @override
  String get savedMediaFormTagsLabel => 'Tags';

  @override
  String get savedMediaFormTagsHint => 'drôle, réaction, travail';

  @override
  String get savedMediaSaveError =>
      'Impossible de mettre à jour les médias enregistrés.';

  @override
  String get savedMediaNameRequired => 'Le nom est obligatoire.';

  @override
  String get savedMediaEdit => 'Modifier';

  @override
  String get savedMediaEditTitle => 'Modifier le média enregistré';

  @override
  String get savedMediaDeleteTitle => 'Supprimer le média enregistré';

  @override
  String savedMediaDeleteConfirm(String name) {
    return 'Retirer « $name » de vos médias enregistrés ?';
  }

  @override
  String get savedMediaDeleteFailed =>
      'Impossible de supprimer le média enregistré.';

  @override
  String get savedMediaSearchHint => 'Rechercher des médias enregistrés';

  @override
  String get savedMediaUnavailableTitle => 'Médias enregistrés indisponibles';

  @override
  String get savedMediaUnavailableBody => 'Réessayez dans un instant.';

  @override
  String get savedMediaEmptyTitle => 'Aucun média enregistré';

  @override
  String get savedMediaEmptyBody =>
      'Enregistrez des médias depuis les messages pour les retrouver ici.';

  @override
  String get savedMediaNoResultsTitle => 'Aucun résultat';

  @override
  String get savedMediaNoResultsBody =>
      'Essayez un autre terme de recherche ou un autre filtre.';

  @override
  String get savedMediaFilterAll => 'Tout';

  @override
  String get savedMediaFilterImages => 'Images';

  @override
  String get savedMediaFilterVideos => 'Vidéos';

  @override
  String get savedMediaFilterAudio => 'Audio';

  @override
  String get savedMediaFilterGifs => 'GIF';

  @override
  String get savedMediaGifBadge => 'GIF';

  @override
  String get gifFavoriteFirstTimeTitle =>
      'Comment devons-nous enregistrer vos GIFs préférés ?';

  @override
  String get gifFavoriteFirstTimeDescription =>
      'Vous pouvez enregistrer les GIFs favoris sous forme de liens uniquement ou les télécharger dans vos médias enregistrés. Choisissez l\'option qui correspond à votre utilisation. Vous pourrez la modifier à tout moment dans Paramètres > Avancé > Médias.';

  @override
  String get gifFavoriteFirstTimeUrlOnlyDetails =>
      'Favoris uniquement par URL (par défaut) : synchronisés sur tous vos appareils, sans téléchargement, ne comptent pas dans le stockage des médias. Le média d\'origine peut disparaître si son hôte le supprime.';

  @override
  String get gifFavoriteFirstTimeSavedMediaDetails =>
      'Média enregistré : téléversé, avec tags, consultable et permanent, mais décompte de votre limite de médias enregistrés.';

  @override
  String get gifFavoriteFirstTimeHint =>
      'Nous ne demanderons qu\'une seule fois.';

  @override
  String get gifFavoriteFirstTimeUseUrlOnly =>
      'Utiliser uniquement l\'URL (recommandé)';

  @override
  String get gifFavoriteFirstTimeUseSavedMedia =>
      'Utiliser les médias enregistrés';

  @override
  String get favoritesHideConfirmTitle => 'Masquer les favoris';

  @override
  String get favoritesHideConfirmDescription =>
      'Cela masquera tous les éléments de l\'interface utilisateur liés aux favoris, y compris les boutons et les éléments de menu. Vos favoris existants seront conservés et pourront être réactivés à tout moment dans Paramètres > Avancé > Apparence.';

  @override
  String get favoritesDirectMessageSubtitle => 'Message privé';

  @override
  String get messagesMediaDisplayGroupTitle => 'Affichage';

  @override
  String get messagesMediaDisplayGroupDescription =>
      'Contrôlez la façon dont les messages, les médias et le contenu sont affichés.';

  @override
  String get messagesMediaMediaGroupTitle => 'Médias';

  @override
  String get messagesMediaMediaGroupDescription =>
      'Personnalisez les préférences de taille des médias et les boutons.';

  @override
  String get messagesMediaInputGroupTitle => 'Saisie';

  @override
  String get messagesMediaInputGroupDescription =>
      'Personnalisez les paramètres de saisie des messages.';

  @override
  String get messagesMediaSidebarGroupTitle => 'Barre latérale';

  @override
  String get messagesMediaSidebarGroupDescription =>
      'Configurez l\'affichage de la barre latérale de la communauté.';

  @override
  String get messagesMediaDefaultHideMutedChannelsLabel =>
      'Masquer les salons mis en sourdine par défaut';

  @override
  String get messagesMediaDefaultHideMutedChannelsDescription =>
      'Masquez automatiquement les chaînes masquées dans la barre latérale lorsque vous rejoignez de nouvelles communautés';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableTitle =>
      'Masquer les salons mis en sourdine par défaut ?';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableDescription =>
      'Les salons mis en sourdine seront automatiquement masqués dans les nouvelles communautés que vous rejoindrez. Voulez-vous aussi appliquer ce réglage à toutes vos communautés actuelles ?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableTitle =>
      'Arrêter de masquer les salons mis en sourdine par défaut ?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableDescription =>
      'Les salons mis en sourdine des nouvelles communautés que vous rejoindrez ne seront plus masqués automatiquement. Souhaitez-vous également afficher les salons mis en sourdine dans toutes vos communautés existantes ?';

  @override
  String get messagesMediaDefaultHideMutedChannelsApplyAllAction =>
      'Appliquer à toutes les communautés';

  @override
  String get messagesMediaDefaultHideMutedChannelsShowAllAction =>
      'Afficher dans toutes les communautés';

  @override
  String get messagesMediaDefaultHideMutedChannelsNewOnlyAction =>
      'Nouvelles communautés uniquement';

  @override
  String get messagesMediaDisplaySectionTitle => 'Affichage des médias';

  @override
  String get messagesMediaDisplaySectionDescription =>
      'Contrôlez la façon dont les images, vidéos et autres médias sont affichés. Tous les médias sont redimensionnés et convertis. Les fichiers extrêmement volumineux qui ne peuvent pas être compressés en aperçu ne seront pas intégrés, quelles que soient ces paramètres.';

  @override
  String get messagesMediaDisplayInlineEmbedLabel =>
      'Lorsqu\'ils sont publiés sous forme de liens vers le chat';

  @override
  String messagesMediaDisplayInlineAttachmentLabel(String productName) {
    return 'Lorsqu\'il est importé directement dans $productName';
  }

  @override
  String get messagesMediaLinkPreviewsSectionTitle => 'Aperçus des liens';

  @override
  String get messagesMediaLinkPreviewsSectionDescription =>
      'Contrôlez la façon dont les liens de sites Web sont prévisualisés dans le chat';

  @override
  String get messagesMediaLinkPreviewsToggleLabel =>
      'Afficher les aperçus des liens et les contenus intégrés';

  @override
  String get messagesMediaReactionsSectionTitle => 'Réactions';

  @override
  String get messagesMediaReactionsSectionDescription =>
      'Configurer les réactions emoji aux messages';

  @override
  String get messagesMediaReactionsToggleLabel =>
      'Afficher les réactions emoji sur les messages';

  @override
  String get messagesMediaSpoilersSectionTitle => 'Contenu masqué';

  @override
  String get messagesMediaSpoilersSectionDescription =>
      'Contrôler l\'affichage du contenu masqué';

  @override
  String get messagesMediaSpoilersRadioLabel => 'Afficher le contenu masqué';

  @override
  String get messagesMediaSpoilersOnClickName => 'Au clic';

  @override
  String get messagesMediaSpoilersOnClickDescription =>
      'Afficher le contenu masqué au clic';

  @override
  String get messagesMediaSpoilersIfModeratorName =>
      'Dans les salons que je modère';

  @override
  String get messagesMediaSpoilersIfModeratorDescription =>
      'Toujours afficher le contenu masqué dans les salons où vous avez la permission « Gérer les messages »';

  @override
  String get messagesMediaSpoilersAlwaysName => 'Toujours';

  @override
  String get messagesMediaSpoilersAlwaysDescription =>
      'Toujours afficher les spoilers';

  @override
  String get messagesMediaSizeSectionTitle =>
      'Préférences de taille des médias';

  @override
  String get messagesMediaSizeSectionDescription =>
      'Personnalisez la taille d\'affichage maximale des médias intégrés et joints. Des tailles plus petites utilisent moins d\'espace d\'écran, tandis que des tailles plus grandes montrent plus de détails.';

  @override
  String get messagesMediaSizeEmbedLabel =>
      'Médias à partir de liens (intégrations)';

  @override
  String get messagesMediaSizeAttachmentLabel => 'Pièces jointes téléchargées';

  @override
  String get messagesMediaSizeCompactName => 'Compact (400x300)';

  @override
  String get messagesMediaSizeCompactDescription =>
      'Taille de média plus petite';

  @override
  String get messagesMediaSizeComfortableName => 'Confortable (550x400)';

  @override
  String get messagesMediaSizeComfortableDescription =>
      'Taille de média plus grande avec plus de détails';

  @override
  String get messagesMediaGifsSectionTitle => 'Comportement des GIF';

  @override
  String get messagesMediaGifsSectionDescription =>
      'Contrôler la façon dont les GIF sont insérés dans le chat';

  @override
  String get messagesMediaGifsAutoSendLabel =>
      'Envoyer automatiquement les GIF sélectionnés';

  @override
  String get messagesMediaCameraUploadsSectionTitle =>
      'Téléchargements de la caméra';

  @override
  String get messagesMediaCameraUploadsSectionDescription =>
      'Choisissez si les photos et vidéos prises avec l\'appareil photo intégré sont conservées sur votre appareil';

  @override
  String get messagesMediaCameraUploadsSaveToDeviceLabel =>
      'Enregistrer sur l’appareil';

  @override
  String get messagesMediaAutocompleteSectionTitle =>
      'Complétion automatique d\'expressions (complétion par deux-points)';

  @override
  String get messagesMediaAutocompleteSectionDescription =>
      'Contrôler ce qui apparaît dans la complétion automatique d\'expressions lorsque vous tapez deux-points. Personnalisez les suggestions qui s\'affichent pour correspondre à vos préférences.';

  @override
  String get messagesMediaAutocompleteDefaultEmojisLabel =>
      'Afficher les emojis par défaut dans la saisie semi-automatique des expressions';

  @override
  String get messagesMediaAutocompleteCustomEmojisLabel =>
      'Afficher les emojis personnalisés dans la saisie semi-automatique des expressions';

  @override
  String get messagesMediaAutocompleteStickersLabel =>
      'Afficher les stickers dans la saisie semi-automatique des expressions';

  @override
  String get messagesMediaAutocompleteSavedMediaLabel =>
      'Afficher les médias enregistrés dans la saisie semi-automatique des expressions';

  @override
  String get accessibilitySaturationTitle => 'Saturation';

  @override
  String get accessibilityVisualGroupTitle => 'Affichage';

  @override
  String get accessibilityAlwaysUnderlineLinksLabel =>
      'Toujours souligner les liens';

  @override
  String get accessibilityShowAltTextOnImagesLabel =>
      'Afficher le texte alternatif des images';

  @override
  String get accessibilityShowAltTextOnImagesDescription =>
      'Afficher le texte alternatif sous les images lorsqu\'il est disponible.';

  @override
  String get accessibilityDimStrikethroughTextLabel =>
      'Atténuer le texte barré';

  @override
  String get accessibilityDmMessagePreviewGroupTitle =>
      'Aperçus des messages privés';

  @override
  String get accessibilityDmMessagePreviewModeLabel =>
      'Mode d\'aperçu des messages privés';

  @override
  String get accessibilityDmMessagePreviewAllName => 'Tous les messages';

  @override
  String get accessibilityDmMessagePreviewAllDescription =>
      'Afficher les aperçus des messages pour toutes les conversations privées';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyName =>
      'MP non lus uniquement';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyDescription =>
      'Afficher les aperçus de message uniquement pour les MP non lus';

  @override
  String get accessibilityDmMessagePreviewNoneName => 'Aucun';

  @override
  String get accessibilityDmMessagePreviewNoneDescription =>
      'Ne pas afficher les aperçus de messages dans la liste des MP';

  @override
  String get accessibilityScreenReaderGroupTitle => 'Lecteur d\'écran';

  @override
  String accessibilityScreenReaderGroupDescription(String productName) {
    return 'Contrôlez le fonctionnement de $productName avec les lecteurs d\'écran.';
  }

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesLabel =>
      'Annoncer les nouveaux messages';

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesDescription =>
      'Les lecteurs d\'écran annoncent les nouveaux messages dès leur arrivée dans le salon ouvert. Les sons de notification ne sont pas affectés.';

  @override
  String get accessibilityTtsGroupTitle => 'Synthèse vocale';

  @override
  String get accessibilityTtsGroupDescription =>
      'Choisissez la vitesse de lecture à voix haute.';

  @override
  String get accessibilityTtsSpeechPlaybackSpeedLabel =>
      'Vitesse de lecture vocale';

  @override
  String get accessibilityTtsPlaySampleLabel => 'Écouter l\'exemple';

  @override
  String get accessibilityTtsSilenceSampleLabel => 'Échantillon de silence';

  @override
  String get accessibilityPreviewButtonLabel => 'Bouton d\'aperçu';

  @override
  String accessibilityPreviewLinksMessage(String linkPreviewExampleUrl) {
    return 'Voici comment les liens s\'affichent : $linkPreviewExampleUrl';
  }

  @override
  String get accessibilityPreviewUserName => 'Aperçu de l\'utilisateur';

  @override
  String get accessibilityKeyboardGroupTitle => 'Clavier';

  @override
  String get accessibilityShowTextareaFocusRingLabel =>
      'Afficher l\'anneau de focus sur la zone de texte du chat';

  @override
  String get accessibilityEscapeExitsKeyboardModeLabel =>
      'La touche Échap quitte le mode clavier';

  @override
  String get accessibilityShowContextMenuShortcutsLabel =>
      'Afficher les raccourcis du menu contextuel';

  @override
  String get accessibilityConfirmBeforeStartingCallsLabel =>
      'Confirmer avant de lancer des appels';

  @override
  String get accessibilityAnimationGroupTitle => 'Animation';

  @override
  String get accessibilityReducedMotionActiveNote =>
      'La réduction des animations est activée, les animations de contenu sont donc mises en pause par défaut. Vous pouvez toujours les réactiver pour les relancer.';

  @override
  String get accessibilityPlayAnimatedEmojisLabel => 'Lire les emojis animés';

  @override
  String get accessibilityAutoPlayGifsMobileLabel =>
      'Lire les GIF automatiquement';

  @override
  String accessibilityAutoPlayGifsDesktopLabel(String productName) {
    return 'Lire automatiquement les GIF quand $productName est au premier plan';
  }

  @override
  String get accessibilityPlayingDespiteReducedMotion =>
      'Lecture malgré la réduction des animations.';

  @override
  String get accessibilityPausedEmojiByReducedMotion =>
      'Lecture mise en pause par la réduction des animations. Activez cette option pour continuer à lire les emojis animés.';

  @override
  String get accessibilityPausedGifByReducedMotion =>
      'Lecture mise en pause par la réduction des animations. Activez cette option pour continuer à lire les GIF.';

  @override
  String get accessibilityStickerAnimationsTitle => 'Animations des stickers';

  @override
  String get accessibilityStickerAnimationPreferenceLabel =>
      'Préférence d\'animation des stickers';

  @override
  String get accessibilityStickerAlwaysAnimateName => 'Toujours animer';

  @override
  String get accessibilityStickerAlwaysAnimateDescription =>
      'Les stickers seront toujours animés';

  @override
  String get accessibilityStickerAnimateOnInteractionName =>
      'Animer lors de l\'interaction';

  @override
  String get accessibilityStickerAnimateOnPressDescription =>
      'Les stickers s\'animeront quand vous appuierez dessus';

  @override
  String get accessibilityStickerAnimateOnHoverDescription =>
      'Les stickers s\'animeront lorsque vous les survolerez ou interagirez avec eux';

  @override
  String get accessibilityStickerNeverAnimateName => 'Ne jamais animer';

  @override
  String get accessibilityStickerNeverAnimateDescription =>
      'Les stickers ne seront jamais animés';

  @override
  String get accessibilityStickersAlwaysDespiteReducedMotion =>
      'Toujours animé malgré la réduction des animations.';

  @override
  String get accessibilityStickersReducedMotionHint =>
      'Le mouvement réduit limite l\'animation des autocollants à l\'interaction. Choisissez « Toujours animer » pour annuler cette option.';

  @override
  String get accessibilityStickersDefaultsOnMobile =>
      'Par défaut, les animations se déclenchent lors d\'une interaction sur mobile afin de préserver la batterie.';

  @override
  String get accessibilityMotionGroupTitle => 'Mouvement';

  @override
  String get accessibilitySyncReducedMotionWithSystemLabel =>
      'Synchroniser la réduction des animations avec le système';

  @override
  String get accessibilitySyncReducedMotionWithSystemDescription =>
      'Utilisez la préférence de réduction des animations du système de cet appareil ou personnalisez-la ci-dessous.';

  @override
  String get accessibilityReducedMotionOverrideLabel =>
      'Réduire les animations';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedLabel =>
      'Rester pleinement interactif sans focus';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedDescription =>
      'Maintenir les effets de survol et les boutons d\'action des messages actifs lorsque la fenêtre n\'est pas au premier plan.';

  @override
  String get accessibilityReducedMotionOverrideSyncedDescription =>
      'Désactiver les animations et les transitions. Actuellement contrôlé par les réglages de votre système.';

  @override
  String get accessibilityReducedMotionOverrideManualDescription =>
      'Désactiver les animations et les transitions dans toute l\'application.';

  @override
  String get accessibilityReducedMotionAnimationTabHint =>
      'Vous pouvez contrôler les emojis, GIF et stickers animés dans l’onglet Animation.';

  @override
  String get accessibilityConfirmStartCallTitle => 'Démarrer l\'appel ?';

  @override
  String get accessibilityConfirmStartCallDescription =>
      'Voulez-vous vraiment démarrer cet appel ?';

  @override
  String get accessibilityConfirmStartCallConfirmLabel => 'Démarrer l\'appel';

  @override
  String get accessibilityTtsSampleDescription =>
      'Écoutez l\'exemple de phrase prononcé à la vitesse choisie.';

  @override
  String get accessibilityTtsSampleText =>
      'Doc, je viens du futur. Je suis venu ici dans une machine à voyager dans le temps que vous avez inventée. Maintenant, j\'ai besoin de votre aide pour retourner en 1985.';

  @override
  String get accessibilityTtsUnsupportedDescription =>
      'La synthèse vocale n’est pas disponible sur cet appareil.';

  @override
  String get accessibilityTtsPlaybackFailedDescription =>
      'Échec de la lecture vocale. Réessayez ou vérifiez que la sortie audio fonctionne.';

  @override
  String get ttsSubstitutionUnknownUser => 'utilisateur inconnu';

  @override
  String get ttsSubstitutionUnknownRole => 'rôle inconnu';

  @override
  String get ttsSubstitutionUnknownChannel => 'salon inconnu';

  @override
  String get ttsSubstitutionCodeBlock => 'bloc de code';

  @override
  String get ttsSubstitutionSpoiler => 'contenu masqué';

  @override
  String ttsSubstitutionEmoji(String emojiName) {
    return 'emoji $emojiName';
  }

  @override
  String ttsSubstitutionSlashCommand(String commandName) {
    return '/ $commandName';
  }

  @override
  String ttsAuthorSaid(String authorName, String formatted) {
    return '$authorName a dit : $formatted';
  }

  @override
  String ttsReplyingToSaid(
    String replyAuthorName,
    String authorName,
    String formatted,
  ) {
    return 'En réponse à $replyAuthorName, $authorName a dit : $formatted';
  }

  @override
  String ttsAuthorDescription(String authorName, String description) {
    return '$authorName $description';
  }

  @override
  String get ttsSentSticker => 'a envoyé un sticker';

  @override
  String get ttsSentAttachment => 'a envoyé une pièce jointe';

  @override
  String ttsSentAttachments(int count) {
    return 'envoyé $count pièces jointes';
  }

  @override
  String get ttsSentEmbed => 'a envoyé un aperçu';

  @override
  String messageScreenReaderAnnouncement(String author, String summary) {
    return '$author a envoyé $summary';
  }

  @override
  String get dmListSentAnAttachment => 'A envoyé une pièce jointe';

  @override
  String systemPreviewPinnedMessage(String username) {
    return '$username a épinglé un message dans ce salon.';
  }

  @override
  String systemPreviewAddedToGroup(String username, String userName) {
    return '$username a ajouté $userName au groupe.';
  }

  @override
  String systemPreviewAddedSomeoneToGroup(String username) {
    return '$username a ajouté quelqu\'un au groupe.';
  }

  @override
  String systemPreviewHasLeftGroup(String username) {
    return '$username a quitté le groupe.';
  }

  @override
  String systemPreviewRemovedFromGroup(String username, String userName) {
    return '$username a retiré $userName du groupe.';
  }

  @override
  String systemPreviewRemovedSomeoneFromGroup(String username) {
    return '$username a retiré quelqu\'un du groupe.';
  }

  @override
  String systemPreviewChangedChannelNameTo(String username, String newName) {
    return '$username a changé le nom du salon en $newName.';
  }

  @override
  String systemPreviewChangedChannelName(String username) {
    return '$username a modifié le nom du salon.';
  }

  @override
  String systemPreviewChangedChannelIcon(String username) {
    return '$username a changé l\'icône du salon.';
  }

  @override
  String systemPreviewStartedCall(String username) {
    return '$username a démarré un appel.';
  }

  @override
  String get systemCallJoinTheCall => 'Rejoindre l\'appel';

  @override
  String systemCallStartedThatLasted(String username, String duration) {
    return '$username a lancé un appel qui a duré $duration.';
  }

  @override
  String systemCallMissedWithDuration(String username, String duration) {
    return 'Vous avez manqué un appel de $username qui a duré $duration.';
  }

  @override
  String systemCallMissed(String username) {
    return 'Vous avez manqué un appel de $username.';
  }

  @override
  String get systemCallDurationFewSeconds => 'quelques secondes';

  @override
  String get systemCallDurationMinute => 'une minute';

  @override
  String get systemCallDurationOneYear => '1 an';

  @override
  String get systemCallDurationOneMonth => '1 mois';

  @override
  String get systemCallDurationOneWeek => '1 semaine';

  @override
  String get systemCallDurationOneDay => '1 jour';

  @override
  String get systemCallDurationOneHour => '1 heure';

  @override
  String systemCallDurationYears(int count) {
    return '$count ans';
  }

  @override
  String systemCallDurationMonths(int count) {
    return '$count mois';
  }

  @override
  String systemCallDurationWeeks(int count) {
    return '$count semaines';
  }

  @override
  String systemCallDurationDays(int count) {
    return '$count jours';
  }

  @override
  String systemCallDurationHours(int count) {
    return '$count heures';
  }

  @override
  String systemCallDurationMinutes(int count) {
    return '$count minutes';
  }

  @override
  String systemUnknownMessage(String productName) {
    return 'Mettez à jour $productName pour afficher ce message.';
  }

  @override
  String get voiceConnectionConfirmTitle =>
      'Confirmation de la connexion vocale';

  @override
  String voiceConnectionConfirmDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Vous êtes déjà connecté à ce salon vocal depuis $count autres appareils. Que souhaitez-vous faire ?',
      one:
          'Vous êtes déjà connecté à ce salon vocal depuis 1 autre appareil. Que souhaitez-vous faire ?',
    );
    return '$_temp0';
  }

  @override
  String voiceConnectionConfirmLimitDescription(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other:
          'Vous utilisez déjà les $limit connexions autorisées pour ce salon vocal. Basculez vers cet appareil ou annulez.',
      one:
          'Vous utilisez déjà l\'unique connexion autorisée pour ce salon vocal. Basculez vers cet appareil ou annulez.',
    );
    return '$_temp0';
  }

  @override
  String get voiceConnectionConfirmSwitch => 'Passer à cet appareil';

  @override
  String get voiceConnectionConfirmJustJoin =>
      'Rejoindre (garder les autres connexions)';

  @override
  String get voiceConnectionConfirmDoNothing =>
      'Ne rien faire, je ne veux pas rejoindre';

  @override
  String get voiceJoinFailedTitle => 'Impossible de rejoindre la voix';

  @override
  String get voiceMultiDeviceDisconnectFailed =>
      'Impossible de déconnecter vos autres appareils. Réessayez dans un instant.';

  @override
  String get voiceChannelJoin => 'Rejoindre le salon vocal';

  @override
  String get voiceCallJoin => 'Rejoindre l\'appel';

  @override
  String get voiceChannelJoinConnect => 'Se connecter à un salon vocal';

  @override
  String get voiceChannelNoConnectPermission =>
      'Vous n\'avez pas l\'autorisation de rejoindre ce salon vocal';

  @override
  String get voiceChannelE2eeEncrypted =>
      'Le son du microphone, la vidéo de la caméra et le contenu du partage d’écran sont chiffrés de bout en bout.';

  @override
  String get voiceCallE2eeEncrypted =>
      'Le son du microphone, la vidéo de la caméra et le contenu du partage d’écran sont chiffrés de bout en bout.';

  @override
  String get voiceChannelE2eeBroken =>
      'Le chiffrement de bout en bout n’est pas disponible, car un participant utilise un client incompatible dans ce salon vocal.';

  @override
  String get voiceCallE2eeBroken =>
      'Le chiffrement de bout en bout n’est pas disponible, car un participant utilise un client incompatible dans cet appel.';

  @override
  String get voiceE2eeUpdateRequired =>
      'Ce client doit être mis à jour avant de rejoindre cet appel chiffré.';

  @override
  String get voiceMicPublishFailedStayConnected =>
      'Impossible de démarrer votre microphone. Vous êtes toujours dans l\'appel.';

  @override
  String get voiceChannelStatusConnecting => 'Connexion…';

  @override
  String get voiceParticipantTooltipMobileDevice => 'Appareil mobile';

  @override
  String get voiceParticipantTooltipDesktopDevice => 'Appareil de bureau';

  @override
  String get voiceParticipantTooltipCommunityMuted => 'Muted par la communauté';

  @override
  String get voiceParticipantTooltipMuted => 'Coupé';

  @override
  String get voiceParticipantTooltipCommunityDeafened =>
      'Assourdi par la communauté';

  @override
  String get voiceParticipantTooltipDeafened => 'Son désactivé';

  @override
  String voiceParticipantTooltipConnection(String connectionId) {
    return 'Connexion : $connectionId';
  }

  @override
  String voiceChannelParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count participants',
      one: '$count participant',
    );
    return '$_temp0';
  }

  @override
  String get voiceChannelLeave => 'Quitter';

  @override
  String get voiceControlMute => 'Couper le son';

  @override
  String get voiceControlUnmute => 'Rétablir le son';

  @override
  String get voiceControlDeafen => 'Désactiver le son';

  @override
  String get voiceControlUndeafen => 'Réactiver le son';

  @override
  String get voiceControlVideo => 'Vidéo';

  @override
  String get voiceControlMoreOptions => 'Plus d\'options';

  @override
  String get voiceControlInputSettings => 'Paramètres d\'entrée';

  @override
  String get voiceControlOutputSettings => 'Paramètres de sortie';

  @override
  String get voiceControlCameraSettings => 'Paramètres de la caméra';

  @override
  String get voiceControlScreenShareSettings =>
      'Paramètres du partage d\'écran';

  @override
  String get voiceControlStartScreenShare => 'Partager votre écran';

  @override
  String get voiceControlStopScreenShare => 'Arrêter le partage';

  @override
  String get voiceControlFlipCamera => 'Retourner la caméra';

  @override
  String get voiceControlScreenShare => 'Partage d\'écran';

  @override
  String get voiceScreenShareNotificationText => 'Partage de votre écran.';

  @override
  String get voiceControlDisconnect => 'Déconnecter';

  @override
  String get voiceInChat => 'En chat vocal';

  @override
  String get voiceConnectionFailed => 'Échec de la connexion';

  @override
  String get voiceConnectionRetry => 'Réessayer';

  @override
  String get voiceConnectionDismiss => 'Ignorer';

  @override
  String get voiceCallControlsSheetLabel => 'Commandes de l\'appel vocal';

  @override
  String get voiceCallBarOpenCallHint => 'Ouvre l\'appel';

  @override
  String get voiceParticipantSpeaking => 'Parle';

  @override
  String get voiceParticipantOptionsAction => 'Options du participant';

  @override
  String voiceParticipantOtherDevicesLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Afficher $count autres appareils',
      one: 'Afficher 1 autre appareil',
    );
    return '$_temp0';
  }

  @override
  String voiceParticipantOptionsFor(String name) {
    return 'Options du participant pour $name';
  }

  @override
  String get voiceParticipantCollapseDevices => 'Réduire les appareils';

  @override
  String get voiceFocusShowMembers => 'Afficher les membres';

  @override
  String get voiceFocusHideMembers => 'Masquer les membres';

  @override
  String get voiceFocusResizeMembersRow =>
      'Redimensionner la rangée des membres';

  @override
  String get voicePipReturnToCallLabel => 'Revenir à l\'appel';

  @override
  String voiceAnnounceUserJoined(String name) {
    return '$name a rejoint l\'appel';
  }

  @override
  String voiceAnnounceUserLeft(String name) {
    return '$name a quitté l\'appel';
  }

  @override
  String voiceAnnounceUsersJoined(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personnes ont rejoint l\'appel',
      one: '1 personne a rejoint l\'appel',
    );
    return '$_temp0';
  }

  @override
  String voiceAnnounceUsersLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personnes ont quitté l\'appel',
      one: '1 personne a quitté l\'appel',
    );
    return '$_temp0';
  }

  @override
  String get voiceAnnounceSomeone => 'Quelqu\'un';

  @override
  String get voiceAnnounceConnected => 'Connecté à l\'appel vocal';

  @override
  String get voiceAnnounceReconnecting => 'Reconnexion à l\'appel vocal';

  @override
  String get voiceAnnounceReconnected => 'Reconnecté à l\'appel vocal';

  @override
  String get voiceAnnounceDisconnected => 'Déconnecté de l\'appel vocal';

  @override
  String get voiceAnnounceMoved => 'Déplacé vers un autre salon vocal';

  @override
  String get voiceAnnounceServerMuted => 'Un modérateur a coupé votre micro';

  @override
  String get voiceAnnounceServerUnmuted =>
      'Un modérateur a réactivé votre micro';

  @override
  String get voiceAnnounceServerDeafened =>
      'Un modérateur a mis votre son en sourdine';

  @override
  String get voiceAnnounceServerUndeafened =>
      'Un modérateur a réactivé votre son';

  @override
  String get voiceAnnounceMicMuted => 'Micro coupé';

  @override
  String get voiceAnnounceMicUnmuted => 'Micro activé';

  @override
  String get accessibilityAnnounceCallJoinsAndLeavesLabel =>
      'Annoncer les arrivées et départs en appel';

  @override
  String get accessibilityAnnounceCallJoinsAndLeavesDescription =>
      'Permettre aux lecteurs d\'écran d\'annoncer qui rejoint ou quitte l\'appel vocal en cours. Les changements de connexion et les actions de modération sont toujours annoncés.';

  @override
  String get voiceConnectionDisconnected => 'Déconnecté';

  @override
  String voicePingMs(int currentLatency) {
    return 'Ping : $currentLatency ms';
  }

  @override
  String get voiceMeasuringLatency => 'Mesure de la latence...';

  @override
  String voiceJumpToChannel(String channelSourceLabel) {
    return 'Aller à $channelSourceLabel';
  }

  @override
  String get shellResizeSidebar => 'Redimensionner la barre latérale';

  @override
  String get voiceConnectionTitle => 'Connexion vocale';

  @override
  String get voiceConnectionAdvancedStats => 'Avancé';

  @override
  String get voiceShowCallAvatars => 'Afficher les avatars d\'appel';

  @override
  String get voiceShowConnectionId => 'Afficher l\'ID de connexion';

  @override
  String get voiceAudioProcessing => 'Traitement audio';

  @override
  String get voiceConnectionSessionSection => 'Session';

  @override
  String get voiceConnectionDurationLabel => 'Durée';

  @override
  String get voiceConnectionParticipantsLabel => 'Participants';

  @override
  String get voiceConnectionNetworkSection => 'Réseau';

  @override
  String get voiceConnectionPingLabel => 'Ping';

  @override
  String get voiceConnectionJitterLabel => 'Gigue';

  @override
  String get voiceConnectionSendLabel => 'Envoyer';

  @override
  String get voiceConnectionReceiveLabel => 'Recevoir';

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
    return '$bandwidth kbit/s';
  }

  @override
  String get userAreaMuteMicrophone => 'Couper le micro';

  @override
  String get userAreaUnmuteMicrophone => 'Réactiver le micro';

  @override
  String get userAreaUserSettings => 'Paramètres utilisateur';

  @override
  String get voiceParticipantMenuViewProfile => 'Voir le profil';

  @override
  String get voiceParticipantMenuReport => 'Signaler';

  @override
  String get voiceParticipantMenuFocus => 'Mettre en avant cette personne';

  @override
  String get voiceParticipantMenuUnfocus => 'Désélectionner';

  @override
  String get voiceParticipantMenuCommunityMute => 'Couper le micro du membre';

  @override
  String get voiceParticipantMenuCommunityDeafen =>
      'Désactiver le son du membre';

  @override
  String get voiceParticipantMenuUserVolume => 'Volume de l\'utilisateur';

  @override
  String get voiceParticipantMenuStreamVolume => 'Volume de la diffusion';

  @override
  String get voiceParticipantMenuStopStreaming => 'Arrêter le partage';

  @override
  String get voiceControlChat => 'Discussion';

  @override
  String get voiceCallViewModeLabel => 'Afficher';

  @override
  String get voiceCallViewModeGrid => 'Grille';

  @override
  String get voiceCallViewModeFocus => 'Mise en avant';

  @override
  String get voicePanelSettingsSectionTitle => 'Paramètres vocaux';

  @override
  String get voicePanelUseEarpieceLabel => 'Utiliser le récepteur';

  @override
  String get voiceOutputRouteSpeaker => 'Haut-parleur';

  @override
  String get voiceOutputRouteEarpiece => 'Récepteur';

  @override
  String get voiceOutputRouteHeadset => 'Écouteurs';

  @override
  String get voiceOutputRouteBluetooth => 'Bluetooth';

  @override
  String get voiceOutputRouteBluetoothLe => 'Bluetooth LE';

  @override
  String get voiceOutputRouteHearingAid => 'Prothèse auditive';

  @override
  String get voiceOutputRouteUsb => 'Casque USB';

  @override
  String get voiceChangeAudioOutputLabel => 'Changer la sortie audio';

  @override
  String get voicePanelOnlyShowVideosLabel => 'Afficher uniquement les vidéos';

  @override
  String get voicePanelOnlyShowVideosDescription =>
      'Afficher uniquement les participants qui ont leur caméra activée.';

  @override
  String get voicePanelShowOwnCameraLabel => 'Afficher ma propre caméra';

  @override
  String get voicePrioritizeSpeakersLabel => 'Prioriser les intervenants';

  @override
  String get voiceTextChatShow => 'Afficher le chat';

  @override
  String voiceTextChatShowUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messages non lus',
      one: '$count message non lu',
    );
    return 'Afficher le chat avec $_temp0';
  }

  @override
  String get voiceCameraPermissionRequired =>
      'La permission de la caméra est requise pour la vidéo.';

  @override
  String get voiceMicPermissionRequired =>
      'Autorisez l\'accès au micro pour réactiver votre micro dans cet appel.';

  @override
  String get voiceErrorScreenShareToggle =>
      'Impossible de démarrer le partage d\'écran. Veuillez réessayer.';

  @override
  String get voiceErrorScreenSharePermissionDenied =>
      'La permission de partage d\'écran a été refusée.';

  @override
  String get voiceErrorScreenShareUnsupported =>
      'Le partage d\'écran n\'est pas disponible sur cet appareil.';

  @override
  String get voiceWatchStream => 'Regarder la diffusion';

  @override
  String get voiceStopWatching => 'Arrêter de regarder';

  @override
  String get voiceStopWatchingCurrentStreamTooltip =>
      'Arrêter de regarder le flux actuel';

  @override
  String get voiceScreenShareEnterFullscreenTooltip => 'Plein écran';

  @override
  String get voiceScreenShareExitFullscreenTooltip => 'Quitter le plein écran';

  @override
  String get voiceScreenSharePickerTitle => 'Choisir quoi partager';

  @override
  String get voiceScreenSharePickerChangeTitle =>
      'Changer la source du partage';

  @override
  String get voiceScreenSharePickerApplicationsTab => 'Applications';

  @override
  String get voiceScreenSharePickerEntireScreenTab => 'Écran entier';

  @override
  String get voiceScreenSharePickerShareAction => 'Partager l\'écran';

  @override
  String get voiceScreenSharePickerWindowFallback => 'Fenêtre d\'application';

  @override
  String get voiceScreenSharePickerDisplayFallback => 'Écran';

  @override
  String get voiceScreenSharePickerNoWindowsTitle =>
      'Aucune fenêtre d\'application trouvée';

  @override
  String get voiceScreenSharePickerNoWindowsBody =>
      'Ouvrez une fenêtre d\'application, puis réessayez.';

  @override
  String get voiceScreenSharePickerNoDisplaysTitle => 'Aucun écran trouvé';

  @override
  String get voiceScreenSharePickerNoDisplaysBody =>
      'Connectez un écran, puis réessayez.';

  @override
  String get voiceScreenSharePickerLoadFailed =>
      'Impossible de charger les sources partageables.';

  @override
  String get voiceScreenSharePickerStreamSettings => 'Paramètres du flux';

  @override
  String get voiceScreenSharePickerSmootherVideo => 'Vidéo plus fluide';

  @override
  String get voiceScreenSharePickerClearerText => 'Texte plus net';

  @override
  String get voiceScreenShareAudioEntireSystem => 'Tout le système';

  @override
  String get voiceScreenShareAudioNone => 'Aucun audio';

  @override
  String get voiceScreenSharePickerCheckingPermission =>
      'Vérification de l\'autorisation d\'enregistrement de l\'écran…';

  @override
  String get voiceScreenSharePickerPermissionRequired =>
      'Autorisation d\'enregistrement de l\'écran requise';

  @override
  String voiceScreenSharePickerPermissionBody(String productName) {
    return 'Ouvrez Réglages Système → Confidentialité et sécurité → Enregistrement de l\'écran, puis autorisez $productName.';
  }

  @override
  String get voiceScreenSharePickerPermissionWaiting =>
      'En attente de l\'accès à l\'enregistrement de l\'écran';

  @override
  String voiceScreenSharePickerPermissionRelaunchBody(String productName) {
    return 'Autorisez $productName dans Enregistrement de l\'écran sous Réglages Système. Si c\'est déjà fait, relancez $productName pour que macOS applique le réglage.';
  }

  @override
  String get voiceScreenShareHidePreviewThumbnail =>
      'Masquer la miniature d\'aperçu';

  @override
  String get voiceScreenShareChangeStream => 'Changer de flux';

  @override
  String get voiceScreenShareStreamQuality => 'Qualité du flux';

  @override
  String get voiceScreenShareResolution => 'Résolution';

  @override
  String get voiceScreenShareEndTooltip => 'Arrêter le partage d\'écran';

  @override
  String get voiceScreenShareConfigureTooltip =>
      'Configurer ou arrêter le partage d\'écran';

  @override
  String voiceVideoZoomLevel(String scale) {
    return 'Zoom $scale';
  }

  @override
  String get voiceOwnScreenShareTitle => 'Vous diffusez';

  @override
  String get voiceOwnScreenShareSubtitle =>
      'Votre flux est en direct pour les participants.';

  @override
  String get voiceBlockedParticipantVideoHidden =>
      'Vidéo d\'une personne que vous avez bloquée';

  @override
  String get voiceLiveBadge => 'En direct';

  @override
  String get dmVoiceViewCall => 'Voir l\'appel';

  @override
  String get dmVoiceCallFullScreen => 'Plein écran';

  @override
  String get dmVoiceCallFullScreenTooltip => 'Ouvrir l\'appel en plein écran';

  @override
  String get dmVoiceStripStatusConnecting => 'Connexion…';

  @override
  String get dmVoiceStripStatusInCall => 'En appel';

  @override
  String get dmVoiceEmbeddedFallbackTitle => 'Appel vocal';

  @override
  String get dmVoiceCallBarConnecting => 'Connexion…';

  @override
  String get dmVoiceCallBarDirectPrimary => 'Appel direct';

  @override
  String get dmVoiceCallBarGroupPrimary => 'Appel de groupe';

  @override
  String get dmVoiceCallBarIssueFallback => 'Problème vocal';

  @override
  String get dmVoiceFullscreenTitle => 'Vocal';

  @override
  String get voiceCallBarGuildConnectedFallback => 'Voix connectée';

  @override
  String get notificationsPageTitle => 'Notifications';

  @override
  String get notificationsFilterUnreads => 'Non lus';

  @override
  String get notificationsFilterMentions => 'Mentions';

  @override
  String get notificationsBookmarksTooltip => 'Messages enregistrés';

  @override
  String get notificationsMentionFilterTooltip => 'Filtrer les mentions';

  @override
  String get notificationsMentionFiltersTitle => 'Filtres de mentions';

  @override
  String get notificationsMentionIncludeEveryone =>
      'Inclure les mentions @everyone et @here';

  @override
  String get notificationsMentionIncludeRoles => 'Inclure les mentions de rôle';

  @override
  String get notificationsMentionIncludeGuilds =>
      'Inclure toutes les mentions de la communauté';

  @override
  String get notificationsNoUnreadTitle => 'Aucun message non lu';

  @override
  String get notificationsNoUnreadBody => 'Vous êtes à jour.';

  @override
  String get notificationsNoMentionsTitle => 'Aucune mention récente';

  @override
  String get notificationsNoMentionsBody =>
      'Toutes les @mentions de vous apparaîtront ici pendant 7 jours.';

  @override
  String get notificationsMentionsEndTitle => 'Vous avez atteint la fin';

  @override
  String get notificationsMentionsEndBody =>
      'Vous avez vu toutes vos mentions récentes. Ne vous inquiétez pas, d\'autres apparaîtront bientôt ici.';

  @override
  String get notificationsJump => 'Aller à';

  @override
  String get notificationsRemoveMentionTooltip => 'Supprimer la mention';

  @override
  String get notificationsViewAllUnread => 'Voir tous les non lus';

  @override
  String get notificationsMarkAsRead => 'Marquer comme lu';

  @override
  String get notificationsExpand => 'Développer';

  @override
  String get notificationsCollapse => 'Réduire';

  @override
  String get notificationsMessageUnavailable =>
      'Ce message n\'a pas pu être chargé.';

  @override
  String notificationsMentionedYouIn(String author, String place) {
    return '$author vous a mentionné dans $place :';
  }

  @override
  String notificationsRepliedToYouIn(String author, String place) {
    return '$author vous a répondu dans $place :';
  }

  @override
  String notificationsMentionedYou(String author) {
    return '$author vous a mentionné :';
  }

  @override
  String notificationsRepliedToYou(String author) {
    return '$author vous a répondu :';
  }

  @override
  String notificationsMentionPlace(String server, String channel) {
    return '$server – $channel';
  }

  @override
  String get notificationsSendReply => 'Envoyer une réponse';

  @override
  String get notificationsRecentActivity => 'Activité récente';

  @override
  String get notificationsRemoveNotification => 'Supprimer la notification';

  @override
  String characterCounterRemaining(int remaining) {
    return '$remaining caractères restants';
  }

  @override
  String get characterCounterTooLong => 'Message trop long';

  @override
  String characterCounterTooLongToast(int maxLength) {
    final intl.NumberFormat maxLengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String maxLengthString = maxLengthNumberFormat.format(maxLength);

    return 'Les messages peuvent contenir jusqu\'à $maxLengthString caractères. Raccourcissez celui-ci pour l\'envoyer.';
  }

  @override
  String characterCounterRemainingPlutoniumUpsell(
    int remaining,
    String productName,
    int premiumMaxLength,
  ) {
    return '$remaining caractères restants. Obtenez $productName pour écrire jusqu\'à $premiumMaxLength caractères.';
  }

  @override
  String get chatMessageFailedToSend => 'Échec de l\'envoi du message';

  @override
  String get chatMessageFailedToSendTapForOptions =>
      'Échec de l\'envoi du message. Appuyez pour voir les options.';

  @override
  String chatSendFailureDmRestricted(String settingsPath) {
    return 'Votre message n\'a pas pu être délivré. C\'est généralement parce que vous ne partagez pas de communauté avec le destinataire ou que le destinataire n\'accepte les messages directs que de ses amis. Vous devrez peut-être également ajuster vos propres paramètres de confidentialité des messages directs dans $settingsPath.';
  }

  @override
  String get chatSendFailureUnclaimedDm =>
      'Votre message n’a pas pu être envoyé. Vous devez finaliser votre inscription pour envoyer des messages privés.';

  @override
  String get chatSendFailureUnclaimedGeneral =>
      'Votre message n’a pas pu être envoyé. Vous devez finaliser votre inscription pour envoyer des messages.';

  @override
  String get chatSendFailureContentBlocked =>
      'Votre message n\'a pas pu être envoyé, car il a été signalé par nos systèmes de sécurité. Si vous pensez qu\'il s\'agit d\'une erreur, veuillez contacter l\'assistance.';

  @override
  String get chatSendFailureContentBlockedSelfHosted =>
      'Votre message n\'a pas pu être envoyé, car il a été signalé par nos systèmes de sécurité. Si vous pensez qu\'il s\'agit d\'une erreur, veuillez contacter les administrateurs de cette instance.';

  @override
  String get chatSendFailureNsfwEmojiSticker =>
      'Votre message n\'a pas pu être délivré car il contient des emoji ou des autocollants pour adultes qui ne sont pas autorisés dans ce contexte.';

  @override
  String get chatClientSystemOnlyYouCanSee =>
      'Seul vous pouvez voir ce message.';

  @override
  String get chatClientSystemDismiss => 'Ignorer';

  @override
  String get privacyDashboardCommunicationSection => 'Communication';

  @override
  String get privacyDashboardProfilePrivacySection =>
      'Confidentialité du profil';

  @override
  String get privacyDashboardFriendsAndDirectMessagesSection =>
      'Amis et messages privés';

  @override
  String get privacyDashboardActivitySharingSection => 'Partage d’activité';

  @override
  String get privacyDashboardSensitiveContentSection => 'Contenu sensible';

  @override
  String get privacyDashboardDataExportSection => 'Exportation des données';

  @override
  String get privacyDashboardDataDeletionSection => 'Suppression des données';

  @override
  String get privacyDashboardProfilePrivacyTitle =>
      'Qui peut voir votre profil complet';

  @override
  String get privacyDashboardProfilePrivacyAllCommunities =>
      'Amis et toutes les communautés';

  @override
  String get privacyDashboardProfilePrivacyAllCommunitiesDesc =>
      'Votre profil complet est visible par vos amis et par tous les membres de vos communautés';

  @override
  String get privacyDashboardProfilePrivacySmallCommunities =>
      'Amis et petites communautés uniquement';

  @override
  String get privacyDashboardProfilePrivacySmallCommunitiesDesc =>
      'Votre profil complet est visible par vos amis et les membres de vos communautés de 200 membres ou moins';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnly => 'Amis seulement';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnlyDesc =>
      'Votre profil complet n\'est visible que par vos amis';

  @override
  String get privacyDashboardFriendRequestsTitle => 'Demandes d\'ami';

  @override
  String get privacyDashboardFriendRequestsEveryone => 'Tout le monde';

  @override
  String get privacyDashboardFriendRequestsFriendsOfFriends => 'Amis d\'amis';

  @override
  String get privacyDashboardFriendRequestsCommunityMembers =>
      'Membres de la communauté';

  @override
  String get privacyDashboardDirectMessagesTitle => 'Messages privés';

  @override
  String get privacyDashboardDirectMessagesMembers =>
      'Autoriser les messages privés des membres de la communauté';

  @override
  String get privacyDashboardDirectMessagesBots =>
      'Autoriser les messages privés des bots de la communauté';

  @override
  String get privacyDashboardIncomingCallsTitle => 'Appels entrants';

  @override
  String get privacyDashboardAllowedCallers => 'Appelants autorisés';

  @override
  String get privacyDashboardIncomingCallNobodyDesc =>
      'Bloquer tous les appels entrants';

  @override
  String get privacyDashboardIncomingCallFriendsOnlyDesc =>
      'Autoriser uniquement les amis à vous appeler (recommandé)';

  @override
  String get privacyDashboardIncomingCallCustomDesc =>
      'Autoriser les amis plus des groupes supplémentaires que vous choisissez';

  @override
  String get privacyDashboardIncomingCallEveryoneDesc =>
      'Autoriser tout le monde à vous appeler, même des inconnus';

  @override
  String get privacyDashboardAdditionalGroups => 'Groupes supplémentaires';

  @override
  String get privacyDashboardRingBehavior => 'Comportement de la sonnerie';

  @override
  String get privacyDashboardSilentCalls =>
      'Appels silencieux de tout le monde';

  @override
  String get privacyDashboardGroupDmTitle =>
      'Qui peut vous ajouter aux conversations de groupe';

  @override
  String get privacyDashboardAllowedInvites => 'Invitations autorisées';

  @override
  String get privacyDashboardGroupDmNobodyDesc =>
      'Ne laissez personne vous ajouter à des discussions de groupe sans demander';

  @override
  String get privacyDashboardGroupDmFriendsOnlyDesc =>
      'Autoriser uniquement les amis à vous ajouter sans demande (recommandé)';

  @override
  String get privacyDashboardGroupDmCustomDesc =>
      'Autoriser les amis et d\'autres groupes à vous ajouter';

  @override
  String get privacyDashboardGroupDmEveryoneDesc =>
      'Autoriser n\'importe qui à vous ajouter à des discussions de groupe sans demander';

  @override
  String get privacyDashboardVoiceActivityTitle =>
      'Activité vocale dans « Actif en ce moment »';

  @override
  String get privacyDashboardShareVoiceActivity =>
      'Partager votre activité vocale avec vos amis';

  @override
  String get privacyDashboardVoiceActivityEnableTitle =>
      'Partager l\'activité vocale avec tous les amis ?';

  @override
  String get privacyDashboardVoiceActivityDisableTitle =>
      'Arrêter de partager l\'activité vocale avec tous les amis ?';

  @override
  String get privacyDashboardVoiceActivityEnableDesc =>
      'Vous allez partager votre activité vocale avec tous vos amis actuels et futurs. Leur affichage sera mis à jour, et vous devrez attendre 24 heures avant de modifier à nouveau ce réglage.';

  @override
  String get privacyDashboardVoiceActivityDisableDesc =>
      'Vous êtes sur le point d\'arrêter de partager votre activité vocale avec tous vos amis, y compris les futurs. Cela leur enverra une mise à jour et ne pourra être modifié à nouveau que dans 24 heures.';

  @override
  String get privacyDashboardVoiceActivityEnableConfirm =>
      'Oui, partager avec tous les amis';

  @override
  String get privacyDashboardVoiceActivityDisableConfirm =>
      'Oui, arrêter le partage';

  @override
  String privacyDashboardVoiceActivityCooldown(String time) {
    return 'De nouveau disponible dans $time';
  }

  @override
  String get privacyDashboardVoiceActivityUpdated =>
      'Partage de l\'activité vocale mis à jour';

  @override
  String get privacyDashboardVoiceActivityUpdateFailed =>
      'Impossible de mettre à jour le partage d\'activité vocale pour le moment';

  @override
  String get privacyDashboardDataExportDesc =>
      'Créez une archive téléchargeable de vos données de compte, y compris les messages et les URL de pièces jointes. La plupart des gens veulent tout, mais vous pouvez affiner la portée ci-dessous.';

  @override
  String get privacyDashboardExportMyData => 'Exporter mes données';

  @override
  String get privacyDashboardDataDeletionDesc =>
      'Supprimez définitivement vos messages dans les conversations privées, les conversations de groupe et les communautés. L’opération s’exécute en arrière-plan. Vous recevrez un message privé une fois qu’elle sera terminée.';

  @override
  String get privacyDashboardDeleteMyMessages => 'Supprimer mes messages';

  @override
  String get privacyDashboardDmConfirmAllowMembersTitle =>
      'Autoriser les messages privés des membres de la communauté ?';

  @override
  String get privacyDashboardDmConfirmBlockMembersTitle =>
      'Bloquer les messages privés des membres de la communauté ?';

  @override
  String get privacyDashboardDmConfirmAllowBotsTitle =>
      'Autoriser les bots à vous envoyer des messages privés ?';

  @override
  String get privacyDashboardDmConfirmBlockBotsTitle =>
      'Empêcher les bots de vous envoyer des messages privés ?';

  @override
  String get privacyDashboardDmConfirmAllowMembersDesc =>
      'Voulez-vous aussi autoriser les messages privés des membres de vos communautés actuelles ?';

  @override
  String get privacyDashboardDmConfirmBlockMembersDesc =>
      'Voulez-vous aussi bloquer les messages privés des membres de vos communautés actuelles ?';

  @override
  String get privacyDashboardDmConfirmAllowBotsDesc =>
      'Voulez-vous aussi autoriser les bots de vos communautés actuelles à vous envoyer des messages privés ?';

  @override
  String get privacyDashboardDmConfirmBlockBotsDesc =>
      'Voulez-vous aussi bloquer les bots de vos communautés existantes ?';

  @override
  String get privacyDashboardDmConfirmPerCommunityHint =>
      'Vous pouvez également modifier ce réglage par communauté en appuyant longuement sur le nom de la communauté et en sélectionnant Paramètres de confidentialité.';

  @override
  String get privacyDashboardDmConfirmAllowAll =>
      'Autoriser pour toutes les communautés';

  @override
  String get privacyDashboardDmConfirmBlockAll =>
      'Bloquer pour toutes les communautés';

  @override
  String get privacyDashboardDmConfirmSkip => 'Passer cette étape';

  @override
  String get privacyDashboardDataRequestGoBack => 'Retour';

  @override
  String get privacyDashboardDataRequestExportTitle => 'Exporter mes données';

  @override
  String get privacyDashboardDataRequestDeleteTitle => 'Supprimer mes messages';

  @override
  String get privacyDashboardDataRequestExportSuccess =>
      'Nous traiterons cette demande dès que possible. Vous recevrez un e-mail lorsque votre archive sera prête.';

  @override
  String get privacyDashboardDataRequestDeleteSuccess =>
      'Nous traiterons cela dès que possible. Vous recevrez un message privé de notre part une fois l’opération terminée.';

  @override
  String get privacyDashboardDataRequestScopeTitle => 'Éléments à inclure';

  @override
  String get privacyDashboardDataRequestExportEverything => 'Tout';

  @override
  String get privacyDashboardDataRequestExportEverythingDesc =>
      'Exporte tous les messages que vous avez envoyés, ainsi que tous les paramètres de votre compte, vos adhésions et vos métadonnées.';

  @override
  String get privacyDashboardDataRequestExportCustom =>
      'Sélection personnalisée';

  @override
  String get privacyDashboardDataRequestExportCustomDesc =>
      'Choisissez les types de conversations, les communautés et la période à inclure dans l\'archive.';

  @override
  String get privacyDashboardDataRequestDeleteSelected =>
      'Choisir ce qu\'il faut inclure';

  @override
  String get privacyDashboardDataRequestDeleteSelectedDesc =>
      'Choisissez les types de conversations à nettoyer.';

  @override
  String get privacyDashboardDataRequestDeleteInaccessible =>
      'Uniquement les endroits auxquels je n\'ai plus accès';

  @override
  String get privacyDashboardDataRequestDeleteInaccessibleDesc =>
      'Supprimer uniquement les messages des communautés et des MP de groupe que vous avez quittés ou dont vous avez été retiré.';

  @override
  String get privacyDashboardDataRequestKindsTitle => 'Quelles conversations';

  @override
  String get privacyDashboardDataRequestKindsBody =>
      'Sélectionnez les types de conversations à inclure.';

  @override
  String get privacyDashboardDataRequestKindDms => 'MP ouverts';

  @override
  String get privacyDashboardDataRequestKindDmsClosed => 'MP fermés';

  @override
  String get privacyDashboardDataRequestKindGroupDms => 'MP de groupe';

  @override
  String get privacyDashboardDataRequestKindCommunities => 'Communautés';

  @override
  String get privacyDashboardDataRequestCommunitiesTitle =>
      'Quelles communautés';

  @override
  String get privacyDashboardDataRequestGuildFilterMode =>
      'Filtrer les communautés';

  @override
  String get privacyDashboardDataRequestGuildFilterExclude =>
      'Inclure tout sauf la sélection';

  @override
  String get privacyDashboardDataRequestGuildFilterInclude =>
      'Seulement ceux sélectionnés';

  @override
  String get privacyDashboardDataRequestCommunitiesEmpty =>
      'Vous ne faites partie d\'aucune communauté pour le moment.';

  @override
  String get privacyDashboardDataRequestWhenTitle => 'Période';

  @override
  String get privacyDashboardDataRequestDateMode => 'Période';

  @override
  String get privacyDashboardDataRequestAllTime => 'Toute la période';

  @override
  String get privacyDashboardDataRequestCustomRange => 'Plage personnalisée';

  @override
  String get privacyDashboardDataRequestStartDate => 'Date de début';

  @override
  String get privacyDashboardDataRequestEndDate => 'Date de fin';

  @override
  String get privacyDashboardDataRequestDateHelper =>
      'Laissez l\'un des champs vide pour laisser cette extrémité de la période illimitée.';

  @override
  String get privacyDashboardDataRequestNeedInclusion =>
      'Sélectionnez au moins un type de conversation à inclure.';

  @override
  String get privacyDashboardDataRequestDateRangeError =>
      'La date de début doit être antérieure à la date de fin.';

  @override
  String get privacyDashboardDataRequestConfirmTitle => 'Vérifier et confirmer';

  @override
  String get privacyDashboardDataRequestExportConfirmEverything =>
      'Nous allons créer une archive téléchargeable de tous les messages que vous avez envoyés et vous enverrons un e-mail lorsqu\'elle sera prête. Le lien de téléchargement dans cet e-mail expirera après 7 jours.';

  @override
  String get privacyDashboardDataRequestExportConfirmCustom =>
      'Nous allons créer une archive téléchargeable correspondant aux filtres ci-dessous et vous enverrons un e-mail lorsqu\'elle sera prête. Le lien de téléchargement dans cet e-mail expirera après 7 jours.';

  @override
  String get privacyDashboardDataRequestDeleteConfirm =>
      'Supprimer définitivement les messages qui correspondent aux filtres ci-dessous. Cette action est irréversible.';

  @override
  String get privacyDashboardDataRequestDeleteDanger =>
      'Une fois lancée, cette action est irréversible. Nous vous enverrons un message privé une fois terminée.';

  @override
  String get privacyDashboardDataRequestRequestExport =>
      'Demander l\'exportation';

  @override
  String get privacyDashboardDataRequestDeleteMessages =>
      'Supprimer les messages';

  @override
  String get privacyDashboardDataRequestSummaryScope => 'Portée';

  @override
  String get privacyDashboardDataRequestSummaryConversations => 'Conversations';

  @override
  String get privacyDashboardDataRequestSummaryCommunities => 'Communautés';

  @override
  String get privacyDashboardDataRequestSummaryTimeRange => 'Période';

  @override
  String get privacyDashboardDataRequestSummaryNone => 'Aucun';

  @override
  String privacyDashboardDataRequestSummaryFrom(String start) {
    return 'À partir du $start';
  }

  @override
  String privacyDashboardDataRequestSummaryUntil(String end) {
    return 'Jusqu\'au $end';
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
      other: '$count communautés',
      one: '$count communauté',
    );
    return 'Toutes sauf $_temp0';
  }

  @override
  String privacyDashboardDataRequestSummaryGuildInclude(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count communautés',
      one: '$count communauté',
    );
    return 'Seulement $_temp0';
  }

  @override
  String get privacyDashboardDataRequestSummaryDmsOpen =>
      'Messages privés ouverts';

  @override
  String get privacyDashboardDataRequestSummaryDmsClosed =>
      'Conversations privées fermées';

  @override
  String get privacyDashboardDataRequestSummaryDmsBoth =>
      'Messages privés (ouverts et fermés)';

  @override
  String get privacyDashboardDataRequestSummaryGroupDms => 'MP de groupe';

  @override
  String get privacyDashboardDataRequestSummaryCommunitiesIncluded =>
      'Communautés';

  @override
  String privacyDashboardDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours heures',
      one: '$hours heure',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutes',
      one: '$minutes minute',
    );
    return '$_temp0 et $_temp1';
  }

  @override
  String privacyDashboardDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours heures',
      one: '$hours heure',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutes',
      one: '$minutes minute',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds secondes',
      one: '$seconds seconde',
    );
    return '$_temp0';
  }

  @override
  String get privacyDashboardLoadFailed =>
      'Impossible de charger les paramètres de confidentialité';

  @override
  String get privacyDashboardRetry => 'Réessayer';

  @override
  String get privacyDashboardSensitiveContentSaveFailed =>
      'Impossible de sauvegarder les paramètres du contenu sensible.';

  @override
  String get privacyDashboardDataRequestFailed =>
      'La demande n\'a pas pu être complétée.';

  @override
  String get chatMessageDeleteFailed => 'Échec de la suppression du message';

  @override
  String get chatMessageAddReaction => 'Ajouter une réaction';

  @override
  String get chatMessageOtherReaction => 'Autre réaction…';

  @override
  String get doubleTapReactionHint => 'Appuyez deux fois sur un message pour';

  @override
  String get doubleTapEditHint =>
      'Touchez deux fois votre propre message pour le modifier';

  @override
  String get doubleTapReactionEdit => 'Modifier';

  @override
  String get doubleTapReactionEditTitle => 'Modifier la valeur par défaut';

  @override
  String get doubleTapReactionEditSubtitle =>
      'Choisir l\'emoji du double appui';

  @override
  String get messagesMediaGesturesSectionTitle => 'Gestes';

  @override
  String get messagesMediaGesturesSectionDescription =>
      'Configurez le double toucher et le balayage sur les messages.';

  @override
  String get messagesMediaGesturesReactionLabel => 'Emoji de réaction';

  @override
  String get messagesMediaGesturesReactionDescription =>
      'Utilisé lorsque le double toucher est réglé pour ajouter une réaction.';

  @override
  String get messagesMediaGesturesDoubleTapActionLabel =>
      'Action du double toucher';

  @override
  String get messagesMediaGesturesDoubleTapActionReactName =>
      'Ajouter une réaction';

  @override
  String get messagesMediaGesturesDoubleTapActionReactDescription =>
      'Ajoute votre emoji de double toucher par défaut en tant que réaction.';

  @override
  String get messagesMediaGesturesDoubleTapActionEditName =>
      'Modifier le message';

  @override
  String get messagesMediaGesturesDoubleTapActionEditDescription =>
      'Ouvre l\'éditeur sur les messages que vous avez envoyés. Les autres messages ne sont pas concernés.';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneName => 'Aucune';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneDescription =>
      'Le double toucher est désactivé.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftLabel =>
      'Balayer de droite à gauche';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyName =>
      'Balayer pour répondre';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyDescription =>
      'Balayez un message pour y répondre, et maintenez appuyé pour modifier vos propres messages.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsName =>
      'Afficher les détails du salon';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsDescription =>
      'Balayez un message ou touchez l\'en-tête du salon pour ouvrir les détails du salon dans un panneau latéral.';

  @override
  String get chatMessageEdit => 'Modifier le message';

  @override
  String get chatMessageReply => 'Répondre';

  @override
  String get notificationReplyPlaceholder => 'Message';

  @override
  String get notificationReplyFailed => 'Impossible d\'envoyer la réponse';

  @override
  String get notificationMarkReadFailed => 'Impossible de marquer comme lu';

  @override
  String get notificationChannelMessages => 'Messages';

  @override
  String get notificationChannelDirectMessages => 'Messages privés';

  @override
  String get notificationChannelForumPosts => 'Nouvelles publications du forum';

  @override
  String get notificationChannelMessagesSilent => 'Messages sans son';

  @override
  String get notificationChannelDirectMessagesSilent =>
      'Messages privés sans son';

  @override
  String get notificationChannelDescription => 'Messages et alertes';

  @override
  String get notificationNewMessageFallback => 'Nouveau message';

  @override
  String get notificationLocalUserName => 'Moi';

  @override
  String get notificationGroupDmTitle => 'Groupe privé';

  @override
  String get notificationUnknownSender => 'Inconnu';

  @override
  String notificationAttachmentPreview(String filename) {
    return 'Pièce jointe : $filename';
  }

  @override
  String notificationStickerPreview(String name) {
    return 'Sticker : $name';
  }

  @override
  String get notificationOpenAction => 'Ouvrir';

  @override
  String get chatMessageForward => 'Transférer';

  @override
  String get forwardMessageTitle => 'Transférer le message';

  @override
  String get forwardSearchHint => 'Rechercher des salons ou des MP';

  @override
  String get forwardDirectMessagesSection => 'Messages privés';

  @override
  String get forwardCommentHint => 'Ajouter un commentaire (facultatif)';

  @override
  String forwardSendButton(int count, int limit) {
    return 'Envoyer ($count/$limit)';
  }

  @override
  String get forwardEmptyState => 'Aucun salon trouvé';

  @override
  String get forwardSuccessToast => 'Message transféré';

  @override
  String get forwardCommentSlowmodeDisabled =>
      'Les commentaires sont indisponibles car un salon sélectionné a le mode lent activé.';

  @override
  String get forwardSendSlowmodeBlocked =>
      'En attente de l\'expiration du mode lent dans un ou plusieurs salons sélectionnés.';

  @override
  String get slowmodeRateLimitedTitle => 'Mode lent activé';

  @override
  String slowmodeRateLimitedMessage(String duration) {
    return 'Le mode lent est activé — attendez $duration avant d\'envoyer un autre message.';
  }

  @override
  String get chatAttachmentDropSlowmodeDisabled =>
      'Le téléchargement direct est désactivé pendant le mode lent.';

  @override
  String get shareMediaTitle => 'Partager sur';

  @override
  String get shareMediaMessageHint => 'Ajouter un message facultatif…';

  @override
  String get shareMediaSendButton => 'Envoyer';

  @override
  String get shareMediaSuccessToast => 'Média partagé';

  @override
  String shareMediaPartialSuccessToast(int count) {
    return 'Partagé vers $count destinations';
  }

  @override
  String get shareMediaFailedToast => 'Échec du partage des médias';

  @override
  String get forwardDestinationNoSendPermission =>
      'Vous ne pouvez pas envoyer de messages ici';

  @override
  String get forwardDestinationNoEmbedPermission =>
      'Vous ne pouvez pas intégrer de liens ici';

  @override
  String get forwardDestinationNoAttachPermission =>
      'Vous ne pouvez pas joindre de fichiers ici';

  @override
  String get forwardDestinationGuildSendDisabled =>
      'L\'envoi de messages est désactivé dans cette communauté';

  @override
  String get forwardDestinationTimedOut =>
      'Vous êtes en période d\'attente dans cette communauté';

  @override
  String forwardDestinationSlowmodeCoolingDown(String remaining) {
    return 'Mode lent - attendez $remaining';
  }

  @override
  String get chatMessageCopyText => 'Copier le message';

  @override
  String get chatMessageCopyEmbedText => 'Copier le texte intégré';

  @override
  String get chatMessageTranslate => 'Traduire';

  @override
  String chatMessageTranslatedFrom(String language) {
    return 'Traduit depuis $language';
  }

  @override
  String get chatMessageSeeOriginal => 'Voir l\'original';

  @override
  String get chatMessageSeeTranslation => 'Voir la traduction';

  @override
  String get chatMessageTranslating => 'Traduction en cours…';

  @override
  String get chatMessageTranslateFailed => 'Impossible de traduire ce message.';

  @override
  String get chatMessageTranslateUnavailable =>
      'La traduction n\'est pas disponible sur cet appareil.';

  @override
  String get chatMessageSpeak => 'Lire le message à voix haute';

  @override
  String get chatMessageStopSpeaking => 'Arrêter la lecture vocale';

  @override
  String get chatMessagePin => 'Épingler le message';

  @override
  String get chatMessageUnpin => 'Désépingler le message';

  @override
  String get chatMessageUnpinIt => 'Désépingler';

  @override
  String get chatMessageBookmark => 'Enregistrer le message';

  @override
  String get chatMessageRemoveBookmark => 'Retirer des messages enregistrés';

  @override
  String get chatMessageMarkAsUnread => 'Marquer comme non lu';

  @override
  String get chatMessageCopyMessageLink => 'Copier le lien du message';

  @override
  String get chatMessageOpenLink => 'Ouvrir le lien';

  @override
  String get chatMessageCopyLink => 'Copier le lien';

  @override
  String get chatMessageCopyMessageId => 'Copier l\'ID du message';

  @override
  String get chatMessageViewReactions => 'Voir les réactions';

  @override
  String get chatMessageRemoveAllReactions => 'Supprimer toutes les réactions';

  @override
  String get chatMessageDebug => 'Déboguer le message';

  @override
  String get messageAlertNote => 'Note';

  @override
  String get messageAlertTip => 'Astuce';

  @override
  String get messageAlertImportant => 'Important';

  @override
  String get messageAlertWarning => 'Attention';

  @override
  String get messageAlertCaution => 'Attention';

  @override
  String get chatMessageDebugSheetTitle => 'Déboguer le message';

  @override
  String get chatMessageDebugCopyJson => 'Copier le JSON';

  @override
  String get chatMessageDebugJsonCopiedToast =>
      'JSON du message copié dans le presse-papiers';

  @override
  String get chatReactionsSheetTitle => 'Réactions';

  @override
  String get chatReactionsSheetEmpty => 'Personne n\'a encore réagi avec ça.';

  @override
  String get chatReactionAddFailed => 'Impossible d\'ajouter la réaction';

  @override
  String get chatReactionRemoveFailed => 'Impossible de supprimer la réaction';

  @override
  String get chatMessageReport => 'Signaler le message';

  @override
  String get reportFlowTitleMessage => 'Signaler le message';

  @override
  String get reportFlowTitleUserProfile => 'Signaler le profil';

  @override
  String get reportFlowTitleCommunity => 'Signaler la communauté';

  @override
  String get reportFlowSummaryTitle => 'Vérifier votre signalement';

  @override
  String get reportFlowSummarySubtitle =>
      'Vérifiez que tout est correct avant d\'envoyer.';

  @override
  String reportFlowDisclaimer(String guidelines) {
    return 'Ne signalez que ce que vous pensez sincèrement contraire aux règles. L\'utilisation abusive des signalements va à l\'encontre de nos $guidelines.';
  }

  @override
  String get reportFlowCommunityGuidelinesLink => 'règles de la communauté';

  @override
  String get reportFlowDisclaimerNoLink =>
      'Ne signalez que ce que vous pensez sincèrement contraire aux règles, et veuillez ne pas envoyer deux fois le même signalement.';

  @override
  String get reportFlowReceived =>
      'OpenPak Community a bien reçu votre signalement.';

  @override
  String get reportFlowMessagePrivacy =>
      'Dans un message privé, seuls le message sélectionné et ses pièces jointes sont partagés. Dans un salon communautaire, le signalement peut également inclure les messages voisins.';

  @override
  String get reportFlowSelectedMessage => 'Message que vous signalez';

  @override
  String get reportFlowSelectedPerson => 'Personne que vous signalez';

  @override
  String get reportFlowSelectedCommunity => 'Communauté que vous signalez';

  @override
  String get reportFlowReportCategory => 'Vos réponses';

  @override
  String get reportFlowSubmit => 'Envoyer le signalement';

  @override
  String get reportFlowBack => 'Retour';

  @override
  String get reportFlowNext => 'Suivant';

  @override
  String get reportFlowDone => 'Terminé';

  @override
  String get reportFlowThankYouTitle => 'Signalement envoyé';

  @override
  String get reportFlowThankYouNoReportTitle => 'Merci d\'avoir signalé ceci';

  @override
  String reportFlowThankYouBody(String productName) {
    return 'L\'équipe de sécurité de $productName examinera votre signalement. Nous ne révélerons pas que cela vient de vous.';
  }

  @override
  String get reportFlowThankYouBodySelfHosted =>
      'Les administrateurs de cette instance examineront votre signalement. Nous ne révélerons pas que cela vient de vous.';

  @override
  String get reportFlowThankYouNoReportBody =>
      'Merci de nous en avoir informés. Cela n\'enfreint pas nos règles à lui seul, donc nous n\'avons pas envoyé de signalement. Si cela vise quelqu\'un ou contient des insultes, signalez-le à nouveau et choisissez « Contenu abusif ou nuisible ».';

  @override
  String get reportFlowThankYouNoReportBodyShort =>
      'Merci de nous en avoir informés. Cela n\'enfreint pas nos règles à lui seul, donc nous n\'avons pas envoyé de signalement.';

  @override
  String get reportFlowMoreYouCanDo => 'Vos options';

  @override
  String reportFlowBlockName(String name) {
    return 'Bloquer $name';
  }

  @override
  String get reportFlowBlockDescription =>
      'Masque ses messages et l\'empêche de vous envoyer des messages';

  @override
  String get reportFlowBlockButton => 'Bloquer';

  @override
  String get reportFlowBlockedButton => 'Bloqué';

  @override
  String get reportFlowUrgentBanner =>
      'Si quelqu\'un est en danger immédiat, contactez d\'abord les services d\'urgence locaux.';

  @override
  String get reportFlowLoadFailed =>
      'Impossible de charger le formulaire de signalement.';

  @override
  String get reportFlowTryAgain => 'Réessayer';

  @override
  String get reportFlowOutdated =>
      'Le formulaire de signalement a changé. Veuillez recommencer.';

  @override
  String get reportFlowAlreadyReported => 'Vous avez déjà signalé ce message.';

  @override
  String get reportFlowAlreadyReportedProfile =>
      'Vous avez déjà signalé ce profil aujourd\'hui.';

  @override
  String get reportFlowAlreadyReportedCommunity =>
      'Vous avez déjà signalé cette communauté.';

  @override
  String get reportFlowRateLimited =>
      'Vous envoyez des signalements trop rapidement. Réessayez plus tard.';

  @override
  String get reportFlowSubmitFailed =>
      'Votre signalement n\'a pas pu être envoyé. Réessayez.';

  @override
  String get reportFlowAccountSetupRequired =>
      'Finalisez votre inscription et vérifiez votre adresse e-mail pour envoyer des signalements.';

  @override
  String get chatMessageSuppressEmbeds => 'Masquer les contenus intégrés';

  @override
  String get chatMessageUnsuppressEmbeds => 'Réafficher les contenus intégrés';

  @override
  String get chatMessageDelete => 'Supprimer le message';

  @override
  String get chatMessageDeleteConfirmTitle => 'Supprimer le message';

  @override
  String get chatMessageDeleteConfirmDescription =>
      'Êtes-vous sûr de vouloir supprimer ce message ?';

  @override
  String get chatMessageDeleteAttachment => 'Supprimer la pièce jointe';

  @override
  String get chatMessageDeleteAttachmentConfirmDescription =>
      'Voulez-vous vraiment supprimer cette pièce jointe ?';

  @override
  String get chatMessageEditAttachmentAltText => 'Modifier le texte alternatif';

  @override
  String get chatMessageMore => 'Plus';

  @override
  String get chatEditingMessage => 'Modification du message';

  @override
  String get chatReplyOriginalDeleted => 'Le message original a été supprimé';

  @override
  String get chatReplyOriginalFailedToLoad =>
      'Échec du chargement du message d\'origine';

  @override
  String get chatReplyAttachedMedia =>
      'Le message contient des médias en pièce jointe';

  @override
  String chatBlockedMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messages bloqués',
      one: '1 message bloqué',
    );
    return '$_temp0';
  }

  @override
  String chatSpammerMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messages suspects de spam',
      one: '1 message suspect de spam',
    );
    return '$_temp0';
  }

  @override
  String get chatReplyHiddenBlockedAuthor =>
      'Réponse masquée car l\'auteur original est bloqué.';

  @override
  String get chatReplyHiddenSpammerAuthor =>
      'Réponse masquée car l\'auteur original a été signalé comme spammeur.';

  @override
  String get devMarkAsSpamLocally => 'Marquer comme spam localement';

  @override
  String get devIgnoreSpamFlag => 'Ignorer le signalement de spam';

  @override
  String get chatMessagesLoadError => 'Impossible de charger les messages.';

  @override
  String get dmEmptyStateTitle => 'Aucun message pour le moment';

  @override
  String get dmEmptyStateBody =>
      'Envoyez un message pour démarrer la conversation.';

  @override
  String get chatMessagesFailedToLoad => 'Échec du chargement des messages';

  @override
  String get chatReplyMentionOverrideTitle =>
      'Remplacer la préférence de mention ?';

  @override
  String chatReplyMentionPrefersMentionBody(String authorNickname) {
    return '$authorNickname préfère être mentionné dans les réponses. Envoyer sans la mention quand même ?';
  }

  @override
  String chatReplyMentionPrefersNoMentionBody(String authorNickname) {
    return '$authorNickname préfère les réponses sans @mention. Envoyer avec la mention quand même ?';
  }

  @override
  String get chatReplyMentionIgnorePreference => 'Ignorer la préférence';

  @override
  String get chatReplyMentionDisableTooltip =>
      'Cliquez pour désactiver la notification de l\'utilisateur à qui vous répondez.';

  @override
  String get chatReplyMentionEnableTooltip =>
      'Cliquez pour activer la notification de l\'utilisateur à qui vous répondez.';

  @override
  String chatReplyMentionWantsMentionTooltip(String authorNickname) {
    return '$authorNickname souhaite recevoir une @mention dans les réponses.';
  }

  @override
  String chatReplyMentionWantsNoMentionTooltip(String authorNickname) {
    return '$authorNickname ne souhaite pas recevoir de @mention dans les réponses.';
  }

  @override
  String chatReplyMentionLikesMentionTooltip(String authorNickname) {
    return '$authorNickname préfère recevoir une @mention dans les réponses, mais cela ne le dérange pas si vous la désactivez.';
  }

  @override
  String chatReplyMentionLikesNoMentionTooltip(String authorNickname) {
    return '$authorNickname préfère les réponses sans @mention, mais cela ne le dérange pas si vous l\'activez.';
  }

  @override
  String get chatReplyMentionConfirmTurnOffTooltip =>
      'Une confirmation vous sera demandée avant de la désactiver.';

  @override
  String get chatReplyMentionConfirmTurnOnTooltip =>
      'Une confirmation vous sera demandée avant de l\'activer.';

  @override
  String get chatReplyMentionAccessibilityLabel =>
      'Mentionner l\'utilisateur répondu';

  @override
  String get chatReplyMentionOn => 'ACTIVÉE';

  @override
  String get chatReplyMentionOff => 'DÉSACTIVÉE';

  @override
  String chatReplyingTo(String authorName) {
    return 'En réponse à $authorName';
  }

  @override
  String chatForwardedFrom(String source) {
    return 'Transféré depuis $source';
  }

  @override
  String get chatForwardedLabel => 'Transféré';

  @override
  String get chatForwardedFromLabel => 'Transféré depuis';

  @override
  String get chatReplyCancel => 'Annuler la réponse';

  @override
  String get chatEditMessageHint => 'Modifier le message';

  @override
  String get chatEditNoChanges => 'Aucune modification à enregistrer';

  @override
  String get chatEditFailed => 'Votre message n\'a pas été mis à jour';

  @override
  String get chatEditFailedEditAgain => 'Modifier à nouveau';

  @override
  String get chatChannelNotReady =>
      'Ce salon n\'est pas encore prêt. Veuillez réessayer dans un moment.';

  @override
  String get chatMessageEdited => '(modifié)';

  @override
  String get chatMessageSilent => 'Ceci était un message @silent.';

  @override
  String chatMessageTimestampToday(String time) {
    return 'Aujourd\'hui à $time';
  }

  @override
  String chatMessageTimestampYesterday(String time) {
    return 'Hier à $time';
  }

  @override
  String get mediaViewerImagePreview => 'Aperçu de l\'image';

  @override
  String get mediaViewerClose => 'Fermer la visionneuse de médias';

  @override
  String get mediaViewerOpenInBrowser => 'Ouvrir dans le navigateur';

  @override
  String get mediaViewerOptions => 'Options des médias';

  @override
  String get mediaViewerCopyLink => 'Copier le lien';

  @override
  String get mediaViewerForward => 'Transférer';

  @override
  String get mediaViewerZoomIn => 'Zoom avant';

  @override
  String get mediaViewerZoomOut => 'Zoom arrière';

  @override
  String get mediaViewerPreviousAttachment => 'Pièce jointe précédente';

  @override
  String get mediaViewerNextAttachment => 'Pièce jointe suivante';

  @override
  String mediaViewerAttachmentIndex(int current, int total) {
    return '$current/$total';
  }

  @override
  String mediaViewerAttachmentThumbnail(int index) {
    return 'Pièce jointe $index';
  }

  @override
  String get mediaViewerDismissBackdrop => 'Ignorer';

  @override
  String get videoPlayerPlay => 'Lire';

  @override
  String get videoPlayerPause => 'Pause';

  @override
  String get videoPlayerVolume => 'Volume';

  @override
  String videoPlayerPlaybackSpeed(String speed) {
    return 'Vitesse de lecture ${speed}x';
  }

  @override
  String get videoPlayerFullScreen => 'Plein écran';

  @override
  String get chatAttachmentVideoToggleControls =>
      'Afficher/masquer les commandes vidéo';

  @override
  String get chatAttachmentVideoMute => 'Mettre la vidéo en sourdine';

  @override
  String get chatAttachmentVideoUnmute => 'Activer le son de la vidéo';

  @override
  String get chatAttachmentVideoPlay => 'Lire la vidéo';

  @override
  String get chatAttachmentVideoPause => 'Mettre la vidéo en pause';

  @override
  String get chatAttachmentVideoProgress => 'Progression de la vidéo';

  @override
  String get chatVideoPlaybackFailed => 'Impossible de lire cette vidéo.';

  @override
  String get chatImageCouldNotLoad => 'Impossible de charger cette image.';

  @override
  String get composerAutocompleteRoleMentionDescription =>
      'Notifier les utilisateurs ayant ce rôle et autorisés à voir ce salon.';

  @override
  String get composerAutocompleteSuggestions => 'Suggestions';

  @override
  String get composerAutocompleteCommandsHeading => 'Commandes';

  @override
  String get composerAutocompleteChoicesHeading => 'Choix';

  @override
  String get composerAutocompleteOptionalArgumentsHeading =>
      'Arguments facultatifs';

  @override
  String get composerAutocompleteMediaHeading => 'Médias';

  @override
  String get composerAutocompleteStickersHeading => 'Stickers';

  @override
  String get composerAutocompleteEmojisHeading => 'Emojis';

  @override
  String get composerAutocompleteGifsHeading => 'GIF';

  @override
  String get composerAutocompleteNoGifs => 'Aucun GIF trouvé';

  @override
  String get composerCommandShrugDescription =>
      'Ajoute ¯\\_(ツ)_/¯ à votre message.';

  @override
  String get composerCommandTableflipDescription =>
      'Ajoute (╯°□°)╯︵ ┻━┻ à votre message.';

  @override
  String get composerCommandUnflipDescription =>
      'Ajoute ┬─┬ ノ( ゜-゜ノ) à votre message.';

  @override
  String get composerCommandMeDescription =>
      'Envoyer un message d\'action (s\'affiche en italique).';

  @override
  String get composerCommandSpoilerDescription =>
      'Envoyer un message spoiler (masqué par des balises spoiler).';

  @override
  String get composerCommandTtsDescription =>
      'Envoyer un message de synthèse vocale.';

  @override
  String get composerCommandNickDescription =>
      'Modifier votre surnom dans cette communauté.';

  @override
  String get composerCommandKickDescription =>
      'Expulser un membre de cette communauté.';

  @override
  String get composerCommandBanDescription =>
      'Bannir un membre de cette communauté.';

  @override
  String get composerCommandMsgDescription =>
      'Envoyer un message privé à un utilisateur.';

  @override
  String get composerCommandSavedDescription => 'Envoyer un média enregistré.';

  @override
  String get composerCommandStickerDescription => 'Envoyer un sticker.';

  @override
  String get composerCommandGifDescription => 'Rechercher et envoyer un GIF.';

  @override
  String get composerCommandMemberOption => 'Le membre à cibler.';

  @override
  String get composerCommandReasonOption => 'Raison (facultative).';

  @override
  String get composerCommandMessageOption => 'Le message à envoyer.';

  @override
  String get composerCommandQueryOption => 'Ce qu\'il faut rechercher.';

  @override
  String get composerCommandNicknameOption =>
      'Votre nouveau surnom, ou laissez vide pour le réinitialiser.';

  @override
  String get composerCommandDeleteMessagesOption =>
      'Quantité d\'historique de messages récents du membre à supprimer.';

  @override
  String get composerCommandDeleteMessagesNone => 'Ne pas supprimer';

  @override
  String composerCommandDeleteMessagesDays(int count) {
    return 'Les $count derniers jours';
  }

  @override
  String get composerCommandDeleteMessagesOneDay => '24 dernières heures';

  @override
  String get composerCommandOptionRequired =>
      'Cette option est requise. Veuillez fournir une valeur.';

  @override
  String get composerCommandClear => 'Effacer la commande';

  @override
  String composerCommandNicknameChanged(
    String previousNickname,
    String newNickname,
  ) {
    return 'Vous avez remplacé votre surnom **$previousNickname** par **$newNickname** dans cette communauté.';
  }

  @override
  String get composerCommandUnknownUser => 'Utilisateur inconnu';

  @override
  String composerCommandMsgFailed(String username) {
    return 'Impossible d\'envoyer un message à **$username**. Il/Elle a peut-être désactivé les MP ou vous a bloqué(e).';
  }

  @override
  String composerCommandOptionalMore(int count) {
    return '+$count de plus';
  }

  @override
  String get addGuildModalTitle => 'Ajouter une communauté';

  @override
  String get addGuildModalLandingDescription =>
      'Créez une nouvelle communauté ou rejoignez-en une existante.';

  @override
  String get addGuildCreateCommunity => 'Créer une communauté';

  @override
  String get addGuildJoinCommunity => 'Rejoindre la communauté';

  @override
  String get addGuildImportDiscordTemplate => 'Importer un modèle Discord';

  @override
  String get addGuildJoinTitle => 'Rejoindre une communauté';

  @override
  String get addGuildJoinDescription =>
      'Saisissez le lien d\'invitation pour rejoindre une communauté.';

  @override
  String get addGuildInviteLinkLabel => 'Lien d\'invitation';

  @override
  String get addGuildJoinSubmit => 'Rejoindre la communauté';

  @override
  String get addGuildInviteInvalid =>
      'Cette invitation est invalide ou a expiré.';

  @override
  String get addGuildCreateTitle => 'Créer une communauté';

  @override
  String get addGuildCreateDescription =>
      'Créez une communauté pour discuter avec vos amis.';

  @override
  String get addGuildCreateNameLabel => 'Nom de la communauté';

  @override
  String get addGuildCreateSubmit => 'Créer une communauté';

  @override
  String get addGuildCreateFailed =>
      'Impossible de créer la communauté. Veuillez réessayer.';

  @override
  String get addGuildCreateClaimTitle => 'Finalisez votre inscription';

  @override
  String get addGuildCreateClaimDescription =>
      'Vous devez finaliser votre inscription avant de pouvoir créer une communauté.';

  @override
  String get addGuildCreateVerifyTitle => 'Vérifiez votre e-mail';

  @override
  String get addGuildCreateVerifyDescription =>
      'Vous devez vérifier votre adresse e-mail avant de pouvoir créer une communauté.';

  @override
  String get addGuildCreateAnimatedIconUnsupported =>
      'Les icônes animées ne sont pas prises en charge lors de la création d’une nouvelle communauté. Utilisez une image statique.';

  @override
  String get addGuildCreateGuidelinesBefore =>
      'En créant une communauté, vous acceptez de suivre et de respecter les ';

  @override
  String addGuildCreateGuidelinesLink(String productName) {
    return 'Règles de la communauté $productName';
  }

  @override
  String get addGuildCreateSingleCommunityBlocked =>
      'Cette instance est une communauté unique, les communautés supplémentaires ne peuvent donc pas être créées.';

  @override
  String get addGuildCreateChangeIcon => 'Changer l\'icône';

  @override
  String get addGuildCreateIconLabel => 'Icône de la communauté';

  @override
  String get addGuildCreateIconHint =>
      'PNG, JPEG, WebP, AVIF, HEIC, HEIF, JXL, SVG. 10 Mo max. Recommandé : 512×512 px';

  @override
  String get addGuildImportDescription =>
      'Collez une URL de modèle Discord pour importer sa structure dans une nouvelle communauté.';

  @override
  String get addGuildImportUrlLabel => 'URL du modèle';

  @override
  String get addGuildImportUrlInvalid =>
      'Entrez une URL ou un code de modèle Discord valide.';

  @override
  String get addGuildImportFetchFailed =>
      'Impossible de récupérer le modèle de communauté. Le modèle peut ne pas exister ou le service externe est indisponible.';

  @override
  String get addGuildImportInvalidResponse =>
      'Cela ne ressemble pas à une réponse de modèle valide.';

  @override
  String get addGuildImportTemplateLabel => 'Modèle';

  @override
  String addGuildImportTemplateStats(
    int textChannelCount,
    int voiceChannelCount,
    int categoryCount,
    int roleCount,
  ) {
    return '$textChannelCount textuels, $voiceChannelCount vocaux, $categoryCount catégories, $roleCount rôles';
  }

  @override
  String get addGuildImportRemoveIcon => 'Supprimer l\'icône';

  @override
  String get addGuildImportTemplateInvalid =>
      'Les données du modèle de communauté sont invalides ou malformées.';

  @override
  String get chatMessageRemoveAllReactionsConfirmTitle =>
      'Supprimer toutes les réactions';

  @override
  String get chatMessageRemoveAllReactionsConfirmDescription =>
      'Êtes-vous sûr de vouloir supprimer toutes les réactions de ce message ?';

  @override
  String get chatMessagePinConfirm => 'Épingler';

  @override
  String get chatMessagePinConfirmDescription =>
      'Épingler ce message au salon pour que tout le monde puisse le voir.';

  @override
  String get chatMessageUnpinConfirmTitle => 'Désépingler le message';

  @override
  String get chatMessageUnpinConfirmDescription =>
      'Renvoyer cet élément épinglé dans le passé ?';

  @override
  String systemPinMessage(
    String username,
    String messageLink,
    String allPinsLink,
  ) {
    return '$username a épinglé $messageLink dans ce salon. Voir $allPinsLink.';
  }

  @override
  String get systemPinMessageMessageLink => 'un message';

  @override
  String get systemPinMessageAllPinsLink => 'tous les messages épinglés';

  @override
  String get channelPinsEmptyTitle => 'Aucun message épinglé';

  @override
  String get channelPinsEmptyDescription =>
      'Les messages épinglés s\'affichent ici.';

  @override
  String get channelDetailsFallbackTitle => 'Détails';

  @override
  String channelDetailsGroupDmSubtitle(int count) {
    return 'Discussion de groupe · $count membres';
  }

  @override
  String channelDetailsCloseDmDescription(String name) {
    return 'Fermer votre conversation avec $name ?';
  }

  @override
  String channelDetailsLeaveGroupDescription(String name) {
    return 'Quitter $name ?';
  }

  @override
  String get channelDetailsChannelSettingsTitle => 'Paramètres du salon';

  @override
  String get channelDetailsGroupSettingsTitle => 'Paramètres du groupe';

  @override
  String get channelDetailsDmSettingsTitle => 'Paramètres des messages privés';

  @override
  String get channelDetailsInvitePeople => 'Inviter des personnes';

  @override
  String get channelDetailsCopyLink => 'Copier le lien';

  @override
  String get channelMenuCopyChannelLink => 'Copier le lien du salon';

  @override
  String get channelMenuCopyRedirectLink => 'Copier le lien de redirection';

  @override
  String get channelDetailsAddFriendsToGroup => 'Ajouter des amis au groupe';

  @override
  String get channelDetailsGroupInvites => 'Invitations de groupe';

  @override
  String get channelDetailsEditChannel => 'Modifier le salon';

  @override
  String get channelDetailsDeleteChannel => 'Supprimer le salon';

  @override
  String get channelSettingsEditCategory => 'Modifier la catégorie';

  @override
  String get channelSettingsTabOverview => 'Vue d’ensemble';

  @override
  String get channelSettingsTabPermissions => 'Permissions';

  @override
  String get channelSettingsTabInvites => 'Invitations';

  @override
  String get channelSettingsTabWebhooks => 'Webhooks';

  @override
  String get channelSettingsDeleteChannel => 'Supprimer le salon';

  @override
  String channelSettingsDeleteChannelConfirm(String channelName) {
    return 'Êtes-vous sûr de vouloir supprimer $channelName ? Cette action est irréversible.';
  }

  @override
  String channelSettingsDeleteCategoryConfirm(String categoryName) {
    return 'Êtes-vous sûr de vouloir supprimer $categoryName ? Cette action est irréversible.';
  }

  @override
  String get channelSettingsDeleteCategory => 'Supprimer la catégorie';

  @override
  String get channelSettingsChannelUpdated => 'Salon mis à jour';

  @override
  String get channelSettingsChannelName => 'Nom du salon';

  @override
  String get channelSettingsCategoryName => 'Nom de la catégorie';

  @override
  String get channelSettingsMyCategory => 'Ma catégorie';

  @override
  String get categoryExpandCategory => 'Développer la catégorie';

  @override
  String get categoryCollapseCategory => 'Réduire la catégorie';

  @override
  String get categoryExpandAllCategories => 'Développer toutes les catégories';

  @override
  String get categoryCollapseAllCategories => 'Réduire toutes les catégories';

  @override
  String get categoryMuteCategory =>
      'Désactiver les notifications de la catégorie';

  @override
  String get categoryUnmuteCategory =>
      'Réactiver les notifications de la catégorie';

  @override
  String get categoryCopyCategoryId => 'Copier l\'ID de la catégorie';

  @override
  String get categoryIdCopied => 'ID de catégorie copié';

  @override
  String get channelSettingsChannelNamePlaceholder => 'Général';

  @override
  String get channelSettingsUrl => 'URL';

  @override
  String get channelSettingsUrlPlaceholder => 'https://example.com';

  @override
  String get channelSettingsTopic => 'Sujet';

  @override
  String get channelSettingsTopicPlaceholder => 'Ajouter un sujet à ce salon';

  @override
  String get channelSettingsInsertEmoji => 'Insérer un emoji';

  @override
  String get channelSettingsTopicTooLongTitle =>
      'Le sujet du salon est trop long.';

  @override
  String get channelSettingsTopicTooLongMessage =>
      'Raccourcissez le sujet et réessayez.';

  @override
  String get channelSettingsSlowmode => 'Mode lent';

  @override
  String channelSettingsSlowmodeDescription(
    String bypassSlowmodePermissionLabel,
  ) {
    return 'Attendre entre les messages. « $bypassSlowmodePermissionLabel » peut contourner cette limite.';
  }

  @override
  String get channelSettingsSlowmodeOff => 'Désactivé';

  @override
  String channelSettingsSlowmodeSeconds(int seconds) {
    return '$seconds secondes';
  }

  @override
  String channelSettingsSlowmodeMinutes(int minutes) {
    return '$minutes minutes';
  }

  @override
  String channelSettingsSlowmodeHours(int hours) {
    return '$hours heures';
  }

  @override
  String channelSettingsSlowmodeOneMinute(int oneMinute) {
    return '$oneMinute minute';
  }

  @override
  String channelSettingsSlowmodeOneHour(int oneHour) {
    return '$oneHour heure';
  }

  @override
  String get channelSettingsVoiceQuality => 'Qualité vocale';

  @override
  String get channelSettingsVoiceQualityDescription =>
      'Un débit binaire plus élevé = meilleure qualité et utilisation plus importante de la bande passante.';

  @override
  String channelSettingsVoiceQualityKbps(int kilobits) {
    return '$kilobits kb/s';
  }

  @override
  String get channelSettingsParticipantLimit => 'Limite de participants';

  @override
  String get channelSettingsParticipantLimitDescription =>
      'Nombre maximum de membres pouvant rejoindre en même temps. 0 signifie illimité.';

  @override
  String channelSettingsParticipantLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count participants',
      one: '1 participant',
      zero: '∞ Aucune limite',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsConnectionLimit => 'Limite de connexions';

  @override
  String get channelSettingsConnectionLimitDescription =>
      'Nombre maximal de connexions actives qu\'un membre peut maintenir dans ce salon.';

  @override
  String channelSettingsConnectionLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count connexions',
      one: '1 connexion',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsVoiceRegion => 'Région vocale';

  @override
  String get channelSettingsVoiceRegionDescription =>
      'Sélectionnez une région vocale pour ce canal. Automatique utilise la région la plus proche.';

  @override
  String get channelSettingsVoiceRegionAutomatic => 'Automatique';

  @override
  String get channelSettingsVoiceRegionsLoadFailed =>
      'Impossible de charger les régions vocales';

  @override
  String get channelSettingsVoiceRegionsLoadFailedDescription =>
      'Réessayez dans un instant.';

  @override
  String channelSettingsMatureContentSectionDescription(String scopeLevel) {
    return 'Ignorer le réglage de niveau $scopeLevel pour ce canal. Le contenu pour adultes est affiché derrière un filtre avant l\'entrée.';
  }

  @override
  String get channelSettingsMatureContentInherit => 'Hériter';

  @override
  String get channelSettingsMatureContentOn => 'Activé';

  @override
  String get channelSettingsMatureContentOff => 'Désactivé';

  @override
  String get channelSettingsMatureContentOnDescription =>
      'Marquer cette chaîne pour du contenu pour adultes.';

  @override
  String get channelSettingsMatureContentOffDescription =>
      'Laisser ce canal sans restriction pour le contenu pour adultes.';

  @override
  String channelSettingsMatureContentInheritsOn(String inheritedSourceLabel) {
    return 'Hérité de $inheritedSourceLabel : activé';
  }

  @override
  String channelSettingsMatureContentInheritsOff(String inheritedSourceLabel) {
    return 'Hérité de $inheritedSourceLabel : désactivé';
  }

  @override
  String get channelSettingsMatureContentCategoryScope => 'Catégorie';

  @override
  String get channelSettingsMatureContentCommunityScope => 'Communauté';

  @override
  String get channelSettingsContentWarningToggle =>
      'Afficher un avertissement de contenu dans ce salon';

  @override
  String get channelSettingsContentWarningToggleDescription =>
      'Active une invite de consentement avant d\'entrer dans ce canal.';

  @override
  String get channelSettingsContentWarningText =>
      'Texte d\'avertissement personnalisé';

  @override
  String get channelSettingsContentWarningDefault => 'Ce contenu est sensible.';

  @override
  String get channelSettingsUnknownRole => 'Rôle inconnu';

  @override
  String get channelSettingsUnknownUser => 'Utilisateur inconnu';

  @override
  String get channelSettingsEveryoneRole => '@everyone';

  @override
  String get channelSettingsPermissionsAccessOverrides =>
      'Permissions spécifiques';

  @override
  String channelSettingsPermissionsEditAccessFor(String name) {
    return 'Modifier l\'accès pour $name';
  }

  @override
  String get channelSettingsPermissionsBackToOverrides =>
      'Retour aux permissions spécifiques';

  @override
  String get channelSettingsPermissionsConfigureBaseAccess =>
      'Configurer l\'accès de base pour ce salon';

  @override
  String get channelSettingsPermissionsConfigureRoleOverrides =>
      'Configurer les permissions spécifiques à ce rôle';

  @override
  String get channelSettingsPermissionsConfigureMemberOverrides =>
      'Configurer les permissions spécifiques à ce membre';

  @override
  String get channelSettingsPermissionsSearchPlaceholder =>
      'Rechercher des permissions…';

  @override
  String get channelSettingsPermissionsChannelAccessUpdated =>
      'Accès au salon mis à jour';

  @override
  String get channelSettingsPermissionsTitle => 'Contrôle d\'accès';

  @override
  String get channelSettingsPermissionsSyncedWithParentPrefix =>
      'Ce salon est synchronisé avec la catégorie parente ';

  @override
  String get channelSettingsPermissionsSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentPrefix =>
      'Ce salon n\'est pas synchronisé avec la catégorie parente ';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsSyncWithCategory =>
      'Synchroniser avec la catégorie';

  @override
  String get channelSettingsPermissionsSyncedWithParentToast =>
      'Salon synchronisé avec la catégorie parente';

  @override
  String get channelSettingsPermissionsAddOverride =>
      'Ajouter des permissions spécifiques';

  @override
  String get channelSettingsPermissionsSearchRolesOrMembers =>
      'Rechercher des rôles ou des membres…';

  @override
  String get channelSettingsDeleteInvite => 'Supprimer l\'invitation';

  @override
  String get channelSettingsDeleteInviteConfirm =>
      'Supprimer cette invitation ? Cette action est irréversible.';

  @override
  String get channelSettingsCopyInviteCode => 'Copier le code d\'invitation';

  @override
  String get channelSettingsCopyInviteUrl => 'Copier le lien d\'invitation';

  @override
  String get channelSettingsWebhookCreated => 'Webhook créé';

  @override
  String get channelSettingsWebhookCreateFailed =>
      'Échec de la création du webhook';

  @override
  String get channelSettingsCreateWebhook => 'Créer un webhook';

  @override
  String get channelSettingsInvitesDescription =>
      'Gérez les liens d’invitation pour ce salon.';

  @override
  String get channelSettingsInvitesCreate => 'Créer une invitation';

  @override
  String get channelSettingsInvitesEmpty => 'Aucun lien d\'invitation';

  @override
  String get channelSettingsInvitesEmptyDescription =>
      'Ce salon n’a pas encore de liens d’invitation. Créez-en un pour inviter des personnes à le rejoindre.';

  @override
  String get channelSettingsInvitesLoadFailedDescription =>
      'Une erreur est survenue lors du chargement des liens d\'invitation pour ce salon. Veuillez réessayer.';

  @override
  String get channelSettingsWebhooksDescription =>
      'Gérez les webhooks entrants qui peuvent publier des messages dans ce salon.';

  @override
  String get channelSettingsWebhooksEmpty => 'Aucun webhook';

  @override
  String get channelSettingsWebhooksEmptyDescription =>
      'Aucun webhook n\'est configuré pour ce salon. Créez un webhook pour permettre aux applications externes de publier des messages.';

  @override
  String get channelSettingsWebhooksUnsupported =>
      'Ce salon ne prend pas en charge les webhooks.';

  @override
  String channelSettingsWebhooksPermissionRequired(String permission) {
    return 'Vous avez besoin de la permission « $permission » pour afficher et modifier les webhooks de ce canal.';
  }

  @override
  String get channelSettingsWebhooksLoadFailedTitle =>
      'Échec du chargement des webhooks';

  @override
  String get channelSettingsWebhooksLoadFailedDescription =>
      'Une erreur est survenue lors du chargement des webhooks pour ce salon. Veuillez réessayer.';

  @override
  String channelSettingsWebhooksCreatedBy(String creator, String date) {
    return 'Créé par $creator le $date';
  }

  @override
  String get channelSettingsWebhooksAvatar => 'Avatar';

  @override
  String get channelSettingsWebhooksUploadImage => 'Importer une image';

  @override
  String get channelSettingsWebhooksRemove => 'Supprimer';

  @override
  String get channelSettingsWebhooksName => 'Nom';

  @override
  String get channelSettingsWebhooksNamePlaceholder => 'Nom du webhook';

  @override
  String get channelSettingsWebhooksChannel => 'Salon';

  @override
  String get channelSettingsWebhooksUrl => 'URL du webhook';

  @override
  String get channelSettingsWebhooksCopyUrl => 'Copier l\'URL du webhook';

  @override
  String get channelSettingsWebhooksDelete => 'Supprimer le webhook';

  @override
  String get channelSettingsWebhooksDeleteFailed =>
      'Impossible de supprimer ce webhook';

  @override
  String get channelSettingsWebhooksDeleteConfirm =>
      'Supprimer ce webhook ? Cette action est irréversible.';

  @override
  String get channelSettingsWebhookTryAgainInAMoment =>
      'Réessayez dans un instant.';

  @override
  String get channelMenuOpenChat => 'Ouvrir le chat';

  @override
  String get channelMenuDuplicateChannel => 'Dupliquer le salon';

  @override
  String channelDuplicateHelper(String channelName) {
    return 'Le nouveau salon reprendra les permissions de $channelName.';
  }

  @override
  String channelDuplicateVoiceHelper(String channelName) {
    return 'Le nouveau salon vocal reprendra les permissions, la limite d\'utilisateurs et le débit binaire de $channelName.';
  }

  @override
  String get channelMenuMoveToCategory => 'Déplacer vers une catégorie';

  @override
  String get channelMenuNoCategory => 'Aucune catégorie';

  @override
  String get channelMoveCategoryFullTitle => 'Catégorie pleine';

  @override
  String channelMoveCategoryFullMessage(int maxChannelsPerCategory) {
    return 'Cette catégorie contient déjà le nombre maximal de $maxChannelsPerCategory salons.';
  }

  @override
  String get channelMenuResetMatureContentAgreeState =>
      'Réinitialiser l’acceptation des contenus pour adultes';

  @override
  String get channelMenuDeleteMyMessagesTitle =>
      'Supprimer vos messages dans ce salon ?';

  @override
  String get channelMenuDeleteMyMessagesDescription =>
      'Tous les messages que vous avez envoyés dans ce salon seront définitivement supprimés. Cette action est irréversible.';

  @override
  String get channelMenuDeleteMyMessagesConfirm => 'Supprimer mes messages';

  @override
  String get channelMenuDeletedYourMessages => 'Vos messages ont été supprimés';

  @override
  String get channelMenuCouldNotDeleteYourMessages =>
      'Impossible de supprimer vos messages';

  @override
  String get channelDetailsSystemMessage => 'Message système';

  @override
  String get channelDetailsTextChannel => 'Salon textuel';

  @override
  String get channelDetailsVoiceChannel => 'Salon vocal';

  @override
  String get channelDetailsCategory => 'Catégorie';

  @override
  String get channelDetailsLinkChannel => 'Lier un salon';

  @override
  String get channelDetailsGenericChannel => 'Salon';

  @override
  String get channelDetailsMutedConversation => 'Conversation désactivée';

  @override
  String get channelDetailsUnmutedConversation => 'Conversation non-muette';

  @override
  String get channelDetailsMutedChannel => 'Canal masqué';

  @override
  String get channelDetailsUnmutedChannel => 'Canal non silencié';

  @override
  String get channelDetailsNotificationSettingsUpdated =>
      'Paramètres de notification mis à jour';

  @override
  String get channelDetailsTabMembers => 'Membres';

  @override
  String get channelDetailsTabPins => 'Messages épinglés';

  @override
  String get channelDetailsActionMute => 'Désactiver';

  @override
  String get channelDetailsActionUnmute => 'Désactiver le mode silencieux';

  @override
  String get channelDetailsActionSearch => 'Rechercher';

  @override
  String get channelDetailsActionMore => 'Plus';

  @override
  String get channelDetailsMembersEmptyTitle => 'Aucun membre à afficher';

  @override
  String get channelDetailsMembersEmptyBody =>
      'Les membres apparaîtront ici une fois que les données de la communauté seront chargées.';

  @override
  String get memberListPermissionDeniedTitle =>
      'Vous ne pouvez pas voir les membres';

  @override
  String get memberListPermissionDeniedBody =>
      'Vous ne pouvez pas voir les membres de ce salon dans cette communauté';

  @override
  String get memberListUnavailableTitle => 'Liste des membres indisponible';

  @override
  String get memberListUnavailableBody =>
      'Les listes de membres sont temporairement indisponibles dans cette communauté';

  @override
  String get channelDetailsPinsLoadFailedTitle =>
      'Impossible de charger les épingles';

  @override
  String get channelDetailsPinsGuildEndHint =>
      'Les membres ayant la permission « Épingler des messages » peuvent épingler des messages pour que tout le monde les voie.';

  @override
  String get channelDetailsPinsDmEndHint =>
      'Vous pouvez épingler des messages dans cette conversation pour que tout le monde les voie.';

  @override
  String get channelDetailsPinsEndReached => 'Vous avez atteint la fin';

  @override
  String get channelHeaderPinnedMessages => 'Messages épinglés';

  @override
  String get channelHeaderPinnedMessagesUnread => 'Messages épinglés, non lus';

  @override
  String get channelHeaderMemberList => 'Liste des membres';

  @override
  String get channelHeaderInbox => 'Boîte de réception';

  @override
  String get channelHeaderNotificationSettingsMuted =>
      'Paramètres des notifications, silencié';

  @override
  String get channelHeaderOpenDetails => 'Ouvrir les détails du salon';

  @override
  String get channelDetailsSearchTitle => 'Rechercher';

  @override
  String get channelDetailsSearchHint => 'Rechercher des messages';

  @override
  String get channelDetailsSearchFilterFrom => 'De';

  @override
  String get channelDetailsSearchFilterHas => 'Contient';

  @override
  String get channelDetailsSearchFilterIn => 'Dans';

  @override
  String get channelDetailsSearchFilterMentions => 'Mentions';

  @override
  String get channelDetailsSearchFilterMore => 'Plus';

  @override
  String get channelDetailsSearchMoreFiltersActive => 'Actif';

  @override
  String channelDetailsSearchChannelsCount(int count) {
    return '$count canaux';
  }

  @override
  String channelDetailsSearchUsersCount(int count) {
    return '$count utilisateurs';
  }

  @override
  String get channelDetailsSearchAuthorTypeUser => 'Utilisateur';

  @override
  String get channelDetailsSearchAuthorTypeBot => 'Bot';

  @override
  String get channelDetailsSearchAuthorTypeWebhook => 'Webhook';

  @override
  String get channelDetailsSearchFilterByChannel => 'Filtrer par salon';

  @override
  String get channelDetailsSearchChannelsHint => 'Rechercher des salons';

  @override
  String get channelDetailsSearchChannelsEmpty => 'Aucun salon trouvé';

  @override
  String get channelDetailsSearchMoreFiltersPinned => 'Épinglé';

  @override
  String get channelDetailsSearchPinnedTrue => 'Épinglé uniquement';

  @override
  String get channelDetailsSearchPinnedFalse => 'Exclure les épinglés';

  @override
  String get channelDetailsSearchClearFilter => 'Effacer';

  @override
  String get channelDetailsSearchMoreFiltersAuthorType => 'Type d\'auteur';

  @override
  String get channelDetailsSearchMoreFiltersDate => 'Date';

  @override
  String get channelDetailsSearchMoreFiltersDateMode => 'Mode de date';

  @override
  String get channelDetailsSearchMoreFiltersPickDate => 'Choisir une date';

  @override
  String get channelDetailsSearchMoreFiltersLink => 'Lien vers le nom d\'hôte';

  @override
  String get channelDetailsSearchMoreFiltersFileName =>
      'Le nom du fichier contient';

  @override
  String get channelDetailsSearchMoreFiltersFileType => 'Extension de fichier';

  @override
  String get channelDetailsSearchContentPoll => 'Sondage';

  @override
  String get channelDetailsSearchContentPollDescription =>
      'Messages avec un sondage';

  @override
  String get channelDetailsSearchContentForward => 'Transférer';

  @override
  String get channelDetailsSearchContentForwardDescription =>
      'Messages transférés';

  @override
  String get channelDetailsSearchFilterSort => 'Trier';

  @override
  String get channelHeaderSearchFiltersTitle => 'Filtres de recherche';

  @override
  String get channelHeaderSearchRecentTitle => 'Recherches récentes';

  @override
  String get channelHeaderSearchUsersTitle => 'Utilisateurs';

  @override
  String get channelHeaderSearchChannelsTitle => 'Salons';

  @override
  String get channelHeaderSearchValuesTitle => 'Valeurs';

  @override
  String get channelHeaderSearchDatesTitle => 'Dates';

  @override
  String get channelHeaderSearchDefaultBadge => 'Par défaut';

  @override
  String get channelHeaderSearchClearHistory => 'Effacer';

  @override
  String get channelSearchRemoveRecent => 'Retirer des recherches récentes';

  @override
  String get channelSearchFiltersButton => 'Filtres';

  @override
  String get channelSearchFilterMenuTitle => 'Filtrer les résultats';

  @override
  String get channelSearchFilterFromLabel => 'D\'une personne précise';

  @override
  String get channelSearchFilterMentionsLabel =>
      'Mentionne une personne précise';

  @override
  String get channelSearchFilterHasLabel =>
      'Contient un lien, un fichier ou un contenu intégré';

  @override
  String get channelSearchFilterInLabel => 'Dans un salon précis';

  @override
  String get channelSearchFilterDuringLabel => 'Envoyé à une date';

  @override
  String get channelSearchFilterBeforeLabel => 'Envoyé avant une date';

  @override
  String get channelSearchFilterAfterLabel => 'Envoyé après une date';

  @override
  String get channelSearchFilterPinnedLabel => 'Épinglé ou non épinglé';

  @override
  String get channelSearchFilterAuthorTypeLabel => 'Par type d\'auteur';

  @override
  String get channelSearchDateToday => 'Aujourd\'hui';

  @override
  String get channelSearchDateYesterday => 'Hier';

  @override
  String get channelSearchTabMessages => 'Messages';

  @override
  String get channelSearchTabImages => 'Images';

  @override
  String get channelSearchTabPins => 'Messages épinglés';

  @override
  String get channelSearchTabLinks => 'Liens';

  @override
  String get channelSearchTabFiles => 'Fichiers';

  @override
  String channelSearchTabCount(String label, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$label ($countString)';
  }

  @override
  String get channelSearchOpenFailedTitle =>
      'Impossible d\'ouvrir le résultat de recherche';

  @override
  String get channelSearchOpenFailedBody =>
      'Ce message a disparu ou vous n\'avez plus accès à la conversation.';

  @override
  String get channelSearchErrorTitle => 'Erreur';

  @override
  String get channelSearchErrorFallback =>
      'Une erreur est survenue lors de la recherche.';

  @override
  String get channelSearchLoadMoreFailed =>
      'Impossible de charger plus de résultats.';

  @override
  String get channelSearchTryAgain => 'Réessayer';

  @override
  String get channelSearchNothingToSearchTitle => 'Rien à rechercher';

  @override
  String channelSearchNothingToSearchBody(String query) {
    return 'Aucune partie de $query n\'a pu être appliquée. Corrigez la valeur soulignée ou ajoutez un terme à rechercher.';
  }

  @override
  String channelSearchPageLimitNotice(int maxPages) {
    final intl.NumberFormat maxPagesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String maxPagesString = maxPagesNumberFormat.format(maxPages);

    return 'Seules les $maxPagesString premières pages de résultats peuvent être affichées. Essayez une recherche plus précise.';
  }

  @override
  String uiPaginationGoToPage(int page) {
    return 'Aller à la page $page';
  }

  @override
  String get uiPaginationJumpToPage => 'Atteindre la page';

  @override
  String get uiPaginationPageInputLabel => 'Aller à la page';

  @override
  String channelSearchScopeStatus(String label) {
    return 'Portée de recherche : $label';
  }

  @override
  String channelSearchSortStatus(String label) {
    return 'Mode de tri : $label';
  }

  @override
  String get channelHeaderSearchFilterDescFrom => 'un utilisateur';

  @override
  String get channelHeaderSearchFilterDescMentions => 'un utilisateur';

  @override
  String get channelHeaderSearchFilterDescHas =>
      'lien, aperçu, image, vidéo, son, fichier, autocollant, …';

  @override
  String get channelHeaderSearchFilterDescBefore =>
      'une date ou une plage de dates';

  @override
  String get channelHeaderSearchFilterDescOn =>
      'une date ou une plage de dates';

  @override
  String get channelHeaderSearchFilterDescDuring =>
      'une date ou une plage de dates';

  @override
  String get channelHeaderSearchFilterDescAfter =>
      'une date ou une plage de dates';

  @override
  String get channelHeaderSearchFilterDescIn => 'un salon';

  @override
  String get channelHeaderSearchFilterDescPinned => 'vrai ou faux';

  @override
  String get channelHeaderSearchFilterDescAuthorType =>
      'utilisateur, bot ou webhook';

  @override
  String get channelHeaderSearchFilterDescLinkFrom =>
      'un nom d\'hôte, par ex. example.com';

  @override
  String get channelHeaderSearchFilterDescFileName =>
      'partie d\'un nom de fichier de pièce jointe';

  @override
  String get channelHeaderSearchFilterDescFileType =>
      'une extension de fichier, par exemple png';

  @override
  String get channelHeaderSearchFilterDescSort => 'date ou pertinence';

  @override
  String get channelHeaderSearchFilterDescOrder => 'asc ou desc';

  @override
  String get channelHeaderSearchFilterDescExcludeUser =>
      'exclure un utilisateur';

  @override
  String channelHeaderSearchFilterDescExcludeHas(String values) {
    return 'exclure $values';
  }

  @override
  String get channelHeaderSearchFilterDescExcludeIn => 'exclure un salon';

  @override
  String get channelHeaderSearchFilterDescExcludeLink =>
      'exclure un nom d\'hôte, par ex. example.com';

  @override
  String get channelHeaderSearchFilterDescExcludeFileName =>
      'exclure une partie d\'un nom de pièce jointe';

  @override
  String get channelHeaderSearchFilterDescExcludeFileType =>
      'exclure une extension de fichier, par ex. png';

  @override
  String channelHeaderSearchScopeButtonLabel(String label) {
    return 'Portée de recherche : $label';
  }

  @override
  String get channelHeaderSearchSuggestionsLabel => 'Suggestions de recherche';

  @override
  String get channelHeaderSearchShortcutsHint =>
      'Les flèches parcourent les suggestions. Entrée sélectionne, Échap efface, Tab continue.';

  @override
  String channelHeaderSearchSuggestionsAvailable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count suggestions disponibles',
      one: '1 suggestion disponible',
    );
    return '$_temp0';
  }

  @override
  String channelHeaderSearchSuggestionPosition(int position, int total) {
    return 'Suggestion $position sur $total';
  }

  @override
  String get channelHeaderSearchUnnamedChannel => 'Sans nom';

  @override
  String get channelSearchDateNow => 'Maintenant';

  @override
  String channelDetailsSearchResultCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString résultats',
      one: '1 résultat',
    );
    return '$_temp0';
  }

  @override
  String get channelDetailsSearchFilterByUser => 'Filtrer par utilisateur';

  @override
  String get channelDetailsSearchFilterByContent => 'Filtrer par contenu';

  @override
  String get channelDetailsSearchSortBy => 'Trier les résultats par';

  @override
  String get channelDetailsSearchIn => 'Rechercher dans';

  @override
  String get channelDetailsSearchEmptyTitle =>
      'Rechercher dans cette conversation';

  @override
  String get channelDetailsSearchEmptyBody =>
      'Saisissez du texte, un auteur ou un filtre de contenu pour trouver des messages.';

  @override
  String get channelDetailsSearchIndexingTitle =>
      'Les messages sont en cours d\'indexation';

  @override
  String get channelDetailsSearchIndexingBody =>
      'Réessayez peu après que la recherche ait fini d\'indexer cette portée.';

  @override
  String get channelDetailsSearchNoResultsTitle => 'Aucun résultat';

  @override
  String get channelDetailsSearchNoResultsBody =>
      'Essayez d\'autres termes ou filtres de recherche.';

  @override
  String get channelDetailsMembersOnline => 'En ligne';

  @override
  String get channelDetailsMembersOffline => 'Hors ligne';

  @override
  String get channelDetailsMemberYou => 'Vous';

  @override
  String get channelDetailsSearchUsersHint => 'Rechercher des utilisateurs';

  @override
  String get channelDetailsSearchUsersTypeToSearch =>
      'Tapez pour rechercher des membres';

  @override
  String get channelDetailsSearchUsersEmpty => 'Aucun utilisateur trouvé';

  @override
  String get channelDetailsSearchUsersNoAvailable =>
      'Aucun utilisateur disponible';

  @override
  String get channelDetailsDone => 'Terminé';

  @override
  String get channelDetailsHasFilterPrompt =>
      'Afficher les messages qui contiennent :';

  @override
  String get channelDetailsRetry => 'Réessayer';

  @override
  String get channelDetailsPinnedMessageTitle => 'Message épinglé';

  @override
  String get channelDetailsSearchResultTitle => 'Résultat de la recherche';

  @override
  String get channelDetailsJumpToMessage => 'Aller au message';

  @override
  String get channelDetailsUnpinMessage => 'Désépingler le message';

  @override
  String get channelDetailsCopyMessageLink => 'Copier le lien du message';

  @override
  String get channelDetailsCopyMessageId => 'Copier l\'ID du message';

  @override
  String get channelDetailsMessageUnpinned => 'Message désépinglé';

  @override
  String get channelDetailsSearchScopeCurrentCommunity => 'Communauté actuelle';

  @override
  String get channelDetailsSearchScopeCurrentDm => 'MP actuel';

  @override
  String get channelDetailsSearchScopeAllCommunities =>
      'Toutes les communautés';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuild =>
      'Tous les MP uniquement';

  @override
  String get channelDetailsSearchScopeAllDms => 'Tous les MP';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuild =>
      'MP ouverts uniquement';

  @override
  String get channelDetailsSearchScopeOpenDms => 'MP ouverts';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunities =>
      'Tous les MP et toutes les communautés';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunities =>
      'Messages privés ouverts + communautés';

  @override
  String get channelDetailsSearchScopeCurrentCommunityDescription =>
      'Rechercher uniquement dans la communauté actuelle';

  @override
  String get channelDetailsSearchScopeCurrentDmDescription =>
      'Rechercher uniquement dans la conversation privée actuelle';

  @override
  String get channelDetailsSearchScopeAllCommunitiesDescription =>
      'Dans toutes les communautés où vous vous trouvez actuellement';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuildDescription =>
      'Uniquement dans les conversations privées auxquelles vous avez participé';

  @override
  String get channelDetailsSearchScopeAllDmsDescription =>
      'Dans toutes les conversations privées auxquelles vous avez participé';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuildDescription =>
      'Dans tous vos MP ouverts uniquement';

  @override
  String get channelDetailsSearchScopeOpenDmsDescription =>
      'Dans tous vos MP ouverts';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunitiesDescription =>
      'Dans tous les MP que vous avez jamais eus + toutes les communautés auxquelles vous appartenez actuellement';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunitiesDescription =>
      'Dans tous vos MP ouverts + toutes les communautés auxquelles vous appartenez';

  @override
  String get channelDetailsSearchSortNewest => 'Du plus récent au plus ancien';

  @override
  String get channelDetailsSearchSortOldest => 'Du plus ancien au plus récent';

  @override
  String get channelDetailsSearchSortRelevance => 'Les plus pertinents';

  @override
  String get channelDetailsSearchSortNewestDescription =>
      'Afficher les messages les plus récents en premier';

  @override
  String get channelDetailsSearchSortOldestDescription =>
      'Afficher les messages les plus anciens en premier';

  @override
  String get channelDetailsSearchSortRelevanceDescription =>
      'Afficher les messages les plus pertinents en premier';

  @override
  String get channelDetailsSearchContentImage => 'Envoi d’image';

  @override
  String get channelDetailsSearchContentVideo => 'Envoi de vidéo';

  @override
  String get channelDetailsSearchContentAudio => 'Envoi de fichier audio';

  @override
  String get channelDetailsSearchContentFile => 'Envoi de fichier';

  @override
  String get channelDetailsSearchContentLink => 'Lien';

  @override
  String get channelDetailsSearchContentEmbed =>
      'Aperçu du lien ou contenu intégré';

  @override
  String get channelDetailsSearchContentSticker => 'Sticker';

  @override
  String get channelDetailsSearchContentImageDescription =>
      'Fichiers image importés uniquement';

  @override
  String get channelDetailsSearchContentVideoDescription =>
      'Uniquement les fichiers vidéo importés';

  @override
  String get channelDetailsSearchContentAudioDescription =>
      'Fichiers audio importés uniquement';

  @override
  String get channelDetailsSearchContentFileDescription =>
      'Toute pièce jointe envoyée';

  @override
  String get channelDetailsSearchContentLinkDescription =>
      'URL saisie dans le message';

  @override
  String get channelDetailsSearchContentEmbedDescription =>
      'Aperçus générés et contenus intégrés enrichis, hors fichiers envoyés';

  @override
  String get channelDetailsSearchContentStickerDescription =>
      'Sticker joint au message';

  @override
  String channelDetailsSearchContentTypesCount(int count) {
    return '$count types';
  }

  @override
  String get personalNotesTitle => 'Notes personnelles';

  @override
  String get personalNotesSubtitle =>
      'Votre espace privé pour vos pensées et rappels';

  @override
  String groupDmWelcome(String displayName) {
    return 'Bienvenue sur $displayName. Ajoutez des amis pour lancer la conversation.';
  }

  @override
  String get groupDmWelcomeEditGroup => 'Modifier le groupe';

  @override
  String get groupDmWelcomeAddFriends => 'Ajouter des amis au groupe';

  @override
  String get dmGroupInvites => 'Invitations';

  @override
  String get groupDmEditTitle => 'Modifier le groupe';

  @override
  String get groupDmGroupName => 'Nom du groupe';

  @override
  String get groupDmMyGroup => 'Mon groupe';

  @override
  String get groupDmGroupNameMaxLength =>
      'Le nom du groupe ne doit pas dépasser 100 caractères';

  @override
  String get groupDmGroupIcon => 'Icône du groupe';

  @override
  String get groupDmUploadIcon => 'Importer une icône';

  @override
  String get groupDmChangeIcon => 'Changer l\'icône';

  @override
  String get groupDmRemoveIcon => 'Supprimer l\'icône';

  @override
  String get groupDmUpdated => 'Groupe mis à jour';

  @override
  String get groupDmUpdateFailed =>
      'Impossible de mettre à jour le groupe. Réessayez.';

  @override
  String get groupDmAnimatedIconNotSupported =>
      'Les icônes animées ne sont pas prises en charge. Utilisez une image statique.';

  @override
  String get groupDmAnimatedIconNotSupportedTitle =>
      'Les icônes animées ne sont pas prises en charge';

  @override
  String get groupDmIconFileTooLargeTitle =>
      'Le fichier de l’icône est trop volumineux';

  @override
  String groupDmIconFileTooLargeBody(String maxSize) {
    return 'L\'icône est trop volumineuse. Choisissez un fichier de moins de $maxSize.';
  }

  @override
  String get groupDmUnsupportedIconFormat =>
      'Format d’icône non pris en charge';

  @override
  String get groupDmUnsupportedIconFormatBody =>
      'Type de fichier non pris en charge.';

  @override
  String get groupDmInvalidImage => 'Image non valide';

  @override
  String get groupDmInvalidImageBody =>
      'Cette image n\'est pas valide. Veuillez en essayer une autre.';

  @override
  String get groupDmAddFriends => 'Ajouter';

  @override
  String get groupDmOrSendInvite => 'ou envoyer une invitation à un ami :';

  @override
  String get groupDmGenerateInviteLink => 'Générer un lien d\'invitation';

  @override
  String get groupDmCreateInvite => 'Créer';

  @override
  String get groupDmInviteExpires24Hours =>
      'Votre invitation expire dans 24 heures';

  @override
  String get groupDmAddFriendFailed =>
      'Impossible d’ajouter cet ami au groupe. Veuillez réessayer.';

  @override
  String get groupDmGroupFull =>
      'Ce groupe est plein. Retirez un membre avant d’ajouter d’autres personnes.';

  @override
  String get groupDmRateLimited =>
      'Vous allez trop vite. Patientez un instant et réessayez.';

  @override
  String get groupDmCreateInviteFailedBody =>
      'Impossible de générer un lien d’invitation. Veuillez réessayer.';

  @override
  String get guildNavbarCreateInviteFailed =>
      'Impossible de créer un lien d\'invitation. Veuillez réessayer.';

  @override
  String get guildNavbarCreateInviteMissingPermissions =>
      'Vous n’avez pas la permission de créer une invitation dans ce canal.';

  @override
  String get guildNavbarCreateInviteMaxInvites =>
      'Cette communauté a atteint sa limite d\'invitations.';

  @override
  String get groupDmCopyInviteFailed =>
      'Échec de la copie du lien d\'invitation';

  @override
  String get groupDmInvitesOwnerOnly =>
      'Seul le propriétaire du groupe peut gérer les invitations.';

  @override
  String get groupDmNoInvitesCreated => 'Aucune invitation créée';

  @override
  String get groupDmLoadingInvites => 'Chargement des invitations...';

  @override
  String get groupDmInvitesLoadFailed =>
      'Échec du chargement des invitations. Veuillez réessayer.';

  @override
  String get groupDmInvitesRevokeConfirm =>
      'Révoquer cette invitation ? Cette action est irréversible.';

  @override
  String get groupDmInviteRevoked => 'Invitation révoquée';

  @override
  String get groupDmRemoveFromGroup => 'Retirer du groupe';

  @override
  String groupDmRemoveFromGroupConfirm(String userName) {
    return 'Retirer $userName du groupe ?';
  }

  @override
  String get groupDmRemoveFromGroupAction => 'Retirer';

  @override
  String get groupDmRemovedFromGroup => 'Retiré du groupe';

  @override
  String groupDmRemoveFromGroupFailed(String userName) {
    return '$userName fait toujours partie du groupe. Réessayez dans un instant.';
  }

  @override
  String groupDmInviteCreatedByExpires(String name, String time) {
    return 'Créé par $name. Expire dans $time.';
  }

  @override
  String channelWelcomeDescription(String channelName) {
    return 'Ceci est le début de $channelName.';
  }

  @override
  String get personalNotesComposerHint => 'Envoyez-vous un message';

  @override
  String channelComposerHint(String channelName) {
    return 'Envoyer un message dans #$channelName';
  }

  @override
  String dmComposerHint(String recipientName) {
    return 'Envoyer un message à @$recipientName';
  }

  @override
  String groupDmNamedComposerHint(String groupName) {
    return 'Envoyer un message à $groupName';
  }

  @override
  String get groupDmComposerHint => 'Groupe de messages';

  @override
  String get composerHint => 'Message';

  @override
  String get composerOpenExpressionPicker =>
      'Ouvrir le sélecteur d\'expressions';

  @override
  String get composerShowKeyboard => 'Afficher le clavier';

  @override
  String get composerCloseAttachmentPanel =>
      'Fermer le sélecteur de pièces jointes';

  @override
  String get composerSendMessage => 'Envoyer le message';

  @override
  String get chatAttachmentPanelPhotos => 'Photos';

  @override
  String get chatAttachmentPanelFiles => 'Fichiers';

  @override
  String get chatAttachmentLibraryPermissionTitle =>
      'Accès à la photothèque requis';

  @override
  String get chatAttachmentLibraryPermissionBody =>
      'Autoriser l’accès à la photothèque pour parcourir et joindre des photos et vidéos récentes.';

  @override
  String get chatAttachmentLibraryPermissionSettings => 'Ouvrir les réglages';

  @override
  String get chatAttachmentLibraryLimitedBody =>
      'Seuls les photos et vidéos que vous avez choisi de partager s\'affichent ici.';

  @override
  String get chatAttachmentLibraryLimitedManage => 'Gérer';

  @override
  String messageAccessibilityLabel(String author, String summary) {
    return '$author, $summary';
  }

  @override
  String get messageAccessibilitySendingSuffix => ', en cours d\'envoi';

  @override
  String get messageAccessibilityFailedSuffix => ', échec de l\'envoi';

  @override
  String get messageAccessibilityAttachmentSummary => 'une pièce jointe';

  @override
  String messageAccessibilityAttachmentsSummary(int count) {
    return '$count pièces jointes';
  }

  @override
  String get messageAccessibilityImageSummary => 'une image';

  @override
  String get messageAccessibilityVideoSummary => 'une vidéo';

  @override
  String get messageAccessibilityAudioSummary => 'un fichier audio';

  @override
  String messageAccessibilityStickerSummary(String name) {
    return 'autocollant $name';
  }

  @override
  String messageAccessibilityFileSummary(String filename) {
    return 'fichier $filename';
  }

  @override
  String get messageAccessibilitySpoilerAttachmentSummary =>
      'une pièce jointe masquée';

  @override
  String get messageAccessibilityEmbedSummary => 'un embed';

  @override
  String get messageAccessibilityEmptySummary => 'un message';

  @override
  String get personalNotesPrivateSpace => 'Votre espace privé';

  @override
  String get purgePersonalNotes => 'Purger les notes personnelles';

  @override
  String get purgePersonalNotesConfirmDescription =>
      'Cela supprimera définitivement tous les messages et pièces jointes de vos notes personnelles. Cette action est irréversible.';

  @override
  String get purgePersonalNotesConfirmButton => 'Purger';

  @override
  String purgePersonalNotesSuccess(int count) {
    return '$count message(s) supprimé(s) des notes personnelles';
  }

  @override
  String get purgePersonalNotesAlreadyEmpty =>
      'Les notes personnelles étaient déjà vides';

  @override
  String get purgePersonalNotesFailed =>
      'Impossible de vider les notes personnelles';

  @override
  String get userSettingsGroupYourAccount => 'Votre compte';

  @override
  String get userSettingsGroupBilling => 'Facturation';

  @override
  String get userSettingsGroupApplication => 'Application';

  @override
  String get userSettingsGroupDeveloper => 'Développeur';

  @override
  String get userSettingsGroupStaffOnly => 'Réservé au staff';

  @override
  String get userSettingsSearchPlaceholder => 'Rechercher dans les réglages...';

  @override
  String get userSettingsSearchClear => 'Effacer la recherche';

  @override
  String get userSettingsSearchNoResults => 'Aucun paramètre trouvé';

  @override
  String get userSettingsCopyLinkToSection => 'Copier le lien vers la section';

  @override
  String get userSettingsCopyLinkToPage => 'Copier le lien vers la page';

  @override
  String userSettingsJumpLinkPremiumPage(String productName) {
    return 'Page $productName';
  }

  @override
  String get userSettingsNavProfile => 'Profil';

  @override
  String get userSettingsNavSecurityLogin => 'Sécurité et connexion';

  @override
  String get userSettingsNavFluxerPlutonium => 'OpenPak Plutonium';

  @override
  String get userSettingsNavGiftsAndCodes => 'Cadeaux';

  @override
  String get giftSettingsClaimAccountTitle => 'Finalisez votre inscription';

  @override
  String get giftSettingsClaimAccountDescription =>
      'Réclamez votre compte pour échanger ou gérer les codes cadeaux Plutonium.';

  @override
  String get giftSettingsRedeemTitle => 'Utiliser un cadeau';

  @override
  String get giftSettingsRedeemDescription =>
      'Entrez un code cadeau pour obtenir du Plutonium pour votre compte.';

  @override
  String get giftSettingsRedeemPlaceholder => 'Saisir le code cadeau…';

  @override
  String get giftSettingsRedeemButton => 'Utiliser';

  @override
  String get giftSettingsRedeemSuccess =>
      'Cadeau reçu avec succès. Profitez de votre Plutonium.';

  @override
  String get giftSettingsPurchasedTitle => 'Cadeaux achetés';

  @override
  String get giftSettingsPurchasedDescription =>
      'Gérez vos codes Plutonium offerts achetés. Partagez l\'URL du cadeau avec une personne spéciale ou utilisez-le vous-même !';

  @override
  String get giftSettingsEmptyTitle => 'Pas encore de cadeaux';

  @override
  String get giftSettingsEmptyDescription =>
      'Achetez un cadeau Plutonium dans l\'onglet Plutonium à partager avec vos amis.';

  @override
  String get giftSettingsGoToPlutonium => 'Aller à Plutonium';

  @override
  String get giftSettingsLoadFailedTitle =>
      'Échec du chargement de l\'inventaire de cadeaux';

  @override
  String get giftSettingsLoadFailedDescription => 'Réessayez plus tard.';

  @override
  String get giftSettingsTryAgain => 'Réessayer';

  @override
  String get giftSettingsGiftUrl => 'URL du cadeau';

  @override
  String get giftSettingsCopy => 'Copier';

  @override
  String get giftSettingsCopied => 'Copié';

  @override
  String giftSettingsPurchasedDate(String date) {
    return 'Acheté le $date';
  }

  @override
  String giftSettingsRedeemedDate(String date) {
    return 'Offert le $date';
  }

  @override
  String giftSettingsRedeemedBy(String name) {
    return 'Utilisé par $name';
  }

  @override
  String get giftSettingsAlreadyRedeemed => 'Ce cadeau a été utilisé';

  @override
  String get giftSettingsRedeemForYourself => 'Utiliser pour soi';

  @override
  String get giftSettingsShareWithFriend => 'Partager avec un ami';

  @override
  String get giftLinkExpiredMessage => 'Ce lien cadeau a expiré.';

  @override
  String get giftForSomeoneElse =>
      'Ce cadeau est destiné à quelqu\'un d\'autre.';

  @override
  String giftCommunityMembersOnly(String communityName) {
    return 'Seuls les membres de $communityName peuvent réclamer ce cadeau.';
  }

  @override
  String get giftCommunityMembersOnlyUnknown =>
      'Seuls les membres de la communauté à laquelle ce cadeau est destiné peuvent le réclamer.';

  @override
  String giftNonPremiumOnlyMessage(String productName) {
    return 'Ce cadeau est réservé aux personnes qui n\'ont pas encore $productName.';
  }

  @override
  String giftForUser(String name) {
    return 'Pour $name';
  }

  @override
  String giftForCommunityMembers(String communityName) {
    return 'Pour les membres de $communityName';
  }

  @override
  String get giftForAnyone => 'Toute personne disposant du lien';

  @override
  String giftOnlyWithoutPremium(String productName) {
    return 'Uniquement les personnes sans $productName';
  }

  @override
  String get giftBusy =>
      'Quelqu\'un est en train de réclamer ce cadeau. Réessayez dans un instant.';

  @override
  String get giftUpdateFailedTitle => 'Impossible de modifier le cadeau';

  @override
  String get giftUpdateFailedMessage => 'Réessayez dans un instant.';

  @override
  String get giftManage => 'Gérer le cadeau';

  @override
  String giftLinkExpiresInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Le lien expire dans $count minutes',
      one: 'Le lien expire dans 1 minute',
    );
    return '$_temp0';
  }

  @override
  String giftLinkExpiresInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Le lien expire dans $count heures',
      one: 'Le lien expire dans 1 heure',
    );
    return '$_temp0';
  }

  @override
  String giftLinkExpiresInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Le lien expire dans $count jours',
      one: 'Le lien expire dans 1 jour',
    );
    return '$_temp0';
  }

  @override
  String get giftLinkExpiredShort => 'Lien expiré';

  @override
  String get giftNewLinkMade =>
      'Nouveau lien créé. L\'ancien lien ne fonctionne plus.';

  @override
  String giftLengthDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours',
      one: '1 jour',
    );
    return '$_temp0';
  }

  @override
  String giftLengthWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count semaines',
      one: '1 semaine',
    );
    return '$_temp0';
  }

  @override
  String giftLengthMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mois',
      one: '1 mois',
    );
    return '$_temp0';
  }

  @override
  String giftLengthYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ans',
      one: '1 an',
    );
    return '$_temp0';
  }

  @override
  String get giftInventoryReadyTitle => 'Prêts à envoyer';

  @override
  String get giftInventoryReadyDescription =>
      'Personne ne peut les réclamer tant que vous ne les avez pas envoyés.';

  @override
  String giftInventoryReadyCount(int count) {
    return '$count prêts';
  }

  @override
  String giftInventoryReadyMenuTitle(String length, int count) {
    return '$length, $count prêts';
  }

  @override
  String giftInventorySentMenuTitleForUser(String length, String name) {
    return '$length pour $name';
  }

  @override
  String giftInventorySentMenuTitleForCommunity(
    String length,
    String communityName,
  ) {
    return '$length pour les membres de $communityName';
  }

  @override
  String giftInventorySentMenuTitleForAnyone(String length) {
    return '$length, toute personne disposant du lien';
  }

  @override
  String get giftInventorySendOne => 'En envoyer un';

  @override
  String get giftInventorySendSeveral => 'En envoyer plusieurs';

  @override
  String get giftInventoryCopyLinks => 'Copier les liens';

  @override
  String get giftInventoryDownloadLinks => 'Télécharger les liens';

  @override
  String get giftInventoryLinksSaved => 'Liens cadeaux enregistrés';

  @override
  String get giftInventoryMoreActions => 'Plus d\'actions';

  @override
  String get giftInventoryRedeemOneForYourself =>
      'En utiliser un pour vous-même';

  @override
  String get giftInventoryRedeemConfirmTitle =>
      'Utiliser ce cadeau pour vous-même ?';

  @override
  String giftInventoryRedeemConfirmBody(String duration) {
    return 'Cela ajoute $duration à votre compte et vous ne pourrez plus l\'envoyer à personne par la suite.';
  }

  @override
  String get giftInventorySentTitle => 'Envoyés';

  @override
  String get giftInventoryClaimedTitle => 'Réclamés';

  @override
  String get giftInventoryClaimedDescription =>
      'Cadeaux réclamés au cours des 7 derniers jours.';

  @override
  String giftInventoryClaimedBy(String name, String date) {
    return 'Réclamé par $name le $date';
  }

  @override
  String giftInventoryClaimedOn(String date) {
    return 'Réclamé le $date';
  }

  @override
  String get giftInventoryCopyLink => 'Copier le lien';

  @override
  String get giftInventoryEdit => 'Modifier';

  @override
  String get giftInventoryNewLink => 'Nouveau lien';

  @override
  String get giftInventoryStopLink => 'Désactiver le lien';

  @override
  String get giftInventoryLinkStopped =>
      'Lien désactivé. Le cadeau est de nouveau prêt à être envoyé.';

  @override
  String get giftInventoryCantBeClaimed =>
      'Impossible à réclamer pour le moment. Modifiez-le pour choisir quelqu\'un d\'autre.';

  @override
  String get giftInventoryLinkCopied => 'Lien cadeau copié';

  @override
  String get giftSendTitle => 'Envoyer un cadeau';

  @override
  String giftSendDurationTitle(String duration) {
    return 'Envoyer $duration';
  }

  @override
  String get giftEditTitle => 'Modifier le cadeau';

  @override
  String get giftSendGiftField => 'Cadeau';

  @override
  String giftSendReadyOption(String duration, int count) {
    return '$duration, $count prêts';
  }

  @override
  String get giftSendWhoCanClaim => 'Qui peut le réclamer';

  @override
  String get giftSendSpecificPerson => 'Une personne précise';

  @override
  String get giftSendCommunityMembers => 'Les membres d\'une communauté';

  @override
  String get giftSendPersonField => 'Personne';

  @override
  String get giftSendChoosePerson => 'Choisir une personne';

  @override
  String get giftSendSearchPeople => 'Rechercher des personnes';

  @override
  String get giftSendNoPeople => 'Aucune personne trouvée';

  @override
  String get giftSendCommunityField => 'Communauté';

  @override
  String get giftSendChooseCommunity => 'Choisir une communauté';

  @override
  String get giftSendAnyoneNote =>
      'Toute personne qui voit le lien peut le réclamer, même à l\'aide d\'un script.';

  @override
  String get giftSendLinkExpires => 'Expiration du lien';

  @override
  String get giftSendKeepCurrent => 'Conserver l\'actuelle';

  @override
  String get giftSendNever => 'Jamais';

  @override
  String get giftSendOneHour => '1 heure';

  @override
  String get giftSendOneDay => '1 jour';

  @override
  String get giftSendSevenDays => '7 jours';

  @override
  String get giftSendThirtyDays => '30 jours';

  @override
  String giftSendPostInChannel(String channelName) {
    return 'Publier dans #$channelName';
  }

  @override
  String get giftSendSend => 'Envoyer';

  @override
  String get giftSendAsDm => 'Envoyer en MP';

  @override
  String get giftSendAnother => 'En envoyer un autre';

  @override
  String get giftSendBuyMore => 'En acheter plus';

  @override
  String get giftSendBuyGift => 'Acheter un cadeau';

  @override
  String get giftSendNoGiftsReady =>
      'Vous n\'avez aucun cadeau prêt à être envoyé.';

  @override
  String get giftSendSentTitle => 'Cadeau envoyé';

  @override
  String get giftSendLinkCopiedTitle => 'Lien cadeau copié';

  @override
  String get giftSendLinkReadyTitle => 'Lien cadeau prêt';

  @override
  String get giftSendNotDelivered =>
      'Le lien cadeau est prêt, mais il n\'a pas pu être envoyé. Copiez-le et envoyez-le vous-même.';

  @override
  String get giftSendCopy => 'Copier';

  @override
  String get giftSendUpdated => 'Cadeau mis à jour';

  @override
  String get giftSendSave => 'Enregistrer';

  @override
  String get giftSendCancel => 'Annuler';

  @override
  String get giftSendDone => 'Terminé';

  @override
  String get giftSendHowMany => 'Combien';

  @override
  String giftSendMakeLinks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Créer $count liens',
      one: 'Créer 1 lien',
    );
    return '$_temp0';
  }

  @override
  String giftSendLinksReadyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count liens prêts',
      one: '1 lien prêt',
    );
    return '$_temp0';
  }

  @override
  String giftSendFewerReady(int requested) {
    String _temp0 = intl.Intl.pluralLogic(
      requested,
      locale: localeName,
      other: 'Vous avez choisi $requested cadeaux, mais moins étaient prêts.',
      one:
          'Vous avez choisi 1 cadeau, mais il n\'y en avait pas assez de prêts.',
    );
    return '$_temp0';
  }

  @override
  String get giftSendDownload => 'Télécharger';

  @override
  String get giftSendPostFailedTitle => 'Impossible de publier le cadeau';

  @override
  String get giftSendPostFailedMessage => 'Réessayez dans un instant.';

  @override
  String get giftQuantityLabel => 'Combien';

  @override
  String get giftQuantityDecrease => 'Un cadeau de moins';

  @override
  String get giftQuantityIncrease => 'Un cadeau de plus';

  @override
  String giftPurchaseTitle(String productName) {
    return 'Offrir $productName';
  }

  @override
  String get giftPurchaseLength => 'Durée du cadeau';

  @override
  String get giftPurchaseOneYear => '1 an';

  @override
  String get giftPurchaseSixMonths => '6 mois';

  @override
  String get giftPurchaseOneMonth => '1 mois';

  @override
  String giftPurchaseSavePercent(int percent) {
    return 'Économisez $percent %';
  }

  @override
  String giftPurchaseBuyGifts(int count, String total) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Acheter $count cadeaux pour $total',
      one: 'Acheter 1 cadeau pour $total',
    );
    return '$_temp0';
  }

  @override
  String get giftPurchaseUnavailable =>
      'Les cadeaux ne sont pas disponibles pour le moment.';

  @override
  String giftChatSendToPerson(int count, String length, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Envoyer vos $count cadeaux à $name ?',
      one: 'Envoyer votre cadeau de $length à $name ?',
    );
    return '$_temp0';
  }

  @override
  String giftChatSendHere(int count, String length) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Envoyer vos $count cadeaux ici ?',
      one: 'Envoyer votre cadeau de $length ici ?',
    );
    return '$_temp0';
  }

  @override
  String get giftChatSend => 'Envoyer';

  @override
  String get giftChatNotNow => 'Pas maintenant';

  @override
  String get giftCsvLength => 'Durée';

  @override
  String get giftCsvLink => 'Lien';

  @override
  String get giftCsvRules => 'Qui peut le réclamer';

  @override
  String get giftCsvExpires => 'Expiration du lien';

  @override
  String get giftCsvStatus => 'Statut';

  @override
  String get giftCsvNotClaimed => 'Pas encore réclamé';

  @override
  String get giftCsvClaimed => 'Réclamé';

  @override
  String get giftCsvReady => 'Prêt à envoyer';

  @override
  String get giftCsvNever => 'Jamais';

  @override
  String get premiumMonthly => 'Mensuel';

  @override
  String get premiumYearly => 'Annuel';

  @override
  String get premiumBuyGift => 'Offrir';

  @override
  String get premiumScrollPrompt =>
      'Faites défiler vers le bas pour voir tous les avantages inclus avec Plutonium';

  @override
  String get premiumFreeVsPlutonium => 'Gratuit ou Plutonium';

  @override
  String get premiumFreeColumn => 'Gratuit';

  @override
  String get premiumGiftBannerOne =>
      'Vous avez un nouveau code cadeau qui vous attend !';

  @override
  String premiumGiftBannerMany(int count) {
    return 'Vous avez $count nouveaux codes cadeaux qui vous attendent !';
  }

  @override
  String get premiumViewGifts => 'Voir les cadeaux';

  @override
  String get premiumReadyToUpgrade => 'Prêt à passer à la version supérieure ?';

  @override
  String get premiumReadyToBuyGift => 'Prêt(e) à offrir un cadeau ?';

  @override
  String get premiumManageSubscription => 'Gérer l\'abonnement';

  @override
  String get premiumRedeemGiftCode => 'Utiliser un code cadeau';

  @override
  String get premiumGiftBadge => 'Cadeau';

  @override
  String get premiumCancelSubscriptionTitle => 'Résilier l’abonnement ?';

  @override
  String get premiumCancelSubscriptionBody =>
      'Vous conservez vos avantages jusqu’à la date de votre prochain renouvellement, puis vous disposez d’une période de grâce de 3 jours pour vous réabonner et conserver votre historique d’abonné.';

  @override
  String get premiumCancelSubscriptionConfirm => 'Résilier l’abonnement';

  @override
  String get premiumPurchaseHistoryTitle => 'Historique des achats';

  @override
  String get premiumPurchaseHistoryDescription =>
      'Vos factures récentes. Pour modifier le mode de paiement de votre abonnement, ajoutez-en un ou choisissez-en un dans le portail de facturation et définissez-le comme mode de paiement par défaut.';

  @override
  String get premiumManagePaymentMethods => 'Gérer les modes de paiement';

  @override
  String get premiumSelfServeRefundButton => 'Rembourser le dernier achat';

  @override
  String premiumDisclaimerAgreement(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'En effectuant un achat, vous acceptez les <terms>Conditions d\'utilisation</terms> et la <privacy>Politique de confidentialité</privacy>.',
      'terms':
          'En effectuant un achat, vous acceptez les <terms>Conditions d\'utilisation</terms>.',
      'other':
          'En effectuant un achat, vous acceptez la <privacy>Politique de confidentialité</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String premiumDisclaimerAgreementPast(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          'En effectuant cet achat, vous avez accepté les <terms>Conditions d\'utilisation</terms> et la <privacy>Politique de confidentialité</privacy>.',
      'terms':
          'En effectuant cet achat, vous avez accepté les <terms>Conditions d\'utilisation</terms>.',
      'other':
          'En effectuant cet achat, vous avez accepté la <privacy>Politique de confidentialité</privacy>.',
    });
    return '$_temp0';
  }

  @override
  String instanceLegalLinksList(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          '<terms>Conditions d\'utilisation</terms> et <privacy>Politique de confidentialité</privacy>',
      'terms': '<terms>Conditions d\'utilisation</terms>',
      'other': '<privacy>Politique de confidentialité</privacy>',
    });
    return '$_temp0';
  }

  @override
  String premiumActiveUntil(String date) {
    return 'Actif jusqu\'au $date';
  }

  @override
  String get premiumSubscriptionCanceling => 'Résiliation programmée';

  @override
  String premiumCancelsOn(String date) {
    return 'Annulation le $date. Les avantages restent actifs jusqu\'à cette date.';
  }

  @override
  String get premiumReactivateSubscription => 'Réactiver';

  @override
  String premiumGiftedUntil(String date) {
    return 'Offert jusqu\'au $date. Ne se renouvelle pas automatiquement.';
  }

  @override
  String get premiumGiftGraceEnded =>
      'Votre temps offert est terminé. Abonnez-vous pour conserver Plutonium.';

  @override
  String get premiumGiftTimeAddedAfterSubscription =>
      'Vous serez facturé maintenant. Votre temps cadeau restant sera ajouté après votre période payante, ainsi rien ne sera perdu.';

  @override
  String get premiumComparisonFeatureColumn => 'Fonctionnalité';

  @override
  String get premiumDisclaimerRefund =>
      'Les remboursements en libre-service sont disponibles dans les 3 jours suivant le paiement, une fois tous les 30 jours. Le remboursement d’un abonnement entraîne sa résiliation. Les acheteurs de l’UE et de l’EEE renoncent au droit de rétractation de 14 jours lors du paiement pour accéder immédiatement au contenu. Utilisez le bouton de remboursement dans l’application plutôt qu’une rétrofacturation. Les rétrofacturations peuvent entraîner des restrictions permanentes sur votre compte. Stripe traite les paiements en toute sécurité. Nous ne voyons jamais votre numéro de carte complet.';

  @override
  String get premiumTermsOfService => 'Conditions d\'utilisation';

  @override
  String get premiumPrivacyPolicy => 'Politique de confidentialité';

  @override
  String get premiumCheckoutStartFailedTitle =>
      'Impossible de démarrer le paiement';

  @override
  String get premiumCheckoutStartFailedBody =>
      'Un problème est survenu lors du démarrage du paiement. Veuillez réessayer dans un instant.';

  @override
  String get premiumPlanUnavailable =>
      'Ce forfait n\'est pas disponible. Contactez l\'assistance.';

  @override
  String get premiumPlanUnavailableSelfHosted =>
      'Ce forfait n\'est pas disponible. Contactez les administrateurs de cette instance.';

  @override
  String premiumDistributionPriceNote(String percent) {
    return 'Les prix de cette version de l\'application sont un peu plus élevés, car $percent de chaque paiement servent à couvrir les frais de sa distribution.';
  }

  @override
  String get premiumCompletePaymentTitle => 'Finaliser le paiement';

  @override
  String get premiumCompletePaymentBody =>
      'Vous êtes maintenant redirigé vers Stripe pour finaliser le paiement. Revenez sur OpenPak une fois que vous aurez terminé.';

  @override
  String get premiumChoosePaymentMethodTitle => 'Choisir le mode de paiement';

  @override
  String get premiumPixPaymentPromptDescription =>
      'Payez avec Pix automatique pour autoriser les frais récurrents directement depuis votre banque brésilienne. Ou choisissez d\'utiliser une carte pour saisir une carte de crédit sur l\'écran suivant de Stripe.';

  @override
  String get premiumUsePix => 'Utiliser Pix';

  @override
  String get premiumUpiPaymentPromptDescription =>
      'Payez avec UPI pour configurer un e-mandat conforme à la RBI depuis votre banque indienne. Ou choisissez d\'utiliser une carte pour saisir une carte de crédit sur l\'écran suivant de Stripe.';

  @override
  String get premiumUseUpi => 'Utiliser UPI';

  @override
  String get premiumUseCard => 'Utiliser une carte';

  @override
  String get premiumCustomerPortalOpenFailedTitle =>
      'Impossible d\'ouvrir le portail de facturation';

  @override
  String get premiumCustomerPortalOpenFailedBody =>
      'Un problème est survenu lors de l\'ouverture du portail de facturation. Veuillez réessayer dans un instant.';

  @override
  String get premiumAlreadyVisionaryTitle => 'Vous êtes déjà membre Visionary';

  @override
  String get premiumAlreadyVisionaryBody =>
      'Visionary inclut déjà un accès permanent, un abonnement récurrent n\'est donc pas nécessaire. Vous pouvez toujours acheter des cadeaux pour d\'autres personnes.';

  @override
  String get premiumExistingSubscriptionTitle => 'Abonnement déjà existant';

  @override
  String get premiumExistingSubscriptionBody =>
      'Nous avons trouvé un abonnement OpenPak Plutonium existant pour ce compte. Gérez-le dans le portail de facturation sécurisé pour mettre à jour les détails de paiement ou vérifier le statut du renouvellement. Si vous venez de payer, attendez une minute et rouvrez cette page.';

  @override
  String get premiumPurchasesDisabledTitle => 'Achats indisponibles';

  @override
  String premiumPurchasesDisabledBody(String supportEmail) {
    return 'Les achats sont désactivés pour ce compte. Contactez $supportEmail si cela vous semble incorrect.';
  }

  @override
  String get premiumPurchasesDisabledBodySelfHosted =>
      'Les achats sont désactivés pour ce compte. Contactez les administrateurs de cette instance si cela vous semble incorrect.';

  @override
  String get premiumClaimAccountToPurchase =>
      'Réclamez votre compte pour acheter OpenPak Plutonium.';

  @override
  String get premiumVerifyEmailToPurchase =>
      'Vous devez vérifier votre e-mail avant de pouvoir acheter OpenPak Plutonium.';

  @override
  String get premiumPerkCommunities => 'Communautés';

  @override
  String get premiumPerkMessageCharacterLimit =>
      'Limite de caractères des messages';

  @override
  String get premiumPerkBookmarkedMessages => 'Messages enregistrés';

  @override
  String get premiumPerkFileUploadSize => 'Taille de l\'envoi de fichiers';

  @override
  String get premiumPerkUseAnimatedEmojis => 'Utiliser les emojis animés';

  @override
  String get premiumPerkVideoQuality => 'Qualité vidéo';

  @override
  String get premiumPerkAnimatedAvatarsBanners =>
      'Avatars animés et bannières de profil';

  @override
  String get premiumPerkEarlyAccess =>
      'Accès anticipé aux nouvelles fonctionnalités';

  @override
  String get premiumPerkVideoQualityRestricted => '720p/30fps';

  @override
  String get premiumPerkVideoQualityStock => 'Jusqu’à 4K à 60 FPS';

  @override
  String storePlutoniumPriceLine(String monthly, String yearly) {
    return '$monthly ou $yearly';
  }

  @override
  String get storePlutoniumPriceOr => 'ou';

  @override
  String get storePlutoniumManageHeading => 'Votre abonnement';

  @override
  String get storePlutoniumCompareProfile =>
      'Un profil distinct pour chaque communauté';

  @override
  String get storePlutoniumCompareBadge => 'Badge d\'abonné sur votre profil';

  @override
  String get storePlutoniumCompareBackgrounds =>
      'Arrière-plans d\'appel vidéo que vous pouvez enregistrer';

  @override
  String get storePlutoniumCompareCommunities =>
      'Communautés que vous pouvez rejoindre';

  @override
  String get storePlutoniumCompareCharacters =>
      'Caractères dans un seul message';

  @override
  String get storePlutoniumCompareBookmarks =>
      'Messages que vous pouvez enregistrer';

  @override
  String get storePlutoniumCompareUpload =>
      'Taille maximale des fichiers que vous pouvez envoyer';

  @override
  String get storePlutoniumCompareSavedMedia =>
      'Éléments multimédias que vous pouvez enregistrer pour plus tard';

  @override
  String get storePlutoniumCompareAnimatedEmoji =>
      'Utiliser des emojis animés dans les messages';

  @override
  String get storePlutoniumCompareCustomEmoji =>
      'Utiliser des emojis et des autocollants personnalisés dans n’importe quelle communauté';

  @override
  String get storePlutoniumCompareAvatar =>
      'Avatar et bannière de profil animés';

  @override
  String get storePlutoniumCompareThemes =>
      'Thèmes personnalisés pour l’application';

  @override
  String get premiumPageTagFootnoteTags =>
      'Vous ne pouvez choisir un tag que si personne d\'autre portant le même nom d\'utilisateur ne l\'utilise déjà. Les noms d\'utilisateur ne distinguent pas les majuscules des minuscules : Mina#4821 et mina#4821 sont donc considérés comme identiques.';

  @override
  String premiumPageTagFootnoteVisionary(String productName) {
    return 'Le tag #0000 est réservé aux membres $productName Visionary.';
  }

  @override
  String get storePlutoniumLearnVisionary => 'En savoir plus sur Visionary.';

  @override
  String premiumPageSummaryLead(String productName) {
    return 'Votre abonnement finance $productName et débloque';
  }

  @override
  String premiumPageSummaryFiles(String size) {
    return 'Téléversements jusqu\'à $size';
  }

  @override
  String premiumPageSummaryMessages(int count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Envoyer des messages jusqu\'à $countText caractères',
      one: 'Envoyer des messages jusqu\'à $countText caractère',
    );
    return '$_temp0';
  }

  @override
  String get storePlutoniumHighlightEmoji =>
      'Emojis et stickers personnalisés dans n’importe quelle discussion';

  @override
  String get storePlutoniumHighlightProfile =>
      'Profil animé, badge et numéro à 4 chiffres personnalisé';

  @override
  String get storePlutoniumHighlightCommunityProfile =>
      'Un profil distinct pour chaque communauté';

  @override
  String get storePlutoniumHighlightsMore => 'Et plus encore';

  @override
  String get storePlutoniumRenewsThroughPlay =>
      'Se renouvelle automatiquement via Google Play jusqu\'à votre annulation.';

  @override
  String get storePlutoniumRenewsThroughAppStore =>
      'Se renouvelle automatiquement via l’App Store jusqu’à votre annulation.';

  @override
  String get storePlutoniumAppleEula =>
      'Conditions d\'utilisation standard d\'Apple (EULA)';

  @override
  String get storePlutoniumRestorePurchases => 'Restaurer les achats';

  @override
  String get storePlutoniumRestoreDone =>
      'Votre abonnement Plutonium a été restauré.';

  @override
  String get storePlutoniumRestoreNothing =>
      'Aucun abonnement Plutonium à restaurer pour cet Apple Account.';

  @override
  String get storePlutoniumRestoreFailed =>
      'Impossible de restaurer les achats. Réessayez dans un instant.';

  @override
  String get storePlutoniumAlreadySubscribed =>
      'Vous avez déjà un abonnement OpenPak Plutonium.';

  @override
  String get storePlutoniumOwnedByOtherAccount =>
      'L\'Apple Account de cet appareil paie déjà Plutonium pour un autre compte OpenPak.';

  @override
  String get storePlutoniumClaimFailedTitle => 'Plutonium n\'a pas été ajouté';

  @override
  String get storePlutoniumClaimFailedBody =>
      'L\'App Store a confirmé votre achat, mais Plutonium n\'a pas pu être ajouté à ce compte. Touchez « Restaurer les achats » pour réessayer, ou contactez le support si le problème persiste.';

  @override
  String get storePlutoniumWaiting =>
      'Achat reçu. Plutonium s’affichera ici une fois activé.';

  @override
  String get storePlutoniumApprovalPending =>
      'Votre achat est en attente d\'approbation. Plutonium sera ajouté à votre compte une fois l\'achat approuvé.';

  @override
  String get storePlutoniumLoadFailed =>
      'Impossible de charger les offres Plutonium. Vérifiez votre connexion et réessayez.';

  @override
  String get storePlutoniumRetry => 'Réessayer';

  @override
  String premiumPageYearlyPrice(String price) {
    return '$price/an';
  }

  @override
  String premiumPageMonthlyPrice(String price) {
    return '$price/mois';
  }

  @override
  String premiumPagePriceSaving(int percent) {
    return 'Le paiement annuel coûte $percent % moins cher que le paiement mensuel.';
  }

  @override
  String premiumPagePlanSaving(int percent) {
    return 'Économisez $percent %';
  }

  @override
  String get premiumPageSubscribeYearly => 'S\'abonner à l\'année';

  @override
  String get premiumPageSubscribeMonthly => 'S\'abonner au mois';

  @override
  String get premiumPageRedeemGiftCode => 'Utiliser un code cadeau';

  @override
  String premiumPageGift(String premiumProductName) {
    return 'Offrir $premiumProductName';
  }

  @override
  String premiumPageHeroLead(String premiumProductName, String productName) {
    return '$premiumProductName est le principal moyen de soutenir $productName. En retour, vous bénéficiez de limites plus élevées et de quelques bonus sur votre compte.';
  }

  @override
  String premiumPagePremiumInfoLink(String premiumProductName) {
    return 'En savoir plus sur $premiumProductName';
  }

  @override
  String premiumPageMemberThanks(String premiumProductName) {
    return 'Vous êtes membre $premiumProductName. Merci de soutenir une plateforme de communication indépendante.';
  }

  @override
  String premiumPageMember(String premiumProductName) {
    return 'Vous êtes membre $premiumProductName.';
  }

  @override
  String premiumPageGiftedThanks(String premiumProductName, String date) {
    return 'Quelqu\'un vous a offert $premiumProductName. Vos avantages restent actifs jusqu\'au $date.';
  }

  @override
  String premiumPageLapsed(String premiumProductName) {
    return 'Vos avantages $premiumProductName ont pris fin. Réabonnez-vous pour les retrouver.';
  }

  @override
  String get premiumPageGrace =>
      'Nous n\'avons pas pu renouveler votre abonnement. Mettez à jour votre moyen de paiement pour conserver vos avantages.';

  @override
  String premiumPageGiftGrace(String premiumProductName) {
    return 'Votre période cadeau a pris fin. Abonnez-vous pour conserver $premiumProductName.';
  }

  @override
  String get premiumPageAboutCompany =>
      'OpenPak est créé par OpenPak Platform AB, une petite entreprise indépendante en Suède. Nous n\'avons aucun financement par capital-risque et n\'en accepterons pas. OpenPak est financé par les personnes qui l\'utilisent et choisissent de le soutenir.';

  @override
  String get premiumPageAboutFounderRole => 'Créateur d\'OpenPak';

  @override
  String premiumPageAboutLink(String productName, String premiumProductName) {
    return 'Pourquoi $productName propose $premiumProductName';
  }

  @override
  String premiumPageAddsTitle(String premiumProductName) {
    return 'Ce que $premiumProductName ajoute';
  }

  @override
  String premiumPageShowcaseStream(String resolution, String fps) {
    return 'Partage d\'écran jusqu\'en $resolution à $fps ips';
  }

  @override
  String premiumPageShowcaseStreamIos(String resolution, String fps) {
    return 'Partage d\'écran jusqu\'en $resolution à $fps ips dans l\'application de bureau';
  }

  @override
  String premiumPageShowcaseUpload(String size) {
    return 'Envoyer des fichiers jusqu\'à $size';
  }

  @override
  String premiumPageStreamBadge(String resolution, String fps) {
    return '$resolution $fps FPS';
  }

  @override
  String premiumPageVideoQualityValue(String resolution, String fps) {
    return '$resolution à $fps ips';
  }

  @override
  String get premiumPagePerkCustomTag =>
      'Choisissez le nombre à 4 chiffres après votre nom d\'utilisateur';

  @override
  String get premiumPagePerkScreenShare => 'Qualité du partage d\'écran';

  @override
  String get premiumPagePerkCamera => 'Qualité de la caméra';

  @override
  String get premiumPagePerkEntranceSound =>
      'Un son d\'entrée joué lorsque vous rejoignez un salon vocal';

  @override
  String get premiumPageTagFootnoteMarker =>
      'Note de bas de page sur les tags personnalisés';

  @override
  String get premiumPageFreeTitle => 'Gratuit pour tout le monde';

  @override
  String get premiumPageFreeAccountTitle => 'Votre compte';

  @override
  String get premiumPageFreeCommunityTitle => 'Chaque communauté';

  @override
  String premiumPageFreeCommunities(int count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rejoindre jusqu\'à $countText communautés',
      one: 'Rejoindre jusqu\'à $countText communauté',
    );
    return '$_temp0';
  }

  @override
  String premiumPageFreeMessageLength(int count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Messages jusqu\'à $countText caractères',
      one: 'Messages jusqu\'à $countText caractère',
    );
    return '$_temp0';
  }

  @override
  String get premiumPageFreeCalls => 'Appels vocaux, vidéo et partage d\'écran';

  @override
  String premiumPageFreeEmojis(int count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText emojis personnalisés',
      one: '$countText emoji personnalisé',
    );
    return '$_temp0';
  }

  @override
  String premiumPageFreeStickers(int count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText stickers',
      one: '$countText sticker',
    );
    return '$_temp0';
  }

  @override
  String get premiumPageFreeRoleIcons => 'Icônes de rôle';

  @override
  String get premiumPageFreeAnimatedIcon => 'Une icône et une bannière animées';

  @override
  String premiumPageFreeRoles(int count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText rôles',
      one: '$countText rôle',
    );
    return '$_temp0';
  }

  @override
  String premiumPageFreeChannels(int count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countText salons',
      one: '$countText salon',
    );
    return '$_temp0';
  }

  @override
  String premiumPageFreeNoBoosts(String premiumProductName) {
    return 'Il n\'y a pas de boosts. $premiumProductName modifie uniquement votre propre compte.';
  }

  @override
  String premiumPageSupportTitle(String productName) {
    return 'Autres façons de soutenir $productName';
  }

  @override
  String premiumPageSupportLead(String productName) {
    return 'Si l\'open source et l\'auto-hébergement sont ce qui compte le plus pour vous, l\'Operator Pass et les dons sont de bons moyens de soutenir $productName.';
  }

  @override
  String get premiumPageOperatorPassBody =>
      'Un achat unique accompagné d\'un certificat numéroté.';

  @override
  String get premiumPageDonateTitle => 'Faire un don';

  @override
  String get premiumPageDonateBody =>
      'Donnez le montant de votre choix, une fois, chaque mois ou chaque année.';

  @override
  String premiumPageClosing(String productName) {
    return 'Si vous choisissez de soutenir $productName, merci.';
  }

  @override
  String get premiumPageClosingGift =>
      'Votre temps cadeau restant est ajouté après votre période payée.';

  @override
  String get storePlutoniumVisionaryStatus =>
      'Visionary inclut déjà un accès permanent, un abonnement récurrent n\'est donc pas nécessaire.';

  @override
  String get userSettingsNavPrivacyDashboard =>
      'Tableau de bord de confidentialité';

  @override
  String get userSettingsNavAuthorizedApps => 'Applications autorisées';

  @override
  String get userSettingsNavBlockedUsers => 'Utilisateurs bloqués';

  @override
  String get userSettingsNavLinkedDevices => 'Appareils connectés';

  @override
  String get userSettingsNavConnections => 'Connexions';

  @override
  String get userSettingsNavLookAndFeel => 'Apparence';

  @override
  String get userSettingsNavAccessibility => 'Accessibilité';

  @override
  String get userSettingsNavChat => 'Discussion';

  @override
  String get userSettingsNavAudioAndVideo => 'Audio et vidéo';

  @override
  String get userSettingsNavShortcuts => 'Raccourcis';

  @override
  String get audioAndVideoAudioSectionTitle => 'Audio';

  @override
  String get audioAndVideoAudioSectionDescription =>
      'Configurez votre microphone, vos haut-parleurs et le traitement vocal.';

  @override
  String get audioAndVideoVideoSectionTitle => 'Vidéo';

  @override
  String get audioAndVideoVideoSectionDescription =>
      'Configurez la qualité de votre caméra et du partage d\'écran.';

  @override
  String get audioAndVideoInCallBehaviorSectionTitle =>
      'Comportement pendant l\'appel';

  @override
  String get audioAndVideoInCallBehaviorSectionDescription =>
      'Contrôler les invites de confirmation pendant les appels vocaux et vidéo.';

  @override
  String get audioAndVideoInputAndOutputTitle => 'Entrée et sortie';

  @override
  String get audioAndVideoInputDeviceLabel => 'Périphérique d\'entrée';

  @override
  String get audioAndVideoOutputDeviceLabel => 'Périphérique de sortie';

  @override
  String get audioAndVideoDefaultDeviceLabel => 'Par défaut';

  @override
  String get audioAndVideoUseSpeakerLabel => 'Utiliser le haut-parleur';

  @override
  String get audioAndVideoUseSpeakerDescription =>
      'Quand il est désactivé, l\'audio est diffusé dans l\'écouteur ou le casque connecté.';

  @override
  String get audioAndVideoInputVolumeLabel => 'Volume d\'entrée';

  @override
  String get audioAndVideoOutputVolumeLabel => 'Volume de sortie';

  @override
  String get audioAndVideoVoiceProcessingSectionTitle =>
      'Traitement de la voix';

  @override
  String get audioAndVideoFocusedVoiceLabel => 'Optimisé pour la voix';

  @override
  String get audioAndVideoFocusedVoiceDescription =>
      'Recommandé. Améliore le son du micro pour une voix claire.';

  @override
  String get audioAndVideoDirectInputLabel => 'Entrée directe';

  @override
  String get audioAndVideoDirectInputDescription =>
      'Envoie votre audio tel quel. Idéal si vous utilisez un logiciel audio externe.';

  @override
  String get audioAndVideoCustomProfileLabel => 'Personnalisé';

  @override
  String get audioAndVideoCustomProfileDescription =>
      'Ajustez chaque paramètre vous-même : suppression du bruit, annulation de l\'écho et gain.';

  @override
  String get audioAndVideoNoiseSuppressionSectionTitle =>
      'Suppression du bruit';

  @override
  String get audioAndVideoNoiseSuppressionNoneLabel => 'Aucune';

  @override
  String get audioAndVideoEchoCancellationLabel => 'Annulation de l’écho';

  @override
  String get audioAndVideoAutomaticGainControlLabel =>
      'Contrôle automatique du gain';

  @override
  String get audioAndVideoAutoGainControlDescription =>
      'Égalise le volume de votre micro pour éviter qu\'il ne soit trop faible.';

  @override
  String get audioAndVideoNoiseSuppressionGateLabel => 'Seuil de bruit';

  @override
  String get audioAndVideoNoiseSuppressionNoneDescription =>
      'Conserve tout le bruit de fond.';

  @override
  String get audioAndVideoNoiseSuppressionStandardDescription =>
      'Réduit les bruits constants comme les ventilateurs.';

  @override
  String get audioAndVideoNoiseSuppressionGateDescription =>
      'Coupe votre micro lorsque vous ne parlez pas. Ne supprime pas le bruit pendant que vous parlez.';

  @override
  String get audioAndVideoNoiseSuppressionRnnoiseDescription =>
      'Recommandé. Supprime les bruits comme la frappe au clavier et les ventilateurs pendant que vous parlez.';

  @override
  String audioAndVideoNoiseSuppressionFallback(
    String requested,
    String effective,
  ) {
    return '$requested n\'a pas pu démarrer. Utilisation de $effective à la place.';
  }

  @override
  String get audioAndVideoEchoCancellationDescription =>
      'Empêche le son de vos haut-parleurs de revenir dans votre micro.';

  @override
  String get voiceAudioProcessingDirectInput =>
      'Traitement audio (entrée directe, brut)';

  @override
  String get voiceAudioProcessingFocusedVoice =>
      'Traitement audio (voix ciblée)';

  @override
  String get voiceAudioProcessingCustomEnhanced =>
      'Traitement audio (personnalisé, amélioré)';

  @override
  String get voiceAudioProcessingCustom => 'Traitement audio (personnalisé)';

  @override
  String get voiceAudioProcessingCustomNoSuppression =>
      'Traitement audio (personnalisé, sans suppression)';

  @override
  String audioAndVideoExternalProcessorWarning(String processor) {
    return 'Il semble que vous utilisiez $processor. Cumuler le traitement d\'OpenPak par-dessus peut provoquer un effet de pompage ou de la distorsion. L\'entrée directe transmet votre audio sans modification.';
  }

  @override
  String get audioAndVideoSwitchToDirectInput => 'Passer à l\'entrée directe';

  @override
  String get audioAndVideoMicTestSectionTitle => 'Test micro';

  @override
  String get audioAndVideoMicTestStartLabel => 'Démarrer le test du micro';

  @override
  String get audioAndVideoMicTestStopLabel => 'Arrêter le test du micro';

  @override
  String get audioAndVideoCameraLabel => 'Caméra';

  @override
  String get audioAndVideoMirrorCameraLabel => 'Afficher la caméra en miroir';

  @override
  String get audioAndVideoCameraQualitySectionTitle => 'Qualité de la caméra';

  @override
  String get audioAndVideoCameraQuality480pLabel => '480p';

  @override
  String get audioAndVideoCameraQuality720pLabel => '720p';

  @override
  String get audioAndVideoCameraQuality1080pLabel => '1080p';

  @override
  String get audioAndVideoScreenShareQualitySectionTitle =>
      'Qualité du partage d\'écran';

  @override
  String get audioAndVideoFrameRateSectionTitle => 'Fréquence d\'images';

  @override
  String get audioAndVideoFrameRate15Label => '15 IPS';

  @override
  String get audioAndVideoFrameRate30Label => '30 IPS';

  @override
  String get audioAndVideoFrameRate60Label => '60 IPS';

  @override
  String get audioAndVideoFrameRate120Label => '120 FPS';

  @override
  String get audioAndVideoQuality1440pLabel => '1440p';

  @override
  String get audioAndVideoQualitySourceLabel => 'Source';

  @override
  String get audioAndVideoStreamingModeSectionTitle => 'Mode de diffusion';

  @override
  String get audioAndVideoStreamingModeGaming => 'Jeu';

  @override
  String get audioAndVideoStreamingModeScreenShare => 'Partage d\'écran';

  @override
  String get audioAndVideoStreamingModeCustom => 'Personnalisé';

  @override
  String audioAndVideoStreamingModeGamingDescription(
    int frameRate,
    String resolution,
  ) {
    return '$frameRate FPS fluides jusqu\'en $resolution';
  }

  @override
  String audioAndVideoStreamingModeScreenShareDescription(
    String resolution,
    int frameRate,
  ) {
    return 'Texte net jusqu\'en $resolution, $frameRate FPS';
  }

  @override
  String get audioAndVideoStreamingModeCustomDescription =>
      'Ajustez vos propres réglages';

  @override
  String audioAndVideoScreenSharePresetOwned(String preset) {
    return 'Défini par le préréglage $preset. Choisir une valeur ici passe en Personnalisé.';
  }

  @override
  String audioAndVideoScreenShareSavedNeedsPremium(
    String savedResolution,
    int savedFrameRate,
    String premiumProductName,
    String resolution,
    int frameRate,
  ) {
    return 'Votre réglage enregistré ($savedResolution à $savedFrameRate FPS) nécessite $premiumProductName ; vos partages utilisent donc $resolution à $frameRate FPS.';
  }

  @override
  String get audioAndVideoScreenShareGroupTitle => 'Partage d\'écran';

  @override
  String audioAndVideoScreenShareUpsellTitle(String premiumProductName) {
    return 'Débloquez le partage d\'écran HD avec $premiumProductName';
  }

  @override
  String get audioAndVideoScreenShareUpsellDescription =>
      'Partagez votre écran en haute définition (1080p), en quad HD (1440p) ou dans la résolution source native, jusqu\'à 60 FPS.';

  @override
  String get audioAndVideoScreenShareUpsellDescriptionMobile =>
      'Partagez votre écran en 1080p dans l\'application, et en quad HD (1440p) ou dans la résolution source native jusqu\'à 60 FPS dans l\'application de bureau.';

  @override
  String audioAndVideoGetPremium(String premiumProductName) {
    return 'Obtenir $premiumProductName';
  }

  @override
  String get audioAndVideoAdvancedVideoSettingsLabel =>
      'Paramètres vidéo avancés';

  @override
  String get audioAndVideoOpenAdvancedMediaSettings =>
      'Ouvrir les paramètres multimédias avancés';

  @override
  String audioAndVideoHighFrameRateRequiresPremium(String premiumProductName) {
    return 'Les fréquences supérieures à 30 FPS nécessitent $premiumProductName';
  }

  @override
  String audioAndVideoInstanceScreenShareLimit(
    String resolution,
    int frameRate,
  ) {
    return 'Cette instance autorise actuellement le partage d\'écran jusqu\'en $resolution à $frameRate FPS.';
  }

  @override
  String get audioAndVideoIosScreenShareLimit =>
      'Le partage d\'écran sur iOS est limité au 1080p.';

  @override
  String get audioAndVideoScreenShareBitrateLabel => 'Débit binaire';

  @override
  String get audioAndVideoScreenShareBitrateDescription =>
      'Avec Automatique, le débit s\'adapte à votre résolution et à votre fréquence d\'images. Des valeurs plus élevées rendent les mouvements rapides plus nets et consomment davantage de bande passante montante.';

  @override
  String get audioAndVideoScreenShareBitrateAutomatic => 'Automatique';

  @override
  String audioAndVideoScreenShareBitrateMbps(String bitrate) {
    return '$bitrate Mbps';
  }

  @override
  String get audioAndVideoSkipHideOwnCameraConfirmLabel =>
      'Ne pas demander lors de la masquage de ma caméra';

  @override
  String get audioAndVideoSkipHideOwnScreenshareConfirmLabel =>
      'Ne pas demander lors de la masquage de mon partage d\'écran';

  @override
  String get userSettingsNavNotifications => 'Notifications';

  @override
  String get notificationsGeneralSectionTitle => 'Général';

  @override
  String get notificationsEnableNotificationsLabel =>
      'Activer les notifications';

  @override
  String notificationsEnableNotificationsDescription(String productName) {
    return 'Recevez des notifications lorsque vous recevez des messages. Vous devrez peut-être autoriser les notifications pour $productName dans les réglages de votre appareil. Pour les contrôles par salon/par communauté, ouvrez les réglages de notification depuis le menu d\'une communauté.';
  }

  @override
  String get notificationsEnableDesktopNotificationsLabel =>
      'Activer les notifications sur ordinateur';

  @override
  String get notificationsEnableDesktopNotificationsDescription =>
      'Utilise le centre de notifications du système d\'exploitation. Pour les contrôles par salon/communauté, faites un clic droit sur l\'icône d\'une communauté et ouvrez les paramètres de notification.';

  @override
  String get notificationsPushInactiveTimeoutLabel =>
      'Délai d\'inactivité des notifications push';

  @override
  String notificationsPushInactiveTimeoutDescription(String productName) {
    return '$productName évite d’envoyer des notifications push à vos appareils mobiles lorsque vous êtes devant votre ordinateur. Choisissez la durée pendant laquelle vous devez être inactif sur l’ordinateur avant de recevoir les notifications push.';
  }

  @override
  String notificationsPushInactiveTimeoutOneMinute(int oneMinute) {
    return '$oneMinute minute';
  }

  @override
  String notificationsPushInactiveTimeoutMinutes(int minutes) {
    return '$minutes minutes';
  }

  @override
  String get notificationsMentionPreferenceSectionTitle =>
      'Préférence de mention';

  @override
  String get notificationsReplyMentionPreferenceAriaLabel =>
      'Préférence de mention en réponse';

  @override
  String get notificationsMentionNoPreferenceName => 'Pas de préférence';

  @override
  String get notificationsMentionNoPreferenceBody =>
      'Les autres choisissent de vous @mentionner ou non lorsqu\'ils répondent.';

  @override
  String get notificationsMentionPreferMentionName =>
      'Préférer être @mentionné';

  @override
  String get notificationsMentionPreferMentionBody =>
      'Les réponses vous @mentionnent par défaut. Les autres peuvent la désactiver sans avertissement.';

  @override
  String get notificationsMentionPreferMentionWarnName =>
      'Préférer une @mention, avec avertissement';

  @override
  String get notificationsMentionPreferMentionWarnBody =>
      'Les réponses vous @mentionnent par défaut. Les autres voient un cadenas sur le bouton @ et doivent confirmer avant de la désactiver.';

  @override
  String get notificationsMentionPreferNoMentionName =>
      'Préférer ne pas être @mentionné';

  @override
  String get notificationsMentionPreferNoMentionBody =>
      'Les réponses ne vous @mentionnent pas par défaut. Les autres peuvent l\'activer sans avertissement.';

  @override
  String get notificationsMentionPreferNoMentionWarnName =>
      'Préférer sans @mention, avec avertissement';

  @override
  String get notificationsMentionPreferNoMentionWarnBody =>
      'Les réponses ne vous @mentionnent pas par défaut. Les autres voient un cadenas sur le bouton @ et doivent confirmer avant de l\'activer.';

  @override
  String get notificationsMentionPreferenceSearchWarning => 'Avertissement';

  @override
  String get notificationsMentionPreferenceSearchLock => 'Cadenas';

  @override
  String get notificationsTtsSectionTitle =>
      'Notifications par synthèse vocale';

  @override
  String get notificationsTtsEnableCommandLabel =>
      'Activer la lecture vocale /tts';

  @override
  String get notificationsTtsEnableCommandDescription =>
      'Laissez /tts lire votre message à voix haute. Désactiver ce paramètre permet de conserver ces commandes comme du texte normal.';

  @override
  String get notificationsTtsAccessibilityLinkPrefix =>
      'Ajuster la vitesse de lecture dans ';

  @override
  String get notificationsTtsAccessibilityLinkLabel => 'Accessibilité';

  @override
  String get notificationsTtsAccessibilityLinkSuffix => '.';

  @override
  String get notificationsTtsAutoNarrationTitle =>
      'Narration automatique des messages';

  @override
  String get notificationsTtsAutoNarrationDescription =>
      'Convertit le contenu entrant en parole, qu\'il provienne ou non de /tts.';

  @override
  String get notificationsTtsModeAllChannelsName => 'Tous les salons';

  @override
  String get notificationsTtsModeAllChannelsDescription =>
      'Lire à voix haute chaque message entrant, quel que soit le salon ouvert.';

  @override
  String get notificationsTtsModeCurrentChannelName => 'Salon actif uniquement';

  @override
  String get notificationsTtsModeCurrentChannelDescription =>
      'Ne lit que le salon que vous consultez. La narration vous suit d\'un salon à l\'autre.';

  @override
  String get notificationsTtsModeNeverName => 'Jamais automatiquement';

  @override
  String get notificationsTtsModeNeverDescription =>
      'Rester silencieux, sauf si quelqu\'un lance /tts manuellement.';

  @override
  String get notificationsTtsModeAriaLabel =>
      'Lire tous les messages à voix haute';

  @override
  String get notificationsSoundsSectionTitle => 'Sons';

  @override
  String get notificationsMasterVolumeLabel => 'Volume principal';

  @override
  String get notificationsMasterVolumeDescription =>
      'Définit le volume de tous les effets sonores. Les réglages individuels des sons ignorent ce paramètre.';

  @override
  String get notificationsResetToDefaultVolume =>
      'Rétablir le volume par défaut';

  @override
  String get notificationsDisableAllSoundsLabel =>
      'Désactiver tous les sons de notification';

  @override
  String get notificationsDisableAllSoundsDescription =>
      'Vos réglages de sons de notification existants seront conservés.';

  @override
  String get notificationsSoundCooldownLabel =>
      'Rendre silencieux les messages suivants';

  @override
  String get notificationsSoundCooldownDescription =>
      'Seul le premier message d\'une conversation joue un son. Les messages qui suivent peu après arrivent en silence jusqu\'à ce que vous ouvriez la conversation. Lorsque l\'application est ouverte, les messages qui vous mentionnent jouent toujours un son.';

  @override
  String get notificationsSoundCooldownDurationLabel =>
      'Rester silencieux pendant';

  @override
  String get notificationsShowMoreSoundEffects =>
      'Afficher plus d’effets sonores';

  @override
  String get notificationsShowFewerSoundEffects =>
      'Afficher moins d’effets sonores';

  @override
  String get notificationsPreviewSound => 'Écouter un aperçu';

  @override
  String get notificationsPerSoundVolumeTitle => 'Volume par son';

  @override
  String get notificationsPerSoundVolumeDescription =>
      'Définissez des volumes personnalisés pour chaque son. Les sons sans réglage spécifique suivent le volume principal.';

  @override
  String notificationsPerSoundVolumeOverrideDescription(int overrideCount) {
    return 'Nombre de volumes personnalisés actifs : $overrideCount.';
  }

  @override
  String notificationsFollowingMasterVolume(int effectiveValue) {
    return 'Suivre la principale • $effectiveValue %';
  }

  @override
  String notificationsResetSoundToMasterVolume(String label) {
    return 'Réinitialiser $label au volume principal';
  }

  @override
  String get notificationsResetAllOverrides =>
      'Réinitialiser tous les forçages';

  @override
  String notificationsMuteSound(String label) {
    return 'Couper le son de $label';
  }

  @override
  String notificationsUnmuteSound(String label) {
    return 'Réactiver le son de $label';
  }

  @override
  String get notificationsSoundMessage =>
      'Notifications des messages de communauté';

  @override
  String get notificationsSoundDirectMessage =>
      'Notifications des messages privés';

  @override
  String get notificationsSoundSameChannelMessage =>
      'Notifications des messages du salon actuel';

  @override
  String get notificationsSoundMute => 'Micro coupé';

  @override
  String get notificationsSoundUnmute => 'Micro réactivé';

  @override
  String get notificationsSoundDeaf => 'Son désactivé';

  @override
  String get notificationsSoundUndeaf => 'Son réactivé';

  @override
  String get notificationsSoundUserJoin => 'L\'utilisateur rejoint le salon';

  @override
  String get notificationsSoundUserLeave => 'L\'utilisateur quitte le salon';

  @override
  String get notificationsSoundUserMove => 'Utilisateur a déplacé le salon';

  @override
  String get notificationsSoundViewerJoin =>
      'Un spectateur rejoint la diffusion';

  @override
  String get notificationsSoundViewerLeave =>
      'Un spectateur quitte la diffusion';

  @override
  String get notificationsSoundVoiceDisconnect => 'Déconnexion vocale';

  @override
  String get notificationsSoundIncomingRing => 'Appel entrant';

  @override
  String get notificationsSoundCameraOn => 'Caméra activée';

  @override
  String get notificationsSoundCameraOff => 'Caméra désactivée';

  @override
  String get notificationsSoundScreenShareStart =>
      'Démarrage du partage d\'écran';

  @override
  String get notificationsSoundScreenShareStop => 'Arrêt du partage d\'écran';

  @override
  String get notificationsAfkTimeoutSyncFailed =>
      'Impossible de mettre à jour le délai d\'attente des notifications push. Réessayez.';

  @override
  String get notificationsMentionPreferenceSyncFailed =>
      'Impossible de mettre à jour la préférence de mention. Réessayez.';

  @override
  String get notificationsPermissionDeniedTitle => 'Notifications bloquées';

  @override
  String get notificationsEnableNotificationsPermissionDenied =>
      'Impossible d’activer les notifications. Autorisez l’accès aux notifications pour continuer.';

  @override
  String get notificationsPushDeliveryProviderLabel => 'Fournisseur push';

  @override
  String get notificationsPushDeliveryDistributorLabel => 'Distributeur';

  @override
  String get notificationsPushDeliveryDistributorNone => 'Non sélectionné';

  @override
  String get notificationsPushDeliveryDistributorSheetTitle =>
      'Choisir un distributeur';

  @override
  String get notificationsPushDeliveryDistributorPickAccessibility =>
      'Changer de distributeur push';

  @override
  String get notificationsPushDeliveryGatewayLabel => 'Passerelle';

  @override
  String get notificationsPushDeliveryBackgroundLabel =>
      'Réception en arrière-plan';

  @override
  String get notificationsPushDeliveryBackgroundRestricted => 'Restreinte';

  @override
  String get notificationsPushDeliveryBackgroundAllowAccessibility =>
      'Réception en arrière-plan restreinte. Autorisez OpenPak à s\'exécuter en arrière-plan pour recevoir les notifications à temps';

  @override
  String get notificationsPushDeliveryRelayLabel => 'Relais OpenPak Push';

  @override
  String get notificationsPushDeliveryRelayInUse => 'Utilisé';

  @override
  String get notificationsPushDeliveryRelayOff => 'Désactivé';

  @override
  String get notificationsPushDeliveryRelayNotUsed => 'Non utilisé';

  @override
  String get notificationsPushRelaySectionTitle =>
      'Relais de notifications push';

  @override
  String notificationsPushRelaySectionDescription(String pushProvider) {
    return '$pushProvider ne distribue les notifications push que via son propre service, les notifications de cet appareil passent donc par le relais OpenPak.';
  }

  @override
  String get notificationsPushRelayConsentLabel =>
      'Utiliser le relais push OpenPak';

  @override
  String get notificationsPushRelayConsentDescription =>
      'Désactiver cette option supprime l\'enregistrement push de cet appareil, qui cesse alors de recevoir des notifications push.';

  @override
  String get pushRelayConsentTitle => 'Relais de notifications push';

  @override
  String pushRelayConsentDescription(String pushProvider) {
    return '$pushProvider ne distribue les notifications push que via son propre service, les notifications de cet appareil passent donc par le relais OpenPak.';
  }

  @override
  String get pushRelayConsentNoticePrefix => 'Acceptez l\'';

  @override
  String get pushRelayConsentNoticeLink =>
      'avis de confidentialité du relais push';

  @override
  String get pushRelayConsentNoticeSuffix =>
      ' pour activer les notifications push sur cet appareil. Vous n\'avez à accepter qu\'une fois par appareil.';

  @override
  String get pushRelayConsentAgree => 'Accepter et continuer';

  @override
  String get pushRelayConsentDecline => 'Pas maintenant';

  @override
  String pushRelayConsentDeclinedToast(String settingLabel) {
    return 'Les notifications push restent désactivées pour ce compte sur cet appareil. Vous pouvez les activer plus tard via « $settingLabel » dans les paramètres de notification.';
  }

  @override
  String get pushRelayConsentDeclinedToastAction => 'Ouvrir les réglages';

  @override
  String get userSettingsNavLanguageAndTime => 'Langue et heure';

  @override
  String get languageAndTimeLanguageSectionTitle => 'Langue de l’interface';

  @override
  String get languageAndTimeLanguageSectionDescription =>
      'Choisissez la langue utilisée dans toute l\'application';

  @override
  String get languageAndTimeTimeFormatSectionTitle => 'Format de l\'heure';

  @override
  String get languageAndTimeTimeFormatSectionDescription =>
      'Choisissez le format d’affichage des heures dans l’application';

  @override
  String get languageAndTimeTimeFormatSelectionLabel =>
      'Sélection du format de l\'heure';

  @override
  String get languageAndTimeTimeFormatAuto => 'Auto';

  @override
  String get languageAndTimeTimeFormat12Hour => '12 heures';

  @override
  String get languageAndTimeTimeFormat24Hour => '24 heures';

  @override
  String languageAndTimeTimeFormatAppLanguage(String format) {
    return 'Format horaire de la langue de l’application : $format';
  }

  @override
  String languageAndTimeTimeFormatSystemLocale(String format) {
    return 'Format horaire du système : $format';
  }

  @override
  String get languageAndTimeUseSystemLocaleForTimeFormat =>
      'Utiliser le format de l\'heure du système';

  @override
  String get languageAndTimeTimeFormatSyncFailed =>
      'Échec de la mise à jour du format horaire';

  @override
  String get userSettingsNavDefaultApps => 'Applications par défaut';

  @override
  String get defaultAppsWebBrowserSectionTitle => 'Navigateur web';

  @override
  String get defaultAppsWebBrowserSectionDescription =>
      'Choisissez le navigateur qui s\'ouvre lorsque vous appuyez sur un lien.';

  @override
  String get defaultAppsWebBrowserNativeAppNote =>
      'Si une application est installée pour un site, les liens s\'ouvriront d\'abord dans cette application.';

  @override
  String get defaultAppsWebBrowserInApp => 'Navigateur dans l\'application';

  @override
  String get defaultAppsWebBrowserExternal => 'Navigateur externe';

  @override
  String get userSettingsNavAppIcon => 'Icône de l\'application';

  @override
  String get appIconSectionTitle => 'Icône de l\'application';

  @override
  String get appIconSectionDescription =>
      'Choisissez l’icône qui apparaît sur votre écran d’accueil.';

  @override
  String get appIconSectionDescriptionAndroid =>
      'Choisissez l\'icône affichée sur votre écran d\'accueil. Changer l\'icône redémarre l\'application.';

  @override
  String get appIconAndroidChangeTitle =>
      'Changer l\'icône de l\'application ?';

  @override
  String get appIconAndroidChangeDescription =>
      'OpenPak va redémarrer pour appliquer la nouvelle icône de l\'écran d\'accueil.';

  @override
  String get appIconAndroidChangeConfirm => 'Changer l\'icône';

  @override
  String get appIconOptionDefault => 'Par défaut';

  @override
  String get appIconOptionStarfield => 'Champ d\'étoiles';

  @override
  String get appIconOptionSweden => 'Suède';

  @override
  String get appIconOptionGreyscale => 'Niveaux de gris';

  @override
  String get appIconOptionRainbow => 'Arc-en-ciel';

  @override
  String get appIconOptionWaves => 'Vagues';

  @override
  String get appIconOptionChromaticAberration => 'Aberration chromatique';

  @override
  String get appIconOptionDefaultBrutalist => 'Brutaliste';

  @override
  String get appIconOptionGreyscaleBrutalist => 'Brutaliste en niveaux de gris';

  @override
  String get appIconUnsupported =>
      'Le changement d\'icône d\'application n\'est pas disponible sur cet appareil.';

  @override
  String get userSettingsNavAdvanced => 'Avancé';

  @override
  String get advancedPerformanceReportingTitle => 'Rapports de performance';

  @override
  String get advancedCrashReportingSectionDescription =>
      'Aidez OpenPak à corriger les bugs de cette application en partageant les données de plantage et de performances. Cette option est désactivée par défaut.';

  @override
  String get advancedPerformanceReportingLabel =>
      'Envoyer les rapports de plantages et de performances';

  @override
  String get advancedCrashReportingDescription =>
      'Les rapports sont envoyés au système de suivi des erreurs de OpenPak, même si vous êtes connecté à une autre instance. Ils sont associés à un identifiant aléatoire propre à cette installation et n\'incluent ni l\'identifiant de votre compte, ni les noms d\'instance, ni le contenu des messages.';

  @override
  String get observabilityReportingConsentTitle =>
      'Aidez-nous à corriger les plantages';

  @override
  String get observabilityReportingConsentSubtitle =>
      'OpenPak s\'est fermé de façon inattendue. Envoyer un rapport de plantage nous aide à trouver et à corriger le problème plus rapidement.';

  @override
  String get observabilityReportingConsentBody =>
      'Les rapports contiennent les journaux de plantage, les erreurs, les données de performance, la durée des requêtes réseau ainsi que les écrans et les appuis qui ont mené au problème, associés à un identifiant aléatoire propre à cette installation. Ils ne contiennent jamais le contenu des messages et sont envoyés uniquement à l\'outil de suivi des erreurs de OpenPak. Vous pouvez désactiver cette option à tout moment.';

  @override
  String observabilityReportingConsentEnableLater(String reportingToggle) {
    return 'Pour l\'activer plus tard, ouvrez Paramètres → Avancé → $reportingToggle.';
  }

  @override
  String get observabilityReportingConsentAgree =>
      'Envoyer les rapports de plantage';

  @override
  String get observabilityReportingConsentDecline => 'Ne plus demander';

  @override
  String get observabilityReportingConsentNotNow => 'Pas maintenant';

  @override
  String get advancedSettingsConfigure => 'Configurer';

  @override
  String get advancedSettingsCategoryPrivacy => 'Confidentialité';

  @override
  String get advancedSettingsCategoryAppearance => 'Apparence';

  @override
  String get advancedSettingsCategoryAccessibility => 'Accessibilité';

  @override
  String get advancedSettingsCategoryChat => 'Discussion';

  @override
  String get advancedSettingsCategoryMedia => 'Médias';

  @override
  String get advancedSettingsCategoryVoice => 'Vocal';

  @override
  String get advancedSettingsCategoryDeveloper => 'Développeur';

  @override
  String get advancedSettingEnableTextSelectionLabel =>
      'Activer la sélection de texte';

  @override
  String get advancedSettingEnableTextSelectionDescription =>
      'Autoriser la sélection de texte dans l’application';

  @override
  String get advancedSettingVideoSeekThumbnailsLabel =>
      'Activer les miniatures de navigation vidéo';

  @override
  String get advancedSettingVideoSeekThumbnailsDescription =>
      'Miniature ou image en direct lors du déplacement dans la vidéo';

  @override
  String get advancedSettingHapticFeedbackLabel => 'Retour haptique';

  @override
  String get advancedSettingHapticFeedbackDescription =>
      'Retour de vibration pour les appuis et les actions. Ne sera pas synchronisé sur les appareils.';

  @override
  String get advancedSettingShowNekoLabel => 'Afficher Neko';

  @override
  String get advancedSettingShowNekoDescription =>
      'Neko, le chat qui poursuit votre curseur';

  @override
  String get advancedSettingShowNekoDescriptionTouch =>
      'Afficher Neko sur votre zone de saisie de discussion';

  @override
  String get advancedSettingMobileSplashZoomAnimationLabel =>
      'Animation de zoom de démarrage';

  @override
  String get advancedSettingMobileSplashZoomAnimationDescription =>
      'Réduire le logo en quittant l’écran de démarrage';

  @override
  String get advancedSettingSplashQuotesLabel =>
      'Citations de l\'écran de démarrage';

  @override
  String get advancedSettingSplashQuotesDescription =>
      'Afficher une citation aléatoire sur l\'écran de démarrage. Non synchronisé entre les appareils.';

  @override
  String get advancedSettingKeyboardHintsLabel =>
      'Indications de raccourcis clavier';

  @override
  String get advancedSettingKeyboardHintsDescription =>
      'Indications de raccourcis clavier dans les infobulles';

  @override
  String get advancedSettingEnableFavoritesLabel => 'Activer les favoris';

  @override
  String get advancedSettingEnableFavoritesDescription =>
      'Afficher les favoris dans toute l’application.';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorLabel =>
      'Comportement lors de la connexion aux salons vocaux';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorDescription =>
      'Confirmation ou double-clic pour rejoindre les salons vocaux des communautés';

  @override
  String get advancedSettingRequireDoubleClickJoinLabel =>
      'Demander un double-clic pour rejoindre les salons vocaux';

  @override
  String get advancedSettingConfirmBeforeJoiningVoiceLabel =>
      'Confirmer avant de rejoindre les salons vocaux';

  @override
  String get advancedSettingAutoSendGifsLabel =>
      'Envoyer automatiquement les GIF sélectionnés';

  @override
  String get advancedSettingAutoSendGifsDescription =>
      'Envoyer automatiquement les GIF depuis le sélecteur sans confirmation';

  @override
  String get advancedSettingSaveGifFavoritesLabel =>
      'Enregistrer les GIF favoris en tant que médias enregistrés';

  @override
  String get advancedSettingSaveGifFavoritesDescription =>
      'Choisir comment les GIF favoris marqués d\'une étoile sont stockés';

  @override
  String get advancedSettingMediaButtonsLabel => 'Boutons médias';

  @override
  String get advancedSettingMediaButtonsDescription =>
      'Personnalisez les boutons et indicateurs qui apparaissent sur les pièces jointes multimédias et les contenus intégrés';

  @override
  String get advancedSettingPreuploadAttachmentsLabel =>
      'Envoyer les pièces jointes avant le message';

  @override
  String get advancedSettingPreuploadAttachmentsDescription =>
      'Commencer l’envoi des pièces jointes dès leur ajout dans la zone de rédaction du message';

  @override
  String get advancedSettingStripTrackingLabel =>
      'Supprimer les paramètres de suivi des URL';

  @override
  String get advancedSettingStripTrackingDescription =>
      'Supprimer automatiquement les paramètres de suivi des URL dans les messages que vous envoyez';

  @override
  String get advancedSettingTrustAllLinksLabel =>
      'Faire confiance à tous les liens externes';

  @override
  String get advancedSettingSearchEnginesLabel => 'Moteurs de recherche';

  @override
  String get advancedSettingSearchEnginesDescription =>
      'Configurer les moteurs de recherche utilisés pour le texte sélectionné';

  @override
  String get advancedSettingTranslatorsLabel => 'Traducteurs';

  @override
  String get advancedSettingTranslatorsDescription =>
      'Configurer les fournisseurs de traduction utilisés pour le texte sélectionné';

  @override
  String get advancedSettingReverseImageSearchLabel =>
      'Recherche d\'image inversée';

  @override
  String get advancedSettingReverseImageSearchDescription =>
      'Fournisseurs de recherche d’images inversée';

  @override
  String get advancedSettingMessageActionBarLabel =>
      'Barre d\'actions des messages';

  @override
  String get advancedSettingMessageActionBarDescription =>
      'Personnaliser la barre d\'actions qui apparaît au survol des messages';

  @override
  String get advancedSettingExpressionAutocompleteLabel =>
      'Saisie semi-automatique des expressions';

  @override
  String get advancedSettingExpressionAutocompleteDescription =>
      'Choisissez ce qui s’affiche lorsque vous tapez deux-points dans la zone de saisie du message';

  @override
  String get advancedSettingInputButtonsLabel => 'Boutons de saisie de message';

  @override
  String get advancedSettingInputButtonsDescription =>
      'Choisissez les boutons à afficher dans la zone de saisie des messages';

  @override
  String get advancedSettingScrollToBottomOnSendLabel =>
      'Faire défiler vers le bas lors de l\'envoi d\'un message';

  @override
  String get advancedSettingScrollToBottomOnSendDescription =>
      'Choisissez comment le fil de discussion se déplace après l’envoi d’un message';

  @override
  String get advancedSettingSkipMarkAllAsReadLabel =>
      'Passer la confirmation « Tout marquer comme lu »';

  @override
  String get advancedSettingSkipMarkAllAsReadDescription =>
      'Marquer immédiatement tous les salons non lus de la boîte de réception comme lus, sans demander de confirmation';

  @override
  String get advancedSettingHideMutedChannelsLabel =>
      'Masquer les salons mis en sourdine par défaut';

  @override
  String get advancedSettingHideMutedChannelsDescription =>
      'Masquer les salons mis en sourdine dans les barres latérales des communautés';

  @override
  String get advancedSettingShowGifIndicatorLabel =>
      'Afficher l\'indicateur GIF';

  @override
  String get advancedSettingShowAttachmentExpiryLabel =>
      'Afficher l\'indicateur d\'expiration des pièces jointes';

  @override
  String get advancedSettingShowMediaDeleteLabel =>
      'Afficher le bouton de suppression';

  @override
  String get advancedSettingShowMediaDownloadLabel =>
      'Afficher le bouton de téléchargement';

  @override
  String get advancedSettingShowMediaFavoriteLabel =>
      'Afficher le bouton \"Favoris\"';

  @override
  String get advancedSettingShowSuppressEmbedsLabel =>
      'Afficher le bouton « Masquer les contenus intégrés »';

  @override
  String get advancedSettingShowMessageActionBarLabel =>
      'Afficher la barre d\'actions des messages';

  @override
  String get advancedSettingShowOnlyMoreButtonLabel =>
      'Afficher uniquement le bouton Plus';

  @override
  String get advancedSettingShowQuickReactionsLabel =>
      'Afficher les réactions rapides';

  @override
  String get advancedSettingEnableShiftToExpandLabel =>
      'Activer Maj pour développer';

  @override
  String get advancedSettingShowDefaultEmojisAutocompleteLabel =>
      'Afficher les emojis par défaut dans la saisie semi-automatique des expressions';

  @override
  String get advancedSettingShowCustomEmojisAutocompleteLabel =>
      'Afficher les emojis personnalisés dans la saisie semi-automatique des expressions';

  @override
  String get advancedSettingShowStickersAutocompleteLabel =>
      'Afficher les stickers dans la saisie semi-automatique des expressions';

  @override
  String get advancedSettingShowSavedMediaAutocompleteLabel =>
      'Afficher les médias enregistrés dans la saisie semi-automatique des expressions';

  @override
  String get advancedSettingShowGifsButtonLabel => 'Afficher le bouton GIF';

  @override
  String get advancedSettingShowMediaButtonLabel => 'Afficher le bouton média';

  @override
  String get advancedSettingShowStickersButtonLabel =>
      'Afficher le bouton des stickers';

  @override
  String get advancedSettingShowEmojiButtonLabel => 'Afficher le bouton emoji';

  @override
  String get advancedSettingShowSendButtonLabel =>
      'Afficher le bouton d\'envoi';

  @override
  String get advancedSettingNewDeviceAlertsLabel =>
      'Afficher les alertes de nouvel appareil';

  @override
  String get advancedSettingNewDeviceAlertsDescription =>
      'Demander la confirmation pour les nouveaux périphériques audio.';

  @override
  String get advancedSettingConnectionVolumeControlsLabel =>
      'Contrôles du volume de connexion';

  @override
  String get advancedSettingConnectionVolumeControlsDescription =>
      'Afficher les curseurs de volume des participants par appareil dans les menus vocaux';

  @override
  String get advancedSettingScreenSharePreviewBehaviorLabel =>
      'Comportement de l’aperçu du partage d’écran';

  @override
  String get advancedSettingScreenSharePreviewBehaviorDescription =>
      'Comportement des aperçus, des fenêtres séparées et des miniatures de diffusion';

  @override
  String get advancedSettingScreenShareCodecLabel =>
      'Codec de partage d\'écran';

  @override
  String get advancedSettingScreenShareCodecDescription =>
      'Codec vidéo pour le partage d’écran.';

  @override
  String get advancedSettingScreenShareCodecAuto => 'Automatique (recommandé)';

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
      'Mettre en pause l\'aperçu de mon partage d\'écran en arrière-plan';

  @override
  String get advancedSettingHideStreamPreviewLabel =>
      'Masquer la miniature d’aperçu de ma diffusion';

  @override
  String get advancedSettingDeveloperModeLabel => 'Activer le mode développeur';

  @override
  String get advancedSettingDeveloperModeDescription =>
      'Activer le mode développeur';

  @override
  String get advancedSettingDefaultSearchEngineLabel =>
      'Moteur de recherche par défaut';

  @override
  String get advancedSettingDefaultSearchEngineDescription =>
      'Choisissez le moteur de recherche utilisé par défaut lorsque vous recherchez le texte sélectionné.';

  @override
  String get advancedSettingBuiltInSearchEnginesLabel =>
      'Moteurs de recherche intégrés';

  @override
  String get advancedSettingBuiltInSearchEnginesDescription =>
      'Activer ou désactiver les moteurs de recherche intégrés. Les moteurs activés apparaissent dans le menu contextuel des messages lorsqu\'un texte est sélectionné.';

  @override
  String get advancedSettingCustomSearchEnginesLabel =>
      'Moteurs de recherche personnalisés';

  @override
  String advancedSettingCustomSearchEnginesDescription(Object query) {
    return 'Ajoutez vos propres moteurs de recherche avec un modèle d\'URL personnalisé. Utilisez \'$query\' comme espace réservé pour le texte de recherche.';
  }

  @override
  String get advancedSettingAddSearchEngineLabel =>
      'Ajouter un moteur de recherche';

  @override
  String get advancedSettingEnableAtLeastOneSearchEngineLabel =>
      'Activez au moins un moteur de recherche ci-dessous.';

  @override
  String get advancedSettingRemoveSearchEngineLabel =>
      'Supprimer le moteur de recherche';

  @override
  String get advancedSettingDefaultTranslatorLabel => 'Traducteur par défaut';

  @override
  String get advancedSettingDefaultTranslatorDescription =>
      'Choisissez le traducteur utilisé par défaut pour traduire le texte sélectionné.';

  @override
  String get advancedSettingBuiltInTranslatorsLabel => 'Traducteurs intégrés';

  @override
  String get advancedSettingBuiltInTranslatorsDescription =>
      'Activer ou désactiver les traducteurs intégrés. Les traducteurs activés apparaissent dans le menu contextuel des messages lorsque du texte est sélectionné.';

  @override
  String get advancedSettingCustomTranslatorsLabel =>
      'Traducteurs personnalisés';

  @override
  String advancedSettingCustomTranslatorsDescription(Object query) {
    return 'Ajoutez vos propres traducteurs avec un modèle d\'URL personnalisé. Utilisez « $query » comme espace réservé pour le texte à traduire.';
  }

  @override
  String get advancedSettingAddTranslatorLabel => 'Ajouter un traducteur';

  @override
  String get advancedSettingEnableAtLeastOneTranslatorLabel =>
      'Activez au moins un traducteur ci-dessous.';

  @override
  String get advancedSettingRemoveTranslatorLabel => 'Supprimer le traducteur';

  @override
  String get advancedSettingDefaultReverseImageSearchLabel =>
      'Recherche d\'image inversée par défaut';

  @override
  String get advancedSettingDefaultReverseImageSearchDescription =>
      'Choisissez le service de recherche d\'images inversée utilisé par défaut lors de la recherche d\'une image.';

  @override
  String get advancedSettingBuiltInReverseImageSearchLabel =>
      'Recherche d\'image inversée intégrée';

  @override
  String get advancedSettingBuiltInReverseImageSearchDescription =>
      'Activez ou désactivez les fournisseurs intégrés de recherche d\'image inversée. Les fournisseurs activés apparaissent dans les options des images.';

  @override
  String get advancedSettingCustomReverseImageSearchLabel =>
      'Recherche d\'image inversée personnalisée';

  @override
  String advancedSettingCustomReverseImageSearchDescription(Object url) {
    return 'Ajoutez vos propres fournisseurs de recherche d\'images inversées avec un modèle d\'URL personnalisé. Utilisez \'$url\' comme espace réservé pour l\'URL de l\'image.';
  }

  @override
  String get advancedSettingAddReverseImageSearchLabel =>
      'Ajouter une recherche d\'image inversée';

  @override
  String searchProviderSearchWith(String engine) {
    return 'Rechercher avec $engine';
  }

  @override
  String searchProviderTranslateWith(String engine) {
    return 'Traduire avec $engine';
  }

  @override
  String get advancedSettingEnableAtLeastOneReverseImageSearchLabel =>
      'Activez au moins un fournisseur de recherche d\'images inversée ci-dessous.';

  @override
  String get advancedSettingRemoveReverseImageSearchLabel =>
      'Supprimer la recherche d\'image inversée';

  @override
  String get advancedSettingAddSearchEngineTitle =>
      'Ajouter un moteur de recherche';

  @override
  String get advancedSettingEditSearchEngineTitle =>
      'Modifier le moteur de recherche';

  @override
  String get advancedSettingAddTranslatorTitle =>
      'Ajouter un fournisseur de traduction';

  @override
  String get advancedSettingEditTranslatorTitle =>
      'Modifier le fournisseur de traduction';

  @override
  String get advancedSettingAddReverseImageSearchTitle =>
      'Ajouter un moteur de recherche d\'images inversées';

  @override
  String get advancedSettingEditReverseImageSearchTitle =>
      'Modifier le moteur de recherche d\'images inversées';

  @override
  String get advancedSettingSearchProviderNameLabel => 'Nom';

  @override
  String get advancedSettingSearchProviderUrlLabel => 'Modèle d\'URL';

  @override
  String get advancedSettingSearchProviderNameTextPlaceholder =>
      'Mon moteur de recherche';

  @override
  String get advancedSettingSearchProviderNameTranslatePlaceholder =>
      'Mon traducteur';

  @override
  String get advancedSettingSearchProviderNameImagePlaceholder =>
      'Ma recherche d\'image inversée';

  @override
  String advancedSettingSearchProviderUrlTextHint(Object query) {
    return 'Utilisez « $query » là où le texte de recherche doit être inséré.';
  }

  @override
  String advancedSettingSearchProviderUrlTranslateHint(Object query) {
    return 'Utilisez « $query » pour insérer le texte à traduire.';
  }

  @override
  String advancedSettingSearchProviderUrlImageHint(Object url) {
    return 'Utilisez « $url » pour insérer l\'URL de l\'image.';
  }

  @override
  String get advancedSettingSearchProviderNameRequired =>
      'Le nom est obligatoire.';

  @override
  String get advancedSettingSearchProviderUrlRequired =>
      'Le modèle d\'URL est requis.';

  @override
  String advancedSettingSearchProviderUrlMustContainQuery(Object query) {
    return 'L\'URL doit contenir le modèle « $query ».';
  }

  @override
  String advancedSettingSearchProviderUrlMustContainUrl(Object url) {
    return 'Le modèle d\'URL doit contenir l\'espace réservé « $url ».';
  }

  @override
  String get advancedSettingSearchProviderUrlMustBeValid =>
      'Le modèle d\'URL doit être une URL valide.';

  @override
  String get advancedSettingAddSearchProviderAction => 'Ajouter';

  @override
  String get advancedSettingEditSearchProviderAction => 'Modifier';

  @override
  String get advancedSettingRemoveSearchProviderConfirmAction => 'Supprimer';

  @override
  String advancedSettingRemoveSearchProviderConfirmDescription(
    String engineName,
  ) {
    return 'Êtes-vous sûr de vouloir supprimer $engineName ?';
  }

  @override
  String get userSettingsNavApplications => 'Applications';

  @override
  String get userSettingsNavAppLogs => 'Journaux d\'application';

  @override
  String get userSettingsNavFluxerAppPrivacyPolicy =>
      'Politique de confidentialité de l\'app OpenPak';

  @override
  String get userSettingsTitle => 'Réglages';

  @override
  String get userSettingsCopyAppInfo => 'Copier les infos de l\'application';

  @override
  String get userSettingsNavDeveloperTools => 'Outils de développement';

  @override
  String get userSettingsNavLimitsConfig => 'Configuration des limites';

  @override
  String get userSettingsNavFeatureFlags => 'Indicateurs de fonctionnalités';

  @override
  String get userSettingsNavHelp => 'Aide et support';

  @override
  String get userSettingsNavWhatsNew => 'Nouveautés';

  @override
  String get userSettingsJoinFluxerLabs => 'Rejoindre OpenPak Labs';

  @override
  String get userSettingsGiveFeedback => 'Donner votre avis';

  @override
  String get userSettingsNavAppLicenses => 'Licences de l\'application';

  @override
  String get userSettingsAppLicensesDescription =>
      'Logiciels open source utilisés par cette application. Cette application est construite avec Flutter.';

  @override
  String get userSettingsAppLicensesLoadError =>
      'Impossible de charger les licences de l\'application.';

  @override
  String userSettingsAppLicensesPackageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count licences',
      one: '1 licence',
    );
    return '$_temp0';
  }

  @override
  String get userSettingsNavLogOut => 'Se déconnecter';

  @override
  String get userSettingsLogOutConfirmTitle => 'Se déconnecter ?';

  @override
  String get userSettingsLogOutConfirmDescription =>
      'Vous pouvez vous reconnecter à tout moment.';

  @override
  String get quickSwitcherTabSearch => 'Rechercher';

  @override
  String get quickSwitcherTabFriends => 'Amis';

  @override
  String get quickSwitcherSearchPlaceholder =>
      'Rechercher des salons, des personnes ou des communautés';

  @override
  String get quickSwitcherSearchFriends => 'Rechercher des amis';

  @override
  String get quickSwitcherNoMatchesFound => 'Aucun résultat';

  @override
  String get quickSwitcherEmptyHint =>
      'Essayez un autre nom ou utilisez les préfixes @ / # / ! / * pour filtrer les résultats.';

  @override
  String get quickSwitcherTitle => 'Navigation rapide';

  @override
  String quickSwitcherFooterPrefixHint(
    String peoplePrefix,
    String textChannelPrefix,
    String voiceChannelPrefix,
    String communityPrefix,
  ) {
    return 'Commencez vos recherches par $peoplePrefix $textChannelPrefix $voiceChannelPrefix $communityPrefix pour affiner les résultats.';
  }

  @override
  String get discoverySidebarApps => 'Applis';

  @override
  String get discoverySidebarThemes => 'Thèmes';

  @override
  String get discoverySidebarComingSoon => 'Bientôt';

  @override
  String discoverySidebarComingSoonItem(String itemLabel) {
    return '$itemLabel, bientôt disponible';
  }

  @override
  String get quickSwitcherSectionPeople => 'Personnes';

  @override
  String get quickSwitcherSectionTextChannels => 'Salons textuels';

  @override
  String get quickSwitcherSectionVoiceChannels => 'Salons vocaux';

  @override
  String get quickSwitcherSectionCommunities => 'Communautés';

  @override
  String get quickSwitcherHomeLabel => 'Accueil';

  @override
  String get quickSwitcherDirectMessagesLabel => 'Messages privés';

  @override
  String get quickSwitcherFavoritesLabel => 'Favoris';

  @override
  String get quickSwitcherUserSettingsLabel => 'Paramètres utilisateur';

  @override
  String get quickSwitcherNotificationsLabel => 'Notifications';

  @override
  String get quickSwitcherBookmarksLabel => 'Messages enregistrés';

  @override
  String get savedMessagesEmptyTitle => 'Aucun message enregistré';

  @override
  String get savedMessagesEmptyBody =>
      'Enregistrez des messages pour les retrouver plus tard.';

  @override
  String get savedMessagesEndBody => 'Il n\'y a rien d\'autre à voir ici.';

  @override
  String get savedMessagesRemoveTooltip => 'Retirer des messages enregistrés';

  @override
  String get savedMessagesAddedToast => 'Ajouté aux messages enregistrés';

  @override
  String get savedMessagesRemovedToast => 'Retiré des messages enregistrés';

  @override
  String get quickSwitcherMentionsLabel => 'Mentions';

  @override
  String get quickSwitcherFriendsEmptyTitle => 'Pas encore d\'amis';

  @override
  String get quickSwitcherFriendsEmptyHint => 'Ajoutez un ami pour commencer.';

  @override
  String get quickSwitcherFriendsNoMatchTitle =>
      'Aucun ami ne correspond à cette recherche';

  @override
  String get quickSwitcherFriendsNoMatchHint => 'Essayez un autre nom.';

  @override
  String get uiClose => 'Fermer';

  @override
  String get chatJumpToBottom => 'Aller en bas';

  @override
  String get chatUnreadDividerNew => 'Nouveau';

  @override
  String get uiConfirm => 'Confirmer';

  @override
  String get uiUnderstood => 'Compris';

  @override
  String get uiLoading => 'Chargement';

  @override
  String get uiSearch => 'Rechercher';

  @override
  String get uiStartCall => 'Démarrer l\'appel';

  @override
  String get uiStartVideoCall => 'Démarrer un appel vidéo';

  @override
  String get uiPlay => 'Lire';

  @override
  String get uiPause => 'Pause';

  @override
  String get uiDownload => 'Télécharger';

  @override
  String get uiMoreActions => 'Plus d\'actions';

  @override
  String get uiUnsavedChanges => 'Modifications non enregistrées';

  @override
  String get uiReset => 'Réinitialiser';

  @override
  String get uiUnsavedChangesCareful =>
      'Attention — vous avez des modifications non enregistrées';

  @override
  String get uiSaveChanges => 'Enregistrer les modifications';

  @override
  String get uiOpenColorPicker => 'Ouvrir le sélecteur de couleurs';

  @override
  String get uiSelectPlaceholder => 'Sélectionner';

  @override
  String get uiSearchPlaceholder => 'Rechercher';

  @override
  String get uiNoOptionsFound => 'Aucune option trouvée';

  @override
  String get uiDismissNotification => 'Ignorer la notification';

  @override
  String get uiColorPickerTitle => 'Sélecteur de couleur';

  @override
  String get mentionConfirmTitle => 'Mentionner tout le monde ?';

  @override
  String mentionConfirmEveryoneBody(int count) {
    return 'Cela notifiera $count membres. Continuer ?';
  }

  @override
  String mentionConfirmHereBody(int count) {
    return 'Cela notifiera $count membres en ligne. Continuer ?';
  }

  @override
  String mentionConfirmRoleBody(int count, String roleName) {
    return 'Cela notifiera $count membres ayant le rôle $roleName. Continuer ?';
  }

  @override
  String get mentionConfirmButton => 'Mentionner';

  @override
  String get composerEmojiUnavailable =>
      'Vous ne pouvez pas utiliser cet emoji ici.';

  @override
  String get instanceUrlLabel => 'URL de l\'instance';

  @override
  String get instanceUrlPlaceholder =>
      'Entrez l\'URL de l\'instance (par ex. community.openpak.org)';

  @override
  String get instanceUrlHelper =>
      'Utilisez community.openpak.org pour l\'instance officielle, ou l\'URL exacte d\'une instance auto-hébergée.';

  @override
  String get resetToDefaultInstance => 'Réinitialiser à OpenPak';

  @override
  String get instanceConnect => 'Se connecter';

  @override
  String get instanceConnecting => 'Connexion…';

  @override
  String get instanceConnectFailed => 'Échec de la connexion à l\'instance';

  @override
  String instanceConnectFailedDomain(String domain) {
    return 'Impossible de se connecter à $domain. Réessayez.';
  }

  @override
  String get instanceInvalidDiscoveryResponse =>
      'Impossible de lire la configuration de cette instance. Vérifiez l\'adresse et réessayez.';

  @override
  String instanceOutdatedForClient(String domain) {
    return 'Cette instance n\'est pas à jour pour cette application. Demandez à la personne qui gère $domain de mettre à jour OpenPak.';
  }

  @override
  String instanceRequiresNewerClient(String domain) {
    return '$domain utilise une version de OpenPak plus récente que cette application. Mettez l\'application à jour, puis réessayez.';
  }

  @override
  String instanceInsecureConnection(String domain) {
    return '$domain n\'utilise pas de connexion sécurisée (https). OpenPak ne se connecte en http qu\'aux instances de votre réseau local.';
  }

  @override
  String get instanceCompatibilityTitle =>
      'Impossible d\'utiliser cette instance';

  @override
  String get instanceCompatibilityRetry => 'Réessayer';

  @override
  String get instanceCompatibilityUpdateApp => 'Mettre à jour l’application';

  @override
  String get instanceCompatibilityStatusPagePrompt =>
      'Consultez la page d\'état pour suivre l\'évolution.';

  @override
  String get instanceCompatibilityStatusPageLink => 'page d\'état';

  @override
  String get recentInstances => 'Instances récentes';

  @override
  String removeRecentInstance(String domain) {
    return 'Supprimer $domain des instances récentes';
  }

  @override
  String get instanceSheetTitle => 'Se connecter à une instance';

  @override
  String get changeInstance => 'Changer';

  @override
  String get instanceConnectionRequired =>
      'Connectez-vous à l\'instance pour vous identifier';

  @override
  String get guildNavbarDirectMessages => 'Messages privés';

  @override
  String get guildNavbarExploreDiscoverableCommunities =>
      'Explorer les communautés';

  @override
  String get discoveryExplore => 'Explorer';

  @override
  String get discoveryExplorePublicCommunities =>
      'Explorer les communautés publiques';

  @override
  String get discoveryListingSubheading =>
      'Vous souhaitez lister votre communauté ici ? Postulez si vous remplissez les conditions dans les paramètres de votre communauté > Explorer.';

  @override
  String get discoverySearchCommunities => 'Rechercher des communautés';

  @override
  String get discoveryFilterByLanguage => 'Filtrer par langue';

  @override
  String discoveryFilteringByLanguage(String language) {
    return 'Filtré par $language';
  }

  @override
  String discoverySearchResultsFor(String query) {
    return 'Résultats de recherche pour « $query »';
  }

  @override
  String get discoveryAllLanguages => 'Toutes les langues';

  @override
  String get discoveryAllCategories => 'Tout';

  @override
  String get discoveryCategoryGaming => 'Jeux vidéo';

  @override
  String get discoveryCategoryMusic => 'Musique';

  @override
  String get discoveryCategoryEntertainment => 'Divertissement';

  @override
  String get discoveryCategoryEducation => 'Éducation';

  @override
  String get discoveryCategoryScienceAndTechnology =>
      'Sciences et technologies';

  @override
  String get discoveryCategoryContentCreator => 'Créateur de contenu';

  @override
  String get discoveryCategoryAnimeAndManga => 'Anime et mangas';

  @override
  String get discoveryCategoryMoviesAndTv => 'Films et séries TV';

  @override
  String get discoveryCategoryOther => 'Autre';

  @override
  String get discoveryNoCommunitiesMatch => 'Aucune communauté ne correspond.';

  @override
  String get discoveryJoinCommunity => 'Rejoindre la communauté';

  @override
  String get discoveryOpenCommunity => 'Ouvrir la communauté';

  @override
  String get discoveryPublicCommunity => 'Communauté publique';

  @override
  String discoveryPreviewCommunity(String communityName) {
    return 'Aperçu de $communityName';
  }

  @override
  String get discoveryJoined => 'Rejoint';

  @override
  String discoveryOnlineCount(String count) {
    return '$count en ligne';
  }

  @override
  String discoveryMemberCount(num count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString membres',
      one: '1 membre',
    );
    return '$_temp0';
  }

  @override
  String get discoveryNoDescription => 'Aucune description.';

  @override
  String get discoveryCommunities => 'Communautés';

  @override
  String get discoveryJoinErrorGenericTitle =>
      'Impossible de rejoindre cette communauté';

  @override
  String get discoveryJoinErrorGenericMessage =>
      'Une erreur est survenue. Veuillez réessayer dans un instant.';

  @override
  String get discoveryJoinErrorFullTitle => 'Cette communauté est pleine';

  @override
  String get discoveryJoinErrorFullMessage =>
      'Cette communauté a atteint sa limite de membres, vous ne pouvez donc pas la rejoindre pour le moment.';

  @override
  String get discoveryJoinErrorMaxGuildsTitle =>
      'Vous avez atteint la limite de communautés';

  @override
  String get discoveryJoinErrorMaxGuildsMessage =>
      'Vous avez atteint le nombre maximal de communautés. Quittez-en une et réessayez.';

  @override
  String get discoveryJoinErrorBannedTitle =>
      'Vous ne pouvez pas rejoindre cette communauté';

  @override
  String get discoveryJoinErrorBannedMessage =>
      'Vous avez été banni de cette communauté.';

  @override
  String get discoveryJoinErrorNotAvailableTitle =>
      'Cette communauté n’est plus disponible';

  @override
  String get discoveryJoinErrorNotAvailableMessage =>
      'Cette communauté a peut-être quitté « Explorer » ou désactivé les nouvelles adhésions. Actualisez la page pour qu’elle n’apparaisse plus.';

  @override
  String get discoveryJoinErrorRateLimitTitle => 'Vous allez trop vite';

  @override
  String get discoveryJoinErrorRateLimitMessage =>
      'Veuillez patienter un instant et réessayer.';

  @override
  String get guildNavbarAddCommunity => 'Ajouter une communauté';

  @override
  String get guildNavbarHelp => 'Aide';

  @override
  String get scrollIndicatorNew => 'Nouveau';

  @override
  String get scrollIndicatorNewMessages => 'Nouveaux messages';

  @override
  String guildNavbarCollapseFolder(String folderName) {
    return 'Réduire $folderName';
  }

  @override
  String get guildNavbarGuildSelected => 'Sélectionné';

  @override
  String get guildNavbarGuildUnread => 'non lu';

  @override
  String guildNavbarGuildMentions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mentions',
      one: '$count mention',
    );
    return '$_temp0';
  }

  @override
  String get navigationItemMuted => 'en sourdine';

  @override
  String get authShowPassword => 'Afficher le mot de passe';

  @override
  String get authHidePassword => 'Masquer le mot de passe';

  @override
  String get authCheckStillWorking => 'Toujours en cours…';

  @override
  String get authVerificationFailed =>
      'Impossible de terminer la vérification. Réessayez.';

  @override
  String get chatLoadingMessages => 'Chargement des messages';

  @override
  String get friendsMessageFriend => 'Envoyer un message';

  @override
  String get friendsFriendActions => 'Actions ami';

  @override
  String get friendsAcceptRequest => 'Accepter la demande d’ami';

  @override
  String get friendsDeclineRequest => 'Refuser la demande d\'ami';

  @override
  String get friendsCancelRequest => 'Annuler la demande d\'ami';

  @override
  String get friendsOpenInbox => 'Boîte de réception';

  @override
  String get friendsPageTitle => 'Mes amis';

  @override
  String get friendsActiveNowTitle => 'Actif en ce moment';

  @override
  String get friendsActiveNowEmptyTitle => 'C\'est calme pour l\'instant...';

  @override
  String get friendsActiveNowEmptyBody =>
      'Lorsque vos amis sont actifs dans les salons vocaux, leur activité s\'affiche ici.';

  @override
  String get friendsTabOnline => 'En ligne';

  @override
  String get friendsTabAll => 'Tout';

  @override
  String get friendsTabPending => 'En attente';

  @override
  String get friendsTabBlocked => 'Bloqué';

  @override
  String get friendsSearchOnline => 'Rechercher des amis en ligne';

  @override
  String get friendsSearchAll => 'Rechercher des amis';

  @override
  String get friendsSearchPending => 'Rechercher les demandes en attente';

  @override
  String get friendsSearchBlocked => 'Rechercher des utilisateurs bloqués';

  @override
  String get friendsEmptySearchTitle =>
      'Aucun ami ne correspond à cette recherche';

  @override
  String get friendsEmptySearchBody =>
      'Essayez un autre nom ou vérifiez l\'orthographe.';

  @override
  String get friendsEmptyOnlineTitle => 'Aucun ami en ligne';

  @override
  String get friendsEmptyOnlineBody =>
      'Quand ils seront en ligne, ils apparaîtront ici.';

  @override
  String get friendsEmptyAllTitle => 'Pas encore d\'amis';

  @override
  String get friendsEmptyAllBody =>
      'Là où nous allons, il nous faut plus d\'amis.';

  @override
  String get friendsEmptyPendingTitle => 'Aucune demande en attente';

  @override
  String get friendsEmptyPendingBody =>
      'Les demandes d\'ami en attente s\'affichent ici.';

  @override
  String get friendsEmptyBlockedBody => 'Vous n\'avez bloqué personne.';

  @override
  String get friendsOutgoingStatus => 'Demande d\'ami envoyée';

  @override
  String get friendsBlockedStatus => 'Bloqué';

  @override
  String get profileRemoveFriend => 'Supprimer l\'ami';

  @override
  String get profileUnblockUser => 'Débloquer l\'utilisateur';

  @override
  String get profileAcceptFriendRequest => 'Accepter la demande d’ami';

  @override
  String get profileCancelFriendRequest => 'Annuler la demande d\'ami';

  @override
  String get profileSendFriendRequest => 'Ajouter un ami';

  @override
  String get accountOverflowMenu => 'Options du compte';

  @override
  String get navHome => 'Accueil';

  @override
  String get navNotifications => 'Notifications';

  @override
  String get navYou => 'Vous';

  @override
  String get guildFolderSettingsTitle => 'Paramètres du dossier';

  @override
  String get guildFolderNameLabel => 'Nom du dossier';

  @override
  String get guildFolderColorLabel => 'Couleur du dossier';

  @override
  String get guildFolderShowIconWhenCollapsed =>
      'Afficher l\'icône lorsque le dossier est réduit';

  @override
  String get guildFolderIconLabel => 'Icône du dossier';

  @override
  String get guildFolderDelete => 'Supprimer le dossier';

  @override
  String get guildFolderIconFolder => 'Dossier';

  @override
  String get guildFolderIconStar => 'Étoile';

  @override
  String get guildFolderIconHeart => 'Cœur';

  @override
  String get guildFolderIconBookmark => 'Enregistrer';

  @override
  String get guildFolderIconGameController => 'Manette de jeu';

  @override
  String get guildFolderIconShield => 'Bouclier';

  @override
  String get guildFolderIconMusicNote => 'Note de musique';

  @override
  String get guildFolderMarkAsRead => 'Marquer le dossier comme lu';

  @override
  String get guildBulkMuteCommunities =>
      'Désactiver les notifications des communautés';

  @override
  String get guildBulkUnmuteCommunities =>
      'Réactiver les notifications des communautés';

  @override
  String get guildBulkCommunityNotificationSettings =>
      'Paramètres de notification de la communauté';

  @override
  String get guildBulkCommunityPrivacySettings =>
      'Paramètres de confidentialité de la communauté';

  @override
  String get guildBulkAllowEveryoneAndHere => 'Autoriser @everyone et @here';

  @override
  String get guildBulkAllowRoleMentions => 'Autoriser les mentions de rôle';

  @override
  String get guildBulkEnableMobilePush =>
      'Activer les notifications push sur mobile';

  @override
  String get guildBulkDisableMobilePush =>
      'Désactiver les notifications push sur mobile';

  @override
  String get guildBulkAllowDirectMessages => 'Autoriser les messages privés';

  @override
  String get guildBulkBlockDirectMessages => 'Bloquer les messages privés';

  @override
  String get guildBulkAllowBotDirectMessages =>
      'Autoriser les messages privés des bots';

  @override
  String get guildBulkBlockBotDirectMessages =>
      'Bloquer les messages privés des bots';

  @override
  String get guildNavbarGroupDm => 'MP de groupe';

  @override
  String get guildNavbarCreateChannel => 'Créer un salon';

  @override
  String get guildNavbarChannelType => 'Type de salon';

  @override
  String get guildNavbarTextChannel => 'Salon textuel';

  @override
  String get guildNavbarTextChannelDescription =>
      'Envoyez des messages, des images, des GIF et des émojis';

  @override
  String get guildNavbarVoiceChannel => 'Salon vocal';

  @override
  String get guildNavbarVoiceChannelDescription =>
      'Discutez ensemble avec la voix, la vidéo et le partage d\'écran';

  @override
  String get guildNavbarLinkChannel => 'Salon de lien';

  @override
  String get guildNavbarLinkChannelDescription =>
      'Accès rapide à un site web ou une ressource externe';

  @override
  String get guildNavbarNameLabel => 'Nom';

  @override
  String get guildNavbarNewChannelHint => 'nouveau-salon';

  @override
  String get guildNavbarUrlLabel => 'URL';

  @override
  String get guildNavbarUrlHint => 'https://example.com';

  @override
  String get guildNavbarChannelTypeSelection => 'Sélection du type de salon';

  @override
  String get guildNavbarPrivateChannel => 'Salon privé';

  @override
  String get guildNavbarPrivateChannelDescription =>
      'Seuls les membres et rôles sélectionnés pourront voir ce salon.';

  @override
  String get guildNavbarAddMembersOrRoles => 'Ajouter des membres ou des rôles';

  @override
  String get guildNavbarAddMembersOrRolesHint =>
      'Rechercher des membres ou des rôles';

  @override
  String get guildNavbarCreateCategory => 'Créer une catégorie';

  @override
  String get guildNavbarNewCategoryHint => 'Nouvelle catégorie';

  @override
  String guildNavbarInviteFriendsTo(String communityName) {
    return 'Invitez des amis sur $communityName';
  }

  @override
  String guildNavbarInviteRecipientsChannel(String channelName) {
    return 'Les destinataires seront dirigés vers le salon #$channelName';
  }

  @override
  String get guildNavbarInvitesPausedWarning =>
      'Les invitations sont mises en pause dans cette communauté par un administrateur. Cette invitation peut être créée, mais elle ne pourra pas être acceptée tant que les invitations ne seront pas réactivées.';

  @override
  String get guildNavbarSearchFriends => 'Rechercher des amis';

  @override
  String get guildNavbarNoFriendsYet => 'Pas encore d\'amis';

  @override
  String get guildNavbarNoResults => 'Aucun résultat';

  @override
  String get guildNavbarInviteLinkPrompt =>
      'Ou, envoyez un lien d\'invitation à un ami :';

  @override
  String get guildNavbarInviteLink => 'Lien d\'invitation';

  @override
  String get guildNavbarCopy => 'Copier';

  @override
  String get guildNavbarCopied => 'Copié !';

  @override
  String get guildNavbarInviteExpiresSevenDays =>
      'Votre lien d\'invitation expire dans 7 jours.';

  @override
  String get guildNavbarInviteNeverExpires =>
      'Ce lien d\'invitation n\'expire jamais.';

  @override
  String guildNavbarInviteExpiresIn(String duration) {
    return 'Votre lien d\'invitation expire dans $duration.';
  }

  @override
  String get guildNavbarEditInviteLink => 'Modifier le lien d\'invitation';

  @override
  String get guildNavbarInviteLinkSettings =>
      'Paramètres du lien d\'invitation';

  @override
  String get guildNavbarExpireAfter => 'Expire après';

  @override
  String get guildNavbarMaxUses => 'Nombre max. d\'utilisations';

  @override
  String get guildNavbarGrantTemporaryMembership =>
      'Accorder une adhésion temporaire';

  @override
  String get guildNavbarTemporaryMembershipDescription =>
      'Les membres seront supprimés lorsqu\'ils seront hors ligne, sauf si un rôle est attribué';

  @override
  String get guildNavbarCreateNewLink => 'Créer un nouveau lien';

  @override
  String get guildNavbarSent => 'Envoyé';

  @override
  String get guildNavbarInvite => 'Inviter';

  @override
  String get guildNavbarLeaveCommunityTitle => 'Quitter la communauté';

  @override
  String get guildNavbarLeaveCommunityDescription =>
      'Êtes-vous sûr de vouloir quitter cette communauté ? Vous ne pourrez plus voir aucun message.';

  @override
  String get guildNavbarLeaveCommunityConfirm => 'Quitter la communauté';

  @override
  String get guildNavbarDeleteMyMessagesTitle =>
      'Supprimer vos messages dans cette communauté ?';

  @override
  String get guildNavbarDeleteMyMessagesDescription =>
      'Supprimez définitivement tous les messages que vous avez envoyés ici, dans tous les salons. Impossible d\'annuler.';

  @override
  String get guildNavbarDeleteMyMessagesConfirm => 'Supprimer mes messages';

  @override
  String get guildNavbarDeletedYourMessages => 'Vos messages ont été supprimés';

  @override
  String get guildNavbarCouldNotDeleteYourMessages =>
      'Impossible de supprimer vos messages';

  @override
  String get guildNavbarRemoveOverride => 'Supprimer le réglage spécifique';

  @override
  String guildNavbarMutedUntil(String formattedDate) {
    return 'Muted jusqu\'au $formattedDate';
  }

  @override
  String get channelMutedHint => 'En sourdine';

  @override
  String guildNavbarStaffOnlyAccessible(String productName) {
    return 'Accessible uniquement au personnel $productName';
  }

  @override
  String get guildNavbarInvitesPaused =>
      'Les invitations sont actuellement suspendues dans cette communauté';

  @override
  String get guildNavbarInvitesPausedRaid =>
      'Les invitations sont suspendues suite à un possible raid';

  @override
  String get guildNavbarDurationNever => 'jamais';

  @override
  String get guildNavbarDuration30Minutes => '30 minutes';

  @override
  String get guildNavbarDuration1Hour => '1 heure';

  @override
  String get guildNavbarDuration6Hours => '6 heures';

  @override
  String get guildNavbarDuration12Hours => '12 heures';

  @override
  String get guildNavbarDuration1Day => '1 jour';

  @override
  String get guildNavbarDuration7Days => '7 jours';

  @override
  String guildNavbarDurationSeconds(int count) {
    return '$count secondes';
  }

  @override
  String get guildNavbarNever => 'Jamais';

  @override
  String get guildNavbarNoLimit => 'Aucune limite';

  @override
  String get guildNavbarOneUse => '1 utilisation';

  @override
  String guildNavbarUses(int count) {
    return '$count utilisations';
  }

  @override
  String get guildMenuMarkAsRead => 'Marquer comme lu';

  @override
  String get guildMenuInviteMembers => 'Inviter des membres';

  @override
  String get guildMenuCommunitySettings => 'Paramètres de la communauté';

  @override
  String get guildMenuEditCommunityProfile =>
      'Modifier le profil dans la communauté';

  @override
  String get guildMenuUnmuteCommunity =>
      'Réactiver les notifications de la communauté';

  @override
  String get guildMenuMuteCommunity =>
      'Désactiver les notifications de la communauté';

  @override
  String get guildMenuHideMutedChannels => 'Masquer les salons mis en sourdine';

  @override
  String get guildMenuDebugCommunity => 'Déboguer la communauté';

  @override
  String get guildMenuCopyCommunityId =>
      'Copier l\'identifiant de la communauté';

  @override
  String get guildMenuReportCommunity => 'Signaler la communauté';

  @override
  String guildMenuMutedUntil(String formattedTime) {
    return 'Jusqu\'à $formattedTime';
  }

  @override
  String get guildMenuSettingsGeneral => 'Général';

  @override
  String get guildMenuSettingsRoles => 'Rôles et autorisations';

  @override
  String get guildMenuSettingsEmoji => 'Emoji';

  @override
  String get guildMenuSettingsStickers => 'Stickers';

  @override
  String get guildMenuSettingsSafetyModeration => 'Sécurité et modération';

  @override
  String get guildMenuSettingsActivityLog => 'Journal d’activité';

  @override
  String get guildMenuSettingsWebhooks => 'Webhooks';

  @override
  String get guildMenuSettingsDiscovery => 'Explorer';

  @override
  String get guildMenuSettingsMembers => 'Membres';

  @override
  String get guildMenuSettingsInviteLinks => 'Invitations';

  @override
  String get guildMenuSettingsBans => 'Bannissements';

  @override
  String get guildMenuSettingsChannels => 'Salons';

  @override
  String get guildSettingsNoPermission =>
      'Vous n\'avez pas la permission de voir cet onglet des paramètres.';

  @override
  String get guildSettingsOverviewIconTitle => 'Icône';

  @override
  String get guildSettingsOverviewBannerTitle => 'Bannière';

  @override
  String get guildSettingsOverviewNameTitle => 'Nom';

  @override
  String get guildSettingsOverviewNameHint => 'Ma super communauté';

  @override
  String get guildSettingsCreateRole => 'Créer un rôle';

  @override
  String get guildSettingsRolesListTitle => 'Rôles';

  @override
  String get guildSettingsRolesNewRole => 'Nouveau rôle';

  @override
  String get guildSettingsRolesDeleteRole => 'Supprimer le rôle';

  @override
  String get guildSettingsRolesBackToRoles => 'Retour aux rôles';

  @override
  String get guildSettingsBackToSettings => 'Retour aux paramètres';

  @override
  String guildSettingsRolesEditTitle(String name) {
    return 'Modifier « $name »';
  }

  @override
  String get guildSettingsRolesEditSubtitle =>
      'Configurer les paramètres et les permissions du rôle';

  @override
  String get guildSettingsRolesDisplaySection => 'Affichage';

  @override
  String get guildSettingsRolesRoleName => 'Nom du rôle';

  @override
  String get guildSettingsRolesRoleColor => 'Couleur du rôle';

  @override
  String get guildSettingsRolesRoleColorHelper =>
      'Saisissez une couleur (hex, rgb(), hsl() ou nom) ou utilisez le sélecteur.';

  @override
  String get guildSettingsRolesShowSeparately => 'Afficher ce rôle séparément';

  @override
  String get guildSettingsRolesShowSeparatelyHelper =>
      'Répertorie les membres ayant ce rôle dans leur propre section de la liste des membres.';

  @override
  String get guildSettingsRolesAllowMentions =>
      'Autoriser les mentions pour ce rôle';

  @override
  String guildSettingsRolesAllowMentionsHelper(String permission) {
    return 'Les membres ayant la permission « $permission » peuvent toujours mentionner des rôles, quel que soit ce réglage.';
  }

  @override
  String get guildSettingsRolesRoleIcon => 'Icône du rôle';

  @override
  String get guildSettingsRolesRoleIconHelper =>
      'Importez une image ou choisissez un emoji. À côté du nom de chaque membre s\'affiche l\'icône de son rôle le plus élevé qui en a une.';

  @override
  String guildSettingsRolesRoleIconUploadHint(
    String formats,
    String minimumSize,
    String maxSize,
  ) {
    return '$formats. Au moins $minimumSize, $maxSize maximum.';
  }

  @override
  String get guildSettingsRolesRoleIconUploadAccessibility =>
      'Importer l\'icône du rôle';

  @override
  String guildSettingsRolesRoleIconCurrentEmojiAccessibility(String emojiName) {
    return 'Icône actuelle du rôle, $emojiName';
  }

  @override
  String get guildSettingsRolesRoleIconCurrentImageAccessibility =>
      'Icône actuelle du rôle, image importée';

  @override
  String get guildSettingsRolesRoleIconChooseEmoji => 'Choisir un emoji';

  @override
  String get guildSettingsRolesRoleIconUploadImage => 'Importer une image';

  @override
  String get guildSettingsRolesRoleIconRemove => 'Supprimer l\'icône';

  @override
  String get guildSettingsRolesRoleIconAnimatedError =>
      'Les icônes animées ne sont pas prises en charge. Utilisez une image statique.';

  @override
  String guildSettingsRolesRoleIconUnsupportedTypeError(String formats) {
    return 'Ce type de fichier n\'est pas pris en charge. Les types pris en charge sont $formats.';
  }

  @override
  String get guildSettingsRolesRoleIconLoadError =>
      'Impossible de charger cette image. Essayez-en une autre.';

  @override
  String get guildSettingsRolesRoleIconUsagePreviewMessage =>
      'Voici comment les messages s\'affichent';

  @override
  String roleIconAccessibilityLabel(String roleName) {
    return 'Icône du rôle, $roleName';
  }

  @override
  String get roleIconCropTitle => 'Recadrer l\'icône du rôle';

  @override
  String get roleIconCropSave => 'Enregistrer l\'icône';

  @override
  String get roleIconCropSkip => 'Ignorer le recadrage';

  @override
  String get roleIconCropFailed =>
      'Échec du recadrage de l\'icône. Veuillez réessayer.';

  @override
  String roleIconCropDescription(int minimumWidth, int minimumHeight) {
    return 'Faites glisser pour repositionner l\'icône du rôle et utilisez la molette de défilement ou le pincement pour zoomer. La taille minimale recommandée est de $minimumWidth×$minimumHeight pixels.';
  }

  @override
  String get guildSettingsRolesClearPermissionsHelp =>
      'Utilisez ce bouton pour effacer rapidement toutes les permissions.';

  @override
  String get guildSettingsRolesClearPermissions => 'Effacer les permissions';

  @override
  String get guildSettingsRolesPermissionsSection => 'Permissions';

  @override
  String get guildSettingsRolesSearchPermissions =>
      'Rechercher des permissions';

  @override
  String get guildSettingsRolesDenseLayout => 'Disposition dense';

  @override
  String get guildSettingsRolesComfyLayout => 'Disposition confortable';

  @override
  String get guildSettingsRolesSingleColumn => 'Colonne unique';

  @override
  String get guildSettingsRolesTwoColumns => 'Deux colonnes';

  @override
  String get guildSettingsRolesNoPermissionsFound =>
      'Aucune permission trouvée';

  @override
  String get guildSettingsRolesHoistOrder => 'Ordre d\'affichage';

  @override
  String get guildSettingsRolesResetHoistOrder => 'Réinitialiser par défaut';

  @override
  String get guildSettingsRolesHoistOrderHelp =>
      'Faites glisser les rôles pour personnaliser l\'ordre d\'affichage dans la liste des membres.';

  @override
  String get guildSettingsRolesNoHoistedRoles =>
      'Aucun rôle affiché séparément. Activez « Afficher ce rôle séparément » dans les paramètres d’un rôle pour qu’il apparaisse ici.';

  @override
  String guildSettingsRolesNeedManageRolesPermission(String permission) {
    return 'Vous avez besoin de la permission « $permission » pour modifier ces permissions';
  }

  @override
  String get guildSettingsRolesCannotEditHigherRole =>
      'Vous ne pouvez pas modifier un rôle égal ou supérieur à votre rôle le plus élevé';

  @override
  String get guildSettingsRolesCannotGrantPermission =>
      'Vous ne pouvez pas accorder une permission que vous n’avez pas';

  @override
  String get guildSettingsRolesCannotRemoveOwnPermission =>
      'Vous ne pouvez pas supprimer cette autorisation, car cela vous la retirerait à vous-même';

  @override
  String get guildSettingsRolesUpdatedSuccess => 'Rôles mis à jour';

  @override
  String get guildSettingsRolesCreatedSuccess => 'Rôle créé';

  @override
  String get guildSettingsRolesDeletedSuccess => 'Rôle supprimé avec succès';

  @override
  String get guildSettingsRolesHoistResetSuccess =>
      'Ordre d\'affichage réinitialisé par défaut';

  @override
  String get guildSettingsRolesNameRequiredTitle =>
      'Le nom du rôle est obligatoire';

  @override
  String get guildSettingsRolesNameRequiredBody =>
      'Donnez un nom au rôle avant d\'enregistrer.';

  @override
  String get guildSettingsRolesCreateFailedTitle =>
      'Impossible de créer le rôle';

  @override
  String get guildSettingsRolesUpdateFailedTitle =>
      'Impossible de mettre à jour les rôles';

  @override
  String get guildSettingsRolesDeleteFailedTitle =>
      'Impossible de supprimer le rôle';

  @override
  String guildSettingsRolesDeleteFailedBody(String name) {
    return '« $name » n\'a pas pu être supprimé. Veuillez réessayer.';
  }

  @override
  String get guildSettingsRolesResetHoistFailedTitle =>
      'Impossible de réinitialiser l’ordre d’affichage';

  @override
  String get guildSettingsRolesTryAgainInAMoment =>
      'Réessayez dans un instant.';

  @override
  String guildSettingsRolesDeleteConfirm(String name) {
    return 'Êtes-vous sûr de vouloir supprimer le rôle $name ? Tous les membres ayant ce rôle ne l\'auront plus.';
  }

  @override
  String get permissionCategoryCommunityWide => 'Toute la communauté';

  @override
  String get permissionCategoryMessagesMedia => 'Messages et médias';

  @override
  String get permissionCategoryModeration => 'Modération';

  @override
  String get permissionCategoryChannelAccess => 'Accès aux salons';

  @override
  String get permissionCategoryChannelManagement => 'Gestion des salons';

  @override
  String get permissionCategoryAudioVideo => 'Audio et vidéo';

  @override
  String get permissionAdministrator => 'Administrateur';

  @override
  String get permissionAdministratorDescription =>
      'Accorde toutes les permissions et contourne les restrictions des salons. Permission très sensible.';

  @override
  String get permissionViewActivityLog => 'Voir le journal d\'activité';

  @override
  String get permissionViewActivityLogDescription =>
      'Lire le journal d\'activité de la communauté (modifications et actions de modération).';

  @override
  String get permissionManageCommunity => 'Gérer la communauté';

  @override
  String get permissionManageCommunityDescription =>
      'Modifier les paramètres généraux comme le nom, la description et l\'icône.';

  @override
  String get permissionManageRoles => 'Gérer les rôles';

  @override
  String get permissionManageRolesDescription =>
      'Créer, modifier ou supprimer des rôles inférieurs à votre rôle le plus élevé. Permet également de modifier les permissions spécifiques aux salons.';

  @override
  String get permissionManageChannels => 'Gérer les salons';

  @override
  String get permissionManageChannel => 'Gérer le salon';

  @override
  String get permissionManageChannelDescription =>
      'Renommer et modifier les paramètres de ce salon.';

  @override
  String get permissionManagePermissions => 'Gérer les permissions';

  @override
  String get permissionManagePermissionsDescription =>
      'Modifier les permissions spécifiques aux rôles et aux membres dans ce salon.';

  @override
  String get permissionManageWebhooksChannelDescription =>
      'Créer, modifier ou supprimer des webhooks pour ce salon.';

  @override
  String get permissionViewChannelMembersChannelDescription =>
      'Voir la liste des membres de ce salon.';

  @override
  String get permissionCreateInviteLinksChannelDescription =>
      'Gérez les liens d’invitation pour ce salon.';

  @override
  String get permissionOverwriteDeny => 'Refuser';

  @override
  String get permissionOverwriteInherit => 'Neutre (hérité)';

  @override
  String get permissionOverwriteAllow => 'Autoriser';

  @override
  String get permissionOverwriteSetAllHelp =>
      'Utilisez ces boutons pour définir rapidement toutes les permissions.';

  @override
  String get permissionManageChannelsDescription =>
      'Créer, modifier ou supprimer des salons et des catégories.';

  @override
  String get permissionKickMembers => 'Expulser des membres';

  @override
  String get permissionBanMembers => 'Bannir des membres';

  @override
  String get permissionCreateInviteLinks => 'Créer des liens d\'invitation';

  @override
  String get permissionChangeOwnNickname => 'Modifier son propre surnom';

  @override
  String get permissionChangeOwnNicknameDescription => 'Modifier votre surnom.';

  @override
  String get permissionManageNicknames => 'Gérer les surnoms';

  @override
  String get permissionManageNicknamesDescription =>
      'Modifier les surnoms des autres membres.';

  @override
  String get permissionCreateEmojiStickers =>
      'Créer des emojis et des stickers';

  @override
  String get permissionCreateEmojiStickersDescription =>
      'Importer de nouveaux emojis et stickers et gérer vos propres créations.';

  @override
  String get permissionManageEmojiStickers =>
      'Gérer les emojis et les stickers';

  @override
  String get permissionManageEmojiStickersDescription =>
      'Modifier ou supprimer les emojis et les stickers créés par d’autres membres.';

  @override
  String get permissionManageWebhooks => 'Gérer les webhooks';

  @override
  String get permissionManageWebhooksDescription =>
      'Créer, modifier ou supprimer des webhooks.';

  @override
  String get permissionSendMessages => 'Envoyer des messages';

  @override
  String get permissionSendTtsMessages =>
      'Envoyer des messages de synthèse vocale';

  @override
  String get permissionSendTtsMessagesDescription =>
      'Envoyer des messages vocaux.';

  @override
  String get permissionManageMessages => 'Gérer les messages';

  @override
  String get permissionManageMessagesDescription =>
      'Supprimer les messages des autres membres. L\'épinglage est géré séparément.';

  @override
  String get permissionPinMessages => 'Épingler des messages';

  @override
  String get permissionEmbedLinks => 'Intégrer des liens';

  @override
  String get permissionAttachFiles => 'Joindre des fichiers';

  @override
  String get permissionMentionEveryone => 'Utiliser @everyone/@here et @rôle';

  @override
  String get permissionMentionEveryoneDescription =>
      'Mentionner tout le monde ou n\'importe quel rôle (même si le rôle n\'est pas configuré pour être mentionnable).';

  @override
  String get permissionUseExternalEmoji => 'Utiliser des emojis externes';

  @override
  String get permissionUseExternalEmojiDescription =>
      'Utiliser les emojis d\'autres communautés.';

  @override
  String get permissionUseExternalStickers => 'Utiliser des stickers externes';

  @override
  String get permissionAddReactions => 'Ajouter des réactions';

  @override
  String get permissionAddReactionsDescription =>
      'Ajouter de nouvelles réactions aux messages.';

  @override
  String get permissionBypassSlowmode => 'Ignorer le mode lent';

  @override
  String get permissionBypassSlowmodeDescription =>
      'Ignorer les limites de fréquence des messages par salon.';

  @override
  String get permissionTimeOutMembers =>
      'Appliquer une restriction temporaire aux membres';

  @override
  String get permissionTimeOutMembersDescription =>
      'Empêcher les membres d\'envoyer des messages, de réagir et de rejoindre les conversations vocales pendant une certaine durée.';

  @override
  String get permissionViewChannel => 'Voir le salon';

  @override
  String get permissionViewChannelMembers => 'Voir les membres du salon';

  @override
  String get permissionViewChannelMembersDescription =>
      'Voir la liste des membres des salons de cette communauté.';

  @override
  String get permissionConnect => 'Connecter';

  @override
  String get permissionSpeak => 'Parler';

  @override
  String get permissionStreamVideo => 'Diffuser la vidéo';

  @override
  String get permissionUseVoiceActivity => 'Utiliser l\'activité vocale';

  @override
  String get permissionUseVoiceActivityDescription =>
      'Sans cette permission, « Appuyer pour parler » est requis.';

  @override
  String get permissionPrioritySpeaker => 'Priorité de parole';

  @override
  String get permissionMuteMembers => 'Couper le micro des membres';

  @override
  String get permissionDeafenMembers => 'Désactiver le son des membres';

  @override
  String get permissionMoveMembers => 'Déplacer des membres';

  @override
  String get permissionMoveMembersDescription =>
      'Faites glisser les membres entre les canaux auxquels ils peuvent accéder.';

  @override
  String get permissionSetVoiceRegion => 'Définir la région vocale';

  @override
  String get permissionManageThreads => 'Gérer les fils de discussion';

  @override
  String get permissionManageThreadsDescription =>
      'Renommer, archiver, verrouiller et supprimer des fils, définir leur mode lent et voir les fils privés.';

  @override
  String get permissionCreatePublicThreads => 'Créer des fils publics';

  @override
  String get permissionCreatePublicThreadsDescription =>
      'Créer des fils visibles par toutes les personnes qui peuvent voir le salon.';

  @override
  String get permissionCreatePrivateThreads => 'Créer des fils privés';

  @override
  String get permissionCreatePrivateThreadsDescription =>
      'Créer des fils accessibles uniquement sur invitation.';

  @override
  String get permissionSendMessagesInThreads =>
      'Envoyer des messages dans les fils';

  @override
  String get permissionSendMessagesInThreadsDescription =>
      'Envoyer des messages dans les fils et les publications de forum.';

  @override
  String get permissionCreatePosts => 'Créer des publications';

  @override
  String get permissionCreatePostsDescription =>
      'Permet aux membres de créer des publications dans ce salon.';

  @override
  String get permissionSendMessagesInPosts =>
      'Envoyer des messages dans les publications';

  @override
  String get permissionSendMessagesInPostsDescription =>
      'Permet aux membres d\'envoyer des messages dans les publications.';

  @override
  String get permissionManagePosts => 'Gérer les publications';

  @override
  String get permissionManagePostsDescription =>
      'Permet aux membres de renommer, fermer, verrouiller, épingler et supprimer des publications, ainsi que de modifier leurs étiquettes.';

  @override
  String get threadErrorArchived => 'Ce fil est archivé.';

  @override
  String get threadErrorLocked =>
      'Ce fil est verrouillé. Seuls les modérateurs peuvent y publier ou le rouvrir.';

  @override
  String get threadErrorAlreadyCreated => 'Un fil existe déjà pour ce message.';

  @override
  String get threadErrorMaxActiveThreads =>
      'Cette communauté a atteint sa limite de fils actifs.';

  @override
  String get threadErrorMaxMembers => 'Ce fil a atteint sa limite de membres.';

  @override
  String get threadErrorMaxPinnedPosts =>
      'Une seule publication peut être épinglée dans ce forum.';

  @override
  String get threadErrorMaxForumTags =>
      'Un forum peut avoir 20 tags au maximum.';

  @override
  String get threadErrorTagNamesUnique =>
      'Les noms des tags doivent être uniques.';

  @override
  String get threadErrorNoTagsForEveryone =>
      'Ajoutez un tag que tout le monde peut utiliser avant de rendre les tags obligatoires.';

  @override
  String get threadErrorTagRequired =>
      'Choisissez au moins un tag pour cette publication.';

  @override
  String get threadErrorUnknownTag =>
      'L\'un des tags sélectionnés n\'existe plus.';

  @override
  String get threadErrorInvalidNotificationSettings =>
      'Ces paramètres de notification ne sont pas valides pour un fil.';

  @override
  String get threadErrorSearchIndexNotReady =>
      'Les publications sont encore en cours d\'indexation. Réessayez dans un instant.';

  @override
  String get threadErrorInvalidChannelType =>
      'Cette action n\'est pas disponible dans ce salon.';

  @override
  String get threadCreate => 'Créer un fil';

  @override
  String get threadName => 'Nom du fil';

  @override
  String get threadNameRequired => 'Donnez un nom au fil.';

  @override
  String get threadNewThreadPlaceholder => 'Nouveau fil';

  @override
  String get threadPrivate => 'Fil privé';

  @override
  String get threadPrivateDescription =>
      'Seules les personnes que vous invitez et les modérateurs peuvent voir ce fil.';

  @override
  String get threadStarterMessage => 'Message';

  @override
  String get threadStarterMessagePlaceholder =>
      'Saisissez un message pour démarrer la conversation !';

  @override
  String threadCreateCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Vous pourrez créer un autre fil dans $seconds secondes.',
      one: 'Vous pourrez créer un autre fil dans 1 seconde.',
    );
    return '$_temp0';
  }

  @override
  String threadCreateFailed(String detail) {
    return 'Impossible de créer le fil : $detail';
  }

  @override
  String get threadBrowserTitle => 'Fils';

  @override
  String get threadBrowserActive => 'Actifs';

  @override
  String get threadBrowserArchived => 'Fermés';

  @override
  String get threadBrowserJoined => 'Rejoints';

  @override
  String get threadBrowserOtherActive => 'Autres fils actifs';

  @override
  String get threadBrowserPublic => 'Fils publics';

  @override
  String get threadBrowserPrivate => 'Fils privés';

  @override
  String get threadBrowserEmpty =>
      'Il n\'y a aucun fil. Restez concentré sur une conversation grâce à un fil, un salon textuel temporaire.';

  @override
  String get threadBrowserArchivedEmpty => 'Il n\'y a aucun fil fermé.';

  @override
  String get threadBrowserLoadMore => 'Charger plus';

  @override
  String get threadBrowserSearch => 'Rechercher des fils';

  @override
  String get threadBrowserSearchEmpty => 'Aucun fil ne correspond';

  @override
  String get threadBrowserSearchEmptyHint =>
      'Essayez un autre nom ou consultez l\'autre onglet.';

  @override
  String get threadBrowserSearchFailed =>
      'Impossible de rechercher des fils. Réessayez plus tard.';

  @override
  String get threadBrowserSearchIndexing =>
      'La recherche se prépare pour cette communauté. Nouvel essai dans un instant…';

  @override
  String threadMessageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messages',
      one: '$count message',
    );
    return '$_temp0';
  }

  @override
  String get threadFailedToMentionSomeRoles =>
      'Certains rôles mentionnés n\'ont pas été ajoutés à ce fil.';

  @override
  String get threadMembers => 'Membres du fil';

  @override
  String threadMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count membres',
      one: '1 membre',
    );
    return '$_temp0';
  }

  @override
  String get threadMembersEmpty => 'Personne n\'a encore rejoint ce fil.';

  @override
  String threadRemoveMember(String name) {
    return 'Retirer $name du fil';
  }

  @override
  String get threadJoin => 'Rejoindre le fil';

  @override
  String get threadLeave => 'Quitter le fil';

  @override
  String get threadJoinNotice =>
      'Rejoignez ce fil pour le suivre dans votre liste de salons et recevoir des notifications.';

  @override
  String get threadArchivedNotice =>
      'Ce fil est fermé. Envoyer un message le rouvrira.';

  @override
  String get threadLockedNotice =>
      'Ce fil est verrouillé. Seuls les modérateurs peuvent envoyer des messages.';

  @override
  String get threadArchive => 'Fermer le fil';

  @override
  String get threadUnarchive => 'Rouvrir le fil';

  @override
  String get threadLock => 'Verrouiller le fil';

  @override
  String get threadUnlock => 'Déverrouiller le fil';

  @override
  String get threadDelete => 'Supprimer le fil';

  @override
  String threadDeleteConfirm(String threadName) {
    return 'Êtes-vous sûr de vouloir supprimer $threadName ? Cette action est irréversible.';
  }

  @override
  String get threadDeleted => 'Fil supprimé';

  @override
  String get threadMarkAsRead => 'Marquer comme lu';

  @override
  String get threadMute => 'Désactiver les notifications du fil';

  @override
  String get threadUnmute => 'Réactiver les notifications du fil';

  @override
  String get threadMuted => 'Notifications du fil désactivées';

  @override
  String get threadUnmuted => 'Notifications du fil réactivées';

  @override
  String get threadNotificationSettings => 'Paramètres de notification';

  @override
  String get threadNotificationParentDefault =>
      'Utiliser le paramètre par défaut du salon';

  @override
  String get threadCopyLink => 'Copier le lien';

  @override
  String get threadCopyId => 'Copier l\'ID du fil';

  @override
  String get threadMoreOptions => 'Plus d\'options';

  @override
  String get threadSettings => 'Paramètres du fil';

  @override
  String get threadSettingsSaved => 'Paramètres du fil enregistrés';

  @override
  String get threadAutoArchive => 'Masquer après inactivité';

  @override
  String get threadAutoArchiveDescription =>
      'Le fil n\'apparaît plus dans la liste des salons après cette période d\'inactivité.';

  @override
  String get threadDefaultAutoArchive => 'Masquer par défaut après inactivité';

  @override
  String get threadDefaultAutoArchiveDescription =>
      'Les nouveaux fils n\'apparaissent plus dans la liste des salons après cette période d\'inactivité.';

  @override
  String get threadDefaultSlowmode => 'Mode lent par défaut des fils';

  @override
  String get threadAutoArchiveOneHour => '1 heure';

  @override
  String get threadAutoArchiveOneDay => '24 heures';

  @override
  String get threadAutoArchiveThreeDays => '3 jours';

  @override
  String get threadAutoArchiveOneWeek => '1 semaine';

  @override
  String get threadInvitable => 'Autoriser tout le monde à inviter';

  @override
  String get threadInvitableDescription =>
      'Les membres de ce fil privé peuvent ajouter d\'autres personnes.';

  @override
  String threadStartedBy(String name) {
    return 'Créé par $name';
  }

  @override
  String get threadStarterDeleted => 'Message d\'origine supprimé.';

  @override
  String systemThreadCreated(
    String username,
    String threadLink,
    String allThreadsLink,
  ) {
    return '$username a créé un fil : $threadLink. Voir $allThreadsLink.';
  }

  @override
  String get systemThreadCreatedAllThreadsLink => 'tous les fils';

  @override
  String get systemThreadCreatedThreadFallback => 'un fil';

  @override
  String systemPreviewThreadCreated(String username) {
    return '$username a créé un fil.';
  }

  @override
  String get guildSettingsEmojiEmpty => 'Pas encore d\'émojis personnalisés.';

  @override
  String get guildSettingsStickersEmpty =>
      'Pas encore d\'autocollants personnalisés.';

  @override
  String get guildSettingsModerationVerificationTitle =>
      'Vérification des membres';

  @override
  String get guildSettingsModerationVerificationDescription =>
      'Choisissez les conditions à remplir pour publier ou envoyer des messages privés aux membres de la communauté.';

  @override
  String get guildSettingsModerationVerificationRolesBypass =>
      'Les membres avec des rôles peuvent contourner ces vérifications. Pour les espaces publics, nous recommandons d\'activer la vérification.';

  @override
  String get guildSettingsModerationVerificationDiscoveryNote =>
      'Les communautés présentes dans « Explorer » doivent exiger au minimum la vérification de l’adresse e-mail. Vous ne pouvez pas choisir « Aucune » tant que votre communauté figure dans « Explorer ».';

  @override
  String get guildSettingsModerationMatureTitle =>
      'Contenu pour adultes et avertissements';

  @override
  String get guildSettingsModerationMatureSectionDescription =>
      'Configurez l\'étiquetage du contenu mature et les avertissements de contenu optionnels pour les membres.';

  @override
  String get guildSettingsModerationMatureToggle => 'Contenu pour adultes';

  @override
  String get guildSettingsModerationMatureToggleDescription =>
      'Marquez cette communauté comme contenant du contenu mature.';

  @override
  String get guildSettingsVerificationNone => 'Aucune';

  @override
  String get guildSettingsVerificationNoneDescription =>
      'Aucune vérification n\'est requise.';

  @override
  String get guildSettingsVerificationLow => 'Faible';

  @override
  String get guildSettingsVerificationLowDescription =>
      'Nécessite une adresse e-mail vérifiée.';

  @override
  String get guildSettingsVerificationMedium => 'Moyen';

  @override
  String get guildSettingsVerificationMediumDescription =>
      'Nécessite une adresse e-mail vérifiée et un compte âgé d\'au moins 5 minutes.';

  @override
  String get guildSettingsVerificationHigh => 'Élevé';

  @override
  String get guildSettingsVerificationHighDescription =>
      'Exige les conditions du niveau moyen, ainsi qu’une présence dans la communauté depuis au moins 10 minutes.';

  @override
  String get guildSettingsAuditLogDescription =>
      'Suivre les actions des modérateurs dans toute la communauté.';

  @override
  String get guildSettingsAuditLogEmpty => 'Aucun journal pour l\'instant';

  @override
  String get guildSettingsAuditLogEmptyDescription =>
      'Les actions de modération et les modifications de la communauté apparaîtront ici.';

  @override
  String get guildSettingsAuditLogFilterAllUsers => 'Tous les utilisateurs';

  @override
  String get guildSettingsAuditLogFilterAllActions => 'Toutes les actions';

  @override
  String get guildSettingsAuditLogNoReason => 'Aucune raison n\'a été fournie.';

  @override
  String get guildSettingsAuditLogUnknownUser => 'Utilisateur inconnu';

  @override
  String get guildSettingsAuditLogReason => 'Raison';

  @override
  String get guildSettingsAuditLogSomeone => 'quelqu\'un';

  @override
  String get guildSettingsAuditLogSomething => 'quelque chose';

  @override
  String get guildSettingsAuditLogUnknownEntity => 'entité inconnue';

  @override
  String get guildSettingsAuditLogNothing => 'rien';

  @override
  String get guildSettingsAuditLogUnknownTarget => 'Cible inconnue';

  @override
  String get auditLogActionGuildUpdate => 'Communauté mise à jour';

  @override
  String get auditLogActionChannelCreate => 'Salon créé';

  @override
  String get auditLogActionChannelUpdate => 'Salon mis à jour';

  @override
  String get auditLogActionChannelDelete => 'Salon supprimé';

  @override
  String get auditLogActionThreadCreate => 'Fil créé';

  @override
  String get auditLogActionThreadUpdate => 'Fil mis à jour';

  @override
  String get auditLogActionThreadDelete => 'Fil supprimé';

  @override
  String get auditLogActionChannelOverwriteCreate =>
      'Autorisation de salon ajoutée';

  @override
  String get auditLogActionChannelOverwriteUpdate =>
      'Autorisation de salon mise à jour';

  @override
  String get auditLogActionChannelOverwriteDelete =>
      'Autorisation de salon supprimée';

  @override
  String get auditLogActionMemberKick => 'Membre expulsé';

  @override
  String get auditLogActionMemberPrune => 'Membres purgés';

  @override
  String get auditLogActionMemberBanAdd => 'Membre banni';

  @override
  String get auditLogActionMemberBanRemove => 'Bannissement du membre levé';

  @override
  String get auditLogActionMemberUpdate => 'Membre mis à jour';

  @override
  String get auditLogActionMemberRoleUpdate => 'Rôles du membre mis à jour';

  @override
  String get auditLogActionMemberMove => 'Membre déplacé';

  @override
  String get auditLogActionMemberDisconnect => 'Membre déconnecté';

  @override
  String get auditLogActionBotAdd => 'Bot ajouté';

  @override
  String get auditLogActionRoleCreate => 'Rôle créé';

  @override
  String get auditLogActionRoleUpdate => 'Rôle mis à jour';

  @override
  String get auditLogActionRoleDelete => 'Rôle supprimé';

  @override
  String get auditLogActionInviteCreate => 'Invitation créée';

  @override
  String get auditLogActionInviteUpdate => 'Invitation mise à jour';

  @override
  String get auditLogActionInviteDelete => 'Invitation supprimée';

  @override
  String get auditLogActionWebhookCreate => 'Webhook créé';

  @override
  String get auditLogActionWebhookUpdate => 'Webhook mis à jour';

  @override
  String get auditLogActionWebhookDelete => 'Webhook supprimé';

  @override
  String get auditLogActionEmojiCreate => 'Emoji créé';

  @override
  String get auditLogActionEmojiUpdate => 'Emoji mis à jour';

  @override
  String get auditLogActionEmojiDelete => 'Emoji supprimé';

  @override
  String get auditLogActionStickerCreate => 'Sticker créé';

  @override
  String get auditLogActionStickerUpdate => 'Sticker mis à jour';

  @override
  String get auditLogActionStickerDelete => 'Sticker supprimé';

  @override
  String get auditLogActionMessageDelete => 'Message supprimé';

  @override
  String get auditLogActionMessageBulkDelete => 'Messages supprimés';

  @override
  String get auditLogActionMessagePin => 'Message épinglé';

  @override
  String get auditLogActionMessageUnpin => 'Message désépinglé';

  @override
  String auditLogSummaryGuildUpdate(String actor) {
    return '$actor a mis à jour les paramètres de la communauté.';
  }

  @override
  String auditLogSummaryChannelCreate(String actor, String target) {
    return '$actor a créé le salon $target.';
  }

  @override
  String auditLogSummaryChannelUpdate(String actor, String target) {
    return '$actor a mis à jour le salon $target.';
  }

  @override
  String auditLogSummaryChannelDelete(String actor, String target) {
    return '$actor a supprimé le salon $target.';
  }

  @override
  String auditLogSummaryThreadCreate(String actor, String target) {
    return '$actor a créé le fil $target.';
  }

  @override
  String auditLogSummaryThreadUpdate(String actor, String target) {
    return '$actor a mis à jour le fil $target.';
  }

  @override
  String auditLogSummaryThreadDelete(String actor, String target) {
    return '$actor a supprimé le fil $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreate(String actor, String target) {
    return '$actor a ajouté des autorisations de salon pour $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor a ajouté des autorisations de salon pour $target dans le salon $channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdate(String actor, String target) {
    return '$actor a mis à jour les autorisations de salon pour $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor a mis à jour les autorisations de salon pour $target dans le salon $channel.';
  }

  @override
  String auditLogSummaryChannelOverwriteDelete(String actor, String target) {
    return '$actor a supprimé les autorisations de salon pour $target.';
  }

  @override
  String auditLogSummaryChannelOverwriteDeleteInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor a supprimé les autorisations de salon pour $target dans $channel.';
  }

  @override
  String auditLogSummaryMemberKick(String actor, String target) {
    return '$actor a expulsé $target.';
  }

  @override
  String auditLogSummaryMemberBanAdd(String actor, String target) {
    return '$actor a banni $target.';
  }

  @override
  String auditLogSummaryMemberBanRemove(String actor, String target) {
    return '$actor a débanni $target.';
  }

  @override
  String auditLogSummaryMemberUpdate(String actor, String target) {
    return '$actor a mis à jour $target.';
  }

  @override
  String auditLogSummaryMemberRoleUpdate(String actor, String target) {
    return '$actor a mis à jour les rôles de $target.';
  }

  @override
  String auditLogSummaryMemberPrune(String actor) {
    return '$actor a purgé les membres inactifs.';
  }

  @override
  String auditLogSummaryMemberPruneDays(String actor, int days) {
    return '$actor a purgé les membres inactifs depuis $days jours.';
  }

  @override
  String auditLogSummaryMemberMove(String actor, String target) {
    return '$actor a déplacé $target vers un autre salon vocal.';
  }

  @override
  String auditLogSummaryMemberMoveToChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor a déplacé $target vers $channel.';
  }

  @override
  String auditLogSummaryMemberDisconnect(String actor, String target) {
    return '$actor a déconnecté $target du vocal.';
  }

  @override
  String auditLogSummaryBotAdd(String actor, String target) {
    return '$actor a ajouté le bot $target.';
  }

  @override
  String auditLogSummaryRoleCreate(String actor, String target) {
    return '$actor a créé le rôle $target.';
  }

  @override
  String auditLogSummaryRoleUpdate(String actor, String target) {
    return '$actor a mis à jour le rôle $target.';
  }

  @override
  String auditLogSummaryRoleDelete(String actor, String target) {
    return '$actor a supprimé le rôle $target.';
  }

  @override
  String auditLogSummaryInviteCreate(String actor, String target) {
    return '$actor a créé l\'invitation $target.';
  }

  @override
  String auditLogSummaryInviteCreateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor a créé l\'invitation $target pour le salon $channel.';
  }

  @override
  String auditLogSummaryInviteUpdate(String actor, String target) {
    return '$actor a mis à jour l\'invitation $target.';
  }

  @override
  String auditLogSummaryInviteUpdateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor a mis à jour l\'invitation $target pour le salon $channel.';
  }

  @override
  String auditLogSummaryInviteDelete(String actor, String target) {
    return '$actor a supprimé l\'invitation $target.';
  }

  @override
  String auditLogSummaryInviteDeleteForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor a supprimé l\'invitation $target pour le salon $channel.';
  }

  @override
  String auditLogSummaryWebhookCreate(String actor, String target) {
    return '$actor a créé le webhook $target.';
  }

  @override
  String auditLogSummaryWebhookUpdate(String actor, String target) {
    return '$actor a mis à jour le webhook $target.';
  }

  @override
  String auditLogSummaryWebhookDelete(String actor, String target) {
    return '$actor a supprimé le webhook $target.';
  }

  @override
  String auditLogSummaryEmojiCreate(String actor, String target) {
    return '$actor a ajouté l\'emoji $target.';
  }

  @override
  String auditLogSummaryEmojiUpdate(String actor, String target) {
    return '$actor a mis à jour l\'emoji $target.';
  }

  @override
  String auditLogSummaryEmojiDelete(String actor, String target) {
    return '$actor a supprimé l\'emoji $target.';
  }

  @override
  String auditLogSummaryStickerCreate(String actor, String target) {
    return '$actor a ajouté le sticker $target.';
  }

  @override
  String auditLogSummaryStickerUpdate(String actor, String target) {
    return '$actor a mis à jour le sticker $target.';
  }

  @override
  String auditLogSummaryStickerDelete(String actor, String target) {
    return '$actor a supprimé le sticker $target.';
  }

  @override
  String auditLogSummaryMessageDelete(String actor) {
    return '$actor a supprimé un message.';
  }

  @override
  String auditLogSummaryMessageDeleteInChannel(String actor, String channel) {
    return '$actor a supprimé un message dans $channel.';
  }

  @override
  String auditLogSummaryMessageBulkDelete(String actor) {
    return '$actor a supprimé plusieurs messages.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCount(String actor, int count) {
    return '$actor a supprimé $count messages.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteInChannel(
    String actor,
    String channel,
  ) {
    return '$actor a supprimé plusieurs messages dans $channel.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCountInChannel(
    String actor,
    int count,
    String channel,
  ) {
    return '$actor a supprimé $count messages dans $channel.';
  }

  @override
  String auditLogSummaryMessagePin(String actor) {
    return '$actor a épinglé un message.';
  }

  @override
  String auditLogSummaryMessagePinInChannel(String actor, String channel) {
    return '$actor a épinglé un message dans $channel.';
  }

  @override
  String auditLogSummaryMessageUnpin(String actor) {
    return '$actor a désépinglé un message.';
  }

  @override
  String auditLogSummaryMessageUnpinInChannel(String actor, String channel) {
    return '$actor a désépinglé un message dans $channel.';
  }

  @override
  String auditLogSummaryDefault(String actor, String target) {
    return '$actor a effectué une action d\'audit sur $target.';
  }

  @override
  String auditLogChangeUpdatedFromTo(
    String field,
    String oldValue,
    String newValue,
  ) {
    return 'A mis à jour $field de $oldValue à $newValue.';
  }

  @override
  String auditLogChangeSetTo(String field, String newValue) {
    return 'A défini $field sur $newValue.';
  }

  @override
  String auditLogChangeCleared(String field, String oldValue) {
    return 'A effacé $field (était $oldValue).';
  }

  @override
  String auditLogChangeUpdated(String field) {
    return 'A mis à jour $field.';
  }

  @override
  String auditLogChangeRenamedCommunity(String name) {
    return 'A renommé la communauté en $name.';
  }

  @override
  String get auditLogChangeUpdatedCommunityIcon =>
      'A mis à jour l\'icône de la communauté.';

  @override
  String get auditLogChangePausedInvites => 'A suspendu les invitations.';

  @override
  String get auditLogChangeResumedInvites => 'A réactivé les invitations.';

  @override
  String get auditLogChangeTurnedOnDetachedBanner =>
      'A activé la bannière détachée.';

  @override
  String get auditLogChangeTurnedOffDetachedBanner =>
      'A désactivé la bannière détachée.';

  @override
  String get auditLogChangeAllowedFlexibleChannelNames =>
      'A autorisé les noms de salons textuels flexibles.';

  @override
  String get auditLogChangeDisallowedFlexibleChannelNames =>
      'A cessé d\'autoriser les noms de salons textuels flexibles.';

  @override
  String get auditLogChangeHidOwnerCrown =>
      'A masqué la couronne du propriétaire de la communauté.';

  @override
  String get auditLogChangeShowedOwnerCrown =>
      'A cessé de masquer la couronne du propriétaire de la communauté.';

  @override
  String get auditLogChangeAllowedEmojiCloning =>
      'A autorisé d\'autres personnes à cloner les emojis de cette communauté.';

  @override
  String get auditLogChangeStoppedEmojiCloning =>
      'A cessé d\'autoriser d\'autres personnes à cloner les emojis de cette communauté.';

  @override
  String get auditLogChangeAllowedStickerCloning =>
      'A autorisé d\'autres personnes à cloner les stickers de cette communauté.';

  @override
  String get auditLogChangeStoppedStickerCloning =>
      'A cessé d\'autoriser d\'autres personnes à cloner les stickers de cette communauté.';

  @override
  String auditLogChangeRenamedChannel(String name) {
    return 'A renommé le salon en $name.';
  }

  @override
  String get auditLogChangeClearedTopic => 'A effacé le sujet.';

  @override
  String auditLogChangeUpdatedTopic(String topic) {
    return 'A mis à jour le sujet à $topic.';
  }

  @override
  String get auditLogChangeEnabledMatureContent =>
      'A activé le contenu pour adultes.';

  @override
  String get auditLogChangeDisabledMatureContent =>
      'A désactivé le contenu pour adultes.';

  @override
  String auditLogChangeSetNickname(String nickname) {
    return 'A défini le surnom sur $nickname.';
  }

  @override
  String auditLogChangeRemovedNickname(String nickname) {
    return 'A supprimé le surnom $nickname.';
  }

  @override
  String get auditLogChangeMutedMember => 'A mis le membre en sourdine.';

  @override
  String get auditLogChangeUnmutedMember => 'A retiré la sourdine du membre.';

  @override
  String get auditLogChangeDeafenedMember => 'A rendu le membre sourd.';

  @override
  String get auditLogChangeUndeafenedMember =>
      'A rétabli l\'audition du membre.';

  @override
  String auditLogChangeAddedRoles(String roles) {
    return 'A ajouté $roles.';
  }

  @override
  String auditLogChangeRemovedRoles(String roles) {
    return 'A supprimé $roles.';
  }

  @override
  String auditLogChangeRoleEmojiSet(String emoji) {
    return 'A défini l\'icône du rôle sur $emoji';
  }

  @override
  String auditLogChangeRoleEmojiChanged(String oldEmoji, String newEmoji) {
    return 'A remplacé l\'icône du rôle de $oldEmoji par $newEmoji';
  }

  @override
  String get auditLogChangeRoleEmojiRemoved => 'Supprimé l\'icône du rôle';

  @override
  String get auditLogChangeRoleIconSet =>
      'A défini une icône de rôle personnalisée';

  @override
  String get auditLogChangeRoleIconChanged =>
      'Icône de rôle personnalisée modifiée';

  @override
  String get auditLogChangeRoleIconRemoved =>
      'Supprimé l\'icône personnalisée du rôle';

  @override
  String auditLogOptionChannel(String value) {
    return 'Salon : $value.';
  }

  @override
  String auditLogOptionMessage(String value) {
    return 'Message : $value.';
  }

  @override
  String auditLogOptionInvitedBy(String value) {
    return 'Invité par $value.';
  }

  @override
  String auditLogOptionDeletedMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'A supprimé $count messages.',
      one: 'A supprimé $count message.',
    );
    return '$_temp0';
  }

  @override
  String auditLogOptionRemovedMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'A supprimé $count membres.',
      one: 'A supprimé $count membre.',
    );
    return '$_temp0';
  }

  @override
  String get auditLogOptionInviteNeverExpires =>
      'Cette invitation n\'expire jamais.';

  @override
  String get auditLogOptionTemporaryMembership =>
      'Accorde une adhésion temporaire.';

  @override
  String get auditLogOptionPermanentMembership =>
      'Accorde une adhésion permanente.';

  @override
  String get guildSettingsWebhooksDescription =>
      'Afficher et gérer tous les webhooks configurés pour votre communauté.';

  @override
  String get guildSettingsWebhooksEmpty => 'Aucun webhook';

  @override
  String guildSettingsWebhooksEmptyDescription(String channelSettingsPath) {
    return 'Cette communauté n\'a pas encore de webhooks. Allez dans $channelSettingsPath pour en créer un.';
  }

  @override
  String guildSettingsWebhooksPermissionRequired(String permission) {
    return 'Vous avez besoin de la permission « $permission » pour afficher et modifier les webhooks de cette communauté.';
  }

  @override
  String get guildSettingsWebhooksLoadFailedTitle =>
      'Échec du chargement des webhooks';

  @override
  String get guildSettingsWebhooksLoadFailedDescription =>
      'Une erreur est survenue lors du chargement des webhooks. Veuillez réessayer.';

  @override
  String get guildSettingsWebhooksUpdated => 'Webhooks mis à jour';

  @override
  String get guildSettingsWebhooksUpdateFailed =>
      'Échec de la mise à jour des webhooks';

  @override
  String get guildSettingsUnknownChannel => 'Salon inconnu';

  @override
  String get guildSettingsCopiedUrl => 'URL copiée dans le presse-papiers';

  @override
  String get guildSettingsDiscoveryDescription =>
      'Répertoriez votre communauté dans « Explorer » pour que d\'autres puissent la trouver et la rejoindre.';

  @override
  String get guildSettingsDiscoveryNotEnoughMembersTitle =>
      'Pas assez de membres';

  @override
  String guildSettingsDiscoveryNotEligible(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count membres',
      one: '$count membre',
    );
    return 'Votre communauté doit compter au moins $_temp0 pour figurer dans « Explorer ».';
  }

  @override
  String get guildSettingsDiscoveryStatusLabel => 'Statut :';

  @override
  String get guildSettingsDiscoveryStatusPending => 'En attente';

  @override
  String get guildSettingsDiscoveryStatusApproved => 'Approuvé';

  @override
  String get guildSettingsDiscoveryStatusRejected => 'Rejeté';

  @override
  String get guildSettingsDiscoveryStatusRemoved => 'Supprimé';

  @override
  String guildSettingsDiscoveryReason(String reason) {
    return 'Raison : $reason';
  }

  @override
  String get guildSettingsDiscoveryApprovedInfo =>
      'Votre communauté figure dans « Explorer ». Vous pouvez modifier sa fiche ci-dessous ou la retirer.';

  @override
  String get guildSettingsDiscoveryPendingInfo =>
      'Votre candidature est en attente d’examen. Vous pouvez encore modifier les détails de votre fiche ou retirer votre candidature.';

  @override
  String get guildSettingsDiscoveryCategory => 'Catégorie';

  @override
  String get guildSettingsDiscoveryCategoryHelp =>
      'Choisissez la catégorie qui décrit le mieux votre communauté. Vous pourrez la modifier à tout moment.';

  @override
  String get guildSettingsDiscoveryPrimaryLanguage => 'Langue principale';

  @override
  String get guildSettingsDiscoveryPrimaryLanguageHelp =>
      'La langue la plus parlée dans votre communauté. Elle sert à filtrer les résultats dans « Explorer ».';

  @override
  String get guildSettingsDiscoveryDescriptionField => 'Description';

  @override
  String get guildSettingsDiscoveryDescriptionPlaceholder =>
      'Décrivez votre communauté';

  @override
  String get guildSettingsDiscoveryDescriptionRequired =>
      'Une description est requise.';

  @override
  String guildSettingsDiscoveryDescriptionMinLength(int minLength) {
    return 'La description doit contenir au moins $minLength caractères.';
  }

  @override
  String guildSettingsDiscoveryDescriptionMaxLength(int maxLength) {
    return 'La description ne doit pas dépasser $maxLength caractères.';
  }

  @override
  String get guildSettingsDiscoveryTags => 'Tags personnalisés';

  @override
  String guildSettingsDiscoveryTagsHelp(int maxTags) {
    return 'Jusqu\'à $maxTags tags aident les gens à trouver votre communauté. Ils apparaissent quand les gens font une recherche dans « Explorer ».';
  }

  @override
  String get guildSettingsDiscoveryTagsHint =>
      'Ajoutez une étiquette et appuyez sur Entrée';

  @override
  String get guildSettingsDiscoveryAddTag => 'Ajouter';

  @override
  String guildSettingsDiscoveryRemoveTag(String tag) {
    return 'Supprimer le tag $tag';
  }

  @override
  String get guildSettingsDiscoveryTagErrorTitle =>
      'Impossible d’ajouter le tag';

  @override
  String guildSettingsDiscoveryTagRequirements(int maxLength) {
    return 'Les tags doivent contenir entre 2 et $maxLength caractères alphanumériques.';
  }

  @override
  String guildSettingsDiscoveryTagLimit(int maxTags) {
    return 'Vous ne pouvez ajouter que $maxTags tags.';
  }

  @override
  String get guildSettingsDiscoveryApply => 'Appliquer';

  @override
  String get guildSettingsDiscoverySave => 'Enregistrer';

  @override
  String get guildSettingsDiscoveryWithdraw => 'Retirer';

  @override
  String get guildSettingsDiscoveryApplicationSent =>
      'Candidature à « Explorer » envoyée';

  @override
  String get guildSettingsDiscoveryListingUpdated =>
      'Fiche dans « Explorer » mise à jour';

  @override
  String get guildSettingsDiscoveryApplicationWithdrawn =>
      'Candidature à « Explorer » retirée';

  @override
  String get guildSettingsDiscoveryWithdrawErrorTitle =>
      'Impossible de retirer la candidature';

  @override
  String get guildSettingsDiscoveryWithdrawErrorDescription =>
      'Réessayez dans un instant.';

  @override
  String get guildSettingsMembersSearchHint =>
      'Rechercher par nom d\'utilisateur ou ID';

  @override
  String guildSettingsMembersResultsTitle(int count) {
    return '$count membres';
  }

  @override
  String get guildMembersRecentTitle => 'Membres récents';

  @override
  String guildMembersShowingCount(int displayedCount, int totalCount) {
    return 'Affichage de $displayedCount membres sur $totalCount au total';
  }

  @override
  String get guildMembersSort => 'Trier';

  @override
  String get guildSettingsMembersSortNewest => 'Du plus récent au plus ancien';

  @override
  String get guildMembersSortOldest => 'Du plus ancien au plus récent';

  @override
  String get guildMembersColumnName => 'Nom';

  @override
  String get guildMembersColumnMemberSince => 'Membre depuis';

  @override
  String guildMembersColumnJoinedProduct(String productName) {
    return 'A rejoint $productName';
  }

  @override
  String get guildMembersColumnJoinMethod => 'Méthode d\'adhésion';

  @override
  String get guildMembersColumnRoles => 'Rôles';

  @override
  String get guildMembersFilterMemberSince => 'Filtrer par date d\'arrivée';

  @override
  String get guildMembersFilterJoinedProduct =>
      'Filtrer par date de création du compte';

  @override
  String get guildMembersFilterJoinMethod => 'Filtrer par méthode d\'adhésion';

  @override
  String get guildMembersFilterRoles => 'Filtrer par rôles';

  @override
  String get guildMembersFilterAll => 'Tout';

  @override
  String get guildMembersFilterPast1Hour => 'Dernière heure';

  @override
  String get guildMembersFilterPast24Hours => '24 dernières heures';

  @override
  String get guildMembersFilterPast7Days => '7 derniers jours';

  @override
  String get guildMembersFilterPast2Weeks => '2 dernières semaines';

  @override
  String get guildMembersFilterPast3Weeks => '3 dernières semaines';

  @override
  String get guildMembersFilterPast4Weeks => '4 dernières semaines';

  @override
  String get guildMembersFilterPast3Months => '3 derniers mois';

  @override
  String get guildMembersFilterCustomRange => 'Plage personnalisée...';

  @override
  String get guildMembersDateRangeTitle => 'Plage de dates personnalisée';

  @override
  String get guildMembersDateAfter => 'Après le';

  @override
  String get guildMembersDateBefore => 'Avant le';

  @override
  String get guildMembersClearAll => 'Tout effacer';

  @override
  String get guildMembersRowsPerPage => 'Lignes par page';

  @override
  String get guildMembersEmptySearch =>
      'Personne ne correspond à cette recherche.';

  @override
  String get guildMembersLoadError =>
      'Un problème est survenu lors du chargement des membres. Veuillez réessayer plus tard.';

  @override
  String get guildMembersIndexing => 'Indexation des membres…';

  @override
  String get guildMembersJoinSourceCreator => 'Créateur de la communauté';

  @override
  String get guildMembersJoinSourceInvite => 'Inviter';

  @override
  String guildMembersJoinSourceInviteCode(String code) {
    return 'Invitation ($code)';
  }

  @override
  String guildMembersJoinSourceInvitedBy(String name) {
    return 'Invité par $name';
  }

  @override
  String get guildMembersJoinSourceVanityUrl => 'URL personnalisée';

  @override
  String get guildMembersJoinSourceBotInvite => 'Invitation de bot';

  @override
  String get guildMembersJoinSourcePlatformAdmin => 'Admin de la plateforme';

  @override
  String get guildMembersJoinSourceDiscovery => 'Explorer';

  @override
  String get guildMembersJoinMethodUnknown => 'Inconnu';

  @override
  String get guildMembersCommunityOwner => 'Propriétaire de la communauté';

  @override
  String get guildMembersViewAllRoles => 'Voir tous les rôles';

  @override
  String get guildMembersJoinedJustNow => 'À l\'instant';

  @override
  String guildMembersJoinedMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Il y a $count minute(s)',
      one: 'Il y a 1 minute',
    );
    return '$_temp0';
  }

  @override
  String guildMembersJoinedHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Il y a $count heures',
      one: 'Il y a 1 heure',
    );
    return '$_temp0';
  }

  @override
  String get guildMembersChannelListLabel => 'Membres';

  @override
  String get guildSettingsInvitesTitle => 'Invitations';

  @override
  String get guildSettingsInvitesDescription =>
      'Voir toutes les invitations pour cette communauté. Pour créer une nouvelle invitation, accédez à un salon et utilisez le bouton d\'invitation.';

  @override
  String get guildSettingsInvitesEmpty => 'Aucun lien d\'invitation';

  @override
  String get guildSettingsInvitesEmptyDescription =>
      'Cette communauté n\'a pas encore de liens d\'invitation. Accédez à un salon et créez une invitation pour inviter des personnes.';

  @override
  String get guildSettingsInvitesLoadFailedTitle =>
      'Échec du chargement des invitations';

  @override
  String get guildSettingsInvitesLoadFailedDescription =>
      'Une erreur est survenue lors du chargement des invitations. Veuillez réessayer.';

  @override
  String get guildSettingsInvitesTryAgain => 'Réessayer';

  @override
  String get guildSettingsInvitesShowCreatedDate =>
      'Afficher la date de création au lieu de la date d\'expiration';

  @override
  String get guildSettingsInvitesPauseInvites =>
      'Mettre les invitations en pause';

  @override
  String get guildSettingsInvitesEnableInvites => 'Activer les invitations';

  @override
  String get guildSettingsInvitesPauseForCommunityTitle =>
      'Mettre en pause les invitations pour cette communauté';

  @override
  String get guildSettingsInvitesEnableForCommunityTitle =>
      'Activer les invitations pour cette communauté';

  @override
  String get guildSettingsInvitesPauseConfirmDescription =>
      'Mettre les invitations en pause ? Les nouveaux utilisateurs ne pourront pas rejoindre via les liens d\'invitation tant que vous ne les réactiverez pas. Les membres existants ne seront pas affectés.';

  @override
  String get guildSettingsInvitesEnableConfirmDescription =>
      'Activer les invitations ? Les utilisateurs pourront à nouveau rejoindre cette communauté via des liens d\'invitation.';

  @override
  String get guildSettingsInvitesPause => 'Suspendre';

  @override
  String get guildSettingsInvitesPausedForCommunity =>
      'Les invitations sont suspendues pour cette communauté.';

  @override
  String guildSettingsInvitesPausedBecauseRaid(String productName) {
    return 'Les invitations sont suspendues car $productName a détecté un raid potentiel. Les nouveaux utilisateurs ne peuvent pas rejoindre pour le moment.';
  }

  @override
  String get guildSettingsInvitesLabelInviter => 'Auteur de l’invitation :';

  @override
  String get guildSettingsInvitesLabelChannel => 'Salon :';

  @override
  String get guildSettingsInvitesLabelCode => 'Code :';

  @override
  String get guildSettingsInvitesLabelUses => 'Utilisations :';

  @override
  String get guildSettingsInvitesLabelCreated => 'Créé :';

  @override
  String get guildSettingsInvitesLabelExpires => 'Expire :';

  @override
  String get guildSettingsInvitesUnknown => 'Inconnu';

  @override
  String get guildSettingsInvitesNoCategory => 'Aucune catégorie';

  @override
  String get guildSettingsInvitesExpired => 'Expiré';

  @override
  String get guildSettingsInvitesNever => 'Jamais';

  @override
  String get guildSettingsInvitesCopyLink => 'Copier le lien d\'invitation';

  @override
  String get guildSettingsInvitesRevoke => 'Révoquer l\'invitation';

  @override
  String get guildSettingsInvitesRevokeFailedTitle =>
      'Impossible de révoquer l\'invitation';

  @override
  String get guildSettingsInvitesRevokeFailedDescription =>
      'Le lien pourrait encore fonctionner. Réessayez dans un instant.';

  @override
  String get guildSettingsBansDescription =>
      'Voir et gérer les utilisateurs bannis.';

  @override
  String get guildSettingsBansSearchHint => 'Rechercher des bannissements';

  @override
  String get guildSettingsBansEmpty => 'Aucun utilisateur banni.';

  @override
  String get guildSettingsBanExpiresLabel => 'Expire le';

  @override
  String get guildSettingsBansNoSearchResults =>
      'Aucun bannissement ne correspond à votre recherche.';

  @override
  String get guildSettingsBanDetailsTitle => 'Détails du bannissement';

  @override
  String get guildSettingsBanViewDetails => 'Voir les détails';

  @override
  String get guildSettingsBannedOn => 'Banni le';

  @override
  String get guildSettingsBannedBy => 'Banni par';

  @override
  String get guildSettingsRevokeBanTitle => 'Révoquer le bannissement';

  @override
  String guildSettingsRevokeBanDescription(String displayName) {
    return 'Êtes-vous sûr de vouloir révoquer le bannissement de $displayName ? Il pourra rejoindre la communauté.';
  }

  @override
  String guildSettingsRevokeBanSuccess(String displayName) {
    return 'Bannissement révoqué pour $displayName';
  }

  @override
  String get guildSettingsCommunitySettings => 'Paramètres de la communauté';

  @override
  String get guildSettingsDeleteCommunity => 'Supprimer la communauté';

  @override
  String get guildSettingsDeleteCommunityConfirm =>
      'Voulez-vous vraiment supprimer cette communauté ? Cette action est irréversible. Tous les salons, messages et paramètres seront définitivement supprimés.';

  @override
  String get guildSettingsCommunityDeleted => 'Communauté supprimée';

  @override
  String get guildSettingsDeleteCommunityFailed =>
      'Impossible de supprimer cette communauté';

  @override
  String get guildSettingsCategoryExpressions => 'Expressions';

  @override
  String get guildSettingsCategoryCommunity => 'Communauté';

  @override
  String get guildSettingsCategoryIntegrations => 'Intégrations';

  @override
  String get guildSettingsCategoryPeople => 'Personnes';

  @override
  String get guildSettingsOverviewBrandingTitle => 'Image de marque';

  @override
  String get guildSettingsOverviewBrandingDescription =>
      'Mettez à jour votre icône, votre nom, votre bannière et l\'arrière-plan d\'invitation';

  @override
  String get guildSettingsOverviewBannerUpload => 'Importer une bannière';

  @override
  String get guildSettingsOverviewIdleTitle => 'Paramètres d\'inactivité';

  @override
  String get guildSettingsOverviewIdleDescription =>
      'Configurer le salon AFK et le délai d\'attente';

  @override
  String get guildSettingsOverviewSystemTitle => 'Système et accueil';

  @override
  String get guildSettingsOverviewSystemDescription =>
      'Choisir la destination des messages système et de bienvenue';

  @override
  String get guildSettingsOverviewNotificationsTitle =>
      'Notifications par défaut';

  @override
  String get guildSettingsOverviewNotificationsLargeGuild =>
      'Les communautés de plus de 250 personnes sont automatiquement réglées sur « Mentions seulement ». Votre réglage d\'origine est conservé et sera restauré si la communauté compte moins de 250 membres.';

  @override
  String get guildSettingsOverviewFlexibleNames =>
      'Autoriser les noms de salons textuels flexibles';

  @override
  String get guildSettingsOverviewHideOwnerCrown =>
      'Masquer la couronne du propriétaire de la communauté';

  @override
  String get guildSettingsOverviewDetachedBanner => 'Bannière détachée';

  @override
  String get guildSettingsOverviewDetachedBannerHint =>
      'Affiche la bannière dans sa propre section sous l\'en-tête de la communauté.';

  @override
  String get guildSettingsOverviewUploadIcon => 'Importer une icône';

  @override
  String get guildSettingsOverviewRemoveImage => 'Supprimer';

  @override
  String get guildSettingsOverviewSplashTitle =>
      'Arrière-plan de l\'invitation';

  @override
  String get guildSettingsOverviewEmbedSplashTitle =>
      'Arrière-plan de l’aperçu d’invitation dans le chat';

  @override
  String get guildSettingsOverviewUploadBackground =>
      'Importer une image de fond';

  @override
  String get guildSettingsOverviewNoCommunityBanner =>
      'Aucune bannière de communauté';

  @override
  String get guildSettingsOverviewNoInviteBackground =>
      'Pas d\'arrière-plan d\'invitation';

  @override
  String get guildSettingsOverviewInvitePreviewTitle => 'Aperçu';

  @override
  String get guildSettingsOverviewInvitePreviewHint =>
      'Voir à quoi ressemble votre invitation pour les visiteurs.';

  @override
  String get guildSettingsOverviewTextChannelNamesTitle =>
      'Noms des salons textuels';

  @override
  String get guildSettingsOverviewOwnerCrownTitle =>
      'Couronne du propriétaire de la communauté';

  @override
  String get guildSettingsOverviewOwnerCrownDescription =>
      'Configurez si l\'icône de la couronne est affichée à côté du propriétaire de la communauté';

  @override
  String get guildSettingsSplashCardAlignment => 'Alignement de la carte';

  @override
  String get guildSettingsSplashAlignmentCenter => 'Centrer';

  @override
  String get guildSettingsSplashAlignmentLeft => 'Gauche';

  @override
  String get guildSettingsSplashAlignmentRight => 'Droite';

  @override
  String get guildSettingsSplashAlignmentHint =>
      'S\'applique uniquement aux écrans larges.';

  @override
  String get permissionReadMessageHistory => 'Voir l\'historique des messages';

  @override
  String guildSettingsOverviewMessageHistoryTitle(String permission) {
    return 'Définir ce que les utilisateurs sans \"$permission\" peuvent voir';
  }

  @override
  String guildSettingsOverviewMessageHistoryDescription(String permission) {
    return 'Utilisez une fenêtre dédiée pour définir une date seuil d\'historique des messages pour les membres qui n\'ont pas la permission $permission.';
  }

  @override
  String get guildSettingsOverviewMessageHistoryOpen =>
      'Ouvrir le réglage de la date limite de l’historique des messages';

  @override
  String get guildSettingsMessageHistoryThresholdTitle =>
      'Date limite de l’historique des messages';

  @override
  String get guildSettingsMessageHistoryThresholdEnable =>
      'Activer la date limite de l’historique des messages';

  @override
  String get guildSettingsMessageHistoryThresholdDate => 'Date limite';

  @override
  String get guildSettingsMessageHistoryThresholdDateHint =>
      'Les membres sans Lire l\'historique des messages peuvent voir les messages envoyés après cette date.';

  @override
  String get guildSettingsMessageHistoryThresholdUpdated =>
      'Date limite de l’historique des messages mise à jour';

  @override
  String get guildSettingsOverviewFlexibleNamesHint =>
      'Autoriser les majuscules et les espaces dans les noms des salons textuels. Si cette option est désactivée, seules les minuscules, les tirets et les tirets bas sont autorisés.';

  @override
  String get guildSettingsOverviewHideOwnerCrownHint =>
      'Masque l\'icône de la couronne à côté du propriétaire de la communauté sur toutes les interfaces.';

  @override
  String get guildSettingsAnimatedIconRequiresFeature =>
      'Les icônes animées nécessitent la fonctionnalité de communauté Icône animée.';

  @override
  String get guildSettingsAnimatedBannerRequiresFeature =>
      'Les bannières animées nécessitent la fonctionnalité de communauté Bannière animée.';

  @override
  String get guildSettingsAfkChannel => 'Salon AFK / inactif';

  @override
  String get guildSettingsAfkChannelHint =>
      'Déplacez les membres vers ce salon lorsqu\'ils sont AFK.';

  @override
  String get guildSettingsNoAfkChannel => 'Aucun salon AFK';

  @override
  String get guildSettingsAfkTimeout => 'Délai d\'inactivité';

  @override
  String get guildSettingsAfkTimeout1Min => '1 minute';

  @override
  String get guildSettingsAfkTimeout5Min => '5 minutes';

  @override
  String get guildSettingsAfkTimeout15Min => '15 minutes';

  @override
  String get guildSettingsAfkTimeout30Min => '30 minutes';

  @override
  String get guildSettingsAfkTimeout1Hour => '1 heure';

  @override
  String guildSettingsAfkTimeoutSeconds(int seconds) {
    return '$seconds secondes';
  }

  @override
  String get guildSettingsSystemChannel => 'Salon de destination';

  @override
  String get guildSettingsSystemChannelHint =>
      'Les messages de bienvenue et système apparaîtront ici.';

  @override
  String get guildSettingsNoSystemChannel => 'Aucun salon système';

  @override
  String get guildSettingsHideJoinMessages =>
      'Masquer les messages de bienvenue';

  @override
  String get guildSettingsHideJoinMessagesHint =>
      'Supprime les messages de bienvenue dans le salon de destination.';

  @override
  String get guildSettingsDefaultNotifications =>
      'Paramètres de notification par défaut';

  @override
  String get guildSettingsNotificationsAll => 'Tous les messages';

  @override
  String get guildSettingsNotificationsAllDescription =>
      'Notifier pour tous les messages';

  @override
  String get guildSettingsNotificationsMentions => 'Mentions uniquement';

  @override
  String get guildSettingsNotificationsMentionsDescription =>
      'Notifier uniquement pour les mentions';

  @override
  String get guildSettingsOverviewSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. 10 Mo max. Minimum : 960 x 540 px (16:9)';

  @override
  String get guildSettingsOverviewEmbedSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. 10 Mo max. Minimum : 960 x 540 px (16:9). S\'affiche dans les aperçus d\'invitation dans le chat.';

  @override
  String get guildSettingsModerationContentFilterTitle => 'Filtrage du contenu';

  @override
  String get guildSettingsModerationContentFilterDescription =>
      'Analyser automatiquement les messages à la recherche de contenu explicite dans les salons qui ne sont pas marqués comme réservés aux adultes.';

  @override
  String get guildSettingsModerationContentFilterDiscoveryNote =>
      'Les communautés présentes dans « Explorer » doivent analyser les messages de tous les membres. Vous ne pouvez pas modifier ce paramètre tant que votre communauté figure dans « Explorer ».';

  @override
  String get guildSettingsContentFilterOff => 'Désactivé';

  @override
  String get guildSettingsContentFilterOffDescription =>
      'Laisser la communauté s\'auto-modérer';

  @override
  String get guildSettingsContentFilterNoRole =>
      'Filtrer les membres sans rôle';

  @override
  String get guildSettingsContentFilterNoRoleDescription =>
      'Suggéré pour la plupart des communautés';

  @override
  String get guildSettingsContentFilterAll => 'Filtrer tout le monde';

  @override
  String get guildSettingsContentFilterAllDescription =>
      'Protection maximale pour les espaces familiaux';

  @override
  String get guildSettingsContentWarningToggle =>
      'Afficher un avertissement de contenu';

  @override
  String get guildSettingsContentWarningToggleDescription =>
      'Active une invite de consentement avant d\'entrer dans un salon.';

  @override
  String get guildSettingsContentWarningText =>
      'Texte d\'avertissement personnalisé';

  @override
  String get guildSettingsContentWarningTextPlaceholder =>
      'Ce contenu est sensible.';

  @override
  String get guildSettingsModeration2faTitle => 'Exigence de la 2FA';

  @override
  String get guildSettingsModeration2faDescription =>
      'Exigez l\'authentification à deux facteurs pour les modérateurs avant qu\'ils ne puissent bannir, expulser, mettre en sourdine ou supprimer des messages.';

  @override
  String get guildSettingsModeration2faSwitchLabel =>
      'Exiger la 2FA pour les actions de modération';

  @override
  String get guildSettingsModeration2faEnableFirstTooltip =>
      'Activez l\'authentification à deux facteurs sur votre compte pour modifier ce paramètre';

  @override
  String get guildSettingsEmojiSearchHint => 'Rechercher des emojis';

  @override
  String get guildSettingsEmojiUploadTitle => 'Importer un emoji';

  @override
  String get guildSettingsEmojiSlotsTitle => 'Emplacements d\'emojis';

  @override
  String get guildSettingsEmojiDropZone =>
      'Faites glisser et déposez les fichiers d\'emoji ici';

  @override
  String get guildSettingsEmojiLoadFailed =>
      'Échec du chargement des emojis. Veuillez réessayer plus tard.';

  @override
  String get guildSettingsEmojiSearchEmpty =>
      'Aucun emoji ne correspond à votre recherche.';

  @override
  String get guildSettingsEmojiSlotsFull =>
      'Vous avez atteint le nombre maximal d\'emojis. Supprimez des emojis existants pour libérer de l\'espace.';

  @override
  String guildSettingsEmojiUploadRequirements(String maxSize) {
    return 'Les noms des emojis doivent comporter au moins 2 caractères et peuvent utiliser des lettres, des chiffres et des tirets bas. Les emojis doivent avoir une taille inférieure à $maxSize. Les images statiques sont redimensionnées à 128 x 128 pixels et compressées automatiquement. Les emojis animés et les SVG doivent déjà respecter cette limite.';
  }

  @override
  String get guildSettingsEmojiSomeFailedTitle =>
      'Certains emojis n’ont pas pu être ajoutés';

  @override
  String get guildSettingsEmojiRenameTitle => 'Renommer l\'emoji';

  @override
  String get guildSettingsEmojiRenameHint =>
      '2 à 32 caractères, lettres, chiffres, tirets bas.';

  @override
  String get guildSettingsEmojiColumnName => 'Nom';

  @override
  String get guildSettingsEmojiColumnUploader => 'Ajouté par';

  @override
  String get guildSettingsEmojiDeleteTitle => 'Supprimer l\'emoji';

  @override
  String guildSettingsEmojiDeleteBody(String name) {
    return 'Supprimer :$name: ? Cette action est irréversible.';
  }

  @override
  String get guildSettingsEmojiPurgeLabel =>
      'Purger cet emoji du stockage et du CDN';

  @override
  String get guildSettingsEmojiNameTooShort =>
      'Le nom de l\'emoji doit contenir au moins 2 caractères';

  @override
  String get guildSettingsEmojiNameTooLong =>
      'Le nom de l\'emoji doit contenir au maximum 32 caractères';

  @override
  String get guildSettingsEmojiInvalidNameTitle => 'Nom d’emoji non valide';

  @override
  String get guildSettingsEmojiRenameFailedTitle =>
      'Impossible de renommer cet emoji';

  @override
  String get guildSettingsEmojiDeleteFailedTitle =>
      'Impossible de supprimer cet emoji';

  @override
  String get guildSettingsCloneEmojiTitle =>
      'Autoriser d\'autres utilisateurs à cloner vos émojis';

  @override
  String get guildSettingsCloneEmojiDescription =>
      'Lorsque cette option est activée, les membres d\'autres communautés peuvent utiliser le raccourci \" Cloner \" en un clic dans l\'application pour vos emojis personnalisés. Cela ne les empêche pas d\'enregistrer l\'image et de la télécharger eux-mêmes.';

  @override
  String get guildSettingsCloneStickerTitle =>
      'Autoriser les autres à cloner vos autocollants';

  @override
  String get guildSettingsCloneStickerDescription =>
      'Lorsque cette option est activée, les membres d\'autres communautés peuvent utiliser le raccourci \" Cloner \" en un clic dans l\'application sur vos autocollants personnalisés. Cela ne les empêche pas d\'enregistrer l\'image et de la télécharger eux-mêmes.';

  @override
  String guildSettingsClonePermissionHint(String permission) {
    return 'Seuls les membres ayant la permission « $permission » peuvent modifier ceci.';
  }

  @override
  String get guildSettingsCloneEmojiUpdateFailed =>
      'Impossible de mettre à jour le clonage des emojis';

  @override
  String get guildSettingsCloneStickerUpdateFailed =>
      'Impossible de modifier le clonage des stickers';

  @override
  String guildSettingsNonAnimatedEmoji(int count) {
    return 'Émojis non animés ($count)';
  }

  @override
  String guildSettingsAnimatedEmoji(int count) {
    return 'Émojis animés ($count)';
  }

  @override
  String get guildSettingsStickersSearchHint => 'Rechercher des stickers';

  @override
  String get guildSettingsStickerSlotsTitle => 'Emplacements de stickers';

  @override
  String get guildSettingsStickerUploadTitle => 'Importer un sticker';

  @override
  String get guildSettingsStickerDropZone =>
      'Faites glisser et déposez un fichier de sticker ici (un à la fois)';

  @override
  String get guildSettingsStickerDensity => 'Densité des stickers';

  @override
  String get guildSettingsStickerDensityCozy => 'Confortable';

  @override
  String get guildSettingsStickerDensityCompact => 'Compact';

  @override
  String get guildSettingsStickersLoadFailedTitle =>
      'Échec du chargement des stickers';

  @override
  String get guildSettingsStickersLoadFailedBody =>
      'Une erreur est survenue lors du chargement des stickers. Veuillez réessayer.';

  @override
  String get guildSettingsStickersSearchEmpty =>
      'Aucun sticker ne correspond à votre recherche.';

  @override
  String get guildSettingsStickerSlotsFull =>
      'Vous avez atteint le nombre maximal de stickers. Supprimez des stickers existants pour faire de la place.';

  @override
  String guildSettingsStickerUploadRequirements(String maxSize) {
    return 'Les stickers sont enregistrés en 320 × 320 pixels et doivent peser moins de $maxSize. Les images statiques sont redimensionnées et compressées automatiquement. Les stickers animés et les SVG doivent déjà respecter cette limite.';
  }

  @override
  String get guildSettingsStickerAddTitle => 'Ajouter un sticker';

  @override
  String get guildSettingsStickerEditTitle => 'Modifier le sticker';

  @override
  String get guildSettingsStickerNameLabel => 'Nom';

  @override
  String get guildSettingsStickerNameHint => 'Mon super sticker';

  @override
  String get guildSettingsStickerDescriptionLabel => 'Description';

  @override
  String get guildSettingsStickerDescriptionHint => 'Décrivez le sticker';

  @override
  String guildSettingsStickerTagsLabel(int count, int limit) {
    return 'Étiquettes ($count/$limit)';
  }

  @override
  String get guildSettingsStickerTagHint => 'Ajouter une étiquette';

  @override
  String get guildSettingsStickerTagAdd => 'Ajouter';

  @override
  String get guildSettingsStickerNameRequired => 'Le nom est obligatoire';

  @override
  String get guildSettingsStickerNameTooShort =>
      'Le nom doit contenir au moins 2 caractères';

  @override
  String get guildSettingsStickerNameTooLong =>
      'Le nom doit contenir 30 caractères ou moins';

  @override
  String get guildSettingsStickerDescriptionTooLong =>
      'La description doit contenir 500 caractères ou moins';

  @override
  String get guildSettingsStickerCreateFailedTitle =>
      'Impossible de créer ce sticker';

  @override
  String get guildSettingsStickerDeleteTitle => 'Supprimer le sticker';

  @override
  String guildSettingsStickerDeleteBody(String name) {
    return 'Supprimer « $name » ? Cette action est irréversible.';
  }

  @override
  String get guildSettingsStickerPurgeLabel =>
      'Purger ce sticker du stockage et du CDN';

  @override
  String get guildSettingsStickerDeleteFailedTitle =>
      'Impossible de supprimer cet autocollant';

  @override
  String guildSettingsWebhooksInfo(String channelSettingsPath) {
    return 'Pour créer un webhook, ouvrez $channelSettingsPath. Vous pouvez modifier et organiser les webhooks existants ici.';
  }

  @override
  String get guildSettingsBannedUsersTitle => 'Utilisateurs bannis';

  @override
  String get guildSettingsInvitesTableInviter => 'Auteur de l’invitation';

  @override
  String get guildSettingsInvitesTableChannel => 'Salon';

  @override
  String get guildSettingsInvitesTableCode => 'Code';

  @override
  String get guildSettingsInvitesTableUses => 'Utilisations';

  @override
  String get guildSettingsInvitesTableCreated => 'Créé';

  @override
  String get guildSettingsInvitesTableExpires => 'Expire le';

  @override
  String get guildSettingsAuditLogFilterUser => 'Filtrer par utilisateur';

  @override
  String get guildSettingsAuditLogFilterAction => 'Filtrer par action';

  @override
  String get createDm => 'Créer un MP';

  @override
  String get createGroupDm => 'Créer une conversation de groupe';

  @override
  String get createDmNewMessage => 'Nouveau message';

  @override
  String get createDmSelectFriends => 'Sélectionner des amis';

  @override
  String get createDmChooseFriendsSubtitle =>
      'Choisissez des amis à qui envoyer un message.';

  @override
  String get createDmSearchFriends => 'Rechercher des amis';

  @override
  String get createDmNoFriendsFound => 'Aucun ami trouvé';

  @override
  String get createDmNoFriendsYet => 'Vous n\'avez pas encore d\'amis';

  @override
  String get createDmClaimToStartDms =>
      'Finalisez votre inscription pour démarrer des conversations privées.';

  @override
  String get createDmVerifyToStartDms =>
      'Vérifiez votre adresse e-mail pour démarrer des conversations privées.';

  @override
  String get createDmVerifyYourEmail => 'Vérifiez votre e-mail';

  @override
  String get createDmNewGroup => 'Nouveau groupe';

  @override
  String createDmCreateGroupWithRecipient(String userName) {
    return 'Créer un nouveau groupe avec $userName';
  }

  @override
  String get createDmConfirmNewGroup => 'Confirmer le nouveau groupe';

  @override
  String get createDmCreateNewGroup => 'Créer un nouveau groupe';

  @override
  String createDmRemoveFriend(String displayName) {
    return 'Supprimer $displayName';
  }

  @override
  String get createDmDuplicateGroupDescription =>
      'Vous avez déjà un groupe avec ces utilisateurs. Voulez-vous vraiment en créer un nouveau ? C\'est possible aussi !';

  @override
  String get createDmNoActivityYet => 'Aucune activité pour l\'instant';

  @override
  String get createDmSomeUsersCantBeAdded =>
      'Certains utilisateurs ne peuvent pas être ajoutés';

  @override
  String get createDmCreateWithoutThem => 'Créer sans eux';

  @override
  String get createDmUnaddableIntro =>
      'Les personnes suivantes ne peuvent pas être ajoutées à cette conversation de groupe :';

  @override
  String createDmUnaddableProceed(int count) {
    return 'Créer la conversation de groupe avec les $count destinataire(s) restant(s) et ignorer les autres ?';
  }

  @override
  String get createDmUnaddableNoneRemaining =>
      'Il ne reste aucun destinataire avec qui créer une conversation de groupe.';

  @override
  String get createDmUnaddableUserNotFound => 'Utilisateur introuvable';

  @override
  String get createDmUnaddableBlocked =>
      'Vous ne pouvez pas envoyer de message à cet utilisateur';

  @override
  String get createDmUnaddableNotFriends => 'Pas dans votre liste d\'amis';

  @override
  String get createDmUnaddableGroupDisabled =>
      'N’autorise pas l’ajout aux conversations de groupe';

  @override
  String get dmListMessagesTitle => 'Messages';

  @override
  String get dmListDirectMessagesTitle => 'Messages privés';

  @override
  String get dmListFriendsButton => 'Amis';

  @override
  String get keybindsSearchShortcuts => 'Rechercher des raccourcis';

  @override
  String get keybindSectionDefaults => 'Défauts';

  @override
  String get keybindSectionMessages => 'Messages';

  @override
  String get keybindSectionNavigation => 'Navigation';

  @override
  String get keybindSectionDragAndDrop => 'Glisser-déposer';

  @override
  String get keybindSectionChat => 'Discussion';

  @override
  String get keybindSectionVoiceAndVideo => 'Audio et vidéo';

  @override
  String get keybindSectionMisc => 'Divers';

  @override
  String get keybindActionShowShortcutsList =>
      'Afficher la liste des raccourcis clavier';

  @override
  String get keybindActionCopyText => 'Copier le texte';

  @override
  String get keybindActionMarkUnread => 'Marquer comme non lu';

  @override
  String get keybindActionFocusTextarea =>
      'Mettre le focus sur la zone de texte';

  @override
  String get keybindActionSwitchCommunities => 'Changer de communauté';

  @override
  String get keybindActionSwitchChannels => 'Changer de salon';

  @override
  String get keybindActionHistoryBack =>
      'Revenir dans l’historique des salons consultés';

  @override
  String get keybindActionHistoryForward =>
      'Avancer dans l’historique des salons consultés';

  @override
  String get keybindActionJumpUnreadChannels =>
      'Passer d\'un salon non lu à l\'autre';

  @override
  String get keybindActionJumpMentionChannels =>
      'Passer d\'un salon non lu à l\'autre avec des mentions';

  @override
  String get keybindActionJumpCurrentCall => 'Afficher l’appel en cours';

  @override
  String get keybindActionToggleLastGuildDms =>
      'Basculer entre la dernière communauté et les MP';

  @override
  String get keybindActionPreviousCommunityOrDms =>
      'Passer à la communauté ou aux messages privés précédents';

  @override
  String get keybindActionNextCommunityOrDms =>
      'Passer à la communauté ou aux messages privés suivants';

  @override
  String get keybindActionGoToDms => 'Aller aux messages privés';

  @override
  String get keybindActionGoToFirstCommunity =>
      'Aller à la première communauté';

  @override
  String get keybindActionGoToSecondCommunity =>
      'Aller à la deuxième communauté';

  @override
  String get keybindActionGoToThirdCommunity =>
      'Aller à la troisième communauté';

  @override
  String get keybindActionGoToFourthCommunity =>
      'Aller à la quatrième communauté';

  @override
  String get keybindActionGoToFifthCommunity =>
      'Aller à la cinquième communauté';

  @override
  String get keybindActionGoToSixthCommunity => 'Aller à la sixième communauté';

  @override
  String get keybindActionGoToSeventhCommunity =>
      'Aller à la septième communauté';

  @override
  String get keybindActionGoToEighthCommunity =>
      'Aller à la huitième communauté';

  @override
  String get keybindActionToggleQuickSwitcher =>
      'Ouvrir/fermer le Sélecteur rapide';

  @override
  String get keybindActionCreateOrJoinCommunity =>
      'Créer ou rejoindre une communauté';

  @override
  String get keybindActionStartDragAndDrop => 'Démarrer le glisser-déposer';

  @override
  String get keybindActionMove => 'Déplacer';

  @override
  String get keybindActionDropItem => 'Déposer l\'objet';

  @override
  String get keybindActionCancel => 'Annuler';

  @override
  String get keybindActionMarkCommunityRead =>
      'Marquer la communauté comme lue';

  @override
  String get keybindActionMarkChannelRead => 'Marquer le salon comme lu';

  @override
  String get keybindActionStartGroupDm => 'Démarrer une conversation de groupe';

  @override
  String get keybindActionTogglePinnedMessages =>
      'Afficher/masquer les messages épinglés';

  @override
  String get keybindActionToggleInbox =>
      'Afficher/masquer la boîte de réception';

  @override
  String get keybindActionMarkTopInboxRead =>
      'Marquer le premier salon de la boîte de réception comme lu';

  @override
  String get keybindActionMarkAllInboxRead =>
      'Marquer tous les salons de la boîte de réception comme lus';

  @override
  String get keybindActionToggleMemberList =>
      'Afficher/masquer la liste des membres ou le chat vocal';

  @override
  String get keybindActionToggleEmojiPicker =>
      'Ouvrir/fermer le sélecteur d\'emojis';

  @override
  String get keybindActionToggleGifPicker =>
      'Ouvrir/fermer le sélecteur de GIF';

  @override
  String get keybindActionToggleStickerPicker =>
      'Ouvrir/fermer le sélecteur de stickers';

  @override
  String get keybindActionScrollChatUp => 'Faire défiler le chat vers le haut';

  @override
  String get keybindActionScrollChatDown =>
      'Faire défiler la discussion vers le bas';

  @override
  String get keybindActionJumpOldestUnread =>
      'Aller au plus ancien message non lu';

  @override
  String get keybindActionFocusComposer =>
      'Placer le focus dans la zone de texte';

  @override
  String get keybindActionUploadFile => 'Importer un fichier';

  @override
  String get keybindActionCopyChannelLink => 'Copier le lien du salon';

  @override
  String get keybindActionToggleSavedMedia =>
      'Afficher/masquer les médias enregistrés';

  @override
  String get keybindActionSendVoiceMessage => 'Envoyer un message vocal';

  @override
  String get keybindActionAnswerCall => 'Répondre à l\'appel entrant';

  @override
  String get keybindActionDeclineCall => 'Refuser l\'appel entrant';

  @override
  String get keybindActionStartDmCall =>
      'Démarrer un appel dans une conversation privée ou de groupe';

  @override
  String get keybindActionToggleSoundboard => 'Ouvrir/fermer la boîte à sons';

  @override
  String get keybindActionToggleCompactCallView =>
      'Agrandir ou réduire l’affichage compact des appels';

  @override
  String get keybindActionPushToTalkPriority =>
      'Appuyer pour parler (priorité)';

  @override
  String get keybindActionVoiceActivityPriority =>
      'Priorité à l\'activité vocale';

  @override
  String get keybindActionOpenHelp => 'Ouvrir l\'aide';

  @override
  String get keybindActionSearchMessages => 'Rechercher des messages';

  @override
  String get keybindActionOpenContextMenu => 'Ouvrir le menu contextuel';

  @override
  String get keybindActionOpenSettings => 'Ouvrir vos réglages';

  @override
  String get keybindActionOpenThemeStudio =>
      'Ouvrir la fenêtre contextuelle du studio de thèmes';

  @override
  String get keybindActionZoomIn => 'Zoom avant';

  @override
  String get keybindActionZoomOut => 'Zoom arrière';

  @override
  String get keybindActionZoomReset => 'Réinitialiser le zoom';

  @override
  String get clipboardPasteFailed =>
      'Impossible de coller. Le presse-papiers était vide ou bloqué pour cette application.';

  @override
  String get homeQuickActionDms => 'MP';

  @override
  String get assistantNeedsLogin => 'Ouvrez OpenPak et connectez-vous d’abord.';

  @override
  String get assistantNotInVoice => 'Vous n\'êtes pas en appel.';

  @override
  String get assistantNotFound => 'OpenPak n’a pas trouvé cela.';

  @override
  String get assistantDmsDisabled =>
      'Les messages privés sont désactivés sur cette instance.';

  @override
  String get assistantFailed => 'OpenPak n’a pas pu terminer cette action.';

  @override
  String get assistantOkMuted => 'Micro coupé.';

  @override
  String get assistantOkUnmuted => 'Micro réactivé.';

  @override
  String get assistantOkLeftVoice => 'Vous avez quitté le salon vocal.';

  @override
  String get assistantOkJoinedVoice => 'Connexion au salon vocal.';

  @override
  String get assistantOkStartedCall => 'Démarrage de l\'appel.';

  @override
  String assistantOkStatusSet(String status) {
    return 'Statut défini sur $status.';
  }

  @override
  String get assistantOkOpened => 'Ouverture de OpenPak.';

  @override
  String get assistantOkMessageSent => 'Message envoyé.';

  @override
  String get assistantOkCustomStatusSet => 'Statut personnalisé mis à jour.';

  @override
  String get assistantOkCustomStatusCleared => 'Statut personnalisé effacé.';

  @override
  String get guildNavbarAnnouncementChannel => 'Salon d\'annonces';

  @override
  String get guildNavbarAnnouncementChannelDescription =>
      'Publiez des mises à jour que d’autres communautés peuvent suivre dans leurs propres salons';

  @override
  String get channelDetailsAnnouncementChannel => 'Salon d\'annonces';

  @override
  String get channelSettingsAnnouncementChannel => 'Salon d\'annonces';

  @override
  String get channelSettingsAnnouncementChannelDescription =>
      'Permet à d’autres communautés de suivre ce salon et de recevoir des copies de ce que vous publiez.';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotes =>
      'Les modérateurs peuvent voir les votes anonymes';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotesDescription =>
      'Les membres disposant de la permission Voir les votes des sondages anonymes peuvent voir qui a voté aux sondages anonymes dans ce salon. Les sondages conservent le réglage qu\'ils avaient lors de leur publication.';

  @override
  String get channelSettingsStopAnnouncementTitle =>
      'Ne plus être un salon d\'annonces ?';

  @override
  String channelSettingsStopAnnouncementBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count salons suivent ce salon. Le convertir en salon textuel supprime ces suivis.',
      one:
          '$count salon suit ce salon. Le convertir en salon textuel supprime ce suivi.',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsStopAnnouncementUnknown =>
      'Convertir ce salon en salon textuel supprime le suivi de tous les salons qui le suivent.';

  @override
  String get channelSettingsConvertChannel => 'Convertir';

  @override
  String get channelSettingsConvertFailed => 'Impossible de convertir ce salon';

  @override
  String get channelSettingsChannelHasFollowers =>
      'D\'autres salons suivent encore ce salon. Supprimez ces suivis avant de le convertir.';

  @override
  String get channelMenuFollow => 'Suivre le salon';

  @override
  String get channelFollowTitle => 'Suivre ce salon';

  @override
  String get channelFollowBody =>
      'Choisissez où ses messages publiés doivent aller. Vous pouvez ne plus suivre à tout moment dans Paramètres de la communauté → Webhooks.';

  @override
  String get channelFollowCommunity => 'Communauté';

  @override
  String get channelFollowChannel => 'Salon';

  @override
  String get channelFollowAgeWarning =>
      'Ce salon est soumis à une restriction d’âge. Les mises à jour ne peuvent être envoyées qu’aux salons soumis à une restriction d’âge.';

  @override
  String get channelFollowContentWarning =>
      'Ce salon a un avertissement de contenu. Les mises à jour ne peuvent être envoyées qu’aux salons avec un avertissement de contenu ou une restriction d’âge.';

  @override
  String get channelFollowHiddenHint =>
      'Les communautés et les salons où vous ne pouvez pas gérer les webhooks sont masqués.';

  @override
  String get channelFollowEmpty =>
      'Vous ne pouvez gérer les webhooks dans aucune communauté. Demandez à un administrateur de suivre ce salon.';

  @override
  String get channelFollowSubmit => 'Suivre';

  @override
  String get channelFollowFailed => 'Impossible de suivre ce salon.';

  @override
  String get channelFollowSuccessTitle => 'Les mises à jour arrivent !';

  @override
  String channelFollowSuccessBody(String sourceName, String targetName) {
    return 'Les messages publiés dans $sourceName apparaîtront dans #$targetName.';
  }

  @override
  String get channelFollowSuccessDismiss => 'OK !';

  @override
  String get channelFollowBarrier =>
      'Suivez ce salon pour recevoir ces annonces dans le salon de votre choix.';

  @override
  String get channelHeaderFollow => 'Suivre le salon';

  @override
  String get chatMessagePublish => 'Publier';

  @override
  String get chatMessagePublished => 'Publié';

  @override
  String get chatMessagePublishConfirmTitle => 'Publier le message ?';

  @override
  String get chatMessagePublishConfirmBody =>
      'Ceci envoie une copie à chaque salon qui suit celui-ci.';

  @override
  String get chatMessagePublishedToast => 'Message publié';

  @override
  String get chatMessageAlreadyPublished => 'Ce message est déjà publié.';

  @override
  String get chatMessagePublishFailedTitle =>
      'Impossible de publier ce message';

  @override
  String get chatMessagePublishFailedBody =>
      'Un problème est survenu. Veuillez réessayer dans un instant.';

  @override
  String get chatMessagePublishLimitTitle => 'Du calme';

  @override
  String chatMessagePublishLimitBody(String duration) {
    return 'Vous pourrez publier à nouveau dans $duration.';
  }

  @override
  String get chatMessagePublishLimitUnknown =>
      'Vous publiez trop rapidement. Réessayez dans un instant.';

  @override
  String get chatMessageDeletePublished =>
      'Cela supprime également les copies qui ont été envoyées aux salons qui suivent celui-ci.';

  @override
  String get chatMessageEditPublishedTitle => 'Modifier le message publié ?';

  @override
  String get chatMessageEditPublishedBody =>
      'Ceci met à jour les copies qui ont été envoyées aux salons qui suivent celui-ci.';

  @override
  String get chatMessageEditPublishedSave => 'Enregistrer';

  @override
  String get chatMessageEditLimitTitle => 'Du calme';

  @override
  String chatMessageEditLimitBody(String duration) {
    return 'Vous pourrez modifier ce message publié à nouveau dans $duration.';
  }

  @override
  String get chatMessageEditLimitUnknown =>
      'Vous modifiez ce message publié trop rapidement. Réessayez dans un instant.';

  @override
  String get chatMessageOriginalDeleted => '[Message d’origine supprimé]';

  @override
  String get userTagCommunity => 'Communauté';

  @override
  String systemFollowAdd(String username, String source) {
    return '$username a abonné ce salon à $source. Les messages publiés là-bas apparaîtront ici.';
  }

  @override
  String systemPreviewFollowAdd(String username, String source) {
    return '$username a abonné ce salon à $source.';
  }

  @override
  String get publishNudgeNotSent => 'Pas encore envoyé aux abonnés.';

  @override
  String get publishNudgeHideForever => 'Ne plus afficher';

  @override
  String get publishNudgeDismiss => 'Ignorer';

  @override
  String get channelSettingsFollowedChannels => 'Salons suivis';

  @override
  String get channelSettingsFollowedChannelsDescription =>
      'Salons d’annonces que ce salon suit. Arrêtez de les suivre pour ne plus recevoir de copies.';

  @override
  String get guildSettingsFollowedChannelsDescription =>
      'Salons d’annonces suivis par les salons de cette communauté.';

  @override
  String channelSettingsFollowedFrom(String guildName, String channelName) {
    return 'De $guildName #$channelName';
  }

  @override
  String get channelSettingsFollowedPaused =>
      'Les mises à jour sont en pause car le salon source n’est plus disponible.';

  @override
  String channelSettingsUnfollowTitle(String name) {
    return 'Ne plus suivre $name ?';
  }

  @override
  String get channelSettingsUnfollowBody =>
      'Ce salon ne recevra plus de copies de ce salon d\'annonces.';

  @override
  String get channelSettingsUnfollow => 'Ne plus suivre';

  @override
  String get crosspostCommunityTitle => 'Communauté';

  @override
  String get crosspostGoToCommunity => 'Aller à la communauté';

  @override
  String get crosspostJoinCommunity => 'Rejoindre la communauté';

  @override
  String get crosspostSourceFailed =>
      'Impossible de charger cette communauté. Réessayez dans un instant.';

  @override
  String crosspostMembers(int count) {
    return '$count membres';
  }

  @override
  String crosspostOnline(int count) {
    return '$count en ligne';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutes',
      one: '$count minute',
    );
    return '$_temp0';
  }

  @override
  String durationSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count secondes',
      one: '$count seconde',
    );
    return '$_temp0';
  }

  @override
  String get channelUnsupportedTitle => 'Type de salon non pris en charge';

  @override
  String get channelUnsupportedBody =>
      'Cette version de l\'application ne prend pas en charge ce type de salon.';

  @override
  String get channelDetailsUnsupportedChannel => 'Salon non pris en charge';

  @override
  String get forumChannelTypeForum => 'Forum';

  @override
  String get forumChannelTypeForumDescription =>
      'Publications organisées par sujet et par tags';

  @override
  String get forumChannelTypeMedia => 'Médias';

  @override
  String get forumChannelTypeMediaDescription =>
      'Publications axées sur les images et les vidéos';

  @override
  String get forumNewPost => 'Nouvelle publication';

  @override
  String get forumNewMediaPost => 'Nouvelle publication média';

  @override
  String get forumSearchPosts => 'Rechercher des publications';

  @override
  String get forumViewOptions => 'Tri et affichage';

  @override
  String get forumSearchIndexing =>
      'La recherche est encore en préparation pour cette communauté. Les publications apparaîtront ici dès qu\'elle sera prête.';

  @override
  String get forumNoPosts => 'Il n’y a encore aucune publication';

  @override
  String get forumNoPostsHint =>
      'Soyez le premier à lancer une conversation ici.';

  @override
  String get forumNoSearchResults =>
      'Aucune publication ne correspond à votre recherche';

  @override
  String get forumNoSearchResultsHint =>
      'Essayez d\'autres mots ou effacez le filtre de tag.';

  @override
  String get forumCreateFirstPost => 'Créer la première publication';

  @override
  String get forumOlderPosts => 'Publications plus anciennes';

  @override
  String get forumPostsLoadFailed => 'Impossible de charger les publications.';

  @override
  String get forumRetry => 'Réessayer';

  @override
  String get forumPostPinned => 'Épinglée';

  @override
  String get forumPostLocked => 'Verrouillée';

  @override
  String get forumPostArchived => 'Archivée';

  @override
  String get forumPostNewBadge => 'Nouveau';

  @override
  String get forumPostStarterDeleted => 'Le message d\'origine a été supprimé.';

  @override
  String get forumPostBlockedAuthor =>
      'Publication d\'une personne que vous avez bloquée';

  @override
  String get threadBlockedAuthor => 'Fil d\'une personne que vous avez bloquée';

  @override
  String forumPostSnippet(String author, String content) {
    return '$author : $content';
  }

  @override
  String forumPostNewMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nouveaux messages',
      one: '$count nouveau message',
    );
    return '$_temp0';
  }

  @override
  String forumPostNewMessagesShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nouv.',
      one: '1 nouv.',
    );
    return '$_temp0';
  }

  @override
  String get forumPostHasNewMessagesShort => 'Nouv.';

  @override
  String get forumPostHasNewMessages => 'Nouveaux messages';

  @override
  String get forumPostReact => 'Ajouter la réaction par défaut';

  @override
  String get forumOpenPost => 'Ouvrir la publication';

  @override
  String get forumEditTags => 'Modifier les tags';

  @override
  String get forumSaveTags => 'Enregistrer les tags';

  @override
  String forumTagsLimitHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Choisissez jusqu\'à $count tags.',
      one: 'Choisissez jusqu\'à 1 tag.',
    );
    return '$_temp0';
  }

  @override
  String get forumPinPost => 'Épingler la publication';

  @override
  String get forumUnpinPost => 'Désépingler la publication';

  @override
  String get forumMarkPostRead => 'Marquer comme lu';

  @override
  String get forumReportPost => 'Signaler la publication';

  @override
  String get forumCopyPostLink => 'Copier le lien';

  @override
  String get forumPostGuidelines => 'Consignes de publication';

  @override
  String get forumGuidelinesPlaceholder =>
      'Expliquez ce qu\'il faut publier ici et comment le faire.';

  @override
  String get forumPostTitle => 'Titre';

  @override
  String get forumPostMessage => 'Message';

  @override
  String get forumPostMessagePlaceholder =>
      'Écrivez le premier message de votre publication';

  @override
  String get forumPostMediaPlaceholder => 'Ajouter une légende';

  @override
  String get forumPostTags => 'Tags';

  @override
  String get forumPostTagsRequired => 'Tags (obligatoires)';

  @override
  String get forumPostAddMedia => 'Ajouter un média';

  @override
  String get forumPostAddFile => 'Ajouter un fichier';

  @override
  String get forumPostRemoveAttachment => 'Supprimer la pièce jointe';

  @override
  String get forumPostSubmit => 'Publier';

  @override
  String get forumPostTitleRequired => 'Donnez un titre à votre publication.';

  @override
  String get forumPostMediaRequired =>
      'Ajoutez au moins une image ou une vidéo pour publier ici.';

  @override
  String get forumPostContentRequired =>
      'Écrivez un message ou ajoutez un fichier.';

  @override
  String get forumSortLatestActivity => 'Activité récente';

  @override
  String get forumSortCreationTime => 'Date de publication';

  @override
  String get forumLayoutList => 'Vue en liste';

  @override
  String get forumLayoutGallery => 'Vue en galerie';

  @override
  String get forumNewPostsUnread =>
      'Afficher les nouvelles publications comme non lues';

  @override
  String get forumNewPostsUnreadDescription =>
      'Marquer ce salon comme non lu quand quelqu\'un crée une publication.';

  @override
  String get forumPostSlowmode => 'Mode lent des publications';

  @override
  String forumPostSlowmodeDescription(String bypassSlowmodePermissionLabel) {
    return 'Délai d\'attente entre deux publications. « $bypassSlowmodePermissionLabel » permet de l\'ignorer.';
  }

  @override
  String get forumMessageSlowmode =>
      'Mode lent des messages dans les publications';

  @override
  String get forumMessageSlowmodeDescription =>
      'Mode lent appliqué aux messages des nouvelles publications.';

  @override
  String get forumDefaultAutoArchive => 'Masquer après inactivité';

  @override
  String get forumDefaultAutoArchiveDescription =>
      'Les nouvelles publications sont archivées après cette durée sans activité.';

  @override
  String get forumDefaultReaction => 'Réaction par défaut';

  @override
  String get forumSetDefaultReaction => 'Choisir un emoji';

  @override
  String get forumChangeDefaultReaction => 'Modifier';

  @override
  String get forumRemoveDefaultReaction => 'Supprimer';

  @override
  String get forumDefaultSortOrder => 'Ordre de tri par défaut';

  @override
  String get forumDefaultLayout => 'Disposition par défaut';

  @override
  String get forumTagMatchSetting => 'Filtre de tags';

  @override
  String get forumTagMatchSome => 'N’importe lequel des tags sélectionnés';

  @override
  String get forumTagMatchAll => 'Tous les tags sélectionnés';

  @override
  String get forumRequireTag => 'Exiger des tags';

  @override
  String get forumRequireTagDescription =>
      'Les personnes doivent choisir au moins un tag lorsqu\'elles créent une publication.';

  @override
  String get forumHideMediaDownloads =>
      'Masquer les options de téléchargement des médias';

  @override
  String get forumHideMediaDownloadsDescription =>
      'Masquer les options de téléchargement, d\'ouverture dans le navigateur et de copie du lien pour les images et vidéos des publications.';

  @override
  String forumTagsTitle(int count, int max) {
    return 'Tags ($count/$max)';
  }

  @override
  String get forumTagsDescription =>
      'Les tags aident à trouver et à filtrer les publications. Seuls les modérateurs peuvent appliquer les tags modérés.';

  @override
  String get forumCreateTag => 'Créer un tag';

  @override
  String get forumEditTag => 'Modifier le tag';

  @override
  String get forumSaveTag => 'Enregistrer le tag';

  @override
  String get forumDeleteTag => 'Supprimer le tag';

  @override
  String get forumTagName => 'Nom du tag';

  @override
  String get forumTagEmoji => 'Emoji';

  @override
  String get forumTagRemoveEmoji => 'Retirer l\'emoji';

  @override
  String get forumTagModerated => 'Réservé aux modérateurs';

  @override
  String get forumTagModeratedDescription =>
      'Seuls les membres pouvant gérer les fils peuvent appliquer ou retirer ce tag.';

  @override
  String get forumTagModeratedBadge => 'Modéré';

  @override
  String forumPostCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Vous pourrez publier à nouveau dans $seconds secondes.',
      one: 'Vous pourrez publier à nouveau dans 1 seconde.',
    );
    return '$_temp0';
  }

  @override
  String get voiceP2pStartTitle => 'Démarrer en mode P2P ?';

  @override
  String voiceP2pStartDescription(int maxParticipants) {
    return 'L\'audio et la vidéo passent directement entre les participants, avec une latence plus faible. Les autres participants peuvent voir votre adresse IP. Jusqu\'à $maxParticipants personnes peuvent participer. Les personnes qui ne peuvent pas se connecter directement ne peuvent pas participer tant que quelqu\'un n\'est pas passé à un appel standard.';
  }

  @override
  String get voiceP2pStartConfirm => 'Démarrer en mode P2P';

  @override
  String get voiceP2pStartStandard => 'Démarrer un appel standard';

  @override
  String get voiceP2pJoinTitle => 'Rejoindre un appel P2P ?';

  @override
  String voiceP2pJoinDescription(int maxParticipants) {
    return 'Cet appel connecte les participants directement. Les autres participants peuvent voir votre adresse IP. Jusqu\'à $maxParticipants personnes peuvent participer. Si vous ne pouvez pas vous connecter directement, vous ne pourrez pas participer tant que quelqu\'un ne sera pas passé à un appel standard.';
  }

  @override
  String voiceP2pPinnedJoinDescription(int maxParticipants) {
    return 'Ce salon n\'autorise que les appels P2P. Les participants se connectent directement et peuvent voir votre adresse IP. Jusqu\'à $maxParticipants personnes peuvent participer. Si vous ne pouvez pas vous connecter directement, vous ne pourrez pas participer.';
  }

  @override
  String get voiceP2pJoinConfirm => 'Rejoindre';

  @override
  String get voiceP2pAlwaysAgreeLabel =>
      'Ne plus demander et toujours accepter';

  @override
  String get voiceP2pAlwaysAgreeSettingLabel =>
      'Toujours accepter de rejoindre les appels P2P';

  @override
  String get voiceP2pAlwaysAgreeSettingDescription =>
      'Rejoindre les appels P2P sans confirmation. Les autres participants peuvent voir votre adresse IP.';

  @override
  String get voiceP2pIndicatorLabel => 'P2P';

  @override
  String get voiceP2pIndicatorDescription =>
      'Connexion directe. Les médias sont chiffrés entre les participants.';

  @override
  String get voiceP2pSwitchToStandard => 'Passer à un appel standard';

  @override
  String get voiceP2pSwitchToStandardDescription =>
      'Tous les participants passent à un appel standard via le serveur.';

  @override
  String get voiceP2pPeerFailedDescription =>
      'Impossible d\'établir une connexion directe. Quittez l\'appel ou faites passer tout le monde à un appel standard.';

  @override
  String get voiceP2pUnavailableError =>
      'Les appels P2P sont indisponibles pour le moment.';

  @override
  String get voiceP2pConsentRequiredError =>
      'Cet appel est en P2P et nécessite votre accord pour le rejoindre.';

  @override
  String get voiceChannelFullError => 'Cet appel est complet.';

  @override
  String get voiceP2pScreenShareUnavailable =>
      'Le partage d\'écran depuis cet appareil n\'est pas disponible dans les appels P2P.';

  @override
  String get channelMenuJoinP2p => 'Démarrer un appel P2P';

  @override
  String get channelSettingsRtcP2pLabel => 'Appels P2P uniquement';

  @override
  String channelSettingsRtcP2pDescription(int maxParticipants) {
    return 'Les participants se connectent directement et peuvent voir les adresses IP des autres. Tout le monde doit donner son accord avant de rejoindre. Jusqu\'à $maxParticipants personnes peuvent participer.';
  }

  @override
  String voiceP2pPeerFailedTitle(String name) {
    return 'Impossible de se connecter directement à $name';
  }

  @override
  String get favoritesRenameCategory => 'Renommer la catégorie';

  @override
  String get friendAcceptFailedTitle =>
      'Impossible d’accepter la demande d’ami';

  @override
  String get friendAcceptUnavailable =>
      'Cette demande d’ami n’est plus disponible. Actualisez et réessayez.';

  @override
  String get friendAcceptClaimToAccept =>
      'Finalisez votre inscription pour accepter les demandes d’ami.';

  @override
  String get friendAcceptFailedMessage =>
      'Impossible d\'accepter la demande d\'ami. Veuillez réessayer.';

  @override
  String get friendCancelFailedTitle => 'Impossible d’annuler la demande d’ami';

  @override
  String get friendIgnoreFailedTitle => 'Impossible d’ignorer la demande d’ami';

  @override
  String get friendIgnoreFailedMessage =>
      'Impossible d\'ignorer la demande d\'ami. Veuillez réessayer.';

  @override
  String get friendRemoveFailedTitle => 'Impossible de supprimer l\'ami';

  @override
  String get friendRemoveFailedMessage =>
      'Impossible de supprimer cet ami. Veuillez réessayer.';

  @override
  String get userBlockFailedTitle => 'Impossible de bloquer l\'utilisateur';

  @override
  String get userBlockSystemAccount => 'Ce compte ne peut pas être bloqué.';

  @override
  String get userBlockFailedMessage =>
      'Impossible de bloquer cet utilisateur. Veuillez réessayer.';

  @override
  String get userUnblockFailedTitle => 'Impossible de débloquer l’utilisateur';

  @override
  String get userUnblockFailedMessage =>
      'Impossible de débloquer cet utilisateur. Veuillez réessayer.';

  @override
  String friendCancelRequestConfirmDescription(String userName) {
    return 'Annuler votre demande d\'ami à $userName ?';
  }

  @override
  String get errorSomethingWentWrongTitle => 'Une erreur est survenue';

  @override
  String get errorUnexpectedTryAgain =>
      'Une erreur inattendue est survenue. Veuillez réessayer.';

  @override
  String get errorTwoFactorRequiredTitle =>
      'Authentification à deux facteurs requise';

  @override
  String get errorTwoFactorRequiredMessage =>
      'Cette communauté exige l\'authentification à deux facteurs pour les actions de modération. Configurez la 2FA sur votre compte pour continuer.';

  @override
  String get errorTwoFactorRequiredSetUp => 'Configurer la 2FA';

  @override
  String get memberRolesUpdateFailed =>
      'Impossible de mettre à jour les rôles de ce membre. Réessayez.';

  @override
  String get errorMessagingPausedTitle => 'L\'envoi de messages est en pause';

  @override
  String get errorMessagingPausedMessage =>
      'L\'envoi de messages a été mis en pause sur votre compte. Consultez vos e-mails pour savoir comment y remédier en une étape rapide.';

  @override
  String get errorFeatureDisabledTitle =>
      'Fonctionnalité temporairement désactivée';

  @override
  String get errorFeatureDisabledMessage =>
      'Cette fonctionnalité est en pause. Réessayez plus tard.';

  @override
  String get dmErrorStartConversationTitle =>
      'Impossible de démarrer cette conversation';

  @override
  String get dmErrorCannotMessageMessage =>
      'Cette personne n’accepte peut-être pas vos messages, ou vous ne faites plus partie de la même communauté.';

  @override
  String get dmErrorUnknownUserMessage =>
      'Cet utilisateur n’existe plus. Actualisez et réessayez.';

  @override
  String get dmErrorClaimMessage =>
      'Vous devez finaliser votre inscription avant de pouvoir démarrer une conversation privée.';

  @override
  String get dmErrorVerifyEmailMessage =>
      'Vous devez vérifier votre adresse e-mail avant de pouvoir démarrer une conversation privée.';

  @override
  String get dmErrorTooManyRecipientsTitle =>
      'Ce groupe contient trop de personnes';

  @override
  String get dmErrorTooManyRecipientsMessage =>
      'Vous avez ajouté trop de personnes pour une conversation de groupe. Retirez-en quelques-unes et réessayez.';

  @override
  String get dmErrorMaxGroupDmsTitle =>
      'Vous avez atteint la limite de MP de groupe';

  @override
  String get dmErrorMaxGroupDmsMessage =>
      'Vous ou l\'un des destinataires avez déjà atteint le nombre maximal de MP de groupe ouverts. Quittez-en un et réessayez.';

  @override
  String get groupDmAddFailedTitle => 'Impossible d’ajouter au groupe';

  @override
  String get groupDmInviteFailedTitle =>
      'Impossible de créer le lien d’invitation';

  @override
  String get dmCloseFailedTitle =>
      'Impossible de fermer la conversation privée';

  @override
  String get groupDmLeaveFailedTitle => 'Impossible de quitter le groupe';

  @override
  String get inviteJoinFailedTitle => 'Impossible de rejoindre la communauté';

  @override
  String get inviteErrorPausedMessage =>
      'Les administrateurs ont suspendu les invitations. Vous ne pouvez pas rejoindre la communauté pour le moment.';

  @override
  String get inviteErrorAtCapacityTitle => 'Communauté pleine';

  @override
  String get inviteErrorAtCapacityMessage =>
      'Cette communauté a atteint sa limite maximale de membres et n\'accepte plus de nouvelles adhésions pour le moment.';

  @override
  String get inviteErrorPresenceTitle => 'Connexion à la passerelle requise';

  @override
  String get inviteErrorPresenceMessage =>
      'Les invitations temporaires nécessitent une connexion active. Vérifiez la vôtre et réessayez.';

  @override
  String get inviteErrorBannedTitle => 'Vous êtes banni(e)';

  @override
  String get inviteErrorBannedMessage =>
      'Vous avez été banni de cette communauté et ne pouvez pas la rejoindre.';

  @override
  String get inviteErrorIpBannedTitle => 'Votre adresse IP est bannie';

  @override
  String get inviteErrorIpBannedMessage =>
      'Votre adresse IP est bannie de cette communauté et vous ne pouvez pas la rejoindre.';

  @override
  String get inviteErrorClaimTitle => 'Vérification du compte requise';

  @override
  String get inviteErrorClaimMessage =>
      'Ajoutez d\'abord un e-mail et un mot de passe à votre compte.';

  @override
  String get leaveCommunityFailedTitle => 'Impossible de quitter la communauté';

  @override
  String get leaveCommunityFailedMessage =>
      'Impossible de quitter pour le moment. Veuillez réessayer dans un instant.';

  @override
  String get chatSendFailedTitle => 'Votre message n\'a pas été envoyé';

  @override
  String get chatSendFailedMessage => 'Essayez de renvoyer votre message.';

  @override
  String get chatSendTooQuickTitle =>
      'Vous envoyez des messages trop rapidement';

  @override
  String get chatRateLimitedMessage =>
      'Du calme, attendez un instant avant de réessayer.';

  @override
  String get chatMatureContentTitle => 'Contenu pour adultes non autorisé';

  @override
  String get chatMatureContentGuildMessage =>
      'Ce salon n’est pas réservé aux adultes. Les contenus pour adultes peuvent uniquement être envoyés dans des salons réservés aux adultes. Demandez à un modérateur de modifier ce salon si cela convient.';

  @override
  String chatMatureContentDmMessage(String settingsPath) {
    return 'Vous ou la personne à qui vous écrivez avez choisi de bloquer les médias sensibles dans les messages privés. Chacun de vous peut modifier ce réglage dans $settingsPath.';
  }

  @override
  String get chatMatureContentGroupDmMessage =>
      'Ce groupe n\'est pas réservé aux adultes. Le propriétaire du groupe peut activer « Contenu pour adultes » dans les paramètres du groupe si tous les membres ont 18 ans ou plus.';

  @override
  String get chatFileTooLargeTitle => 'Fichier trop volumineux';

  @override
  String chatFileTooLargeMessage(String maxSize) {
    return 'Un ou plusieurs fichiers que vous essayez d\'envoyer dépassent la limite de taille maximale de $maxSize par fichier.';
  }

  @override
  String get chatHeavyTitle => 'Ouh là, c\'est lourd';

  @override
  String get chatReactionsHeavyMessage =>
      'Ce message est bien chargé. Retirez certaines réactions avant d\'en ajouter d\'autres.';

  @override
  String get chatReactionTimedOut =>
      'Vous ne pouvez pas ajouter de nouvelles réactions pendant votre restriction temporaire.';

  @override
  String chatTooManyAttachmentsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fichiers',
      one: '$count fichier',
    );
    return 'Vous ne pouvez envoyer que $_temp0 à la fois. Réessayez avec moins de fichiers.';
  }

  @override
  String get chatEditTooQuickTitle =>
      'Vous modifiez les messages trop rapidement';

  @override
  String get chatEditFailedMessage => 'Réessayez de modifier votre message.';

  @override
  String get chatDeleteTooQuickTitle =>
      'Vous supprimez les messages trop rapidement';

  @override
  String get chatDeleteTooQuickMessage =>
      'Attendez un instant avant de supprimer d\'autres messages.';

  @override
  String get chatDeleteFailedTitle => 'Impossible de supprimer ce message';

  @override
  String get chatDeleteFailedMessage => 'Réessayez de supprimer ce message.';

  @override
  String get chatAttachmentDeleteFailedTitle =>
      'Impossible de supprimer la pièce jointe';

  @override
  String get chatAttachmentDeleteFailedMessage =>
      'Réessayez de supprimer cette pièce jointe.';

  @override
  String get chatAltTextFailedTitle =>
      'Impossible de modifier le texte alternatif';

  @override
  String get chatAltTextUnknownMessage => 'Ce message n’existe plus.';

  @override
  String get chatAltTextNoPermission =>
      'Vous ne pouvez pas modifier ce message.';

  @override
  String get chatAltTextUnavailable =>
      'La modification est temporairement indisponible. Veuillez réessayer plus tard.';

  @override
  String get chatAltTextFailedMessage =>
      'Impossible de mettre à jour le texte alternatif. Veuillez réessayer.';

  @override
  String get chatPinFailedTitle => 'Échec de l\'épinglage du message';

  @override
  String get chatUnpinFailedTitle => 'Impossible de désépingler le message';

  @override
  String get chatPinFailedMessage =>
      'Un problème est survenu. Veuillez réessayer plus tard.';

  @override
  String get chatPinBlockedMessage =>
      'Vous ne pouvez pas interagir avec cet utilisateur pour le moment.';

  @override
  String get bookmarkLimitTitle => 'Limite de messages enregistrés atteinte';

  @override
  String bookmarkLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messages enregistrés',
      one: '$count message enregistré',
    );
    return 'Vous avez atteint $_temp0. Retirez-en un pour en ajouter un autre.';
  }

  @override
  String get savedMediaLimitTitle => 'Limite de médias enregistrés atteinte';

  @override
  String savedMediaLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count médias enregistrés',
      one: '$count média enregistré',
    );
    return 'Vous avez atteint la limite de $_temp0. Retirez-en un pour en ajouter un autre.';
  }

  @override
  String get errorContentBlockedTitle => 'Contenu bloqué';

  @override
  String get errorContentBlockedMessage =>
      'Votre action n\'a pas pu être effectuée, car elle a été signalée par nos systèmes de sécurité. Si vous pensez qu\'il s\'agit d\'une erreur, veuillez contacter l\'assistance.';

  @override
  String get errorContentBlockedSelfHostedMessage =>
      'Votre action n\'a pas pu être effectuée, car elle a été signalée par nos systèmes de sécurité. Si vous pensez qu\'il s\'agit d\'une erreur, veuillez contacter les administrateurs de cette instance.';

  @override
  String get channelDeletedToast => 'Salon supprimé';

  @override
  String get categoryDeletedToast => 'Catégorie supprimée';

  @override
  String get channelDeleteNoPermissionTitle =>
      'Vous ne pouvez pas supprimer ceci';

  @override
  String get channelDeleteNoPermissionChannel =>
      'Vous n\'avez pas l\'autorisation de supprimer ce salon.';

  @override
  String get channelDeleteNoPermissionCategory =>
      'Vous n’avez pas l’autorisation de supprimer cette catégorie.';

  @override
  String get channelDeleteAlreadyDeletedTitle => 'Déjà supprimé';

  @override
  String get channelDeleteAlreadyDeletedChannel =>
      'Ce salon n’existe plus. Il a peut-être déjà été supprimé.';

  @override
  String get channelDeleteAlreadyDeletedCategory =>
      'Cette catégorie n’existe plus. Elle a peut-être déjà été supprimée.';

  @override
  String get channelDeleteFailedChannelTitle =>
      'Impossible de supprimer ce salon';

  @override
  String get channelDeleteFailedCategoryTitle =>
      'Impossible de supprimer cette catégorie';

  @override
  String get channelPermissionsUpdateFailedTitle =>
      'Impossible de mettre à jour les permissions du salon';

  @override
  String get channelSettingsSaveFailedTitle =>
      'Impossible d\'enregistrer les paramètres du salon';

  @override
  String get emojiSlotsFullTitle => 'Aucun emplacement d\'emoji disponible';

  @override
  String get stickerSlotsFullTitle => 'Aucun emplacement de sticker disponible';

  @override
  String get emojiSomeFailedMessage =>
      'Vérifiez ces fichiers et réessayez avec des images plus petites ou plus simples.';

  @override
  String get emojiNameInvalidCharacters =>
      'Les noms d\'emoji ne peuvent contenir que des lettres, des chiffres et des tirets bas.';

  @override
  String get emojiErrorGoneTitle => 'Cet emoji n’existe plus';

  @override
  String get emojiRenameGoneMessage =>
      'Il a peut-être été supprimé. Le nom a été restauré à sa version précédente.';

  @override
  String get emojiRenameNoPermissionTitle =>
      'Vous ne pouvez pas renommer cet emoji';

  @override
  String get emojiRenameNoPermissionMessage =>
      'Vous n\'avez pas l\'autorisation de renommer cet emoji. Le nom a été rétabli tel qu\'il était auparavant.';

  @override
  String get emojiRenameRateLimitedMessage =>
      'Veuillez patienter un instant et réessayer de renommer.';

  @override
  String get emojiRenameFailedMessage =>
      'Le nom a été restauré à sa valeur précédente. Veuillez réessayer dans un instant.';

  @override
  String get emojiDeleteGoneMessage => 'Il semble qu’il ait déjà été supprimé.';

  @override
  String get emojiDeleteNoPermissionTitle =>
      'Vous ne pouvez pas supprimer cet emoji';

  @override
  String get emojiDeleteNoPermissionMessage =>
      'Vous n\'avez pas l\'autorisation de supprimer cet emoji.';

  @override
  String get emojiDeleteRateLimitedMessage =>
      'Veuillez patienter un instant et réessayer de supprimer.';

  @override
  String get stickerTooLargeTitle => 'Le sticker est trop volumineux';

  @override
  String stickerTooLargeMessage(String maxSize) {
    return 'Le service d’envoi a refusé ce sticker, car sa taille dépasse $maxSize. Essayez un fichier plus petit, une image plus simple ou une animation plus courte.';
  }

  @override
  String get stickerCreateFailedMessage =>
      'Une erreur est survenue lors de la préparation de ce sticker. Essayez un autre fichier ou réessayez dans un instant.';

  @override
  String get stickerUpdateFailedTitle =>
      'Impossible de mettre à jour ce sticker';

  @override
  String get moderationTimeoutFailed =>
      'Impossible d’appliquer une restriction temporaire au membre. Veuillez réessayer.';

  @override
  String get moderationRemoveTimeoutFailed =>
      'Impossible de lever la restriction temporaire. Veuillez réessayer.';

  @override
  String get moderationKickFailed =>
      'Échec de l\'expulsion du membre. Veuillez réessayer.';

  @override
  String get moderationBanFailed =>
      'Échec du bannissement du membre. Veuillez réessayer.';

  @override
  String get transferOwnershipFailedTitle => 'Échec du transfert de propriété';

  @override
  String transferOwnershipFailedMessage(String username) {
    return 'Impossible de transférer la propriété à $username pour le moment.';
  }

  @override
  String get revokeBanFailedTitle => 'Impossible de révoquer le bannissement';

  @override
  String get voiceModerationNoPermissionTitle => 'Vous ne pouvez pas faire ça';

  @override
  String get voiceModerationNoPermissionMessage =>
      'Vous n’avez pas l’autorisation d’effectuer cette action sur ce membre.';

  @override
  String get voiceModerationLeftTitle => 'Cette personne a quitté l’appel';

  @override
  String get voiceModerationLeftMessage =>
      'Ce membre n’est plus connecté à la discussion vocale.';

  @override
  String get voiceModerationUnknownMemberTitle => 'Membre introuvable';

  @override
  String get voiceModerationUnknownMemberMessage =>
      'Ce membre ne fait plus partie de la communauté. Actualisez et réessayez.';

  @override
  String get voiceJoinTimedOut =>
      'Vous ne pouvez pas rejoindre ce salon pendant votre restriction temporaire.';

  @override
  String get voiceJoinClaimAccount =>
      'Finalisez votre inscription pour rejoindre ce salon vocal.';

  @override
  String get voiceJoinClaimAccountDirectCall =>
      'Finalisez votre inscription pour démarrer ou rejoindre des appels individuels.';

  @override
  String get voiceJoinUserLimit =>
      'Ce salon vocal a atteint sa limite d\'utilisateurs. Réessayez plus tard ou rejoignez un autre salon.';

  @override
  String get voiceJoinConnectionLimit =>
      'Vous avez atteint la limite de connexions de ce salon vocal.';

  @override
  String get voiceJoinChannelUnavailable =>
      'Ce salon vocal n\'est plus disponible.';

  @override
  String get avatarUploadFailedTitle => 'Impossible d’envoyer l’avatar';

  @override
  String get bannerUploadFailedTitle => 'Impossible d’envoyer la bannière';

  @override
  String get animatedImageUseStatic => 'Importez plutôt une image statique.';

  @override
  String get passkeyDeleteFailedTitle =>
      'Impossible de supprimer la clé d’accès';

  @override
  String get premiumPaymentsUnavailableTitle => 'Paiements indisponibles';

  @override
  String get premiumPaymentsUnavailableMessage =>
      'Les paiements sont temporairement indisponibles. Veuillez réessayer dans un instant.';

  @override
  String get premiumNoSubscriptionTitle => 'Aucun abonnement actif';

  @override
  String get premiumNoSubscriptionMessage =>
      'Nous n’avons pas trouvé d’abonnement actif pour ce compte. Actualisez et réessayez.';

  @override
  String get premiumAlreadyCancelingTitle => 'Résiliation déjà programmée';

  @override
  String get premiumAlreadyCancelingMessage =>
      'La résiliation de votre abonnement est déjà programmée pour la fin de votre période de facturation.';

  @override
  String get premiumNotCancelingTitle =>
      'Aucune résiliation n’est programmée pour cet abonnement';

  @override
  String get premiumNotCancelingMessage =>
      'Aucune résiliation n’est programmée pour votre abonnement. Il n’y a donc rien à réactiver.';

  @override
  String get premiumCancelFailedTitle =>
      'Impossible de résilier votre abonnement';

  @override
  String get premiumCancelFailedMessage =>
      'Une erreur est survenue lors de la résiliation de votre abonnement. Veuillez réessayer dans un instant.';

  @override
  String get premiumReactivateFailedTitle =>
      'Impossible de réactiver votre abonnement';

  @override
  String get premiumReactivateFailedMessage =>
      'Un problème est survenu lors de la réactivation de votre abonnement. Veuillez réessayer dans un instant.';

  @override
  String get premiumRefundConfirmTitle => 'Rembourser votre dernier achat ?';

  @override
  String get premiumRefundConfirmBody =>
      'Cela rembourse votre dernière facture et résilie tout abonnement associé. Vous ne pourrez plus utiliser le remboursement en libre-service pendant 30 jours.';

  @override
  String get premiumRefundConfirm => 'Rembourser l\'achat';

  @override
  String get premiumRefundIssuedToast =>
      'Remboursement effectué. Cela peut prendre quelques jours ouvrables avant d\'apparaître.';

  @override
  String get premiumRefundOutsideWindowTitle =>
      'Hors de la période de remboursement';

  @override
  String get premiumRefundOutsideWindowMessage =>
      'Votre achat le plus récent n’est plus dans la période de remboursement. Contactez l’assistance pour les problèmes de facturation.';

  @override
  String get premiumRefundCooldownTitle =>
      'Vous avez récemment obtenu un remboursement';

  @override
  String get premiumRefundCooldownMessage =>
      'Vous avez récemment utilisé le remboursement en libre-service. Vous pourrez le réutiliser à la fin du délai d’attente.';

  @override
  String get premiumRefundNothingTitle => 'Aucun remboursement possible';

  @override
  String get premiumRefundNothingMessage =>
      'Nous n’avons pas trouvé d’achat récent à rembourser sur ce compte.';

  @override
  String get premiumRefundFailedTitle => 'Impossible de rembourser cet achat';

  @override
  String get premiumRefundFailedMessage =>
      'Un problème est survenu lors de l’émission de votre remboursement. Contactez l’assistance si cela se reproduit.';

  @override
  String get premiumVerifyEmailTitle =>
      'Vérifiez d\'abord votre adresse e-mail';

  @override
  String premiumVerifyEmailBody(String productName) {
    return 'Vous devez vérifier votre adresse e-mail avant de pouvoir acheter $productName.';
  }

  @override
  String get premiumCheckoutBlockedTitle => 'Paiement indisponible';

  @override
  String premiumCheckoutBlockedBody(String supportEmail) {
    return 'Le paiement est bloqué pour ce compte. Contactez $supportEmail si vous avez besoin d\'aide.';
  }

  @override
  String get premiumCheckoutBlockedBodySelfHosted =>
      'Le paiement est bloqué pour ce compte.';

  @override
  String splashGatewayUnreachable(String domain) {
    return 'Impossible de se connecter à $domain. Vérifiez votre connexion Internet et réessayez.';
  }

  @override
  String get appLockSettingTitle => 'Verrouillage de l\'application';

  @override
  String get appLockConfigure => 'Configurer';

  @override
  String get appLockSettingDescription =>
      'OpenPak demande votre code PIN après être resté en arrière-plan pendant la durée choisie. Le verrouillage s\'applique à tous les comptes sur cet appareil.';

  @override
  String get appLockTimeoutLabel => 'Verrouiller après';

  @override
  String get appLockTimeoutImmediately => 'Immédiatement';

  @override
  String get appLockTimeoutThirtySeconds => '30 secondes';

  @override
  String get appLockTimeoutOneMinute => '1 minute';

  @override
  String get appLockTimeoutFiveMinutes => '5 minutes';

  @override
  String get appLockTimeoutFifteenMinutes => '15 minutes';

  @override
  String get appLockTimeoutOneHour => '1 heure';

  @override
  String get appLockTurnOff => 'Désactiver le verrouillage de l\'application';

  @override
  String get appLockTurnOffConfirmTitle =>
      'Désactiver le verrouillage de l\'application ?';

  @override
  String get appLockTurnOffConfirmBody =>
      'OpenPak s\'ouvrira sans demander votre code PIN.';

  @override
  String get appLockEnterCurrentPinTitle => 'Saisissez votre code PIN';

  @override
  String appLockEnterCurrentPinSubtitle(int digits) {
    return 'Saisissez votre code PIN actuel à $digits chiffres pour continuer.';
  }

  @override
  String get appLockSetPinTitle => 'Définir un code PIN';

  @override
  String appLockCreatePinSubtitle(int digits) {
    return 'Choisissez un code PIN à $digits chiffres.';
  }

  @override
  String get appLockConfirmPinSubtitle =>
      'Saisissez de nouveau le code PIN pour confirmer';

  @override
  String get appLockPinMismatch =>
      'Les codes PIN ne correspondent pas. Réessayez.';

  @override
  String get appLockTooManyAttemptsShort =>
      'Trop de tentatives. Patientez avant de réessayer.';

  @override
  String get appLockUnlockTitle => 'Déverrouiller OpenPak';

  @override
  String appLockUnlockSubtitlePin(int digits) {
    return 'Saisissez votre code PIN à $digits chiffres';
  }

  @override
  String appLockCooldownMessage(String time) {
    return 'Trop de tentatives. Réessayez dans $time.';
  }

  @override
  String get appLockWrongPin => 'Code PIN incorrect';

  @override
  String get appLockForgotPin => 'Code PIN oublié ? Se déconnecter';

  @override
  String get appLockSignOutConfirmTitle =>
      'Se déconnecter et désactiver le verrouillage ?';

  @override
  String get appLockSignOutConfirmBody =>
      'Tous les comptes sur cet appareil seront déconnectés et le verrouillage de l\'application sera désactivé.';

  @override
  String get appLockBiometricReason => 'Déverrouiller OpenPak';

  @override
  String get appLockPinFieldLabel => 'Code PIN';

  @override
  String get appLockBiometricFailed => 'La vérification a échoué. Réessayez.';

  @override
  String get appLockBiometricFaceId => 'Face ID';

  @override
  String get appLockBiometricFaceUnlock => 'la reconnaissance faciale';

  @override
  String get appLockBiometricFingerprint => 'l\'empreinte digitale';

  @override
  String get appLockBiometricTouchId => 'Touch ID';

  @override
  String get appLockBiometricGeneric => 'la biométrie';

  @override
  String appLockUseBiometric(String method) {
    return 'Utiliser $method';
  }

  @override
  String appLockUnlockSubtitleWithBiometric(String method) {
    return 'Utilisez $method ou saisissez votre code PIN';
  }

  @override
  String appLockBiometricSwitchLabel(String method) {
    return 'Déverrouiller avec $method';
  }

  @override
  String get appLockSetPinButton => 'Définir un code PIN';

  @override
  String get appLockChangePinButton => 'Modifier le code PIN';

  @override
  String get appLockRowDescription => 'Exiger un code PIN pour ouvrir OpenPak';

  @override
  String appLockRowDescriptionEnabled(String duration) {
    return 'Activé. Verrouille après $duration en arrière-plan.';
  }

  @override
  String get appLockRowDescriptionEnabledImmediately =>
      'Activé. Verrouille dès que vous quittez OpenPak.';

  @override
  String appLockRowDescriptionWithBiometric(String method) {
    return 'Exiger un code PIN ou $method pour ouvrir OpenPak';
  }

  @override
  String get appLockBiometricSwitchHint => 'Votre code PIN fonctionne toujours';

  @override
  String appLockBiometricEither(String first, String second) {
    return '$first ou $second';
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
  String get oxygenUpdateAvailable => 'Mise à jour disponible';

  @override
  String get oxygenUpdating => 'Mise à jour…';

  @override
  String oxygenUpdatingProgress(int percent) {
    return 'Mise à jour… $percent %';
  }

  @override
  String get desktopDownloadsView => 'Afficher les téléchargements';

  @override
  String desktopDownloadsViewActive(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString téléchargements en cours',
      one: '$countString téléchargement en cours',
    );
    return 'Afficher les téléchargements. $_temp0';
  }

  @override
  String get desktopDownloadsTitle => 'Téléchargements';

  @override
  String get desktopDownloadsClear => 'Vider la liste';

  @override
  String get desktopDownloadsShowInFolder => 'Afficher dans le dossier';

  @override
  String get desktopDownloadsCancel => 'Annuler le téléchargement';

  @override
  String get desktopDownloadsRemove => 'Retirer de la liste';

  @override
  String get desktopDownloadsCompleted => 'Terminé';

  @override
  String get desktopDownloadsCancelled =>
      'Annulé. Le fichier partiel a été supprimé.';

  @override
  String get desktopDownloadsFileMissing =>
      'Le fichier a été déplacé ou supprimé.';

  @override
  String get desktopDownloadsFailed => 'Échec';

  @override
  String get desktopDownloadsStarting => 'Démarrage';

  @override
  String desktopDownloadsProgress(String progress, String total) {
    return '$progress sur $total';
  }

  @override
  String get desktopDownloadCompleteToast => 'Téléchargement terminé';

  @override
  String desktopTrayShow(String productName) {
    return 'Afficher $productName';
  }

  @override
  String desktopTrayHide(String productName) {
    return 'Masquer $productName';
  }

  @override
  String desktopBadgeUnreadMessages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Messages non lus : $countString';
  }

  @override
  String get desktopTrayOpenSettings => 'Ouvrir les paramètres';

  @override
  String get desktopTrayStatus => 'Statut';

  @override
  String get desktopTrayAccounts => 'Comptes';

  @override
  String get desktopTrayMuteMic => 'Couper le micro';

  @override
  String get desktopTrayUnmuteMic => 'Réactiver le micro';

  @override
  String get desktopTrayDeafen => 'Mettre en sourdine';

  @override
  String get desktopTrayUndeafen => 'Réactiver le son';

  @override
  String desktopTrayDisconnectFrom(String channel) {
    return 'Se déconnecter de $channel';
  }

  @override
  String get desktopTrayDisconnectVoice => 'Se déconnecter du vocal';

  @override
  String get desktopTrayCheckForUpdates => 'Vérifier les mises à jour';

  @override
  String desktopTrayUpdateNow(String productName) {
    return 'Mettre à jour $productName maintenant';
  }

  @override
  String get desktopTrayCopyBuildInfo => 'Copier les informations de build';

  @override
  String desktopTrayRestart(String productName) {
    return 'Redémarrer $productName';
  }

  @override
  String desktopTrayQuit(String productName) {
    return 'Quitter $productName';
  }

  @override
  String get userSettingsNavDesktop => 'Bureau';

  @override
  String get desktopSettingsWindowSectionTitle => 'Fenêtre de bureau';

  @override
  String get desktopSettingsShowTrayIcon =>
      'Afficher l\'icône dans la zone de notification';

  @override
  String get desktopSettingsShowMenuBarIcon =>
      'Afficher l\'icône dans la barre des menus';

  @override
  String get desktopSettingsMinimizeToTray =>
      'Réduire dans la zone de notification';

  @override
  String get desktopSettingsMinimizeToMenuBar =>
      'Réduire dans la barre des menus';

  @override
  String get desktopSettingsCloseToTray =>
      'Fermer vers la zone de notification';

  @override
  String get desktopSettingsCloseToMenuBar => 'Fermer vers la barre des menus';

  @override
  String get desktopSettingsLaunchAtLogin => 'Lancer à la connexion';

  @override
  String get desktopSettingsStartMinimized => 'Démarrer réduit';

  @override
  String get desktopSettingsStartMinimizedTrayDescription =>
      'Au démarrage de la session, démarrer dans la zone de notification au lieu d\'ouvrir la fenêtre';

  @override
  String get desktopSettingsStartMinimizedMenuBarDescription =>
      'Au démarrage de la session, démarrer dans la barre des menus au lieu d\'ouvrir la fenêtre';

  @override
  String get desktopSettingsRememberWindowState =>
      'Mémoriser la taille et la position de la fenêtre';

  @override
  String get desktopSettingsColoredTrayIcon =>
      'Utiliser l\'icône colorée dans la zone de notification';

  @override
  String get desktopSettingsColoredTrayIconDescription =>
      'Afficher l\'icône en couleur plutôt qu\'une icône monochrome adaptée à votre barre des tâches.';

  @override
  String get desktopSettingsUnreadLauncherBadge =>
      'Afficher un badge sur l\'icône pour les messages non lus';

  @override
  String get desktopSettingsUnreadLauncherBadgeDescription =>
      'Les barres des tâches Linux ne pouvant afficher qu\'un nombre, les messages non lus sans mention affichent 1. Les mentions affichent toujours leur nombre exact.';

  @override
  String get desktopSettingsDarkTaskbarBadge =>
      'Utiliser un badge sombre dans la barre des tâches';

  @override
  String get desktopSettingsDarkTaskbarBadgeDescription =>
      'Afficher le badge de messages non lus sur le bouton de la barre des tâches en gris foncé plutôt qu\'en rouge.';

  @override
  String get desktopSettingsUseNativeTitleBar =>
      'Utiliser la barre de titre native';

  @override
  String get desktopSettingsRestartRequiredDescription =>
      'Prend effet après le redémarrage de l\'application.';

  @override
  String get desktopSettingsTrayIconColorTitle =>
      'Couleur de l\'icône de notification';

  @override
  String get desktopSettingsTrayIconColorColoredNotice =>
      'Désactivez l\'icône colorée pour choisir une couleur ici.';

  @override
  String get desktopSettingsTrayIconColorAuto => 'Suivre la barre des tâches';

  @override
  String get desktopSettingsTrayIconColorAutoDescription =>
      'Choisir automatiquement le blanc ou le noir selon la couleur de votre barre des tâches ou panneau.';

  @override
  String get desktopSettingsTrayIconColorWhite => 'Blanc';

  @override
  String get desktopSettingsTrayIconColorBlack => 'Noir';

  @override
  String get desktopBadgeUnreadMessagesNoCount => 'Messages non lus';

  @override
  String get notificationsInAppLabel =>
      'Afficher les notifications dans l\'application';

  @override
  String get notificationsInAppDescription =>
      'Afficher une bannière en haut de l\'application lorsqu\'un nouveau message arrive pendant que vous l\'utilisez.';

  @override
  String get inAppNotificationSemanticsHint =>
      'Appuyez deux fois pour ouvrir. Balayez vers la gauche pour la notification suivante.';

  @override
  String get notificationsUnreadMessageBadgeLabel =>
      'Activer le badge de messages non lus';

  @override
  String get keybindActionPushToTalk => 'Appuyer pour parler';

  @override
  String get keybindActionPushToMute => 'Appuyer pour couper le micro';

  @override
  String get keybindActionToggleVoiceActivity =>
      'Basculer entre détection vocale et appuyer-pour-parler';

  @override
  String get keybindRecorderSemanticLabel => 'Enregistrer un raccourci';

  @override
  String get keybindRecorderRecording =>
      'Appuyez sur une combinaison de touches ou un bouton de souris…';

  @override
  String get keybindRecorderUnassigned => 'Non assigné';

  @override
  String get keybindMouseButtonLeft => 'Bouton gauche de la souris';

  @override
  String get keybindMouseButtonMiddle => 'Bouton central de la souris';

  @override
  String get keybindMouseButtonRight => 'Bouton droit de la souris';

  @override
  String get keybindMouseButtonBack => 'Bouton retour de la souris';

  @override
  String get keybindMouseButtonForward => 'Bouton suivant de la souris';

  @override
  String keybindMouseButtonNumber(int button) {
    return 'Bouton de souris $button';
  }

  @override
  String get keybindsCustomSectionTitle => 'Raccourcis personnalisés';

  @override
  String get keybindsCustomSectionDescription =>
      'Ajoutez vos propres raccourcis. Un raccourci personnalisé remplace le raccourci intégré pour la même action.';

  @override
  String get keybindsAddKeybind => 'Ajouter un raccourci';

  @override
  String get keybindsRemoveKeybind => 'Supprimer le raccourci';

  @override
  String get keybindsChooseAction => 'Choisir une action';

  @override
  String get keybindsDisableBuiltinLabel =>
      'Désactiver les raccourcis intégrés';

  @override
  String get keybindsDisableBuiltinDescription =>
      'Seuls vos raccourcis personnalisés fonctionneront.';

  @override
  String get keybindsSyncAcrossDevicesLabel =>
      'Synchroniser les raccourcis entre les appareils';

  @override
  String get keybindsSyncAcrossDevicesDescription =>
      'Utiliser les mêmes raccourcis personnalisés et réglages d\'appuyer-pour-parler sur chaque appareil connecté à ce compte.';

  @override
  String get audioAndVideoInputModeTitle => 'Mode d\'entrée';

  @override
  String get audioAndVideoPushToTalkLabel => 'Appuyer pour parler';

  @override
  String get audioAndVideoPushToTalkDescription =>
      'Votre micro ne transmet que lorsque vous maintenez la touche appuyer-pour-parler et que l\'application est au premier plan.';

  @override
  String get audioAndVideoPushToTalkKeybindLabel =>
      'Raccourci appuyer-pour-parler';

  @override
  String get audioAndVideoReleaseDelayLabel => 'Délai de relâchement';

  @override
  String get audioAndVideoReleaseDelayDescription =>
      'Durée pendant laquelle votre micro reste actif après avoir relâché la touche.';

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
      'Seuil de détection automatique';

  @override
  String get audioAndVideoAutoActivityThresholdDescription =>
      'Désactivez pour choisir le niveau sonore requis afin que votre micro transmette.';

  @override
  String get audioAndVideoActivityThresholdLabel => 'Seuil de détection';

  @override
  String get audioAndVideoActivityThresholdDescription =>
      'Votre micro transmet lorsque le volume d\'entrée dépasse ce seuil. Utilisez le test micro pour vérifier vos niveaux.';

  @override
  String get audioAndVideoShowConnectionIdsLabel =>
      'Afficher les identifiants de connexion';

  @override
  String get audioAndVideoShowConnectionIdsDescription =>
      'Afficher l\'identifiant de connexion dans le panneau de connexion vocale, utile pour signaler un problème d\'appel.';

  @override
  String get advancedSettingDisableScreenSharePipLabel =>
      'Désactiver l\'incrustation vidéo pour les partages d\'écran';

  @override
  String get advancedSettingScreenShareAv1OptInLabel =>
      'Autoriser le partage d\'écran en AV1';

  @override
  String get advancedSettingScreenShareHevcOptInLabel =>
      'Autoriser le partage d\'écran en H.265 (HEVC)';

  @override
  String get advancedSettingScreenShareOptInDescription =>
      'Désactivé par défaut car cela peut poser des problèmes de compatibilité pour les spectateurs.';

  @override
  String get entranceSoundSectionTitle => 'Son d\'entrée';

  @override
  String get entranceSoundSectionDescription =>
      'Jouer un court son pour tout le monde lorsque vous rejoignez un salon vocal.';

  @override
  String get entranceSoundUnavailable =>
      'Les sons d\'entrée personnalisés ne sont pas disponibles sur votre compte.';

  @override
  String get entranceSoundLoadFailed =>
      'Impossible de charger vos sons d\'entrée.';

  @override
  String get entranceSoundUploadFailed =>
      'Impossible de téléverser ce son. Utilisez un extrait MP3, OGG, M4A ou WAV de 5,2 secondes maximum.';

  @override
  String get entranceSoundUpdateFailed =>
      'Impossible de mettre à jour votre son d\'entrée.';

  @override
  String get entranceSoundTooLarge => 'Ce fichier dépasse 1 Mo.';

  @override
  String get entranceSoundAppliesTo => 'S\'applique à';

  @override
  String get entranceSoundScopeGlobal => 'Toutes les communautés et MP';

  @override
  String get entranceSoundScopeGlobalDescription =>
      'Utilisé par défaut sauf si un son propre à une communauté ou aux MP le remplace.';

  @override
  String get entranceSoundScopeGuilds => 'Toutes les communautés';

  @override
  String get entranceSoundScopeGuildsDescription =>
      'Utilisé dans les communautés qui n\'ont pas leur propre son.';

  @override
  String get entranceSoundScopeDms => 'Messages privés';

  @override
  String get entranceSoundScopeDmsDescription =>
      'Utilisé pour tous les appels en message privé.';

  @override
  String get entranceSoundScopeGuildDescription =>
      'Utilisé uniquement dans cette communauté.';

  @override
  String get entranceSoundNone => 'Aucun son';

  @override
  String entranceSoundDuration(String seconds) {
    return '$seconds s';
  }

  @override
  String get entranceSoundPreview => 'Écouter le son';

  @override
  String get entranceSoundDelete => 'Supprimer de la bibliothèque';

  @override
  String get entranceSoundUpload => 'Téléverser un nouveau son';

  @override
  String entranceSoundLibraryCount(int count, int max) {
    return 'Bibliothèque : $count sur $max';
  }

  @override
  String get streamerModeSectionTitle => 'Mode streamer';

  @override
  String get streamerModeSectionDescription =>
      'Masquer vos informations personnelles et rendre l\'application silencieuse pendant que vous diffusez ou partagez votre écran.';

  @override
  String get streamerModeEnableLabel => 'Activer le mode streamer';

  @override
  String get streamerModeAutoEnableLabel =>
      'Activer automatiquement le mode streamer';

  @override
  String get streamerModeAutoEnableDescription =>
      'S\'active lorsqu\'OBS ou XSplit est en cours d\'exécution.';

  @override
  String get streamerModeHidePersonalLabel =>
      'Masquer les informations personnelles';

  @override
  String get streamerModeHidePersonalDescription =>
      'Masque votre adresse e-mail, vos connexions de profil et vos notes.';

  @override
  String get streamerModeHideInviteLinksLabel =>
      'Masquer les liens d\'invitation';

  @override
  String get streamerModeHideInviteLinksDescription =>
      'Les liens d\'invitation sont masqués mais peuvent toujours être copiés.';

  @override
  String get streamerModeDisableSoundsLabel =>
      'Désactiver tous les effets sonores';

  @override
  String get streamerModeDisableNotificationsLabel =>
      'Désactiver les notifications';

  @override
  String get streamerModeNagbarMessage =>
      'Le mode streamer est activé. Vos informations personnelles sont masquées.';

  @override
  String get streamerModeNagbarDisable => 'Désactiver';

  @override
  String get languageAndTimeRegionalFormatTitle => 'Format régional';

  @override
  String get languageAndTimeRegionalFormatDescription =>
      'Les dates, heures et nombres suivent ce format. Les prix restent dans la devise de votre pays de facturation.';

  @override
  String get languageAndTimeRegionalFormatSearch => 'Rechercher des formats…';

  @override
  String get languageAndTimeRegionalFormatSameAsLanguage =>
      'Identique à la langue';

  @override
  String get languageAndTimeRegionalFormatSystem => 'Format système';

  @override
  String get languageAndTimeDateFormatTitle => 'Format de date';

  @override
  String get languageAndTimeDateFormatAuto => 'Automatique';

  @override
  String get languageAndTimeDateFormatIso => 'ISO 8601';

  @override
  String get languageAndTimeDateFormatDayFirst => 'Jour en premier';

  @override
  String get languageAndTimeDateFormatMonthFirst => 'Mois en premier';

  @override
  String get languageAndTimeFormatSyncFailed =>
      'Impossible d\'enregistrer votre format. Réessayez.';

  @override
  String get advancedSettingSequentialFileSendLabel =>
      'Envoyer les messages avec fichiers dans l\'ordre';

  @override
  String get advancedSettingSequentialFileSendDescription =>
      'Attendre la fin des téléversements précédents afin que les messages contenant des fichiers arrivent dans l\'ordre d\'envoi.';

  @override
  String get advancedSettingKeepAttachmentsOnEmptyEditLabel =>
      'Conserver les pièces jointes lors d\'une modification vide';

  @override
  String get advancedSettingKeepAttachmentsOnEmptyEditDescription =>
      'Enregistrer une modification sans texte conserve les pièces jointes au lieu de ne rien faire.';

  @override
  String get advancedSettingDoubleClickActionsLabel =>
      'Double-cliquer sur un message pour le modifier ou y répondre';

  @override
  String get advancedSettingDoubleClickActionsDescription =>
      'Double-cliquez sur votre propre message pour le modifier, ou sur celui de quelqu\'un d\'autre pour y répondre.';

  @override
  String get messagesMediaConvertEmoticonsLabel =>
      'Convertir les émoticônes en emojis';

  @override
  String get messagesMediaConvertEmoticonsDescription =>
      'Transforme des textes comme :) en 🙂 lorsque vous envoyez un message.';

  @override
  String get languageAndTimeSpellcheckTitle => 'Vérification orthographique';

  @override
  String get languageAndTimeSpellcheckLabel =>
      'Activer la vérification orthographique';

  @override
  String get languageAndTimeSpellcheckDescription =>
      'Souligner les mots mal orthographiés pendant la saisie de vos messages.';

  @override
  String get securityPasskeyTwoFactorLabel =>
      'Exiger une clé d\'accès comme second facteur';

  @override
  String get securityPasskeyTwoFactorDescription =>
      'Demander une clé d\'accès après votre mot de passe lors de la connexion.';

  @override
  String get securityPasskeyTwoFactorFailed =>
      'Impossible de mettre à jour l\'authentification à deux facteurs par clé d\'accès.';

  @override
  String get advancedSettingShowHelpButtonLabel =>
      'Afficher le bouton du centre d\'aide';

  @override
  String get advancedSettingShowHelpButtonDescription =>
      'Afficher le bouton point d\'interrogation en bas de la liste des communautés.';

  @override
  String get advancedSettingsCategoryExperimental => 'Expérimental';

  @override
  String get advancedSettingHideBlockedMessagesLabel =>
      'Masquer les messages des utilisateurs bloqués';

  @override
  String get advancedSettingHideBlockedMessagesDescription =>
      'Les messages bloqués sont retirés de la discussion au lieu d\'afficher une ligne repliée.';

  @override
  String get accessibilityAnimateGifPickerLabel =>
      'Lire les GIF dans le sélecteur de GIF';

  @override
  String get guildVanityUrlTitle => 'URL personnalisée';

  @override
  String get guildVanityUrlDescription =>
      'Donnez un lien d\'invitation personnalisé à votre communauté. Laissez vide pour le supprimer.';

  @override
  String get guildVanityUrlHint => 'votre-communaute';

  @override
  String get guildVanityUrlSave => 'Enregistrer';

  @override
  String guildVanityUrlUses(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count utilisations',
      one: '1 utilisation',
    );
    return '$_temp0';
  }

  @override
  String get guildVanityUrlSaved => 'URL personnalisée enregistrée.';

  @override
  String get guildVanityUrlRemoved =>
      'Votre URL personnalisée a été supprimée.';

  @override
  String get guildVanityUrlSaveFailed =>
      'Impossible d\'enregistrer l\'URL personnalisée. Elle est peut-être déjà prise.';

  @override
  String get guildVanityUrlLoadFailed =>
      'Impossible de charger l\'URL personnalisée. Réessayez.';

  @override
  String get guildVanityUrlTooShort =>
      'L\'URL personnalisée doit contenir au moins 2 caractères.';

  @override
  String get guildVanityUrlTooLong =>
      'L\'URL personnalisée ne doit pas dépasser 32 caractères.';

  @override
  String get guildVanityUrlInvalidCharacters =>
      'L\'URL personnalisée ne peut contenir que des lettres, des chiffres et des tirets entre eux.';

  @override
  String get operatorPassWallTitle => 'Mur des opérateurs';

  @override
  String get operatorPassWallShowMeLabel => 'M\'afficher sur le mur';

  @override
  String get operatorPassWallSendChangesLabel =>
      'Envoyer les modifications de profil sur le mur';

  @override
  String get operatorPassWallReleaseListLabel =>
      'Ajouter mon nom à la liste annuelle des opérateurs';

  @override
  String get operatorPassWallReleaseListDescription =>
      'Chaque liste annuelle figure dans les notes d\'une version d\'OpenPak et dans un fichier de son code source. Les versions antérieures et les copies réalisées par d\'autres ne peuvent pas être retirées.';

  @override
  String get operatorPassLabsTitle => 'OpenPak Labs';

  @override
  String get operatorPassLabsDescription =>
      'Votre pass ouvre l\'accès à #operators dans OpenPak Labs, où vous pouvez discuter d\'auto-hébergement, de bots et de l\'API.';

  @override
  String get operatorPassShowOperatorsLabel => 'Afficher #operators';

  @override
  String get operatorPassShowOperatorsDescription =>
      'Désactiver cette option retire votre accès à #operators jusqu\'à ce que vous la réactiviez.';

  @override
  String get operatorPassGreetingLabel =>
      'Me souhaiter la bienvenue dans #operators';

  @override
  String get operatorPassGreetingDescription =>
      'Nous vous souhaitons la bienvenue par votre nom une seule fois dans #operators, peu après la livraison de votre pass ou l\'activation de cette option.';

  @override
  String get operatorPassUpdateFailed =>
      'Impossible de mettre à jour vos paramètres d\'Operator Pass.';

  @override
  String get macPermissionMicrophone => 'Micro';

  @override
  String get macPermissionCamera => 'Appareil photo';

  @override
  String get macPermissionScreenRecording => 'Enregistrement de l\'écran';

  @override
  String get macPermissionInputMonitoring => 'Surveillance de l\'entrée';

  @override
  String get macPermissionMicrophonePurpose =>
      'Permet aux autres de vous entendre lors des appels.';

  @override
  String get macPermissionCameraPurpose =>
      'Permet aux autres de vous voir en vidéo.';

  @override
  String get macPermissionScreenRecordingPurpose =>
      'Vous permet de partager votre écran ou une fenêtre.';

  @override
  String get macPermissionInputMonitoringPurpose =>
      'Permet à l\'appuyer-pour-parler et aux raccourcis de fonctionner dans d\'autres applications.';

  @override
  String get macPermissionAllow => 'Autoriser';

  @override
  String get macPermissionOpenSystemSettings => 'Ouvrir Réglages Système';

  @override
  String macPermissionQuitPromptAdvice(String productName) {
    return 'Si macOS propose de quitter et rouvrir $productName, choisissez Plus tard.';
  }

  @override
  String get macPermissionAllowed => 'Autorisé';

  @override
  String get macPermissionNotAllowed => 'Non autorisé';

  @override
  String get macPermissionNotNow => 'Pas maintenant';

  @override
  String get macPermissionRelaunchToApply => 'Relancer pour appliquer';

  @override
  String macPermissionProgress(int current, int total) {
    return 'Étape $current sur $total';
  }

  @override
  String get macPermissionsSettingsTitle => 'Autorisations macOS';

  @override
  String macPermissionsSettingsDescription(String productName) {
    return 'Vérifiez les autorisations utilisées par $productName pour la voix, la vidéo, le partage d\'écran et les raccourcis.';
  }

  @override
  String audioAndVideoEnablePlatformPermission(String permissionName) {
    return 'Activer l\'autorisation $permissionName';
  }

  @override
  String audioAndVideoPushToTalkPermissionLimited(
    String productName,
    String permissionName,
  ) {
    return 'Appuyer-pour-parler ne fonctionne que lorsque $productName est au premier plan tant que $permissionName n\'est pas activée.';
  }

  @override
  String get audioAndVideoPushToTalkGlobalDescription =>
      'Votre micro ne transmet que lorsque vous maintenez la touche appuyer-pour-parler.';

  @override
  String get mediaPermissionBlockedMicrophoneTitle =>
      'Autorisation du micro requise';

  @override
  String get mediaPermissionBlockedCameraTitle =>
      'Autorisation de la caméra requise';

  @override
  String get mediaPermissionBlockedScreenTitle =>
      'Autorisation d\'enregistrement de l\'écran requise';

  @override
  String mediaPermissionBlockedMicrophoneBody(String productName) {
    return '$productName a besoin d\'accéder à votre micro. Autorisez l\'accès au micro dans les paramètres de confidentialité de votre système d\'exploitation et redémarrez l\'application.';
  }

  @override
  String mediaPermissionBlockedCameraBody(String productName) {
    return '$productName a besoin d\'accéder à votre caméra. Autorisez l\'accès à la caméra dans les paramètres de confidentialité de votre système d\'exploitation et redémarrez l\'application.';
  }

  @override
  String mediaPermissionBlockedScreenBody(String productName) {
    return '$productName a besoin de l\'accès à l\'enregistrement de l\'écran. Autorisez l\'enregistrement de l\'écran dans les paramètres de confidentialité de votre système d\'exploitation et redémarrez l\'application.';
  }

  @override
  String get messageAuthorMenuMention => 'Mentionner';

  @override
  String get messageAuthorMenuCopyWebhookId => 'Copier l\'ID du webhook';

  @override
  String reactionTooltipReactedBy(String emojiName, String reactors) {
    return '$emojiName ajouté par $reactors';
  }

  @override
  String reactionTooltipOthers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count autres',
      one: '1 autre',
    );
    return '$_temp0';
  }

  @override
  String reactionTooltipListPair(String first, String second) {
    return '$first et $second';
  }

  @override
  String reactionTooltipListMany(String items, String last) {
    return '$items et $last';
  }

  @override
  String get reactionTooltipViewAll => 'Cliquez pour voir toutes les réactions';

  @override
  String get emojiMenuFavorite => 'Ajouter l\'emoji aux favoris';

  @override
  String get emojiMenuUnfavorite => 'Retirer l\'emoji des favoris';

  @override
  String get emojiMenuCopyUrl => 'Copier l\'URL de l\'emoji';

  @override
  String get emojiMenuOpenInBrowser => 'Ouvrir l\'emoji dans le navigateur';

  @override
  String get emojiMenuCopyId => 'Copier l\'ID de l\'emoji';

  @override
  String get stickerMenuFavorite => 'Ajouter le sticker aux favoris';

  @override
  String get stickerMenuUnfavorite => 'Retirer le sticker des favoris';

  @override
  String get stickerMenuCopyId => 'Copier l\'ID du sticker';

  @override
  String get stickerMenuCopyUrl => 'Copier l\'URL du sticker';

  @override
  String get stickerMenuOpenInBrowser => 'Ouvrir le sticker dans le navigateur';

  @override
  String get emojiMenuCloneTo => 'Cloner l\'emoji vers…';

  @override
  String get stickerMenuCloneTo => 'Cloner le sticker vers…';

  @override
  String get expressionMenuEmojiSlotsFull => 'Emplacements d\'emojis pleins';

  @override
  String get expressionMenuStickerSlotsFull =>
      'Emplacements de stickers pleins';

  @override
  String emojiClonedToast(String sourceName, String targetName) {
    return ':$sourceName: cloné vers $targetName';
  }

  @override
  String stickerClonedToast(String stickerName, String targetName) {
    return 'Sticker $stickerName cloné vers $targetName';
  }

  @override
  String get gifPickerImportFavorites => 'Importer des GIF';

  @override
  String get gifPickerExportFavorites => 'Exporter les URL des GIF';

  @override
  String get gifExportFailed => 'Impossible d\'exporter les URL des GIF';

  @override
  String get gifImportTitle => 'Importer des GIF favoris';

  @override
  String get gifImportUrlsLabel => 'URL des GIF';

  @override
  String get gifImportInstructions =>
      'Collez les URL des GIF ci-dessous, une par ligne.';

  @override
  String get gifImportLimitReached =>
      'Vous avez atteint la limite de GIF favoris.';

  @override
  String get gifImportStart => 'Importer';

  @override
  String get gifImportCancel => 'Annuler l\'importation';

  @override
  String get gifImportClose => 'Fermer';

  @override
  String get gifImportDone => 'Terminé';

  @override
  String get gifImportMore => 'Importer davantage';

  @override
  String get gifImportBackground =>
      'Vous pouvez fermer cette fenêtre. L\'importation se poursuivra en arrière-plan.';

  @override
  String gifImportProgress(
    int processedCount,
    int totalCount,
    int importedCount,
  ) {
    return 'Importation… $processedCount / $totalCount traités, $importedCount ajoutés.';
  }

  @override
  String gifImportComplete(int importedCount) {
    String _temp0 = intl.Intl.pluralLogic(
      importedCount,
      locale: localeName,
      other: 'Importation terminée. $importedCount GIF ajoutés.',
      one: 'Importation terminée. 1 GIF ajouté.',
    );
    return '$_temp0';
  }

  @override
  String gifImportCompleteWithSkipped(int importedCount, int skippedCount) {
    String _temp0 = intl.Intl.pluralLogic(
      importedCount,
      locale: localeName,
      other:
          'Importation terminée. $importedCount GIF ajoutés, $skippedCount ignorés (doublons ou limite atteinte).',
      one:
          'Importation terminée. 1 GIF ajouté, $skippedCount ignorés (doublons ou limite atteinte).',
    );
    return '$_temp0';
  }

  @override
  String get mediaViewerDownload => 'Télécharger le média';

  @override
  String get mediaViewerRotateClockwise => 'Pivoter dans le sens horaire';

  @override
  String get mediaViewerRotateCounterclockwise =>
      'Pivoter dans le sens antihoraire';

  @override
  String get mediaViewerResetPosition => 'Réinitialiser la position du média';

  @override
  String get keybindActionReplyAdjacent =>
      'Répondre au message précédent ou suivant';

  @override
  String get keybindActionEditAdjacent =>
      'Modifier votre message précédent ou suivant';

  @override
  String get keybindActionToggleEmbeds =>
      'Afficher ou masquer les aperçus de liens';

  @override
  String get chatMediaUrlCopied => 'URL copiée dans le presse-papiers';

  @override
  String get chatMediaMoreActions => 'Plus d\'actions sur le média';

  @override
  String get chatMediaReverseImageSearch => 'Recherche d\'image inversée';

  @override
  String get chatMediaCopyAttachmentId => 'Copier l\'ID de la pièce jointe';

  @override
  String get chatMessageRemoveReactions => 'Supprimer les réactions';

  @override
  String get searchProviderDefaultHint => 'Par défaut';

  @override
  String get searchProviderPickerWebSearchTitle =>
      'Choisir un moteur de recherche web';

  @override
  String get searchProviderPickerReverseImageTitle =>
      'Choisir un moteur de recherche d\'image inversée';

  @override
  String get searchProviderPickerTranslationTitle =>
      'Choisir un service de traduction';

  @override
  String get searchProviderPickerWebSearchLabel => 'Moteur de recherche web';

  @override
  String get searchProviderPickerReverseImageLabel =>
      'Moteur de recherche d\'image inversée';

  @override
  String get searchProviderPickerTranslationLabel => 'Service de traduction';

  @override
  String searchProviderPickerWebSearchDescription(
    String productName,
    String settingsPath,
  ) {
    return 'Choisissez où $productName doit rechercher le texte sélectionné. Nous mémoriserons votre choix. Vous pourrez le modifier ou ajouter votre propre fournisseur plus tard dans $settingsPath.';
  }

  @override
  String searchProviderPickerReverseImageDescription(
    String productName,
    String settingsPath,
  ) {
    return 'Choisissez où $productName doit envoyer les images pour une recherche inversée. Nous mémoriserons votre choix. Vous pourrez le modifier ou ajouter votre propre fournisseur plus tard dans $settingsPath.';
  }

  @override
  String searchProviderPickerTranslationDescription(
    String productName,
    String settingsPath,
  ) {
    return 'Choisissez où $productName doit envoyer le texte sélectionné pour le traduire. Nous mémoriserons votre choix. Vous pourrez le modifier ou ajouter votre propre fournisseur plus tard dans $settingsPath.';
  }

  @override
  String searchProviderPickerSettingsPath(String settings, String section) {
    return '$settings > $section';
  }

  @override
  String get searchProviderPickerSearchAction => 'Rechercher';

  @override
  String get chatMessageCopySelection => 'Copier';

  @override
  String get chatMessageSearchWeb => 'Rechercher sur le web';

  @override
  String chatMediaCopy(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'image': 'Copier l\'image',
      'gif': 'Copier le GIF',
      'gifv': 'Copier le GIF',
      'video': 'Copier la vidéo',
      'audio': 'Copier l\'audio',
      'file': 'Copier le lien',
      'other': 'Copier le média',
    });
    return '$_temp0';
  }

  @override
  String chatMediaCopyLink(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'image': 'Copier le lien de l\'image',
      'gif': 'Copier le lien du GIF',
      'gifv': 'Copier le lien du GIF',
      'video': 'Copier le lien de la vidéo',
      'audio': 'Copier le lien audio',
      'file': 'Copier le lien du fichier',
      'other': 'Copier le lien',
    });
    return '$_temp0';
  }

  @override
  String chatMediaOpenLink(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'image': 'Ouvrir le lien de l\'image',
      'gif': 'Ouvrir le lien du GIF',
      'gifv': 'Ouvrir le lien du GIF',
      'video': 'Ouvrir le lien de la vidéo',
      'audio': 'Ouvrir le lien audio',
      'file': 'Ouvrir le lien du fichier',
      'other': 'Ouvrir le lien',
    });
    return '$_temp0';
  }

  @override
  String chatMediaDownload(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'image': 'Télécharger l\'image',
      'gif': 'Télécharger le GIF',
      'gifv': 'Télécharger le GIF',
      'video': 'Télécharger la vidéo',
      'audio': 'Télécharger l\'audio',
      'file': 'Télécharger le fichier',
      'other': 'Télécharger le média',
    });
    return '$_temp0';
  }

  @override
  String chatMessagePressShortcutToReact(String shortcut) {
    return 'Appuyez sur $shortcut pour réagir';
  }

  @override
  String get railMenuMarkAllDmsRead => 'Marquer tous les MP comme lus';

  @override
  String get railMenuShowInlineDmList =>
      'Afficher la liste des MP dans la barre';

  @override
  String get railMenuCollapseInlineDmList =>
      'Réduire la liste des MP dans la barre';

  @override
  String get railMenuShowUnreadDmCountWhenCollapsed =>
      'Afficher le nombre de MP non lus lorsque réduit';

  @override
  String get railMenuShowIncomingFriendRequestCount =>
      'Afficher le nombre de demandes d\'ami reçues';

  @override
  String get railMenuMarkAllCommunitiesRead =>
      'Marquer toutes les communautés comme lues';

  @override
  String get railMenuMuteDms => 'Désactiver les notifications des MP';

  @override
  String get railMenuUnmuteDms => 'Réactiver les notifications des MP';

  @override
  String get railMenuDmNotificationSettings =>
      'Paramètres de notification des MP';

  @override
  String get railMenuDmPrivacySettings =>
      'Paramètres de confidentialité des MP';

  @override
  String get railMenuIncomingCallsNobody => 'Appels entrants : personne';

  @override
  String get railMenuIncomingCallsFriendsOnly =>
      'Appels entrants : amis uniquement';

  @override
  String get railMenuIncomingCallsEveryone => 'Appels entrants : tout le monde';

  @override
  String get railMenuGroupChatAddsNobody => 'Ajout aux groupes : personne';

  @override
  String get railMenuGroupChatAddsFriendsOnly =>
      'Ajout aux groupes : amis uniquement';

  @override
  String get railMenuGroupChatAddsEveryone =>
      'Ajout aux groupes : tout le monde';

  @override
  String get railMenuHideHelpButton => 'Masquer le bouton du centre d\'aide';

  @override
  String get channelHeaderShowMembers => 'Afficher les membres';

  @override
  String get channelHeaderHideMembers => 'Masquer les membres';

  @override
  String get channelHeaderMembersUnavailable =>
      'Liste des membres indisponible à cette largeur d\'écran';

  @override
  String chatInlineEditEscapeHint(String action) {
    return 'Échap pour $action';
  }

  @override
  String chatInlineEditEnterHint(String action) {
    return 'Entrée pour $action';
  }

  @override
  String get chatInlineEditCancelAction => 'annuler';

  @override
  String get chatInlineEditSaveAction => 'enregistrer';

  @override
  String chatReplyJumpToMessage(String authorName) {
    return 'Aller au message de $authorName';
  }

  @override
  String get composerPlusMenuOpen => 'Ouvrir le menu';

  @override
  String get composerPlusUploadFile => 'Téléverser un fichier';

  @override
  String get composerPlusUploadAsFile =>
      'Téléverser votre message en tant que fichier';

  @override
  String get composerPlusSendGift => 'Envoyer un cadeau';

  @override
  String get composerPlusSendVoiceMessage => 'Envoyer un message vocal';

  @override
  String get composerPlusCustomize => 'Personnaliser';

  @override
  String get composerPlusCannotUploadFiles =>
      'Vous ne pouvez pas téléverser de fichiers dans ce salon.';

  @override
  String get composerPendingStickerRemove => 'Retirer le sticker';

  @override
  String uploadDropTitle(String destination) {
    return 'Téléverser dans $destination';
  }

  @override
  String uploadDropDirectTitle(String destination) {
    return 'Téléverser directement dans $destination';
  }

  @override
  String get uploadDropDescription =>
      'Vous pouvez ajouter des commentaires avant de téléverser. Maintenez Maj pour téléverser directement.';

  @override
  String get uploadDropDirectDescription =>
      'Les fichiers seront envoyés immédiatement sans aperçu.';

  @override
  String get uploadDropSlowmodeDescription =>
      'Vous pouvez ajouter des commentaires avant de téléverser. Le téléversement direct est désactivé pendant le mode lent.';

  @override
  String get uploadDropDirectActive => 'Téléversement direct activé';

  @override
  String get uploadDropHoldHint => 'Maintenez pour un téléversement instantané';

  @override
  String get userMenuViewProfile => 'Voir le profil';

  @override
  String get userMenuMention => 'Mentionner';

  @override
  String get userMenuMessage => 'Envoyer un message';

  @override
  String get userMenuStartVoiceCall => 'Démarrer un appel vocal';

  @override
  String get userMenuAddNote => 'Ajouter une note';

  @override
  String get userMenuChangeFriendNickname => 'Modifier le surnom de l\'ami';

  @override
  String get userMenuInviteToCommunity => 'Inviter dans une communauté';

  @override
  String get userMenuAddFriend => 'Ajouter en ami';

  @override
  String get userMenuFriendRequestSent => 'Demande d\'ami envoyée';

  @override
  String get userMenuAcceptFriendRequest => 'Accepter la demande d\'ami';

  @override
  String get userMenuIgnoreFriendRequest => 'Ignorer la demande d\'ami';

  @override
  String get userMenuCancelFriendRequest => 'Annuler la demande d\'ami';

  @override
  String get userMenuRemoveFriend => 'Retirer des amis';

  @override
  String get userMenuReportMessage => 'Signaler le message';

  @override
  String get userMenuReportProfile => 'Signaler le profil';

  @override
  String get userMenuBlock => 'Bloquer';

  @override
  String get userMenuUnblock => 'Débloquer';

  @override
  String get userMenuRemoveFromThread => 'Retirer du fil de discussion';

  @override
  String get userMenuDebugUser => 'Déboguer l\'utilisateur';

  @override
  String get userMenuDebugMember => 'Déboguer le membre';

  @override
  String get userMenuCopyUserId => 'Copier l\'ID de l\'utilisateur';

  @override
  String get confirmShiftSkipTipLabel => 'Astuce :';

  @override
  String confirmShiftSkipTipBody(String key) {
    return 'Maintenez $key en choisissant cette action pour ignorer cette confirmation.';
  }

  @override
  String get confirmShiftKeyLabel => 'Maj';

  @override
  String get roleMenuCopyId => 'Copier l\'ID du rôle';

  @override
  String get roleMenuDuplicate => 'Dupliquer le rôle';

  @override
  String roleDuplicateName(String name) {
    return 'Copie de $name';
  }

  @override
  String get userProfileEditNoteLabel => 'Modifier la note';

  @override
  String get userProfileLimitedNotice =>
      'Cet utilisateur a limité son profil. Certains détails sont masqués aux personnes qui ne sont pas ses amis.';

  @override
  String get userProfileVoiceInVoice => 'En vocal';

  @override
  String get userProfileVoiceStreaming => 'En diffusion';

  @override
  String get userProfileVoiceJoin => 'Rejoindre le vocal';

  @override
  String get userProfileVoiceOpen => 'Ouvrir le vocal';

  @override
  String get userProfileVoiceActivityCall => 'Appel';

  @override
  String userProfileVoiceOtherCalls(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Et $count autres appels',
      one: 'Et 1 autre appel',
    );
    return '$_temp0';
  }

  @override
  String get userProfileCopyAvatarUrl => 'Copier l\'URL de l\'avatar';

  @override
  String get userProfileOpenAvatar => 'Ouvrir l\'avatar dans le navigateur';

  @override
  String get userProfileReverseSearchAvatar =>
      'Recherche inversée sur l\'avatar';

  @override
  String get userProfileCopyBannerUrl => 'Copier l\'URL de la bannière';

  @override
  String get userProfileOpenBanner => 'Ouvrir la bannière dans le navigateur';

  @override
  String get userProfileReverseSearchBanner =>
      'Recherche inversée sur la bannière';

  @override
  String get userProfileTabOverview => 'Aperçu';

  @override
  String userProfileTabMutualGroups(int count) {
    return 'Groupes en commun ($count)';
  }

  @override
  String userProfileTabMutualPlaces(int count) {
    return 'Lieux en commun ($count)';
  }

  @override
  String userProfileGroupMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count membres',
      one: '1 membre',
    );
    return '$_temp0';
  }

  @override
  String get userProfileVoiceNoPreview => 'Pas encore d\'aperçu';

  @override
  String get userProfileVoiceWatching => 'En train de regarder';

  @override
  String get userProfileVoiceCannotJoin =>
      'Vous ne pouvez pas rejoindre ce salon vocal';

  @override
  String get userProfileNotePlaceholder => 'Cliquez pour ajouter une note';

  @override
  String get userProfileMutualPlacesTitle => 'Lieux en commun';

  @override
  String get userProfileMutualGroupsTitle => 'Groupes en commun';

  @override
  String get keybindCheatsheetTitle => 'Raccourcis clavier';

  @override
  String get keybindSectionAccounts => 'Comptes';

  @override
  String get keybindActionSwitchVoiceChannel => 'Changer de salon vocal';

  @override
  String get keybindActionToggleDownloads =>
      'Afficher ou masquer le panneau des téléchargements';

  @override
  String get keybindActionOpenAccountSwitcher =>
      'Ouvrir le sélecteur de compte';

  @override
  String get keybindActionSwitchAccountNext => 'Passer au compte suivant';

  @override
  String get keybindActionSwitchAccountPrevious => 'Passer au compte précédent';

  @override
  String get keybindActionSwitchAccountRecent =>
      'Revenir au dernier compte utilisé';

  @override
  String get keybindActionJumpOtherAccountMention =>
      'Aller à la mention la plus récente sur un autre compte';

  @override
  String get keybindActionSearchOtherAccounts =>
      'Rechercher dans les autres comptes';

  @override
  String keybindActionSwitchAccountSlot(int slot) {
    return 'Passer au compte $slot';
  }

  @override
  String get keybindsNoOtherAccountMentions =>
      'Aucune nouvelle mention sur vos autres comptes.';

  @override
  String get quickSwitcherSectionOtherAccounts => 'Autres comptes';

  @override
  String get quickSwitcherSearchingAllUsers =>
      'Recherche parmi tous les utilisateurs';

  @override
  String quickSwitcherSearchingCommunityUsers(String communityName) {
    return 'Recherche d\'utilisateurs dans $communityName';
  }

  @override
  String quickSwitcherAccountOnHost(String accountName, String host) {
    return '$accountName sur $host';
  }

  @override
  String get quickSwitcherAccountSessionExpired => 'Session expirée';

  @override
  String get quickSwitcherSectionPreviousChannels => 'Salons précédents';

  @override
  String get quickSwitcherSectionUnreadChannels => 'Salons non lus';

  @override
  String get quickSwitcherSearchingTextChannels =>
      'Recherche de salons textuels';

  @override
  String get quickSwitcherSearchingVoiceChannels =>
      'Recherche de salons vocaux';

  @override
  String get quickSwitcherSearchingCommunities => 'Recherche de communautés';

  @override
  String get quickSwitcherGoToMessage => 'Aller au message';

  @override
  String get quickSwitcherOpenLink => 'Ouvrir le lien';

  @override
  String get quickSwitcherSearchingPeople => 'Recherche de personnes…';

  @override
  String quickSwitcherSuggestionForQuery(
    String query,
    String label,
    int position,
    int count,
  ) {
    return 'Suggestion de saisie semi-automatique pour $query : $label, $position sur $count';
  }

  @override
  String quickSwitcherSuggestion(String label, int position, int count) {
    return 'Suggestion de saisie semi-automatique : $label, $position sur $count';
  }

  @override
  String quickSwitcherResultPosition(int position, int count) {
    return '$position sur $count';
  }

  @override
  String get quickSwitcherRecentChannelsEmpty =>
      'Vos salons récents s\'affichent ici';

  @override
  String get quickSwitcherNoOtherAccounts =>
      'Aucun autre compte n\'est connecté';

  @override
  String get keybindsMoreOptions => 'Plus d\'options de raccourci';

  @override
  String get keybindsCustomOptions => 'Options du raccourci personnalisé';

  @override
  String get keybindsSetCustom => 'Définir un raccourci personnalisé';

  @override
  String keybindsSetCustomFor(String label) {
    return 'Définir un raccourci personnalisé pour « $label »';
  }

  @override
  String get keybindsDisableBuiltin => 'Désactiver le raccourci intégré';

  @override
  String get keybindsReEnableBuiltin => 'Réactiver le raccourci intégré';

  @override
  String get keybindsResetToBuiltin => 'Réinitialiser au raccourci intégré';

  @override
  String keybindsResetActionToBuiltin(String label) {
    return 'Réinitialiser « $label » au raccourci intégré';
  }

  @override
  String get keybindsAddAnotherCustom =>
      'Ajouter un autre raccourci personnalisé';

  @override
  String get keybindsGlobalKeybind => 'Raccourci global';

  @override
  String get keybindsDeleteKeybind => 'Supprimer le raccourci';

  @override
  String get keybindsResetToDefaults => 'Réinitialiser par défaut';

  @override
  String get keybindsResetAllTitle => 'Réinitialiser tous les raccourcis ?';

  @override
  String get keybindsResetAllDescription =>
      'Cela supprime tous vos raccourcis personnalisés et réactive tous les raccourcis intégrés. Cette action est irréversible.';

  @override
  String keybindsConflictsWith(String label) {
    return 'En conflit avec $label';
  }

  @override
  String get keybindsUnassignedAction => '(non assigné)';

  @override
  String get keybindsNoCustomYet =>
      'Aucun raccourci personnalisé pour le moment.';

  @override
  String get keybindsNoCustomMatch =>
      'Aucun raccourci personnalisé ne correspond à cette recherche.';

  @override
  String get keybindsNoDefaultsMatch =>
      'Aucun raccourci ne correspond à cette recherche.';

  @override
  String get keybindsChipOverridden => 'Remplacé';

  @override
  String get keybindsChipDisabled => 'Désactivé';

  @override
  String get keybindsChipUnassigned => 'Non assigné';

  @override
  String get keybindsPausedWhileRecording =>
      'Les raccourcis sont mis en pause pendant l\'enregistrement.';

  @override
  String get keybindRecorderClear => 'Effacer le raccourci';

  @override
  String get keybindsChooseActionHint => 'Choisissez une action.';

  @override
  String get accountSwitcherSlotHint =>
      'Appuyez sur 1 à 9 pour changer directement de compte.';

  @override
  String get accountSwitcherOpenHint => 'Ouvrez ceci à tout moment avec';

  @override
  String get accountSwitcherManageHint =>
      'Choisissez un compte pour le gérer, ou faites glisser les comptes pour les réorganiser.';

  @override
  String get accountSwitcherDone => 'Terminé';

  @override
  String get accountSwitcherCurrentAccount => 'Compte actuel';

  @override
  String accountSwitcherSlotPosition(int slot) {
    return 'Appuyez sur $slot';
  }

  @override
  String get accountSwitcherMoveLeft => 'Déplacer vers la gauche';

  @override
  String get accountSwitcherMoveRight => 'Déplacer vers la droite';

  @override
  String accountSwitcherMoved(String displayName, int position, int count) {
    return '$displayName déplacé à la position $position sur $count';
  }

  @override
  String get accountSwitcherSearch => 'Rechercher des comptes';

  @override
  String accountSwitcherNoMatches(String query) {
    return 'Aucun compte ne correspond à « $query ».';
  }

  @override
  String userAreaPushToTalkOn(String pushToTalkHint) {
    return 'Appuyer-pour-parler est activé. Maintenez $pushToTalkHint pour parler.';
  }

  @override
  String get userAreaPushToTalkOnNoKey =>
      'Appuyer-pour-parler est activé. Maintenez votre touche appuyer-pour-parler pour parler.';

  @override
  String get voiceMutedByModerators => 'Micro coupé par les modérateurs';

  @override
  String get voiceDeafenedByModerators => 'Son coupé par les modérateurs';

  @override
  String get voiceNoSpeakPermission =>
      'Vous ne pouvez pas parler dans ce salon';

  @override
  String get voiceMenuInputProfile => 'Profil d\'entrée';

  @override
  String get voiceMenuInputLevel => 'Niveau d\'entrée';

  @override
  String get voiceMenuVideoSettings => 'Paramètres vidéo';

  @override
  String get voiceMenuPreviewCamera => 'Aperçu de la caméra';

  @override
  String get voiceMenuShowMyScreenShare => 'Afficher mon partage d\'écran';

  @override
  String get voiceMenuVoiceRegionFailed =>
      'Impossible de changer la région vocale.';

  @override
  String get voiceMenuMoveTo => 'Déplacer vers…';

  @override
  String get voiceMenuSwitchTo => 'Basculer vers…';

  @override
  String get voiceMenuMuteEntranceSound => 'Couper le son d\'entrée';

  @override
  String get voiceMenuEntranceSoundVolume => 'Volume du son d\'entrée';

  @override
  String get voiceMenuDisableVideoLocally => 'Désactiver la vidéo localement';

  @override
  String get voiceMenuShowNonVideoParticipants =>
      'Afficher les participants sans vidéo';

  @override
  String voiceMenuDevices(int count) {
    return 'Appareils ($count)';
  }

  @override
  String get voiceMenuThisDevice => 'Cet appareil';

  @override
  String get voiceMenuDesktopDevice => 'Bureau';

  @override
  String get voiceMenuMobileDevice => 'Mobile';

  @override
  String get voiceMenuMuteDevice => 'Couper le micro de l\'appareil';

  @override
  String get voiceMenuDeafenDevice => 'Mettre l\'appareil en sourdine';

  @override
  String get voiceMenuTurnOffDeviceCamera =>
      'Désactiver la caméra de l\'appareil';

  @override
  String get voiceMenuTurnOffDeviceStream =>
      'Arrêter le partage de l\'appareil';

  @override
  String get voiceMenuDisconnectDevice => 'Déconnecter l\'appareil';

  @override
  String get voiceMenuCopyDeviceId => 'Copier l\'ID de l\'appareil';

  @override
  String voiceMenuExpandDevices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Afficher $count autres appareils',
      one: 'Afficher 1 autre appareil',
    );
    return '$_temp0';
  }

  @override
  String get voiceMenuCollapseDevices => 'Réduire les appareils';

  @override
  String get voiceStreamDoubleClickTip =>
      'Double-cliquez sur une personne pour regarder son flux.';

  @override
  String get voicePipResize => 'Redimensionner l\'incrustation vidéo';

  @override
  String get voicePipDisableScreenSharePopouts =>
      'Désactiver les incrustations vidéo du partage d\'écran';

  @override
  String get voicePipDisableScreenSharePopoutsTitle =>
      'Désactiver les incrustations vidéo du partage d\'écran ?';

  @override
  String voicePipDisableScreenSharePopoutsDescription(String settingsPath) {
    return 'Cela empêchera les fenêtres d\'incrustation de partage d\'écran de s\'ouvrir automatiquement. Vous pourrez les réactiver dans $settingsPath.';
  }

  @override
  String get voicePipDisableScreenSharePopoutsConfirm =>
      'Désactiver les incrustations';

  @override
  String get voiceScreenShareShareAudio => 'Partager l\'audio';

  @override
  String get voiceScreenSharePreviewsEnabled =>
      'Les aperçus de partage d\'écran sont activés.';

  @override
  String get voiceScreenSharePreviewsDisabled =>
      'Les aperçus de partage d\'écran sont désactivés.';

  @override
  String get voiceScreenSharePreviewsDisable => 'Désactiver';

  @override
  String get voiceScreenSharePreviewsEnable => 'Activer';

  @override
  String get voiceScreenSharePreviewsLearnMore =>
      'En savoir plus sur les aperçus de partage d\'écran';

  @override
  String get voiceScreenSharePreviewsTitle => 'Aperçus de partage d\'écran';

  @override
  String get voiceScreenSharePreviewsToggleDescription =>
      'Téléverser des images d\'aperçu pour les partages d\'écran.';

  @override
  String voiceScreenSharePreviewsInfoGuild(String productName) {
    return 'Lorsque les aperçus sont activés, $productName téléverse ponctuellement des images JPEG de votre partage d\'écran afin que les personnes autorisées à se connecter à ce salon vocal puissent voir une miniature avant de regarder.';
  }

  @override
  String voiceScreenSharePreviewsInfoGroupDm(String productName) {
    return 'Lorsque les aperçus sont activés, $productName téléverse ponctuellement des images JPEG de votre partage d\'écran afin que les autres membres de ce groupe privé puissent voir une miniature avant de regarder.';
  }

  @override
  String voiceScreenSharePreviewsInfoDm(String productName) {
    return 'Lorsque les aperçus sont activés, $productName téléverse ponctuellement des images JPEG de votre partage d\'écran afin que votre interlocuteur puisse voir une miniature avant de regarder.';
  }

  @override
  String voiceScreenSharePreviewsPrivacyGuild(String productName) {
    return 'Les images d\'aperçu sont stockées temporairement par $productName pour être transmises et ne sont pas chiffrées de bout en bout. Les autres membres doivent toujours avoir la permission de se connecter, mais ils n\'ont pas besoin de regarder activement votre flux.';
  }

  @override
  String voiceScreenSharePreviewsPrivacyGroupDm(String productName) {
    return 'Les images d\'aperçu sont stockées temporairement par $productName pour être transmises et ne sont pas chiffrées de bout en bout. Les membres de ce groupe privé n\'ont pas besoin de regarder activement votre flux pour voir la miniature.';
  }

  @override
  String voiceScreenSharePreviewsPrivacyDm(String productName) {
    return 'Les images d\'aperçu sont stockées temporairement par $productName pour être transmises et ne sont pas chiffrées de bout en bout. Désactivez les aperçus si vous ne souhaitez pas téléverser d\'images de votre partage d\'écran comme miniatures.';
  }

  @override
  String get voiceScreenSharePreviewsDisableBody =>
      'La désactivation des aperçus arrête les futurs téléversements d\'aperçus. Les images déjà existantes peuvent rester visibles jusqu\'à la fin du flux ou l\'actualisation de l\'aperçu.';

  @override
  String get stageAudienceHeading => 'À l\'écoute';

  @override
  String get stageNotStarted => 'Cette scène n\'a pas encore commencé';

  @override
  String get stageEnded => 'Cette scène est terminée';

  @override
  String get stageJoin => 'Rejoindre';

  @override
  String get stageStart => 'Passer en direct';

  @override
  String get stageEnd => 'Terminer la scène';

  @override
  String get stageEndConfirmTitle => 'Terminer la scène ?';

  @override
  String get stageEndConfirmBody =>
      'Tous les participants de la scène seront déconnectés.';

  @override
  String get stageEditTopic => 'Modifier le sujet';

  @override
  String get stageTopicLabel => 'Sujet';

  @override
  String get stageTopicPlaceholder =>
      'Posez-moi vos questions sur la prochaine mise à jour';

  @override
  String get stageTopicRequired => 'Le sujet ne peut pas être vide.';

  @override
  String stageTopicTooLong(int max) {
    return 'Limitez le sujet à $max caractères maximum.';
  }

  @override
  String get stageNotifyEveryone =>
      'Mentionner tout le monde dans cette communauté';

  @override
  String get stageNotifyEveryoneDescription =>
      'Les membres recevront une notification lorsque vous passerez en direct.';

  @override
  String get stageSaveTopic => 'Enregistrer';

  @override
  String get stageRequestToSpeak => 'Lever la main';

  @override
  String get stageCancelRequest => 'Baisser la main';

  @override
  String get stageMoveToAudience => 'Déplacer vers le public';

  @override
  String get stageInviteToSpeak => 'Inviter sur scène';

  @override
  String get stageCancelInvite => 'Annuler l\'invitation';

  @override
  String get stageDismissRequest => 'Ignorer';

  @override
  String get stageInvitedStatus => 'Invité à parler';

  @override
  String get stageSpeakersFull => 'La scène est pleine.';

  @override
  String get stageRequestQueueFull =>
      'Trop de personnes demandent la parole en ce moment.';

  @override
  String get stageNotLive => 'Cette scène n\'est pas en direct.';

  @override
  String get stageUnavailable =>
      'Les scènes ne sont pas disponibles dans cette communauté pour le moment.';

  @override
  String get stageNotInStage => 'Ce membre n\'est plus dans la scène.';

  @override
  String get stageRequestClock =>
      'L\'horloge de votre appareil est trop en avance. Vérifiez sa date et son heure, puis levez de nouveau la main.';

  @override
  String get stageJoinFull =>
      'Cette scène est pleine pour le moment. Réessayez dans quelques instants.';

  @override
  String get stageJoinClientUnsupported =>
      'Impossible de rejoindre cette scène depuis cette connexion pour le moment. Redémarrez OpenPak et réessayez.';

  @override
  String get channelTypeStage => 'Scène';

  @override
  String get stageChannelLabel => 'Salon de scène';

  @override
  String get createChannelTypeStageDescription =>
      'Organisez des discussions et des événements pour un large public';

  @override
  String get channelA11yStageKind => 'salon de scène';

  @override
  String get channelA11yStageLive => 'en direct';

  @override
  String duplicateChannelStageHelper(String channel) {
    return 'Le nouveau salon de scène réutilisera les permissions, la limite de participants et le débit audio de $channel.';
  }

  @override
  String systemStageStartedWithTopic(String username, String topic) {
    return '$username a lancé la scène $topic.';
  }

  @override
  String systemStageStarted(String username) {
    return '$username a lancé la scène.';
  }

  @override
  String systemStageEnded(String username) {
    return '$username a terminé la scène.';
  }

  @override
  String systemStageEndedWithTopic(String username, String topic) {
    return '$username a terminé la scène $topic.';
  }

  @override
  String get systemStageEndedAutomatically => 'La scène est terminée.';

  @override
  String systemStageEndedAutomaticallyWithTopic(String topic) {
    return 'La scène $topic est terminée.';
  }

  @override
  String systemStageSpeaker(String username) {
    return '$username est maintenant sur scène.';
  }

  @override
  String systemStageRaiseHand(String username) {
    return '$username a levé la main.';
  }

  @override
  String systemStageTopic(String username, String topic) {
    return '$username a changé le sujet de la scène en $topic.';
  }

  @override
  String get permissionRequestToSpeak => 'Demander la parole';

  @override
  String get permissionRequestToSpeakDescription =>
      'Demander la parole dans les salons de scène. Les modérateurs de scène décident qui peut parler.';

  @override
  String get permissionRequestToSpeakChannelDescription =>
      'Demander la parole dans cette scène. Les modérateurs de scène décident qui peut parler.';

  @override
  String get permissionModerateStage => 'Modérer la scène';

  @override
  String get permissionModerateStageDescription =>
      'Permet aux membres d\'inviter des intervenants, de renvoyer des intervenants dans le public, de modifier le sujet et de lancer ou terminer la scène dans les salons de scène. Ne permet pas de modifier ni de supprimer les salons.';

  @override
  String get permissionModerateStageChannelDescription =>
      'Permet aux membres d\'inviter des intervenants, de renvoyer des intervenants dans le public, de modifier le sujet et de lancer ou terminer cette scène. Ne permet pas de modifier ni de supprimer le salon.';

  @override
  String get permissionCategoryStage => 'Scène';

  @override
  String get auditLogActionStageInstanceCreate => 'Scène lancée';

  @override
  String get auditLogActionStageInstanceUpdate => 'Scène mise à jour';

  @override
  String get auditLogActionStageInstanceDelete => 'Scène terminée';

  @override
  String auditLogSummaryStageInstanceCreate(String actor, String channel) {
    return '$actor a lancé la scène dans $channel.';
  }

  @override
  String auditLogSummaryStageInstanceUpdate(String actor, String channel) {
    return '$actor a mis à jour la scène dans $channel.';
  }

  @override
  String auditLogSummaryStageInstanceDelete(String actor, String channel) {
    return '$actor a terminé la scène dans $channel.';
  }

  @override
  String get stageJoinAsSpeaker => 'Rejoindre comme intervenant';

  @override
  String get stageJoinAsAudience => 'Rejoindre comme auditeur';

  @override
  String stageAudienceCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString à l\'écoute',
      one: '$countString à l\'écoute',
      zero: 'Personne n\'écoute encore',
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
      other: '$countString sur scène',
      one: '$countString sur scène',
    );
    return '$_temp0';
  }

  @override
  String get stageSpeakersHeading => 'Sur scène';

  @override
  String get stageNobodySpeaking => 'Personne n\'est sur scène.';

  @override
  String get stageNobodyListening => 'Personne n\'écoute encore';

  @override
  String get stageWaitingToStart => 'En attente du début de la scène.';

  @override
  String get stageEndedEmpty => 'Cette scène est terminée.';

  @override
  String stageOneSpeaking(String name) {
    return '$name parle';
  }

  @override
  String stageTwoSpeaking(String first, String second) {
    return '$first et $second parlent';
  }

  @override
  String stageManySpeaking(String first, String second, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString autres',
      one: '$countString autre',
    );
    return '$first, $second et $_temp0 parlent';
  }

  @override
  String get stageSpeakOnStage => 'Monter sur scène';

  @override
  String get stageAcceptInvite => 'Monter sur scène';

  @override
  String get stageDeclineInvite => 'Continuer d\'écouter';

  @override
  String get stageMute => 'Couper le son de la scène';

  @override
  String get stageUnmute => 'Réactiver le son de la scène';

  @override
  String get stageMoreOptions => 'Plus d\'options de scène';

  @override
  String get stageRoleListening => 'À l\'écoute';

  @override
  String get stageRoleHandRaised => 'Main levée';

  @override
  String get stageRoleSpeaker => 'Intervenant';

  @override
  String get stageRequestsToSpeak => 'Mains levées';

  @override
  String get stageNoRequests => 'Aucune demande pour le moment';

  @override
  String get stageNoRequestsDescription =>
      'Lorsqu\'un auditeur lève la main, il apparaît ici.';

  @override
  String get stageAllowRequests => 'Autoriser tout le monde à lever la main';

  @override
  String get stageShowRequests => 'Afficher les demandes';

  @override
  String get stageHideRequests => 'Masquer les demandes';

  @override
  String get stageInviteSent => 'Invitation envoyée';

  @override
  String get stageRaiseHandDisabled => 'La demande de parole est désactivée';

  @override
  String get stageLeaveTheStage => 'Quitter la scène';

  @override
  String get stageEndForEveryone => 'Terminer la scène pour tout le monde';

  @override
  String get stageEndConfirmStayBody =>
      'Tous les intervenants repassent dans le public et personne n\'est déconnecté.';

  @override
  String get stageEndTooTitle => 'Voulez-vous aussi terminer la scène ?';

  @override
  String get stageEndTooBody => 'Vous êtes le dernier modérateur sur scène.';

  @override
  String get stageJustDisconnect => 'Non, juste me déconnecter';

  @override
  String get stageDisconnectAndEnd => 'Me déconnecter et terminer';

  @override
  String get stageInvitedNotice => 'Un modérateur vous invite sur scène';

  @override
  String stageAudienceInvitedLabel(String name) {
    return '$name, invité sur scène';
  }

  @override
  String stageAudienceHandLabel(String name) {
    return '$name, main levée';
  }

  @override
  String get stageModeratorsOnlyLine =>
      'Seuls les modérateurs de scène peuvent voir ceci.';

  @override
  String get stageDismissMessage => 'Masquer le message';

  @override
  String stageCollapseSection(String section) {
    return 'Réduire $section';
  }

  @override
  String stageExpandSection(String section) {
    return 'Développer $section';
  }

  @override
  String stageInvitedNotification(String channel, String topic) {
    return 'Un modérateur vous invite sur scène dans $channel pour parler de $topic.';
  }

  @override
  String stageInvitedNotificationNoTopic(String channel) {
    return 'Un modérateur vous invite sur scène dans $channel.';
  }

  @override
  String get stageMovedToAudienceToast =>
      'Un modérateur vous a renvoyé dans le public.';

  @override
  String get stageStartDescription =>
      'Tout le monde peut écouter une fois la scène en direct.';

  @override
  String get stageJoinWithoutStarting => 'Test micro d\'abord';

  @override
  String get stageJoinWithoutStartingDescription =>
      'Rejoindre sans passer en direct.';

  @override
  String get stageJoinAndWait =>
      'Vous pouvez rejoindre maintenant et patienter.';

  @override
  String get stageChat => 'Discussion';

  @override
  String get stageFullScreen => 'Plein écran';

  @override
  String get stageExitFullScreen => 'Quitter le plein écran';

  @override
  String stageSpeakerTileLabel(String name) {
    return '$name, sur scène';
  }

  @override
  String stageSpeakerTileMutedLabel(String name) {
    return '$name, sur scène, micro coupé';
  }

  @override
  String get stageModerator => 'Modérateur de scène';

  @override
  String get stageLiveNow => 'Cette scène est en direct';

  @override
  String get stageListenIn => 'Écouter';

  @override
  String get stageLiveCardDismiss => 'Masquer cette scène';

  @override
  String stageSpeakerAndOthers(String name, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString autres',
      one: '$countString autre',
    );
    return '$name et $_temp0';
  }

  @override
  String stageCurrentlySpeaking(String name) {
    return '$name est sur scène.';
  }

  @override
  String stagePeopleSpeaking(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString personnes sont sur scène.',
      one: '$countString personne est sur scène.',
    );
    return '$_temp0';
  }

  @override
  String get stageInvite => 'Inviter';

  @override
  String get stageInAStage => 'Dans une scène';

  @override
  String get stageOpen => 'Ouvrir la scène';

  @override
  String get stageCantJoin => 'Vous ne pouvez pas rejoindre cette scène';

  @override
  String get stageJoinConfirmBody =>
      'Rejoindre cette scène en tant qu\'auditeur ?';

  @override
  String stageOtherDevicesPrompt(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Vous êtes déjà dans cette scène sur $countString autres appareils. Que souhaitez-vous faire ?',
      one:
          'Vous êtes déjà dans cette scène sur $countString autre appareil. Que souhaitez-vous faire ?',
    );
    return '$_temp0';
  }

  @override
  String stageOtherDevicesLimitPrompt(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other:
          'Vous utilisez déjà les $limit connexions autorisées pour cette scène. Basculez vers cet appareil ou annulez.',
      one:
          'Vous êtes déjà dans cette scène sur un autre appareil. Basculez vers cet appareil ou annulez.',
    );
    return '$_temp0';
  }

  @override
  String get a11yRecording => 'enregistrement en cours';

  @override
  String a11yMoreOptionsFor(String name) {
    return 'Plus d\'options pour $name';
  }

  @override
  String get a11yMoreOptions => 'Plus d\'options';

  @override
  String get a11yOpensMenu => 'Ouvre un menu';

  @override
  String get channelA11yTextKind => 'salon textuel';

  @override
  String get channelA11yVoiceKind => 'salon vocal';

  @override
  String get channelA11yAnnouncementKind => 'salon d\'annonces';

  @override
  String get channelA11yForumKind => 'forum';

  @override
  String get channelA11yMediaKind => 'salon multimédia';

  @override
  String get channelA11yLinkKind => 'lien';

  @override
  String get channelA11yThreadKind => 'fil de discussion';

  @override
  String get channelA11yPrivateThreadKind => 'fil privé';

  @override
  String get channelA11yAgeRestricted => 'réservé aux adultes';

  @override
  String get channelA11yPrivate => 'privé';

  @override
  String get channelA11yCannotConnect => 'vous ne pouvez pas vous connecter';

  @override
  String get channelA11yEncrypted => 'chiffré de bout en bout';

  @override
  String get channelA11yTyping => 'quelqu\'un écrit';

  @override
  String get channelA11yConnected => 'vous êtes connecté';

  @override
  String channelA11yVoiceCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString personnes en vocal',
      one: '1 personne en vocal',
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

    return '$countString personnes sur $limitString en vocal';
  }

  @override
  String get a11yPopup => 'Fenêtre contextuelle';

  @override
  String navA11yStageCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString personnes dans la scène',
      one: '1 personne dans la scène',
    );
    return '$_temp0';
  }

  @override
  String get navA11yCameraOn => 'caméra activée';

  @override
  String get messageA11yEdited => 'modifié';

  @override
  String get messageA11yPinned => 'épinglé';

  @override
  String get messageA11ySilent => 'silencieux';

  @override
  String messageA11yReactions(String list) {
    return 'réactions : $list';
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
    return 'Ouvrir le lien : $target';
  }

  @override
  String messageA11yViewProfile(String name) {
    return 'Voir le profil de $name';
  }

  @override
  String messageA11yNewMessagesLoaded(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString autres messages chargés',
      one: '1 autre message chargé',
    );
    return '$_temp0';
  }

  @override
  String messageA11yDateDivider(String date) {
    return 'Messages du $date';
  }

  @override
  String get settingsA11yColorHue => 'Teinte';

  @override
  String settingsA11yColorHueValue(int degrees) {
    final intl.NumberFormat degreesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String degreesString = degreesNumberFormat.format(degrees);

    return '$degreesString degrés';
  }

  @override
  String get settingsA11yColorArea => 'Saturation et luminosité';

  @override
  String settingsA11yColorAreaValue(int saturation, int brightness) {
    final intl.NumberFormat saturationNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String saturationString = saturationNumberFormat.format(saturation);
    final intl.NumberFormat brightnessNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String brightnessString = brightnessNumberFormat.format(brightness);

    return 'Saturation $saturationString %, luminosité $brightnessString %';
  }

  @override
  String get settingsA11yColorBrighter => 'Augmenter la luminosité';

  @override
  String get settingsA11yColorDarker => 'Diminuer la luminosité';

  @override
  String get pickerA11ySkinToneDefault => 'Teint de peau par défaut';

  @override
  String get pickerA11ySkinToneLight => 'Teint de peau clair';

  @override
  String get pickerA11ySkinToneMediumLight => 'Teint de peau moyennement clair';

  @override
  String get pickerA11ySkinToneMedium => 'Teint de peau moyen';

  @override
  String get pickerA11ySkinToneMediumDark => 'Teint de peau mat';

  @override
  String get pickerA11ySkinToneDark => 'Teint de peau foncé';

  @override
  String get pickerA11ySkinTone => 'Teint de peau';

  @override
  String get pickerA11yEmojiPicker => 'Sélecteur d\'emojis';

  @override
  String pickerA11yReactWith(String emoji) {
    return 'Réagir avec $emoji';
  }

  @override
  String pickerA11yRemoveStickerNamed(String name) {
    return 'Retirer le sticker $name';
  }

  @override
  String get pickerA11yExpand => 'Développer';

  @override
  String get pickerA11yCollapse => 'Réduire';

  @override
  String pickerA11yFavoritedItem(String name) {
    return '$name, favori';
  }

  @override
  String pickerA11ySavedMediaItem(String name, String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'image': '$name, image',
      'gif': '$name, GIF',
      'video': '$name, vidéo',
      'audio': '$name, audio',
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

    return 'Photo, $positionString sur $totalString';
  }

  @override
  String pickerA11yGalleryVideo(int position, int total) {
    final intl.NumberFormat positionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String positionString = positionNumberFormat.format(position);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Vidéo, $positionString sur $totalString';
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

    return 'Vidéo, $duration, $positionString sur $totalString';
  }

  @override
  String get navA11yCommunityOptionsHint =>
      'Ouvre les options de la communauté';

  @override
  String composerA11yUploading(String filename) {
    return 'Téléversement de $filename';
  }

  @override
  String composerA11yUploadComplete(String filename) {
    return '$filename téléversé';
  }

  @override
  String composerA11yUploadFailed(String filename) {
    return 'Échec du téléversement : $filename';
  }

  @override
  String composerA11yReplyingTo(String name) {
    return 'Réponse à $name';
  }

  @override
  String get composerA11yEditingMessage => 'Modification du message';

  @override
  String composerA11ySuggestionCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString suggestions',
      one: '1 suggestion',
      zero: 'Aucune suggestion',
    );
    return '$_temp0';
  }

  @override
  String get composerA11yRecordVoiceMessage => 'Enregistrer un message vocal';

  @override
  String get composerA11yRecordVoiceMessageHint =>
      'Démarre un enregistrement mains libres';

  @override
  String get voiceA11yAnnounceConnecting => 'Connexion à l\'appel vocal';

  @override
  String get voiceA11yAnnouncePoorConnection => 'Connexion faible';

  @override
  String get voiceA11yAnnounceConnectionRecovered => 'Connexion améliorée';

  @override
  String voiceA11yAnnounceCameraOn(String name) {
    return '$name a activé sa caméra';
  }

  @override
  String voiceA11yAnnounceCameraOff(String name) {
    return '$name a désactivé sa caméra';
  }

  @override
  String voiceA11yAnnounceScreenShareStarted(String name) {
    return '$name a commencé à partager son écran';
  }

  @override
  String voiceA11yAnnounceScreenShareStopped(String name) {
    return '$name a arrêté de partager son écran';
  }

  @override
  String get voiceA11yAnnounceDeafened => 'Mis en sourdine';

  @override
  String get voiceA11yAnnounceUndeafened => 'Son réactivé';

  @override
  String get stageA11yNowSpeaker => 'Vous êtes maintenant intervenant';

  @override
  String get stageA11yNowAudience => 'Vous êtes maintenant dans le public';

  @override
  String get stageA11yHandLowered => 'Main baissée';

  @override
  String get stageA11yRequestDeclined =>
      'Votre demande de parole a été refusée';

  @override
  String get stageA11yInviteDeclined => 'Invitation refusée';

  @override
  String get stageA11yInviteWithdrawn =>
      'Votre invitation à parler a été retirée';

  @override
  String stageA11yLive(String topic) {
    return 'La scène est en direct : $topic';
  }

  @override
  String stageA11yTopicChanged(String topic) {
    return 'Le sujet de la scène a été changé en $topic';
  }

  @override
  String stageA11yRaisedHand(String name) {
    return '$name a levé la main';
  }

  @override
  String stageA11yRaisedHands(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString personnes ont levé la main',
      one: '$countString personne a levé la main',
    );
    return '$_temp0';
  }

  @override
  String stageA11yInviteSentTo(String name) {
    return 'Invitation envoyée à $name';
  }

  @override
  String stageA11yMovedToAudienceName(String name) {
    return '$name a été déplacé dans le public';
  }

  @override
  String stageA11yInviteToSpeak(String name) {
    return 'Inviter $name à parler';
  }

  @override
  String stageA11yMoveToAudience(String name) {
    return 'Déplacer $name dans le public';
  }

  @override
  String stageA11yCancelInvite(String name) {
    return 'Annuler l\'invitation de $name';
  }

  @override
  String stageA11yDismissRequest(String name) {
    return 'Ignorer la demande de $name';
  }

  @override
  String get stageA11yYou => 'vous';

  @override
  String stageA11yHeadingCount(String label, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$label, $countString';
  }

  @override
  String stageA11yTitleLive(String title) {
    return '$title, en direct';
  }

  @override
  String stageA11yLiveStageHeading(String name) {
    return '$name, scène en direct';
  }

  @override
  String get stageA11yLoadingListeners => 'Chargement des auditeurs';

  @override
  String get stageA11yDismissInvite => 'Ignorer l\'invitation';

  @override
  String stageA11yLiveCard(String topic, String channel) {
    return 'Cette scène est en direct, $topic, $channel';
  }

  @override
  String get stageA11yNowLive => 'La scène est en direct';

  @override
  String settingsA11yPermissionStateButton(String permission, String state) {
    return '$permission, $state';
  }

  @override
  String get settingsA11yMoveUp => 'Monter';

  @override
  String get settingsA11yMoveDown => 'Descendre';

  @override
  String get messageA11yReadSpoilers => 'Lire les spoilers';

  @override
  String navA11yPendingFriendRequests(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString demandes d\'ami en attente',
      one: '1 demande d\'ami en attente',
    );
    return '$_temp0';
  }

  @override
  String get navA11yPinned => 'épinglé';

  @override
  String get navA11yBotTag => 'bot';

  @override
  String get navA11yKindUser => 'utilisateur';

  @override
  String get navA11yKindGroupDm => 'message de groupe';

  @override
  String get navA11yKindCommunity => 'communauté';

  @override
  String get navA11yKindAccount => 'compte';

  @override
  String navA11yQuickSwitcherResultCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString résultats',
      one: '1 résultat',
    );
    return '$_temp0';
  }

  @override
  String get settingsA11yLocked => 'Verrouillé';

  @override
  String get settingsA11yShowPresets => 'Afficher les préréglages';

  @override
  String get settingsA11yLevelSilent => 'Silencieux';

  @override
  String get settingsA11yLevelLow => 'Faible';

  @override
  String get settingsA11yLevelMedium => 'Moyen';

  @override
  String get settingsA11yLevelHigh => 'Élevé';

  @override
  String get voiceA11yConnectionGood => 'bonne';

  @override
  String get voiceA11yConnectionFair => 'moyenne';

  @override
  String get voiceA11yConnectionPoor => 'faible';

  @override
  String voiceA11yConnectionQuality(String quality, int latency) {
    final intl.NumberFormat latencyNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String latencyString = latencyNumberFormat.format(latency);

    return 'Connexion : $quality, $latencyString ms';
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

    return 'Page $pageString sur $countString';
  }

  @override
  String get voiceA11yStageMediaBlocked =>
      'Indisponible sur cette scène pour le moment';

  @override
  String get voiceControlVideoNoPermission =>
      'Vous ne pouvez pas activer votre caméra dans ce salon';

  @override
  String get voiceControlScreenShareNoPermission =>
      'Vous ne pouvez pas partager votre écran dans ce salon';

  @override
  String settingsA11yKeybindRecordFor(String action) {
    return 'Enregistrer un raccourci pour $action';
  }

  @override
  String settingsA11yKeybindClearFor(String action) {
    return 'Effacer le raccourci pour $action';
  }

  @override
  String get settingsA11yKeybindEnabled => 'Raccourci activé';

  @override
  String settingsA11yKeybindEnabledFor(String action) {
    return 'Raccourci $action activé';
  }

  @override
  String get settingsA11yExpressionName => 'Nom';

  @override
  String settingsA11yRename(String name) {
    return 'Renommer $name';
  }

  @override
  String get voiceA11yPipMoveTopLeft => 'Déplacer en haut à gauche';

  @override
  String get voiceA11yPipMoveTopRight => 'Déplacer en haut à droite';

  @override
  String get voiceA11yPipMoveBottomLeft => 'Déplacer en bas à gauche';

  @override
  String get voiceA11yPipMoveBottomRight => 'Déplacer en bas à droite';

  @override
  String voiceA11yScreenOf(String name) {
    return 'Écran de $name';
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
    return 'Volume de $sound';
  }

  @override
  String get voiceA11yYou => 'vous';

  @override
  String get voiceA11yCameraOn => 'caméra activée';

  @override
  String get voiceA11ySharingScreen => 'partage d\'écran en cours';

  @override
  String get voiceA11yFocused => 'mis au premier plan';

  @override
  String get voiceA11yMuteStream => 'Couper le son du flux';

  @override
  String voiceA11yMuteStreamOf(String name) {
    return 'Couper le son du flux de $name';
  }

  @override
  String get settingsWallpaperPresetSlate => 'Ardoise';

  @override
  String get settingsWallpaperPresetNavy => 'Marine';

  @override
  String get settingsWallpaperPresetForest => 'Forêt';

  @override
  String get settingsWallpaperPresetBurgundy => 'Bordeaux';

  @override
  String get settingsWallpaperPresetPlum => 'Prune';

  @override
  String get settingsWallpaperPresetTeal => 'Sarcelle';

  @override
  String get settingsWallpaperPresetCharcoal => 'Anthracite';

  @override
  String get settingsWallpaperPresetIndigo => 'Indigo';

  @override
  String get settingsWallpaperPresetDusk => 'Crépuscule';

  @override
  String get settingsWallpaperPresetOcean => 'Océan';

  @override
  String get settingsWallpaperPresetEmber => 'Braise';

  @override
  String get settingsWallpaperPresetAurora => 'Aurore';

  @override
  String get settingsWallpaperPresetMidnight => 'Minuit';

  @override
  String get settingsWallpaperPresetGrape => 'Raisin';

  @override
  String get navA11yMoveUp => 'Monter';

  @override
  String get navA11yMoveDown => 'Descendre';

  @override
  String get navA11yAddToFolder => 'Ajouter à un dossier…';

  @override
  String get navA11yChooseFolder => 'Choisir un dossier';

  @override
  String get navA11yRemoveFromFolder => 'Retirer du dossier';

  @override
  String get navA11yFolder => 'dossier';

  @override
  String get navA11yFolderContainsCurrent => 'contient la communauté actuelle';

  @override
  String get navA11yInvitesPaused => 'invitations en pause';

  @override
  String get navA11yGuildVoiceActive => 'personnes en vocal';

  @override
  String get navA11yGuildStreaming => 'quelqu\'un diffuse son écran';

  @override
  String get navA11yGuildVideoActive => 'vidéo activée';

  @override
  String get navA11yGuildStageLive => 'scène en direct';

  @override
  String get navA11yUnreadMentions => 'mentions';

  @override
  String get navA11yJumpToUnreadAbove => 'Aller à l\'élément non lu au-dessus';

  @override
  String get navA11yJumpToUnreadBelow => 'Aller à l\'élément non lu en dessous';

  @override
  String get navA11yShowChat => 'Afficher la discussion';

  @override
  String get navA11yWindowMinimize => 'Réduire';

  @override
  String get navA11yWindowMaximize => 'Agrandir';

  @override
  String get navA11yWindowRestore => 'Restaurer';

  @override
  String get navA11yFilterActive => 'filtré';

  @override
  String navA11yPage(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return 'Page $pageString';
  }

  @override
  String get navA11yMorePages => 'Plus de pages';

  @override
  String get navA11yViewFullProfile => 'Ouvre le profil complet';

  @override
  String get navA11yProfileBanner => 'Bannière de profil';

  @override
  String get navA11ySignInPage => 'Page de connexion';

  @override
  String get navA11yAllPermissions => 'Toutes les permissions';

  @override
  String get uiA11yEightCharacterCodeHint => 'Code à 8 caractères';

  @override
  String mediaA11yHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString heures',
      one: '1 heure',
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
      other: '$countString minutes',
      one: '1 minute',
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
      other: '$countString secondes',
      one: '1 seconde',
    );
    return '$_temp0';
  }

  @override
  String mediaA11yPositionOfDuration(String position, String duration) {
    return '$position sur $duration';
  }

  @override
  String get mediaA11ySeekBar => 'Position de lecture';

  @override
  String mediaA11yPlayVideoNamed(String name) {
    return 'Lire la vidéo : $name';
  }

  @override
  String mediaA11yGridImage(String name, int position, int total) {
    final intl.NumberFormat positionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String positionString = positionNumberFormat.format(position);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$name, image $positionString sur $totalString';
  }

  @override
  String mediaA11yGridVideo(String name, int position, int total) {
    final intl.NumberFormat positionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String positionString = positionNumberFormat.format(position);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$name, vidéo $positionString sur $totalString';
  }

  @override
  String chatA11yReactionChip(String emoji, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString réactions',
      one: '1 réaction',
    );
    return '$emoji, $_temp0';
  }

  @override
  String get chatA11yShowWhoReacted => 'Afficher qui a réagi';

  @override
  String get chatA11ySpoilerRevealed => 'Spoiler révélé';

  @override
  String get chatA11ySpoilerHidden => 'Spoiler, masqué';

  @override
  String get mediaA11yEmbedImage => 'Image';

  @override
  String mediaA11yEmbedImageNamed(String title) {
    return 'Image : $title';
  }

  @override
  String get uiA11yShowDetails => 'Afficher les détails';

  @override
  String uiA11yEmojiNamed(String name) {
    return 'Emoji $name';
  }

  @override
  String get uiA11yRecoveryKeyHint => '32 caractères en 8 groupes de 4';

  @override
  String forumA11yReactionCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString réactions',
      one: '1 réaction',
    );
    return '$_temp0';
  }

  @override
  String get forumA11yYouReacted => 'Vous avez réagi';

  @override
  String get forumA11yRemoveReaction => 'Retirer la réaction par défaut';

  @override
  String get uiColorHexHelper =>
      'Saisissez une couleur hexadécimale ou utilisez le sélecteur.';

  @override
  String get uiColorInvalid =>
      'Couleur invalide. Essayez une valeur hexadécimale comme #FF5733.';

  @override
  String voiceA11yStreamVolumeMuted(int value) {
    final intl.NumberFormat valueNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String valueString = valueNumberFormat.format(value);

    return 'Son coupé, $valueString %';
  }

  @override
  String get voiceA11yPages => 'Pages';

  @override
  String voiceA11yPipWidth(int width) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);

    return '$widthString pixels de large';
  }

  @override
  String get navA11yConnectionVerified => 'vérifiée';

  @override
  String get navA11yConnectionUnverified => 'non vérifiée';

  @override
  String get stageDeclineInviteToSpeak => 'Refuser l\'invitation à parler';

  @override
  String stageJoinChannelLabel(String channel) {
    return 'Rejoindre $channel';
  }

  @override
  String get stageStartTitle => 'Prêt à passer en direct ?';

  @override
  String get stageStartSubtitle =>
      'Les membres voient le sujet dans la liste des salons et sur la scène.';

  @override
  String stageInvitedDialogBody(String channel) {
    return 'Tout le monde dans $channel pourra vous entendre.';
  }

  @override
  String get stageMusicTurnOff => 'Couper la musique';

  @override
  String get stageMusicTurnOn => 'Activer la musique';

  @override
  String get stageMusicLive =>
      'La musique est désactivée pendant que la scène est en direct';

  @override
  String get stageMusicDeafened =>
      'La musique est désactivée lorsque vous êtes en sourdine';

  @override
  String get stageMusicMicOn =>
      'La musique est désactivée lorsque votre micro est activé';

  @override
  String get stageMusicStreamer => 'La musique est désactivée en mode streamer';

  @override
  String get stageMusicMenu => 'Musique d\'ambiance';

  @override
  String get stageShowMyOwnCamera => 'Afficher ma propre caméra';

  @override
  String get stageNobodyOnStageLine => 'Personne n\'est sur scène';

  @override
  String stageTwoSpeakers(String first, String second) {
    return '$first et $second';
  }

  @override
  String get stageLiveCardOpenStage => 'Ouvrir la scène';

  @override
  String get stageLiveCardViewing => 'Consultation de cette scène';

  @override
  String get stageLiveCardListening => 'Vous écoutez';

  @override
  String get stageLiveCardOnStage => 'Vous êtes sur scène';

  @override
  String get stageLiveCardShowAgain => 'Afficher de nouveau';

  @override
  String stageLiveCardEndedAt(String time) {
    return 'Terminée à $time';
  }

  @override
  String get stageLiveCardHidden => 'Masquée de la liste';

  @override
  String get stageLiveCardNoTopic => 'Pas encore de sujet';

  @override
  String get stageLiveCardJoining => 'Connexion…';

  @override
  String get stageWelcomeTitle => 'Vous avez rejoint en tant qu\'auditeur';

  @override
  String get stageWelcomeBody =>
      'Vous êtes ici pour écouter pour le moment. Levez la main si vous souhaitez dire quelque chose, et un modérateur pourra vous faire monter sur scène.';

  @override
  String get stageWelcomeConfirm => 'Commencer à écouter';

  @override
  String get stageInStageStatus => 'Dans la scène';

  @override
  String get stagePanelVideo => 'Vidéo';

  @override
  String get stagePanelScreen => 'Écran';

  @override
  String get stageCameraSpeakersOnly =>
      'Seules les personnes sur scène peuvent activer la caméra';

  @override
  String get stageScreenSpeakersOnly =>
      'Seules les personnes sur scène peuvent partager leur écran';

  @override
  String get stageWaitingTitle => 'En attente du début de la scène';

  @override
  String get stageWaitingModerator =>
      'Passez en direct lorsque vous êtes prêt.';

  @override
  String get stageWaitingListener => 'Un modérateur va bientôt la lancer.';

  @override
  String stageWaitingOne(String name) {
    return '$name attend';
  }

  @override
  String stageWaitingTwo(String first, String second) {
    return '$first et $second attendent';
  }

  @override
  String stageWaitingMany(String name, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString autres',
      one: '$countString autre',
    );
    return '$name et $_temp0 attendent';
  }

  @override
  String get settingsAlwaysShowCallControlsLabel =>
      'Toujours afficher les commandes d\'appel';

  @override
  String get settingsAlwaysShowCallControlsDescription =>
      'Garder les commandes d\'appel et les boutons des vignettes visibles à l\'écran pendant les appels au lieu de les masquer en cas d\'inactivité.';

  @override
  String get navA11yTyping => 'écrit';

  @override
  String get composerPlusCreatePoll => 'Créer un sondage';

  @override
  String get pollCreateTitle => 'Créer un sondage';

  @override
  String get pollCreatePost => 'Publier';

  @override
  String get pollCreateQuestionLabel => 'Question';

  @override
  String get pollCreateQuestionHint => 'Que souhaitez-vous demander ?';

  @override
  String get pollCreateQuestionRequired => 'Saisissez une question.';

  @override
  String get pollCreateAnswersLabel => 'Réponses';

  @override
  String pollCreateAnswerHint(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Réponse $numberString';
  }

  @override
  String get pollCreateAnswerRequired => 'Ajoutez au moins une réponse.';

  @override
  String get pollCreateAddAnswer => 'Ajouter une réponse';

  @override
  String pollCreateRemoveAnswer(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Supprimer la réponse $numberString';
  }

  @override
  String get pollCreateAddEmoji => 'Ajouter un emoji';

  @override
  String get pollCreateAddEmojiToQuestion => 'Ajouter un emoji à la question';

  @override
  String get pollCreateChangeEmoji => 'Changer l\'emoji';

  @override
  String get pollCreateRemoveEmoji => 'Retirer l\'emoji';

  @override
  String get pollCreateDurationLabel => 'Durée';

  @override
  String get pollCreateAllowMultiple => 'Autoriser plusieurs réponses';

  @override
  String get pollCreateVotesLabel => 'Votes';

  @override
  String get pollCreateVotesPublic => 'Publics';

  @override
  String get pollCreateVotesAnonymous => 'Anonymes';

  @override
  String get pollCreateMoreOptions => 'Plus d\'options';

  @override
  String get pollCreateShowResultsLabel => 'Afficher les résultats';

  @override
  String get pollCreateResultsAlways => 'Toujours';

  @override
  String get pollCreateResultsAlwaysHint =>
      'Tout le monde peut voir les compteurs pendant que le sondage est ouvert.';

  @override
  String get pollCreateResultsAfterVoting => 'Après avoir voté';

  @override
  String get pollCreateResultsAfterVotingHint =>
      'Chacun voit les compteurs une fois qu\'il a voté.';

  @override
  String get pollCreateResultsAfterEnd => 'À la fin du sondage';

  @override
  String get pollCreateResultsAfterEndHint =>
      'Les compteurs restent masqués jusqu\'à la fin du sondage.';

  @override
  String get pollCreateResultsSummaryAlways => 'Résultats toujours affichés';

  @override
  String get pollCreateResultsSummaryAfterVoting =>
      'Résultats affichés après avoir voté';

  @override
  String get pollCreateResultsSummaryAfterEnd =>
      'Résultats affichés à la fin du sondage';

  @override
  String pollCreateSummaryWithMultiple(String results) {
    return '$results, plusieurs réponses autorisées';
  }

  @override
  String get pollCreateSettingsFixed =>
      'Vous ne pourrez plus modifier ces réglages après publication.';

  @override
  String pollDurationHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString heures',
      one: '$countString heure',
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
      other: '$countString jours',
      one: '$countString jour',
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
      other: '$countString semaines',
      one: '$countString semaine',
    );
    return '$_temp0';
  }

  @override
  String get pollSelectOneAnswer => 'Sélectionnez une réponse';

  @override
  String get pollSelectMultipleAnswers =>
      'Sélectionnez une ou plusieurs réponses';

  @override
  String get pollPrivacyPublic =>
      'Sondage public. Tous les membres de ce salon peuvent voir comment vous votez.';

  @override
  String get pollPrivacyModerators =>
      'Sondage anonyme. Les modérateurs peuvent voir comment vous votez, mais pas les autres membres.';

  @override
  String get pollPrivacyAnonymous =>
      'Sondage anonyme. Les autres membres et les modérateurs ne peuvent pas voir comment vous votez.';

  @override
  String get pollPrivacyAnonymousGroup =>
      'Sondage anonyme. Les autres membres de ce groupe ne peuvent pas voir comment vous votez.';

  @override
  String get pollPrivacySmallGroup =>
      'Dans un petit groupe, l\'évolution du compteur peut révéler votre vote.';

  @override
  String get pollResultsAfterVoting =>
      'Les résultats s\'affichent après votre vote.';

  @override
  String get pollResultsAfterEnd =>
      'Les résultats s\'affichent à la fin du sondage.';

  @override
  String get pollClosed => 'Sondage clos';

  @override
  String get pollVote => 'Voter';

  @override
  String get pollRemoveVote => 'Retirer le vote';

  @override
  String get pollShowResults => 'Afficher les résultats';

  @override
  String get pollGoBack => 'Retour';

  @override
  String pollShowVoters(String answer) {
    return 'Afficher les votants pour $answer';
  }

  @override
  String get pollYourVote => 'Votre vote';

  @override
  String get pollWinningAnswer => 'Réponse gagnante';

  @override
  String get pollTiedForMostVotes => 'Ex æquo en tête';

  @override
  String pollVoteCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString votes',
      one: '$countString vote',
    );
    return '$_temp0';
  }

  @override
  String get pollNoVotesYet => 'Aucun vote pour le moment';

  @override
  String pollAnswerVotes(String answer, String votes) {
    return '$answer, $votes';
  }

  @override
  String get pollLessThanAMinuteLeft => 'Moins d\'une minute restante';

  @override
  String pollMinutesLeft(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString minutes restantes',
      one: '$countString minute restante',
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
      other: '$countString heures restantes',
      one: '$countString heure restante',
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
      other: '$countString jours restants',
      one: '$countString jour restant',
    );
    return '$_temp0';
  }

  @override
  String get pollEnd => 'Clore le sondage maintenant';

  @override
  String get pollEndTitle => 'Clore le sondage maintenant ?';

  @override
  String get pollEndBody =>
      'Les votes s\'arrêtent immédiatement et tout le monde voit les résultats finaux.';

  @override
  String get pollEndConfirm => 'Clore le sondage';

  @override
  String get pollEndFailed => 'Impossible de clore le sondage. Réessayez.';

  @override
  String get pollVoteTimedOut =>
      'Vous ne pouvez pas voter dans les sondages pendant une exclusion temporaire.';

  @override
  String get pollVoteEnded => 'Ce sondage est terminé.';

  @override
  String get pollVoteUnknownAnswer =>
      'Cette réponse ne fait pas partie de ce sondage.';

  @override
  String get pollVoteSingleAnswer =>
      'Ce sondage n\'autorise qu\'une seule réponse.';

  @override
  String get pollVoteLimitReached =>
      'Cette réponse a déjà atteint le nombre maximal de votes.';

  @override
  String get pollVoteFailed =>
      'Votre vote n\'a pas pu être enregistré. Réessayez.';

  @override
  String get pollVoteAddEmail =>
      'Ajoutez une adresse e-mail pour voter dans les sondages.';

  @override
  String get pollVoteConfirmEmail =>
      'Confirmez votre adresse e-mail pour voter dans les sondages.';

  @override
  String get pollsUnavailable =>
      'Les sondages ne sont pas disponibles pour votre compte.';

  @override
  String get pollResultTied => 'Les résultats sont à égalité';

  @override
  String get pollResultTiedAnswers => 'Réponses à égalité';

  @override
  String pollResultTiedPercent(String percent) {
    return '$percent chacune';
  }

  @override
  String get pollResultNoVotes => 'Il n\'y a eu aucun vote';

  @override
  String get pollResultViewPoll => 'Voir le sondage';

  @override
  String systemPollClosed(String username, String question) {
    return 'Le sondage $question de $username est clos.';
  }

  @override
  String notificationPollPreview(String question) {
    return 'Sondage : $question';
  }

  @override
  String notificationPollClosedPreview(String question) {
    return 'Sondage clos : $question';
  }

  @override
  String get permissionCreatePolls => 'Créer des sondages';

  @override
  String get permissionCreatePollsDescription =>
      'Publier des sondages auxquels les membres peuvent voter.';

  @override
  String get permissionCreatePollsChannelDescription =>
      'Publier des sondages dans ce salon.';

  @override
  String get permissionSeeVotesOnAnonymousPolls =>
      'Voir les votes des sondages anonymes';

  @override
  String get permissionSeeVotesOnAnonymousPollsDescription =>
      'Voir qui a voté pour chaque réponse aux sondages anonymes dans les salons où « Les modérateurs peuvent voir les votes anonymes » est activé.';

  @override
  String get permissionSeeVotesOnAnonymousPollsChannelDescription =>
      'Voir qui a voté pour chaque réponse aux sondages anonymes dans ce salon, si « Les modérateurs peuvent voir les votes anonymes » est activé.';

  @override
  String get selfAssignableRolesPageTitle => 'Rôles';

  @override
  String get selfAssignableRolesNotAvailableTitle =>
      'Il n\'y a rien à choisir ici';

  @override
  String get selfAssignableRolesNotAvailableBody =>
      'Cette communauté ne propose aucun rôle à choisir.';

  @override
  String get selfAssignableRolesIntro =>
      'Choisissez des rôles pour vous-même. Vous pouvez les modifier à tout moment.';

  @override
  String get selfAssignableRolesEmptySectionHint =>
      'Les membres ne peuvent pas voir cette section tant qu\'elle ne contient aucun rôle.';

  @override
  String get selfAssignableRolesPickOne => 'Choisissez-en un';

  @override
  String selfAssignableRolesPickUpTo(int count) {
    return 'Choisissez-en jusqu\'à $count';
  }

  @override
  String get selfAssignableRolesLockedSectionHint =>
      'Seuls les membres disposant d\'un rôle requis peuvent voir cette section.';

  @override
  String get selfAssignableRolesNoSectionsForEditors =>
      'Ajoutez une section avec du texte et des rôles afin que les membres puissent les choisir ici.';

  @override
  String get selfAssignableRolesNoRolesToPick =>
      'Il n\'y a aucun rôle à choisir pour le moment.';

  @override
  String get selfAssignableRolesAddSection => 'Ajouter une section';

  @override
  String get selfAssignableRolesEditSections => 'Modifier les sections';

  @override
  String get selfAssignableRolesCantPickYetTitle =>
      'Vous ne pouvez pas encore choisir de rôles';

  @override
  String get selfAssignableRolesAccountTooNew =>
      'Votre compte est trop récent pour choisir des rôles dans cette communauté.';

  @override
  String get selfAssignableRolesNotMemberLongEnough =>
      'Vous n\'êtes pas membre de cette communauté depuis assez longtemps pour choisir des rôles.';

  @override
  String get selfAssignableRolesTimedOut =>
      'Vous ne pouvez pas choisir de rôles pendant une exclusion temporaire.';

  @override
  String get selfAssignableRolesFinishAccount =>
      'Terminez la configuration de votre compte pour choisir des rôles dans cette communauté.';

  @override
  String get selfAssignableRolesRoleElevated =>
      'Les rôles disposant de permissions de modération ou d\'administration ne peuvent pas être auto-attribuables.';

  @override
  String get selfAssignableRolesRoleAboveModerators =>
      'Les rôles auto-attribuables doivent se trouver en dessous de tout rôle disposant de permissions de modération.';

  @override
  String selfAssignableRolesSectionNumber(int sectionNumber) {
    return 'Section $sectionNumber';
  }

  @override
  String selfAssignableRolesMoveSectionUp(int sectionNumber) {
    return 'Monter la section $sectionNumber';
  }

  @override
  String selfAssignableRolesMoveSectionDown(int sectionNumber) {
    return 'Descendre la section $sectionNumber';
  }

  @override
  String selfAssignableRolesDeleteSection(int sectionNumber) {
    return 'Supprimer la section $sectionNumber';
  }

  @override
  String selfAssignableRolesAddRoleToSection(int sectionNumber) {
    return 'Ajouter un rôle à la section $sectionNumber';
  }

  @override
  String selfAssignableRolesAddRequiredRoleToSection(int sectionNumber) {
    return 'Ajouter un rôle aux rôles requis de la section $sectionNumber';
  }

  @override
  String get selfAssignableRolesCantOpenSection =>
      'Certains rôles de cette section sont au-dessus de votre rôle le plus élevé. Vous ne pouvez pas l\'ouvrir à davantage de membres.';

  @override
  String get selfAssignableRolesSectionTextPlaceholder =>
      'Indiquez aux membres à quoi servent ces rôles';

  @override
  String selfAssignableRolesRemoveRoleFromSection(String roleName) {
    return 'Retirer $roleName de cette section';
  }

  @override
  String selfAssignableRolesMoveRole(String roleName) {
    return 'Déplacer $roleName';
  }

  @override
  String selfAssignableRolesRoleDescriptionLabel(String roleName) {
    return 'Description pour $roleName';
  }

  @override
  String get selfAssignableRolesRoleDescriptionPlaceholder =>
      'Description (facultative)';

  @override
  String get selfAssignableRolesAddAtLeastOneRole =>
      'Ajoutez au moins un rôle.';

  @override
  String get selfAssignableRolesRoleLimitLabel => 'Les membres peuvent choisir';

  @override
  String get selfAssignableRolesRoleLimitAny => 'Autant de rôles que souhaité';

  @override
  String get selfAssignableRolesRoleLimitOne => 'Un seul rôle';

  @override
  String selfAssignableRolesRoleLimitUpTo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rôles',
      one: '$count rôle',
    );
    return 'Jusqu\'à $_temp0';
  }

  @override
  String get selfAssignableRolesRequiredRolesLabel =>
      'Afficher uniquement aux membres ayant';

  @override
  String get selfAssignableRolesEveryoneCanSee =>
      'Tout le monde peut voir cette section.';

  @override
  String selfAssignableRolesStopRequiringRole(String roleName) {
    return 'Ne plus exiger $roleName';
  }

  @override
  String get selfAssignableRolesNoSectionsYet =>
      'Aucune section pour le moment. Ajoutez-en une pour permettre aux membres de choisir leurs rôles.';

  @override
  String get selfAssignableRolesNoRolesToAdd => 'Aucun rôle à ajouter';

  @override
  String get selfAssignableRolesSwitchLabel => 'Rôles auto-attribuables';

  @override
  String get selfAssignableRolesSwitchDescription =>
      'Les membres peuvent choisir leurs propres rôles sur la page Rôles.';

  @override
  String get selfAssignableRolesRoleIsSelfAssignable =>
      'Les membres peuvent choisir ce rôle sur la page Rôles.';

  @override
  String get selfAssignableRolesRoleBlockedElevated =>
      'Ce rôle figure sur la page Rôles, mais les membres ne peuvent pas le choisir tant qu\'il dispose de permissions de modération.';

  @override
  String get selfAssignableRolesRoleBlockedAboveModerators =>
      'Ce rôle figure sur la page Rôles, mais les membres ne peuvent pas le choisir tant qu\'il n\'est pas en dessous de tout rôle disposant de permissions de modération.';

  @override
  String get selfAssignableRolesPageLinkHint => 'Ouvre la page Rôles';

  @override
  String get auditLogGuildSelfAssignableRolesTurnedOn =>
      'A activé les rôles auto-attribuables';

  @override
  String get auditLogGuildSelfAssignableRolesTurnedOff =>
      'A désactivé les rôles auto-attribuables';

  @override
  String get auditLogGuildSelfAssignableRoleSectionsChanged =>
      'A modifié les sections de rôles auto-attribuables';

  @override
  String get selfAssignableRolesSectionDescriptionLabel => 'Description';

  @override
  String get selfAssignableRolesAddRole => 'Ajouter un rôle';

  @override
  String get selfAssignableRolesRolesLabel => 'Rôles';

  @override
  String auditLogSummaryMemberOwnRolesUpdate(String actor) {
    return '$actor a mis à jour ses rôles.';
  }

  @override
  String auditLogSummaryMemberSelfAssignedRolesUpdate(String actor) {
    return '$actor a mis à jour ses rôles auto-attribués.';
  }

  @override
  String selfAssignableRolesSectionOptions(int sectionNumber) {
    return 'Options pour la section $sectionNumber';
  }

  @override
  String get selfAssignableRolesEditRoleHint =>
      'Modifier la description ou retirer';

  @override
  String favoriteItemsAutoNameImageFrom(String name) {
    return 'Image de $name';
  }

  @override
  String favoriteItemsAutoNameGifFrom(String name) {
    return 'GIF de $name';
  }

  @override
  String favoriteItemsAutoNameVideoFrom(String name) {
    return 'Vidéo de $name';
  }

  @override
  String favoriteItemsAutoNameAudioFrom(String name) {
    return 'Audio de $name';
  }

  @override
  String favoriteItemsAutoNameStickerFrom(String name) {
    return 'Sticker de $name';
  }

  @override
  String favoriteItemsAutoNameLinkFrom(String name) {
    return 'Lien de $name';
  }

  @override
  String get favoriteItemsKindImage => 'Image';

  @override
  String get favoriteItemsKindGif => 'GIF';

  @override
  String get favoriteItemsKindVideo => 'Vidéo';

  @override
  String get favoriteItemsKindAudio => 'Audio';

  @override
  String get favoriteItemsKindSticker => 'Sticker';

  @override
  String get favoriteItemsKindLink => 'Lien';

  @override
  String get favoriteItemsAddedToast => 'Ajouté aux favoris';

  @override
  String get favoriteItemsOpenAction => 'Ouvrir';

  @override
  String get favoriteItemsRemovedToast => 'Retiré des favoris';

  @override
  String favoriteItemsRemovedManyToast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count favoris retirés',
      one: '$count favori retiré',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsUndo => 'Annuler';

  @override
  String get favoriteItemsCouldNotAdd =>
      'Impossible d\'ajouter cela aux favoris. Réessayez.';

  @override
  String get favoriteItemsCouldNotRemove =>
      'Impossible de retirer cela des favoris. Réessayez.';

  @override
  String favoriteItemsCouldNotRemoveMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Impossible de retirer $count favoris. Réessayez.',
      one: 'Impossible de retirer $count favori. Réessayez.',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsCouldNotSave =>
      'Impossible d\'enregistrer vos modifications. Réessayez.';

  @override
  String favoriteItemsRestoredToast(String name) {
    return '$name restauré';
  }

  @override
  String favoriteItemsRestoreMismatch(String name) {
    return 'Impossible de restaurer $name. La copie sur cet ordinateur est un fichier différent.';
  }

  @override
  String favoriteItemsRestoreTooLarge(String name, String limit) {
    return '$name est trop volumineux pour être restauré. La limite est de $limit.';
  }

  @override
  String favoriteItemsRestoreFailed(String name) {
    return 'Impossible de restaurer $name. Réessayez.';
  }

  @override
  String get favoriteItemsSizeUnitByte => 'o';

  @override
  String get favoriteItemsSizeUnitKilobyte => 'ko';

  @override
  String get favoriteItemsSizeUnitMegabyte => 'Mo';

  @override
  String get favoriteItemsSizeUnitGigabyte => 'Go';

  @override
  String get favoriteItemsSizeUnitTerabyte => 'To';

  @override
  String get favoriteItemsAddToFavorites => 'Ajouter aux favoris';

  @override
  String get favoriteItemsRemoveFromFavorites => 'Retirer des favoris';

  @override
  String get favoritesChannelsTitle => 'Salons favoris';

  @override
  String get favoritesAddToFavoriteChannels => 'Ajouter aux salons favoris';

  @override
  String get favoritesRemoveFromFavoriteChannels =>
      'Retirer des salons favoris';

  @override
  String get emojiMenuPinToTop => 'Épingler en haut';

  @override
  String get emojiMenuUnpinFromTop => 'Désépingler du haut';

  @override
  String get stickerMenuPinToTop => 'Épingler en haut';

  @override
  String get stickerMenuUnpinFromTop => 'Désépingler du haut';

  @override
  String get bookmarksSearchPlaceholder => 'Rechercher dans les signets';

  @override
  String get bookmarksOnlyWithFiles => 'Avec fichiers uniquement';

  @override
  String get bookmarksNoLongerAvailable => 'Indisponible';

  @override
  String get bookmarksEditedAfterSave => 'Modifié après son enregistrement';

  @override
  String bookmarksSavedOn(String date) {
    return 'Enregistré le $date';
  }

  @override
  String bookmarksCopyTakenOn(String date) {
    return 'Copie effectuée le $date';
  }

  @override
  String get bookmarksPoll => 'Sondage';

  @override
  String get bookmarksFromAdultChannel => 'Issu d\'un salon 18+';

  @override
  String get bookmarksEditLabel => 'Modifier l\'étiquette';

  @override
  String get bookmarksAddALabel => 'Ajouter une étiquette';

  @override
  String get bookmarksPartialSearch =>
      'Seuls vos signets les plus récents ont été recherchés.';

  @override
  String get bookmarksLoadFailed => 'Impossible de charger les signets';

  @override
  String get bookmarksCouldNotChange =>
      'Impossible de modifier le signet. Réessayez.';

  @override
  String get bookmarksEmptyTitle => 'Aucun signet pour le moment';

  @override
  String get bookmarksEndTitle => 'Vous êtes à la fin';

  @override
  String get bookmarksEndText => 'C\'est tout ce qu\'il y a.';

  @override
  String get bookmarksCopyText => 'Copier le texte';

  @override
  String get bookmarksLostAccess =>
      'Vous avez perdu l\'accès à ce message enregistré. Le retirer ?';

  @override
  String get bookmarksRemove => 'Retirer';

  @override
  String bookmarksJumpTo(String name) {
    return 'Aller à $name';
  }

  @override
  String bookmarksGroupMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count membres',
      one: '$count membre',
    );
    return '$_temp0';
  }

  @override
  String get bookmarksDirectMessage => 'Message privé';

  @override
  String bookmarksLabel(String label) {
    return 'Étiquette : $label';
  }

  @override
  String get favoriteItemsTab => 'Favoris';

  @override
  String get favoriteItemsSearchPlaceholder => 'Rechercher dans les favoris';

  @override
  String get favoriteItemsOptions => 'Options des favoris';

  @override
  String get favoriteItemsSend => 'Envoyer';

  @override
  String get favoriteItemsRename => 'Renommer';

  @override
  String get favoriteItemsEditTags => 'Modifier les étiquettes';

  @override
  String get favoriteItemsCopyLink => 'Copier le lien';

  @override
  String get favoriteItemsJumpToMessage => 'Aller au message';

  @override
  String get favoriteItemsShowInFolder => 'Afficher dans le dossier';

  @override
  String get favoriteItemsDownload => 'Télécharger';

  @override
  String get favoriteItemsDownloadFailed =>
      'Impossible de télécharger cet élément. Réessayez.';

  @override
  String get favoriteItemsRestore => 'Restaurer';

  @override
  String get favoriteItemsUploadAgain => 'Téléverser à nouveau';

  @override
  String get favoriteItemsFileMissing => 'Fichier manquant';

  @override
  String favoriteItemsNamedFileMissing(String name) {
    return '$name, fichier manquant';
  }

  @override
  String favoriteItemsMeta(String kind, String detail) {
    return '$kind, $detail';
  }

  @override
  String favoriteItemsAddedOn(String date) {
    return 'Ajouté le $date';
  }

  @override
  String favoriteItemsRestoreItem(String name) {
    return 'Restaurer $name';
  }

  @override
  String favoriteItemsSendItem(String name) {
    return 'Envoyer $name';
  }

  @override
  String get favoriteItemsName => 'Nom';

  @override
  String get favoriteItemsTags => 'Étiquettes';

  @override
  String get favoriteItemsAltText => 'Texte alternatif';

  @override
  String get favoriteItemsAltTextPlaceholder =>
      'Décrivez-le pour les personnes utilisant un lecteur d\'écran';

  @override
  String get favoriteItemsTagsPlaceholder =>
      'Séparez les étiquettes par des virgules';

  @override
  String get favoriteItemsSortBy => 'Trier par';

  @override
  String get favoriteItemsType => 'Type';

  @override
  String get favoriteItemsExport => 'Exporter les favoris';

  @override
  String get favoriteItemsImport => 'Importer des favoris';

  @override
  String get favoriteItemsSettings => 'Paramètres des favoris';

  @override
  String get favoriteItemsOpenFavorites => 'Ouvrir les favoris';

  @override
  String get favoriteItemsEmptyTitle => 'Aucun favori pour le moment';

  @override
  String get favoriteItemsEmptyHintDesktop =>
      'Survolez un média et cliquez sur l\'étoile, ou faites un clic droit dessus';

  @override
  String get favoriteItemsEmptyHintTouch =>
      'Appuyez longuement sur un média, puis touchez Ajouter aux favoris';

  @override
  String get favoriteItemsNoResults => 'Aucun résultat';

  @override
  String get favoriteItemsTryAnotherSearch =>
      'Essayez un autre mot ou affichez tous les types.';

  @override
  String get favoriteItemsTryAnotherWord => 'Essayez un autre mot.';

  @override
  String get favoriteItemsCheckConnection =>
      'Vérifiez votre connexion et réessayez.';

  @override
  String get favoriteItemsLoadFailed => 'Impossible de charger les favoris';

  @override
  String get favoriteItemsLoadStale =>
      'Impossible d\'actualiser les favoris. Ce qui s\'affiche peut ne pas être à jour.';

  @override
  String get favoriteItemsTryAgain => 'Réessayer';

  @override
  String get favoriteItemsDone => 'Terminé';

  @override
  String favoriteItemsResultsFor(int count, String query) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count résultats pour « $query » dans les noms et étiquettes',
      one: '$count résultat pour « $query » dans les noms et étiquettes',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsFirstTitle => 'Votre premier favori est ici';

  @override
  String get favoriteItemsFirstText =>
      'Tout ce que vous ajoutez apparaît dans cet onglet. Sélectionnez un élément pour l\'envoyer, ou renommez-le et ajoutez des étiquettes depuis son menu.';

  @override
  String get favoriteItemsFirstTextTouch =>
      'Tout ce que vous ajoutez apparaît dans cet onglet. Touchez un élément pour l\'envoyer, ou appuyez longuement pour le renommer ou ajouter des étiquettes.';

  @override
  String get favoriteItemsUploadFile => 'Téléverser un fichier';

  @override
  String get favoriteItemsDropToAdd =>
      'Déposez les fichiers pour les ajouter aux favoris';

  @override
  String favoriteItemsUploadingOne(String name, double percent) {
    final intl.NumberFormat percentNumberFormat =
        intl.NumberFormat.percentPattern(localeName);
    final String percentString = percentNumberFormat.format(percent);

    return 'Téléversement de $name ($percentString)';
  }

  @override
  String favoriteItemsUploadingMany(int done, int total, double percent) {
    final intl.NumberFormat percentNumberFormat =
        intl.NumberFormat.percentPattern(localeName);
    final String percentString = percentNumberFormat.format(percent);

    return 'Téléversement de $done sur $total ($percentString)';
  }

  @override
  String get favoriteItemsUploadingSpoken =>
      'Téléversement de fichiers vers les favoris';

  @override
  String favoriteItemsUploaded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fichiers ajoutés aux favoris',
      one: '$count fichier ajouté aux favoris',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsUploadAlreadyFavorite(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fichiers figuraient déjà dans vos favoris',
      one: '$count fichier figurait déjà dans vos favoris',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsUploadTooLarge(String name, String limit) {
    return '$name est trop volumineux pour être ajouté aux favoris. La limite est de $limit.';
  }

  @override
  String favoriteItemsUploadUnsupported(String name) {
    return '$name ne peut pas être ajouté aux favoris. Choisissez une image, un GIF, une vidéo ou un fichier audio.';
  }

  @override
  String favoriteItemsUploadFailed(String name) {
    return 'Impossible d\'ajouter $name aux favoris. Réessayez.';
  }

  @override
  String get favoriteItemsUploadCancelled => 'Téléversement annulé';

  @override
  String get favoriteItemsAddFromLink => 'Ajouter depuis un lien';

  @override
  String get favoriteItemsLinkLabel => 'Lien';

  @override
  String get favoriteItemsLinkAdd => 'Ajouter';

  @override
  String get favoriteItemsLinkInvalid =>
      'Saisissez un lien commençant par http:// ou https://.';

  @override
  String favoriteItemsOpenPreview(String title) {
    return 'Ouvrir $title';
  }

  @override
  String get favoriteItemsGotIt => 'Compris';

  @override
  String favoriteItemsShowingNewest(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Résultats parmi vos $countString favoris les plus récents';
  }

  @override
  String get favoriteItemsFilterAll => 'Tous les favoris';

  @override
  String get favoriteItemsFilterImages => 'Images';

  @override
  String get favoriteItemsFilterGifs => 'GIF';

  @override
  String get favoriteItemsFilterVideos => 'Vidéos';

  @override
  String get favoriteItemsFilterStickers => 'Stickers';

  @override
  String get favoriteItemsFilterLinks => 'Liens';

  @override
  String get favoriteItemsFilterAudio => 'Audio';

  @override
  String get favoriteItemsRecentlyUsed => 'Utilisés récemment';

  @override
  String get favoriteItemsSortAdded => 'Ajoutés récemment';

  @override
  String get favoriteItemsSortName => 'Nom';

  @override
  String get favoriteItemsSortSize => 'Taille';

  @override
  String get favoriteItemsToggleShortcut => 'Afficher ou masquer les favoris';

  @override
  String get favoriteItemsShowButton => 'Afficher le bouton Favoris';

  @override
  String get favoriteItemsPinned => 'Épinglés';

  @override
  String get favoriteItemsCopiesOnThisComputer => 'Copies sur cet ordinateur';

  @override
  String get favoriteItemsCopiesOffTitle =>
      'Les copies sur cet ordinateur sont désactivées';

  @override
  String get favoriteItemsCopiesOffDetail =>
      'Conservez une copie de chaque favori dans un dossier de votre choix.';

  @override
  String favoriteItemsCopiesCopying(int done, int total) {
    final intl.NumberFormat doneNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String doneString = doneNumberFormat.format(done);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Copie de $doneString sur $totalString';
  }

  @override
  String get favoriteItemsCopiesUpToDateTitle =>
      'Les copies sur cet ordinateur sont à jour';

  @override
  String get favoriteItemsCopiesUpToDate => 'À jour';

  @override
  String favoriteItemsCopiesCountAndSize(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fichiers, $size',
      one: '$count fichier, $size',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsCopiesUpToDateCopied(String when) {
    return 'À jour, dernière copie $when';
  }

  @override
  String get favoriteItemsCopiesPausedTitle => 'Copies en pause';

  @override
  String get favoriteItemsCopiesPausedDetail =>
      'Reprenez depuis les paramètres des favoris';

  @override
  String get favoriteItemsCopiesOfflineTitle => 'En attente de connexion';

  @override
  String get favoriteItemsCopiesOfflineDetail =>
      'La copie reprendra dès votre retour en ligne';

  @override
  String get favoriteItemsCopiesDiskFull =>
      'Votre disque est plein. Libérez de l\'espace et réessayez.';

  @override
  String get favoriteItemsCopiesMissingFolder =>
      'OpenPak ne trouve pas le dossier. Reconnectez le lecteur ou choisissez un autre dossier.';

  @override
  String get favoriteItemsCopiesNoPermission =>
      'OpenPak n\'a pas l\'autorisation d\'écrire dans ce dossier. Choisissez un autre dossier ou modifiez ses permissions.';

  @override
  String get favoriteItemsCopiesOtherAccount =>
      'Ce dossier contient les favoris d\'un autre compte. Choisissez un autre dossier.';

  @override
  String get favoriteItemsOpenFolder => 'Ouvrir le dossier';

  @override
  String get favoriteItemsChooseFolder => 'Choisir un dossier';

  @override
  String get favoriteItemsCopiesPause => 'Mettre en pause';

  @override
  String get favoriteItemsCopiesResume => 'Reprendre';

  @override
  String get favoriteItemsCopiesOnThisPhone => 'Copies sur ce téléphone';

  @override
  String get favoriteItemsCopiesOffTitlePhone =>
      'Les copies sur ce téléphone sont désactivées';

  @override
  String get favoriteItemsCopiesOffDetailPhone =>
      'Conservez une copie de chaque favori sur ce téléphone.';

  @override
  String get favoriteItemsCopiesUpToDateTitlePhone =>
      'Les copies sur ce téléphone sont à jour';

  @override
  String get favoriteItemsKeepCopiesPhone =>
      'Conserver des copies sur ce téléphone';

  @override
  String get favoriteItemsKeepCopiesTextPhone =>
      'OpenPak enregistre chaque favori sous forme de fichier sur ce téléphone et met à jour les copies lorsque vous ajoutez ou supprimez des favoris. Si le fichier d\'origine d\'un favori n\'est plus disponible, vous pouvez le restaurer à partir de cette copie.';

  @override
  String get favoriteItemsCopiesTurnedOffPhone =>
      'La copie est désactivée. Les copies déjà présentes sur ce téléphone y restent.';

  @override
  String get favoriteItemsCopiesRemovedNotePhone =>
      'Lorsque vous retirez un favori, sa copie sur ce téléphone est conservée pendant 30 jours puis supprimée.';

  @override
  String get favoriteItemsCopiesDiskFullPhone =>
      'Ce téléphone n\'a plus d\'espace de stockage. Libérez de l\'espace et réessayez.';

  @override
  String get favoriteItemsCopiesSaveFailedPhone =>
      'OpenPak n\'a pas pu enregistrer les copies sur ce téléphone. Réessayez.';

  @override
  String favoriteItemsRestoreMismatchPhone(String name) {
    return 'Impossible de restaurer $name. La copie sur ce téléphone est un fichier différent.';
  }

  @override
  String favoriteItemsRestoreBannerPhone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Les fichiers d\'origine de $count favoris ne sont plus disponibles. Vous pouvez les restaurer depuis les copies sur ce téléphone.',
      one:
          'Le fichier d\'origine de $count favori n\'est plus disponible. Vous pouvez le restaurer depuis la copie sur ce téléphone.',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsCopiesStorageUsed => 'Stockage utilisé';

  @override
  String get favoriteItemsKeepCopies =>
      'Conserver des copies sur cet ordinateur';

  @override
  String get favoriteItemsKeepCopiesText =>
      'OpenPak enregistre chaque favori sous forme de fichier dans un dossier de votre choix et met à jour ce dossier lorsque vous ajoutez ou supprimez des favoris. Si le fichier d\'origine d\'un favori n\'est plus disponible, vous pouvez le restaurer à partir de cette copie.';

  @override
  String get favoriteItemsCopiesTurnedOff =>
      'La copie est désactivée. Votre dossier et les fichiers qu\'il contient sont toujours là.';

  @override
  String get favoriteItemsCopiesRemovedNote =>
      'Lorsque vous retirez un favori, sa copie est déplacée vers le dossier Removed dans ce dossier puis supprimée après 30 jours.';

  @override
  String get favoriteItemsCopiesStatus => 'Statut';

  @override
  String get favoriteItemsCopiesFiles => 'Fichiers';

  @override
  String get favoriteItemsCopiesOnDisk => 'Sur le disque';

  @override
  String get favoriteItemsCopiesLastCopied => 'Dernière copie';

  @override
  String get favoriteItemsCopiesNever => 'Pas encore';

  @override
  String get favoriteItemsRestoreBannerTitle => 'Fichiers manquants';

  @override
  String favoriteItemsRestoreBanner(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Les fichiers d\'origine de $count favoris ne sont plus disponibles. Vous pouvez les restaurer depuis les copies sur cet ordinateur.',
      one:
          'Le fichier d\'origine de $count favori n\'est plus disponible. Vous pouvez le restaurer depuis la copie sur cet ordinateur.',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsRestoreAll => 'Tout restaurer';

  @override
  String favoriteItemsRestoring(int done, int total) {
    return 'Restauration de $done sur $total';
  }

  @override
  String favoriteItemsRestoredFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fichiers restaurés',
      one: '$count fichier restauré',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsRestoredFilesSentence(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fichiers restaurés.',
      one: '$count fichier restauré.',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsTransferTitle => 'Exporter et importer';

  @override
  String get favoriteItemsTransferText =>
      'Une exportation est un unique fichier .zip contenant chaque fichier ainsi qu\'une liste des noms, des étiquettes et de leur provenance. Son importation ne nécessite pas les messages ou liens d\'origine et ignore ce que vous possédez déjà.';

  @override
  String get favoriteItemsShowInSuggestions =>
      'Afficher les favoris dans les suggestions';

  @override
  String get favoriteItemsShowInSuggestionsText =>
      'Lorsque vous tapez deux-points suivis d\'un mot dans la zone de message, les favoris correspondants apparaissent à côté des emojis.';

  @override
  String get favoriteItemsShowButtonText =>
      'Affiche un bouton étoile à côté de la zone de message. Sélectionnez-le pour ouvrir les favoris.';

  @override
  String get favoriteItemsHowItWorks => 'Comment fonctionnent les favoris';

  @override
  String get favoriteItemsLearnMore => 'En savoir plus';

  @override
  String get favoriteItemsYourFavorites => 'Vos favoris';

  @override
  String get favoriteItemsExportPreparing => 'Préparation de vos favoris';

  @override
  String get favoriteItemsImportPreparing => 'Lecture du fichier';

  @override
  String get favoriteItemsExportRunning => 'Exportation des favoris';

  @override
  String get favoriteItemsImportRunning => 'Importation des favoris';

  @override
  String favoriteItemsExportProgress(int done, int total) {
    return 'Exportation de $done sur $total';
  }

  @override
  String favoriteItemsImportProgress(int done, int total) {
    return 'Importation de $done sur $total';
  }

  @override
  String get favoriteItemsAllTypes => 'Tous les types';

  @override
  String get favoriteItemsSelect => 'Sélectionner';

  @override
  String get favoriteItemsListView => 'Liste';

  @override
  String get favoriteItemsGridView => 'Grille';

  @override
  String get favoriteItemsLayout => 'Disposition';

  @override
  String favoriteItemsSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sélectionnés',
      one: '$count sélectionné',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsExportSelected => 'Exporter';

  @override
  String get favoriteItemsMore => 'Plus';

  @override
  String get favoriteItemsSelectAll => 'Tout sélectionner';

  @override
  String favoriteItemsExported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count favoris exportés',
      one: '$count favori exporté',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsExportedSentence(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count favoris exportés.',
      one: '$count favori exporté.',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsMissingFilesSentence(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fichiers n\'étaient plus disponibles.',
      one: '$count fichier n\'était plus disponible.',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsExportFailed =>
      'Impossible d\'exporter vos favoris. Réessayez.';

  @override
  String get favoriteItemsNothingToExport =>
      'Il n\'y a encore aucun favori à exporter';

  @override
  String favoriteItemsImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count favoris importés',
      one: '$count favori importé',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsImportedSentence(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count favoris importés.',
      one: '$count favori importé.',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsAlreadyHereSentence(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count figuraient déjà dans vos favoris.',
      one: '$count figurait déjà dans vos favoris.',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsNothingNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Rien de nouveau à importer. Les $count éléments sont déjà dans vos favoris.',
      one: 'Rien de nouveau à importer. Cet élément est déjà dans vos favoris.',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsImportSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments n\'ont pas pu être ajoutés',
      one: '$count élément n\'a pas pu être ajouté',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsImportUnreadable =>
      'Ce fichier est illisible. Choisissez une archive de favoris OpenPak (.zip) ou une liste de liens (.txt).';

  @override
  String get favoriteItemsImportNewer =>
      'Cette archive a été créée par une version plus récente d\'OpenPak. Mettez l\'application à jour et réessayez.';

  @override
  String get favoriteItemsExportCancelled => 'Exportation annulée';

  @override
  String get favoriteItemsImportCancelled => 'Importation annulée';

  @override
  String get favoriteItemsImportCancelledSentence => 'Importation annulée.';

  @override
  String favoriteItemsSentenceJoin(String first, String second) {
    return '$first $second';
  }

  @override
  String get favoriteItemsTransferBusy =>
      'Une exportation ou une importation est déjà en cours. Réessayez lorsqu\'elle sera terminée.';

  @override
  String get favoriteItemsKeywordExport => 'Exporter';

  @override
  String get favoriteItemsKeywordImport => 'Importer';

  @override
  String get favoriteItemsKeywordFolder => 'Dossier';

  @override
  String get favoriteItemsKeywordRestore => 'Restaurer';

  @override
  String get openPakAddToCalendar => 'Ajouter au calendrier';

  @override
  String get openPakAllConsoles => 'Toutes les consoles';

  @override
  String openPakGameCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jeux',
      one: '$count jeu',
      zero: '0 jeux',
    );
    return '$_temp0';
  }

  @override
  String get openPakLiveNow => 'En direct';

  @override
  String openPakCodeCopied(String console) {
    return 'Code $console copié';
  }

  @override
  String openPakShareReview(String game) {
    return 'Public · $game\n\nVérifiez le lien de l’événement et rédigez une nouvelle publication. Les informations du chat et du salon restent ici.';
  }

  @override
  String get openPakAllGames => 'Tous les jeux';

  @override
  String get openPakBackToDay => 'Retour au jour';

  @override
  String get openPakBackToMonth => 'Retour au mois';

  @override
  String get openPakBrowseOpenMaker => 'Parcourir OpenMaker';

  @override
  String get openPakCalendar => 'Calendrier';

  @override
  String get openPakCancel => 'Annuler';

  @override
  String get openPakChooseAReminderBeforeSavingSaved =>
      'Choisissez un rappel avant d’enregistrer. Les événements enregistrés ne se mettront pas à jour si le programme change.';

  @override
  String get openPakClearSearch => 'Effacer la recherche';

  @override
  String get openPakClose => 'Fermer';

  @override
  String get openPakCopyLink => 'Copier le lien';

  @override
  String get openPakCouldNotCopyTheCode => 'Impossible de copier le code.';

  @override
  String get openPakCouldNotLoadGamesTryRefresh =>
      'Impossible de charger les jeux. Essayez d’actualiser.';

  @override
  String get openPakCouldNotOpenACalendarApp =>
      'Impossible d’ouvrir une application de calendrier.';

  @override
  String get openPakCouldNotOpenTheEventPage =>
      'Impossible d’ouvrir la page de l’événement.';

  @override
  String get openPakCouldNotOpenVideoCheckYour =>
      'Impossible d’ouvrir la vidéo. Vérifiez votre connexion.';

  @override
  String get openPakCourseHistoryBrowseOnly =>
      'Historique des stages (consultation uniquement)';

  @override
  String get openPakCourseMakerTagOrID => 'Stage, créateur, tag ou ID';

  @override
  String get openPakCupResults => 'Résultats de la coupe';

  @override
  String get openPakDiscussions => 'Discussions';

  @override
  String get openPakEnds => 'Fin';

  @override
  String get openPakEventDetails => 'Détails de l’événement';

  @override
  String get openPakEventEnded => 'Événement terminé';

  @override
  String get openPakFindAGameOrConsole => 'Trouver un jeu ou une console';

  @override
  String get openPakGames => 'Jeux';

  @override
  String get openPakHelpVideosPakka => 'Vidéos d’aide · Pakka';

  @override
  String get openPakHideDetails => 'Masquer les détails';

  @override
  String get openPakLinkCopied => 'Lien copié';

  @override
  String get openPakLocalTime => 'Heure locale';

  @override
  String get openPakNextEvent => 'Prochain événement';

  @override
  String get openPakNextMonth => 'Mois suivant';

  @override
  String get openPakNoEventsOnThisDay => 'Aucun événement ce jour-là.';

  @override
  String get openPakNoFeatureListYet =>
      'Aucune liste de fonctionnalités pour le moment';

  @override
  String get openPakNoMatchingGames => 'Aucun jeu correspondant.';

  @override
  String get openPakNoMatchingGuides => 'Aucun guide correspondant.';

  @override
  String get openPakOpenComposer => 'Ouvrir l’éditeur';

  @override
  String get openPakOpenDiscussion => 'Ouvrir la discussion';

  @override
  String get openPakOpenPakCommunitySignInIsUnavailable =>
      'La connexion à OpenPak Community est indisponible.';

  @override
  String get openPakPasteThisLinkIntoSubscribeBy =>
      'Collez ce lien dans S’abonner par URL dans votre application de calendrier. Les changements apparaîtront lors de son actualisation.';

  @override
  String get openPakPlayerCountsUnavailable =>
      'Nombre de joueurs indisponible.';

  @override
  String get openPakPlayingNow => 'En jeu maintenant';

  @override
  String get openPakPreviousMonth => 'Mois précédent';

  @override
  String get openPakRefresh => 'Actualiser';

  @override
  String get openPakScheduleUnavailableOrOutOfDate =>
      'Programme indisponible ou obsolète. Réessayer';

  @override
  String get openPakSearchOpenMaker => 'Rechercher dans OpenMaker';

  @override
  String get openPakSearchGuides => 'Rechercher des guides';

  @override
  String get openPakSelectTheLinkAndCopyIt =>
      'Sélectionnez le lien et copiez-le manuellement.';

  @override
  String get openPakShareToOpenVerse => 'Partager sur OpenVerse';

  @override
  String get openPakShowDiscussions => 'Afficher les discussions';

  @override
  String get openPakStageRotation => 'Rotation des stages';

  @override
  String get openPakStarts => 'Début';

  @override
  String get openPakSubscribe => 'S’abonner';

  @override
  String get openPakToday => 'Aujourd’hui';

  @override
  String get openPakUseYourOpenPakAccountToFind =>
      'Utilisez votre compte OpenPak pour trouver des amis et rejoindre la discussion.';

  @override
  String openPakPlaying(String count) {
    return '$count en jeu';
  }

  @override
  String openPakLocalEvents(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count événements',
      one: '$count événement',
      zero: '0 événements',
    );
    return 'Heure locale · $_temp0';
  }

  @override
  String openPakDayEvents(String date, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count événements',
      one: '$count événement',
      zero: '0 événements',
    );
    return '$date, $_temp0';
  }

  @override
  String openPakCupResultsUrl(String url) {
    return 'Ouvrez $url pour les résultats de la coupe.';
  }

  @override
  String openPakCopyCode(String console) {
    return 'Copier le code $console';
  }

  @override
  String openPakSubscribeTo(String game) {
    return 'S’abonner à $game';
  }

  @override
  String openPakViewCup(String edition) {
    return 'Voir la coupe $edition sur OpenKart';
  }

  @override
  String openPakFeatureCount(String count, String total) {
    return 'Fonctionnalités prises en charge · $count sur $total';
  }

  @override
  String openPakBrowserLink(String url) {
    return 'Ouvrir dans un navigateur : $url';
  }

  @override
  String get openPakShowCalendar => 'Afficher le calendrier';

  @override
  String get openPakShowGames => 'Afficher les jeux';

  @override
  String get openPakReminders => 'Rappels 15 minutes avant';

  @override
  String get openPakViewSchedule => 'Voir le programme OpenSplat';

  @override
  String get openPakStatusLive => 'En direct';

  @override
  String get openPakStatusBeta => 'Bêta';

  @override
  String get openPakDiscussionLabel => 'Discussion';

  @override
  String get openPakLobbyRetrying =>
      'Sessions indisponibles. Nouvelle tentative bientôt…';

  @override
  String get openPakLobbyConnected => 'Joueurs connectés';

  @override
  String get openPakLobbySessions => 'Sessions de jeu';

  @override
  String get openPakLobbySeats => 'Places occupées';

  @override
  String get openPakLobbyServers => 'Serveurs actifs';

  @override
  String get openPakLobbyTitle => 'Salons de jeu';

  @override
  String openPakLobbyChecked(String time) {
    return 'Vérifié à $time';
  }

  @override
  String get openPakLobbyPending =>
      'Certains serveurs n’ont pas encore répondu. D’autres sessions pourraient être disponibles.';

  @override
  String get openPakLobbySearch => 'Trouver un jeu';

  @override
  String get openPakLobbyAvailable => 'Places libres uniquement';

  @override
  String get openPakLobbyFriends => 'Avec des amis';

  @override
  String get openPakLobbyPublic => 'Publiques uniquement';

  @override
  String get openPakLobbyClear => 'Effacer les filtres';

  @override
  String get openPakLobbyUnavailable => 'Sessions indisponibles';

  @override
  String get openPakLobbyNone => 'Aucune session signalée';

  @override
  String get openPakLobbyNoMatch => 'Aucune session correspondante';

  @override
  String get openPakLobbyFull => 'Complet';

  @override
  String get openPakLobbyOne => '1 place libre';

  @override
  String openPakLobbyMany(String count) {
    return '$count places libres';
  }

  @override
  String openPakLobbyPrivateCount(String count, String total) {
    return 'Privée · $count sur $total joueurs';
  }

  @override
  String openPakLobbyPublicCount(String count, String total) {
    return 'Publique · $count sur $total joueurs';
  }

  @override
  String openPakLobbyPlaying(String count) {
    return 'Amis en jeu ($count)';
  }

  @override
  String get openPakMessagePreviews => 'Aperçu des messages';

  @override
  String get openPakMessagePreviewsHint =>
      'Afficher les noms, le texte et les images dans les notifications Android de tous les comptes sur cet appareil. Désactiver cette option efface les notifications actuelles et masque les réponses rapides.';

  @override
  String get openPakMessagePreviewsError =>
      'La mise à jour des notifications a échoué. Vérifiez ce réglage et effacez les anciennes notifications.';
}
