// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'fluxer_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class FluxerLocalizationsKo extends FluxerLocalizations {
  FluxerLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get chatJumpToPresent => '현재 메시지로 이동';

  @override
  String get chatViewingOlderMessages => '이전 메시지를 보고 있습니다';

  @override
  String get chatNewMessagesBarJumpToFirstUnread => '읽지 않은 첫 메시지로 이동';

  @override
  String get chatNewMessagesBarMarkAsRead => '읽음으로 표시';

  @override
  String get chatNewMessagesBarMarkRead => '읽음으로 표시';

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

    return '$compactTime 이후 새 메시지 $unreadCountString개 이상';
  }

  @override
  String chatNewMessagesBarNewMessagesSince(
    int unreadCount,
    String compactTime,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '새 메시지 $unreadCount개',
      one: '새 메시지 $unreadCount개',
    );
    return '$compactTime 이후 $_temp0';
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

    return '$shortTime 이후 새 메시지 $unreadCountString개 이상';
  }

  @override
  String chatNewMessagesBarNewSince(int unreadCount, String shortTime) {
    String _temp0 = intl.Intl.pluralLogic(
      unreadCount,
      locale: localeName,
      other: '새 메시지 $unreadCount개',
    );
    return '$shortTime 이후 $_temp0';
  }

  @override
  String get reconnectingBody => '인스턴스에 문제가 발생했습니다.\n곧 해결될 것입니다!';

  @override
  String instanceUnavailableTitle(String domain) {
    return '$domain에 연결할 수 없습니다';
  }

  @override
  String get instanceUnavailableBody => 'OpenPak이 계속 다시 연결을 시도합니다.';

  @override
  String get instanceMaintenanceTitle => '점검 중';

  @override
  String instanceMaintenanceBody(String domain) {
    return '$domain이(가) 점검 중입니다. 점검이 끝나면 OpenPak이 자동으로 다시 연결됩니다.';
  }

  @override
  String instanceMaintenanceExpectedBack(String time) {
    return '예상 복구 시간: $time경.';
  }

  @override
  String get instanceMaintenanceDetails => '점검 세부 정보 보기';

  @override
  String get gatewayReconnectingToast => '다시 연결 중…';

  @override
  String get gatewayReconnectTryAgain => '다시 시도';

  @override
  String get gatewayConnectedToast => '연결됨';

  @override
  String get gatewayOfflineToast => '오프라인 상태입니다. 다시 온라인이 되면 OpenPak가 다시 연결됩니다.';

  @override
  String get sessionExpiredToast => '세션이 만료되었습니다. 다시 로그인해 주세요.';

  @override
  String accountDeletionScheduledNotice(String date) {
    return '회원님의 계정은 $date에 삭제됩니다. 그 전에 로그인하면 삭제가 취소됩니다.';
  }

  @override
  String get accountDeletionScheduledNoticeNoDate =>
      '회원님의 계정은 삭제가 예약되어 있습니다. 삭제일 전에 로그인하면 삭제가 취소됩니다.';

  @override
  String get accountDeletionImmediateNotice =>
      '지금 회원님의 계정을 삭제하고 있습니다. 계정에 이메일 주소가 있으면 삭제가 끝났을 때 이메일로 알려 드립니다.';

  @override
  String get accountDeletionImmediateNoticeNoEmail => '지금 회원님의 계정을 삭제하고 있습니다.';

  @override
  String get accountDisabledNotice =>
      '회원님의 계정은 비활성화되어 있습니다. 다시 사용하고 싶을 때 언제든 로그인하세요.';

  @override
  String splashStartupFailed(String error) {
    return '시작 실패: $error';
  }

  @override
  String get retry => '다시 시도';

  @override
  String get splashConnectionLost => '연결 끊김';

  @override
  String get splashViewOnStatusPage => '상태 페이지에서 보기';

  @override
  String get splashConnectionIssuesPrompt => '연결에 문제가 있나요?';

  @override
  String get splashStatusPageLink => '상태 페이지';

  @override
  String get splashReadIncident => '사고 내용 보기';

  @override
  String get splashIncidentHistory => '사고 기록';

  @override
  String get nagbarLearnMore => '자세히 알아보기';

  @override
  String nagbarMaintenanceScheduled(String localizedTime, String duration) {
    return '$localizedTime에 예정된 점검이 있습니다. 예상 소요 시간: $duration.';
  }

  @override
  String nagbarMaintenanceInProgress(String duration) {
    return '점검이 진행 중입니다. 예상 소요 시간: $duration.';
  }

  @override
  String get nagbarMaintenanceComplete => '점검이 완료되었습니다.';

  @override
  String nagbarUnclaimedAccountMessage(String displayName) {
    return '$displayName님, 계정을 등록해 액세스 권한을 잃지 않도록 하세요.';
  }

  @override
  String nagbarEmailVerificationMessage(String displayName) {
    return '$displayName님, 이메일 주소를 확인해 주세요.';
  }

  @override
  String get verificationResendEmail => '이메일 재전송';

  @override
  String get verificationEmailSent => '인증 이메일을 보냈습니다. 받은편지함을 확인해 주세요.';

  @override
  String get verificationEmailRateLimited =>
      '인증 이메일을 너무 많이 요청했습니다. 잠시 기다렸다가 다시 시도해 주세요.';

  @override
  String get nagbarOpenSettings => '설정 열기';

  @override
  String get systemPermissionSettingsTitle => '권한 사용 설정';

  @override
  String get systemPermissionSettingsOpenSettings => '설정 열기';

  @override
  String systemPermissionMicrophoneMessage(String productName) {
    return '$productName에서 마이크에 액세스할 수 없습니다. 기기 개인 정보 설정에서 마이크 액세스를 사용 설정할 수 있습니다.';
  }

  @override
  String systemPermissionCameraMessage(String productName) {
    return '$productName에서 카메라에 액세스할 수 없습니다. 기기 개인 정보 설정에서 카메라 액세스를 사용 설정할 수 있습니다.';
  }

  @override
  String systemPermissionPhotosMessage(String productName) {
    return '$productName이(가) 사진 라이브러리에 액세스할 수 없습니다. 기기 개인 정보 설정에서 액세스를 사용 설정할 수 있습니다.';
  }

  @override
  String systemPermissionNotificationsMessage(String productName) {
    return '$productName에서 알림을 보내려면 권한이 필요합니다. 기기 설정에서 권한을 활성화할 수 있습니다.';
  }

  @override
  String nagbarPremiumGracePeriod(String productName, String graceDate) {
    return '구독 갱신에 실패했지만 $productName 혜택을 $graceDate까지 계속 이용할 수 있습니다. 지금 조치를 취하지 않으면 모든 혜택을 잃게 됩니다.';
  }

  @override
  String nagbarPremiumGracePeriodNoAction(
    String productName,
    String graceDate,
  ) {
    return '$productName 구독을 갱신하지 못했습니다. $graceDate까지는 $productName 혜택을 계속 이용할 수 있습니다.';
  }

  @override
  String nagbarPremiumExpired(String productName) {
    return '$productName 구독이 만료되었습니다. 혜택을 계속 이용하려면 지금 갱신하세요.';
  }

  @override
  String nagbarPremiumExpiredNoAction(String productName) {
    return '$productName 구독이 만료되었습니다.';
  }

  @override
  String get nagbarManageSubscription => '구독 관리';

  @override
  String nagbarPremiumOnboardingDefault(
    String productFullName,
    String productName,
  ) {
    return '$productFullName에 오신 것을 환영합니다. $productName의 특별 혜택을 살펴보고 구독을 관리하세요.';
  }

  @override
  String nagbarViewPremiumFeatures(String productName) {
    return '$productName 기능 보기';
  }

  @override
  String get nagbarGiftInventoryOne => '선물 인벤토리에 새 선물 코드가 있습니다.';

  @override
  String nagbarGiftInventoryMany(int count) {
    return '선물 인벤토리에 새 선물 코드 $count개가 있습니다.';
  }

  @override
  String get nagbarViewGiftInventory => '선물함 보기';

  @override
  String get nagbarVisionaryMfa => 'Visionary 계정을 보호하기 위해 2단계 인증을 사용 설정하세요.';

  @override
  String get nagbarEnableMfa => '2단계 인증 사용';

  @override
  String nagbarGuildMfaRequirement(String communityName) {
    return '$communityName에서 관리 작업을 수행하려면 2단계 인증이 필요합니다. 추방, 차단, 타임아웃 또는 메시지 삭제를 하려면 2단계 인증을 활성화하세요.';
  }

  @override
  String get nagbarPushNotification => '메시지와 멘션을 놓치지 않도록 알림을 허용하세요.';

  @override
  String get nagbarEnableNotifications => '알림 켜기';

  @override
  String get email => '이메일';

  @override
  String get emailInvalid => '유효한 이메일 주소를 입력해주세요.';

  @override
  String get password => '비밀번호';

  @override
  String get forgotPassword => '비밀번호를 잊으셨나요?';

  @override
  String get logIn => '로그인';

  @override
  String get logInWithPasskey => '보안 키로 로그인';

  @override
  String get signInWithBrowser => '브라우저로 로그인';

  @override
  String get signInWithBrowserPasskeyHint =>
      '이 인스턴스에서 패스키를 사용하려면 브라우저로 로그인하세요.';

  @override
  String get browserSignInFailed => '브라우저로 로그인하지 못했습니다. 다시 시도해 주세요.';

  @override
  String get signInFinishInBrowser =>
      '브라우저에서 로그인을 완료해 주세요. 완료되면 이 창은 자동으로 닫힙니다.';

  @override
  String get signInBrowserOpenFailed =>
      '브라우저를 열지 못했습니다. 기본 브라우저를 설정한 후 다시 시도해 주세요.';

  @override
  String loginLegalAgreement(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          '로그인하면 <terms>이용약관</terms> 및 <privacy>개인정보처리방침</privacy>에 동의하는 것으로 간주됩니다.',
      'terms': '로그인하면 <terms>이용약관</terms>에 동의하는 것으로 간주됩니다.',
      'other': '로그인하면 <privacy>개인정보처리방침</privacy>에 동의하는 것으로 간주됩니다.',
    });
    return '$_temp0';
  }

  @override
  String continueWithSso(String provider) {
    return '$provider로 계속하기';
  }

  @override
  String get organizationSsoProvider => '소속 기관의 SSO 공급자로 로그인하세요.';

  @override
  String get failedToStartSso => 'SSO를 시작하지 못했습니다';

  @override
  String get ssoCancelled => 'SSO 로그인이 취소되었습니다';

  @override
  String preferSso(String provider) {
    return '$provider를 사용하시겠어요? $provider로 계속 진행하세요.';
  }

  @override
  String get needAccountPrompt => '계정이 없으신가요? ';

  @override
  String get register => '가입하기';

  @override
  String loginHeading(String productName) {
    return '$productName에 로그인';
  }

  @override
  String loginNewAccountPrompt(String productName) {
    return '$productName이(가) 처음이신가요? ';
  }

  @override
  String get loginCreateAccountLink => '계정 만들기';

  @override
  String get orDivider => '또는';

  @override
  String get cancel => '취소';

  @override
  String get ipAuthCheckEmail => '이메일을 확인해 주세요';

  @override
  String ipAuthDescription(String email) {
    return '로그인을 승인하는 링크를 이메일로 보냈습니다. $email 받은 편지함을 열어주세요.';
  }

  @override
  String get ipAuthConnectionLost => '연결 끊김';

  @override
  String get ipAuthConnectionLostDescription =>
      '승인을 기다리는 동안 연결이 끊어졌습니다. 다시 시도해주세요.';

  @override
  String get ipAuthLinkExpired => '로그인 링크가 만료되었습니다';

  @override
  String get ipAuthLinkExpiredDescription => '이 인증 링크가 만료되었습니다. 다시 로그인해주세요.';

  @override
  String get ipAuthResendEmail => '이메일 재전송';

  @override
  String get ipAuthResent => '다시 보냄';

  @override
  String ipAuthResendCountdown(int seconds) {
    return '$seconds초';
  }

  @override
  String get back => '뒤로';

  @override
  String get next => '다음';

  @override
  String get create => '만들기';

  @override
  String get mfaTitle => '2단계 인증';

  @override
  String get mfaChooseMethod => '인증 방법 선택';

  @override
  String get mfaMethodTotp => '인증 앱';

  @override
  String get mfaMethodWebauthn => '보안 키/패스키';

  @override
  String get mfaTotpDescription => '인증 앱의 6자리 코드 또는 백업 코드 중 하나를 입력하세요.';

  @override
  String get mfaCodeLabel => '코드';

  @override
  String get mfaTryAnotherMethod => '다른 방법 시도';

  @override
  String get mfaPasskeyUnavailable =>
      '이 인스턴스의 패스키는 이 앱에서 작동하지 않으며, 회원님의 계정에는 다른 인증 방법이 없습니다. 대신 웹에서 로그인하세요.';

  @override
  String get mfaPasskeyUnavailableOnLinux =>
      '이 앱은 Linux에서 패스키를 사용할 수 없으며, 계정에 다른 인증 수단이 설정되어 있지 않습니다. 다른 기기에서 계정에 인증 앱을 추가한 뒤 해당 코드로 로그인해 주세요.';

  @override
  String get mfaUseSecurityKey => '보안 키/패스키로 시도하기';

  @override
  String get mfaUseBackupCode => '백업 코드 사용';

  @override
  String get mfaUseAuthenticatorCode => '인증 앱 코드 사용';

  @override
  String get accountSelectorTitle => '계정 선택';

  @override
  String get accountSelectorDescription => '계속하려면 계정을 선택하거나 다른 계정을 추가하세요.';

  @override
  String get accountAdd => '계정 추가';

  @override
  String get accountRemoveDescription => '이 계정의 저장된 세션이 제거됩니다.';

  @override
  String accountSignOutTitle(String identifier) {
    return '$identifier에서 로그아웃할까요?';
  }

  @override
  String get accountExpired => '만료됨';

  @override
  String accountSessionExpiredNotice(String name) {
    return '$name의 세션이 만료되었습니다. 다시 로그인하세요.';
  }

  @override
  String get accountManageTitle => '계정 관리';

  @override
  String get accountSwitchFailed => '계정을 전환할 수 없습니다. 다시 시도해 주세요.';

  @override
  String get profileTabMenuSwitchAccounts => '계정 전환';

  @override
  String get profileTabMenuFriends => '친구';

  @override
  String get statusChangeSheetTitle => '상태 설정';

  @override
  String get statusOnlineStatusSection => '온라인 상태';

  @override
  String get statusOnline => '온라인';

  @override
  String get statusIdle => '자리 비움';

  @override
  String get statusDnd => '방해 금지';

  @override
  String get statusInvisible => '오프라인 표시';

  @override
  String get statusOffline => '오프라인';

  @override
  String get statusUntilIChangeIt => '변경할 때까지';

  @override
  String get statusDontClear => '지우지 않음';

  @override
  String get statusFor10Seconds => '10초 동안';

  @override
  String get statusClearAfter10Seconds => '10초';

  @override
  String get statusClearAfter15Minutes => '15분';

  @override
  String get statusClearAfter30Minutes => '30분';

  @override
  String get statusClearAfter1Hour => '1시간';

  @override
  String get statusClearAfter3Hours => '3시간';

  @override
  String get statusClearAfter4Hours => '4시간';

  @override
  String get statusClearAfter8Hours => '8시간';

  @override
  String get statusClearAfter24Hours => '24시간';

  @override
  String get statusClearAfter3Days => '3일';

  @override
  String get statusDndDescription => '데스크톱에서는 알림을 받지 않습니다';

  @override
  String get statusInvisibleDescription => '오프라인으로 표시됩니다';

  @override
  String get customStatusSetTitle => '상태 메시지 설정';

  @override
  String get customStatusCurrentHint => '상태 메시지 설정';

  @override
  String get customStatusClear => '상태 메시지 지우기';

  @override
  String get customStatusPlaceholder => '무슨 일이 일어나고 있나요?';

  @override
  String get customStatusChooseEmoji => '이모티콘 선택';

  @override
  String get customStatusClearAfter => '다음 시간 후 지우기';

  @override
  String get customStatusSave => '저장';

  @override
  String get accountActive => '사용 중인 계정';

  @override
  String get signOut => '로그아웃';

  @override
  String get suspendedTemporaryTitle => '계정이 정지되었습니다.';

  @override
  String get suspendedBannedTitle => '계정 영구 정지';

  @override
  String get suspendedClosedTitle => '계정 폐쇄';

  @override
  String get suspendedWhatHappened => '조치 내용';

  @override
  String get suspendedWhy => '사유';

  @override
  String get suspendedHowWeDecided => '결정 과정';

  @override
  String get suspendedHowToAppeal => '이의 제기 방법';

  @override
  String suspendedNoteFromTeam(String statement) {
    return '팀에서 남긴 메모: $statement';
  }

  @override
  String suspendedDecisionId(String decisionId) {
    return '결정 ID: $decisionId';
  }

  @override
  String suspendedRule(String title) {
    return '규칙: $title';
  }

  @override
  String suspendedAppealNoDeadline(String email) {
    return '저희 결정이 잘못되었다고 생각되면 $email(으)로 사용자 이름을 포함하여 이메일을 보내 주세요.';
  }

  @override
  String suspendedAppealNoEmail(String email, String deadline) {
    return '저희 결정이 잘못되었다고 생각되면 $deadline까지 $email(으)로 이메일을 보내 주세요. 결정 ID와 사용자 이름을 포함해 주세요. 이의 제기는 무료이며, 모든 이의 제기는 담당자가 직접 검토합니다.';
  }

  @override
  String suspendedAppealWithEmail(String email, String deadline) {
    return '저희 결정이 잘못되었다고 생각되면 $deadline까지 $email(으)로 이메일을 보내 주세요. 가능하면 계정에 등록된 이메일 주소로 보내고, 결정 ID를 포함해 주세요. 이의 제기는 무료이며, 모든 이의 제기는 담당자가 직접 검토합니다.';
  }

  @override
  String suspendedDeletionRequest(String email) {
    return '계정과 데이터 삭제를 요청하려면 계정에 등록된 주소로 $email에 이메일을 보내 주세요.';
  }

  @override
  String suspendedDeletionRequestNoEmail(String email) {
    return '계정과 데이터 삭제를 요청하려면 $email(으)로 사용자 이름을 포함하여 이메일을 보내 주세요.';
  }

  @override
  String get suspendedBackToLogin => '로그인으로 돌아가기';

  @override
  String get forgotPasswordTitle => '비밀번호를 잊으셨나요?';

  @override
  String get forgotPasswordDescription => '이메일 주소를 입력하시면 비밀번호 재설정 링크를 보내드립니다.';

  @override
  String get forgotPasswordSubmit => '재설정 링크 보내기';

  @override
  String get forgotPasswordSentTitle => '이메일을 확인해 주세요';

  @override
  String get forgotPasswordSentDescription =>
      '비밀번호 재설정 안내를 이메일로 보내드렸습니다. 받은 편지함을 확인하고 비밀번호를 재설정하려면 링크를 따르세요.';

  @override
  String get forgotPasswordBackToLogin => '로그인으로 돌아가기';

  @override
  String get resetPasswordTitle => '새 비밀번호 설정';

  @override
  String get resetPasswordDescription => '재설정 프로세스를 완료하려면 아래에 새 비밀번호를 입력하세요.';

  @override
  String get resetPasswordNewPassword => '새 비밀번호';

  @override
  String get resetPasswordConfirm => '새 비밀번호 확인';

  @override
  String get resetPasswordSubmit => '비밀번호 재설정';

  @override
  String get resetPasswordMismatch => '비밀번호가 일치하지 않습니다.';

  @override
  String get recoverAccountTitle => '계정 복구';

  @override
  String get recoverAccountDescription =>
      '복구 키트를 받은 복구 키와 사용자 이름을 입력한 다음, 새 비밀번호를 선택하세요.';

  @override
  String get recoverAccountNoKit =>
      '복구 키트가 없으신가요? 이 인스턴스의 관리자에게 비밀번호 재설정 링크를 요청하세요.';

  @override
  String get recoveryKitTitle => '복구 키트';

  @override
  String get recoveryKitCreatedDescription =>
      '비밀번호를 잊으셨다면, 이 복구 키가 계정에 다시 로그인할 수 있는 유일한 방법입니다. 비밀번호 관리자나 인쇄된 복사본처럼 안전한 곳에 보관하세요.';

  @override
  String get recoveryKitReplacedDescription =>
      '기존 복구 키는 더 이상 작동하지 않습니다. 새 복구 키를 안전한 곳에 보관하세요.';

  @override
  String get recoveryKitRecoveredDescription =>
      '비밀번호가 재설정되었습니다. 이전 복구 키는 더 이상 작동하지 않습니다. 새 복구 키를 안전한 곳에 보관하세요.';

  @override
  String get recoveryKitWarning =>
      '이 키를 가진 사람은 누구나 비밀번호를 재설정할 수 있습니다. 절대 공유하지 마세요.';

  @override
  String get recoveryKitKeyLabel => '복구 키';

  @override
  String recoveryKitDocumentTitle(String productName) {
    return '$productName 복구 키트';
  }

  @override
  String get recoveryKitDocumentIntro =>
      '이 페이지를 안전한 곳에 보관하세요. 비밀번호를 잊어버렸을 때 계정에 다시 로그인하는 데 사용할 수 있습니다. 이 복구 키를 가진 사람은 누구나 비밀번호를 재설정할 수 있으므로 절대 공유하지 마세요.';

  @override
  String get recoveryKitInstanceLabel => '인스턴스';

  @override
  String get recoveryKitCreatedAtLabel => '생성됨';

  @override
  String get recoveryKitQrCaption => '스캔하여 복구 페이지를 열고 세부 정보를 미리 입력하세요.';

  @override
  String get recoveryKitStepsTitle => '계정 복구 방법';

  @override
  String recoveryKitStepOpen(String recoverUrl) {
    return '$recoverUrl로 이동하거나 QR 코드를 스캔하세요.';
  }

  @override
  String get recoveryKitStepEnter => '사용자 이름과 복구 키를 입력하세요.';

  @override
  String get recoveryKitStepPassword =>
      '새 비밀번호를 선택하세요. 새 복구 키트를 받게 되며, 이 복구 키트는 더 이상 작동하지 않습니다.';

  @override
  String get recoveryKitBackupCodesTitle => '2단계 인증 백업 코드';

  @override
  String get recoveryKitBackupCodesNote => '각 코드는 인증 앱을 대신하여 한 번 사용할 수 있습니다.';

  @override
  String get recoveryKitBackupCodesFailed => '백업 코드를 불러올 수 없습니다.';

  @override
  String get recoveryKitIncludeBackupCodes => '저장되는 이미지에 2단계 인증 백업 코드 포함';

  @override
  String get recoveryKitCopy => '복사';

  @override
  String get recoveryKitCopied => '복구 키를 복사했습니다';

  @override
  String get recoveryKitSaveImage => '이미지 저장';

  @override
  String get recoveryKitSaved => '복구 키트를 저장했습니다';

  @override
  String get recoveryKitSavedToPhotos => '복구 키트를 사진에 저장했습니다';

  @override
  String get recoveryKitSaveFailed =>
      '복구 키트를 저장할 수 없습니다. 다시 시도하거나 대신 키를 복사하세요.';

  @override
  String get recoveryKitAcknowledge => '복구 키트를 안전한 곳에 보관했어요';

  @override
  String get recoveryKitCreateFailed =>
      '복구 키트를 만들 수 없습니다. 나중에 계정 설정에서 만들 수 있습니다.';

  @override
  String get recoveryKitSectionTitle => '복구 키트';

  @override
  String get recoveryKitSectionDescription => '비밀번호를 잊어버렸을 때 재설정할 수 있습니다.';

  @override
  String get recoveryKitNone => '복구 키트가 아직 없습니다';

  @override
  String recoveryKitCreatedRelative(String time) {
    return '$time에 생성됨';
  }

  @override
  String get recoveryKitCreate => '복구 키트 만들기';

  @override
  String get recoveryKitCreateNew => '새 키트 만들기';

  @override
  String get recoveryKitReplaceTitle => '새 복구 키트를 만드시겠어요?';

  @override
  String get recoveryKitReplaceDescription =>
      '새 복구 키트를 만들면 현재 복구 키트는 작동을 멈춥니다.';

  @override
  String get recoveryKitReminderTitle => '복구 키트 저장';

  @override
  String get recoveryKitReminderBody =>
      '계정에 이메일 주소가 없습니다. 비밀번호를 잊으셨을 경우, 복구 키트가 유일한 복구 방법입니다. 1분이면 충분합니다.';

  @override
  String get registerUsernameSignInHint =>
      '이 사용자 이름으로 로그인합니다. 기억하기 쉬운 이름으로 선택하세요.';

  @override
  String get registerUsernameTaken => '이 사용자 이름은 이미 사용 중입니다';

  @override
  String get registerUsernameAvailable => '이 사용자 이름은 사용할 수 있습니다';

  @override
  String get claimAccountUsernameDescription =>
      '사용자 이름과 비밀번호를 선택하여 계정을 등록하세요. 이 정보로 로그인하므로 기억하기 쉬운 것으로 선택하세요.';

  @override
  String get unclaimedAccountDescriptionUsername =>
      '계정을 아직 등록하지 않으셨습니다. 사용자 이름과 비밀번호가 없으면 다른 기기에서 로그인할 수 없으며 계정에 액세스하지 못할 수 있습니다. 지금 계정을 등록하여 안전하게 보호하세요.';

  @override
  String get registerTitle => '계정 만들기';

  @override
  String get registerDisplayName => '표시 이름 (선택 사항)';

  @override
  String get registerDisplayNameHint => '뭐라고 불러드릴까요?';

  @override
  String get registerUsername => '사용자 이름 (선택 사항)';

  @override
  String get registerUsernameHint => '비워두시면 임의의 사용자 이름이 생성됩니다';

  @override
  String get registerUsernameTagHint => '고유성을 보장하기 위해 4자리 태그가 자동으로 추가됩니다';

  @override
  String get registerDateOfBirth => '생년월일';

  @override
  String get registerDateOfBirthDone => '완료';

  @override
  String get registerDateOfBirthNotSet => '설정 안 됨';

  @override
  String get registerMonth => '월';

  @override
  String get registerDay => '일';

  @override
  String get registerYear => '년';

  @override
  String registerConsentLinks(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both': '<terms>이용약관</terms> 및 <privacy>개인정보처리방침</privacy>에 동의합니다',
      'terms': '<terms>이용약관</terms>에 동의합니다',
      'other': '<privacy>개인정보처리방침</privacy>에 동의합니다',
    });
    return '$_temp0';
  }

  @override
  String get registerConsentBuiltInRules =>
      '이 인스턴스는 불쾌한 콘텐츠나 악의적인 사용자를 용납하지 않으며, 관리자가 이 규칙을 위반하는 콘텐츠와 계정을 삭제할 수 있다는 데 동의합니다.';

  @override
  String get registerConfirmPassword => '비밀번호 확인';

  @override
  String get registerSubmit => '계정 만들기';

  @override
  String get registerHaveAccount => '이미 계정이 있으신가요? ';

  @override
  String get registerPendingApproval =>
      '계정 요청이 승인 대기 중입니다. 관리자가 승인한 후 로그인할 수 있습니다.';

  @override
  String get registerClosed =>
      '현재 가입이 닫혀 있습니다. 계정을 만들려면 관리자가 제공한 가입 링크를 사용하세요.';

  @override
  String get passkeyNoCredentials => '이 앱에 대한 패스키가 없습니다. 대신 이메일과 비밀번호로 로그인하세요.';

  @override
  String get passkeyNoCredentialsForAccount =>
      '이 기기에는 이 계정의 패스키가 없습니다. 패스키를 저장한 기기나 비밀번호 관리자를 사용하세요.';

  @override
  String get passkeyDeviceNotSupported => '이 기기에서는 패스키를 지원하지 않습니다.';

  @override
  String get passkeyDomainNotAssociated =>
      '이 앱에 대한 패스키가 구성되지 않았습니다. 대신 이메일과 비밀번호로 로그인하세요.';

  @override
  String get passkeyTimeout => '패스키 인증 시간이 초과되었습니다. 다시 시도해주세요.';

  @override
  String get passkeyFailed => 'Passkey 인증에 실패했습니다. 다시 시도해 주세요.';

  @override
  String get errorUnableToCreateAccount => '계정을 만들 수 없습니다. 다시 시도해 주세요.';

  @override
  String get errorUnableToSignIn => '지금 로그인할 수 없습니다. 다시 시도해 주세요.';

  @override
  String get errorServiceUnavailable =>
      '이 인스턴스를 일시적으로 사용할 수 없습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get errorInvalidEmailOrPassword => '잘못된 이메일 또는 비밀번호입니다.';

  @override
  String get errorInvalidUsernameOrPassword => '사용자 이름 또는 비밀번호가 올바르지 않습니다.';

  @override
  String get errorUnableToSendResetLink => '재설정 링크를 보낼 수 없습니다. 다시 시도해 주세요.';

  @override
  String get errorUnableToResetPassword => '비밀번호를 재설정할 수 없습니다. 다시 시도해 주세요.';

  @override
  String get embedInviteJoin => '커뮤니티 참여하기';

  @override
  String get embedInviteGoTo => '커뮤니티로 이동';

  @override
  String embedInviteOnline(String count) {
    return '$count명 온라인';
  }

  @override
  String embedInviteMembers(int count, String formattedCount) {
    return '$formattedCount명 멤버';
  }

  @override
  String get embedInviteUnknownTitle => '알 수 없는 초대';

  @override
  String get embedInviteUnknownSubtitle => '새로운 초대 링크를 요청해 보세요.';

  @override
  String get embedInviteUnavailable => '초대를 사용할 수 없음';

  @override
  String get embedInviteJoinGroup => '그룹 참여';

  @override
  String get embedInviteAlreadyJoined => '이미 참여함';

  @override
  String get embedInviteDisabled => '초대 비활성화됨';

  @override
  String get embedInvitePaused => '이 커뮤니티의 초대 기능이 일시 중지되었습니다.';

  @override
  String embedInvitePausedRaid(String productName) {
    return '$productName에서 잠재적인 레이드를 감지했습니다. 현재 새 사용자는 참여할 수 없습니다.';
  }

  @override
  String get inviteAcceptInvitesPausedTryAgain =>
      '커뮤니티에서 초대를 일시 중지했습니다. 나중에 다시 시도해 주세요.';

  @override
  String inviteAcceptRaidInvitesPaused(String productName) {
    return '$productName에서 이 커뮤니티에 잠재적인 레이드를 감지했습니다. 초대가 일시 중지되어 지금은 새 사용자가 참여할 수 없습니다.';
  }

  @override
  String get inviteAcceptTitle => '다음 커뮤니티에 초대되었습니다';

  @override
  String get inviteAcceptJoinButton => '커뮤니티 참여하기';

  @override
  String get inviteAcceptGoToButton => '커뮤니티로 이동';

  @override
  String get inviteAcceptInvitesPaused => '초대 일시 중지됨';

  @override
  String get inviteAcceptNotFoundTitle => '초대 유효하지 않음';

  @override
  String get inviteAcceptNotFoundDescription => '이 초대는 만료되었거나 유효하지 않을 수 있습니다.';

  @override
  String get invalidDeepLinkTitle => '링크를 열 수 없습니다';

  @override
  String get invalidDeepLinkDescription =>
      '이 링크가 잘못되었거나, 웹에서만 사용할 수 있거나, 액세스 권한이 없을 수 있습니다. 링크를 확인하고 다시 시도해 보세요.';

  @override
  String get invalidDeepLinkGoHomeButton => '홈으로 이동';

  @override
  String get inviteAcceptJoinGroupButton => '그룹 참여';

  @override
  String inviteAcceptGroupDmDescription(String inviterName) {
    return '$inviterName님이 그룹 DM에 초대했습니다.';
  }

  @override
  String get inviteAcceptSomeone => '누군가';

  @override
  String get mentionUnknownChannel => '알-수-없는-채널';

  @override
  String get channelAccessDeniedTitle => '채널 접근이 거부되었습니다';

  @override
  String get channelAccessDeniedDescription => '이 메시지가 전송된 채널에 접근할 수 없습니다.';

  @override
  String get messageJumpLinkNoAccess => '액세스 권한 없음';

  @override
  String get okay => '확인';

  @override
  String get embedThemeTitle => '공유된 테마';

  @override
  String get embedThemeWebOnly => '테마는 웹 또는 데스크톱에서만 가져올 수 있습니다.';

  @override
  String embedGiftVisionaryLifetime(String productName) {
    return '평생 $productName 비저너리';
  }

  @override
  String embedGiftDurationDays(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$productName $count일',
      one: '$productName 1일',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationWeeks(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$productName $count주',
      one: '$productName 1주',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationMonths(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$productName $count개월',
      one: '$productName 1개월',
    );
    return '$_temp0';
  }

  @override
  String embedGiftDurationYears(int count, String productName) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$productName $count년',
      one: '$productName 1년',
    );
    return '$_temp0';
  }

  @override
  String embedGiftFrom(String creatorTag) {
    return '$creatorTag님으로부터';
  }

  @override
  String get embedGiftClaimHelp => '선물을 받으려면 클릭하세요!';

  @override
  String get embedGiftAlreadyRedeemed => '이미 사용됨';

  @override
  String get embedGiftClaimAccountHelp => '선물을 받으려면 계정을 등록하세요.';

  @override
  String get embedGiftClaim => '선물 받기';

  @override
  String get embedGiftClaimAccount => '선물 받으려면 계정을 등록하세요';

  @override
  String get embedGiftUnknownTitle => '알 수 없는 선물';

  @override
  String get embedGiftUnknownSubtitle => '선물 코드가 유효하지 않거나 이미 사용되었습니다.';

  @override
  String giftAcceptClaimSubscription(String productName) {
    return '$productName 구독을 활성화하려면 선물을 받으세요!';
  }

  @override
  String get giftAcceptAlreadyClaimed => '이미 받은 선물입니다.';

  @override
  String get giftAcceptLifetimeNotInApp =>
      '이 선물은 iOS 앱에서 받을 수 없습니다. 데스크톱 앱에서 받을 수 있습니다.';

  @override
  String get giftAcceptMaybeLater => '나중에';

  @override
  String get giftRedeemedToast => '선물 사용 완료!';

  @override
  String get giftRedeemInvalidTitle => '유효하지 않은 선물 코드';

  @override
  String get giftRedeemInvalidMessage => '코드가 유효하지 않거나 이미 사용되었습니다.';

  @override
  String get giftRedeemAlreadyRedeemedTitle => '선물이 이미 사용되었습니다';

  @override
  String get giftRedeemAlreadyRedeemedMessage => '이미 사용된 코드입니다.';

  @override
  String get giftRedeemNotFoundTitle => '선물을 찾을 수 없음';

  @override
  String get giftRedeemNotFoundMessage => '이 코드는 존재하지 않습니다.';

  @override
  String get giftRedeemFailedTitle => '선물 등록에 실패했습니다';

  @override
  String get giftRedeemFailedMessage => '선물을 사용할 수 없습니다. 다시 시도해 주세요.';

  @override
  String get giftVisionaryCannotRedeemTitle => '이 선물은 사용할 수 없어요';

  @override
  String get giftVisionaryCannotRedeemMessage =>
      'Visionary 계정은 Plutonium 선물을 사용할 수 없습니다. 대신 친구에게 공유할 링크를 복사하세요.';

  @override
  String get giftCopyLink => '선물 링크 복사';

  @override
  String get privacySettings => '개인 정보 보호 설정';

  @override
  String get privacyDirectMessages => 'DM';

  @override
  String get privacyDirectMessagesDescription =>
      '이 커뮤니티의 다른 멤버로부터 직접 메시지를 허용합니다.';

  @override
  String get privacyBotDirectMessages => '봇 DM';

  @override
  String get privacyBotDirectMessagesDescription =>
      '이 커뮤니티의 봇이 보낸 직접 메시지를 받습니다.';

  @override
  String get privacyMutualDmsDisabled =>
      '커뮤니티 관리자가 이 커뮤니티에서 상호 멤버로부터의 직접 메시지 수신을 비활성화했습니다.';

  @override
  String get communityDebug => '커뮤니티 디버그';

  @override
  String get copiedToClipboard => '클립보드에 복사됨';

  @override
  String get notificationSettings => '알림 설정';

  @override
  String notificationMuteGuild(String guildName) {
    return '$guildName 알림 끄기';
  }

  @override
  String get notificationMuteDescription =>
      '커뮤니티를 음소거하면 멘션되지 않는 한 읽지 않은 표시와 알림이 표시되지 않습니다.';

  @override
  String get notificationCommunitySettings => '커뮤니티 알림 설정';

  @override
  String get notificationAllMessages => '모든 메시지';

  @override
  String get notificationOnlyMentions => '멘션만';

  @override
  String get notificationNothing => '없음';

  @override
  String get notificationSuppressEveryone => '@everyone 및 @here 억제';

  @override
  String get notificationSuppressRoles => '모든 역할 멘션 @무시';

  @override
  String get notificationMobilePush => '모바일 푸시 알림';

  @override
  String get notificationOverrides => '개별 알림 설정';

  @override
  String get notificationSelectChannel => '채널 또는 카테고리 선택';

  @override
  String get notificationOnlyAtMentions => '멘션 시에만 @';

  @override
  String get notificationMuteChannel => '채널 알림 끄기';

  @override
  String get notificationUnmuteChannel => '채널 알림 켜기';

  @override
  String get notificationUseCategoryDefault => '카테고리 기본값 사용';

  @override
  String get notificationUseCommunityDefault => '커뮤니티 기본값 사용';

  @override
  String get notificationNoCategory => '카테고리 없음';

  @override
  String get dmMarkAsRead => '읽음으로 표시';

  @override
  String get dmMuteConversation => 'DM 알림 끄기';

  @override
  String get dmUnmuteConversation => 'DM 알림 켜기';

  @override
  String get dmPinDm => 'DM 고정';

  @override
  String get dmUnpinDm => 'DM 고정 해제';

  @override
  String get dmAlwaysShowInSidebar => '항상 사이드바에 표시';

  @override
  String get dmRemoveFromAlwaysShown => '항상 표시에서 제거';

  @override
  String get dmCloseDm => 'DM 닫기';

  @override
  String get dmCloseDmConfirmTitle => 'DM 닫기';

  @override
  String dmCloseDmConfirmDescription(String username) {
    return '$username님과의 DM을 정말 닫으시겠어요? 나중에 언제든지 다시 열 수 있습니다.';
  }

  @override
  String get dmDeleteMyMessagesTitle => '이 대화에서 내 메시지를 삭제할까요?';

  @override
  String get dmDeleteMyMessagesDescription =>
      '이 대화에서 회원님이 보낸 모든 메시지가 영구적으로 삭제됩니다. 이 작업은 되돌릴 수 없습니다.';

  @override
  String get dmCopyChannelId => '채널 ID 복사';

  @override
  String get dmChannelIdCopied => '채널 ID 복사됨';

  @override
  String get dmCopyUserId => '사용자 ID 복사';

  @override
  String get dmUserIdCopied => '사용자 ID 복사됨';

  @override
  String get dmViewProfile => '프로필 보기';

  @override
  String get dmVoiceCall => '음성 통화 시작';

  @override
  String get incomingVoiceCallTitle => '수신 음성 통화';

  @override
  String get incomingVoiceCallSubtitle => '음성 통화';

  @override
  String get incomingVoiceCallAccept => '수락';

  @override
  String get incomingVoiceCallDecline => '거절';

  @override
  String get incomingVoiceCallLabel => '수신 전화';

  @override
  String get incomingVoiceCallNotificationChannel => '수신 통화';

  @override
  String get missedVoiceCallNotificationChannel => '부재중 통화';

  @override
  String get incomingVoiceCallIgnore => '무시';

  @override
  String get directVoiceCallNotEligible =>
      '지금은 이 통화를 시작할 수 없습니다. 잠시 후 다시 시도하세요.';

  @override
  String get voiceJoinCallFailed => '이 통화에 연결할 수 없습니다. 연결 상태를 확인하고 다시 시도하세요.';

  @override
  String get voiceJoinIncomingCallFailed =>
      '이 통화에 참여할 수 없습니다. 연결 상태를 확인하고 다시 시도하세요.';

  @override
  String get incomingVoiceRingingUpdateFailed =>
      '서버에서 이 통화 업데이트에 실패했습니다. 연결 상태를 확인하고 다시 시도하세요.';

  @override
  String get dmAddNote => '메모 추가';

  @override
  String get dmEditGroup => '그룹 편집';

  @override
  String get dmInviteToCommunity => '커뮤니티에 초대';

  @override
  String get dmBlock => '차단';

  @override
  String get dmLeaveGroup => '그룹 나가기';

  @override
  String dmInviteSentFor(String communityName) {
    return '$communityName 참여 초대를 보냈습니다';
  }

  @override
  String get dmInviteSendFailed => '초대를 보낼 수 없습니다. 다시 시도해 주세요.';

  @override
  String dmGroupMemberCount(int count) {
    return '$count명';
  }

  @override
  String get dmMuteFor15Min => '15분 동안';

  @override
  String get dmMuteFor30Min => '30분 동안';

  @override
  String get dmMuteFor1Hour => '1시간 동안';

  @override
  String get dmMuteFor3Hours => '3시간 동안';

  @override
  String get dmMuteFor4Hours => '4시간 동안';

  @override
  String get dmMuteFor8Hours => '8시간 동안';

  @override
  String get dmMuteFor24Hours => '24시간 동안';

  @override
  String get dmMuteFor3Days => '3일 동안';

  @override
  String get dmMuteForever => '다시 켤 때까지';

  @override
  String get dmPinGroupDm => '그룹 DM 고정';

  @override
  String get dmUnpinGroupDm => '그룹 DM 고정 해제';

  @override
  String get dmUnnamedGroup => '이름 없는 그룹';

  @override
  String dmOwnersGroup(String resolvedName) {
    return '$resolvedName님의 그룹';
  }

  @override
  String get dmFavoriteDm => 'DM 즐겨찾기';

  @override
  String get dmUnfavoriteDm => 'DM 즐겨찾기 해제';

  @override
  String get dmFavoriteGroupDm => '그룹 DM 즐겨찾기';

  @override
  String get dmUnfavoriteGroupDm => '그룹 DM 즐겨찾기 해제';

  @override
  String get dmChangeFriendNickname => '친구 닉네임 변경';

  @override
  String get dmRemoveFriend => '친구 삭제';

  @override
  String get dmAddFriend => '친구 추가';

  @override
  String get dmAcceptFriendRequest => '친구 요청 수락';

  @override
  String get dmIgnoreFriendRequest => '친구 요청 무시하기';

  @override
  String get dmFriendRequestSent => '친구 요청 보냄';

  @override
  String get dmUnblock => '차단 해제';

  @override
  String get dmDebugUser => '사용자 디버그';

  @override
  String get dmDebugChannel => '채널 디버그';

  @override
  String get dmDebugCategory => '카테고리 디버그';

  @override
  String get dmPinned => '고정된 DM';

  @override
  String get dmUnpinned => '고정 해제된 DM';

  @override
  String get dmMuted => 'DM 음소거됨';

  @override
  String get dmUnmuted => 'DM 음소거 해제됨';

  @override
  String get dmRemoveFriendConfirmTitle => '친구 삭제';

  @override
  String dmRemoveFriendConfirmDescription(String username) {
    return '$username님을 친구에서 삭제하시겠어요?';
  }

  @override
  String get dmBlockConfirmTitle => '사용자 차단';

  @override
  String dmBlockConfirmDescription(String username) {
    return '$username님을 차단하시겠어요? 이 사용자는 메시지를 보내거나 친구 요청을 보낼 수 없습니다.';
  }

  @override
  String get dmFriendRequestSentToast => '친구 요청 보냄';

  @override
  String get dmAddFriends => '친구 추가';

  @override
  String get addFriendSheetTitle => '친구 추가';

  @override
  String get addFriendUsernameLabel => '친구의 사용자 이름';

  @override
  String get addFriendSendRequest => '요청 보내기';

  @override
  String get addFriendNoUserFound => '해당 사용자 이름으로 찾을 수 있는 사용자가 없습니다.';

  @override
  String get addFriendInvalidUsername => '유효한 사용자 이름(사용자이름#0000)을 입력하세요.';

  @override
  String get addFriendOutgoingSuccess => '친구 요청 보냄';

  @override
  String get addFriendClaimTitle => '계정 등록하기';

  @override
  String get addFriendClaimDescription => '친구 요청을 보내려면 계정을 등록하세요.';

  @override
  String get addFriendVerifyTitle => '이메일 주소 인증';

  @override
  String get addFriendVerifyDescription => '친구 요청을 보내려면 먼저 이메일 주소를 인증해야 합니다.';

  @override
  String get addFriendVerifyEmail => '이메일 인증';

  @override
  String addFriendIncomingRequests(int count) {
    return '받은 친구 요청 ($count)';
  }

  @override
  String addFriendOutgoingRequests(int count) {
    return '보낸 친구 요청 ($count)';
  }

  @override
  String get addFriendIncomingStatus => '받은 친구 요청';

  @override
  String get addFriendOutgoingStatus => '친구 요청 보냄';

  @override
  String get addFriendViewProfile => '프로필 보기';

  @override
  String get addFriendAccept => '수락';

  @override
  String get addFriendIgnore => '무시';

  @override
  String get addFriendAcceptTitle => '친구 요청 수락';

  @override
  String get addFriendIgnoreTitle => '친구 요청 무시하기';

  @override
  String addFriendAcceptConfirmDescription(String userName) {
    return '$userName님의 친구 요청을 수락하시겠어요?';
  }

  @override
  String addFriendIgnoreConfirmDescription(String displayName) {
    return '$displayName님의 친구 요청을 무시하시겠어요?';
  }

  @override
  String get addFriendCancelRequest => '요청 취소';

  @override
  String get addFriendCancelRequestFailed => '친구 요청을 취소할 수 없습니다. 다시 시도해 주세요.';

  @override
  String get addFriendNotAcceptingRequests => '이 사용자는 지금 친구 요청을 받지 않습니다.';

  @override
  String get addFriendUnblockFirst => '친구 요청을 보내려면 먼저 차단을 해제하세요.';

  @override
  String get addFriendCannotSendToSelf => '자신에게 친구 요청을 보낼 수 없습니다.';

  @override
  String get addFriendAlreadyFriends => '이미 친구인 사용자입니다.';

  @override
  String get addFriendClaimToSend => '친구 요청을 보내려면 가입을 완료하세요.';

  @override
  String get addFriendVerifyToSend => '친구 요청을 보내려면 먼저 이메일을 인증하세요.';

  @override
  String get addFriendFriendsListFull =>
      '친구 목록이 가득 찼거나 상대방의 친구 목록이 가득 찼습니다. 친구를 삭제하고 다시 시도해 주세요.';

  @override
  String get addFriendSendFailedTitle => '친구 요청을 보낼 수 없습니다';

  @override
  String get addFriendSendFailedMessage => '친구 요청을 보낼 수 없습니다. 다시 시도해 주세요.';

  @override
  String get userTagBot => '봇';

  @override
  String get userTagSystem => '시스템';

  @override
  String get userTagOp => 'OP';

  @override
  String get emojiSearchPlaceholder => '원하는 이모티콘을 찾아보세요';

  @override
  String get emojiSearchEmpty => '검색어와 일치하는 이모티콘이 없습니다.';

  @override
  String get emojiAutocompleteDefaultLabel => '기본 이모티콘';

  @override
  String get messageEmojiTooltipHint => '클릭하여 자세히 보기';

  @override
  String emojiInfoDefaultDescription(String productName) {
    return '이모티콘은 $productName의 기본 이모티콘입니다.';
  }

  @override
  String get emojiInfoCustomGuildDescription =>
      '이 이모지는 이 커뮤니티에서 가져온 것입니다. 어디서든 사용할 수 있습니다.';

  @override
  String get emojiInfoCustomUnknownDescription => '커뮤니티의 맞춤 이모티콘입니다.';

  @override
  String get emojiInfoCustomInviteRequiredDescription =>
      '이모티콘은 커뮤니티에서 만든 이모티콘입니다. 이모티콘을 사용하려면 작성자에게 초대를 요청하세요.';

  @override
  String get emojiInfoFromHeader => '이 이모지는 다음 커뮤니티에서 가져왔습니다.';

  @override
  String get emojiInfoDiscoverableCommunity => '둘러보기에 등록됨';

  @override
  String get emojiInfoPrivateCommunity => '비공개 커뮤니티';

  @override
  String get emojiInfoVerifiedCommunity => '인증된 커뮤니티';

  @override
  String get emojiInfoAddToFavorites => '즐겨찾기에 추가';

  @override
  String get emojiInfoRemoveFromFavorites => '즐겨찾기에서 삭제';

  @override
  String get emojiFrequentlyUsed => '자주 사용함';

  @override
  String get emojiTabGifs => 'GIF';

  @override
  String get emojiTabMedia => '미디어';

  @override
  String get emojiTabStickers => '스티커';

  @override
  String get emojiTabEmojis => '이모티콘';

  @override
  String get gifPickerSearch => 'GIF 검색';

  @override
  String get gifPickerSearchKlipy => 'Klipy 검색';

  @override
  String get gifPickerSearchTenor => 'Tenor 검색';

  @override
  String get gifPickerFavorites => '즐겨찾기';

  @override
  String get gifPickerFavoritesEmptyTitle => '아직 즐겨찾는 GIF가 없습니다';

  @override
  String get gifPickerFavoritesEmptyDescription => 'GIF에 별표를 표시하면 여기에 표시됩니다.';

  @override
  String get gifPickerTrending => '인기 GIF';

  @override
  String get gifPickerNoResultsTitle => '검색 결과 없음';

  @override
  String get gifPickerNoResultsDescription => '다른 검색어를 입력해 보세요';

  @override
  String get gifPickerLoadFailedTitle => 'GIF를 불러올 수 없습니다.';

  @override
  String get gifPickerLoadFailedBody => '연결 상태를 확인하고 다시 시도해 주세요.';

  @override
  String get emojiCategoryPeople => '사람';

  @override
  String get emojiCategoryNature => '자연';

  @override
  String get emojiCategoryFood => '음식 및 음료';

  @override
  String get emojiCategoryActivity => '활동';

  @override
  String get emojiCategoryTravel => '여행 및 장소';

  @override
  String get emojiCategoryObjects => '사물';

  @override
  String get emojiCategorySymbols => '기호';

  @override
  String get emojiCategoryFlags => '국기';

  @override
  String emojiPlutoniumUpsellText(String emojiCount, String communityCount) {
    return 'Plutonium으로 $communityCount개의 커뮤니티에서 $emojiCount개를 잠금 해제하세요.';
  }

  @override
  String get emojiPlutoniumUpsellDismiss => '다시 보지 않기';

  @override
  String emojiPlutoniumUpsellCustomEmoji(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '맞춤 이모티콘 $count개',
      one: '맞춤 이모티콘 1개',
    );
    return '$_temp0';
  }

  @override
  String emojiPlutoniumUpsellCommunity(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '커뮤니티 $count개',
      one: '커뮤니티 1개',
    );
    return '$_temp0';
  }

  @override
  String get stickerPickerSearchHint => '원하는 스티커를 찾아보세요';

  @override
  String get stickerPickerEmptyNoCommunitiesTitle => '사용할 수 있는 스티커 없음';

  @override
  String get stickerPickerEmptyNoCommunitiesBody =>
      '스티커가 있는 커뮤니티에 참여하면 여기에서 사용할 수 있습니다.';

  @override
  String get stickerPickerEmptyHereTitle => '사용할 수 있는 스티커 없음';

  @override
  String get stickerPickerEmptyHereBody => '이 대화에서 사용할 수 있는 스티커가 없습니다.';

  @override
  String get stickerPickerNoResultsTitle => '스티커를 찾을 수 없습니다';

  @override
  String get stickerPickerNoResultsBody => '다른 검색어를 사용해 보세요.';

  @override
  String stickerPlutoniumUpsellText(
    String stickerCount,
    String communityCount,
  ) {
    return 'Plutonium으로 $communityCount의 $stickerCount를 사용해 보세요.';
  }

  @override
  String stickerPlutoniumUpsellStickerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '스티커 $count개',
      one: '스티커 1개',
    );
    return '$_temp0';
  }

  @override
  String get externalLinkWarningTitle => '외부 링크 경고';

  @override
  String externalLinkWarningLeaving(String productName) {
    return '$productName을(를) 떠나려고 합니다';
  }

  @override
  String get externalLinkWarningDescription => '외부 링크는 위험할 수 있습니다. 주의하세요.';

  @override
  String get externalLinkWarningDestinationUrl => '대상 URL:';

  @override
  String get externalLinksSectionTitle => '외부 링크';

  @override
  String get externalLinksSectionDescription => '외부 링크 경고 처리 방식을 설정하세요.';

  @override
  String get externalLinkWarningTrustPrefix => '항상 신뢰 ';

  @override
  String get externalLinkWarningTrustSuffix => ' — 다음부터 이 경고 건너뛰기';

  @override
  String get externalLinkVisitSite => '사이트 방문';

  @override
  String get externalLinkTrustAllLabel => '모든 외부 링크 신뢰하기';

  @override
  String get externalLinkStripTrackingLabel => 'URL에서 추적 매개변수 제거';

  @override
  String get externalLinkStripTrackingDescription =>
      '보내는 메시지의 URL에서 추적 매개변수(예: utm_source, fbclid, gclid)를 자동으로 제거합니다. 링크가 다른 사람에게 도달하기 전에 정리됩니다.';

  @override
  String get externalLinkTrustAllConfirmTitle => '모든 외부 링크를 신뢰하시겠어요?';

  @override
  String get externalLinkTrustAllConfirmDescription =>
      '모든 외부 링크를 신뢰하고 모든 도메인에 대한 경고를 건너뜁니다. 기존 신뢰 도메인은 교체됩니다. 보안 수준이 낮아집니다.';

  @override
  String get externalLinkTrustAllConfirmAction => '모두 신뢰';

  @override
  String get externalLinkStopTrustingAllTitle => '모든 링크 신뢰를 중단할까요?';

  @override
  String get externalLinkStopTrustingAllDescription =>
      '외부 링크 경고가 다시 표시됩니다. 신뢰하는 도메인은 개별적으로 추가해야 합니다.';

  @override
  String get externalLinkStopTrustingAllAction => '모두 신뢰 비활성화';

  @override
  String get externalLinkTrustedAllDescription =>
      '모든 외부 링크는 신뢰할 수 있습니다. 경고가 표시되지 않습니다.';

  @override
  String externalLinkTrustedDomainsDescription(int count) {
    return '$count개의 신뢰하는 도메인이 있습니다. 외부 링크를 방문할 때 확인란을 선택하여 더 추가하세요.';
  }

  @override
  String get externalLinkTrustAllDisabledDescription =>
      '활성화하면 외부 링크 경고가 표시되지 않습니다. 보안 수준이 낮아집니다.';

  @override
  String get imageFileTooLarge => '이미지 파일이 너무 큽니다. 10MB 미만의 파일을 선택하세요.';

  @override
  String get animatedAvatarsRequirePlutonium => '애니메이션 아바타에는 Plutonium이 필요합니다.';

  @override
  String get animatedBannersRequirePlutonium => '애니메이션 배너에는 Plutonium이 필요합니다.';

  @override
  String get animatedAvifNotSupported => '애니메이션 AVIF 지원 안 함';

  @override
  String get animatedAvifNotSupportedBody =>
      '애니메이션 AVIF 파일 자르기 및 회전은 아직 지원되지 않습니다. 계속 진행하면 원본 형식으로 업로드됩니다.';

  @override
  String get uploadAsIs => '있는 그대로 업로드';

  @override
  String get croppingAnimatedNotSupported =>
      '애니메이션 이미지 자르기는 아직 지원되지 않습니다. 원본 업로드가 사용됩니다.';

  @override
  String get cropAvatar => '아바타 자르기';

  @override
  String get cropBanner => '배너 자르기';

  @override
  String get skip => '건너뛰기';

  @override
  String get crop => '자르기';

  @override
  String get cropTouchHint => '두 손가락으로 확대/축소하고, 드래그하여 위치를 조정하세요';

  @override
  String get cropMouseHint => '모서리를 드래그하여 크기를 조절하고, 안쪽을 드래그하여 이동하세요';

  @override
  String get changeYourFluxerTag => '사용자 이름 변경';

  @override
  String get fluxerTagDescriptionBase =>
      '사용자 이름은 문자(a-z, A-Z), 숫자(0-9), 밑줄만 포함할 수 있습니다. 사용자 이름은 대소문자를 구분하지 않습니다.';

  @override
  String get fluxerTagDescriptionVisionary =>
      '사용자 이름에는 문자(a-z, A-Z), 숫자(0-9) 및 밑줄만 포함될 수 있습니다. 사용자 이름은 대소문자를 구분하지 않습니다. #0000부터 #9999까지 사용 가능한 4자리 태그를 선택할 수 있습니다.';

  @override
  String get fluxerTagDescriptionPremium =>
      '사용자 이름에는 문자(a-z, A-Z), 숫자(0-9) 및 밑줄만 포함될 수 있습니다. 사용자 이름은 대소문자를 구분하지 않습니다. #0001부터 #9999까지 사용 가능한 4자리 태그를 선택할 수 있습니다.';

  @override
  String validationLengthRange(int min, int max) {
    return '$min자에서 $max자 사이';
  }

  @override
  String get validationAllowedChars => '문자(a-z, A-Z), 숫자(0-9), 밑줄(_)만 사용 가능';

  @override
  String get fluxerTagAlreadyTaken => '이미 사용 중인 사용자 이름입니다';

  @override
  String fluxerTagAlreadyTakenBody(String username, String discriminator) {
    return '$username#$discriminator 사용자 이름 이미 사용 중입니다. 계속하면 자동으로 디스커리미네이터가 다시 롤링됩니다.';
  }

  @override
  String get customTagIsTemporary => '사용자 지정 태그는 임시입니다.';

  @override
  String customTagTemporaryBodyWithDate(String date) {
    return '사용자 지정 4자리 태그는 Plutonium 구독이 활성 상태인 동안에만 사용할 수 있습니다. 구독이 $date에 만료되면 3일의 유예 기간 후 태그가 무작위로 할당된 숫자로 되돌아갑니다.';
  }

  @override
  String get customTagTemporaryBody =>
      '사용자 지정 4자리 태그는 Plutonium 구독이 활성 상태인 동안에만 사용할 수 있습니다. 구독이 만료되면 3일의 유예 기간 후 태그가 무작위로 할당된 숫자로 되돌아갑니다.';

  @override
  String get iUnderstandContinue => '알겠습니다, 계속';

  @override
  String get premiumWarningPendingDiscriminator =>
      '이 사용자 이름 저장하면 Plutonium 구독이 종료될 때 사용자 지정 4자리 태그가 무작위 숫자로 되돌아갑니다. 구독이 갱신되지 않으면 태그가 변경되기 전에 3일의 유예 기간이 있습니다.';

  @override
  String premiumWarningActiveDiscriminator(String discriminator) {
    return '사용자 지정 4자리 태그(#$discriminator)는 Plutonium 구독이 활성 상태인 동안 활성입니다. 구독이 종료되거나 3일의 유예 기간 후 갱신되지 않으면 태그가 무작위 숫자로 되돌아갑니다.';
  }

  @override
  String get premiumUpsellCustomizeTag =>
      '사용자 지정 4자리 태그를 사용자 지정하거나 사용자 이름을 변경할 때 유지하세요.';

  @override
  String get fluxerTagUpdated => '사용자 이름 업데이트됨';

  @override
  String get fluxerTagUpdateFailed => '사용자 이름 업데이트에 실패했습니다. 다시 시도하세요.';

  @override
  String get continueAction => '계속';

  @override
  String get profileCustomizationTitle => '프로필 맞춤 설정';

  @override
  String get profileCustomizationDescription => '프로필 모양을 편집하고 실시간 미리보기를 확인하세요';

  @override
  String get usernameLabel => '사용자 이름';

  @override
  String get claimAccountToChangeFluxerTag => '계정을 등록해야 사용자 이름을 변경할 수 있습니다';

  @override
  String get changeFluxerTag => '사용자 이름 변경';

  @override
  String customizeTagWithPlutoniumTooltip(String discriminator) {
    return 'Plutonium으로 4자리 태그(#$discriminator)를 원하는 대로 꾸며보세요';
  }

  @override
  String get changeUsernameAndTagHint => '사용자 이름 및 4자리 태그 변경';

  @override
  String customTagSubscriptionWarning(String discriminator) {
    return '맞춤 태그(#$discriminator)는 Plutonium 구독에 연결되어 있으며, 만료 시 무작위 태그로 돌아갑니다.';
  }

  @override
  String get displayNameLabel => '표시 이름';

  @override
  String get pronounsLabel => '대명사';

  @override
  String get avatarLabel => '아바타';

  @override
  String get changeAvatar => '프로필 사진 변경';

  @override
  String get removeAvatar => '아바타 삭제';

  @override
  String get avatarDescription =>
      'PNG, JPEG, WebP, GIF. 최대 10MB. 권장: 512×512px';

  @override
  String get bannerLabel => '배너';

  @override
  String get changeBanner => '배너 변경';

  @override
  String get removeBanner => '배너 삭제';

  @override
  String get bannerDescription =>
      'PNG, JPEG, WebP, GIF. 최대 10MB. 최소: 960×540px (16:9)';

  @override
  String get accentColorLabel => '강조 색상';

  @override
  String get accentColorDescription => '프로필 테두리 및 배너 색상을 사용자 지정합니다';

  @override
  String get aboutMeLabel => '소개';

  @override
  String get aboutMeHelperText => '링크, 이모티콘, 마크다운을 사용할 수 있습니다.';

  @override
  String get aboutMePlaceholder =>
      '박사님, 전 미래에서 왔어요. 박사님이 발명하신 타임머신을 타고 여기까지 왔답니다. 이제 1985년으로 돌아갈 수 있게 도와주세요.';

  @override
  String get emojiPickerTitle => '이모티콘';

  @override
  String get profileBadgesSettingsTitle => '배지';

  @override
  String get profileBadgesSettingsDescription => '다른 사람이 내 프로필에서 볼 배지를 선택하세요.';

  @override
  String get profileBadgesSettingsEmpty => '아직 배지가 없습니다.';

  @override
  String get profileBadgesSettingsLoadFailed => '배지를 불러오지 못했습니다.';

  @override
  String profileBadgesShowOnProfile(String badgeLabel) {
    return '내 프로필에 $badgeLabel 표시';
  }

  @override
  String profileBadgesOverflowButton(int count) {
    return '+$count';
  }

  @override
  String get profileBadgesShowAllTooltip => '모든 배지 보기';

  @override
  String profileBadgesShowAllSemantic(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '배지 +$count개 더 있음, 모두 보기',
      one: '배지 +$count개 더 있음, 모두 보기',
    );
    return '$_temp0';
  }

  @override
  String get profileBadgesVisionaryNumberNote =>
      'Visionary 배지가 표시되고 구독으로 표시되지 않을 때만 보입니다.';

  @override
  String get plutoniumBadgePrivacyTitle => 'Plutonium 배지 개인 정보';

  @override
  String get plutoniumBadgePrivacyDescription =>
      'Plutonium 배지가 다른 사용자에게 표시되는 방식을 제어하세요.';

  @override
  String get hidePlutoniumBadgeLabel => 'Plutonium 배지 전체 숨기기';

  @override
  String get hidePlutoniumBadgeDescription =>
      'Plutonium 배지를 다른 사용자에게 완전히 숨깁니다.';

  @override
  String get hidePlutoniumPurchaseDate => 'Plutonium 구매 날짜 숨기기';

  @override
  String hidePlutoniumPurchaseDateWithDate(String date) {
    return 'Plutonium 구매 날짜 숨기기($date)';
  }

  @override
  String get hidePurchaseDateDescription => '배지에서 Plutonium을 처음 구매한 날짜를 삭제합니다.';

  @override
  String get maskVisionaryAsSubscription => 'Visionary를 구독으로 표시';

  @override
  String get maskVisionaryDescription => 'Visionary를 일반 구독으로 표시';

  @override
  String get hideVisionaryIdBadge => 'Visionary ID 배지 숨기기';

  @override
  String hideVisionaryIdBadgeWithSequence(int sequence) {
    return 'Visionary ID 배지 숨기기(#$sequence)';
  }

  @override
  String get hideVisionaryIdDescription => 'Visionary ID 배지 제거';

  @override
  String get operatorPassName => 'Operator Pass';

  @override
  String operatorPassSince(String since) {
    return '$since부터 Operator Pass 보유';
  }

  @override
  String get operatorPassShowBadgeOnProfile => '내 프로필에 배지 표시';

  @override
  String operatorPassHideDate(String operatorPassName) {
    return '$operatorPassName를 받은 시기 숨기기';
  }

  @override
  String get operatorPassHideCount => 'Operator Pass 개수 숨기기';

  @override
  String get avatarDescriptionNonPremium =>
      'JPEG, PNG, WebP. 최대 10MB. 권장: 512×512px. 애니메이션 아바타(GIF)에는 Plutonium이 필요합니다.';

  @override
  String get bannerPlutoniumUpsell => '정적 또는 애니메이션 배너 이미지로 프로필을 꾸며 돋보이게 하세요.';

  @override
  String get getPlutonium => 'Plutonium 받기';

  @override
  String get plutoniumNotAvailableTitle => 'Plutonium';

  @override
  String get plutoniumNotSoldHere => '이 버전의 앱에서는 Plutonium을 구매할 수 없습니다.';

  @override
  String get profilePreviewLabel => '미리보기';

  @override
  String get profilePreviewMessage => '메시지';

  @override
  String profilePreviewMemberSince(String productName) {
    return '$productName 가입일';
  }

  @override
  String get unclaimedAccountTitle => '미등록 계정';

  @override
  String get unclaimedAccountDescription =>
      '계정이 아직 청구되지 않았습니다. 이메일과 비밀번호가 없으면 액세스 권한을 잃을 수 있습니다. 지금 계정을 청구하여 안전하게 보호하세요.';

  @override
  String get claimAccount => '계정 등록하기';

  @override
  String get profileTypeLabel => '프로필 유형';

  @override
  String get profileTypeGlobal => '글로벌 프로필';

  @override
  String get profileTypeGuildDescription =>
      '커뮤니티별 프로필을 수정하고 있습니다. 이 프로필은 현재 커뮤니티에서만 표시되며, 전역 프로필을 덮어씁니다.';

  @override
  String get communityNicknameLabel => '커뮤니티 닉네임';

  @override
  String get perGuildPremiumUpsellText =>
      '커뮤니티별 아바타, 배너, 강조 색상 및 소개 문구 사용자 지정에는 Plutonium이 필요합니다. 커뮤니티 별칭 및 대명사는 모든 사용자에게 무료입니다.';

  @override
  String get avatarModeInherit => '글로벌 프로필 사용';

  @override
  String get avatarModeCustom => '맞춤 이미지 사용';

  @override
  String get avatarModeUnset => '표시 안 함';

  @override
  String get profileSavedToast => '프로필 업데이트 완료';

  @override
  String get sudoTitle => '본인 인증';

  @override
  String get sudoDescription => '이 작업은 계속 진행하기 위해 인증이 필요합니다.';

  @override
  String get sudoAuthenticatorCode => '인증 코드';

  @override
  String get sudoMethodPassword => '비밀번호';

  @override
  String get sudoMethodTotp => '인증 앱';

  @override
  String get sudoVerificationFailed => '인증에 실패했습니다. 다시 시도해 주세요.';

  @override
  String get sudoWrongPassword => '비밀번호가 올바르지 않습니다. 다시 시도해 주세요.';

  @override
  String get sudoEmailCodeSend => '코드 이메일로 보내기';

  @override
  String get sudoEmailCodeSent => '이메일 주소로 6자리 코드를 보냈습니다.';

  @override
  String get sudoEmailCodeLabel => '이메일로 받은 코드';

  @override
  String get sudoEmailCodeResend => '새 코드 보내기';

  @override
  String get sudoSsoReauthHint => '본인 확인을 위해 다시 로그인하세요.';

  @override
  String get sudoSsoReauthButtonGeneric => '다시 로그인';

  @override
  String sudoSsoReauthButton(String provider) {
    return '$provider(으)로 로그인';
  }

  @override
  String get sudoSsoReauthWrongAccount =>
      '다른 계정으로 로그인했습니다. 여기서 사용하는 계정으로 로그인하세요.';

  @override
  String get sudoPasskeyUnavailable =>
      '이 인스턴스의 패스키는 이 앱에서 작동하지 않습니다. 인증 앱이나 백업 코드를 사용하거나 웹에서 확인하세요.';

  @override
  String get sudoPasskeyUnavailableOnLinux =>
      '이 앱은 Linux에서 패스키를 사용할 수 없습니다. 대신 웹이나 다른 기기에서 이 작업을 확인해 주세요.';

  @override
  String get securityAccountTitle => '계정';

  @override
  String get securityAccountDescription => '이메일, 비밀번호 및 계정 설정을 관리하세요.';

  @override
  String get securitySectionTitle => '보안';

  @override
  String get securitySectionDescription => '2단계 인증 및 암호 키로 계정을 보호하세요.';

  @override
  String get securitySectionDescriptionNoPasskeys => '2단계 인증으로 계정을 보호하세요.';

  @override
  String get securityLoginEmailSectionTitle => '이메일 설정';

  @override
  String securityLoginEmailSectionDescription(String productName) {
    return '$productName에 로그인하는 데 사용하는 이메일 주소를 관리하세요.';
  }

  @override
  String get securityLoginEmailAddressLabel => '이메일 주소';

  @override
  String get securityLoginNoEmailSet => '이메일 주소가 설정되지 않았습니다';

  @override
  String get securityLoginChangeEmail => '이메일 변경';

  @override
  String get securityLoginAddEmail => '이메일 추가';

  @override
  String get securityLoginReveal => '보기';

  @override
  String get securityLoginHide => '숨기기';

  @override
  String get securityLoginPasswordSectionTitle => '비밀번호';

  @override
  String get securityLoginPasswordSectionDescription =>
      '계정 보안을 위해 비밀번호를 변경하세요.';

  @override
  String get securityLoginCurrentPasswordLabel => '현재 비밀번호';

  @override
  String securityLoginPasswordLastChanged(String date) {
    return '마지막 변경: $date';
  }

  @override
  String get securityLoginPasswordNeverChanged => '마지막 변경: 없음';

  @override
  String get securityLoginNoPasswordSet => '비밀번호가 설정되지 않았습니다';

  @override
  String get securityLoginChangePassword => '비밀번호 변경';

  @override
  String get securityLoginSetPassword => '비밀번호 설정';

  @override
  String get passwordChangeTitle => '비밀번호 변경';

  @override
  String get passwordChangeIntroDescription =>
      '비밀번호를 변경하기 전에 본인 확인을 위해 이메일 주소로 인증 코드를 보내드립니다.';

  @override
  String get passwordChangeStart => '시작하기';

  @override
  String get passwordChangeVerifyTitle => '이메일 주소 인증';

  @override
  String get passwordChangeVerifyDescription => '이메일 주소로 보낸 인증 코드를 입력하세요.';

  @override
  String get passwordChangeVerificationCode => '인증 코드';

  @override
  String get passwordChangeVerify => '인증하기';

  @override
  String get passwordChangeNewPasswordTitle => '새 비밀번호 설정';

  @override
  String get passwordChangeNewPasswordDescription => '아래에 새 비밀번호를 입력하세요.';

  @override
  String get passwordChangeNewPassword => '새 비밀번호';

  @override
  String get passwordChangeConfirmPassword => '새 비밀번호 확인';

  @override
  String get passwordChangeSubmit => '비밀번호 변경';

  @override
  String get passwordChangeSuccess => '비밀번호 변경 완료';

  @override
  String get passwordChangePasswordsDoNotMatch => '비밀번호가 일치하지 않습니다';

  @override
  String get passwordChangeInvalidCode => '유효하지 않거나 만료된 코드입니다';

  @override
  String get emailChangeTitle => '이메일 변경';

  @override
  String get emailChangeIntroDescription =>
      '이메일 주소를 변경하기 전에 본인 확인을 위해 인증 코드를 보내드립니다.';

  @override
  String get emailChangeStart => '시작하기';

  @override
  String get emailChangeVerifyOriginalTitle => '현재 이메일 인증';

  @override
  String get emailChangeVerifyOriginalDescription =>
      '현재 이메일 주소로 전송된 인증 코드를 입력하세요.';

  @override
  String get emailChangeNewEmailTitle => '새 이메일 주소 입력';

  @override
  String get emailChangeNewEmailDescription => '사용하려는 새 이메일 주소를 입력하세요.';

  @override
  String get emailChangeNewEmailLabel => '새 이메일';

  @override
  String get emailChangeNewEmailSubmit => '인증 코드 전송';

  @override
  String get emailChangeVerifyNewTitle => '새 이메일 인증';

  @override
  String get emailChangeVerifyNewDescription => '새 이메일 주소로 전송된 인증 코드를 입력하세요.';

  @override
  String get emailChangeSuccess => '이메일 변경 완료';

  @override
  String get emailChangeInvalidCode => '유효하지 않거나 만료된 코드입니다';

  @override
  String get resend => '재전송';

  @override
  String resendCountdown(int seconds) {
    return '다시 보내기 ($seconds초)';
  }

  @override
  String get verificationCode => '인증 코드';

  @override
  String get verify => '인증하기';

  @override
  String get enable => '활성화';

  @override
  String get disable => '비활성화';

  @override
  String get delete => '삭제';

  @override
  String get save => '저장';

  @override
  String get securityTfaSectionTitle => '2단계 인증';

  @override
  String get securityTfaSectionDescription => '계정 보안을 한 단계 더 강화하세요';

  @override
  String get securityTfaAuthenticatorApp => '인증 앱';

  @override
  String get securityTfaAuthenticatorEnabled => '2단계 인증이 사용 설정되었습니다';

  @override
  String get securityTfaAuthenticatorDisabled => '인증 앱을 사용하여 2단계 인증 코드를 생성합니다';

  @override
  String get securityTfaBackupCodes => '백업 코드';

  @override
  String get securityTfaBackupCodesDescription => '계정 복구를 위한 백업 코드 확인 및 관리';

  @override
  String get securityTfaViewCodes => '코드 보기';

  @override
  String get securityPasskeysSectionTitle => '패스키';

  @override
  String get securityPasskeysSectionDescription =>
      'Passkey를 사용하여 비밀번호 없이 로그인하고 2단계 인증을 하세요.';

  @override
  String get securityPasskeysRegistered => '등록된 패스키';

  @override
  String get securityPasskeysNone => '등록된 Passkey가 없습니다.';

  @override
  String securityPasskeysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '보안 키',
      one: '보안 키',
    );
    return '등록된 $count개의 $_temp0 (최대 10개)';
  }

  @override
  String get securityPasskeysAdd => '패스키 추가';

  @override
  String securityPasskeysAdded(String date) {
    return '추가됨: $date';
  }

  @override
  String securityPasskeysLastUsed(String date) {
    return '마지막 사용: $date';
  }

  @override
  String get securityPasskeysRename => '이름 변경';

  @override
  String get securityPasskeysDeleteTitle => '패스키 삭제';

  @override
  String securityPasskeysDeleteDescription(String name) {
    return '정말로 \"$name\" Passkey를 삭제하시겠습니까?';
  }

  @override
  String get securityPasskeyNameTitle => '패스키 이름 지정';

  @override
  String get securityPasskeyNameLabel => '패스키 이름';

  @override
  String get securityPasskeyNameHint => '예: YubiKey, iPhone, 회사 컴퓨터';

  @override
  String get securityClaimTitle => '보안 기능';

  @override
  String get securityClaimDescription =>
      '계정을 등록하여 2단계 인증 및 패스키와 같은 보안 기능에 액세스하세요.';

  @override
  String get securityVerifyEmailRequired =>
      '2단계 인증 또는 비밀번호 키를 설정하기 전에 이메일 주소를 인증해야 합니다.';

  @override
  String get totpEnableTitle => '인증 앱 설정';

  @override
  String get totpEnableDescription => '인증 앱으로 QR 코드를 스캔하여 2단계 인증 코드를 생성하세요.';

  @override
  String get totpEnableCodeLabel => '코드';

  @override
  String get totpEnableCodeHint => '인증 앱에서 6자리 코드를 입력하세요';

  @override
  String get totpEnableSuccess => '2단계 인증이 활성화되었습니다.';

  @override
  String get totpDisableTitle => '인증 앱 제거';

  @override
  String get totpDisableDescription => '2단계 인증을 비활성화하려면 인증 앱에서 6자리 코드를 입력하세요.';

  @override
  String get totpDisableSuccess => '2단계 인증이 해제되었습니다';

  @override
  String get backupCodesTitle => '백업 코드';

  @override
  String get backupCodesWarning =>
      '인증 앱에 액세스할 수 없고 이 코드가 없으면 계정에 영구적으로 액세스할 수 없게 됩니다. 지금 다운로드하거나 복사하여 안전한 곳에 보관하세요.';

  @override
  String get backupCodesCopy => '복사';

  @override
  String get backupCodesCopied => '백업 코드가 클립보드에 복사되었습니다.';

  @override
  String get backupCodesAcknowledge => '백업 코드를 다운로드하거나 복사하여 안전한 곳에 보관했습니다.';

  @override
  String get backupCodesDone => '완료';

  @override
  String get dangerZoneSectionTitle => '위험 구역';

  @override
  String get dangerZoneSectionDescription => '되돌릴 수 없는 파괴적인 작업';

  @override
  String get dangerZoneDisableTitle => '계정 비활성화';

  @override
  String get dangerZoneDisableDescription =>
      '계정을 일시적으로 비활성화합니다. 나중에 다시 로그인하여 재활성화할 수 있습니다.';

  @override
  String get dangerZoneDeleteEntryDescription =>
      '계정과 개인 데이터를 삭제합니다. 메시지도 함께 삭제할 수 있습니다.';

  @override
  String get dangerZoneDeleteIntro =>
      '회원님의 계정, 프로필, 개인 데이터가 삭제됩니다. 삭제하지 않은 메시지는 이름이나 프로필 없이 보낸 곳에 그대로 남습니다.';

  @override
  String get dangerZoneDeleteMessagesLabel => '내 메시지도 삭제';

  @override
  String get dangerZoneDeleteMessagesHint =>
      'DM, 그룹 DM, 커뮤니티에서 보낸 모든 메시지를 계정과 함께 삭제합니다.';

  @override
  String dangerZoneDeleteExportHint(String privacyDashboard) {
    return '데이터 사본을 보관하려면 먼저 $privacyDashboard에서 내보내기를 요청하세요.';
  }

  @override
  String get dangerZoneDeleteLater => '14일 후 삭제';

  @override
  String get dangerZoneDeleteLaterHint => '14일 동안 로그인하면 삭제를 취소할 수 있습니다.';

  @override
  String get dangerZoneDeleteSchedule => '삭제 예약';

  @override
  String get dangerZoneDeleteScheduleHint =>
      '이 인스턴스의 대기 기간이 지나면 계정이 삭제됩니다. 그 전에 로그인하면 삭제가 취소됩니다.';

  @override
  String get dangerZoneDeleteNow => '지금 삭제';

  @override
  String get dangerZoneDeleteNowConfirmTitle => '지금 계정을 삭제할까요?';

  @override
  String get dangerZoneDeleteNowConfirmBody => '계정이 즉시 삭제되며 복구할 수 없습니다.';

  @override
  String get dangerZoneDeleteAppStoreBilling =>
      '회원님의 Plutonium 구독은 Apple에서 청구합니다. 계정을 삭제해도 구독은 취소되지 않으므로 먼저 App Store에서 구독을 취소하세요.';

  @override
  String get dangerZoneDeleteGooglePlayBilling =>
      '회원님의 Plutonium 구독은 Google Play에서 청구합니다. 계정을 삭제해도 구독은 취소되지 않으므로 먼저 Google Play에서 구독을 취소하세요.';

  @override
  String get dangerZoneDisableConfirmDescription =>
      '계정을 비활성화하면 모든 세션에서 로그아웃됩니다. 다시 로그인하여 언제든지 계정을 다시 활성화할 수 있습니다.';

  @override
  String get dangerZoneDeleteTitle => '계정 삭제';

  @override
  String get dangerZoneDeleteCannotDeleteAccount => '계정을 삭제할 수 없습니다';

  @override
  String get dangerZoneDeleteOwnsCommunitiesList =>
      '회원님이 소유한 커뮤니티입니다. 계정을 삭제하기 전에 각 커뮤니티를 삭제하거나 다른 멤버에게 넘겨주세요.';

  @override
  String get dangerZoneDeleteOwnedCommunitiesHelp =>
      '커뮤니티를 탭하면 설정이 열립니다. \"커뮤니티 삭제\"는 맨 아래에 있습니다. 넘겨주려면 \"멤버\"를 열고 멤버를 탭한 다음, 프로필에서 점 세 개를 탭하고 \"소유권 이전\"을 선택하세요.';

  @override
  String get claimAccountTitle => '계정 등록하기';

  @override
  String get claimAccountDescription =>
      '이메일과 비밀번호를 추가하여 계정을 등록하세요. 완료하기 전에 이메일 확인을 위한 인증 코드를 보내드립니다.';

  @override
  String get claimAccountEmailLabel => '이메일';

  @override
  String get claimAccountPasswordLabel => '비밀번호';

  @override
  String get claimAccountSendCode => '코드 전송';

  @override
  String get claimAccountVerifyDescription =>
      '이메일로 전송된 코드를 입력하여 인증해 주세요. 코드가 확인되면 비밀번호가 설정됩니다.';

  @override
  String get claimAccountSuccess => '계정 등록 완료';

  @override
  String get genericError => '오류가 발생했습니다';

  @override
  String get networkErrorMessage => '문제가 발생했습니다. 다시 시도해 주세요.';

  @override
  String get invalidCode => '잘못된 코드';

  @override
  String relativeTimeYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count년 전',
      one: '1년 전',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개월 전',
      one: '1개월 전',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count일 전',
      one: '1일 전',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count시간 전',
      one: '1시간 전',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count분 전',
      one: '1분 전',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count주 전',
      one: '1주 전',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count분 후',
      one: '1분 후',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count시간 후',
      one: '1시간 후',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count일 뒤',
      one: '하루 뒤',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count주 후',
      one: '1주 후',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개월 후',
      one: '1개월 후',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeInYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count년 후',
      one: '1년 후',
    );
    return '$_temp0';
  }

  @override
  String get relativeTimeJustNow => '방금 전';

  @override
  String get authorizedAppsTitle => '연결된 앱';

  @override
  String authorizedAppsDescription(String productName) {
    return '다음 애플리케이션에 $productName 계정 액세스가 허용되었습니다.';
  }

  @override
  String get authorizedAppsEmptyTitle => '승인된 앱 없음';

  @override
  String get authorizedAppsEmptyDescription => '계정에 접근하도록 승인된 앱이 없습니다.';

  @override
  String get authorizedAppsLoadError => '승인된 앱을 불러오지 못했습니다';

  @override
  String authorizedAppsAuthorizedOn(String date) {
    return '$date에 승인됨';
  }

  @override
  String get authorizedAppsPermissionsGranted => '권한 부여됨';

  @override
  String get authorizedAppsRevoke => '초대 취소';

  @override
  String get authorizedAppsRevokeTitle => '애플리케이션 액세스 철회';

  @override
  String authorizedAppsRevokeDescription(String appName) {
    return '정말로 $appName의 액세스를 철회하시겠습니까? 이 애플리케이션은 더 이상 계정에 액세스할 수 없습니다.';
  }

  @override
  String get authorizedAppsScopeIdentify => '기본 프로필 정보(사용자 이름, 아바타 등)에 접근';

  @override
  String get authorizedAppsScopeEmail => '이메일 주소 보기';

  @override
  String get authorizedAppsScopeGuilds => '가입한 커뮤니티 보기';

  @override
  String get authorizedAppsScopeConnections => '연결된 계정 보기';

  @override
  String get authorizedAppsScopeBot => '요청된 권한으로 봇을 커뮤니티에 추가';

  @override
  String get authorizedAppsScopeAdmin => '관리자 엔드포인트 액세스';

  @override
  String get applicationsTitle => '앱';

  @override
  String get applicationsCreate => '애플리케이션 만들기';

  @override
  String get applicationsCreateSubmit => '만들기';

  @override
  String get applicationsCreateClaimTooltip => '계정을 등록해야 애플리케이션을 만들 수 있습니다.';

  @override
  String applicationsDocsLink(String domain) {
    return '문서 읽기($domain)';
  }

  @override
  String get applicationsLoadError => '앱을 불러올 수 없습니다';

  @override
  String get applicationsLoadErrorDescription => '연결 상태를 확인하고 다시 시도해 주세요.';

  @override
  String get applicationsEmptyTitle => '아직 애플리케이션이 없습니다';

  @override
  String applicationsEmptyDescription(String apiName) {
    return '$apiName를 시작하려면 첫 번째 애플리케이션을 만드세요.';
  }

  @override
  String applicationsCreated(String date) {
    return '생성일: $date';
  }

  @override
  String get applicationsName => '애플리케이션 이름';

  @override
  String get applicationsNameHint => '내 애플리케이션';

  @override
  String get applicationsNameRequired => '애플리케이션 이름은 필수 항목입니다';

  @override
  String get applicationsBackToList => '목록으로 돌아가기';

  @override
  String get applicationsDetailLoadError => '이 애플리케이션을 불러올 수 없습니다';

  @override
  String get applicationsDetailLoadErrorDescription =>
      '다시 시도하거나 애플리케이션 목록으로 돌아가세요.';

  @override
  String get applicationsId => '애플리케이션 ID';

  @override
  String get applicationsCopyId => 'ID 복사';

  @override
  String get applicationsSecretsTitle => '보안 비밀 및 토큰';

  @override
  String get applicationsSecretsDescription =>
      '안전하게 보관하세요. 재생성하면 기존 연동이 중단됩니다.';

  @override
  String get applicationsClientSecret => '클라이언트 보안 비밀';

  @override
  String get applicationsBotToken => '봇 토큰';

  @override
  String get applicationsRegenerate => '재생성';

  @override
  String get applicationsRegenerateClientSecretTitle =>
      '클라이언트 보안 비밀을 재생성하시겠어요?';

  @override
  String get applicationsRegenerateBotTokenTitle => '봇 토큰을 재생성하시겠어요?';

  @override
  String get applicationsRegenerateClientSecretDescription =>
      '재생성하면 현재 보안 비밀이 무효화됩니다. 이전 값을 사용하는 코드를 업데이트하세요.';

  @override
  String get applicationsRegenerateBotTokenDescription =>
      '재생성하면 현재 토큰이 무효화됩니다. 이전 값을 사용하는 코드를 모두 업데이트하세요.';

  @override
  String get applicationsClientSecretRegenerated =>
      '클라이언트 보안 비밀이 재생성되었습니다. 이전 보안 비밀을 사용하는 코드를 업데이트하세요.';

  @override
  String get applicationsBotTokenRegenerated =>
      '봇 토큰이 재생성되었습니다. 이전 토큰을 사용하는 코드를 업데이트해 주세요.';

  @override
  String get applicationsRegenerateFailed => '보안 비밀을 다시 생성할 수 없습니다';

  @override
  String get applicationsInfoTitle => '애플리케이션 정보';

  @override
  String get applicationsInfoDescription => '기본 설정 및 허용된 리디렉션 URI.';

  @override
  String get applicationsPublicBot => '공개 봇';

  @override
  String get applicationsPublicBotDescription =>
      '누구나 이 봇을 자신의 커뮤니티에 초대할 수 있도록 허용합니다.';

  @override
  String get applicationsRequireCodeGrant => 'OAuth2 코드 그랜트 필요';

  @override
  String get applicationsRequireCodeGrantDescription =>
      '이 봇을 초대할 때 리디렉션 URI와 인증 코드가 필요합니다.';

  @override
  String get applicationsRedirectUris => '리디렉션 URI';

  @override
  String get applicationsAddRedirect => '리디렉션 추가';

  @override
  String get applicationsDeleteRedirect => '리디렉션 URI 삭제';

  @override
  String get applicationsBotProfileTitle => '봇 프로필';

  @override
  String get applicationsBotProfileDescription => '봇의 아바타, 태그, 상세 프로필 정보.';

  @override
  String get applicationsBotAvatar => '봇 아바타';

  @override
  String get applicationsUsernameRequired => '사용자 이름은 필수 항목입니다';

  @override
  String get applicationsUsernameTooLong => '사용자 이름은 32자 이하여야 합니다';

  @override
  String get applicationsUsernameInvalid => '사용자 이름은 문자, 숫자, 밑줄만 포함할 수 있습니다';

  @override
  String get applicationsBotUsername => '봇 사용자 이름';

  @override
  String get applicationsDiscriminator => '식별자';

  @override
  String get applicationsBotBio => '봇 소개';

  @override
  String get applicationsBotBioHint => '놀라운 기능을 수행하는 유용한 봇입니다!';

  @override
  String get applicationsNoBotBanner => '봇 배너 없음';

  @override
  String get applicationsFriendlyBot => '친구 추가 가능 봇';

  @override
  String get applicationsFriendlyBotDescription =>
      '사용자가 이 봇에 친구 요청을 보내 수동으로 승인하도록 허용합니다.';

  @override
  String get applicationsManualFriendApproval => '친구 추가 수동 승인 필요';

  @override
  String get applicationsManualFriendApprovalDescription =>
      '이 봇에 대한 친구 요청은 수동 승인이 필요합니다.';

  @override
  String get applicationsOauthBuilderTitle => 'OAuth2 URL 빌더';

  @override
  String get applicationsOauthBuilderDescription => '범위 및 권한으로 승인 URL을 구성합니다.';

  @override
  String get applicationsScopes => '범위';

  @override
  String get applicationsRedirectUri => '리디렉션 URI';

  @override
  String get applicationsSelectRedirectUri => '리디렉션 URI 선택';

  @override
  String get applicationsRedirectRequiredCodeGrant =>
      '이 봇은 OAuth2 코드 그랜트를 사용하므로 리디렉션 URI가 필요합니다.';

  @override
  String get applicationsRedirectRequiredScopes =>
      '봇 스코프만 사용하지 않는 경우 리디렉션 URI가 필요합니다.';

  @override
  String get applicationsBotPermissions => '봇 권한';

  @override
  String get applicationsAuthorizeUrl => '승인 URL';

  @override
  String get applicationsAuthorizeUrlPlaceholder =>
      '범위 선택 (필요한 경우 리디렉션 URI 포함)';

  @override
  String get applicationsCopyAuthorizeUrl => '승인 URL 복사';

  @override
  String get applicationsCopiedUrl => 'URL이 클립보드에 복사되었습니다';

  @override
  String get applicationsDangerTitle => '위험 구역';

  @override
  String get applicationsDangerSubtitle =>
      '이 작업은 되돌릴 수 없습니다. 앱을 삭제하면 봇도 함께 삭제됩니다.';

  @override
  String get applicationsDangerHelper => '삭제하면 애플리케이션과 자격 증명이 영구적으로 제거됩니다.';

  @override
  String get applicationsDelete => '애플리케이션 삭제';

  @override
  String applicationsDeleteConfirmDescription(String name) {
    return '$name을(를) 정말 삭제하시겠습니까? 이 작업은 되돌릴 수 없습니다. 봇 사용자를 포함한 모든 관련 데이터가 영구적으로 삭제됩니다.';
  }

  @override
  String get applicationsDeleteFailed => '애플리케이션을 삭제할 수 없습니다';

  @override
  String get applicationsUpdated => '애플리케이션이 업데이트되었습니다';

  @override
  String get applicationsNoChanges => '저장할 변경사항 없음';

  @override
  String get applicationsSearchBots => '앱 및 봇';

  @override
  String get applicationsSearchBotsDescription => '계정의 애플리케이션 및 봇을 만들고 관리합니다';

  @override
  String get applicationsSearchInfoDescription => '앱 기본 정보 및 리디렉션 URI 편집';

  @override
  String get applicationsSearchBotProfileDescription =>
      '봇 아바타, 태그, 소개, 배너, 친구 요청 동작 편집';

  @override
  String get applicationsSearchOauthDescription => '범위, 리디렉션, 봇 권한으로 승인 URL 생성';

  @override
  String get applicationsSearchSecretsDescription =>
      '클라이언트 보안 비밀 및 봇 토큰 보기 및 재생성';

  @override
  String get applicationsSearchBotsKeyword => '봇';

  @override
  String get applicationsSearchDocumentation => '문서';

  @override
  String get blockedUsersTitle => '차단된 사용자';

  @override
  String get blockedUsersDescription =>
      '차단된 사용자는 친구 요청을 보내거나 직접 메시지를 보낼 수 없습니다.';

  @override
  String get blockedUsersEmptyTitle => '차단된 사용자 없음';

  @override
  String get blockedUsersEmptyDescription => '아직 차단한 사용자가 없습니다.';

  @override
  String get blockedUsersLoadError => '차단된 사용자를 불러오지 못했습니다';

  @override
  String get blockedUsersUnblock => '차단 해제';

  @override
  String get blockedUsersUnblockTitle => '차단 해제';

  @override
  String blockedUsersUnblockDescription(String username) {
    return '정말로 $username의 차단을 해제하시겠습니까?';
  }

  @override
  String get blockedUsersCopyTag => '사용자 이름 복사';

  @override
  String get blockedUsersCopyId => '사용자 ID 복사';

  @override
  String get userProfileLoadError => '프로필을 불러올 수 없습니다';

  @override
  String get userProfileLoading => '프로필 불러오는 중';

  @override
  String get userProfileRetry => '다시 시도';

  @override
  String get userProfileMessage => '메시지';

  @override
  String get userProfileVoiceCall => '음성 통화';

  @override
  String get userProfileVideoCall => '영상 통화';

  @override
  String get userProfileEditProfile => '프로필 편집';

  @override
  String userProfileStaffBadgeTooltip(String productName) {
    return '$productName 직원';
  }

  @override
  String userProfileCtpBadgeTooltip(String productName) {
    return '$productName 커뮤니티 팀';
  }

  @override
  String userProfilePartnerBadgeTooltip(String productName) {
    return '$productName 파트너';
  }

  @override
  String userProfileBugHunterBadgeTooltip(String productName) {
    return '$productName 버그 헌터';
  }

  @override
  String userProfilePremiumSubscriberSinceTooltip(
    String premiumProductFullName,
    String date,
  ) {
    return '$premiumProductFullName 구독 시작일: $date';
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
    return '$date부터 $productName 비저너리';
  }

  @override
  String userProfileVisionaryIdTooltip(int sequence) {
    return '비저너리 ID #$sequence';
  }

  @override
  String userProfileMutualFriends(int count) {
    return '함께 아는 친구($count)';
  }

  @override
  String userProfileMutualCommunities(int count) {
    return '함께 아는 커뮤니티($count)';
  }

  @override
  String get userProfileMutualFriendsTitle => '함께 아는 친구';

  @override
  String get userProfileMutualCommunitiesTitle => '함께 아는 커뮤니티';

  @override
  String get userProfileNoMutualFriends => '서로 아는 친구가 없습니다.';

  @override
  String get userProfileNoMutualCommunities => '서로 아는 커뮤니티가 없습니다.';

  @override
  String userProfileMutualCommunityNickname(String nickname) {
    return '닉네임: $nickname';
  }

  @override
  String get userProfileOpenBlockedDmTitle => 'DM 열기';

  @override
  String userProfileOpenBlockedDmDescription(String username) {
    return '$username님을 차단했습니다. 차단을 해제하기 전까지는 메시지를 보낼 수 없습니다.';
  }

  @override
  String get blockedUserComposerBarrierAction => '차단 해제';

  @override
  String get userProfileOpenDm => 'DM 열기';

  @override
  String get userProfileNoteTitle => '메모';

  @override
  String get userProfileNoteVisibility => '(나에게만 보임)';

  @override
  String get userProfileNoteSave => '저장';

  @override
  String get userProfileNoteDelete => '삭제';

  @override
  String get userProfileMemberSince => '멤버 가입일';

  @override
  String get userProfileAboutMe => '소개';

  @override
  String get userProfileRoles => '역할';

  @override
  String get memberRoleAdd => '역할 추가';

  @override
  String memberRoleRemove(String roleName) {
    return '역할 $roleName 삭제';
  }

  @override
  String get userProfileNoRolesInCommunity => '이 사용자는 이 커뮤니티에서 역할이 없습니다.';

  @override
  String memberRolesNoRolesYet(String rolesSettingsPath) {
    return '아직 역할이 없습니다. $rolesSettingsPath에서 역할을 추가하세요';
  }

  @override
  String get memberRolesNoRolesAvailable => '역할 없음';

  @override
  String memberRolesNoRolesAvailableDescription(String rolesSettingsPath) {
    return '지금은 이 커뮤니티에 할당할 역할이 없지만, $rolesSettingsPath에서 새 역할을 만들 수 있습니다.';
  }

  @override
  String get guildSettingsTitle => '커뮤니티 설정';

  @override
  String get guildSettingsRolesTab => '역할';

  @override
  String get memberRolesConfirmOk => '확인';

  @override
  String get userProfileLocalTime => '현지 시간';

  @override
  String get profileLocalTimeSettingsTitle => '프로필 현지 시간';

  @override
  String profileLocalTimeSettingsSummary(String productName) {
    return '시간대를 한 번 설정하면 $productName에서 일광 절약 시간 변경 시 UTC 오프셋을 최신 상태로 유지할 수 있습니다. 다른 사용자는 정확한 시간대 식별자가 아닌 UTC 오프셋만 볼 수 있습니다.';
  }

  @override
  String get profileLocalTimeEditButton => '프로필 현지 시간 편집';

  @override
  String get profileLocalTimeTimezoneLabel => '시간대';

  @override
  String profileLocalTimeTimezoneHelp(String productName) {
    return '$productName에서 프로필 현지 시간의 UTC 오프셋을 계산하는 데 사용할 시간대를 선택하세요.';
  }

  @override
  String get profileLocalTimeSearchTimezones => '시간대 검색';

  @override
  String get profileLocalTimeNotSet => '설정 안 됨';

  @override
  String profileLocalTimePrivacyNote(
    String timezoneIdentifierExample,
    String productName,
  ) {
    return '프로필의 현지 시간을 공유하도록 선택하면 다른 사용자는 현재 UTC 오프셋만 볼 수 있습니다. 정확한 시간대 식별자(예: $timezoneIdentifierExample)는 표시되지 않습니다. 해당 식별자는 일광 절약 시간이 바뀔 때 오프셋을 자동으로 업데이트하기 위해서만 $productName에 저장됩니다.';
  }

  @override
  String get profileLocalTimePrivacyEveryone => '모든 사람';

  @override
  String get profileLocalTimePrivacyEveryoneDesc =>
      '전체 프로필을 볼 수 있는 모든 사람이 내 프로필 현지 시간을 볼 수 있도록 허용합니다';

  @override
  String get profileLocalTimePrivacyFriends => '친구';

  @override
  String get profileLocalTimePrivacyFriendsDesc => '친구가 내 현지 시간을 볼 수 있도록 허용합니다';

  @override
  String get profileLocalTimePrivacyCommunityMembers => '커뮤니티 멤버';

  @override
  String get profileLocalTimePrivacyCommunityMembersDesc =>
      '내가 속한 커뮤니티의 멤버가 내 현지 시간을 볼 수 있도록 허용합니다';

  @override
  String get userProfileSameTimeAsYou => '회원님과 동일한 시간대';

  @override
  String userProfileTimeAheadOfYou(String duration) {
    return '회원님보다 $duration 빠름';
  }

  @override
  String userProfileTimeBehindYou(String duration) {
    return '회원님보다 $duration 느림';
  }

  @override
  String userProfileTimezoneDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours시간',
      one: '1시간',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes분',
      one: '1분',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String userProfileTimezoneDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours시간',
      one: '1시간',
    );
    return '$_temp0';
  }

  @override
  String userProfileTimezoneDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes분',
      one: '1분',
    );
    return '$_temp0';
  }

  @override
  String get userProfileCopyUsername => '사용자 이름 복사';

  @override
  String get userProfileCopyUserId => '사용자 ID 복사';

  @override
  String get userProfileViewMainProfile => '기본 프로필 보기';

  @override
  String get userProfileViewCommunityProfile => '커뮤니티 프로필 보기';

  @override
  String get userProfileBlockUser => '사용자 차단';

  @override
  String get userProfileUnblockUser => '차단 해제';

  @override
  String get userProfileRemoveFriend => '친구 삭제';

  @override
  String get userProfileBlockConfirmTitle => '사용자 차단';

  @override
  String userProfileBlockConfirmDescription(String username) {
    return '$username님을 차단하시겠습니까?';
  }

  @override
  String get userProfileUnblockConfirmTitle => '차단 해제';

  @override
  String userProfileUnblockConfirmDescription(String username) {
    return '$username님의 차단을 해제하시겠습니까?';
  }

  @override
  String get userProfileRemoveFriendConfirmTitle => '친구 삭제';

  @override
  String userProfileRemoveFriendConfirmDescription(String username) {
    return '$username님을 친구 목록에서 삭제하시겠습니까?';
  }

  @override
  String get userProfileFailedSaveNote => '메모를 저장할 수 없습니다.';

  @override
  String get userProfileChangeNickname => '닉네임 변경';

  @override
  String get userProfileKick => '추방';

  @override
  String get userProfileBan => '차단';

  @override
  String get userProfileTimeout => '타임아웃';

  @override
  String get userProfileRemoveTimeout => '타임아웃 해제';

  @override
  String get userProfileTransferOwnership => '소유권 이전';

  @override
  String get userProfileReportMessage => '메시지 신고';

  @override
  String get userProfileReportUserProfile => '프로필 신고';

  @override
  String userProfileKickConfirmTitle(String username) {
    return '$username님을 추방하시겠습니까?';
  }

  @override
  String userProfileKickConfirmDescription(String username) {
    return '$username님을 추방하시겠습니까? 다시 초대하면 다시 참여할 수 있습니다.';
  }

  @override
  String get userProfileRemoveTimeoutConfirmTitle => '타임아웃 해제?';

  @override
  String userProfileRemoveTimeoutConfirmDescription(String username) {
    return '$username님은 이제 다시 메시지를 보내고, 반응하고, 음성 채널에 참여할 수 있습니다.';
  }

  @override
  String get userProfileTransferConfirmTitle => '소유권 이전?';

  @override
  String userProfileTransferConfirmDescription(String username) {
    return '이 커뮤니티의 소유권을 $username님에게 이전하시겠습니까? 이 작업은 되돌릴 수 없으며 모든 소유자 권한을 잃게 됩니다.';
  }

  @override
  String userProfileBanSheetTitle(String username) {
    return '$username님 차단';
  }

  @override
  String get userProfileBanDurationLabel => '차단 기간';

  @override
  String get userProfileBanCustomSecondsLabel => '사용자 지정 기간(초)';

  @override
  String userProfileBanCustomSecondsHelper(int min, int max) {
    return '$min초에서 $max초 사이의 값을 입력하세요';
  }

  @override
  String get userProfileBanDeleteHistoryLabel => '메시지 기록 삭제';

  @override
  String get userProfileBanDeleteNone => '삭제 안 함';

  @override
  String get userProfileBanDelete24h => '지난 24시간';

  @override
  String get userProfileBanDelete7d => '지난 7일';

  @override
  String get userProfileBanReasonLabel => '사유 (선택 사항)';

  @override
  String get userProfileBanReasonHint => '차단 사유를 입력하세요';

  @override
  String get userProfileBanSubmit => '멤버 차단';

  @override
  String userProfileTimeoutSheetTitle(String username) {
    return '$username님 타임아웃';
  }

  @override
  String get userProfileTimeoutDurationLabel => '타임아웃 기간';

  @override
  String get userProfileTimeoutSubmit => '멤버 타임아웃';

  @override
  String get userProfileNicknameLabel => '닉네임';

  @override
  String get userProfileNicknameHint => '별명 입력';

  @override
  String get userProfileNicknameSave => '저장';

  @override
  String userProfileKickSuccess(String username) {
    return '$username님을 추방했습니다';
  }

  @override
  String userProfileBanSuccess(String username) {
    return '$username님을 차단했습니다';
  }

  @override
  String userProfileTimeoutSuccess(String username) {
    return '$username님 타임아웃 처리됨';
  }

  @override
  String userProfileRemoveTimeoutSuccess(String username) {
    return '$username님의 타임아웃을 해제했습니다';
  }

  @override
  String get userProfileNicknameSuccess => '닉네임이 업데이트되었습니다';

  @override
  String get userProfileTransferSuccess => '소유권이 이전되었습니다';

  @override
  String get durationPermanent => '영구';

  @override
  String get duration60Seconds => '60초';

  @override
  String get duration5Minutes => '5분';

  @override
  String get duration10Minutes => '10분';

  @override
  String get duration1Hour => '1시간';

  @override
  String get duration12Hours => '12시간';

  @override
  String get duration1Day => '1일';

  @override
  String get duration3Days => '3일';

  @override
  String get duration5Days => '5일';

  @override
  String get duration1Week => '1주';

  @override
  String get duration2Weeks => '2주';

  @override
  String get duration1Month => '1개월';

  @override
  String get durationCustom => '직접 지정…';

  @override
  String typingIndicatorOne(String name) {
    return '$name님이 입력 중...';
  }

  @override
  String typingIndicatorTwo(String name1, String name2) {
    return '$name1님과 $name2님이 입력 중...';
  }

  @override
  String typingIndicatorThree(String name1, String name2, String name3) {
    return '$name1님, $name2님, $name3님이 입력 중...';
  }

  @override
  String get typingIndicatorMultiple => '여러 명이 입력 중...';

  @override
  String typingIndicatorPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count명이 입력 중...',
      one: '$count명이 입력 중...',
    );
    return '$_temp0';
  }

  @override
  String get typingIndicatorHandful => '몇몇 키보드 워리어들이 모이고 있습니다...';

  @override
  String get typingIndicatorSymphony => '키보드 소리의 교향곡이 시작되었습니다...';

  @override
  String get typingIndicatorFiesta => '여기서 완전한 타이핑 축제가 벌어지고 있습니다';

  @override
  String get typingIndicatorApocalypse => '와, 타이핑 대재앙이에요';

  @override
  String systemJoinGladYoureHere(String username) {
    return '$username님, 오신 것을 환영합니다!';
  }

  @override
  String systemJoinWelcomeMakeYourselfAtHome(String username) {
    return '$username님, 환영합니다! 편하게 이용해 보세요.';
  }

  @override
  String systemJoinHelloNiceToHaveYouHere(String username) {
    return '안녕하세요, $username님! 만나서 반갑습니다.';
  }

  @override
  String systemJoinHelloJumpInWheneverYoureReady(String username) {
    return '안녕하세요, $username님! 준비되면 언제든지 참여하세요.';
  }

  @override
  String systemJoinHeyGreatToSeeYouHere(String username) {
    return '안녕하세요, $username님! 이렇게 만나니 정말 반가워요!';
  }

  @override
  String systemJoinHeyThereHopeYouEnjoyYourStay(String username) {
    return '안녕하세요, $username님! 즐거운 시간 보내시길 바랍니다.';
  }

  @override
  String systemJoinHeyWelcomeAboard(String username) {
    return '안녕하세요, $username님! 가입을 환영합니다!';
  }

  @override
  String systemJoinGladYouMadeIt(String username) {
    return '$username님, 오셔서 반가워요!';
  }

  @override
  String systemJoinWelcomeIn(String username) {
    return '$username님, 어서 오세요!';
  }

  @override
  String systemJoinWelcome(String username) {
    return '$username님, 환영합니다!';
  }

  @override
  String systemJoinWelcomeWereGladYoureHere(String username) {
    return '$username님, 환영합니다! 함께해주셔서 기뻐요.';
  }

  @override
  String systemJoinWelcomeHopeYouEnjoyYourTimeHere(String username) {
    return '$username님, 환영합니다! 즐거운 시간 보내세요.';
  }

  @override
  String systemJoinWelcomeYourNextConversationStartsHere(String username) {
    return '$username님, 환영합니다! 여기서 새로운 대화를 시작해 보세요.';
  }

  @override
  String systemJoinWelcomeWereHappyToHaveYouHere(String username) {
    return '$username님, 환영합니다! 함께하게 되어 기쁩니다.';
  }

  @override
  String systemJoinGreatToSeeYouWelcomeIn(String username) {
    return '$username님, 반갑습니다! 환영합니다.';
  }

  @override
  String systemJoinYoureHereGoodToHaveYouWithUs(String username) {
    return '$username님, 오셨군요! 함께하게 되어 반갑습니다.';
  }

  @override
  String systemJoinYouveArrivedLetsGetStarted(String username) {
    return '$username님, 도착하셨네요! 이제 시작해 볼까요?';
  }

  @override
  String get relativeTimeShortNow => '방금';

  @override
  String relativeTimeShortMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count분',
      one: '1분',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count시간',
      one: '1시간',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count일',
      one: '1일',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개월',
      one: '1개월',
    );
    return '$_temp0';
  }

  @override
  String relativeTimeShortYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count년',
      one: '1년',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesTitle => '내 기기';

  @override
  String get linkedDevicesDescription =>
      '현재 계정에 로그인된 모든 기기를 확인하세요. 알 수 없는 세션은 연결을 해제하세요.';

  @override
  String get linkedDevicesCurrentDevice => '현재 기기';

  @override
  String get linkedDevicesOtherDevices => '다른 기기';

  @override
  String get linkedDevicesEnterSelection => '선택 모드 시작';

  @override
  String get linkedDevicesExitSelection => '선택 모드 종료';

  @override
  String get linkedDevicesSelectAll => '모두 선택';

  @override
  String get linkedDevicesClearSelection => '선택 해제';

  @override
  String get linkedDevicesRevokeTooltip => '기기 연결 해제';

  @override
  String get linkedDevicesSignOutAll => '다른 모든 기기에서 로그아웃';

  @override
  String linkedDevicesSignOutN(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '기기 $count개 로그아웃',
      one: '기기 1개 로그아웃',
    );
    return '$_temp0';
  }

  @override
  String linkedDevicesSignOutSheetTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '기기 $count개 로그아웃',
      one: '기기 1개 로그아웃',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetTitle => '다른 모든 기기에서 로그아웃';

  @override
  String linkedDevicesSignOutSheetDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '선택한 기기들의 계정에서 로그아웃됩니다. 해당 기기들에서 다시 로그인해야 합니다.',
      one: '선택한 기기의 계정에서 로그아웃됩니다. 해당 기기에서 다시 로그인해야 합니다.',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesSignOutAllSheetDescription =>
      '선택한 기기들의 계정에서 로그아웃됩니다. 해당 기기들에서 다시 로그인해야 합니다.';

  @override
  String get linkedDevicesSignOutConfirm => '계속';

  @override
  String get linkedDevicesLogoutDisclaimer => '로그아웃된 모든 기기에서 다시 로그인해야 합니다.';

  @override
  String get linkedDevicesLoadErrorTitle => '네트워크 오류';

  @override
  String get linkedDevicesLoadErrorDescription =>
      '시공간 연속체에 연결하는 데 문제가 있습니다. 연결 상태를 확인하고 다시 시도해 주세요.';

  @override
  String linkedDevicesRevokeSuccess(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '기기 연결 해제됨',
      one: '기기 연결 해제됨',
    );
    return '$_temp0';
  }

  @override
  String get linkedDevicesRevokeError => '로그아웃할 수 없습니다. 다시 시도해 주세요.';

  @override
  String get linkedDevicesUnknownOs => '알 수 없는 OS';

  @override
  String get linkedDevicesUnknownPlatform => '알 수 없는 플랫폼';

  @override
  String get linkedDevicesViewDetails => '자세히 보기';

  @override
  String get linkedDevicesDetailsTitle => '기기 정보';

  @override
  String get linkedDevicesDetailsDevice => '기기';

  @override
  String get linkedDevicesDetailsClient => '클라이언트';

  @override
  String get linkedDevicesDetailsLocation => '위치';

  @override
  String get linkedDevicesDetailsIp => 'IP 주소';

  @override
  String get linkedDevicesDetailsLastUsed => '최근 사용';

  @override
  String get linkedDevicesCurrentSession => '현재 세션';

  @override
  String get linkedDevicesUnknown => '알 수 없음';

  @override
  String get slowmodeStatusEnabled => '슬로우 모드 활성화됨';

  @override
  String slowmodeStatusActive(String remaining) {
    return '슬로우 모드 활성화 중 ($remaining)';
  }

  @override
  String slowmodeTooltipSetImmune(String durationLabel) {
    return '슬로우 모드가 $durationLabel로 설정되어 있지만 회원님은 면제 대상입니다.';
  }

  @override
  String slowmodeTooltipSetWait(String durationLabel) {
    return '슬로우 모드가 $durationLabel로 설정되어 있습니다. 다음 메시지를 보내기 전에 기다려 주세요.';
  }

  @override
  String slowmodeTooltipSetChannel(String durationLabel) {
    return '이 채널은 슬로우 모드가 $durationLabel로 설정되어 있습니다.';
  }

  @override
  String slowmodeDurationSeconds(int count) {
    return '$count초';
  }

  @override
  String slowmodeDurationMinutes(int count) {
    return '$count분';
  }

  @override
  String slowmodeDurationHours(int count) {
    return '$count시간';
  }

  @override
  String slowmodeDurationDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count일',
      one: '1일',
    );
    return '$_temp0';
  }

  @override
  String get channelNoSendPermissionHint => '이 채널에서는 메시지를 보낼 수 없습니다.';

  @override
  String systemDmComposerBarrier(String productName) {
    return '$productName 직원의 시스템 공지입니다. 여기에 답장할 수 없습니다.';
  }

  @override
  String get channelComposerBarrierGuildSendDisabled =>
      '이 커뮤니티에서는 메시지 전송이 일시적으로 중지되었습니다.';

  @override
  String get channelComposerBarrierTimedOut =>
      '타임아웃 상태입니다. 타임아웃이 끝날 때까지 메시지, 반응, 음성 기능이 일시 중지됩니다.';

  @override
  String get channelComposerBarrierUnclaimedAccount =>
      '이 커뮤니티에서 메시지를 보내려면 계정을 등록해야 합니다.';

  @override
  String get channelComposerBarrierUnverifiedEmail =>
      '이 커뮤니티에서 메시지를 보내려면 이메일 인증이 필요합니다.';

  @override
  String get channelComposerBarrierAccountTooNew =>
      '계정을 만든 지 얼마 되지 않아 이 커뮤니티에서 메시지를 보낼 수 없습니다.';

  @override
  String get channelComposerBarrierNotMemberLongEnough =>
      '이 커뮤니티에 가입한 지 얼마 되지 않아 메시지를 보낼 수 없습니다.';

  @override
  String get channelComposerBarrierVerifyEmail => '이메일 인증';

  @override
  String get accountLimitedNotice =>
      '계정의 메시지 기능이 잠시 멈춰 있어요. 이메일로 안내해 드린 간단한 단계 하나만 마치면 다시 이용할 수 있어요.';

  @override
  String get messagingPausedTextDidNotGoThrough => '문자 메시지가 전달되지 않았습니다';

  @override
  String messagingPausedHelpBody(String supportEmail) {
    return '$supportEmail(으)로 이메일을 보내 주시면 담당자가 계정을 확인합니다. 보내 드린 이메일에 답장하셔도 됩니다.';
  }

  @override
  String get messagingPausedHelpCountryLabel => '현재 계신 국가';

  @override
  String get messagingPausedHelpCopyDetails => '세부 정보 복사';

  @override
  String get messagingPausedHelpEmailSupport => '지원팀에 이메일 보내기';

  @override
  String messagingPausedHelpAccountIdLine(String accountId) {
    return '계정 ID: $accountId';
  }

  @override
  String messagingPausedHelpUsernameLine(String username) {
    return '사용자 이름: $username';
  }

  @override
  String messagingPausedHelpAccountCreatedLine(String createdAt) {
    return '계정 생성 일시: $createdAt';
  }

  @override
  String messagingPausedHelpCountryLine(String country) {
    return '국가: $country';
  }

  @override
  String get chatAttachmentPayloadTooLarge => '파일이 너무 커서 함께 보낼 수 없습니다';

  @override
  String get chatAttachmentDropToUpload => '파일을 여기에 놓아 업로드하세요';

  @override
  String get chatAttachmentDropToSend => '파일을 여기에 놓아 즉시 보내세요';

  @override
  String get voiceMessageTitle => '음성 메시지';

  @override
  String get voiceMessageHoldHint =>
      '누르고 있으면 녹음됩니다. 휴지통으로 드래그하면 삭제, 위로 밀면 잠금, 놓으면 전송됩니다.';

  @override
  String get voiceMessageDiscard => '음성 메시지 삭제';

  @override
  String get voiceMessageSend => '음성 메시지 보내기';

  @override
  String get voiceMessageMicPermissionDenied =>
      '녹음을 시작할 수 없습니다. 마이크 접근을 허용해 주세요.';

  @override
  String get voiceMessageMicInUse => '음성 메시지를 녹음하려면 음성 통화를 종료하세요.';

  @override
  String get voiceMessageRecordingFailed => '녹음하지 못했습니다. 다시 시도해 주세요.';

  @override
  String get voiceMessageSendFailed => '음성 메시지를 보낼 수 없습니다. 다시 시도해 주세요.';

  @override
  String get voiceMessagePlay => '재생';

  @override
  String get voiceMessagePause => '일시 정지';

  @override
  String get voiceMessageSeekForward => '음성 메시지 앞으로 건너뛰기';

  @override
  String get voiceMessageSeekBackward => '뒤로 감기';

  @override
  String get chatAttachmentEditTitle => '첨부 파일 편집';

  @override
  String get chatAttachmentFilenameLabel => '파일 이름';

  @override
  String get chatAttachmentDescriptionLabel => '설명';

  @override
  String get chatAttachmentDescriptionHint => '선택 사항: 대체 텍스트';

  @override
  String get chatAttachmentSpoilerLabel => '스포일러로 표시';

  @override
  String get chatAttachmentRemove => '첨부파일 삭제';

  @override
  String get chatAttachmentDownload => '다운로드';

  @override
  String get chatAttachmentDownloadedToast => '사진에 저장됨';

  @override
  String get chatAttachmentDownloadFailedToast => '첨부 파일을 다운로드할 수 없습니다.';

  @override
  String chatAttachmentDownloadPhotosAccessToast(String productName) {
    return '이 첨부 파일을 저장하려면 $productName에 사진 라이브러리 접근 권한이 필요합니다.';
  }

  @override
  String get chatAttachmentExpiredTooltip => '첨부 파일 만료됨';

  @override
  String chatTextualPreviewExpandLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '확장 ($count줄)',
      one: '확장 ($count줄)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '줄 ($count개 접기)',
      one: '줄 ($count개 접기)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewExpandRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '확장 ($count개 행)',
      one: '확장 ($count개 행)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewCollapseRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '행 $count개 접기',
      one: '행 $count개 접기',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingLines(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... ($count줄 남음)',
      one: '... ($count줄 남음)',
    );
    return '$_temp0';
  }

  @override
  String chatTextualPreviewRemainingRows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '... ($count개 남음)',
      one: '... ($count개 남음)',
    );
    return '$_temp0';
  }

  @override
  String get chatTextualPreviewViewWholeFile => '파일 전체 보기';

  @override
  String get chatTextualPreviewChangeLanguage => '언어 변경';

  @override
  String get chatTextualPreviewSearchLanguage => '언어 검색…';

  @override
  String get chatTextualPreviewSyntaxHighlighting => '구문 강조';

  @override
  String get chatTextualPreviewNoLanguagesFound => '검색 결과 없음';

  @override
  String get chatTextualPreviewMoreOptions => '더 보기';

  @override
  String get chatTextualPreviewWrapText => '텍스트 줄 바꿈';

  @override
  String chatTextualPreviewSizeError(int previewLimitKb) {
    return '파일이 너무 커서 미리 볼 수 없습니다(제한 ${previewLimitKb}KB).';
  }

  @override
  String get chatTextualPreviewLoadError => '미리보기를 불러올 수 없습니다.';

  @override
  String get chatTextualPreviewLanguagePlaintext => '일반 텍스트';

  @override
  String get chatTextualPreviewCopy => '복사';

  @override
  String get chatAttachmentSourceGallery => '갤러리';

  @override
  String get chatAttachmentSourceCamera => '카메라';

  @override
  String get chatAttachmentSourceBrowse => '파일 찾아보기';

  @override
  String get chatAttachmentSpoiler => '스포일러';

  @override
  String get chatMediaSpoilerOverlayLabel => '스포일러';

  @override
  String get chatMediaSpoilerRevealLabel => '스포일러 보기';

  @override
  String get matureMediaRevealButton => '보기';

  @override
  String get matureMediaRevealLabel => '민감한 미디어 보기';

  @override
  String get matureMediaAppLockedLabel => 'iPhone 및 iPad에서는 민감한 미디어가 숨겨집니다.';

  @override
  String get matureMediaMinorLockedLabel => '회원님의 계정에서는 민감한 미디어가 숨겨집니다.';

  @override
  String get matureContentTitle => '성인 콘텐츠';

  @override
  String get matureCommunityTitle => '성인 커뮤니티';

  @override
  String get matureCategoryTitle => '성인 카테고리';

  @override
  String get matureChannelTitle => '성인 채널';

  @override
  String get communityContentWarningTitle => '커뮤니티 콘텐츠 경고';

  @override
  String get categoryContentWarningTitle => '카테고리 콘텐츠 경고';

  @override
  String get channelContentWarningTitle => '채널 콘텐츠 경고';

  @override
  String get defaultContentWarningBody => '민감한 콘텐츠가 포함되어 있습니다.';

  @override
  String get matureCommunityBody =>
      '이 커뮤니티는 성인 콘텐츠로 표시되어 있으며 일부 사용자에게 부적절할 수 있는 자료를 포함할 수 있습니다.';

  @override
  String get matureCategoryBody =>
      '이 카테고리는 성인 콘텐츠로 표시되어 있으며 일부 사용자에게 부적절할 수 있는 자료를 포함할 수 있습니다.';

  @override
  String get matureChannelBody =>
      '이 채널은 성인 콘텐츠로 표시되어 있으며 일부 사용자에게 부적절할 수 있는 자료를 포함할 수 있습니다.';

  @override
  String get matureVoiceChannelBody =>
      '이 음성 채널은 성인용 콘텐츠로 표시되어 있으며 일부 사용자에게 부적절한 자료가 포함될 수 있습니다.';

  @override
  String get matureLinkChannelBody =>
      '이 링크 채널은 성인 콘텐츠로 표시되어 있으며 일부 사용자에게 부적절할 수 있는 자료가 열릴 수 있습니다.';

  @override
  String get matureCommunityUnavailableBody =>
      '이 성인 커뮤니티는 회원님의 계정에서 이용할 수 없습니다.';

  @override
  String matureContentIosWebOptInInstanceBody(String webAddress) {
    return '브라우저나 데스크톱 앱의 $webAddress에서 연령 제한 커뮤니티와 채널을 활성화하세요. 활성화하기 전까지는 iOS 앱에서 숨겨집니다.';
  }

  @override
  String get matureCategoryUnavailableBody =>
      '이 성인 카테고리는 회원님의 계정에서 이용할 수 없습니다.';

  @override
  String get matureChannelUnavailableBody => '이 성인 채널은 회원님의 계정에서 이용할 수 없습니다.';

  @override
  String get matureContentAppLockedBody =>
      'iPhone 및 iPad에서는 18+ 콘텐츠가 꺼져 있습니다. 여기에서 18+로 표시된 커뮤니티와 채널을 보려면 웹이나 데스크톱에서 OpenPak를 열고 설정의 \"개인정보 보호\"로 이동한 다음 \"iPhone 및 iPad에서 18+ 콘텐츠 허용\"을(를) 켜세요.';

  @override
  String get matureMessageHiddenPreview => '18+ 채널의 메시지';

  @override
  String get ageRangeUnderMinimumTitle => '이 계정에서는 OpenPak를 이용할 수 없습니다';

  @override
  String get ageRangeUnderMinimumBody =>
      '회원님의 Apple Account에서 공유한 연령대가 13세 미만입니다. OpenPak는 13세 이상만 이용할 수 있습니다.';

  @override
  String get ageRangeUnderMinimumBodyGoogle =>
      'Google 계정을 통해 공유된 연령대가 만 13세 미만입니다. OpenPak은 만 13세 이상만 이용할 수 있습니다.';

  @override
  String get ageRangeUnlockUnderAdult =>
      'Apple 계정의 연령대가 만 18세 미만이므로 성인 콘텐츠가 꺼진 상태로 유지됩니다. 연령대 정보는 이 기기에만 보관되며 OpenPak으로 전송되지 않습니다.';

  @override
  String get ageRangeUnlockUnderAdultGoogle =>
      'Google 계정의 연령대가 만 18세 미만이므로 성인 콘텐츠가 꺼진 상태로 유지됩니다. 연령대 정보는 이 기기에만 보관되며 OpenPak으로 전송되지 않습니다.';

  @override
  String get matureMediaBlurSkipTitle => '18+ 채널의 이미지 및 동영상을 흐림 처리 없이 표시';

  @override
  String get matureMediaBlurSkipBody =>
      '일부 국가에서는 18+ 채널의 이미지와 동영상이 기본적으로 흐리게 표시되며 각 항목을 탭해야 볼 수 있습니다. 매번 탭하지 않으려면 Apple 계정의 연령대를 공유할 수 있습니다. OpenPak은 만 18세 이상인 경우에만 연령대 정보를 받으며, 만 18세 미만인 경우 이 기기에만 보관됩니다.';

  @override
  String get matureMediaBlurSkipBodyGoogle =>
      '일부 국가에서는 18+ 채널의 이미지와 동영상이 기본적으로 흐리게 표시되며 각 항목을 탭해야 볼 수 있습니다. 매번 탭하지 않으려면 Google 계정의 연령대를 공유할 수 있습니다. OpenPak은 만 18세 이상인 경우에만 연령대 정보를 받으며, 만 18세 미만인 경우 이 기기에만 보관됩니다.';

  @override
  String get matureMediaBlurSkipHelpLink => '18+ 콘텐츠에 대해 자세히 알아보기';

  @override
  String get matureMediaBlurSkipButton => '연령대 공유';

  @override
  String get matureMediaBlurSkipFailed =>
      'OpenPak에서 연령대 정보를 사용할 수 없습니다. 나중에 다시 시도해 주세요.';

  @override
  String get matureMediaBlurSkipSourceNotVerified =>
      'Google에서 Google 계정의 연령을 확인하지 않았으므로 OpenPak에서 흐림 처리를 건너뛸 수 없습니다. 각 이미지나 동영상을 탭하여 계속 확인할 수 있습니다.';

  @override
  String get matureMediaBlurSkipInstallFromPlayHint =>
      'Google 계정의 연령대를 공유하려면 Google Play에서 설치한 OpenPak 앱이 필요합니다.';

  @override
  String get matureMediaBlurSkipFinishInPlayHint =>
      '연령대를 공유하기 전에 Google Play에서 한 단계를 더 완료해야 합니다. Play 스토어를 열어 절차를 마친 뒤 돌아와서 \"연령대 공유\"를 다시 누르세요.';

  @override
  String get communityAdultsOnlyMessage => '이 커뮤니티는 성인 전용입니다.';

  @override
  String get ageRangeUnlockDateOfBirthRequired =>
      'OpenPak에서 연령대 정보를 사용하려면 먼저 계정에 생년월일이 등록되어 있어야 합니다.';

  @override
  String get matureContentProceedButton => '계속하기';

  @override
  String get matureContentUnderstandButton => '확인했습니다';

  @override
  String get matureContentOpenLinkButton => '링크 열기';

  @override
  String get sensitiveContentFriendDmLabel => '친구에게 받은 DM';

  @override
  String get sensitiveContentNonFriendDmLabel => '다른 사람의 DM';

  @override
  String get sensitiveContentGuildLabel => '커뮤니티 채널 메시지';

  @override
  String get sensitiveContentFilterShow => '표시';

  @override
  String get sensitiveContentFilterBlur => '흐리게';

  @override
  String get sensitiveContentFilterBlock => '차단';

  @override
  String get sensitiveContentResetButton => '초기화';

  @override
  String get sensitiveContentSaveButton => '저장';

  @override
  String get sensitiveContentAppLockedHint =>
      '여기에서 \"표시\"를 선택하려면 웹이나 데스크톱에서 OpenPak를 열고 설정의 \"개인정보 보호\"로 이동한 다음 \"iPhone 및 iPad에서 18+ 콘텐츠 허용\"을(를) 켜세요.';

  @override
  String chatUploadingAttachmentsSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개의 파일',
      one: '파일 1개',
    );
    return '$_temp0 업로드 중';
  }

  @override
  String chatAttachmentExpiresOn(String date) {
    return '$date 만료';
  }

  @override
  String chatAttachmentExpiresBetween(String start, String end) {
    return '$start ~ $end 사이 만료';
  }

  @override
  String get connectionsTitle => '연결';

  @override
  String connectionsDescription(String productName) {
    return '외부 계정 및 도메인을 $productName 프로필에 연결하세요. 인증된 연결은 프로필에 표시되어 다른 사용자가 볼 수 있습니다.';
  }

  @override
  String get connectionsEmptyTitle => '아직 연결된 계정이 없습니다';

  @override
  String get connectionsEmptyDescriptionBluesky =>
      '프로필에 표시할 Bluesky 계정을 연결하거나 도메인 소유권을 확인하세요.';

  @override
  String get connectionsEmptyDescriptionDomainOnly =>
      '프로필에 표시할 도메인 소유권을 확인하세요.';

  @override
  String get connectionsAddBluesky => '블루스카이';

  @override
  String get connectionsAddDomain => '도메인';

  @override
  String get connectionsAddBlueskyAriaLabel => 'Bluesky 연결 추가';

  @override
  String get connectionsAddDomainAriaLabel => '도메인 연결 추가';

  @override
  String get connectionEdit => '편집';

  @override
  String get connectionRemove => '제거';

  @override
  String get connectionVerifiedLabel => '이 연결은 확인되었습니다.';

  @override
  String get connectionUnverifiedLabel => '이 연결은 확인되지 않았습니다.';

  @override
  String get connectionAddTitle => '연결 추가';

  @override
  String get connectionTypeLabel => '연결 유형';

  @override
  String get connectionHandleLabel => '핸들';

  @override
  String get connectionDomainLabel => '도메인';

  @override
  String get connectionHandlePlaceholder => 'username.bsky.social';

  @override
  String get connectionDomainPlaceholder => 'example.com';

  @override
  String get connectionAlreadyExists => '이미 연결된 계정입니다.';

  @override
  String get connectionConnectBluesky => 'Bluesky로 연결';

  @override
  String get connectionContinue => '계속';

  @override
  String get connectionVerifyTitle => '연결 확인';

  @override
  String get connectionVerifyInstructions => '아래 레코드를 사용하여 도메인 소유권을 증명하세요.';

  @override
  String get connectionDnsRecordTitle => 'DNS TXT 레코드';

  @override
  String get connectionDnsHostLabel => '호스트';

  @override
  String get connectionDnsValueLabel => '값';

  @override
  String get connectionCopyHost => '호스트 복사';

  @override
  String get connectionCopyValue => '값 복사';

  @override
  String get connectionCopied => '복사됨!';

  @override
  String get connectionTokenFileTitle => '토큰 파일 제공';

  @override
  String get connectionTokenFileDescription =>
      '**fluxer-verification**을 다운로드하여 **.well-known** 폴더에 배치하면 도메인을 확인할 수 있습니다.';

  @override
  String get connectionTokenFileDownload => 'fluxer-verification 다운로드';

  @override
  String connectionTokenFileMeta(String dnsUrl) {
    return '이 파일에는 **$dnsUrl**에서 가져올 인증 토큰이 포함되어 있습니다.';
  }

  @override
  String get connectionSaveTokenDialogTitle => 'fluxer-verification 저장';

  @override
  String get connectionVerifyButton => '인증하기';

  @override
  String get connectionBack => '뒤로';

  @override
  String get connectionEditTitle => '연결 편집';

  @override
  String get connectionEditDescription => '내 프로필에서 이 연결을 볼 수 있는 사람을 선택하세요.';

  @override
  String get connectionVisibilityEveryone => '모든 사람';

  @override
  String get connectionVisibilityEveryoneDesc =>
      '내 프로필에서 이 연결을 모든 사람이 볼 수 있도록 허용';

  @override
  String get connectionVisibilityFriends => '친구';

  @override
  String get connectionVisibilityFriendsDesc => '친구가 이 연결을 볼 수 있도록 허용합니다';

  @override
  String get connectionVisibilityCommunityMembers => '커뮤니티 멤버';

  @override
  String get connectionVisibilityCommunityMembersDesc =>
      '내가 속한 커뮤니티의 멤버가 이 연결을 볼 수 있도록 허용합니다';

  @override
  String get connectionRemoveTitle => '연결 해제';

  @override
  String get connectionRemoveDescription => '이 연결을 삭제하시겠습니까? 이 작업은 되돌릴 수 없습니다.';

  @override
  String get connectionRemoveConfirm => '제거';

  @override
  String get connectionsLoadError => '연결을 로드하지 못했습니다.';

  @override
  String get connectionsReorderError => '순서 업데이트 실패';

  @override
  String get connectionInitiateFailed => '확인 시작 불가. 다시 시도하세요.';

  @override
  String get connectionVerifyFailed => '확인 불가. DNS 레코드를 확인하고 다시 시도하세요.';

  @override
  String get connectionBlueskyAuthorizeFailed => 'Bluesky 인증 시작 불가.';

  @override
  String get connectionUpdateFailed => '연결 업데이트 불가';

  @override
  String get connectionRemoveFailed => '연결 삭제 불가';

  @override
  String get connectionTokenSavedToast => 'fluxer-verification 저장됨';

  @override
  String get connectionTokenSaveFailedToast => '파일 저장 불가';

  @override
  String get connectionEnterHandle => 'Bluesky 핸들을 입력하세요.';

  @override
  String get connectionEnterDomain => '도메인을 입력하세요.';

  @override
  String get connectionsEmptyDescriptionAccounts =>
      '계정을 연결하거나 도메인 소유권을 인증하여 프로필에 표시하세요.';

  @override
  String connectionsAddProviderAriaLabel(String providerName) {
    return '$providerName 연결 추가';
  }

  @override
  String connectionConnectWithProvider(String providerName) {
    return '$providerName 연결하기';
  }

  @override
  String connectionProviderInstructions(String providerName) {
    return '브라우저에서 $providerName 페이지가 열립니다. 해당 페이지에서 로그인하여 계정을 연결하세요.';
  }

  @override
  String connectionProviderAuthorizeFailed(String providerName) {
    return '$providerName 인증을 시작하지 못했습니다.';
  }

  @override
  String get connectionUnavailable => '더 이상 사용할 수 없음';

  @override
  String get lookAndFeelThemeSectionTitle => '테마';

  @override
  String get lookAndFeelThemeSectionDescription =>
      '시스템, 어둡게, 석탄색 또는 밝은 모양 중에서 선택하세요.';

  @override
  String get lookAndFeelHdrSectionTitle => '높은 동적 범위';

  @override
  String get lookAndFeelHdrSectionDescription =>
      'HDR 지원 모니터에서 HDR 이미지가 표시되는 방식을 제어합니다.';

  @override
  String get lookAndFeelHdrFullName => '풀 다이내믹 레인지';

  @override
  String get lookAndFeelHdrFullDescription => 'HDR 이미지를 최대 밝기 및 색상 범위로 표시합니다.';

  @override
  String get lookAndFeelHdrStandardName => '표준 범위';

  @override
  String get lookAndFeelHdrStandardDescription =>
      'HDR 이미지를 표준 범위로 톤 매핑하여 최고 밝기를 줄입니다.';

  @override
  String get lookAndFeelHdrDisplayModeLabel => 'HDR 디스플레이 모드';

  @override
  String get lookAndFeelThemeDark => '다크 테마';

  @override
  String get lookAndFeelThemeDarkLegacy => '다크 테마(기존)';

  @override
  String get lookAndFeelThemeCoal => '석탄 테마';

  @override
  String get lookAndFeelThemeLight => '라이트 테마';

  @override
  String get lookAndFeelThemeSystem => '시스템 테마';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesLabel => '기기 간 테마 동기화';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesDescription =>
      '활성화하면 테마 변경 사항이 모든 기기로 동기화됩니다. 비활성화하면 이 기기에서 자체 테마 설정을 사용합니다.';

  @override
  String get lookAndFeelSyncThemeAcrossDevicesSystemDescription =>
      '시스템 테마는 이 기기에서 시스템의 기본 설정을 추적하기 위해 동기화를 자동으로 비활성화합니다.';

  @override
  String get lookAndFeelUseSystemDynamicColorsLabel => 'Material You 색상 사용';

  @override
  String get lookAndFeelUseSystemDynamicColorsDescription =>
      '기기의 시스템 색상으로 테마 색조를 맞춥니다.';

  @override
  String get lookAndFeelThemeSyncFailed => '테마를 계정으로 동기화할 수 없습니다. 다시 시도해 주세요.';

  @override
  String get lookAndFeelThemeColorsTitle => '테마 색상';

  @override
  String get lookAndFeelThemeColorsConfigureDescription =>
      '이 기기에서 테마 색상을 하나씩 맞춤 설정합니다.';

  @override
  String lookAndFeelThemeColorsEditingMode(String mode) {
    return '$mode 편집 중';
  }

  @override
  String get lookAndFeelThemeColorsSyncSectionTitle => 'Theme Studio 동기화';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioLabel => 'Theme Studio의 색상 사용';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioDescription =>
      '켜면 데스크톱 Theme Studio에서 변경한 색상이 이 기기에도 적용됩니다. 끄면 이 기기는 자체 색상을 유지합니다.';

  @override
  String get lookAndFeelThemeColorsSyncToStudioLabel =>
      '색상 변경 사항을 Theme Studio로 보내기';

  @override
  String get lookAndFeelThemeColorsSyncToStudioDescription =>
      '켜면 여기서 변경한 색상이 다른 기기의 Theme Studio에 동기화됩니다. 끄면 데스크톱 Theme Studio는 자체 색상을 유지합니다.';

  @override
  String get lookAndFeelThemeColorsSyncFromStudioOffBanner =>
      '데스크톱 Theme Studio의 색상 변경 사항이 이 기기에 적용되지 않습니다.';

  @override
  String get lookAndFeelThemeColorsEssentialSectionTitle => '주요 색상';

  @override
  String get lookAndFeelThemeColorsChatBackgroundWallpaperNote =>
      '채팅 배경화면을 설정한 경우 이 색상은 보이지 않습니다.';

  @override
  String lookAndFeelThemeColorsResetForMode(String mode) {
    return '$mode의 모든 색상 초기화';
  }

  @override
  String get lookAndFeelThemeColorsResetConfirmTitle => '테마 색상을 초기화할까요?';

  @override
  String lookAndFeelThemeColorsResetConfirmBody(String mode) {
    return '이 기기에서 $mode에 적용한 맞춤 색상이 모두 삭제됩니다.';
  }

  @override
  String get lookAndFeelThemeColorsGroupBrandButtons => '브랜드 및 버튼';

  @override
  String get lookAndFeelThemeColorsGroupChatSurfaces => '채팅 및 메시지';

  @override
  String get lookAndFeelThemeColorsGroupSidebars => '사이드바 및 탐색';

  @override
  String get lookAndFeelThemeColorsGroupText => '텍스트';

  @override
  String get lookAndFeelThemeColorsGroupHeaders => '헤더';

  @override
  String get lookAndFeelThemeColorsGroupStatus => '상태';

  @override
  String get lookAndFeelThemeColorsGroupEmbedsMarkup => '임베드 및 멘션';

  @override
  String get lookAndFeelThemeColorsGroupAccentsAlerts => '강조 및 알림';

  @override
  String get lookAndFeelThemeColorsGroupControls => '표면 및 컨트롤';

  @override
  String get lookAndFeelChatFontScalingTitle => '채팅 글자 크기';

  @override
  String get lookAndFeelChatFontScalingDescription => '채팅 영역의 글자 크기를 조절합니다.';

  @override
  String get lookAndFeelChatFontSizeLabel => '채팅 글자 크기';

  @override
  String get lookAndFeelAppZoomTitle => '앱 확대/축소 수준';

  @override
  String get lookAndFeelAppZoomDescription => '앱 확대/축소 수준을 조정합니다.';

  @override
  String get lookAndFeelChatWallpaperTitle => '채팅 배경화면';

  @override
  String get lookAndFeelChatWallpaperDescription =>
      '채팅 배경을 선택하세요. 이 배경은 이 기기에 저장됩니다.';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyTooltip => '이 설정은 이 기기에 유지됩니다';

  @override
  String get lookAndFeelChatWallpaperLocalOnlyToast =>
      '채팅 배경화면은 이 기기에만 저장되며 다른 기기로 동기화되지 않습니다.';

  @override
  String get lookAndFeelChatWallpaperDefaultLabel => '기본';

  @override
  String get lookAndFeelChatWallpaperCustomLabel => '사용자 지정 이미지';

  @override
  String get lookAndFeelChatWallpaperStarfieldLabel => '별무리';

  @override
  String lookAndFeelChatWallpaperColorLabel(String id) {
    return '색상 $id';
  }

  @override
  String lookAndFeelChatWallpaperGradientLabel(String id) {
    return '그라데이션 $id';
  }

  @override
  String get lookAndFeelChatWallpaperDimLabel => '배경 화면 어둡게';

  @override
  String get lookAndFeelChatWallpaperPickFailed => '이미지를 배경화면으로 설정할 수 없습니다.';

  @override
  String get lookAndFeelMessagesSectionTitle => '메시지';

  @override
  String get lookAndFeelMessagesSectionDescription =>
      '채팅 채널에서 메시지가 표시되는 방식을 선택하세요.';

  @override
  String get lookAndFeelMessageGroupSpacingLabel => '메시지 그룹 간 간격';

  @override
  String lookAndFeelMessageGroupSpacingValue(int spacing) {
    return '${spacing}px';
  }

  @override
  String lookAndFeelPixelsAccessibleValue(int value) {
    return '$value픽셀';
  }

  @override
  String get lookAndFeelMessageDisplayModeLabel => '메시지 표시 모드';

  @override
  String get lookAndFeelMessageDisplayComfyName => '편안하게';

  @override
  String get lookAndFeelMessageDisplayComfyDescription =>
      '메시지 사이 여백이 넉넉하고 구분이 명확한 레이아웃입니다.';

  @override
  String get lookAndFeelMessageDisplayDenseName => '좁게';

  @override
  String get lookAndFeelMessageDisplayDenseDescription =>
      '메시지 간격을 최소화하여 더 많은 메시지를 볼 수 있습니다.';

  @override
  String get lookAndFeelHideUserAvatarsLabel => '사용자 아바타 숨기기';

  @override
  String get lookAndFeelInterfaceTitle => '인터페이스';

  @override
  String get lookAndFeelInterfaceDescription => '인터페이스 요소 및 동작을 사용자 지정합니다.';

  @override
  String get lookAndFeelChannelTypingIndicatorsTitle => '채널 목록 입력 중 표시';

  @override
  String get lookAndFeelChannelTypingIndicatorsDescription =>
      '채널에서 누군가 입력 중일 때 채널 목록에 입력 표시기가 나타나는 방식을 선택합니다.';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsName => '입력 중 표시 및 아바타';

  @override
  String get lookAndFeelChannelTypingIndicatorAvatarsDescription =>
      '채널 목록에서 사용자 아바타와 함께 입력 중 표시기 보이기';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyName => '입력 중 표시만';

  @override
  String get lookAndFeelChannelTypingIndicatorOnlyDescription =>
      '아바타 없이 입력 중 표시만 보기';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenName => '숨김';

  @override
  String get lookAndFeelChannelTypingIndicatorHiddenDescription =>
      '채널 목록에서 입력 중 표시 안 함';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorLabel =>
      '선택한 채널에 입력 표시';

  @override
  String get lookAndFeelShowSelectedChannelTypingIndicatorDescription =>
      '비활성화(기본값)하면 현재 보고 있는 채널에 입력 표시기가 나타나지 않습니다.';

  @override
  String get lookAndFeelTypingIndicatorPreviewChannelName => '일반';

  @override
  String get lookAndFeelKeyboardHintsTitle => '키보드 힌트';

  @override
  String get lookAndFeelKeyboardHintsDescription =>
      '툴팁에 키보드 단축키 힌트가 표시되는지 여부를 제어합니다.';

  @override
  String get lookAndFeelHideKeyboardHintsLabel => '툴팁에서 키보드 힌트 숨기기';

  @override
  String get lookAndFeelHideKeyboardHintsDescription =>
      '활성화하면 툴팁 팝업에서 단축키 배지가 숨겨집니다.';

  @override
  String get lookAndFeelGuildSidebarTitle => '서버 사이드바';

  @override
  String get lookAndFeelGuildSidebarDescription =>
      '서버 사이드바에서 직접 메시지를 표시하는 방법을 구성합니다.';

  @override
  String guildUnavailableOutageTooltip(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개의 커뮤니티가 플럭스 커패시터 오작동으로 인해 일시적으로 사용할 수 없습니다.',
      one: '1개의 커뮤니티가 플럭스 커패시터 오작동으로 인해 일시적으로 사용할 수 없습니다.',
    );
    return '$_temp0';
  }

  @override
  String get communityTemporarilyUnavailable => '커뮤니티를 일시적으로 이용할 수 없습니다';

  @override
  String get guildUnavailableDescription => '문제가 발생했습니다. 해결 중입니다.';

  @override
  String get guildNotFoundTitle => '찾으시는 커뮤니티가 아닌 것 같아요.';

  @override
  String get guildNotFoundDescription => '찾으시는 커뮤니티가 삭제되었거나 접근 권한이 없을 수 있습니다.';

  @override
  String guildStaffOnlyAccessibleNagbar(
    String communityName,
    String productName,
  ) {
    return '$communityName은(는) 현재 $productName 직원만 이용할 수 있습니다';
  }

  @override
  String get guildNavbarTemporarilyUnavailable => '일시적으로 이용 불가';

  @override
  String get lookAndFeelCollapseDMsLabel => 'DM을 폴더로 축소';

  @override
  String lookAndFeelCollapseDMsDescription(String productName) {
    return '활성화하면 서버 사이드바의 읽지 않은 DM이 $productName 버튼 폴더로 축소됩니다. 폴더를 확장하거나 축소하려면 DM 페이지에서 $productName 버튼을 클릭하세요.';
  }

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelLabel =>
      '커뮤니티를 열 때 마지막 채널로 이동';

  @override
  String get lookAndFeelOpenCommunitiesToLastChannelDescription =>
      '커뮤니티를 탭하면 그곳에서 마지막으로 본 채널로 바로 이동합니다. 오른쪽으로 스와이프하면 채널 목록이 표시됩니다.';

  @override
  String get lookAndFeelChannelListSectionTitle => '채널 목록';

  @override
  String get lookAndFeelChannelListSectionDescription =>
      '채널 목록에서 음소거된 채널의 읽지 않은 메시지 표시 동작을 제어합니다.';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsLabel =>
      '음소거한 채널에 읽지 않은 메시지 표시';

  @override
  String get lookAndFeelShowFadedUnreadOnMutedChannelsDescription =>
      '활성화하면 음소거된 채널 왼쪽에 흐릿한 읽지 않음 표시기가 표시됩니다. 멘션은 이 설정과 관계없이 항상 표시됩니다.';

  @override
  String get lookAndFeelActiveNowSectionTitle => '활동 중';

  @override
  String get lookAndFeelActiveNowSectionDescription =>
      '앱 전체에서 지금 활동 중이 표시되는 방식을 제어합니다.';

  @override
  String get lookAndFeelShowActiveNowLabel => '홈 화면에 지금 활동 중 표시';

  @override
  String get lookAndFeelShowActiveNowDescription =>
      '홈 화면에 지금 활동 중을 표시하면 음성 채널에 있는 친구를 확인할 수 있습니다. 미리보기, 채널 정보, 이미 참여 중인 사람, 빠르게 참여하는 방법까지 볼 수 있습니다.';

  @override
  String get lookAndFeelFavoritesSectionTitle => '즐겨찾기';

  @override
  String get lookAndFeelFavoritesSectionDescription =>
      '앱 전체에서 즐겨찾기의 표시 여부를 제어합니다.';

  @override
  String get lookAndFeelEnableFavoritesLabel => '즐겨찾기 사용';

  @override
  String get lookAndFeelEnableFavoritesDescription =>
      '활성화하면 채널을 즐겨찾기에 추가할 수 있으며 즐겨찾기 섹션에 표시됩니다. 비활성화하면 즐겨찾기 관련 UI 요소(버튼, 메뉴 항목)가 모두 숨겨집니다. 기존 즐겨찾기는 유지됩니다.';

  @override
  String get favoritesTitle => '즐겨찾기';

  @override
  String get favoritesEmptyTitle => '아직 즐겨찾기가 없습니다';

  @override
  String get favoritesEmptyDescription => '채팅 헤더에서 채널을 별표 표시하여 여기에 보관하세요.';

  @override
  String get favoritesWelcomeTitle => '즐겨찾기에 오신 것을 환영합니다';

  @override
  String get favoritesWelcomeDescription =>
      '자주 사용하는 채널, DM, 그룹을 빠르게 확인할 수 있는 나만의 공간입니다. 채널에서 별표를 눌러 여기에 추가하세요.';

  @override
  String get favoritesWelcomeTip => '마음에 들지 않으세요? 언제든지 끌 수 있습니다.';

  @override
  String get favoritesDisableButton => '즐겨찾기 비활성화';

  @override
  String get favoritesAddedToast => '즐겨찾기에 추가됨';

  @override
  String get favoritesRemovedToast => '즐겨찾기에서 삭제됨';

  @override
  String get favoritesHiddenToast => '즐겨찾기 숨김';

  @override
  String get favoritesMute => '즐겨찾기 알림 끄기';

  @override
  String get favoritesUnmute => '즐겨찾기 알림 켜기';

  @override
  String get favoritesHeaderMenu => '즐겨찾기 메뉴';

  @override
  String get favoritesCreateCategory => '카테고리 만들기';

  @override
  String get favoritesCategoryNameLabel => '카테고리 이름';

  @override
  String get favoritesHideMutedChannels => '음소거된 채널 숨기기';

  @override
  String get favoritesShowMutedChannels => '음소거한 채널 표시';

  @override
  String get favoritesSetNickname => '별명 설정';

  @override
  String get favoritesNicknameLabel => '닉네임';

  @override
  String get favoritesSaveNickname => '별명 저장';

  @override
  String get favoritesMoveToCategory => '카테고리로 이동';

  @override
  String get favoritesUncategorized => '미분류';

  @override
  String get favoritesOtherCategory => '기타';

  @override
  String get favoritesRemoveFromFavorites => '즐겨찾기에서 삭제';

  @override
  String get favoritesAddToFavorites => '즐겨찾기에 추가';

  @override
  String get favoritesAddToSavedMedia => '저장된 미디어에 추가';

  @override
  String get favoritesRemoveFromSavedMedia => '저장된 미디어에서 제거';

  @override
  String get favoritesAddToUrlOnlyGifFavorites => 'URL 전용 GIF 즐겨찾기에 추가';

  @override
  String get favoritesRemoveFromUrlOnlyGifFavorites => 'URL 전용 GIF 즐겨찾기에서 제거';

  @override
  String get savedMediaAddTitle => '저장된 미디어에 추가';

  @override
  String get savedMediaFormNameLabel => '이름';

  @override
  String get savedMediaFormNameHint => '내 멋진 미디어';

  @override
  String get savedMediaFormAltTextLabel => '대체 텍스트';

  @override
  String get savedMediaFormAltTextHint => '미디어를 설명해 주세요';

  @override
  String get savedMediaFormTagsLabel => '태그';

  @override
  String get savedMediaFormTagsHint => '재미, 반응, 업무';

  @override
  String get savedMediaSaveError => '저장된 미디어를 업데이트할 수 없습니다.';

  @override
  String get savedMediaNameRequired => '이름을 입력해 주세요.';

  @override
  String get savedMediaEdit => '편집';

  @override
  String get savedMediaEditTitle => '저장된 미디어 편집';

  @override
  String get savedMediaDeleteTitle => '저장된 미디어 삭제';

  @override
  String savedMediaDeleteConfirm(String name) {
    return '저장된 미디어에서 \"$name\"을(를) 삭제할까요?';
  }

  @override
  String get savedMediaDeleteFailed => '저장된 미디어를 삭제하지 못했습니다.';

  @override
  String get savedMediaSearchHint => '저장된 미디어 검색';

  @override
  String get savedMediaUnavailableTitle => '저장된 미디어를 사용할 수 없음';

  @override
  String get savedMediaUnavailableBody => '잠시 후에 다시 시도해 주세요.';

  @override
  String get savedMediaEmptyTitle => '저장된 미디어 없음';

  @override
  String get savedMediaEmptyBody => '메시지의 미디어를 저장하면 여기에 표시됩니다.';

  @override
  String get savedMediaNoResultsTitle => '결과 없음';

  @override
  String get savedMediaNoResultsBody => '다른 검색어나 필터를 사용해 보세요.';

  @override
  String get savedMediaFilterAll => '전체';

  @override
  String get savedMediaFilterImages => '이미지';

  @override
  String get savedMediaFilterVideos => '동영상';

  @override
  String get savedMediaFilterAudio => '오디오';

  @override
  String get savedMediaFilterGifs => 'GIF';

  @override
  String get savedMediaGifBadge => 'GIF';

  @override
  String get gifFavoriteFirstTimeTitle => 'GIF 즐겨찾기를 어떻게 저장할까요?';

  @override
  String get gifFavoriteFirstTimeDescription =>
      '별표 표시한 GIF를 URL만 저장된 즐겨찾기로 저장하거나 저장된 미디어에 업로드할 수 있습니다. 사용 방식에 맞는 것을 선택하세요. 설정 > 고급 > 미디어에서 언제든지 변경할 수 있습니다.';

  @override
  String get gifFavoriteFirstTimeUrlOnlyDetails =>
      'URL 전용 즐겨찾기(기본값): 기기 간 동기화되며, 업로드되지 않고 저장된 미디어에 포함되지 않습니다. 원본 미디어가 호스트에서 삭제될 경우 사라질 수 있습니다.';

  @override
  String get gifFavoriteFirstTimeSavedMediaDetails =>
      '저장된 미디어: 업로드, 태그 지정, 검색 및 영구 저장이 가능하지만 저장된 미디어 제한에 포함됩니다.';

  @override
  String get gifFavoriteFirstTimeHint => '한 번만 여쭤볼게요.';

  @override
  String get gifFavoriteFirstTimeUseUrlOnly => 'URL만 사용 (권장)';

  @override
  String get gifFavoriteFirstTimeUseSavedMedia => '저장된 미디어 사용';

  @override
  String get favoritesHideConfirmTitle => '즐겨찾기 숨기기';

  @override
  String get favoritesHideConfirmDescription =>
      '이렇게 하면 버튼 및 메뉴 항목을 포함한 모든 즐겨찾기 관련 UI 요소가 숨겨집니다. 기존 즐겨찾기는 유지되며 언제든지 설정 > 고급 > 모양에서 다시 활성화할 수 있습니다.';

  @override
  String get favoritesDirectMessageSubtitle => 'DM';

  @override
  String get messagesMediaDisplayGroupTitle => '표시';

  @override
  String get messagesMediaDisplayGroupDescription =>
      '메시지, 미디어 및 기타 콘텐츠가 표시되는 방식을 제어합니다.';

  @override
  String get messagesMediaMediaGroupTitle => '미디어';

  @override
  String get messagesMediaMediaGroupDescription =>
      '미디어 크기 기본 설정 및 버튼을 사용자 지정합니다.';

  @override
  String get messagesMediaInputGroupTitle => '입력';

  @override
  String get messagesMediaInputGroupDescription => '메시지 입력 설정을 사용자 지정합니다.';

  @override
  String get messagesMediaSidebarGroupTitle => '사이드바';

  @override
  String get messagesMediaSidebarGroupDescription =>
      '커뮤니티 사이드바가 표시되는 방식을 구성합니다.';

  @override
  String get messagesMediaDefaultHideMutedChannelsLabel => '음소거된 채널 기본 숨기기';

  @override
  String get messagesMediaDefaultHideMutedChannelsDescription =>
      '새 커뮤니티에 참여할 때 사이드바에서 음소거된 채널을 자동으로 숨깁니다.';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableTitle =>
      '음소거된 채널을 기본으로 숨길까요?';

  @override
  String get messagesMediaDefaultHideMutedChannelsEnableDescription =>
      '새로 가입하는 커뮤니티의 음소거된 채널은 자동으로 숨겨집니다. 이 설정을 기존 모든 커뮤니티에도 적용하시겠어요?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableTitle =>
      '음소거된 채널을 기본적으로 숨기지 않을까요?';

  @override
  String get messagesMediaDefaultHideMutedChannelsDisableDescription =>
      '새로 가입하는 커뮤니티에서는 음소거된 채널이 더 이상 자동으로 숨겨지지 않습니다. 기존 커뮤니티의 음소거된 채널도 모두 표시하시겠어요?';

  @override
  String get messagesMediaDefaultHideMutedChannelsApplyAllAction =>
      '모든 커뮤니티에 적용';

  @override
  String get messagesMediaDefaultHideMutedChannelsShowAllAction =>
      '모든 커뮤니티에 표시';

  @override
  String get messagesMediaDefaultHideMutedChannelsNewOnlyAction => '새로운 커뮤니티만';

  @override
  String get messagesMediaDisplaySectionTitle => '미디어 표시';

  @override
  String get messagesMediaDisplaySectionDescription =>
      '이미지, 동영상 및 기타 미디어가 표시되는 방식을 제어합니다. 모든 미디어는 크기가 조정되고 변환됩니다. 미리 보기로 압축할 수 없는 매우 큰 파일은 이러한 설정에 관계없이 포함되지 않습니다.';

  @override
  String get messagesMediaDisplayInlineEmbedLabel => '채팅에 링크로 게시될 때';

  @override
  String messagesMediaDisplayInlineAttachmentLabel(String productName) {
    return '$productName에 직접 업로드할 때';
  }

  @override
  String get messagesMediaLinkPreviewsSectionTitle => '링크 미리보기';

  @override
  String get messagesMediaLinkPreviewsSectionDescription =>
      '채팅에서 웹사이트 링크가 미리 보기되는 방식을 제어합니다.';

  @override
  String get messagesMediaLinkPreviewsToggleLabel => '임베드 표시 및 웹사이트 링크 미리보기';

  @override
  String get messagesMediaReactionsSectionTitle => '반응';

  @override
  String get messagesMediaReactionsSectionDescription => '메시지에서 이모티콘 반응 설정';

  @override
  String get messagesMediaReactionsToggleLabel => '메시지에 이모티콘 반응 표시';

  @override
  String get messagesMediaSpoilersSectionTitle => '스포일러 콘텐츠';

  @override
  String get messagesMediaSpoilersSectionDescription => '스포일러 콘텐츠 표시 방식 제어';

  @override
  String get messagesMediaSpoilersRadioLabel => '스포일러 콘텐츠 표시';

  @override
  String get messagesMediaSpoilersOnClickName => '클릭 시';

  @override
  String get messagesMediaSpoilersOnClickDescription => '클릭하면 스포일러 콘텐츠 표시';

  @override
  String get messagesMediaSpoilersIfModeratorName => '내가 관리하는 채널';

  @override
  String get messagesMediaSpoilersIfModeratorDescription =>
      '메시지 관리 권한이 있는 채널에서는 항상 스포일러 콘텐츠를 표시합니다.';

  @override
  String get messagesMediaSpoilersAlwaysName => '항상';

  @override
  String get messagesMediaSpoilersAlwaysDescription => '스포일러 콘텐츠 항상 표시';

  @override
  String get messagesMediaSizeSectionTitle => '미디어 크기 설정';

  @override
  String get messagesMediaSizeSectionDescription =>
      '포함된 미디어 및 첨부된 미디어의 최대 표시 크기를 사용자 지정합니다. 작은 크기는 화면 공간을 덜 사용하고, 큰 크기는 더 많은 세부 정보를 표시합니다.';

  @override
  String get messagesMediaSizeEmbedLabel => '링크에서 가져온 미디어(포함)';

  @override
  String get messagesMediaSizeAttachmentLabel => '업로드된 첨부 파일';

  @override
  String get messagesMediaSizeCompactName => '작게 (400x300)';

  @override
  String get messagesMediaSizeCompactDescription => '더 작은 미디어 크기';

  @override
  String get messagesMediaSizeComfortableName => '편안하게 (550x400)';

  @override
  String get messagesMediaSizeComfortableDescription =>
      '더 많은 세부 정보가 포함된 더 큰 미디어 크기';

  @override
  String get messagesMediaGifsSectionTitle => 'GIF 동작';

  @override
  String get messagesMediaGifsSectionDescription => '채팅에 GIF가 삽입되는 방식 제어';

  @override
  String get messagesMediaGifsAutoSendLabel => '선택 시 GIF 자동 전송';

  @override
  String get messagesMediaCameraUploadsSectionTitle => '카메라 업로드';

  @override
  String get messagesMediaCameraUploadsSectionDescription =>
      '앱 카메라로 찍은 사진과 동영상을 기기에 저장할지 선택하세요';

  @override
  String get messagesMediaCameraUploadsSaveToDeviceLabel => '기기에 저장';

  @override
  String get messagesMediaAutocompleteSectionTitle => '표현 자동 완성 (콜론 자동 완성)';

  @override
  String get messagesMediaAutocompleteSectionDescription =>
      '콜론을 입력할 때 표현 자동 완성에 표시되는 내용 제어. 기본 설정을 일치하도록 제안 표시 사용자 지정.';

  @override
  String get messagesMediaAutocompleteDefaultEmojisLabel =>
      '표현 자동 완성에 기본 이모티콘 표시';

  @override
  String get messagesMediaAutocompleteCustomEmojisLabel =>
      '표현 자동 완성에 맞춤 이모티콘 표시';

  @override
  String get messagesMediaAutocompleteStickersLabel => '표현 자동 완성에 스티커 표시';

  @override
  String get messagesMediaAutocompleteSavedMediaLabel => '표현 자동 완성에 저장된 미디어 표시';

  @override
  String get accessibilitySaturationTitle => '채도';

  @override
  String get accessibilityVisualGroupTitle => '시각';

  @override
  String get accessibilityAlwaysUnderlineLinksLabel => '링크 항상 밑줄 표시';

  @override
  String get accessibilityShowAltTextOnImagesLabel => '이미지에 대체 텍스트 표시';

  @override
  String get accessibilityShowAltTextOnImagesDescription =>
      '이미지에 대체 텍스트가 있는 경우 이미지 아래에 표시합니다.';

  @override
  String get accessibilityDimStrikethroughTextLabel => '취소선 텍스트 흐리게 표시';

  @override
  String get accessibilityDmMessagePreviewGroupTitle => 'DM 메시지 미리보기';

  @override
  String get accessibilityDmMessagePreviewModeLabel => 'DM 메시지 미리보기 모드';

  @override
  String get accessibilityDmMessagePreviewAllName => '모든 메시지';

  @override
  String get accessibilityDmMessagePreviewAllDescription =>
      '모든 DM 대화의 메시지 미리보기 표시';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyName => '읽지 않은 DM만';

  @override
  String get accessibilityDmMessagePreviewUnreadOnlyDescription =>
      '읽지 않은 메시지가 있는 DM에 대해서만 메시지 미리보기 표시';

  @override
  String get accessibilityDmMessagePreviewNoneName => '없음';

  @override
  String get accessibilityDmMessagePreviewNoneDescription =>
      'DM 목록에서 메시지 미리보기를 표시하지 않음';

  @override
  String get accessibilityScreenReaderGroupTitle => '화면 낭독기';

  @override
  String accessibilityScreenReaderGroupDescription(String productName) {
    return '화면 읽기 프로그램에서 $productName 작동 방식을 제어합니다.';
  }

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesLabel => '새 메시지 읽어주기';

  @override
  String get accessibilityScreenReaderAnnounceNewMessagesDescription =>
      '열려 있는 채널에 새 메시지가 도착하면 화면 낭독기가 메시지를 읽어줍니다. 알림 소리에는 영향을 주지 않습니다.';

  @override
  String get accessibilityTtsGroupTitle => '텍스트 음성 변환';

  @override
  String get accessibilityTtsGroupDescription => '음성 텍스트 속도를 선택하세요.';

  @override
  String get accessibilityTtsSpeechPlaybackSpeedLabel => '음성 재생 속도';

  @override
  String get accessibilityTtsPlaySampleLabel => '샘플 재생';

  @override
  String get accessibilityTtsSilenceSampleLabel => '샘플 중지';

  @override
  String get accessibilityPreviewButtonLabel => '미리보기 버튼';

  @override
  String accessibilityPreviewLinksMessage(String linkPreviewExampleUrl) {
    return '링크가 이렇게 표시됩니다: $linkPreviewExampleUrl';
  }

  @override
  String get accessibilityPreviewUserName => '미리보기 사용자';

  @override
  String get accessibilityKeyboardGroupTitle => '키보드';

  @override
  String get accessibilityShowTextareaFocusRingLabel => '채팅 입력창에 포커스 링 표시';

  @override
  String get accessibilityEscapeExitsKeyboardModeLabel => 'Esc 키로 키보드 모드 종료';

  @override
  String get accessibilityShowContextMenuShortcutsLabel => '상황별 메뉴 단축키 표시';

  @override
  String get accessibilityConfirmBeforeStartingCallsLabel => '통화 시작 전 확인';

  @override
  String get accessibilityAnimationGroupTitle => '애니메이션';

  @override
  String get accessibilityReducedMotionActiveNote =>
      '동작 줄이기가 켜져 있어 콘텐츠 애니메이션이 기본적으로 일시 중지됩니다. 계속 재생하려면 언제든지 다시 켤 수 있습니다.';

  @override
  String get accessibilityPlayAnimatedEmojisLabel => '움직이는 이모티콘 재생';

  @override
  String get accessibilityAutoPlayGifsMobileLabel => 'GIF 자동 재생';

  @override
  String accessibilityAutoPlayGifsDesktopLabel(String productName) {
    return '$productName이(가) 포커스되면 GIF 자동 재생';
  }

  @override
  String get accessibilityPlayingDespiteReducedMotion =>
      '동작 줄이기 설정에도 애니메이션 재생 중.';

  @override
  String get accessibilityPausedEmojiByReducedMotion =>
      '동작 줄이기로 인해 일시 중지되었습니다. 켜면 움직이는 이모티콘이 계속 재생됩니다.';

  @override
  String get accessibilityPausedGifByReducedMotion =>
      '동작 줄이기로 인해 일시 중지되었습니다. 켜면 GIF가 계속 재생됩니다.';

  @override
  String get accessibilityStickerAnimationsTitle => '스티커 애니메이션';

  @override
  String get accessibilityStickerAnimationPreferenceLabel => '스티커 애니메이션 설정';

  @override
  String get accessibilityStickerAlwaysAnimateName => '항상 애니메이션 사용';

  @override
  String get accessibilityStickerAlwaysAnimateDescription => '스티커는 항상 움직입니다';

  @override
  String get accessibilityStickerAnimateOnInteractionName => '상호작용 시 애니메이션 재생';

  @override
  String get accessibilityStickerAnimateOnPressDescription => '스티커를 누르면 움직입니다';

  @override
  String get accessibilityStickerAnimateOnHoverDescription =>
      '스티커에 마우스를 올리거나 상호작용하면 움직입니다';

  @override
  String get accessibilityStickerNeverAnimateName => '애니메이션 사용 안 함';

  @override
  String get accessibilityStickerNeverAnimateDescription => '스티커는 움직이지 않습니다';

  @override
  String get accessibilityStickersAlwaysDespiteReducedMotion =>
      '동작 줄이기 설정에도 항상 애니메이션 재생.';

  @override
  String get accessibilityStickersReducedMotionHint =>
      '동작 줄이기가 활성화되면 스티커는 상호 작용 시에만 움직입니다. 항상 애니메이션을 선택하여 이 설정을 재정의할 수 있습니다.';

  @override
  String get accessibilityStickersDefaultsOnMobile =>
      '배터리 수명 보존을 위해 모바일에서는 상호작용 시 애니메이션이 기본으로 적용됩니다.';

  @override
  String get accessibilityMotionGroupTitle => '움직임';

  @override
  String get accessibilitySyncReducedMotionWithSystemLabel =>
      '시스템과 동작 줄이기 설정 동기화';

  @override
  String get accessibilitySyncReducedMotionWithSystemDescription =>
      '이 기기의 시스템 동작 줄이기 설정을 사용하거나 아래에서 직접 조정하세요.';

  @override
  String get accessibilityReducedMotionOverrideLabel => '동작 줄이기';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedLabel =>
      '비활성 창에서도 모든 상호 작용 유지';

  @override
  String get accessibilityStayInteractiveWhenUnfocusedDescription =>
      '창이 포커스되지 않은 상태에서도 마우스 오버 효과와 메시지 작업 버튼이 계속 작동하도록 유지합니다.';

  @override
  String get accessibilityReducedMotionOverrideSyncedDescription =>
      '애니메이션 및 전환 효과를 사용 중지합니다. 현재 시스템 설정에 따라 제어됩니다.';

  @override
  String get accessibilityReducedMotionOverrideManualDescription =>
      '앱 전체의 애니메이션과 화면 전환 효과를 끕니다.';

  @override
  String get accessibilityReducedMotionAnimationTabHint =>
      '움직이는 이모티콘, GIF, 스티커는 애니메이션 탭에서 직접 관리할 수 있습니다.';

  @override
  String get accessibilityConfirmStartCallTitle => '통화하시겠어요?';

  @override
  String get accessibilityConfirmStartCallDescription => '이 통화를 시작하시겠어요?';

  @override
  String get accessibilityConfirmStartCallConfirmLabel => '통화 시작';

  @override
  String get accessibilityTtsSampleDescription => '선택한 속도로 샘플 문장을 들어보세요.';

  @override
  String get accessibilityTtsSampleText =>
      '박사님, 저는 미래에서 왔어요. 박사님이 발명한 타임머신을 타고 여기로 왔습니다. 이제 1985년으로 돌아가려면 박사님의 도움이 필요해요.';

  @override
  String get accessibilityTtsUnsupportedDescription =>
      '이 기기에서는 음성 합성을 사용할 수 없습니다.';

  @override
  String get accessibilityTtsPlaybackFailedDescription =>
      '음성 재생에 실패했습니다. 다시 시도하거나 오디오 출력이 작동하는지 확인해 주세요.';

  @override
  String get ttsSubstitutionUnknownUser => '알 수 없는 사용자';

  @override
  String get ttsSubstitutionUnknownRole => '알 수 없는 역할';

  @override
  String get ttsSubstitutionUnknownChannel => '알 수 없는 채널';

  @override
  String get ttsSubstitutionCodeBlock => '코드 블록';

  @override
  String get ttsSubstitutionSpoiler => '스포일러';

  @override
  String ttsSubstitutionEmoji(String emojiName) {
    return '이모티콘 $emojiName';
  }

  @override
  String ttsSubstitutionSlashCommand(String commandName) {
    return '슬래시 $commandName';
  }

  @override
  String ttsAuthorSaid(String authorName, String formatted) {
    return '$authorName님: $formatted';
  }

  @override
  String ttsReplyingToSaid(
    String replyAuthorName,
    String authorName,
    String formatted,
  ) {
    return '$replyAuthorName님에게 답장, $authorName님: $formatted';
  }

  @override
  String ttsAuthorDescription(String authorName, String description) {
    return '$authorName: $description';
  }

  @override
  String get ttsSentSticker => '스티커를 보냈습니다';

  @override
  String get ttsSentAttachment => '첨부파일을 보냈습니다';

  @override
  String ttsSentAttachments(int count) {
    return '$count개의 첨부 파일을 보냈습니다';
  }

  @override
  String get ttsSentEmbed => '임베드 보냄';

  @override
  String messageScreenReaderAnnouncement(String author, String summary) {
    return '$author님이 $summary을(를) 보냈습니다.';
  }

  @override
  String get dmListSentAnAttachment => '첨부파일 전송됨';

  @override
  String systemPreviewPinnedMessage(String username) {
    return '$username님이 이 채널에 메시지를 고정했습니다.';
  }

  @override
  String systemPreviewAddedToGroup(String username, String userName) {
    return '$username님이 $userName님을 그룹에 추가했습니다.';
  }

  @override
  String systemPreviewAddedSomeoneToGroup(String username) {
    return '$username님이 그룹에 다른 사람을 추가했습니다.';
  }

  @override
  String systemPreviewHasLeftGroup(String username) {
    return '$username님이 그룹을 나갔습니다.';
  }

  @override
  String systemPreviewRemovedFromGroup(String username, String userName) {
    return '$username님이 $userName님을 그룹에서 내보냈습니다.';
  }

  @override
  String systemPreviewRemovedSomeoneFromGroup(String username) {
    return '$username님이 그룹에서 누군가를 내보냈습니다.';
  }

  @override
  String systemPreviewChangedChannelNameTo(String username, String newName) {
    return '$username님이 채널 이름을 $newName(으)로 변경했습니다.';
  }

  @override
  String systemPreviewChangedChannelName(String username) {
    return '$username님이 채널 이름을 변경했습니다.';
  }

  @override
  String systemPreviewChangedChannelIcon(String username) {
    return '$username님이 채널 아이콘을 변경했습니다.';
  }

  @override
  String systemPreviewStartedCall(String username) {
    return '$username님이 통화를 시작했습니다.';
  }

  @override
  String get systemCallJoinTheCall => '통화 참여하기';

  @override
  String systemCallStartedThatLasted(String username, String duration) {
    return '$username님이 통화를 시작했으며, 통화 시간은 $duration입니다.';
  }

  @override
  String systemCallMissedWithDuration(String username, String duration) {
    return '$username님과의 통화가 $duration 동안 이어졌으나 놓치셨습니다.';
  }

  @override
  String systemCallMissed(String username) {
    return '$username님과의 통화를 놓치셨습니다.';
  }

  @override
  String get systemCallDurationFewSeconds => '몇 초';

  @override
  String get systemCallDurationMinute => '1분';

  @override
  String get systemCallDurationOneYear => '1년';

  @override
  String get systemCallDurationOneMonth => '1개월';

  @override
  String get systemCallDurationOneWeek => '1주';

  @override
  String get systemCallDurationOneDay => '1일';

  @override
  String get systemCallDurationOneHour => '1시간';

  @override
  String systemCallDurationYears(int count) {
    return '$count년';
  }

  @override
  String systemCallDurationMonths(int count) {
    return '$count개월';
  }

  @override
  String systemCallDurationWeeks(int count) {
    return '$count주';
  }

  @override
  String systemCallDurationDays(int count) {
    return '$count일';
  }

  @override
  String systemCallDurationHours(int count) {
    return '$count시간';
  }

  @override
  String systemCallDurationMinutes(int count) {
    return '$count분';
  }

  @override
  String systemUnknownMessage(String productName) {
    return '이 메시지를 보려면 $productName을(를) 업데이트하세요.';
  }

  @override
  String get voiceConnectionConfirmTitle => '음성 연결 확인';

  @override
  String voiceConnectionConfirmDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '이미 다른 기기 $count대에서 이 음성 채널에 연결되어 있습니다. 어떻게 하시겠습니까?',
      one: '이미 다른 기기 1대에서 이 음성 채널에 연결되어 있습니다. 어떻게 하시겠습니까?',
    );
    return '$_temp0';
  }

  @override
  String voiceConnectionConfirmLimitDescription(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: '이 음성 채널에서 허용되는 $limit개의 연결을 모두 사용 중입니다. 이 기기로 전환하거나 취소하세요.',
      one: '이 음성 채널에서 허용되는 1개의 연결을 이미 사용 중입니다. 이 기기로 전환하거나 취소하세요.',
    );
    return '$_temp0';
  }

  @override
  String get voiceConnectionConfirmSwitch => '이 기기로 전환';

  @override
  String get voiceConnectionConfirmJustJoin => '참여하기 (다른 연결 유지)';

  @override
  String get voiceConnectionConfirmDoNothing => '아니요, 참여하지 않을래요';

  @override
  String get voiceJoinFailedTitle => '음성 참여에 실패했습니다';

  @override
  String get voiceMultiDeviceDisconnectFailed =>
      '다른 기기에서 연결을 해제하지 못했습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get voiceChannelJoin => '음성 채널 참여';

  @override
  String get voiceCallJoin => '통화 참여';

  @override
  String get voiceChannelJoinConnect => '음성 채널에 연결';

  @override
  String get voiceChannelNoConnectPermission => '이 음성 채널에 참여할 권한이 없습니다';

  @override
  String get voiceChannelE2eeEncrypted => '마이크, 카메라 및 화면 공유 콘텐츠는 종단 간 암호화됩니다.';

  @override
  String get voiceCallE2eeEncrypted => '마이크, 카메라 및 화면 공유 콘텐츠는 종단 간 암호화됩니다.';

  @override
  String get voiceChannelE2eeBroken =>
      '지원되지 않는 참여자가 이 음성 채널에 있어 종단 간 암호화를 사용할 수 없습니다.';

  @override
  String get voiceCallE2eeBroken =>
      '지원되지 않는 참여자가 통화에 참여 중이므로 종단 간 암호화를 사용할 수 없습니다.';

  @override
  String get voiceE2eeUpdateRequired => '이 암호화된 통화에 참여하려면 이 클라이언트를 업데이트해야 합니다.';

  @override
  String get voiceMicPublishFailedStayConnected =>
      '마이크를 시작할 수 없습니다. 통화에는 계속 연결되어 있습니다.';

  @override
  String get voiceChannelStatusConnecting => '연결 중…';

  @override
  String get voiceParticipantTooltipMobileDevice => '모바일 기기';

  @override
  String get voiceParticipantTooltipDesktopDevice => '데스크톱 기기';

  @override
  String get voiceParticipantTooltipCommunityMuted => '커뮤니티에서 음소거됨';

  @override
  String get voiceParticipantTooltipMuted => '음소거됨';

  @override
  String get voiceParticipantTooltipCommunityDeafened => '커뮤니티에서 소리 끔';

  @override
  String get voiceParticipantTooltipDeafened => '소리 꺼짐';

  @override
  String voiceParticipantTooltipConnection(String connectionId) {
    return '연결: $connectionId';
  }

  @override
  String voiceChannelParticipantCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '참가자 $count명',
      one: '참가자 1명',
    );
    return '$_temp0';
  }

  @override
  String get voiceChannelLeave => '나가기';

  @override
  String get voiceControlMute => '마이크 음소거';

  @override
  String get voiceControlUnmute => '마이크 음소거 해제';

  @override
  String get voiceControlDeafen => '소리 끄기';

  @override
  String get voiceControlUndeafen => '소리 켜기';

  @override
  String get voiceControlVideo => '비디오';

  @override
  String get voiceControlMoreOptions => '옵션 더 보기';

  @override
  String get voiceControlInputSettings => '입력 설정';

  @override
  String get voiceControlOutputSettings => '출력 설정';

  @override
  String get voiceControlCameraSettings => '카메라 설정';

  @override
  String get voiceControlScreenShareSettings => '화면 공유 설정';

  @override
  String get voiceControlStartScreenShare => '화면 공유하기';

  @override
  String get voiceControlStopScreenShare => '공유 중지';

  @override
  String get voiceControlFlipCamera => '카메라 전환';

  @override
  String get voiceControlScreenShare => '화면 공유';

  @override
  String get voiceScreenShareNotificationText => '화면을 공유 중입니다.';

  @override
  String get voiceControlDisconnect => '연결 끊기';

  @override
  String get voiceInChat => '음성 채팅 중';

  @override
  String get voiceConnectionFailed => '연결에 실패했습니다';

  @override
  String get voiceConnectionRetry => '다시 시도';

  @override
  String get voiceConnectionDismiss => '닫기';

  @override
  String get voiceCallControlsSheetLabel => '음성 통화 컨트롤';

  @override
  String get voiceCallBarOpenCallHint => '통화 화면을 엽니다';

  @override
  String get voiceParticipantSpeaking => '말하는 중';

  @override
  String get voiceParticipantOptionsAction => '참가자 옵션';

  @override
  String voiceParticipantOtherDevicesLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '기기 $count개 더 보기',
      one: '기기 1개 더 보기',
    );
    return '$_temp0';
  }

  @override
  String voiceParticipantOptionsFor(String name) {
    return '$name님의 참가자 옵션';
  }

  @override
  String get voiceParticipantCollapseDevices => '기기 접기';

  @override
  String get voiceFocusShowMembers => '멤버 표시';

  @override
  String get voiceFocusHideMembers => '멤버 숨기기';

  @override
  String get voiceFocusResizeMembersRow => '멤버 행 크기 조절';

  @override
  String get voicePipReturnToCallLabel => '통화로 돌아가기';

  @override
  String voiceAnnounceUserJoined(String name) {
    return '$name님이 참여했습니다';
  }

  @override
  String voiceAnnounceUserLeft(String name) {
    return '$name님이 나갔습니다';
  }

  @override
  String voiceAnnounceUsersJoined(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count명이 참여했습니다',
      one: '1명이 참여했습니다',
    );
    return '$_temp0';
  }

  @override
  String voiceAnnounceUsersLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count명이 나갔습니다',
      one: '1명이 나갔습니다',
    );
    return '$_temp0';
  }

  @override
  String get voiceAnnounceSomeone => '누군가';

  @override
  String get voiceAnnounceConnected => '음성 채널에 연결되었습니다';

  @override
  String get voiceAnnounceReconnecting => '음성 채널에 다시 연결하는 중';

  @override
  String get voiceAnnounceReconnected => '음성 채널에 다시 연결되었습니다';

  @override
  String get voiceAnnounceDisconnected => '음성 연결이 끊어졌습니다';

  @override
  String get voiceAnnounceMoved => '다른 음성 채널로 이동했습니다';

  @override
  String get voiceAnnounceServerMuted => '관리자가 회원님의 마이크를 음소거했습니다';

  @override
  String get voiceAnnounceServerUnmuted => '관리자가 회원님의 마이크 음소거를 해제했습니다';

  @override
  String get voiceAnnounceServerDeafened => '관리자가 회원님의 헤드셋을 음소거했습니다';

  @override
  String get voiceAnnounceServerUndeafened => '관리자가 회원님의 헤드셋 음소거를 해제했습니다';

  @override
  String get voiceAnnounceMicMuted => '마이크 음소거됨';

  @override
  String get voiceAnnounceMicUnmuted => '마이크 음소거 해제됨';

  @override
  String get accessibilityAnnounceCallJoinsAndLeavesLabel => '통화 참여 및 퇴장 알림 읽기';

  @override
  String get accessibilityAnnounceCallJoinsAndLeavesDescription =>
      '참여 중인 음성 통화에 누가 들어오거나 나가는지 스크린 리더로 안내합니다. 연결 상태 변경과 관리자 작업은 항상 안내됩니다.';

  @override
  String get voiceConnectionDisconnected => '연결 끊김';

  @override
  String voicePingMs(int currentLatency) {
    return '핑: ${currentLatency}ms';
  }

  @override
  String get voiceMeasuringLatency => '지연 시간 측정 중...';

  @override
  String voiceJumpToChannel(String channelSourceLabel) {
    return '$channelSourceLabel(으)로 이동';
  }

  @override
  String get shellResizeSidebar => '사이드바 크기 조절';

  @override
  String get voiceConnectionTitle => '음성 연결';

  @override
  String get voiceConnectionAdvancedStats => '고급';

  @override
  String get voiceShowCallAvatars => '통화 아바타 표시';

  @override
  String get voiceShowConnectionId => '연결 ID 보기';

  @override
  String get voiceAudioProcessing => '오디오 처리';

  @override
  String get voiceConnectionSessionSection => '세션';

  @override
  String get voiceConnectionDurationLabel => '기간';

  @override
  String get voiceConnectionParticipantsLabel => '참여자';

  @override
  String get voiceConnectionNetworkSection => '네트워크';

  @override
  String get voiceConnectionPingLabel => '핑';

  @override
  String get voiceConnectionJitterLabel => '지터';

  @override
  String get voiceConnectionSendLabel => '보내기';

  @override
  String get voiceConnectionReceiveLabel => '수신';

  @override
  String get voiceConnectionUnavailable => '—';

  @override
  String voiceConnectionDuration(int minutes, int seconds) {
    return '$minutes분 $seconds초';
  }

  @override
  String voiceConnectionLatencyMs(int latency) {
    return '${latency}ms';
  }

  @override
  String voiceConnectionJitterMs(String jitter) {
    return '${jitter}ms';
  }

  @override
  String voiceConnectionBandwidthKbps(String bandwidth) {
    return '${bandwidth}kbps';
  }

  @override
  String get userAreaMuteMicrophone => '마이크 음소거';

  @override
  String get userAreaUnmuteMicrophone => '마이크 음소거 해제';

  @override
  String get userAreaUserSettings => '사용자 설정';

  @override
  String get voiceParticipantMenuViewProfile => '프로필 보기';

  @override
  String get voiceParticipantMenuReport => '신고';

  @override
  String get voiceParticipantMenuFocus => '이 사람 포커스';

  @override
  String get voiceParticipantMenuUnfocus => '포커스 해제';

  @override
  String get voiceParticipantMenuCommunityMute => '커뮤니티 음소거';

  @override
  String get voiceParticipantMenuCommunityDeafen => '커뮤니티 소리 끄기';

  @override
  String get voiceParticipantMenuUserVolume => '사용자 볼륨';

  @override
  String get voiceParticipantMenuStreamVolume => '스트림 볼륨';

  @override
  String get voiceParticipantMenuStopStreaming => '스트리밍 중지';

  @override
  String get voiceControlChat => '채팅';

  @override
  String get voiceCallViewModeLabel => '보기';

  @override
  String get voiceCallViewModeGrid => '그리드';

  @override
  String get voiceCallViewModeFocus => '포커스';

  @override
  String get voicePanelSettingsSectionTitle => '음성 설정';

  @override
  String get voicePanelUseEarpieceLabel => '이어폰으로 통화하기';

  @override
  String get voiceOutputRouteSpeaker => '스피커';

  @override
  String get voiceOutputRouteEarpiece => '수화기';

  @override
  String get voiceOutputRouteHeadset => '헤드폰';

  @override
  String get voiceOutputRouteBluetooth => '블루투스';

  @override
  String get voiceOutputRouteBluetoothLe => '블루투스 LE';

  @override
  String get voiceOutputRouteHearingAid => '보청기';

  @override
  String get voiceOutputRouteUsb => 'USB 헤드셋';

  @override
  String get voiceChangeAudioOutputLabel => '오디오 출력 변경';

  @override
  String get voicePanelOnlyShowVideosLabel => '동영상만 표시';

  @override
  String get voicePanelOnlyShowVideosDescription => '카메라를 켠 참가자만 표시';

  @override
  String get voicePanelShowOwnCameraLabel => '내 카메라 표시';

  @override
  String get voicePrioritizeSpeakersLabel => '발언자 우선 표시';

  @override
  String get voiceTextChatShow => '채팅 표시';

  @override
  String voiceTextChatShowUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '읽지 않은 메시지 $count개',
      one: '읽지 않은 메시지 1개',
    );
    return '$_temp0';
  }

  @override
  String get voiceCameraPermissionRequired => '동영상 통화를 위해 카메라 권한이 필요합니다.';

  @override
  String get voiceMicPermissionRequired => '이 통화에서 음소거를 해제하려면 마이크 접근을 허용하세요.';

  @override
  String get voiceErrorScreenShareToggle => '화면 공유를 시작할 수 없습니다. 다시 시도해 주세요.';

  @override
  String get voiceErrorScreenSharePermissionDenied => '화면 공유 권한이 거부되었습니다.';

  @override
  String get voiceErrorScreenShareUnsupported => '이 기기에서는 화면 공유를 사용할 수 없습니다.';

  @override
  String get voiceWatchStream => '스트림 시청';

  @override
  String get voiceStopWatching => '시청 중지';

  @override
  String get voiceStopWatchingCurrentStreamTooltip => '현재 스트림 시청 중단';

  @override
  String get voiceScreenShareEnterFullscreenTooltip => '전체 화면';

  @override
  String get voiceScreenShareExitFullscreenTooltip => '전체 화면 종료';

  @override
  String get voiceScreenSharePickerTitle => '공유할 대상 선택';

  @override
  String get voiceScreenSharePickerChangeTitle => '스트림 소스 변경';

  @override
  String get voiceScreenSharePickerApplicationsTab => '애플리케이션';

  @override
  String get voiceScreenSharePickerEntireScreenTab => '전체 화면';

  @override
  String get voiceScreenSharePickerShareAction => '화면 공유';

  @override
  String get voiceScreenSharePickerWindowFallback => '앱 창';

  @override
  String get voiceScreenSharePickerDisplayFallback => '디스플레이';

  @override
  String get voiceScreenSharePickerNoWindowsTitle => '애플리케이션 창을 찾을 수 없습니다';

  @override
  String get voiceScreenSharePickerNoWindowsBody => '애플리케이션 창을 연 후 다시 시도해 주세요.';

  @override
  String get voiceScreenSharePickerNoDisplaysTitle => '디스플레이를 찾을 수 없습니다';

  @override
  String get voiceScreenSharePickerNoDisplaysBody => '디스플레이를 연결한 후 다시 시도해 주세요.';

  @override
  String get voiceScreenSharePickerLoadFailed => '공유 가능한 소스를 불러오지 못했습니다.';

  @override
  String get voiceScreenSharePickerStreamSettings => '스트림 설정';

  @override
  String get voiceScreenSharePickerSmootherVideo => '더 부드러운 영상';

  @override
  String get voiceScreenSharePickerClearerText => '더 선명한 텍스트';

  @override
  String get voiceScreenShareAudioEntireSystem => '전체 시스템';

  @override
  String get voiceScreenShareAudioNone => '오디오 없음';

  @override
  String get voiceScreenSharePickerCheckingPermission => '화면 녹화 권한 확인 중...';

  @override
  String get voiceScreenSharePickerPermissionRequired => '화면 녹화 권한이 필요합니다';

  @override
  String voiceScreenSharePickerPermissionBody(String productName) {
    return '시스템 설정 → 개인정보 보호 및 보안 → 화면 녹화를 열어 $productName을(를) 허용해 주세요.';
  }

  @override
  String get voiceScreenSharePickerPermissionWaiting => '화면 녹화 접근 권한 대기 중';

  @override
  String voiceScreenSharePickerPermissionRelaunchBody(String productName) {
    return '시스템 설정의 화면 녹화에서 $productName을(를) 허용해 주세요. 이미 허용되어 있다면 macOS에 적용되도록 $productName을(를) 다시 실행해 주세요.';
  }

  @override
  String get voiceScreenShareHidePreviewThumbnail => '미리 보기 썸네일 숨기기';

  @override
  String get voiceScreenShareChangeStream => '스트림 변경';

  @override
  String get voiceScreenShareStreamQuality => '스트림 화질';

  @override
  String get voiceScreenShareResolution => '해상도';

  @override
  String get voiceScreenShareEndTooltip => '화면 공유 종료';

  @override
  String get voiceScreenShareConfigureTooltip => '화면 공유 설정 또는 종료';

  @override
  String voiceVideoZoomLevel(String scale) {
    return '확대 $scale';
  }

  @override
  String get voiceOwnScreenShareTitle => '방송 중입니다';

  @override
  String get voiceOwnScreenShareSubtitle => '참가자들에게 스트림이 공개됩니다.';

  @override
  String get voiceBlockedParticipantVideoHidden => '차단한 사람의 영상';

  @override
  String get voiceLiveBadge => '라이브';

  @override
  String get dmVoiceViewCall => '통화 보기';

  @override
  String get dmVoiceCallFullScreen => '전체 화면';

  @override
  String get dmVoiceCallFullScreenTooltip => '통화를 전체 화면으로 열기';

  @override
  String get dmVoiceStripStatusConnecting => '연결 중…';

  @override
  String get dmVoiceStripStatusInCall => '통화 중';

  @override
  String get dmVoiceEmbeddedFallbackTitle => '음성 통화';

  @override
  String get dmVoiceCallBarConnecting => '연결 중…';

  @override
  String get dmVoiceCallBarDirectPrimary => '직접 통화';

  @override
  String get dmVoiceCallBarGroupPrimary => '그룹 통화';

  @override
  String get dmVoiceCallBarIssueFallback => '음성 문제';

  @override
  String get dmVoiceFullscreenTitle => '음성';

  @override
  String get voiceCallBarGuildConnectedFallback => '음성 연결됨';

  @override
  String get notificationsPageTitle => '알림';

  @override
  String get notificationsFilterUnreads => '안 읽음';

  @override
  String get notificationsFilterMentions => '멘션';

  @override
  String get notificationsBookmarksTooltip => '북마크';

  @override
  String get notificationsMentionFilterTooltip => '멘션 필터링';

  @override
  String get notificationsMentionFiltersTitle => '멘션 필터';

  @override
  String get notificationsMentionIncludeEveryone => '@everyone 및 @here 멘션 포함';

  @override
  String get notificationsMentionIncludeRoles => '역할 멘션 포함';

  @override
  String get notificationsMentionIncludeGuilds => '모든 커뮤니티 멘션 포함';

  @override
  String get notificationsNoUnreadTitle => '읽지 않은 메시지 없음';

  @override
  String get notificationsNoUnreadBody => '모두 확인했어요.';

  @override
  String get notificationsNoMentionsTitle => '최근 멘션 없음';

  @override
  String get notificationsNoMentionsBody => '나에게 온 모든 @멘션은 7일간 이곳에 표시됩니다.';

  @override
  String get notificationsMentionsEndTitle => '더 이상 내용이 없습니다';

  @override
  String get notificationsMentionsEndBody =>
      '최근 멘션을 모두 확인했습니다. 곧 더 많은 멘션이 이곳에 표시될 것입니다.';

  @override
  String get notificationsJump => '이동';

  @override
  String get notificationsRemoveMentionTooltip => '멘션 삭제';

  @override
  String get notificationsViewAllUnread => '모든 읽지 않은 메시지 보기';

  @override
  String get notificationsMarkAsRead => '읽음으로 표시';

  @override
  String get notificationsExpand => '펼치기';

  @override
  String get notificationsCollapse => '접기';

  @override
  String get notificationsMessageUnavailable => '이 메시지를 불러올 수 없습니다.';

  @override
  String notificationsMentionedYouIn(String author, String place) {
    return '$author님이 $place에서 회원님을 멘션했습니다:';
  }

  @override
  String notificationsRepliedToYouIn(String author, String place) {
    return '$author님이 $place에서 회원님에게 답장했습니다:';
  }

  @override
  String notificationsMentionedYou(String author) {
    return '$author님이 회원님을 멘션했습니다:';
  }

  @override
  String notificationsRepliedToYou(String author) {
    return '$author님이 회원님에게 답장했습니다:';
  }

  @override
  String notificationsMentionPlace(String server, String channel) {
    return '$server – $channel';
  }

  @override
  String get notificationsSendReply => '답장 보내기';

  @override
  String get notificationsRecentActivity => '최근 활동';

  @override
  String get notificationsRemoveNotification => '알림 삭제';

  @override
  String characterCounterRemaining(int remaining) {
    return '$remaining자 남음';
  }

  @override
  String get characterCounterTooLong => '메시지가 너무 깁니다';

  @override
  String characterCounterTooLongToast(int maxLength) {
    final intl.NumberFormat maxLengthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String maxLengthString = maxLengthNumberFormat.format(maxLength);

    return '메시지는 최대 $maxLengthString자까지 보낼 수 있습니다. 보내려면 이 메시지를 줄이세요.';
  }

  @override
  String characterCounterRemainingPlutoniumUpsell(
    int remaining,
    String productName,
    int premiumMaxLength,
  ) {
    return '$remaining자 남음. $productName을(를) 사용하여 최대 $premiumMaxLength자까지 작성하세요.';
  }

  @override
  String get chatMessageFailedToSend => '메시지 전송 실패';

  @override
  String get chatMessageFailedToSendTapForOptions =>
      '메시지를 보내지 못했습니다. 옵션을 보려면 탭하세요.';

  @override
  String chatSendFailureDmRestricted(String settingsPath) {
    return '메시지를 전달할 수 없습니다. 일반적으로 수신자와 커뮤니티를 공유하지 않거나 수신자가 친구의 직접 메시지만 허용하기 때문입니다. 또한 $settingsPath에서 직접 메시지 개인 정보 설정을 조정해야 할 수 있습니다.';
  }

  @override
  String get chatSendFailureUnclaimedDm =>
      '메시지를 보낼 수 없습니다. DM을 보내려면 계정을 등록해야 합니다.';

  @override
  String get chatSendFailureUnclaimedGeneral =>
      '메시지를 보낼 수 없습니다. 메시지를 보내려면 계정을 등록해야 합니다.';

  @override
  String get chatSendFailureContentBlocked =>
      '회원님의 메시지가 안전 시스템에 의해 차단되어 전송되지 못했습니다. 오류라고 생각하시면 고객지원팀에 문의해 주세요.';

  @override
  String get chatSendFailureContentBlockedSelfHosted =>
      '회원님의 메시지가 안전 시스템에 의해 차단되어 전송되지 못했습니다. 오류라고 생각하시면 이 인스턴스의 관리자에게 문의해 주세요.';

  @override
  String get chatSendFailureNsfwEmojiSticker =>
      '이 컨텍스트에서 허용되지 않는 성인용 이모지 또는 스티커가 포함되어 있어 메시지를 전달할 수 없습니다.';

  @override
  String get chatClientSystemOnlyYouCanSee => '이 메시지는 본인만 볼 수 있습니다.';

  @override
  String get chatClientSystemDismiss => '닫기';

  @override
  String get privacyDashboardCommunicationSection => '커뮤니케이션';

  @override
  String get privacyDashboardProfilePrivacySection => '프로필 공개 범위';

  @override
  String get privacyDashboardFriendsAndDirectMessagesSection => '친구 및 DM';

  @override
  String get privacyDashboardActivitySharingSection => '활동 공유';

  @override
  String get privacyDashboardSensitiveContentSection => '민감한 콘텐츠';

  @override
  String get privacyDashboardDataExportSection => '데이터 내보내기';

  @override
  String get privacyDashboardDataDeletionSection => '데이터 삭제';

  @override
  String get privacyDashboardProfilePrivacyTitle => '내 전체 프로필을 볼 수 있는 사람';

  @override
  String get privacyDashboardProfilePrivacyAllCommunities => '친구 및 모든 커뮤니티에 공개';

  @override
  String get privacyDashboardProfilePrivacyAllCommunitiesDesc =>
      '전체 프로필이 친구와 커뮤니티의 모든 사람에게 표시됩니다';

  @override
  String get privacyDashboardProfilePrivacySmallCommunities =>
      '친구 및 소규모 커뮤니티에만 공개';

  @override
  String get privacyDashboardProfilePrivacySmallCommunitiesDesc =>
      '친구, 그리고 멤버가 200명 이하인 커뮤니티의 멤버에게 전체 프로필이 표시됩니다';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnly => '친구에게만 공개';

  @override
  String get privacyDashboardProfilePrivacyFriendsOnlyDesc =>
      '전체 프로필은 친구에게만 표시됩니다';

  @override
  String get privacyDashboardFriendRequestsTitle => '친구 요청';

  @override
  String get privacyDashboardFriendRequestsEveryone => '모든 사람';

  @override
  String get privacyDashboardFriendRequestsFriendsOfFriends => '친구의 친구';

  @override
  String get privacyDashboardFriendRequestsCommunityMembers => '커뮤니티 멤버';

  @override
  String get privacyDashboardDirectMessagesTitle => 'DM';

  @override
  String get privacyDashboardDirectMessagesMembers => '커뮤니티 멤버의 DM 허용';

  @override
  String get privacyDashboardDirectMessagesBots => '커뮤니티 봇의 DM 허용';

  @override
  String get privacyDashboardIncomingCallsTitle => '수신 전화';

  @override
  String get privacyDashboardAllowedCallers => '허용된 발신자';

  @override
  String get privacyDashboardIncomingCallNobodyDesc => '모든 수신 통화 차단';

  @override
  String get privacyDashboardIncomingCallFriendsOnlyDesc =>
      '친구만 나에게 전화하도록 허용 (권장)';

  @override
  String get privacyDashboardIncomingCallCustomDesc => '친구 및 선택한 추가 그룹 허용';

  @override
  String get privacyDashboardIncomingCallEveryoneDesc =>
      '모르는 사람을 포함한 모든 사람이 나에게 전화하도록 허용';

  @override
  String get privacyDashboardAdditionalGroups => '추가 그룹';

  @override
  String get privacyDashboardRingBehavior => '벨소리 설정';

  @override
  String get privacyDashboardSilentCalls => '모든 사람의 통화 무음 처리';

  @override
  String get privacyDashboardGroupDmTitle => '나를 그룹 채팅에 추가할 수 있는 사람';

  @override
  String get privacyDashboardAllowedInvites => '허용된 초대';

  @override
  String get privacyDashboardGroupDmNobodyDesc =>
      '아무도 묻지 않고 그룹 채팅에 추가하지 못하도록 하세요';

  @override
  String get privacyDashboardGroupDmFriendsOnlyDesc =>
      '친구만 나를 초대할 수 있도록 허용 (권장)';

  @override
  String get privacyDashboardGroupDmCustomDesc => '친구 및 추가 그룹에서 나를 추가하도록 허용';

  @override
  String get privacyDashboardGroupDmEveryoneDesc =>
      '모든 사람이 요청 없이 나를 그룹 채팅에 추가하도록 허용';

  @override
  String get privacyDashboardVoiceActivityTitle => '활동 중에 음성 활동 표시';

  @override
  String get privacyDashboardShareVoiceActivity => '친구와 음성 활동 공유하기';

  @override
  String get privacyDashboardVoiceActivityEnableTitle =>
      '모든 친구와 음성 활동을 공유하시겠어요?';

  @override
  String get privacyDashboardVoiceActivityDisableTitle =>
      '모든 친구와 음성 활동 공유를 중단할까요?';

  @override
  String get privacyDashboardVoiceActivityEnableDesc =>
      '모든 친구(앞으로 추가될 친구 포함)와 음성 활동을 공유하려고 합니다. 모든 친구에게 업데이트가 전송되며, 24시간이 지나야 다시 변경할 수 있습니다.';

  @override
  String get privacyDashboardVoiceActivityDisableDesc =>
      '모든 친구(앞으로 추가될 친구 포함)와 음성 활동 공유를 중단하려고 합니다. 모든 친구에게 업데이트가 전송되며, 24시간이 지나야 다시 변경할 수 있습니다.';

  @override
  String get privacyDashboardVoiceActivityEnableConfirm => '예, 모든 친구와 공유합니다';

  @override
  String get privacyDashboardVoiceActivityDisableConfirm => '예, 공유 중지';

  @override
  String privacyDashboardVoiceActivityCooldown(String time) {
    return '$time 후에 다시 사용 가능';
  }

  @override
  String get privacyDashboardVoiceActivityUpdated => '음성 활동 공유 업데이트됨';

  @override
  String get privacyDashboardVoiceActivityUpdateFailed =>
      '지금은 음성 활동 공유를 업데이트할 수 없습니다';

  @override
  String get privacyDashboardDataExportDesc =>
      '메시지와 첨부 파일 URL을 포함한 계정 데이터를 다운로드할 수 있는 아카이브로 만듭니다. 대부분의 사용자는 전체 데이터를 받지만, 아래에서 범위를 좁힐 수 있습니다.';

  @override
  String get privacyDashboardExportMyData => '내 데이터 내보내기';

  @override
  String get privacyDashboardDataDeletionDesc =>
      'DM, 그룹 DM, 커뮤니티에서 보낸 메시지를 영구적으로 삭제합니다. 이 작업은 백그라운드에서 실행되며, 완료되면 DM으로 알려드립니다.';

  @override
  String get privacyDashboardDeleteMyMessages => '내 메시지 삭제';

  @override
  String get privacyDashboardDmConfirmAllowMembersTitle =>
      '커뮤니티 멤버의 DM을 허용할까요?';

  @override
  String get privacyDashboardDmConfirmBlockMembersTitle =>
      '커뮤니티 멤버의 DM을 차단할까요?';

  @override
  String get privacyDashboardDmConfirmAllowBotsTitle => '봇이 DM을 보내도록 허용하시겠어요?';

  @override
  String get privacyDashboardDmConfirmBlockBotsTitle =>
      '봇이 회원님에게 DM을 보내지 못하도록 차단할까요?';

  @override
  String get privacyDashboardDmConfirmAllowMembersDesc =>
      '기존 커뮤니티 멤버가 보내는 DM도 허용할까요?';

  @override
  String get privacyDashboardDmConfirmBlockMembersDesc =>
      '기존 커뮤니티 멤버가 보내는 DM도 차단할까요?';

  @override
  String get privacyDashboardDmConfirmAllowBotsDesc =>
      '기존 커뮤니티의 봇이 보내는 DM도 허용할까요?';

  @override
  String get privacyDashboardDmConfirmBlockBotsDesc => '기존 커뮤니티의 봇도 차단하시겠어요?';

  @override
  String get privacyDashboardDmConfirmPerCommunityHint =>
      '커뮤니티 이름에 길게 누르고 \'개인정보 보호 설정\'을 선택하여 커뮤니티별로 이 설정을 변경할 수도 있습니다.';

  @override
  String get privacyDashboardDmConfirmAllowAll => '모든 커뮤니티에서 허용';

  @override
  String get privacyDashboardDmConfirmBlockAll => '모든 커뮤니티에서 차단';

  @override
  String get privacyDashboardDmConfirmSkip => '건너뛰기';

  @override
  String get privacyDashboardDataRequestGoBack => '뒤로 가기';

  @override
  String get privacyDashboardDataRequestExportTitle => '내 데이터 내보내기';

  @override
  String get privacyDashboardDataRequestDeleteTitle => '내 메시지 삭제';

  @override
  String get privacyDashboardDataRequestExportSuccess =>
      '최대한 빨리 처리해 드릴게요. 아카이브가 준비되면 이메일로 알려드릴게요.';

  @override
  String get privacyDashboardDataRequestDeleteSuccess =>
      '최대한 빨리 처리해 드릴게요. 완료되면 DM으로 알려드릴게요.';

  @override
  String get privacyDashboardDataRequestScopeTitle => '포함할 내용';

  @override
  String get privacyDashboardDataRequestExportEverything => '모든 항목';

  @override
  String get privacyDashboardDataRequestExportEverythingDesc =>
      '지금까지 보낸 모든 메시지, 계정 설정, 멤버십, 메타데이터를 내보냅니다.';

  @override
  String get privacyDashboardDataRequestExportCustom => '직접 선택';

  @override
  String get privacyDashboardDataRequestExportCustomDesc =>
      '보관 파일에 포함할 대화 종류, 커뮤니티, 기간을 선택하세요.';

  @override
  String get privacyDashboardDataRequestDeleteSelected => '포함할 항목 선택';

  @override
  String get privacyDashboardDataRequestDeleteSelectedDesc =>
      '어떤 종류의 대화를 정리할지 선택하세요.';

  @override
  String get privacyDashboardDataRequestDeleteInaccessible =>
      '더 이상 액세스할 수 없는 곳만';

  @override
  String get privacyDashboardDataRequestDeleteInaccessibleDesc =>
      '회원님이 나갔거나 추방된 커뮤니티 및 그룹 DM의 메시지만 삭제합니다.';

  @override
  String get privacyDashboardDataRequestKindsTitle => '대화 선택';

  @override
  String get privacyDashboardDataRequestKindsBody => '포함할 대화 유형을 선택하세요.';

  @override
  String get privacyDashboardDataRequestKindDms => '열려 있는 DM';

  @override
  String get privacyDashboardDataRequestKindDmsClosed => '닫은 DM';

  @override
  String get privacyDashboardDataRequestKindGroupDms => '그룹 DM';

  @override
  String get privacyDashboardDataRequestKindCommunities => '커뮤니티';

  @override
  String get privacyDashboardDataRequestCommunitiesTitle => '커뮤니티 선택';

  @override
  String get privacyDashboardDataRequestGuildFilterMode => '커뮤니티 필터';

  @override
  String get privacyDashboardDataRequestGuildFilterExclude => '선택된 항목 제외 모두 포함';

  @override
  String get privacyDashboardDataRequestGuildFilterInclude => '선택한 항목만';

  @override
  String get privacyDashboardDataRequestCommunitiesEmpty =>
      '현재 참여 중인 커뮤니티가 없습니다.';

  @override
  String get privacyDashboardDataRequestWhenTitle => '기간';

  @override
  String get privacyDashboardDataRequestDateMode => '기간';

  @override
  String get privacyDashboardDataRequestAllTime => '전체 기간';

  @override
  String get privacyDashboardDataRequestCustomRange => '기간 직접 지정';

  @override
  String get privacyDashboardDataRequestStartDate => '시작일';

  @override
  String get privacyDashboardDataRequestEndDate => '종료일';

  @override
  String get privacyDashboardDataRequestDateHelper =>
      '한쪽 필드를 비워두면 해당 기간의 끝이 무제한으로 설정됩니다.';

  @override
  String get privacyDashboardDataRequestNeedInclusion =>
      '포함할 대화 유형을 하나 이상 선택하세요.';

  @override
  String get privacyDashboardDataRequestDateRangeError => '시작일은 종료일보다 빨라야 합니다.';

  @override
  String get privacyDashboardDataRequestConfirmTitle => '검토 및 확인';

  @override
  String get privacyDashboardDataRequestExportConfirmEverything =>
      '회원님이 보낸 모든 메시지의 다운로드 가능한 아카이브를 생성하고 준비가 완료되면 이메일로 알려드립니다. 이메일의 다운로드 링크는 7일 후에 만료됩니다.';

  @override
  String get privacyDashboardDataRequestExportConfirmCustom =>
      '아래 필터와 일치하는 다운로드 가능한 아카이브를 생성하여 준비되면 이메일로 보내드립니다. 이메일의 다운로드 링크는 7일 후에 만료됩니다.';

  @override
  String get privacyDashboardDataRequestDeleteConfirm =>
      '아래 필터와 일치하는 메시지를 영구적으로 삭제합니다. 이 작업은 되돌릴 수 없습니다.';

  @override
  String get privacyDashboardDataRequestDeleteDanger =>
      '한 번 시작하면 되돌릴 수 없습니다. 완료되면 DM으로 알려드리겠습니다.';

  @override
  String get privacyDashboardDataRequestRequestExport => '내보내기 요청';

  @override
  String get privacyDashboardDataRequestDeleteMessages => '메시지 삭제';

  @override
  String get privacyDashboardDataRequestSummaryScope => '범위';

  @override
  String get privacyDashboardDataRequestSummaryConversations => '대화';

  @override
  String get privacyDashboardDataRequestSummaryCommunities => '커뮤니티';

  @override
  String get privacyDashboardDataRequestSummaryTimeRange => '기간';

  @override
  String get privacyDashboardDataRequestSummaryNone => '없음';

  @override
  String privacyDashboardDataRequestSummaryFrom(String start) {
    return '$start부터';
  }

  @override
  String privacyDashboardDataRequestSummaryUntil(String end) {
    return '$end까지';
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
      other: '$count개 커뮤니티',
      one: '$count개 커뮤니티',
    );
    return '$_temp0 제외 모두';
  }

  @override
  String privacyDashboardDataRequestSummaryGuildInclude(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개 커뮤니티만',
      one: '$count개 커뮤니티만',
    );
    return '$_temp0';
  }

  @override
  String get privacyDashboardDataRequestSummaryDmsOpen => '열려 있는 DM';

  @override
  String get privacyDashboardDataRequestSummaryDmsClosed => '닫은 DM';

  @override
  String get privacyDashboardDataRequestSummaryDmsBoth => 'DM (열림 및 닫힘)';

  @override
  String get privacyDashboardDataRequestSummaryGroupDms => '그룹 DM';

  @override
  String get privacyDashboardDataRequestSummaryCommunitiesIncluded => '커뮤니티';

  @override
  String privacyDashboardDurationHoursMinutes(int hours, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours시간',
      one: '$hours시간',
    );
    String _temp1 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes분',
      one: '$minutes분',
    );
    return '$_temp0 $_temp1';
  }

  @override
  String privacyDashboardDurationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours시간',
      one: '$hours시간',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes분',
      one: '$minutes분',
    );
    return '$_temp0';
  }

  @override
  String privacyDashboardDurationSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds초',
      one: '$seconds초',
    );
    return '$_temp0';
  }

  @override
  String get privacyDashboardLoadFailed => '개인 정보 설정 로드에 실패했습니다';

  @override
  String get privacyDashboardRetry => '다시 시도';

  @override
  String get privacyDashboardSensitiveContentSaveFailed =>
      '민감한 콘텐츠 설정을 저장하지 못했습니다.';

  @override
  String get privacyDashboardDataRequestFailed => '요청을 완료하지 못했습니다.';

  @override
  String get chatMessageDeleteFailed => '메시지 삭제 실패';

  @override
  String get chatMessageAddReaction => '반응 추가';

  @override
  String get chatMessageOtherReaction => '다른 반응…';

  @override
  String get doubleTapReactionHint => '메시지를 두 번 탭하여 반응:';

  @override
  String get doubleTapEditHint => '내 메시지를 두 번 탭하면 수정할 수 있습니다';

  @override
  String get doubleTapReactionEdit => '편집';

  @override
  String get doubleTapReactionEditTitle => '기본값 편집';

  @override
  String get doubleTapReactionEditSubtitle => '두 번 탭하여 이모티콘 선택';

  @override
  String get messagesMediaGesturesSectionTitle => '제스처';

  @override
  String get messagesMediaGesturesSectionDescription =>
      '메시지의 두 번 탭과 스와이프 동작을 설정합니다.';

  @override
  String get messagesMediaGesturesReactionLabel => '반응 이모티콘';

  @override
  String get messagesMediaGesturesReactionDescription =>
      '두 번 탭이 반응 추가로 설정되어 있을 때 사용됩니다.';

  @override
  String get messagesMediaGesturesDoubleTapActionLabel => '두 번 탭 동작';

  @override
  String get messagesMediaGesturesDoubleTapActionReactName => '반응 추가';

  @override
  String get messagesMediaGesturesDoubleTapActionReactDescription =>
      '기본 두 번 탭 이모티콘을 반응으로 추가합니다.';

  @override
  String get messagesMediaGesturesDoubleTapActionEditName => '메시지 수정';

  @override
  String get messagesMediaGesturesDoubleTapActionEditDescription =>
      '내가 보낸 메시지의 편집기를 엽니다. 다른 메시지에는 아무 동작도 하지 않습니다.';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneName => '없음';

  @override
  String get messagesMediaGesturesDoubleTapActionNoneDescription =>
      '두 번 탭이 비활성화되어 있습니다.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftLabel => '오른쪽에서 왼쪽으로 스와이프';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyName => '스와이프하여 답장';

  @override
  String get messagesMediaGesturesSwipeRightToLeftReplyDescription =>
      '메시지를 스와이프하여 답장하고, 길게 눌러 내 메시지를 수정합니다.';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsName =>
      '채널 세부 정보 표시';

  @override
  String get messagesMediaGesturesSwipeRightToLeftChannelDetailsDescription =>
      '메시지를 스와이프하거나 채널 헤더를 탭하면 측면 패널에 채널 세부 정보가 열립니다.';

  @override
  String get chatMessageEdit => '메시지 수정';

  @override
  String get chatMessageReply => '답장';

  @override
  String get notificationReplyPlaceholder => '메시지';

  @override
  String get notificationReplyFailed => '답장을 보낼 수 없습니다';

  @override
  String get notificationMarkReadFailed => '읽음으로 표시하지 못했습니다';

  @override
  String get notificationChannelMessages => '메시지';

  @override
  String get notificationChannelDirectMessages => '다이렉트 메시지';

  @override
  String get notificationChannelForumPosts => '새 포럼 게시물';

  @override
  String get notificationChannelMessagesSilent => '소리 없는 메시지';

  @override
  String get notificationChannelDirectMessagesSilent => '소리 없는 다이렉트 메시지';

  @override
  String get notificationChannelDescription => '메시지 및 알림';

  @override
  String get notificationNewMessageFallback => '새 메시지';

  @override
  String get notificationLocalUserName => '나';

  @override
  String get notificationGroupDmTitle => '그룹 DM';

  @override
  String get notificationUnknownSender => '알 수 없음';

  @override
  String notificationAttachmentPreview(String filename) {
    return '첨부 파일: $filename';
  }

  @override
  String notificationStickerPreview(String name) {
    return '스티커: $name';
  }

  @override
  String get notificationOpenAction => '열기';

  @override
  String get chatMessageForward => '전달';

  @override
  String get forwardMessageTitle => '메시지 전달';

  @override
  String get forwardSearchHint => '채널 또는 DM 검색';

  @override
  String get forwardDirectMessagesSection => 'DM';

  @override
  String get forwardCommentHint => '코멘트 추가 (선택 사항)';

  @override
  String forwardSendButton(int count, int limit) {
    return '보내기 ($count/$limit)';
  }

  @override
  String get forwardEmptyState => '채널을 찾을 수 없습니다';

  @override
  String get forwardSuccessToast => '메시지 전달됨';

  @override
  String get forwardCommentSlowmodeDisabled =>
      '선택한 채널에 슬로우 모드가 활성화되어 댓글을 사용할 수 없습니다.';

  @override
  String get forwardSendSlowmodeBlocked =>
      '선택한 채널 중 일부 채널의 슬로우 모드 만료를 기다리는 중입니다.';

  @override
  String get slowmodeRateLimitedTitle => '슬로우 모드 활성화됨';

  @override
  String slowmodeRateLimitedMessage(String duration) {
    return '슬로 모드가 켜져 있습니다. $duration 후에 다시 메시지를 보내주세요.';
  }

  @override
  String get chatAttachmentDropSlowmodeDisabled =>
      '슬로우 모드 중에는 직접 업로드가 비활성화됩니다.';

  @override
  String get shareMediaTitle => '공유하기';

  @override
  String get shareMediaMessageHint => '메시지 추가…';

  @override
  String get shareMediaSendButton => '보내기';

  @override
  String get shareMediaSuccessToast => '미디어 공유됨';

  @override
  String shareMediaPartialSuccessToast(int count) {
    return '$count개의 대상에 공유됨';
  }

  @override
  String get shareMediaFailedToast => '미디어를 공유하지 못했습니다.';

  @override
  String get forwardDestinationNoSendPermission => '여기에 메시지를 보낼 수 없습니다';

  @override
  String get forwardDestinationNoEmbedPermission => '여기에 링크를 포함할 수 없습니다';

  @override
  String get forwardDestinationNoAttachPermission => '여기에 파일을 첨부할 수 없습니다';

  @override
  String get forwardDestinationGuildSendDisabled =>
      '이 커뮤니티에서는 메시지 전송이 비활성화되어 있습니다';

  @override
  String get forwardDestinationTimedOut => '이 커뮤니티에서 타임아웃되었습니다';

  @override
  String forwardDestinationSlowmodeCoolingDown(String remaining) {
    return '슬로우 모드 - $remaining 후 시도하세요';
  }

  @override
  String get chatMessageCopyText => '메시지 복사';

  @override
  String get chatMessageCopyEmbedText => '임베드 텍스트 복사';

  @override
  String get chatMessageTranslate => '번역';

  @override
  String chatMessageTranslatedFrom(String language) {
    return '$language(으)로부터 번역됨';
  }

  @override
  String get chatMessageSeeOriginal => '원본 보기';

  @override
  String get chatMessageSeeTranslation => '번역 보기';

  @override
  String get chatMessageTranslating => '번역 중…';

  @override
  String get chatMessageTranslateFailed => '이 메시지를 번역할 수 없습니다.';

  @override
  String get chatMessageTranslateUnavailable => '이 기기에서는 번역을 사용할 수 없습니다.';

  @override
  String get chatMessageSpeak => '메시지 소리 내어 읽기';

  @override
  String get chatMessageStopSpeaking => '말하기 중지';

  @override
  String get chatMessagePin => '메시지 고정';

  @override
  String get chatMessageUnpin => '메시지 고정 해제';

  @override
  String get chatMessageUnpinIt => '고정 해제';

  @override
  String get chatMessageBookmark => '메시지 북마크';

  @override
  String get chatMessageRemoveBookmark => '북마크 삭제';

  @override
  String get chatMessageMarkAsUnread => '안 읽음으로 표시';

  @override
  String get chatMessageCopyMessageLink => '메시지 링크 복사';

  @override
  String get chatMessageOpenLink => '링크 열기';

  @override
  String get chatMessageCopyLink => '링크 복사';

  @override
  String get chatMessageCopyMessageId => '메시지 ID 복사';

  @override
  String get chatMessageViewReactions => '반응 보기';

  @override
  String get chatMessageRemoveAllReactions => '모든 반응 삭제';

  @override
  String get chatMessageDebug => '메시지 디버그';

  @override
  String get messageAlertNote => '메모';

  @override
  String get messageAlertTip => '팁';

  @override
  String get messageAlertImportant => '중요';

  @override
  String get messageAlertWarning => '경고';

  @override
  String get messageAlertCaution => '주의';

  @override
  String get chatMessageDebugSheetTitle => '메시지 디버그';

  @override
  String get chatMessageDebugCopyJson => 'JSON 복사';

  @override
  String get chatMessageDebugJsonCopiedToast => '메시지 JSON이 클립보드에 복사되었습니다';

  @override
  String get chatReactionsSheetTitle => '반응';

  @override
  String get chatReactionsSheetEmpty => '아직 이 반응을 남긴 사람이 없습니다.';

  @override
  String get chatReactionAddFailed => '반응을 추가하지 못했습니다';

  @override
  String get chatReactionRemoveFailed => '반응을 삭제하지 못했습니다';

  @override
  String get chatMessageReport => '메시지 신고';

  @override
  String get reportFlowTitleMessage => '메시지 신고';

  @override
  String get reportFlowTitleUserProfile => '프로필 신고';

  @override
  String get reportFlowTitleCommunity => '커뮤니티 신고';

  @override
  String get reportFlowSummaryTitle => '신고 내용 확인';

  @override
  String get reportFlowSummarySubtitle => '보내기 전에 내용이 맞는지 확인하세요.';

  @override
  String reportFlowDisclaimer(String guidelines) {
    return '규칙을 위반했다고 솔직하게 믿는 내용만 신고해 주세요. 신고를 오용하는 것은 저희의 $guidelines에 위배됩니다.';
  }

  @override
  String get reportFlowCommunityGuidelinesLink => '커뮤니티 가이드라인';

  @override
  String get reportFlowDisclaimerNoLink =>
      '규칙을 위반했다고 솔직하게 생각하는 내용만 신고해 주시고, 같은 신고를 두 번 보내지 마세요.';

  @override
  String get reportFlowReceived => 'OpenPak 커뮤니티에서 신고를 접수했습니다.';

  @override
  String get reportFlowMessagePrivacy =>
      'DM에서는 선택한 메시지와 첨부 파일만 대화에서 공유됩니다. 커뮤니티 채널에서는 신고 시 주변 메시지도 함께 포함될 수 있습니다.';

  @override
  String get reportFlowSelectedMessage => '신고하려는 메시지';

  @override
  String get reportFlowSelectedPerson => '신고하려는 사람';

  @override
  String get reportFlowSelectedCommunity => '신고할 커뮤니티';

  @override
  String get reportFlowReportCategory => '회원님의 답변';

  @override
  String get reportFlowSubmit => '신고 보내기';

  @override
  String get reportFlowBack => '뒤로';

  @override
  String get reportFlowNext => '다음';

  @override
  String get reportFlowDone => '완료';

  @override
  String get reportFlowThankYouTitle => '신고 완료';

  @override
  String get reportFlowThankYouNoReportTitle => '알려 주셔서 감사합니다';

  @override
  String reportFlowThankYouBody(String productName) {
    return '$productName 안전팀이 신고 내용을 검토합니다. 회원님이 신고했다는 사실은 밝히지 않습니다.';
  }

  @override
  String get reportFlowThankYouBodySelfHosted =>
      '이 인스턴스의 관리자가 신고 내용을 검토합니다. 회원님이 신고했다는 사실은 밝히지 않습니다.';

  @override
  String get reportFlowThankYouNoReportBody =>
      '알려 주셔서 감사합니다. 이 내용만으로는 저희 규칙을 위반하지 않아 신고를 보내지 않았습니다. 특정인을 겨냥하거나 비하 표현을 사용했다면 다시 신고하고 “악의적이거나 유해한 콘텐츠”를 선택해 주세요.';

  @override
  String get reportFlowThankYouNoReportBodyShort =>
      '알려 주셔서 감사합니다. 이 내용만으로는 저희 규칙을 위반하지 않아 신고를 보내지 않았습니다.';

  @override
  String get reportFlowMoreYouCanDo => '회원님의 선택지';

  @override
  String reportFlowBlockName(String name) {
    return '$name님 차단';
  }

  @override
  String get reportFlowBlockDescription =>
      '상대방의 메시지가 숨겨지고, 상대방은 회원님에게 메시지를 보낼 수 없게 됩니다';

  @override
  String get reportFlowBlockButton => '차단';

  @override
  String get reportFlowBlockedButton => '차단됨';

  @override
  String get reportFlowUrgentBanner =>
      '누군가 즉각적인 위험에 처해 있다면 먼저 현지 긴급 신고 번호로 연락하세요.';

  @override
  String get reportFlowLoadFailed => '신고 양식을 불러오지 못했습니다.';

  @override
  String get reportFlowTryAgain => '다시 시도';

  @override
  String get reportFlowOutdated => '신고 양식이 변경되었습니다. 다시 시작해 주세요.';

  @override
  String get reportFlowAlreadyReported => '이미 이 메시지를 신고했습니다.';

  @override
  String get reportFlowAlreadyReportedProfile => '이미 오늘 이 프로필을 신고했습니다.';

  @override
  String get reportFlowAlreadyReportedCommunity => '이미 이 커뮤니티를 신고했습니다.';

  @override
  String get reportFlowRateLimited => '신고를 너무 자주 보내고 있습니다. 나중에 다시 시도해 주세요.';

  @override
  String get reportFlowSubmitFailed => '신고가 전송되지 않았습니다. 다시 시도해 주세요.';

  @override
  String get reportFlowAccountSetupRequired =>
      '계정을 등록하고 이메일을 인증해야 신고를 보낼 수 있습니다.';

  @override
  String get chatMessageSuppressEmbeds => '미리보기 숨기기';

  @override
  String get chatMessageUnsuppressEmbeds => '미리보기 표시';

  @override
  String get chatMessageDelete => '메시지 삭제';

  @override
  String get chatMessageDeleteConfirmTitle => '메시지 삭제';

  @override
  String get chatMessageDeleteConfirmDescription => '이 메시지를 삭제하시겠어요?';

  @override
  String get chatMessageDeleteAttachment => '첨부 파일 삭제';

  @override
  String get chatMessageDeleteAttachmentConfirmDescription =>
      '이 첨부 파일을 삭제하시겠어요?';

  @override
  String get chatMessageEditAttachmentAltText => '대체 텍스트 편집';

  @override
  String get chatMessageMore => '더 보기';

  @override
  String get chatEditingMessage => '메시지 수정 중';

  @override
  String get chatReplyOriginalDeleted => '원래 메시지가 삭제되었습니다';

  @override
  String get chatReplyOriginalFailedToLoad => '원래 메시지를 불러오지 못했습니다';

  @override
  String get chatReplyAttachedMedia => '첨부된 미디어가 포함된 메시지';

  @override
  String chatBlockedMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '차단된 메시지 $count개',
      one: '차단된 메시지 1개',
    );
    return '$_temp0';
  }

  @override
  String chatSpammerMessagesCollapsed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개의 스팸 의심 메시지',
      one: '스팸 의심 메시지 1개',
    );
    return '$_temp0';
  }

  @override
  String get chatReplyHiddenBlockedAuthor => '작성자를 차단하여 답장이 숨겨졌습니다.';

  @override
  String get chatReplyHiddenSpammerAuthor => '작성자가 스팸 발신자로 표시되어 답장이 숨겨졌습니다.';

  @override
  String get devMarkAsSpamLocally => '내 기기에서 스팸으로 표시';

  @override
  String get devIgnoreSpamFlag => '스팸 표시 무시';

  @override
  String get chatMessagesLoadError => '메시지를 불러올 수 없습니다.';

  @override
  String get dmEmptyStateTitle => '아직 메시지가 없습니다';

  @override
  String get dmEmptyStateBody => '메시지를 보내 대화를 시작해 보세요.';

  @override
  String get chatMessagesFailedToLoad => '메시지를 불러오지 못했습니다';

  @override
  String get chatReplyMentionOverrideTitle => '멘션 환경설정을 무시할까요?';

  @override
  String chatReplyMentionPrefersMentionBody(String authorNickname) {
    return '$authorNickname님은 답장 시 멘션되는 것을 선호합니다. 그래도 멘션 없이 보내시겠어요?';
  }

  @override
  String chatReplyMentionPrefersNoMentionBody(String authorNickname) {
    return '$authorNickname님은 멘션 없이 답장하는 것을 선호합니다. 그래도 멘션과 함께 보낼까요?';
  }

  @override
  String get chatReplyMentionIgnorePreference => '환경설정 무시';

  @override
  String get chatReplyMentionDisableTooltip => '답장하는 사용자에게 알림을 보내지 않으려면 클릭하세요.';

  @override
  String get chatReplyMentionEnableTooltip => '답장하는 사용자에게 알림을 보내려면 클릭하세요.';

  @override
  String chatReplyMentionWantsMentionTooltip(String authorNickname) {
    return '$authorNickname님은 답장 시 @멘션을 받기를 원합니다.';
  }

  @override
  String chatReplyMentionWantsNoMentionTooltip(String authorNickname) {
    return '$authorNickname님은 답장 시 @멘션을 원하지 않습니다.';
  }

  @override
  String chatReplyMentionLikesMentionTooltip(String authorNickname) {
    return '$authorNickname님은 답장 시 @멘션을 선호하지만 끄셔도 괜찮습니다.';
  }

  @override
  String chatReplyMentionLikesNoMentionTooltip(String authorNickname) {
    return '$authorNickname님은 @멘션 없는 답장을 선호하지만 켜셔도 괜찮습니다.';
  }

  @override
  String get chatReplyMentionConfirmTurnOffTooltip => '끄기 전에 확인 메시지가 표시됩니다.';

  @override
  String get chatReplyMentionConfirmTurnOnTooltip => '켜기 전에 확인 메시지가 표시됩니다.';

  @override
  String get chatReplyMentionAccessibilityLabel => '답장한 사용자 멘션';

  @override
  String get chatReplyMentionOn => '켜짐';

  @override
  String get chatReplyMentionOff => '꺼짐';

  @override
  String chatReplyingTo(String authorName) {
    return '$authorName님에게 답장 중';
  }

  @override
  String chatForwardedFrom(String source) {
    return '$source에서 전달됨';
  }

  @override
  String get chatForwardedLabel => '전달됨';

  @override
  String get chatForwardedFromLabel => '전달 출처';

  @override
  String get chatReplyCancel => '답장 취소';

  @override
  String get chatEditMessageHint => '메시지 수정';

  @override
  String get chatEditNoChanges => '저장할 변경사항 없음';

  @override
  String get chatEditFailed => '메시지를 수정하지 못했습니다';

  @override
  String get chatEditFailedEditAgain => '다시 수정';

  @override
  String get chatChannelNotReady => '채널을 아직 사용할 수 없습니다. 잠시 후 다시 시도하세요.';

  @override
  String get chatMessageEdited => '(수정됨)';

  @override
  String get chatMessageSilent => '이 메시지는 @silent 메시지였습니다.';

  @override
  String chatMessageTimestampToday(String time) {
    return '오늘 $time';
  }

  @override
  String chatMessageTimestampYesterday(String time) {
    return '어제 $time';
  }

  @override
  String get mediaViewerImagePreview => '이미지 미리보기';

  @override
  String get mediaViewerClose => '미디어 뷰어 닫기';

  @override
  String get mediaViewerOpenInBrowser => '브라우저에서 열기';

  @override
  String get mediaViewerOptions => '미디어 옵션';

  @override
  String get mediaViewerCopyLink => '링크 복사';

  @override
  String get mediaViewerForward => '전달';

  @override
  String get mediaViewerZoomIn => '확대';

  @override
  String get mediaViewerZoomOut => '축소';

  @override
  String get mediaViewerPreviousAttachment => '이전 첨부 파일';

  @override
  String get mediaViewerNextAttachment => '다음 첨부 파일';

  @override
  String mediaViewerAttachmentIndex(int current, int total) {
    return '$current/$total';
  }

  @override
  String mediaViewerAttachmentThumbnail(int index) {
    return '첨부 파일 $index';
  }

  @override
  String get mediaViewerDismissBackdrop => '닫기';

  @override
  String get videoPlayerPlay => '재생';

  @override
  String get videoPlayerPause => '일시 정지';

  @override
  String get videoPlayerVolume => '볼륨';

  @override
  String videoPlayerPlaybackSpeed(String speed) {
    return '재생 속도 ${speed}x';
  }

  @override
  String get videoPlayerFullScreen => '전체 화면';

  @override
  String get chatAttachmentVideoToggleControls => '동영상 컨트롤 토글';

  @override
  String get chatAttachmentVideoMute => '동영상 음소거';

  @override
  String get chatAttachmentVideoUnmute => '동영상 음소거 해제';

  @override
  String get chatAttachmentVideoPlay => '동영상 재생';

  @override
  String get chatAttachmentVideoPause => '동영상 일시 중지';

  @override
  String get chatAttachmentVideoProgress => '동영상 진행률';

  @override
  String get chatVideoPlaybackFailed => '이 동영상을 재생할 수 없습니다.';

  @override
  String get chatImageCouldNotLoad => '이 이미지를 불러올 수 없습니다.';

  @override
  String get composerAutocompleteRoleMentionDescription =>
      '이 채널을 볼 수 있는 이 역할의 사용자에게 알림을 보냅니다.';

  @override
  String get composerAutocompleteSuggestions => '추천';

  @override
  String get composerAutocompleteCommandsHeading => '명령어';

  @override
  String get composerAutocompleteChoicesHeading => '선택 항목';

  @override
  String get composerAutocompleteOptionalArgumentsHeading => '선택적 인수';

  @override
  String get composerAutocompleteMediaHeading => '미디어';

  @override
  String get composerAutocompleteStickersHeading => '스티커';

  @override
  String get composerAutocompleteEmojisHeading => '이모티콘';

  @override
  String get composerAutocompleteGifsHeading => 'GIF';

  @override
  String get composerAutocompleteNoGifs => 'GIF를 찾을 수 없습니다';

  @override
  String get composerCommandShrugDescription => '메시지에 ¯\\_(ツ)_/¯를 추가합니다.';

  @override
  String get composerCommandTableflipDescription => '메시지에 (╯°□°)╯︵ ┻━┻를 추가합니다.';

  @override
  String get composerCommandUnflipDescription => '메시지에 ┬─┬ ノ( ゜-゜ノ)를 추가합니다.';

  @override
  String get composerCommandMeDescription => '액션 메시지 보내기 (기울임꼴로 표시).';

  @override
  String get composerCommandSpoilerDescription =>
      '스포일러 메시지 보내기 (스포일러 태그로 감싸집니다).';

  @override
  String get composerCommandTtsDescription => '텍스트 음성 변환(TTS) 메시지를 보냅니다.';

  @override
  String get composerCommandNickDescription => '이 커뮤니티에서 내 닉네임 변경.';

  @override
  String get composerCommandKickDescription => '이 커뮤니티에서 멤버를 추방합니다.';

  @override
  String get composerCommandBanDescription => '이 커뮤니티에서 멤버를 차단합니다.';

  @override
  String get composerCommandMsgDescription => '사용자에게 DM 보내기.';

  @override
  String get composerCommandSavedDescription => '저장된 미디어 항목 보내기.';

  @override
  String get composerCommandStickerDescription => '스티커 보내기.';

  @override
  String get composerCommandGifDescription => 'GIF 검색 및 전송.';

  @override
  String get composerCommandMemberOption => '대상 멤버';

  @override
  String get composerCommandReasonOption => '사유 (선택 사항).';

  @override
  String get composerCommandMessageOption => '보낼 메시지';

  @override
  String get composerCommandQueryOption => '검색할 내용';

  @override
  String get composerCommandNicknameOption => '새로운 닉네임입니다. 비워두면 초기화됩니다.';

  @override
  String get composerCommandDeleteMessagesOption =>
      '멤버의 최근 메시지 기록 중 얼마나 삭제할지 결정합니다.';

  @override
  String get composerCommandDeleteMessagesNone => '삭제 안 함';

  @override
  String composerCommandDeleteMessagesDays(int count) {
    return '이전 $count일';
  }

  @override
  String get composerCommandDeleteMessagesOneDay => '지난 24시간';

  @override
  String get composerCommandOptionRequired => '이 옵션은 필수입니다. 값을 입력해 주세요.';

  @override
  String get composerCommandClear => '명령어 지우기';

  @override
  String composerCommandNicknameChanged(
    String previousNickname,
    String newNickname,
  ) {
    return '이 커뮤니티에서 닉네임을 **$previousNickname**에서 **$newNickname**(으)로 변경했습니다.';
  }

  @override
  String get composerCommandUnknownUser => '알 수 없는 사용자';

  @override
  String composerCommandMsgFailed(String username) {
    return '**$username**님에게 메시지를 보내지 못했습니다. DM이 비활성화되었거나 차단되었을 수 있습니다.';
  }

  @override
  String composerCommandOptionalMore(int count) {
    return '$count개 더';
  }

  @override
  String get addGuildModalTitle => '커뮤니티 추가';

  @override
  String get addGuildModalLandingDescription =>
      '새로운 커뮤니티를 만들거나 기존 커뮤니티에 참여하세요.';

  @override
  String get addGuildCreateCommunity => '커뮤니티 만들기';

  @override
  String get addGuildJoinCommunity => '커뮤니티 참여하기';

  @override
  String get addGuildImportDiscordTemplate => 'Discord 템플릿 가져오기';

  @override
  String get addGuildJoinTitle => '커뮤니티 참여하기';

  @override
  String get addGuildJoinDescription => '커뮤니티에 참여하려면 초대 링크를 입력하세요.';

  @override
  String get addGuildInviteLinkLabel => '초대 링크';

  @override
  String get addGuildJoinSubmit => '커뮤니티 참여하기';

  @override
  String get addGuildInviteInvalid => '이 초대는 유효하지 않거나 만료되었습니다.';

  @override
  String get addGuildCreateTitle => '커뮤니티 만들기';

  @override
  String get addGuildCreateDescription => '친구들과 채팅할 커뮤니티를 만드세요.';

  @override
  String get addGuildCreateNameLabel => '커뮤니티 이름';

  @override
  String get addGuildCreateSubmit => '커뮤니티 만들기';

  @override
  String get addGuildCreateFailed => '커뮤니티를 만들 수 없습니다. 다시 시도해 주세요.';

  @override
  String get addGuildCreateClaimTitle => '계정 등록하기';

  @override
  String get addGuildCreateClaimDescription => '커뮤니티를 만들려면 먼저 계정을 등록해야 합니다.';

  @override
  String get addGuildCreateVerifyTitle => '이메일 주소 인증';

  @override
  String get addGuildCreateVerifyDescription =>
      '커뮤니티를 만들려면 먼저 이메일 주소를 인증해야 합니다.';

  @override
  String get addGuildCreateAnimatedIconUnsupported =>
      '새 커뮤니티를 만들 때 움직이는 아이콘은 지원되지 않습니다. 정적 이미지를 사용하세요.';

  @override
  String get addGuildCreateGuidelinesBefore =>
      '커뮤니티를 생성하면 다음 사항을 준수하고 지지하는 데 동의합니다. ';

  @override
  String addGuildCreateGuidelinesLink(String productName) {
    return '$productName 커뮤니티 가이드라인';
  }

  @override
  String get addGuildCreateSingleCommunityBlocked =>
      '이 서버는 커뮤니티가 하나만 존재하므로 추가 커뮤니티를 만들 수 없습니다.';

  @override
  String get addGuildCreateChangeIcon => '아이콘 변경';

  @override
  String get addGuildCreateIconLabel => '커뮤니티 아이콘';

  @override
  String get addGuildCreateIconHint =>
      'PNG, JPEG, WebP, AVIF, HEIC, HEIF, JXL, SVG. 최대 10MB. 권장: 512×512px';

  @override
  String get addGuildImportDescription =>
      '새 커뮤니티에 구조를 가져오려면 Discord 템플릿 URL을 붙여넣으세요.';

  @override
  String get addGuildImportUrlLabel => '템플릿 URL';

  @override
  String get addGuildImportUrlInvalid => '유효한 Discord 템플릿 URL 또는 코드를 입력하세요.';

  @override
  String get addGuildImportFetchFailed =>
      '커뮤니티 템플릿을 가져오지 못했습니다. 템플릿이 존재하지 않거나 외부 서비스에 연결할 수 없습니다.';

  @override
  String get addGuildImportInvalidResponse => '이것은 유효한 템플릿 응답이 아닌 것 같습니다.';

  @override
  String get addGuildImportTemplateLabel => '템플릿';

  @override
  String addGuildImportTemplateStats(
    int textChannelCount,
    int voiceChannelCount,
    int categoryCount,
    int roleCount,
  ) {
    return '텍스트 $textChannelCount개, 음성 $voiceChannelCount개, 카테고리 $categoryCount개, 역할 $roleCount개';
  }

  @override
  String get addGuildImportRemoveIcon => '아이콘 삭제';

  @override
  String get addGuildImportTemplateInvalid => '커뮤니티 템플릿 데이터가 유효하지 않거나 잘못되었습니다.';

  @override
  String get chatMessageRemoveAllReactionsConfirmTitle => '모든 반응 삭제';

  @override
  String get chatMessageRemoveAllReactionsConfirmDescription =>
      '이 메시지의 모든 반응을 삭제하시겠습니까?';

  @override
  String get chatMessagePinConfirm => '고정';

  @override
  String get chatMessagePinConfirmDescription =>
      '모든 채널 멤버가 볼 수 있도록 이 메시지를 고정합니다.';

  @override
  String get chatMessageUnpinConfirmTitle => '메시지 고정 해제';

  @override
  String get chatMessageUnpinConfirmDescription => '이 핀을 과거로 돌려보낼까요?';

  @override
  String systemPinMessage(
    String username,
    String messageLink,
    String allPinsLink,
  ) {
    return '$username님이 이 채널에 $messageLink을(를) 고정했습니다. $allPinsLink을(를) 확인하세요.';
  }

  @override
  String get systemPinMessageMessageLink => '메시지';

  @override
  String get systemPinMessageAllPinsLink => '고정된 모든 메시지';

  @override
  String get channelPinsEmptyTitle => '고정된 메시지 없음';

  @override
  String get channelPinsEmptyDescription => '고정된 메시지가 여기에 표시됩니다.';

  @override
  String get channelDetailsFallbackTitle => '세부 정보';

  @override
  String channelDetailsGroupDmSubtitle(int count) {
    return '그룹 DM · $count명의 멤버';
  }

  @override
  String channelDetailsCloseDmDescription(String name) {
    return '$name님과의 대화를 종료하시겠어요?';
  }

  @override
  String channelDetailsLeaveGroupDescription(String name) {
    return '$name님, 그룹 나가기?';
  }

  @override
  String get channelDetailsChannelSettingsTitle => '채널 설정';

  @override
  String get channelDetailsGroupSettingsTitle => '그룹 설정';

  @override
  String get channelDetailsDmSettingsTitle => 'DM 설정';

  @override
  String get channelDetailsInvitePeople => '친구 초대';

  @override
  String get channelDetailsCopyLink => '링크 복사';

  @override
  String get channelMenuCopyChannelLink => '채널 링크 복사';

  @override
  String get channelMenuCopyRedirectLink => '리디렉션 링크 복사';

  @override
  String get channelDetailsAddFriendsToGroup => '그룹에 친구 추가';

  @override
  String get channelDetailsGroupInvites => '그룹 초대';

  @override
  String get channelDetailsEditChannel => '채널 편집';

  @override
  String get channelDetailsDeleteChannel => '채널 삭제';

  @override
  String get channelSettingsEditCategory => '카테고리 편집';

  @override
  String get channelSettingsTabOverview => '개요';

  @override
  String get channelSettingsTabPermissions => '권한';

  @override
  String get channelSettingsTabInvites => '초대';

  @override
  String get channelSettingsTabWebhooks => '웹훅';

  @override
  String get channelSettingsDeleteChannel => '채널 삭제';

  @override
  String channelSettingsDeleteChannelConfirm(String channelName) {
    return '$channelName을(를) 삭제하시겠어요? 이 작업은 되돌릴 수 없습니다.';
  }

  @override
  String channelSettingsDeleteCategoryConfirm(String categoryName) {
    return '정말 $categoryName을(를) 삭제하시겠어요? 이 작업은 되돌릴 수 없습니다.';
  }

  @override
  String get channelSettingsDeleteCategory => '카테고리 삭제';

  @override
  String get channelSettingsChannelUpdated => '채널 업데이트됨';

  @override
  String get channelSettingsChannelName => '채널 이름';

  @override
  String get channelSettingsCategoryName => '카테고리 이름';

  @override
  String get channelSettingsMyCategory => '내 카테고리';

  @override
  String get categoryExpandCategory => '카테고리 펼치기';

  @override
  String get categoryCollapseCategory => '카테고리 접기';

  @override
  String get categoryExpandAllCategories => '모든 카테고리 펼치기';

  @override
  String get categoryCollapseAllCategories => '모든 카테고리 접기';

  @override
  String get categoryMuteCategory => '카테고리 알림 끄기';

  @override
  String get categoryUnmuteCategory => '카테고리 알림 켜기';

  @override
  String get categoryCopyCategoryId => '카테고리 ID 복사';

  @override
  String get categoryIdCopied => '카테고리 ID 복사됨';

  @override
  String get channelSettingsChannelNamePlaceholder => '일반';

  @override
  String get channelSettingsUrl => 'URL';

  @override
  String get channelSettingsUrlPlaceholder => 'https://example.com';

  @override
  String get channelSettingsTopic => '주제';

  @override
  String get channelSettingsTopicPlaceholder => '이 채널에 주제 추가';

  @override
  String get channelSettingsInsertEmoji => '이모티콘 삽입';

  @override
  String get channelSettingsTopicTooLongTitle => '채널 주제가 너무 깁니다.';

  @override
  String get channelSettingsTopicTooLongMessage => '주제를 줄여서 다시 시도해 주세요.';

  @override
  String get channelSettingsSlowmode => '슬로우 모드';

  @override
  String channelSettingsSlowmodeDescription(
    String bypassSlowmodePermissionLabel,
  ) {
    return '메시지 사이에 대기합니다. \"$bypassSlowmodePermissionLabel\" 권한이 있으면 이 제한을 우회할 수 있습니다.';
  }

  @override
  String get channelSettingsSlowmodeOff => '꺼짐';

  @override
  String channelSettingsSlowmodeSeconds(int seconds) {
    return '$seconds초';
  }

  @override
  String channelSettingsSlowmodeMinutes(int minutes) {
    return '$minutes분';
  }

  @override
  String channelSettingsSlowmodeHours(int hours) {
    return '$hours시간';
  }

  @override
  String channelSettingsSlowmodeOneMinute(int oneMinute) {
    return '$oneMinute분';
  }

  @override
  String channelSettingsSlowmodeOneHour(int oneHour) {
    return '$oneHour시간';
  }

  @override
  String get channelSettingsVoiceQuality => '음성 품질';

  @override
  String get channelSettingsVoiceQualityDescription =>
      '더 높은 비트 전송률 = 더 나은 품질 및 더 높은 대역폭 사용량.';

  @override
  String channelSettingsVoiceQualityKbps(int kilobits) {
    return '${kilobits}kbps';
  }

  @override
  String get channelSettingsParticipantLimit => '참여 인원 제한';

  @override
  String get channelSettingsParticipantLimitDescription =>
      '한 번에 참여할 수 있는 최대 멤버 수입니다. 0은 무제한을 의미합니다.';

  @override
  String channelSettingsParticipantLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '참가자 $count명',
      one: '참가자 1명',
      zero: '무제한',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsConnectionLimit => '연결 제한';

  @override
  String get channelSettingsConnectionLimitDescription =>
      '이 채널에서 한 명의 멤버가 유지할 수 있는 최대 활성 연결 수입니다.';

  @override
  String channelSettingsConnectionLimitValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개의 연결',
      one: '연결 1개',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsVoiceRegion => '음성 지역';

  @override
  String get channelSettingsVoiceRegionDescription =>
      '이 채널의 음성 리전을 선택하세요. 자동은 가장 가까운 리전을 사용합니다.';

  @override
  String get channelSettingsVoiceRegionAutomatic => '자동';

  @override
  String get channelSettingsVoiceRegionsLoadFailed => '음성 지역을 불러올 수 없습니다';

  @override
  String get channelSettingsVoiceRegionsLoadFailedDescription =>
      '잠시 후에 다시 시도해 주세요.';

  @override
  String channelSettingsMatureContentSectionDescription(String scopeLevel) {
    return '이 채널에 대한 $scopeLevel 수준 설정을 재정의합니다. 미성년자 이용 불가 콘텐츠는 진입 전에 게이트 뒤에 표시됩니다.';
  }

  @override
  String get channelSettingsMatureContentInherit => '상속';

  @override
  String get channelSettingsMatureContentOn => '켜짐';

  @override
  String get channelSettingsMatureContentOff => '꺼짐';

  @override
  String get channelSettingsMatureContentOnDescription =>
      '이 채널을 성인용 콘텐츠로 표시합니다.';

  @override
  String get channelSettingsMatureContentOffDescription =>
      '이 채널의 성인 콘텐츠를 제한하지 않고 허용합니다.';

  @override
  String channelSettingsMatureContentInheritsOn(String inheritedSourceLabel) {
    return '$inheritedSourceLabel에서 상속됨: 사용';
  }

  @override
  String channelSettingsMatureContentInheritsOff(String inheritedSourceLabel) {
    return '$inheritedSourceLabel에서 상속됨: 해제';
  }

  @override
  String get channelSettingsMatureContentCategoryScope => '카테고리';

  @override
  String get channelSettingsMatureContentCommunityScope => '커뮤니티';

  @override
  String get channelSettingsContentWarningToggle => '이 채널에 콘텐츠 경고 표시';

  @override
  String get channelSettingsContentWarningToggleDescription =>
      '이 채널에 입장하기 전에 동의 프롬프트를 표시합니다.';

  @override
  String get channelSettingsContentWarningText => '맞춤 경고 문구';

  @override
  String get channelSettingsContentWarningDefault => '민감한 콘텐츠가 포함되어 있습니다.';

  @override
  String get channelSettingsUnknownRole => '알 수 없는 역할';

  @override
  String get channelSettingsUnknownUser => '알 수 없는 사용자';

  @override
  String get channelSettingsEveryoneRole => '@everyone';

  @override
  String get channelSettingsPermissionsAccessOverrides => '접근 권한 재정의';

  @override
  String channelSettingsPermissionsEditAccessFor(String name) {
    return '$name에 대한 액세스 수정';
  }

  @override
  String get channelSettingsPermissionsBackToOverrides => '재정의로 돌아가기';

  @override
  String get channelSettingsPermissionsConfigureBaseAccess =>
      '이 채널의 기본 접근 권한 설정';

  @override
  String get channelSettingsPermissionsConfigureRoleOverrides =>
      '이 역할에 대한 권한 재정의 설정';

  @override
  String get channelSettingsPermissionsConfigureMemberOverrides =>
      '이 멤버에 대한 권한 재정의 설정';

  @override
  String get channelSettingsPermissionsSearchPlaceholder => '권한 검색…';

  @override
  String get channelSettingsPermissionsChannelAccessUpdated => '채널 접근 권한 업데이트됨';

  @override
  String get channelSettingsPermissionsTitle => '접근 제어';

  @override
  String get channelSettingsPermissionsSyncedWithParentPrefix =>
      '이 채널은 상위 카테고리와 동기화됩니다. ';

  @override
  String get channelSettingsPermissionsSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentPrefix =>
      '이 채널은 상위 카테고리와 동기화되지 않았습니다. ';

  @override
  String get channelSettingsPermissionsNotSyncedWithParentSuffix => '.';

  @override
  String get channelSettingsPermissionsSyncWithCategory => '카테고리와 동기화';

  @override
  String get channelSettingsPermissionsSyncedWithParentToast =>
      '채널이 상위 카테고리와 동기화되었습니다';

  @override
  String get channelSettingsPermissionsAddOverride => '권한 재정의 추가';

  @override
  String get channelSettingsPermissionsSearchRolesOrMembers => '역할 또는 멤버 검색…';

  @override
  String get channelSettingsDeleteInvite => '초대 삭제';

  @override
  String get channelSettingsDeleteInviteConfirm =>
      '초대를 삭제할까요? 이 작업은 되돌릴 수 없습니다.';

  @override
  String get channelSettingsCopyInviteCode => '초대 코드 복사';

  @override
  String get channelSettingsCopyInviteUrl => '초대 URL 복사';

  @override
  String get channelSettingsWebhookCreated => '웹훅 생성됨';

  @override
  String get channelSettingsWebhookCreateFailed => '웹훅 생성 실패';

  @override
  String get channelSettingsCreateWebhook => '웹훅 만들기';

  @override
  String get channelSettingsInvitesDescription => '이 채널에 대한 초대 링크를 관리합니다.';

  @override
  String get channelSettingsInvitesCreate => '초대 만들기';

  @override
  String get channelSettingsInvitesEmpty => '초대 링크 없음';

  @override
  String get channelSettingsInvitesEmptyDescription =>
      '이 채널에는 아직 초대 링크가 없습니다. 링크를 만들어 사람들을 이 채널로 초대해 보세요.';

  @override
  String get channelSettingsInvitesLoadFailedDescription =>
      '이 채널의 초대 링크를 불러오는 중 오류가 발생했습니다. 다시 시도해 주세요.';

  @override
  String get channelSettingsWebhooksDescription =>
      '이 채널에 메시지를 게시할 수 있는 수신 웹훅을 관리합니다.';

  @override
  String get channelSettingsWebhooksEmpty => '웹훅 없음';

  @override
  String get channelSettingsWebhooksEmptyDescription =>
      '이 채널에 설정된 웹훅이 없습니다. 외부 애플리케이션이 메시지를 보낼 수 있도록 웹훅을 만드세요.';

  @override
  String get channelSettingsWebhooksUnsupported => '이 채널은 웹훅을 지원하지 않습니다.';

  @override
  String channelSettingsWebhooksPermissionRequired(String permission) {
    return '이 채널의 웹훅을 보거나 수정하려면 \"$permission\" 권한이 필요합니다.';
  }

  @override
  String get channelSettingsWebhooksLoadFailedTitle => '웹훅을 불러오지 못했습니다';

  @override
  String get channelSettingsWebhooksLoadFailedDescription =>
      '이 채널의 웹훅을 불러오는 중 오류가 발생했습니다. 다시 시도해 주세요.';

  @override
  String channelSettingsWebhooksCreatedBy(String creator, String date) {
    return '$creator님이 $date에 생성함';
  }

  @override
  String get channelSettingsWebhooksAvatar => '아바타';

  @override
  String get channelSettingsWebhooksUploadImage => '이미지 업로드';

  @override
  String get channelSettingsWebhooksRemove => '제거';

  @override
  String get channelSettingsWebhooksName => '이름';

  @override
  String get channelSettingsWebhooksNamePlaceholder => '웹훅 이름';

  @override
  String get channelSettingsWebhooksChannel => '채널';

  @override
  String get channelSettingsWebhooksUrl => '웹훅 URL';

  @override
  String get channelSettingsWebhooksCopyUrl => '웹훅 URL 복사';

  @override
  String get channelSettingsWebhooksDelete => '웹훅 삭제';

  @override
  String get channelSettingsWebhooksDeleteFailed => '이 웹훅을 삭제할 수 없습니다';

  @override
  String get channelSettingsWebhooksDeleteConfirm =>
      '이 웹훅을 삭제하시겠어요? 삭제하면 복구할 수 없습니다.';

  @override
  String get channelSettingsWebhookTryAgainInAMoment => '잠시 후에 다시 시도해 주세요.';

  @override
  String get channelMenuOpenChat => '채팅 열기';

  @override
  String get channelMenuDuplicateChannel => '채널 복제';

  @override
  String channelDuplicateHelper(String channelName) {
    return '새 채널은 $channelName의 권한을 그대로 사용합니다.';
  }

  @override
  String channelDuplicateVoiceHelper(String channelName) {
    return '새 음성 채널은 $channelName의 권한, 사용자 수 제한, 비트레이트를 그대로 사용합니다.';
  }

  @override
  String get channelMenuMoveToCategory => '카테고리로 이동';

  @override
  String get channelMenuNoCategory => '카테고리 없음';

  @override
  String get channelMoveCategoryFullTitle => '카테고리가 가득 찼습니다';

  @override
  String channelMoveCategoryFullMessage(int maxChannelsPerCategory) {
    return '이 카테고리에는 이미 최대 $maxChannelsPerCategory개의 채널이 있습니다.';
  }

  @override
  String get channelMenuResetMatureContentAgreeState => '성인 콘텐츠 동의 상태 재설정';

  @override
  String get channelMenuDeleteMyMessagesTitle => '이 채널에서 내 메시지를 삭제할까요?';

  @override
  String get channelMenuDeleteMyMessagesDescription =>
      '이 채널에서 회원님이 보낸 모든 메시지가 영구적으로 삭제됩니다. 이 작업은 되돌릴 수 없습니다.';

  @override
  String get channelMenuDeleteMyMessagesConfirm => '내 메시지 삭제';

  @override
  String get channelMenuDeletedYourMessages => '메시지를 삭제했습니다.';

  @override
  String get channelMenuCouldNotDeleteYourMessages => '내 메시지를 삭제할 수 없습니다';

  @override
  String get channelDetailsSystemMessage => '시스템 메시지';

  @override
  String get channelDetailsTextChannel => '텍스트 채널';

  @override
  String get channelDetailsVoiceChannel => '음성 채널';

  @override
  String get channelDetailsCategory => '카테고리';

  @override
  String get channelDetailsLinkChannel => '채널 연결';

  @override
  String get channelDetailsGenericChannel => '채널';

  @override
  String get channelDetailsMutedConversation => '대화가 음소거되었습니다.';

  @override
  String get channelDetailsUnmutedConversation => '대화 소리가 켜졌어요';

  @override
  String get channelDetailsMutedChannel => '채널 음소거됨';

  @override
  String get channelDetailsUnmutedChannel => '채널의 음소거를 해제했습니다.';

  @override
  String get channelDetailsNotificationSettingsUpdated => '알림 설정이 업데이트되었습니다.';

  @override
  String get channelDetailsTabMembers => '멤버';

  @override
  String get channelDetailsTabPins => '고정 메시지';

  @override
  String get channelDetailsActionMute => '음소거';

  @override
  String get channelDetailsActionUnmute => '음소거 해제';

  @override
  String get channelDetailsActionSearch => '검색';

  @override
  String get channelDetailsActionMore => '더 보기';

  @override
  String get channelDetailsMembersEmptyTitle => '멤버가 없습니다';

  @override
  String get channelDetailsMembersEmptyBody => '멤버가 여기에 표시됩니다.';

  @override
  String get memberListPermissionDeniedTitle => '멤버를 볼 수 없습니다';

  @override
  String get memberListPermissionDeniedBody => '이 커뮤니티에서는 이 채널의 멤버를 볼 수 없습니다';

  @override
  String get memberListUnavailableTitle => '멤버 목록을 불러올 수 없습니다';

  @override
  String get memberListUnavailableBody => '현재 이 커뮤니티의 멤버 목록을 불러올 수 없습니다';

  @override
  String get channelDetailsPinsLoadFailedTitle => '핀을 불러올 수 없습니다';

  @override
  String get channelDetailsPinsGuildEndHint =>
      '\"메시지 고정\" 권한이 있는 멤버는 모든 사람이 볼 수 있도록 메시지를 고정할 수 있습니다.';

  @override
  String get channelDetailsPinsDmEndHint =>
      '이 대화의 메시지를 고정하여 모든 사람이 볼 수 있도록 할 수 있습니다.';

  @override
  String get channelDetailsPinsEndReached => '더 이상 내용이 없습니다';

  @override
  String get channelHeaderPinnedMessages => '고정된 메시지';

  @override
  String get channelHeaderPinnedMessagesUnread => '읽지 않은 고정 메시지';

  @override
  String get channelHeaderMemberList => '멤버 목록';

  @override
  String get channelHeaderInbox => '받은 메시지함';

  @override
  String get channelHeaderNotificationSettingsMuted => '알림 설정, 음소거됨';

  @override
  String get channelHeaderOpenDetails => '채널 세부 정보 열기';

  @override
  String get channelDetailsSearchTitle => '검색';

  @override
  String get channelDetailsSearchHint => '메시지 검색';

  @override
  String get channelDetailsSearchFilterFrom => '보낸 사람';

  @override
  String get channelDetailsSearchFilterHas => '포함';

  @override
  String get channelDetailsSearchFilterIn => '채널 내';

  @override
  String get channelDetailsSearchFilterMentions => '멘션';

  @override
  String get channelDetailsSearchFilterMore => '더 보기';

  @override
  String get channelDetailsSearchMoreFiltersActive => '활성';

  @override
  String channelDetailsSearchChannelsCount(int count) {
    return '채널 $count개';
  }

  @override
  String channelDetailsSearchUsersCount(int count) {
    return '$count명의 사용자';
  }

  @override
  String get channelDetailsSearchAuthorTypeUser => '사용자';

  @override
  String get channelDetailsSearchAuthorTypeBot => '봇';

  @override
  String get channelDetailsSearchAuthorTypeWebhook => '웹훅';

  @override
  String get channelDetailsSearchFilterByChannel => '채널로 필터링';

  @override
  String get channelDetailsSearchChannelsHint => '채널 검색';

  @override
  String get channelDetailsSearchChannelsEmpty => '채널을 찾을 수 없습니다';

  @override
  String get channelDetailsSearchMoreFiltersPinned => '고정됨';

  @override
  String get channelDetailsSearchPinnedTrue => '고정된 항목만';

  @override
  String get channelDetailsSearchPinnedFalse => '고정 제외';

  @override
  String get channelDetailsSearchClearFilter => '지우기';

  @override
  String get channelDetailsSearchMoreFiltersAuthorType => '작성자 유형';

  @override
  String get channelDetailsSearchMoreFiltersDate => '날짜';

  @override
  String get channelDetailsSearchMoreFiltersDateMode => '날짜 모드';

  @override
  String get channelDetailsSearchMoreFiltersPickDate => '날짜 선택';

  @override
  String get channelDetailsSearchMoreFiltersLink => '호스트 이름 링크';

  @override
  String get channelDetailsSearchMoreFiltersFileName => '파일명에 포함';

  @override
  String get channelDetailsSearchMoreFiltersFileType => '파일 확장자';

  @override
  String get channelDetailsSearchContentPoll => '투표';

  @override
  String get channelDetailsSearchContentPollDescription => '투표가 포함된 메시지';

  @override
  String get channelDetailsSearchContentForward => '전달';

  @override
  String get channelDetailsSearchContentForwardDescription => '전달된 메시지';

  @override
  String get channelDetailsSearchFilterSort => '정렬';

  @override
  String get channelHeaderSearchFiltersTitle => '검색 필터';

  @override
  String get channelHeaderSearchRecentTitle => '최근 검색';

  @override
  String get channelHeaderSearchUsersTitle => '사용자';

  @override
  String get channelHeaderSearchChannelsTitle => '채널';

  @override
  String get channelHeaderSearchValuesTitle => '값';

  @override
  String get channelHeaderSearchDatesTitle => '날짜';

  @override
  String get channelHeaderSearchDefaultBadge => '기본';

  @override
  String get channelHeaderSearchClearHistory => '지우기';

  @override
  String get channelSearchRemoveRecent => '최근 검색에서 삭제';

  @override
  String get channelSearchFiltersButton => '필터';

  @override
  String get channelSearchFilterMenuTitle => '결과 필터링';

  @override
  String get channelSearchFilterFromLabel => '특정 사용자가 보낸 메시지';

  @override
  String get channelSearchFilterMentionsLabel => '특정 사용자를 멘션한 메시지';

  @override
  String get channelSearchFilterHasLabel => '링크, 파일 또는 임베드 포함';

  @override
  String get channelSearchFilterInLabel => '특정 채널에서 보낸 메시지';

  @override
  String get channelSearchFilterDuringLabel => '특정 날짜에 보낸 메시지';

  @override
  String get channelSearchFilterBeforeLabel => '특정 날짜 이전에 보낸 메시지';

  @override
  String get channelSearchFilterAfterLabel => '특정 날짜 이후에 보낸 메시지';

  @override
  String get channelSearchFilterPinnedLabel => '고정 여부';

  @override
  String get channelSearchFilterAuthorTypeLabel => '작성자 유형별';

  @override
  String get channelSearchDateToday => '오늘';

  @override
  String get channelSearchDateYesterday => '어제';

  @override
  String get channelSearchTabMessages => '메시지';

  @override
  String get channelSearchTabImages => '이미지';

  @override
  String get channelSearchTabPins => '고정 메시지';

  @override
  String get channelSearchTabLinks => '링크';

  @override
  String get channelSearchTabFiles => '파일';

  @override
  String channelSearchTabCount(String label, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$label ($countString)';
  }

  @override
  String get channelSearchOpenFailedTitle => '검색 결과를 열 수 없습니다';

  @override
  String get channelSearchOpenFailedBody =>
      '해당 메시지가 삭제되었거나 대화에 대한 접근 권한이 없습니다.';

  @override
  String get channelSearchErrorTitle => '오류';

  @override
  String get channelSearchErrorFallback => '검색하는 중 오류가 발생했습니다.';

  @override
  String get channelSearchLoadMoreFailed => '결과를 더 불러오지 못했습니다.';

  @override
  String get channelSearchTryAgain => '다시 시도';

  @override
  String get channelSearchNothingToSearchTitle => '검색할 내용이 없습니다';

  @override
  String channelSearchNothingToSearchBody(String query) {
    return '$query의 어떤 부분도 적용할 수 없었습니다. 밑줄이 그어진 값을 수정하거나 검색할 내용을 입력하세요.';
  }

  @override
  String channelSearchPageLimitNotice(int maxPages) {
    final intl.NumberFormat maxPagesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String maxPagesString = maxPagesNumberFormat.format(maxPages);

    return '결과는 처음 $maxPagesString페이지만 표시할 수 있습니다. 더 구체적으로 검색해 보세요.';
  }

  @override
  String uiPaginationGoToPage(int page) {
    return '$page페이지로 이동';
  }

  @override
  String get uiPaginationJumpToPage => '페이지로 바로 이동';

  @override
  String get uiPaginationPageInputLabel => '페이지로 이동';

  @override
  String channelSearchScopeStatus(String label) {
    return '검색 범위: $label';
  }

  @override
  String channelSearchSortStatus(String label) {
    return '정렬 방식: $label';
  }

  @override
  String get channelHeaderSearchFilterDescFrom => '사용자';

  @override
  String get channelHeaderSearchFilterDescMentions => '사용자';

  @override
  String get channelHeaderSearchFilterDescHas =>
      '링크, 임베드, 이미지, 동영상, 소리, 파일, 스티커 등';

  @override
  String get channelHeaderSearchFilterDescBefore => '날짜 또는 날짜 범위';

  @override
  String get channelHeaderSearchFilterDescOn => '날짜 또는 날짜 범위';

  @override
  String get channelHeaderSearchFilterDescDuring => '날짜 또는 날짜 범위';

  @override
  String get channelHeaderSearchFilterDescAfter => '날짜 또는 날짜 범위';

  @override
  String get channelHeaderSearchFilterDescIn => '채널';

  @override
  String get channelHeaderSearchFilterDescPinned => '참 또는 거짓';

  @override
  String get channelHeaderSearchFilterDescAuthorType => '사용자, 봇 또는 웹훅';

  @override
  String get channelHeaderSearchFilterDescLinkFrom => '예: example.com';

  @override
  String get channelHeaderSearchFilterDescFileName => '첨부 파일 이름의 일부';

  @override
  String get channelHeaderSearchFilterDescFileType => '파일 확장자(예: png)';

  @override
  String get channelHeaderSearchFilterDescSort => '시간 또는 관련성';

  @override
  String get channelHeaderSearchFilterDescOrder => '오름차순 또는 내림차순';

  @override
  String get channelHeaderSearchFilterDescExcludeUser => '특정 사용자 제외';

  @override
  String channelHeaderSearchFilterDescExcludeHas(String values) {
    return '$values 제외';
  }

  @override
  String get channelHeaderSearchFilterDescExcludeIn => '특정 채널 제외';

  @override
  String get channelHeaderSearchFilterDescExcludeLink =>
      '특정 호스트 이름 제외 (예: example.com)';

  @override
  String get channelHeaderSearchFilterDescExcludeFileName => '첨부 파일 이름의 일부 제외';

  @override
  String get channelHeaderSearchFilterDescExcludeFileType =>
      '파일 확장자 제외 (예: png)';

  @override
  String channelHeaderSearchScopeButtonLabel(String label) {
    return '검색 범위: $label';
  }

  @override
  String get channelHeaderSearchSuggestionsLabel => '검색 추천';

  @override
  String get channelHeaderSearchShortcutsHint =>
      '방향키로 추천 항목을 탐색합니다. Enter로 선택, Escape로 지우기, Tab으로 이동합니다.';

  @override
  String channelHeaderSearchSuggestionsAvailable(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '추천 항목 $count개 있음',
      one: '추천 항목 1개 있음',
    );
    return '$_temp0';
  }

  @override
  String channelHeaderSearchSuggestionPosition(int position, int total) {
    return '전체 $total개 중 $position번째 추천 항목';
  }

  @override
  String get channelHeaderSearchUnnamedChannel => '이름 없음';

  @override
  String get channelSearchDateNow => '지금';

  @override
  String channelDetailsSearchResultCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '결과 $countString개',
      one: '결과 1개',
    );
    return '$_temp0';
  }

  @override
  String get channelDetailsSearchFilterByUser => '사용자로 필터링';

  @override
  String get channelDetailsSearchFilterByContent => '콘텐츠로 필터링';

  @override
  String get channelDetailsSearchSortBy => '정렬 기준';

  @override
  String get channelDetailsSearchIn => '검색 범위';

  @override
  String get channelDetailsSearchEmptyTitle => '이 대화 검색';

  @override
  String get channelDetailsSearchEmptyBody =>
      '메시지를 찾으려면 텍스트, 작성자 또는 콘텐츠 필터를 입력하세요.';

  @override
  String get channelDetailsSearchIndexingTitle => '메시지 색인 생성 중';

  @override
  String get channelDetailsSearchIndexingBody =>
      '잠시 후 검색이 이 범위를 색인하는 것을 완료하면 다시 시도하세요.';

  @override
  String get channelDetailsSearchNoResultsTitle => '결과 없음';

  @override
  String get channelDetailsSearchNoResultsBody => '다른 검색어 또는 필터를 사용해 보세요.';

  @override
  String get channelDetailsMembersOnline => '온라인';

  @override
  String get channelDetailsMembersOffline => '오프라인';

  @override
  String get channelDetailsMemberYou => '나';

  @override
  String get channelDetailsSearchUsersHint => '사용자 검색';

  @override
  String get channelDetailsSearchUsersTypeToSearch => '멤버를 검색하려면 입력하세요';

  @override
  String get channelDetailsSearchUsersEmpty => '사용자를 찾을 수 없습니다';

  @override
  String get channelDetailsSearchUsersNoAvailable => '사용 가능한 사용자 없음';

  @override
  String get channelDetailsDone => '완료';

  @override
  String get channelDetailsHasFilterPrompt => '다음 내용을 포함하는 메시지 표시:';

  @override
  String get channelDetailsRetry => '다시 시도';

  @override
  String get channelDetailsPinnedMessageTitle => '고정된 메시지';

  @override
  String get channelDetailsSearchResultTitle => '검색 결과';

  @override
  String get channelDetailsJumpToMessage => '메시지로 이동';

  @override
  String get channelDetailsUnpinMessage => '메시지 고정 해제';

  @override
  String get channelDetailsCopyMessageLink => '메시지 링크 복사';

  @override
  String get channelDetailsCopyMessageId => '메시지 ID 복사';

  @override
  String get channelDetailsMessageUnpinned => '메시지 고정 해제됨';

  @override
  String get channelDetailsSearchScopeCurrentCommunity => '현재 커뮤니티';

  @override
  String get channelDetailsSearchScopeCurrentDm => '현재 DM';

  @override
  String get channelDetailsSearchScopeAllCommunities => '모든 커뮤니티';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuild => '모든 DM만';

  @override
  String get channelDetailsSearchScopeAllDms => '모든 DM';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuild => '열려 있는 DM만';

  @override
  String get channelDetailsSearchScopeOpenDms => '열려 있는 DM';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunities => '모든 DM 및 커뮤니티';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunities =>
      '열려 있는 DM + 커뮤니티';

  @override
  String get channelDetailsSearchScopeCurrentCommunityDescription =>
      '현재 커뮤니티에서만 검색';

  @override
  String get channelDetailsSearchScopeCurrentDmDescription => '현재 DM에서만 검색';

  @override
  String get channelDetailsSearchScopeAllCommunitiesDescription =>
      '현재 참여 중인 모든 커뮤니티에서';

  @override
  String get channelDetailsSearchScopeAllDmsOnlyGuildDescription =>
      '지금까지 참여한 모든 DM에서만';

  @override
  String get channelDetailsSearchScopeAllDmsDescription => '지금까지 참여한 모든 DM에서';

  @override
  String get channelDetailsSearchScopeOpenDmsOnlyGuildDescription =>
      '열려 있는 모든 DM에서';

  @override
  String get channelDetailsSearchScopeOpenDmsDescription => '현재 열려 있는 모든 DM에서';

  @override
  String get channelDetailsSearchScopeAllDmsAndCommunitiesDescription =>
      '지금까지 참여한 모든 DM과 현재 참여 중인 모든 커뮤니티';

  @override
  String get channelDetailsSearchScopeOpenDmsAndCommunitiesDescription =>
      '열려 있는 모든 DM 및 참여 중인 모든 커뮤니티';

  @override
  String get channelDetailsSearchSortNewest => '최신순';

  @override
  String get channelDetailsSearchSortOldest => '오래된 순';

  @override
  String get channelDetailsSearchSortRelevance => '정확도순';

  @override
  String get channelDetailsSearchSortNewestDescription => '최신 메시지 먼저 표시';

  @override
  String get channelDetailsSearchSortOldestDescription => '오래된 메시지 먼저 표시';

  @override
  String get channelDetailsSearchSortRelevanceDescription =>
      '가장 관련성 높은 메시지 먼저 표시';

  @override
  String get channelDetailsSearchContentImage => '이미지 업로드';

  @override
  String get channelDetailsSearchContentVideo => '동영상 업로드';

  @override
  String get channelDetailsSearchContentAudio => '오디오 업로드';

  @override
  String get channelDetailsSearchContentFile => '파일 업로드';

  @override
  String get channelDetailsSearchContentLink => '링크';

  @override
  String get channelDetailsSearchContentEmbed => '링크 미리보기 또는 임베드';

  @override
  String get channelDetailsSearchContentSticker => '스티커';

  @override
  String get channelDetailsSearchContentImageDescription => '업로드된 이미지 파일만';

  @override
  String get channelDetailsSearchContentVideoDescription => '업로드된 동영상 파일만';

  @override
  String get channelDetailsSearchContentAudioDescription => '업로드된 오디오 파일만';

  @override
  String get channelDetailsSearchContentFileDescription => '업로드된 모든 첨부 파일';

  @override
  String get channelDetailsSearchContentLinkDescription => '메시지 텍스트에 입력된 URL';

  @override
  String get channelDetailsSearchContentEmbedDescription =>
      '업로드 파일이 아닌 링크 미리보기 및 리치 임베드';

  @override
  String get channelDetailsSearchContentStickerDescription => '메시지에 스티커 첨부됨';

  @override
  String channelDetailsSearchContentTypesCount(int count) {
    return '$count가지 유형';
  }

  @override
  String get personalNotesTitle => '개인 노트';

  @override
  String get personalNotesSubtitle => '생각과 미리 알림을 위한 나만의 공간';

  @override
  String groupDmWelcome(String displayName) {
    return '$displayName에 오신 것을 환영합니다. 친구를 추가하여 그룹을 시작하세요.';
  }

  @override
  String get groupDmWelcomeEditGroup => '그룹 편집';

  @override
  String get groupDmWelcomeAddFriends => '그룹에 친구 추가';

  @override
  String get dmGroupInvites => '초대';

  @override
  String get groupDmEditTitle => '그룹 편집';

  @override
  String get groupDmGroupName => '그룹 이름';

  @override
  String get groupDmMyGroup => '내 그룹';

  @override
  String get groupDmGroupNameMaxLength => '그룹 이름은 100자를 초과할 수 없습니다';

  @override
  String get groupDmGroupIcon => '그룹 아이콘';

  @override
  String get groupDmUploadIcon => '아이콘 업로드';

  @override
  String get groupDmChangeIcon => '아이콘 변경';

  @override
  String get groupDmRemoveIcon => '아이콘 삭제';

  @override
  String get groupDmUpdated => '그룹이 업데이트되었습니다';

  @override
  String get groupDmUpdateFailed => '그룹을 업데이트할 수 없습니다. 다시 시도하세요.';

  @override
  String get groupDmAnimatedIconNotSupported =>
      '움직이는 아이콘은 지원되지 않습니다. 정적 이미지를 사용하세요.';

  @override
  String get groupDmAnimatedIconNotSupportedTitle => '움직이는 아이콘은 지원되지 않습니다';

  @override
  String get groupDmIconFileTooLargeTitle => '아이콘 파일이 너무 큽니다';

  @override
  String groupDmIconFileTooLargeBody(String maxSize) {
    return '아이콘 파일이 너무 큽니다. $maxSize보다 작은 파일을 선택하세요.';
  }

  @override
  String get groupDmUnsupportedIconFormat => '지원되지 않는 아이콘 형식';

  @override
  String get groupDmUnsupportedIconFormatBody => '지원되지 않는 파일 유형입니다.';

  @override
  String get groupDmInvalidImage => '잘못된 이미지';

  @override
  String get groupDmInvalidImageBody => '이미지가 유효하지 않습니다. 다른 이미지를 시도해 보세요.';

  @override
  String get groupDmAddFriends => '추가';

  @override
  String get groupDmOrSendInvite => '또는 친구에게 초대 보내기:';

  @override
  String get groupDmGenerateInviteLink => '초대 링크 생성';

  @override
  String get groupDmCreateInvite => '만들기';

  @override
  String get groupDmInviteExpires24Hours => '초대 링크는 24시간 후에 만료됩니다';

  @override
  String get groupDmAddFriendFailed => '그룹에 친구를 추가할 수 없습니다. 다시 시도해 주세요.';

  @override
  String get groupDmGroupFull => '이 그룹이 가득 찼습니다. 다른 사람을 추가하려면 먼저 누군가를 내보내세요.';

  @override
  String get groupDmRateLimited => '너무 빠릅니다. 잠시 기다렸다가 다시 시도해 주세요.';

  @override
  String get groupDmCreateInviteFailedBody => '초대 링크를 생성할 수 없습니다. 다시 시도해 주세요.';

  @override
  String get guildNavbarCreateInviteFailed => '초대 링크를 만들 수 없습니다. 다시 시도해 주세요.';

  @override
  String get guildNavbarCreateInviteMissingPermissions =>
      '이 채널에서 초대장을 만들 권한이 없습니다.';

  @override
  String get guildNavbarCreateInviteMaxInvites => '이 커뮤니티는 초대 제한에 도달했습니다.';

  @override
  String get groupDmCopyInviteFailed => '초대 링크 복사 실패';

  @override
  String get groupDmInvitesOwnerOnly => '그룹 소유자만 초대를 관리할 수 있습니다.';

  @override
  String get groupDmNoInvitesCreated => '생성된 초대 없음';

  @override
  String get groupDmLoadingInvites => '초대 불러오는 중...';

  @override
  String get groupDmInvitesLoadFailed => '초대를 불러오지 못했습니다. 다시 시도해 주세요.';

  @override
  String get groupDmInvitesRevokeConfirm => '이 초대를 취소하시겠어요? 되돌릴 수 없어요.';

  @override
  String get groupDmInviteRevoked => '초대 취소됨';

  @override
  String get groupDmRemoveFromGroup => '그룹에서 내보내기';

  @override
  String groupDmRemoveFromGroupConfirm(String userName) {
    return '$userName님을 그룹에서 내보낼까요?';
  }

  @override
  String get groupDmRemoveFromGroupAction => '제거';

  @override
  String get groupDmRemovedFromGroup => '그룹에서 내보냈습니다';

  @override
  String groupDmRemoveFromGroupFailed(String userName) {
    return '$userName님이 아직 그룹에 있습니다. 잠시 후 다시 시도해 주세요.';
  }

  @override
  String groupDmInviteCreatedByExpires(String name, String time) {
    return '$name님이 만들었으며, $time 후에 만료됩니다.';
  }

  @override
  String channelWelcomeDescription(String channelName) {
    return '$channelName의 시작입니다.';
  }

  @override
  String get personalNotesComposerHint => '자신에게 메시지 보내기';

  @override
  String channelComposerHint(String channelName) {
    return '#$channelName에 메시지 보내기';
  }

  @override
  String dmComposerHint(String recipientName) {
    return '@$recipientName님에게 메시지 보내기';
  }

  @override
  String groupDmNamedComposerHint(String groupName) {
    return '$groupName에 메시지 보내기';
  }

  @override
  String get groupDmComposerHint => '메시지 그룹';

  @override
  String get composerHint => '메시지';

  @override
  String get composerOpenExpressionPicker => '이모티콘 및 미디어 선택 열기';

  @override
  String get composerShowKeyboard => '키보드 보기';

  @override
  String get composerCloseAttachmentPanel => '첨부 파일 선택 창 닫기';

  @override
  String get composerSendMessage => '메시지 보내기';

  @override
  String get chatAttachmentPanelPhotos => '사진';

  @override
  String get chatAttachmentPanelFiles => '파일';

  @override
  String get chatAttachmentLibraryPermissionTitle => '사진 보관함 접근이 필요합니다';

  @override
  String get chatAttachmentLibraryPermissionBody =>
      '최근 사진 및 동영상을 찾아 첨부하려면 사진 보관함 접근을 허용하세요.';

  @override
  String get chatAttachmentLibraryPermissionSettings => '설정 열기';

  @override
  String get chatAttachmentLibraryLimitedBody =>
      '공유하도록 선택한 사진과 동영상만 여기에 표시됩니다.';

  @override
  String get chatAttachmentLibraryLimitedManage => '관리';

  @override
  String messageAccessibilityLabel(String author, String summary) {
    return '$author, $summary';
  }

  @override
  String get messageAccessibilitySendingSuffix => '보내는 중';

  @override
  String get messageAccessibilityFailedSuffix => ', 전송 실패';

  @override
  String get messageAccessibilityAttachmentSummary => '첨부 파일';

  @override
  String messageAccessibilityAttachmentsSummary(int count) {
    return '$count개의 첨부 파일';
  }

  @override
  String get messageAccessibilityImageSummary => '이미지';

  @override
  String get messageAccessibilityVideoSummary => '동영상';

  @override
  String get messageAccessibilityAudioSummary => '오디오 파일';

  @override
  String messageAccessibilityStickerSummary(String name) {
    return '스티커 $name';
  }

  @override
  String messageAccessibilityFileSummary(String filename) {
    return '파일 $filename';
  }

  @override
  String get messageAccessibilitySpoilerAttachmentSummary => '스포일러 첨부 파일';

  @override
  String get messageAccessibilityEmbedSummary => '임베드';

  @override
  String get messageAccessibilityEmptySummary => '메시지';

  @override
  String get personalNotesPrivateSpace => '나만의 공간';

  @override
  String get purgePersonalNotes => '개인 노트 비우기';

  @override
  String get purgePersonalNotesConfirmDescription =>
      '개인 메모의 모든 메시지와 첨부 파일이 영구적으로 삭제됩니다. 이 작업은 되돌릴 수 없습니다.';

  @override
  String get purgePersonalNotesConfirmButton => '비우기';

  @override
  String purgePersonalNotesSuccess(int count) {
    return '개인 메모에서 $count개의 메시지를 삭제했습니다';
  }

  @override
  String get purgePersonalNotesAlreadyEmpty => '개인 노트가 이미 비어 있습니다';

  @override
  String get purgePersonalNotesFailed => '개인 메모를 지울 수 없습니다';

  @override
  String get userSettingsGroupYourAccount => '계정';

  @override
  String get userSettingsGroupBilling => '결제';

  @override
  String get userSettingsGroupApplication => '앱';

  @override
  String get userSettingsGroupDeveloper => '개발자';

  @override
  String get userSettingsGroupStaffOnly => '직원 전용';

  @override
  String get userSettingsSearchPlaceholder => '설정 검색...';

  @override
  String get userSettingsSearchClear => '검색 지우기';

  @override
  String get userSettingsSearchNoResults => '설정 없음';

  @override
  String get userSettingsCopyLinkToSection => '섹션 링크 복사';

  @override
  String get userSettingsCopyLinkToPage => '페이지 링크 복사';

  @override
  String userSettingsJumpLinkPremiumPage(String productName) {
    return '$productName 페이지';
  }

  @override
  String get userSettingsNavProfile => '프로필';

  @override
  String get userSettingsNavSecurityLogin => '보안 및 로그인';

  @override
  String get userSettingsNavFluxerPlutonium => 'OpenPak Plutonium';

  @override
  String get userSettingsNavGiftsAndCodes => '선물';

  @override
  String get giftSettingsClaimAccountTitle => '계정 등록하기';

  @override
  String get giftSettingsClaimAccountDescription =>
      'Plutonium 선물 코드를 사용하거나 관리하려면 계정을 등록하세요.';

  @override
  String get giftSettingsRedeemTitle => '선물 사용하기';

  @override
  String get giftSettingsRedeemDescription =>
      '계정에 Plutonium을 등록하려면 선물 코드를 입력하세요.';

  @override
  String get giftSettingsRedeemPlaceholder => '선물 코드 입력…';

  @override
  String get giftSettingsRedeemButton => '사용하기';

  @override
  String get giftSettingsRedeemSuccess =>
      '선물이 성공적으로 사용되었습니다. Plutonium을 즐겨보세요.';

  @override
  String get giftSettingsPurchasedTitle => '구매한 선물';

  @override
  String get giftSettingsPurchasedDescription =>
      '구매한 Plutonium 선물 코드의 관리. 특별한 사람에게 선물 URL을 공유하거나 직접 사용하세요!';

  @override
  String get giftSettingsEmptyTitle => '아직 선물이 없어요';

  @override
  String get giftSettingsEmptyDescription =>
      'Plutonium 탭에서 Plutonium 선물을 구매하여 친구들과 공유하세요.';

  @override
  String get giftSettingsGoToPlutonium => 'Plutonium으로 이동';

  @override
  String get giftSettingsLoadFailedTitle => '선물함을 불러오지 못했습니다';

  @override
  String get giftSettingsLoadFailedDescription => '나중에 다시 시도해 주세요.';

  @override
  String get giftSettingsTryAgain => '다시 시도';

  @override
  String get giftSettingsGiftUrl => '선물 URL';

  @override
  String get giftSettingsCopy => '복사';

  @override
  String get giftSettingsCopied => '복사됨';

  @override
  String giftSettingsPurchasedDate(String date) {
    return '$date에 구매함';
  }

  @override
  String giftSettingsRedeemedDate(String date) {
    return '$date에 선물함';
  }

  @override
  String giftSettingsRedeemedBy(String name) {
    return '$name(님이) 사용하셨습니다';
  }

  @override
  String get giftSettingsAlreadyRedeemed => '선물이 사용되었습니다';

  @override
  String get giftSettingsRedeemForYourself => '내 계정으로 사용';

  @override
  String get giftSettingsShareWithFriend => '친구에게 공유하기';

  @override
  String get giftLinkExpiredMessage => '이 선물 링크는 만료되었습니다.';

  @override
  String get giftForSomeoneElse => '이 선물은 다른 사람에게 지정되어 있습니다.';

  @override
  String giftCommunityMembersOnly(String communityName) {
    return '$communityName 멤버만 이 선물을 받을 수 있습니다.';
  }

  @override
  String get giftCommunityMembersOnlyUnknown =>
      '이 선물이 지정된 커뮤니티의 멤버만 받을 수 있습니다.';

  @override
  String giftNonPremiumOnlyMessage(String productName) {
    return '이 선물은 아직 $productName을(를) 이용하지 않는 사용자만 받을 수 있습니다.';
  }

  @override
  String giftForUser(String name) {
    return '$name님 전용';
  }

  @override
  String giftForCommunityMembers(String communityName) {
    return '$communityName 멤버 전용';
  }

  @override
  String get giftForAnyone => '링크를 가진 누구나';

  @override
  String giftOnlyWithoutPremium(String productName) {
    return '$productName 미보유자만 가능';
  }

  @override
  String get giftBusy => '지금 다른 사람이 이 선물을 수령하고 있습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get giftUpdateFailedTitle => '선물을 업데이트할 수 없습니다';

  @override
  String get giftUpdateFailedMessage => '잠시 후 다시 시도해 주세요.';

  @override
  String get giftManage => '선물 관리';

  @override
  String giftLinkExpiresInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count분 후 링크 만료',
      one: '1분 후 링크 만료',
    );
    return '$_temp0';
  }

  @override
  String giftLinkExpiresInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count시간 후 링크 만료',
      one: '1시간 후 링크 만료',
    );
    return '$_temp0';
  }

  @override
  String giftLinkExpiresInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count일 후 링크 만료',
      one: '1일 후 링크 만료',
    );
    return '$_temp0';
  }

  @override
  String get giftLinkExpiredShort => '링크 만료됨';

  @override
  String get giftNewLinkMade => '새 링크가 생성되었습니다. 이전 링크는 더 이상 작동하지 않습니다.';

  @override
  String giftLengthDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count일',
      one: '1일',
    );
    return '$_temp0';
  }

  @override
  String giftLengthWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count주',
      one: '1주',
    );
    return '$_temp0';
  }

  @override
  String giftLengthMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개월',
      one: '1개월',
    );
    return '$_temp0';
  }

  @override
  String giftLengthYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count년',
      one: '1년',
    );
    return '$_temp0';
  }

  @override
  String get giftInventoryReadyTitle => '보낼 준비 완료';

  @override
  String get giftInventoryReadyDescription => '선물을 보내기 전까지는 아무도 받을 수 없습니다.';

  @override
  String giftInventoryReadyCount(int count) {
    return '$count개 준비됨';
  }

  @override
  String giftInventoryReadyMenuTitle(String length, int count) {
    return '$length, $count개 준비됨';
  }

  @override
  String giftInventorySentMenuTitleForUser(String length, String name) {
    return '$name님에게 보낸 $length';
  }

  @override
  String giftInventorySentMenuTitleForCommunity(
    String length,
    String communityName,
  ) {
    return '$communityName 멤버용 $length';
  }

  @override
  String giftInventorySentMenuTitleForAnyone(String length) {
    return '$length, 링크를 가진 누구나';
  }

  @override
  String get giftInventorySendOne => '1개 보내기';

  @override
  String get giftInventorySendSeveral => '여러 개 보내기';

  @override
  String get giftInventoryCopyLinks => '링크 복사';

  @override
  String get giftInventoryDownloadLinks => '링크 다운로드';

  @override
  String get giftInventoryLinksSaved => '선물 링크가 저장되었습니다';

  @override
  String get giftInventoryMoreActions => '추가 작업';

  @override
  String get giftInventoryRedeemOneForYourself => '본인 계정에 1개 사용하기';

  @override
  String get giftInventoryRedeemConfirmTitle => '이 선물을 본인 계정에 사용하시겠습니까?';

  @override
  String giftInventoryRedeemConfirmBody(String duration) {
    return '계정에 $duration이(가) 추가되며, 사용 후에는 다른 사람에게 보낼 수 없습니다.';
  }

  @override
  String get giftInventorySentTitle => '보낸 선물';

  @override
  String get giftInventoryClaimedTitle => '수령됨';

  @override
  String get giftInventoryClaimedDescription => '최근 7일 동안 수령된 선물입니다.';

  @override
  String giftInventoryClaimedBy(String name, String date) {
    return '$date에 $name님이 수령함';
  }

  @override
  String giftInventoryClaimedOn(String date) {
    return '$date에 수령됨';
  }

  @override
  String get giftInventoryCopyLink => '링크 복사';

  @override
  String get giftInventoryEdit => '편집';

  @override
  String get giftInventoryNewLink => '새 링크';

  @override
  String get giftInventoryStopLink => '링크 중지';

  @override
  String get giftInventoryLinkStopped => '링크가 중지되었습니다. 선물을 다시 보낼 수 있습니다.';

  @override
  String get giftInventoryCantBeClaimed => '지금은 수령할 수 없습니다. 편집하여 다른 대상을 선택하세요.';

  @override
  String get giftInventoryLinkCopied => '선물 링크가 복사되었습니다';

  @override
  String get giftSendTitle => '선물 보내기';

  @override
  String giftSendDurationTitle(String duration) {
    return '$duration 보내기';
  }

  @override
  String get giftEditTitle => '선물 편집';

  @override
  String get giftSendGiftField => '선물';

  @override
  String giftSendReadyOption(String duration, int count) {
    return '$duration, $count개 준비됨';
  }

  @override
  String get giftSendWhoCanClaim => '수령 가능 대상';

  @override
  String get giftSendSpecificPerson => '특정 사용자';

  @override
  String get giftSendCommunityMembers => '커뮤니티 멤버';

  @override
  String get giftSendPersonField => '사용자';

  @override
  String get giftSendChoosePerson => '사용자 선택';

  @override
  String get giftSendSearchPeople => '사용자 검색';

  @override
  String get giftSendNoPeople => '사용자를 찾을 수 없습니다';

  @override
  String get giftSendCommunityField => '커뮤니티';

  @override
  String get giftSendChooseCommunity => '커뮤니티 선택';

  @override
  String get giftSendAnyoneNote => '링크를 보는 사람이라면 스크립트를 통해서라도 누구나 수령할 수 있습니다.';

  @override
  String get giftSendLinkExpires => '링크 만료 시간';

  @override
  String get giftSendKeepCurrent => '현재 설정 유지';

  @override
  String get giftSendNever => '만료 안 함';

  @override
  String get giftSendOneHour => '1시간';

  @override
  String get giftSendOneDay => '1일';

  @override
  String get giftSendSevenDays => '7일';

  @override
  String get giftSendThirtyDays => '30일';

  @override
  String giftSendPostInChannel(String channelName) {
    return '#$channelName에 게시';
  }

  @override
  String get giftSendSend => '보내기';

  @override
  String get giftSendAsDm => 'DM으로 보내기';

  @override
  String get giftSendAnother => '다른 선물 보내기';

  @override
  String get giftSendBuyMore => '더 구매하기';

  @override
  String get giftSendBuyGift => '선물 구매하기';

  @override
  String get giftSendNoGiftsReady => '보낼 수 있는 선물이 없습니다.';

  @override
  String get giftSendSentTitle => '선물 전송 완료';

  @override
  String get giftSendLinkCopiedTitle => '선물 링크 복사됨';

  @override
  String get giftSendLinkReadyTitle => '선물 링크 준비됨';

  @override
  String get giftSendNotDelivered =>
      '선물 링크는 생성되었지만 전송하지 못했습니다. 링크를 복사하여 직접 보내 주세요.';

  @override
  String get giftSendCopy => '복사';

  @override
  String get giftSendUpdated => '선물이 업데이트되었습니다';

  @override
  String get giftSendSave => '저장';

  @override
  String get giftSendCancel => '취소';

  @override
  String get giftSendDone => '완료';

  @override
  String get giftSendHowMany => '수량';

  @override
  String giftSendMakeLinks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '링크 $count개 만들기',
      one: '링크 1개 만들기',
    );
    return '$_temp0';
  }

  @override
  String giftSendLinksReadyTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '링크 $count개 준비됨',
      one: '링크 1개 준비됨',
    );
    return '$_temp0';
  }

  @override
  String giftSendFewerReady(int requested) {
    String _temp0 = intl.Intl.pluralLogic(
      requested,
      locale: localeName,
      other: '선물 $requested개를 선택했지만 준비된 선물이 부족합니다.',
      one: '선물 1개를 선택했지만 준비된 선물이 부족합니다.',
    );
    return '$_temp0';
  }

  @override
  String get giftSendDownload => '다운로드';

  @override
  String get giftSendPostFailedTitle => '선물을 게시하지 못했습니다';

  @override
  String get giftSendPostFailedMessage => '잠시 후 다시 시도해 주세요.';

  @override
  String get giftQuantityLabel => '수량';

  @override
  String get giftQuantityDecrease => '선물 1개 줄이기';

  @override
  String get giftQuantityIncrease => '선물 1개 늘리기';

  @override
  String giftPurchaseTitle(String productName) {
    return '$productName 선물하기';
  }

  @override
  String get giftPurchaseLength => '선물 기간';

  @override
  String get giftPurchaseOneYear => '1년';

  @override
  String get giftPurchaseSixMonths => '6개월';

  @override
  String get giftPurchaseOneMonth => '1개월';

  @override
  String giftPurchaseSavePercent(int percent) {
    return '$percent% 할인';
  }

  @override
  String giftPurchaseBuyGifts(int count, String total) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '선물 $count개 구매 ($total)',
      one: '선물 1개 구매 ($total)',
    );
    return '$_temp0';
  }

  @override
  String get giftPurchaseUnavailable => '지금은 선물을 구매할 수 없습니다.';

  @override
  String giftChatSendToPerson(int count, String length, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '선물 $count개를 $name님에게 보내시겠습니까?',
      one: '$length 선물을 $name님에게 보내시겠습니까?',
    );
    return '$_temp0';
  }

  @override
  String giftChatSendHere(int count, String length) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '선물 $count개를 여기에 보내시겠습니까?',
      one: '$length 선물을 여기에 보내시겠습니까?',
    );
    return '$_temp0';
  }

  @override
  String get giftChatSend => '보내기';

  @override
  String get giftChatNotNow => '나중에';

  @override
  String get giftCsvLength => '기간';

  @override
  String get giftCsvLink => '링크';

  @override
  String get giftCsvRules => '수령 가능 대상';

  @override
  String get giftCsvExpires => '링크 만료 시간';

  @override
  String get giftCsvStatus => '상태';

  @override
  String get giftCsvNotClaimed => '미수령';

  @override
  String get giftCsvClaimed => '수령됨';

  @override
  String get giftCsvReady => '보낼 준비 완료';

  @override
  String get giftCsvNever => '만료 안 함';

  @override
  String get premiumMonthly => '월간';

  @override
  String get premiumYearly => '연간';

  @override
  String get premiumBuyGift => '선물 구매';

  @override
  String get premiumScrollPrompt => 'Plutonium의 모든 혜택을 보려면 아래로 스크롤하세요.';

  @override
  String get premiumFreeVsPlutonium => '무료 vs Plutonium';

  @override
  String get premiumFreeColumn => '무료';

  @override
  String get premiumGiftBannerOne => '새 선물 코드가 기다리고 있어요!';

  @override
  String premiumGiftBannerMany(int count) {
    return '새 선물 코드가 $count개 있습니다!';
  }

  @override
  String get premiumViewGifts => '선물 보기';

  @override
  String get premiumReadyToUpgrade => '업그레이드할 준비가 되셨나요?';

  @override
  String get premiumReadyToBuyGift => '선물할 준비가 되셨나요?';

  @override
  String get premiumManageSubscription => '구독 관리';

  @override
  String get premiumRedeemGiftCode => '선물 코드 사용';

  @override
  String get premiumGiftBadge => '선물';

  @override
  String get premiumCancelSubscriptionTitle => '구독을 취소하시겠어요?';

  @override
  String get premiumCancelSubscriptionBody =>
      '다음 갱신일까지 혜택이 유지되며, 3일의 유예 기간 동안 재구독하여 구독 기록을 유지할 수 있습니다.';

  @override
  String get premiumCancelSubscriptionConfirm => '구독 취소';

  @override
  String get premiumPurchaseHistoryTitle => '구매 내역';

  @override
  String get premiumPurchaseHistoryDescription =>
      '최근 청구서입니다. 구독 결제 방법을 변경하려면, 결제 포털에서 추가하거나 선택한 후 기본으로 설정하세요.';

  @override
  String get premiumManagePaymentMethods => '결제 수단 관리';

  @override
  String get premiumSelfServeRefundButton => '최근 구매 환불';

  @override
  String premiumDisclaimerAgreement(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          '구매하면 <terms>이용약관</terms> 및 <privacy>개인정보처리방침</privacy>에 동의하는 것으로 간주됩니다.',
      'terms': '구매하면 <terms>이용약관</terms>에 동의하는 것으로 간주됩니다.',
      'other': '구매하면 <privacy>개인정보처리방침</privacy>에 동의하는 것으로 간주됩니다.',
    });
    return '$_temp0';
  }

  @override
  String premiumDisclaimerAgreementPast(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both':
          '구매 시 <terms>이용약관</terms> 및 <privacy>개인정보처리방침</privacy>에 동의하셨습니다.',
      'terms': '구매 시 <terms>이용약관</terms>에 동의하셨습니다.',
      'other': '구매 시 <privacy>개인정보처리방침</privacy>에 동의하셨습니다.',
    });
    return '$_temp0';
  }

  @override
  String instanceLegalLinksList(String links) {
    String _temp0 = intl.Intl.selectLogic(links, {
      'both': '<terms>이용약관</terms> 및 <privacy>개인정보처리방침</privacy>',
      'terms': '<terms>이용약관</terms>',
      'other': '<privacy>개인정보처리방침</privacy>',
    });
    return '$_temp0';
  }

  @override
  String premiumActiveUntil(String date) {
    return '$date까지 활성';
  }

  @override
  String get premiumSubscriptionCanceling => '취소 예정';

  @override
  String premiumCancelsOn(String date) {
    return '$date에 취소됩니다. 그때까지 혜택은 유지됩니다.';
  }

  @override
  String get premiumReactivateSubscription => '재활성화';

  @override
  String premiumGiftedUntil(String date) {
    return '$date까지 선물로 제공됩니다. 자동 갱신되지 않습니다.';
  }

  @override
  String get premiumGiftGraceEnded =>
      '선물 받은 시간이 종료되었습니다. Plutonium을(를) 계속 사용하려면 구독하세요.';

  @override
  String get premiumGiftTimeAddedAfterSubscription =>
      '지금 결제됩니다. 선물 받은 기간은 유료 기간 이후에 추가되므로 남은 기간이 사라지지 않습니다.';

  @override
  String get premiumComparisonFeatureColumn => '기능';

  @override
  String get premiumDisclaimerRefund =>
      '결제 후 3일 이내, 30일마다 한 번씩 직접 환불할 수 있습니다. 구독을 환불하면 구독이 취소됩니다. EU/EEA 구매자는 콘텐츠에 즉시 액세스하기 위해 결제 시 14일 철회 권리를 포기합니다. 차지백 대신 앱 내 환불 버튼을 사용하세요. 차지백은 계정을 영구적으로 제한할 수 있습니다. Stripe가 결제를 안전하게 처리하며, OpenPak는 고객님의 전체 카드 번호를 볼 수 없습니다.';

  @override
  String get premiumTermsOfService => '이용약관';

  @override
  String get premiumPrivacyPolicy => '개인정보처리방침';

  @override
  String get premiumCheckoutStartFailedTitle => '결제를 시작할 수 없습니다';

  @override
  String get premiumCheckoutStartFailedBody =>
      '결제를 시작하는 중에 문제가 발생했습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get premiumPlanUnavailable => '이용할 수 없는 플랜입니다. 고객지원팀에 문의하세요.';

  @override
  String get premiumPlanUnavailableSelfHosted =>
      '이용할 수 없는 플랜입니다. 이 인스턴스의 관리자에게 문의하세요.';

  @override
  String premiumDistributionPriceNote(String percent) {
    return '이 버전의 앱은 각 결제 금액의 $percent가 배포 비용으로 쓰이기 때문에 가격이 조금 더 높습니다.';
  }

  @override
  String get premiumCompletePaymentTitle => '결제 완료하기';

  @override
  String get premiumCompletePaymentBody =>
      '결제를 완료하기 위해 Stripe로 이동합니다. 완료 후 OpenPak로 돌아오세요.';

  @override
  String get premiumChoosePaymentMethodTitle => '결제 수단 선택';

  @override
  String get premiumPixPaymentPromptDescription =>
      '자동 Pix 결제로 브라질 은행에서 직접 정기 결제를 승인하세요. 또는 카드 사용을 선택하여 Stripe의 다음 화면에서 신용카드를 입력하세요.';

  @override
  String get premiumUsePix => 'Pix 사용';

  @override
  String get premiumUpiPaymentPromptDescription =>
      'UPI로 결제하여 인도 은행에서 RBI 규정을 준수하는 전자 위임장을 설정하세요. 또는 카드 사용을 선택하여 Stripe의 다음 화면에서 신용카드를 입력하세요.';

  @override
  String get premiumUseUpi => 'UPI 사용';

  @override
  String get premiumUseCard => '카드 사용';

  @override
  String get premiumCustomerPortalOpenFailedTitle => '결제 포털을 열 수 없습니다';

  @override
  String get premiumCustomerPortalOpenFailedBody =>
      '결제 포털을 여는 중 문제가 발생했습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get premiumAlreadyVisionaryTitle => '이미 Visionary이시네요';

  @override
  String get premiumAlreadyVisionaryBody =>
      'Visionary에는 이미 영구 이용 권한이 포함되어 있어 반복 구독이 필요하지 않습니다. 다른 사람에게 줄 선물은 계속 구매할 수 있습니다.';

  @override
  String get premiumExistingSubscriptionTitle => '이미 구독 중입니다';

  @override
  String get premiumExistingSubscriptionBody =>
      '이 계정에 기존 OpenPak Plutonium 구독이 있습니다. 결제 정보 업데이트 또는 갱신 상태 확인은 보안 결제 포털에서 관리하세요. 방금 결제하셨다면 1분 정도 기다렸다가 이 페이지를 다시 열어주세요.';

  @override
  String get premiumPurchasesDisabledTitle => '구매 불가';

  @override
  String premiumPurchasesDisabledBody(String supportEmail) {
    return '이 계정에서는 구매가 비활성화되어 있습니다. 문제가 잘못된 것으로 보이면 $supportEmail으로 문의하세요.';
  }

  @override
  String get premiumPurchasesDisabledBodySelfHosted =>
      '이 계정에서는 구매가 비활성화되어 있습니다. 문제가 잘못된 것으로 보이면 이 인스턴스의 관리자에게 문의하세요.';

  @override
  String get premiumClaimAccountToPurchase =>
      'OpenPak Plutonium을 구매하려면 계정을 등록하세요.';

  @override
  String get premiumVerifyEmailToPurchase =>
      'OpenPak Plutonium을 구매하려면 먼저 이메일을 인증해야 합니다.';

  @override
  String get premiumPerkCommunities => '커뮤니티';

  @override
  String get premiumPerkMessageCharacterLimit => '메시지 글자 수 제한';

  @override
  String get premiumPerkBookmarkedMessages => '북마크한 메시지';

  @override
  String get premiumPerkFileUploadSize => '파일 업로드 크기';

  @override
  String get premiumPerkUseAnimatedEmojis => '움직이는 이모티콘 사용';

  @override
  String get premiumPerkVideoQuality => '동영상 화질';

  @override
  String get premiumPerkAnimatedAvatarsBanners => '움직이는 아바타 및 프로필 배너';

  @override
  String get premiumPerkEarlyAccess => '새로운 기능 미리 이용하기';

  @override
  String get premiumPerkVideoQualityRestricted => '720p/30fps';

  @override
  String get premiumPerkVideoQualityStock => '최대 4K/60fps';

  @override
  String storePlutoniumPriceLine(String monthly, String yearly) {
    return '$monthly 또는 $yearly';
  }

  @override
  String get storePlutoniumPriceOr => '또는';

  @override
  String get storePlutoniumManageHeading => '내 구독';

  @override
  String get storePlutoniumCompareProfile => '커뮤니티별 별도 프로필';

  @override
  String get storePlutoniumCompareBadge => '프로필의 구독자 배지';

  @override
  String get storePlutoniumCompareBackgrounds => '저장할 수 있는 화상 통화 배경';

  @override
  String get storePlutoniumCompareCommunities => '가입할 수 있는 커뮤니티';

  @override
  String get storePlutoniumCompareCharacters => '단일 메시지당 글자 수';

  @override
  String get storePlutoniumCompareBookmarks => '북마크할 수 있는 메시지';

  @override
  String get storePlutoniumCompareUpload => '업로드할 수 있는 가장 큰 파일';

  @override
  String get storePlutoniumCompareSavedMedia => '나중에 저장할 수 있는 미디어 항목';

  @override
  String get storePlutoniumCompareAnimatedEmoji => '메시지에서 애니메이션 이모티콘 사용';

  @override
  String get storePlutoniumCompareCustomEmoji => '어떤 커뮤니티에서든 맞춤 이모티콘 및 스티커 사용';

  @override
  String get storePlutoniumCompareAvatar => '애니메이션 아바타 및 프로필 배너';

  @override
  String get storePlutoniumCompareThemes => '앱의 맞춤 테마';

  @override
  String get premiumPageTagFootnoteTags =>
      '같은 사용자 이름을 가진 다른 사람이 사용하지 않는 태그만 선택할 수 있습니다. 사용자 이름은 대소문자를 구분하지 않으므로 Mina#4821과 mina#4821은 동일하게 취급됩니다.';

  @override
  String premiumPageTagFootnoteVisionary(String productName) {
    return '#0000 태그는 $productName Visionary 멤버 전용입니다.';
  }

  @override
  String get storePlutoniumLearnVisionary => 'Visionary에 대해 자세히 알아보기.';

  @override
  String premiumPageSummaryLead(String productName) {
    return '구독으로 $productName을(를) 후원하고 다음 혜택을 누리세요';
  }

  @override
  String premiumPageSummaryFiles(String size) {
    return '최대 $size 파일 업로드';
  }

  @override
  String premiumPageSummaryMessages(int count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '최대 $countText자까지 메시지 전송',
      one: '최대 $countText자까지 메시지 전송',
    );
    return '$_temp0';
  }

  @override
  String get storePlutoniumHighlightEmoji => '모든 채팅에서 사용자 지정 이모티콘 및 스티커';

  @override
  String get storePlutoniumHighlightProfile => '애니메이션 프로필, 배지, 맞춤 4자리 숫자';

  @override
  String get storePlutoniumHighlightCommunityProfile => '커뮤니티별 별도 프로필';

  @override
  String get storePlutoniumHighlightsMore => '그 외 더 많은 혜택';

  @override
  String get storePlutoniumRenewsThroughPlay =>
      '취소할 때까지 Google Play를 통해 자동 갱신됩니다.';

  @override
  String get storePlutoniumRenewsThroughAppStore =>
      '취소할 때까지 App Store를 통해 자동 갱신됩니다.';

  @override
  String get storePlutoniumAppleEula => 'Apple 표준 이용 약관(EULA)';

  @override
  String get storePlutoniumRestorePurchases => '구매 복원';

  @override
  String get storePlutoniumRestoreDone => 'Plutonium 구독이 복원되었습니다.';

  @override
  String get storePlutoniumRestoreNothing =>
      '이 Apple Account에는 복원할 Plutonium 구독이 없습니다.';

  @override
  String get storePlutoniumRestoreFailed => '구매를 복원하지 못했습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get storePlutoniumAlreadySubscribed =>
      '이미 OpenPak Plutonium을 구독 중입니다.';

  @override
  String get storePlutoniumOwnedByOtherAccount =>
      '이 기기의 Apple Account는 이미 다른 OpenPak 계정의 Plutonium 요금을 결제하고 있습니다.';

  @override
  String get storePlutoniumClaimFailedTitle => 'Plutonium이 추가되지 않았습니다';

  @override
  String get storePlutoniumClaimFailedBody =>
      'App Store에서 구매를 확인했지만 이 계정에 Plutonium을 추가하지 못했습니다. \"구매 복원\"을 탭하여 다시 시도하고, 그래도 안 되면 지원팀에 문의하세요.';

  @override
  String get storePlutoniumWaiting =>
      '구매가 완료되었습니다. Plutonium이 활성화되면 여기에 표시됩니다.';

  @override
  String get storePlutoniumApprovalPending =>
      '구매 승인을 기다리고 있습니다. 승인되면 계정에 Plutonium이 추가됩니다.';

  @override
  String get storePlutoniumLoadFailed =>
      'Plutonium 요금제를 불러오지 못했습니다. 연결 상태를 확인하고 다시 시도해 주세요.';

  @override
  String get storePlutoniumRetry => '다시 시도';

  @override
  String premiumPageYearlyPrice(String price) {
    return '$price/년';
  }

  @override
  String premiumPageMonthlyPrice(String price) {
    return '$price/월';
  }

  @override
  String premiumPagePriceSaving(int percent) {
    return '연간 결제 시 월간 결제보다 $percent% 절약할 수 있습니다.';
  }

  @override
  String premiumPagePlanSaving(int percent) {
    return '$percent% 할인';
  }

  @override
  String get premiumPageSubscribeYearly => '연간 구독하기';

  @override
  String get premiumPageSubscribeMonthly => '월간 구독하기';

  @override
  String get premiumPageRedeemGiftCode => '선물 코드 사용하기';

  @override
  String premiumPageGift(String premiumProductName) {
    return '$premiumProductName 선물하기';
  }

  @override
  String premiumPageHeroLead(String premiumProductName, String productName) {
    return '$premiumProductName은(는) $productName을(를) 후원하는 가장 대표적인 방법입니다. 그 보답으로 계정의 한도가 높아지고 여러 추가 혜택이 제공됩니다.';
  }

  @override
  String premiumPagePremiumInfoLink(String premiumProductName) {
    return '$premiumProductName에 대해 자세히 알아보기';
  }

  @override
  String premiumPageMemberThanks(String premiumProductName) {
    return '$premiumProductName 멤버입니다. 독립 커뮤니케이션 플랫폼을 후원해 주셔서 감사합니다.';
  }

  @override
  String premiumPageMember(String premiumProductName) {
    return '$premiumProductName 멤버입니다.';
  }

  @override
  String premiumPageGiftedThanks(String premiumProductName, String date) {
    return '누군가 회원님께 $premiumProductName을(를) 선물했습니다. 혜택은 $date까지 유지됩니다.';
  }

  @override
  String premiumPageLapsed(String premiumProductName) {
    return '$premiumProductName 혜택이 종료되었습니다. 다시 구독하여 혜택을 되살리세요.';
  }

  @override
  String get premiumPageGrace => '구독을 갱신하지 못했습니다. 혜택을 유지하려면 결제 수단을 업데이트하세요.';

  @override
  String premiumPageGiftGrace(String premiumProductName) {
    return '선물 받은 기간이 종료되었습니다. $premiumProductName을(를) 계속 이용하려면 구독하세요.';
  }

  @override
  String get premiumPageAboutCompany =>
      'OpenPak은 스웨덴의 작은 독립 기업인 OpenPak Platform AB가 만들고 있습니다. 저희는 벤처 캐피털 투자를 받지 않았으며 앞으로도 받지 않을 것입니다. OpenPak은 이를 사용하고 후원하기로 선택한 사람들의 힘으로 운영됩니다.';

  @override
  String get premiumPageAboutFounderRole => 'OpenPak 제작자';

  @override
  String premiumPageAboutLink(String productName, String premiumProductName) {
    return '$productName에 $premiumProductName이(가) 있는 이유';
  }

  @override
  String premiumPageAddsTitle(String premiumProductName) {
    return '$premiumProductName 추가 혜택';
  }

  @override
  String premiumPageShowcaseStream(String resolution, String fps) {
    return '최대 $resolution, ${fps}fps로 화면 공유';
  }

  @override
  String premiumPageShowcaseStreamIos(String resolution, String fps) {
    return '데스크톱 앱에서 최대 $resolution, ${fps}fps로 화면 공유';
  }

  @override
  String premiumPageShowcaseUpload(String size) {
    return '최대 $size 파일 전송';
  }

  @override
  String premiumPageStreamBadge(String resolution, String fps) {
    return '$resolution $fps FPS';
  }

  @override
  String premiumPageVideoQualityValue(String resolution, String fps) {
    return '$resolution, ${fps}fps';
  }

  @override
  String get premiumPagePerkCustomTag => '사용자 이름 뒤의 4자리 숫자 직접 선택';

  @override
  String get premiumPagePerkScreenShare => '화면 공유 화질';

  @override
  String get premiumPagePerkCamera => '카메라 화질';

  @override
  String get premiumPagePerkEntranceSound => '음성 채널에 참여할 때 재생되는 입장 사운드';

  @override
  String get premiumPageTagFootnoteMarker => '사용자 지정 태그 관련 각주';

  @override
  String get premiumPageFreeTitle => '모두에게 무료 제공';

  @override
  String get premiumPageFreeAccountTitle => '내 계정';

  @override
  String get premiumPageFreeCommunityTitle => '모든 커뮤니티';

  @override
  String premiumPageFreeCommunities(int count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '커뮤니티 최대 $countText개 참여',
      one: '커뮤니티 최대 $countText개 참여',
    );
    return '$_temp0';
  }

  @override
  String premiumPageFreeMessageLength(int count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '최대 $countText자 길이의 메시지',
      one: '최대 $countText자 길이의 메시지',
    );
    return '$_temp0';
  }

  @override
  String get premiumPageFreeCalls => '음성 및 영상 통화와 화면 공유';

  @override
  String premiumPageFreeEmojis(int count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '커스텀 이모티콘 $countText개',
      one: '커스텀 이모티콘 $countText개',
    );
    return '$_temp0';
  }

  @override
  String premiumPageFreeStickers(int count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '스티커 $countText개',
      one: '스티커 $countText개',
    );
    return '$_temp0';
  }

  @override
  String get premiumPageFreeRoleIcons => '역할 아이콘';

  @override
  String get premiumPageFreeAnimatedIcon => '애니메이션 아이콘 및 배너';

  @override
  String premiumPageFreeRoles(int count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '역할 $countText개',
      one: '역할 $countText개',
    );
    return '$_temp0';
  }

  @override
  String premiumPageFreeChannels(int count, String countText) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '채널 $countText개',
      one: '채널 $countText개',
    );
    return '$_temp0';
  }

  @override
  String premiumPageFreeNoBoosts(String premiumProductName) {
    return '부스트 기능은 없습니다. $premiumProductName은(는) 본인의 계정에만 적용됩니다.';
  }

  @override
  String premiumPageSupportTitle(String productName) {
    return '$productName을(를) 후원하는 다른 방법';
  }

  @override
  String premiumPageSupportLead(String productName) {
    return '오픈 소스와 셀프 호스팅을 가장 중요하게 생각하신다면, Operator Pass와 기부를 통해 $productName을(를) 후원하실 수 있습니다.';
  }

  @override
  String get premiumPageOperatorPassBody => '고유 번호가 부여된 인증서가 포함된 일회성 구매 상품입니다.';

  @override
  String get premiumPageDonateTitle => '기부하기';

  @override
  String get premiumPageDonateBody => '원하는 금액을 일회성, 매월 또는 매년 자유롭게 후원할 수 있습니다.';

  @override
  String premiumPageClosing(String productName) {
    return '$productName을(를) 후원해 주시기로 선택하셨다면 진심으로 감사드립니다.';
  }

  @override
  String get premiumPageClosingGift => '남은 선물 기간은 유료 구독 기간이 끝난 뒤에 이어서 추가됩니다.';

  @override
  String get storePlutoniumVisionaryStatus =>
      'Visionary에는 영구 액세스가 포함되어 있으므로 정기 구독은 필요하지 않습니다.';

  @override
  String get userSettingsNavPrivacyDashboard => '개인정보 대시보드';

  @override
  String get userSettingsNavAuthorizedApps => '승인된 앱';

  @override
  String get userSettingsNavBlockedUsers => '차단된 사용자';

  @override
  String get userSettingsNavLinkedDevices => '연결된 기기';

  @override
  String get userSettingsNavConnections => '연결';

  @override
  String get userSettingsNavLookAndFeel => '모양 및 느낌';

  @override
  String get userSettingsNavAccessibility => '접근성';

  @override
  String get userSettingsNavChat => '채팅';

  @override
  String get userSettingsNavAudioAndVideo => '오디오 및 비디오';

  @override
  String get userSettingsNavShortcuts => '단축키';

  @override
  String get audioAndVideoAudioSectionTitle => '오디오';

  @override
  String get audioAndVideoAudioSectionDescription => '마이크, 스피커 및 음성 처리를 설정하세요.';

  @override
  String get audioAndVideoVideoSectionTitle => '비디오';

  @override
  String get audioAndVideoVideoSectionDescription => '카메라 및 화면 공유 품질을 설정하세요.';

  @override
  String get audioAndVideoInCallBehaviorSectionTitle => '통화 중 동작';

  @override
  String get audioAndVideoInCallBehaviorSectionDescription =>
      '음성 및 영상 통화 중 확인 프롬프트를 제어합니다.';

  @override
  String get audioAndVideoInputAndOutputTitle => '입력 및 출력';

  @override
  String get audioAndVideoInputDeviceLabel => '입력 장치';

  @override
  String get audioAndVideoOutputDeviceLabel => '출력 장치';

  @override
  String get audioAndVideoDefaultDeviceLabel => '기본';

  @override
  String get audioAndVideoUseSpeakerLabel => '스피커 사용';

  @override
  String get audioAndVideoUseSpeakerDescription =>
      '사용 안 함으로 설정하면 오디오가 수화기 또는 연결된 헤드폰을 통해 재생됩니다.';

  @override
  String get audioAndVideoInputVolumeLabel => '입력 볼륨';

  @override
  String get audioAndVideoOutputVolumeLabel => '출력 볼륨';

  @override
  String get audioAndVideoVoiceProcessingSectionTitle => '음성 처리';

  @override
  String get audioAndVideoFocusedVoiceLabel => '음성 포커스';

  @override
  String get audioAndVideoFocusedVoiceDescription =>
      '권장. 마이크 소리를 다듬어 말소리를 선명하게 만듭니다.';

  @override
  String get audioAndVideoDirectInputLabel => '원본 입력';

  @override
  String get audioAndVideoDirectInputDescription =>
      '오디오를 그대로 보냅니다. 외부 오디오 소프트웨어를 사용하는 경우에 가장 적합합니다.';

  @override
  String get audioAndVideoCustomProfileLabel => '사용자 지정';

  @override
  String get audioAndVideoCustomProfileDescription =>
      '노이즈 억제, 에코 제거, 게인 등 각 설정을 직접 조정하세요.';

  @override
  String get audioAndVideoNoiseSuppressionSectionTitle => '노이즈 억제';

  @override
  String get audioAndVideoNoiseSuppressionNoneLabel => '없음';

  @override
  String get audioAndVideoEchoCancellationLabel => '에코 제거';

  @override
  String get audioAndVideoAutomaticGainControlLabel => '자동 게인 제어';

  @override
  String get audioAndVideoAutoGainControlDescription =>
      '목소리가 너무 작게 들리지 않도록 마이크 음량을 고르게 맞춥니다.';

  @override
  String get audioAndVideoNoiseSuppressionGateLabel => '노이즈 게이트';

  @override
  String get audioAndVideoNoiseSuppressionNoneDescription =>
      '모든 배경 소음을 그대로 유지합니다.';

  @override
  String get audioAndVideoNoiseSuppressionStandardDescription =>
      '팬 소리 같은 일정한 소음을 줄여줍니다.';

  @override
  String get audioAndVideoNoiseSuppressionGateDescription =>
      '말하지 않을 때 마이크를 음소거합니다. 말하는 동안의 소음은 제거하지 않습니다.';

  @override
  String get audioAndVideoNoiseSuppressionRnnoiseDescription =>
      '권장. 말하는 동안에도 타이핑 소리나 팬 소리 같은 소음을 제거합니다.';

  @override
  String audioAndVideoNoiseSuppressionFallback(
    String requested,
    String effective,
  ) {
    return '$requested을(를) 시작할 수 없어 대신 $effective을(를) 사용합니다.';
  }

  @override
  String get audioAndVideoEchoCancellationDescription =>
      '스피커 소리가 마이크로 다시 들어가는 현상을 방지합니다.';

  @override
  String get voiceAudioProcessingDirectInput => '오디오 처리 (직접 입력, 원본)';

  @override
  String get voiceAudioProcessingFocusedVoice => '오디오 처리 (음성 집중)';

  @override
  String get voiceAudioProcessingCustomEnhanced => '오디오 처리 (사용자 지정, 향상됨)';

  @override
  String get voiceAudioProcessingCustom => '오디오 처리 (사용자 지정)';

  @override
  String get voiceAudioProcessingCustomNoSuppression =>
      '오디오 처리 (사용자 지정, 소음 억제 없음)';

  @override
  String audioAndVideoExternalProcessorWarning(String processor) {
    return '$processor을(를) 사용 중인 것 같습니다. OpenPak의 오디오 처리를 중복 적용하면 음량이 출렁이거나 왜곡될 수 있습니다. 직접 입력을 사용하면 오디오를 가공 없이 그대로 전달합니다.';
  }

  @override
  String get audioAndVideoSwitchToDirectInput => '직접 입력으로 전환';

  @override
  String get audioAndVideoMicTestSectionTitle => '마이크 테스트';

  @override
  String get audioAndVideoMicTestStartLabel => '마이크 테스트 시작';

  @override
  String get audioAndVideoMicTestStopLabel => '마이크 테스트 중지';

  @override
  String get audioAndVideoCameraLabel => '카메라';

  @override
  String get audioAndVideoMirrorCameraLabel => '카메라 좌우 반전';

  @override
  String get audioAndVideoCameraQualitySectionTitle => '카메라 화질';

  @override
  String get audioAndVideoCameraQuality480pLabel => '480p';

  @override
  String get audioAndVideoCameraQuality720pLabel => '720p';

  @override
  String get audioAndVideoCameraQuality1080pLabel => '1080p';

  @override
  String get audioAndVideoScreenShareQualitySectionTitle => '화면 공유 품질';

  @override
  String get audioAndVideoFrameRateSectionTitle => '프레임 속도';

  @override
  String get audioAndVideoFrameRate15Label => '초당 15프레임';

  @override
  String get audioAndVideoFrameRate30Label => '초당 30프레임';

  @override
  String get audioAndVideoFrameRate60Label => '초당 60 프레임';

  @override
  String get audioAndVideoFrameRate120Label => '120 FPS';

  @override
  String get audioAndVideoQuality1440pLabel => '1440p';

  @override
  String get audioAndVideoQualitySourceLabel => '원본';

  @override
  String get audioAndVideoStreamingModeSectionTitle => '스트리밍 모드';

  @override
  String get audioAndVideoStreamingModeGaming => '게임';

  @override
  String get audioAndVideoStreamingModeScreenShare => '화면 공유';

  @override
  String get audioAndVideoStreamingModeCustom => '사용자 지정';

  @override
  String audioAndVideoStreamingModeGamingDescription(
    int frameRate,
    String resolution,
  ) {
    return '최대 $resolution에서 부드러운 $frameRate FPS';
  }

  @override
  String audioAndVideoStreamingModeScreenShareDescription(
    String resolution,
    int frameRate,
  ) {
    return '최대 $resolution, $frameRate FPS의 선명한 텍스트';
  }

  @override
  String get audioAndVideoStreamingModeCustomDescription => '원하는 수치를 직접 설정';

  @override
  String audioAndVideoScreenSharePresetOwned(String preset) {
    return '$preset 프리셋으로 설정되어 있습니다. 여기에서 값을 선택하면 사용자 지정으로 전환됩니다.';
  }

  @override
  String audioAndVideoScreenShareSavedNeedsPremium(
    String savedResolution,
    int savedFrameRate,
    String premiumProductName,
    String resolution,
    int frameRate,
  ) {
    return '저장된 $savedResolution($savedFrameRate FPS) 설정에는 $premiumProductName이(가) 필요하므로 $resolution($frameRate FPS)로 공유합니다.';
  }

  @override
  String get audioAndVideoScreenShareGroupTitle => '화면 공유';

  @override
  String audioAndVideoScreenShareUpsellTitle(String premiumProductName) {
    return '$premiumProductName으로 HD 화면 공유 잠금 해제';
  }

  @override
  String get audioAndVideoScreenShareUpsellDescription =>
      '최대 60 FPS로 고화질(1080p), QHD(1440p) 또는 원본 해상도 화면 공유를 이용하세요.';

  @override
  String get audioAndVideoScreenShareUpsellDescriptionMobile =>
      '모바일 앱에서는 1080p로, 데스크톱 앱에서는 최대 60 FPS의 QHD(1440p) 또는 원본 해상도로 화면을 공유하세요.';

  @override
  String audioAndVideoGetPremium(String premiumProductName) {
    return '$premiumProductName 이용하기';
  }

  @override
  String get audioAndVideoAdvancedVideoSettingsLabel => '고급 비디오 설정';

  @override
  String get audioAndVideoOpenAdvancedMediaSettings => '고급 미디어 설정 열기';

  @override
  String audioAndVideoHighFrameRateRequiresPremium(String premiumProductName) {
    return '30 FPS 초과의 프레임 속도에는 $premiumProductName이(가) 필요합니다';
  }

  @override
  String audioAndVideoInstanceScreenShareLimit(
    String resolution,
    int frameRate,
  ) {
    return '이 인스턴스는 현재 최대 $resolution, $frameRate FPS의 화면 공유를 허용합니다.';
  }

  @override
  String get audioAndVideoIosScreenShareLimit =>
      'iOS에서의 화면 공유는 최대 1080p로 제한됩니다.';

  @override
  String get audioAndVideoScreenShareBitrateLabel => '비트레이트';

  @override
  String get audioAndVideoScreenShareBitrateDescription =>
      '자동으로 설정하면 해상도와 프레임 속도에 맞춰 비트레이트가 조절됩니다. 값이 높을수록 빠른 화면 전환이 선명해지지만 업로드 대역폭을 더 많이 사용합니다.';

  @override
  String get audioAndVideoScreenShareBitrateAutomatic => '자동';

  @override
  String audioAndVideoScreenShareBitrateMbps(String bitrate) {
    return '$bitrate Mbps';
  }

  @override
  String get audioAndVideoSkipHideOwnCameraConfirmLabel => '카메라를 숨길 때 다시 묻지 않기';

  @override
  String get audioAndVideoSkipHideOwnScreenshareConfirmLabel =>
      '내 화면 공유 숨길 때 묻지 않기';

  @override
  String get userSettingsNavNotifications => '알림';

  @override
  String get notificationsGeneralSectionTitle => '일반';

  @override
  String get notificationsEnableNotificationsLabel => '알림 켜기';

  @override
  String notificationsEnableNotificationsDescription(String productName) {
    return '메시지가 오면 알림을 받습니다. 기기 설정에서 $productName 알림을 허용해야 할 수도 있습니다. 채널/커뮤니티별로 설정하려면 커뮤니티 메뉴에서 알림 설정을 여세요.';
  }

  @override
  String get notificationsEnableDesktopNotificationsLabel => '데스크톱 알림 켜기';

  @override
  String get notificationsEnableDesktopNotificationsDescription =>
      'OS 알림 센터를 사용합니다. 채널/커뮤니티별 설정은 커뮤니티 아이콘을 마우스 오른쪽 버튼으로 클릭하여 알림 설정을 여세요.';

  @override
  String get notificationsPushInactiveTimeoutLabel => '푸시 알림 비활성 대기 시간';

  @override
  String notificationsPushInactiveTimeoutDescription(String productName) {
    return '$productName은 사용자가 컴퓨터를 사용하는 중에는 모바일 기기로 푸시 알림을 보내지 않습니다. 데스크톱에서 얼마나 오래 비활성 상태여야 푸시 알림을 받을지 선택하세요.';
  }

  @override
  String notificationsPushInactiveTimeoutOneMinute(int oneMinute) {
    return '$oneMinute분';
  }

  @override
  String notificationsPushInactiveTimeoutMinutes(int minutes) {
    return '$minutes분';
  }

  @override
  String get notificationsMentionPreferenceSectionTitle => '멘션 환경설정';

  @override
  String get notificationsReplyMentionPreferenceAriaLabel => '답장 멘션 환경설정';

  @override
  String get notificationsMentionNoPreferenceName => '설정 안 함';

  @override
  String get notificationsMentionNoPreferenceBody =>
      '상대방이 답장할 때 @멘션 여부를 직접 선택합니다.';

  @override
  String get notificationsMentionPreferMentionName => '@멘션 받기 선호';

  @override
  String get notificationsMentionPreferMentionBody =>
      '답장 시 기본적으로 회원님을 @멘션합니다. 상대방이 경고 없이 끌 수 있습니다.';

  @override
  String get notificationsMentionPreferMentionWarnName => '@멘션 선호 (경고 표시)';

  @override
  String get notificationsMentionPreferMentionWarnBody =>
      '답장 시 기본적으로 회원님을 @멘션합니다. 상대방의 @ 버튼에 잠금 표시가 나타나며 끄기 전에 확인을 요청합니다.';

  @override
  String get notificationsMentionPreferNoMentionName => '@멘션 안 받기 선호';

  @override
  String get notificationsMentionPreferNoMentionBody =>
      '답장 시 기본적으로 회원님을 @멘션하지 않습니다. 상대방이 경고 없이 켤 수 있습니다.';

  @override
  String get notificationsMentionPreferNoMentionWarnName =>
      '@멘션 안 함 선호 (경고 표시)';

  @override
  String get notificationsMentionPreferNoMentionWarnBody =>
      '답장 시 기본적으로 회원님을 @멘션하지 않습니다. 상대방의 @ 버튼에 잠금 표시가 나타나며 켜기 전에 확인을 요청합니다.';

  @override
  String get notificationsMentionPreferenceSearchWarning => '경고';

  @override
  String get notificationsMentionPreferenceSearchLock => '잠금';

  @override
  String get notificationsTtsSectionTitle => '텍스트 음성 변환 알림';

  @override
  String get notificationsTtsEnableCommandLabel => '/tts 음성 재생 활성화';

  @override
  String get notificationsTtsEnableCommandDescription =>
      '/tts가 내 메시지를 소리 내어 읽도록 허용합니다. 이 설정을 비활성화하면 해당 명령은 일반 텍스트로 유지됩니다.';

  @override
  String get notificationsTtsAccessibilityLinkPrefix => '재생 속도 조정 ';

  @override
  String get notificationsTtsAccessibilityLinkLabel => '접근성';

  @override
  String get notificationsTtsAccessibilityLinkSuffix => '.';

  @override
  String get notificationsTtsAutoNarrationTitle => '메시지 자동 읽어주기';

  @override
  String get notificationsTtsAutoNarrationDescription =>
      '/tts 명령어로 보냈는지 여부와 관계없이 수신된 콘텐츠를 음성으로 변환합니다.';

  @override
  String get notificationsTtsModeAllChannelsName => '모든 채널';

  @override
  String get notificationsTtsModeAllChannelsDescription =>
      '어떤 채널이 열려 있든 모든 수신 메시지를 소리 내어 읽습니다.';

  @override
  String get notificationsTtsModeCurrentChannelName => '현재 채널만';

  @override
  String get notificationsTtsModeCurrentChannelDescription =>
      '현재 보고 있는 채널만 읽어줍니다. 채널을 이동해도 계속 읽어줍니다.';

  @override
  String get notificationsTtsModeNeverName => '자동으로 안 함';

  @override
  String get notificationsTtsModeNeverDescription =>
      '누군가 /tts를 직접 실행하지 않는 한 무음으로 유지됩니다.';

  @override
  String get notificationsTtsModeAriaLabel => '모든 메시지 소리 내어 읽기';

  @override
  String get notificationsSoundsSectionTitle => '소리';

  @override
  String get notificationsMasterVolumeLabel => '마스터 볼륨';

  @override
  String get notificationsMasterVolumeDescription =>
      '모든 효과음의 볼륨을 설정합니다. 개별 효과음 설정은 이 설정을 무시합니다.';

  @override
  String get notificationsResetToDefaultVolume => '기본 볼륨으로 재설정';

  @override
  String get notificationsDisableAllSoundsLabel => '모든 알림 소리 끄기';

  @override
  String get notificationsDisableAllSoundsDescription => '기존 알림음 설정은 유지됩니다.';

  @override
  String get notificationsSoundCooldownLabel => '연속 메시지 알림음 끄기';

  @override
  String get notificationsSoundCooldownDescription =>
      '대화에서 첫 번째 메시지에만 알림음이 울립니다. 곧바로 이어지는 메시지는 대화를 열 때까지 무음으로 도착합니다. 앱이 열려 있을 때 회원님을 멘션하는 메시지에는 항상 알림음이 울립니다.';

  @override
  String get notificationsSoundCooldownDurationLabel => '무음 유지 시간';

  @override
  String get notificationsShowMoreSoundEffects => '효과음 더 보기';

  @override
  String get notificationsShowFewerSoundEffects => '효과음 적게 보기';

  @override
  String get notificationsPreviewSound => '사운드 미리 듣기';

  @override
  String get notificationsPerSoundVolumeTitle => '사운드별 볼륨';

  @override
  String get notificationsPerSoundVolumeDescription =>
      '개별 사운드에 대한 맞춤 볼륨을 설정합니다. 재정의되지 않은 사운드는 마스터 볼륨을 따릅니다.';

  @override
  String notificationsPerSoundVolumeOverrideDescription(int overrideCount) {
    return '활성 사용자 지정 사운드 볼륨 재정의: $overrideCount.';
  }

  @override
  String notificationsFollowingMasterVolume(int effectiveValue) {
    return '마스터 설정 따름 • $effectiveValue%';
  }

  @override
  String notificationsResetSoundToMasterVolume(String label) {
    return '$label을(를) 마스터 볼륨으로 재설정';
  }

  @override
  String get notificationsResetAllOverrides => '모든 재정의 재설정';

  @override
  String notificationsMuteSound(String label) {
    return '$label 음소거';
  }

  @override
  String notificationsUnmuteSound(String label) {
    return '$label 음소거 해제';
  }

  @override
  String get notificationsSoundMessage => '커뮤니티 메시지 알림';

  @override
  String get notificationsSoundDirectMessage => 'DM 알림';

  @override
  String get notificationsSoundSameChannelMessage => '현재 채널 메시지 알림';

  @override
  String get notificationsSoundMute => '음성 음소거';

  @override
  String get notificationsSoundUnmute => '음성 음소거 해제';

  @override
  String get notificationsSoundDeaf => '음성 소리 끄기';

  @override
  String get notificationsSoundUndeaf => '음성 소리 켜기';

  @override
  String get notificationsSoundUserJoin => '사용자 채널 참여';

  @override
  String get notificationsSoundUserLeave => '사용자 채널 떠남';

  @override
  String get notificationsSoundUserMove => '채널 이동됨';

  @override
  String get notificationsSoundViewerJoin => '스트림에 시청자 참여';

  @override
  String get notificationsSoundViewerLeave => '스트림에서 시청자 나감';

  @override
  String get notificationsSoundVoiceDisconnect => '음성 연결 끊김';

  @override
  String get notificationsSoundIncomingRing => '수신 전화';

  @override
  String get notificationsSoundCameraOn => '카메라 켜기';

  @override
  String get notificationsSoundCameraOff => '카메라 끄기';

  @override
  String get notificationsSoundScreenShareStart => '화면 공유 시작';

  @override
  String get notificationsSoundScreenShareStop => '화면 공유 중지';

  @override
  String get notificationsAfkTimeoutSyncFailed =>
      '푸시 알림 시간 제한을 업데이트할 수 없습니다. 다시 시도하세요.';

  @override
  String get notificationsMentionPreferenceSyncFailed =>
      '멘션 설정을 업데이트하지 못했습니다. 다시 시도해 주세요.';

  @override
  String get notificationsPermissionDeniedTitle => '알림 차단됨';

  @override
  String get notificationsEnableNotificationsPermissionDenied =>
      '알림을 켤 수 없습니다. 계속하려면 알림 권한을 허용해 주세요.';

  @override
  String get notificationsPushDeliveryProviderLabel => '푸시 제공자';

  @override
  String get notificationsPushDeliveryDistributorLabel => '배포자';

  @override
  String get notificationsPushDeliveryDistributorNone => '선택되지 않음';

  @override
  String get notificationsPushDeliveryDistributorSheetTitle => '배포자 선택';

  @override
  String get notificationsPushDeliveryDistributorPickAccessibility =>
      '푸시 배포자 변경';

  @override
  String get notificationsPushDeliveryGatewayLabel => '게이트웨이';

  @override
  String get notificationsPushDeliveryBackgroundLabel => '백그라운드 전달';

  @override
  String get notificationsPushDeliveryBackgroundRestricted => '제한됨';

  @override
  String get notificationsPushDeliveryBackgroundAllowAccessibility =>
      '백그라운드 전달이 제한되었습니다. 알림이 제때 도착하도록 OpenPak의 백그라운드 실행을 허용하세요';

  @override
  String get notificationsPushDeliveryRelayLabel => 'OpenPak 푸시 릴레이';

  @override
  String get notificationsPushDeliveryRelayInUse => '사용 중';

  @override
  String get notificationsPushDeliveryRelayOff => '꺼짐';

  @override
  String get notificationsPushDeliveryRelayNotUsed => '사용 안 함';

  @override
  String get notificationsPushRelaySectionTitle => '푸시 알림 릴레이';

  @override
  String notificationsPushRelaySectionDescription(String pushProvider) {
    return '$pushProvider은(는) 자사 서비스를 통해서만 푸시 알림을 전달하므로 이 기기의 푸시는 OpenPak 릴레이를 거칩니다.';
  }

  @override
  String get notificationsPushRelayConsentLabel => 'OpenPak 푸시 릴레이 사용';

  @override
  String get notificationsPushRelayConsentDescription =>
      '이 설정을 끄면 이 기기의 푸시 등록이 삭제되어 푸시 알림을 더 이상 받지 않습니다.';

  @override
  String get pushRelayConsentTitle => '푸시 알림 릴레이';

  @override
  String pushRelayConsentDescription(String pushProvider) {
    return '$pushProvider은(는) 자사 서비스를 통해서만 푸시 알림을 전달하므로 이 기기의 푸시는 OpenPak 릴레이를 거칩니다.';
  }

  @override
  String get pushRelayConsentNoticePrefix => '이 기기에서 푸시 알림을 켜려면 ';

  @override
  String get pushRelayConsentNoticeLink => '푸시 릴레이 개인정보 고지';

  @override
  String get pushRelayConsentNoticeSuffix => '에 동의하세요. 기기당 한 번만 동의하면 됩니다.';

  @override
  String get pushRelayConsentAgree => '동의하고 계속';

  @override
  String get pushRelayConsentDecline => '나중에';

  @override
  String pushRelayConsentDeclinedToast(String settingLabel) {
    return '이 기기에서 해당 계정의 푸시 알림이 꺼진 상태로 유지됩니다. 나중에 알림 설정의 \"$settingLabel\"에서 켤 수 있습니다.';
  }

  @override
  String get pushRelayConsentDeclinedToastAction => '설정 열기';

  @override
  String get userSettingsNavLanguageAndTime => '언어 및 시간';

  @override
  String get languageAndTimeLanguageSectionTitle => '인터페이스 언어';

  @override
  String get languageAndTimeLanguageSectionDescription =>
      '앱 전체에서 사용할 언어를 선택하세요';

  @override
  String get languageAndTimeTimeFormatSectionTitle => '시간 형식';

  @override
  String get languageAndTimeTimeFormatSectionDescription =>
      '앱 전반에 걸쳐 시간이 표시되는 방식을 선택하세요';

  @override
  String get languageAndTimeTimeFormatSelectionLabel => '시간 형식 선택';

  @override
  String get languageAndTimeTimeFormatAuto => '자동';

  @override
  String get languageAndTimeTimeFormat12Hour => '12시간제';

  @override
  String get languageAndTimeTimeFormat24Hour => '24시간제';

  @override
  String languageAndTimeTimeFormatAppLanguage(String format) {
    return '앱 언어 시간 형식: $format';
  }

  @override
  String languageAndTimeTimeFormatSystemLocale(String format) {
    return '시스템 시간 형식: $format';
  }

  @override
  String get languageAndTimeUseSystemLocaleForTimeFormat => '시간 형식에 시스템 로캘 사용';

  @override
  String get languageAndTimeTimeFormatSyncFailed => '시간 형식을 업데이트하지 못했습니다.';

  @override
  String get userSettingsNavDefaultApps => '기본 앱';

  @override
  String get defaultAppsWebBrowserSectionTitle => '웹 브라우저';

  @override
  String get defaultAppsWebBrowserSectionDescription =>
      '링크를 탭할 때 열리는 브라우저를 선택하세요.';

  @override
  String get defaultAppsWebBrowserNativeAppNote =>
      '앱이 설치된 사이트의 경우, 해당 앱에서 링크가 먼저 열립니다.';

  @override
  String get defaultAppsWebBrowserInApp => '인앱 브라우저';

  @override
  String get defaultAppsWebBrowserExternal => '외부 브라우저';

  @override
  String get userSettingsNavAppIcon => '앱 아이콘';

  @override
  String get appIconSectionTitle => '앱 아이콘';

  @override
  String get appIconSectionDescription => '홈 화면에 표시될 아이콘을 선택하세요.';

  @override
  String get appIconSectionDescriptionAndroid =>
      '홈 화면에 표시할 아이콘을 선택하세요. 아이콘을 변경하면 앱이 다시 시작됩니다.';

  @override
  String get appIconAndroidChangeTitle => '앱 아이콘을 변경할까요?';

  @override
  String get appIconAndroidChangeDescription =>
      '새 홈 화면 아이콘을 적용하기 위해 OpenPak가 다시 시작됩니다.';

  @override
  String get appIconAndroidChangeConfirm => '아이콘 변경';

  @override
  String get appIconOptionDefault => '기본';

  @override
  String get appIconOptionStarfield => '별무리';

  @override
  String get appIconOptionSweden => '스웨덴';

  @override
  String get appIconOptionGreyscale => '흑백';

  @override
  String get appIconOptionRainbow => '무지개';

  @override
  String get appIconOptionWaves => '물결';

  @override
  String get appIconOptionChromaticAberration => '색수차';

  @override
  String get appIconOptionDefaultBrutalist => '브루탈리스트';

  @override
  String get appIconOptionGreyscaleBrutalist => '흑백 브루탈리스트';

  @override
  String get appIconUnsupported => '이 기기에서는 앱 아이콘을 변경할 수 없습니다.';

  @override
  String get userSettingsNavAdvanced => '고급';

  @override
  String get advancedPerformanceReportingTitle => '성능 보고';

  @override
  String get advancedCrashReportingSectionDescription =>
      '충돌 및 성능 데이터를 공유하여 OpenPak가 이 앱의 버그를 고칠 수 있도록 도와주세요. 기본적으로 꺼져 있습니다.';

  @override
  String get advancedPerformanceReportingLabel => '충돌 및 성능 보고서 보내기';

  @override
  String get advancedCrashReportingDescription =>
      '다른 인스턴스에 로그인되어 있더라도 보고서는 OpenPak의 오류 추적 시스템으로 전송됩니다. 보고서는 이 설치의 임의 ID에 연결되며, 계정 ID, 인스턴스 이름, 메시지 내용은 포함되지 않습니다.';

  @override
  String get observabilityReportingConsentTitle => '충돌 문제 해결에 도움 주기';

  @override
  String get observabilityReportingConsentSubtitle =>
      'OpenPak가 예기치 않게 종료되었습니다. 충돌 보고서를 보내 주시면 문제를 더 빨리 찾아 해결하는 데 도움이 됩니다.';

  @override
  String get observabilityReportingConsentBody =>
      '보고서에는 충돌 로그, 오류, 성능 데이터, 네트워크 요청 시간, 문제가 발생하기까지의 화면과 탭 기록이 포함되며, 이 설치에 대한 임의 ID와 연결됩니다. 메시지 내용은 절대 포함되지 않으며, 보고서는 OpenPak 자체 오류 추적기로만 전송됩니다. 언제든지 이 기능을 끌 수 있습니다.';

  @override
  String observabilityReportingConsentEnableLater(String reportingToggle) {
    return '나중에 켜려면 설정 → 고급 → $reportingToggle(으)로 이동하세요.';
  }

  @override
  String get observabilityReportingConsentAgree => '충돌 보고서 보내기';

  @override
  String get observabilityReportingConsentDecline => '다시 묻지 않기';

  @override
  String get observabilityReportingConsentNotNow => '나중에';

  @override
  String get advancedSettingsConfigure => '구성';

  @override
  String get advancedSettingsCategoryPrivacy => '개인정보 보호';

  @override
  String get advancedSettingsCategoryAppearance => '모양 및 느낌';

  @override
  String get advancedSettingsCategoryAccessibility => '접근성';

  @override
  String get advancedSettingsCategoryChat => '채팅';

  @override
  String get advancedSettingsCategoryMedia => '미디어';

  @override
  String get advancedSettingsCategoryVoice => '음성';

  @override
  String get advancedSettingsCategoryDeveloper => '개발자';

  @override
  String get advancedSettingEnableTextSelectionLabel => '텍스트 선택 활성화';

  @override
  String get advancedSettingEnableTextSelectionDescription => '앱 내 텍스트 선택 허용';

  @override
  String get advancedSettingVideoSeekThumbnailsLabel => '비디오 탐색 미리보기 사용';

  @override
  String get advancedSettingVideoSeekThumbnailsDescription =>
      '비디오 스크러빙 중 썸네일 또는 실시간 프레임';

  @override
  String get advancedSettingHapticFeedbackLabel => '햅틱 피드백';

  @override
  String get advancedSettingHapticFeedbackDescription =>
      '탭 및 동작에 대한 진동 피드백입니다. 기기 간에 동기화되지 않습니다.';

  @override
  String get advancedSettingShowNekoLabel => '네코 표시';

  @override
  String get advancedSettingShowNekoDescription => '커서를 따라다니는 네코 고양이';

  @override
  String get advancedSettingShowNekoDescriptionTouch => '채팅 입력창에 네코 표시';

  @override
  String get advancedSettingMobileSplashZoomAnimationLabel => '스플래시 줌 애니메이션';

  @override
  String get advancedSettingMobileSplashZoomAnimationDescription =>
      '스플래시 화면을 나갈 때 로고를 축소합니다';

  @override
  String get advancedSettingSplashQuotesLabel => '시작 화면 문구';

  @override
  String get advancedSettingSplashQuotesDescription =>
      '시작 화면에 임의의 문구를 표시합니다. 기기 간에 동기화되지 않습니다.';

  @override
  String get advancedSettingKeyboardHintsLabel => '키보드 힌트';

  @override
  String get advancedSettingKeyboardHintsDescription => '툴팁에 키보드 단축키 힌트 표시';

  @override
  String get advancedSettingEnableFavoritesLabel => '즐겨찾기 사용';

  @override
  String get advancedSettingEnableFavoritesDescription => '앱 전체에서 즐겨찾기 표시';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorLabel => '음성 채널 참여 방식';

  @override
  String get advancedSettingVoiceChannelJoinBehaviorDescription =>
      '커뮤니티 음성 채널 참여 시 확인 또는 더블 클릭';

  @override
  String get advancedSettingRequireDoubleClickJoinLabel =>
      '음성 채널 참가 시 두 번 클릭 필요';

  @override
  String get advancedSettingConfirmBeforeJoiningVoiceLabel => '음성 채널 참여 전 확인';

  @override
  String get advancedSettingAutoSendGifsLabel => '선택 시 GIF 자동 전송';

  @override
  String get advancedSettingAutoSendGifsDescription => 'GIF 선택기에서 확인 없이 자동 전송';

  @override
  String get advancedSettingSaveGifFavoritesLabel => 'GIF 즐겨찾기를 저장된 미디어로 저장';

  @override
  String get advancedSettingSaveGifFavoritesDescription => '즐겨찾는 GIF 저장 방식 선택';

  @override
  String get advancedSettingMediaButtonsLabel => '미디어 버튼';

  @override
  String get advancedSettingMediaButtonsDescription =>
      '미디어 첨부 파일 및 임베드에 표시되는 버튼과 표시기를 사용자 지정합니다';

  @override
  String get advancedSettingPreuploadAttachmentsLabel => '첨부 파일을 보내기 전에 업로드하세요';

  @override
  String get advancedSettingPreuploadAttachmentsDescription =>
      '메시지 입력란에 첨부 파일이 추가되는 즉시 업로드를 시작합니다';

  @override
  String get advancedSettingStripTrackingLabel => 'URL에서 추적 매개변수 제거';

  @override
  String get advancedSettingStripTrackingDescription =>
      '보내는 메시지의 URL에서 추적 매개변수를 자동으로 제거';

  @override
  String get advancedSettingTrustAllLinksLabel => '모든 외부 링크 신뢰하기';

  @override
  String get advancedSettingSearchEnginesLabel => '검색 엔진';

  @override
  String get advancedSettingSearchEnginesDescription =>
      '선택한 텍스트에서 사용되는 검색 엔진을 구성합니다';

  @override
  String get advancedSettingTranslatorsLabel => '번역 서비스';

  @override
  String get advancedSettingTranslatorsDescription =>
      '선택한 텍스트에서 사용되는 번역 제공업체 구성';

  @override
  String get advancedSettingReverseImageSearchLabel => '역방향 이미지 검색';

  @override
  String get advancedSettingReverseImageSearchDescription => '역방향 이미지 검색 제공자';

  @override
  String get advancedSettingMessageActionBarLabel => '메시지 작업 표시줄';

  @override
  String get advancedSettingMessageActionBarDescription =>
      '메시지 위에 마우스를 올렸을 때 나타나는 작업 표시줄을 사용자 지정합니다';

  @override
  String get advancedSettingExpressionAutocompleteLabel => '표현 자동 완성';

  @override
  String get advancedSettingExpressionAutocompleteDescription =>
      '메시지 입력란에 콜론(:)을 입력할 때 표시할 항목 선택';

  @override
  String get advancedSettingInputButtonsLabel => '메시지 입력 버튼';

  @override
  String get advancedSettingInputButtonsDescription => '메시지 입력란에 표시할 버튼 선택';

  @override
  String get advancedSettingScrollToBottomOnSendLabel => '메시지 전송 시 맨 아래로 스크롤';

  @override
  String get advancedSettingScrollToBottomOnSendDescription =>
      '메시지를 보낸 후 채팅이 어떻게 이동할지 선택하세요';

  @override
  String get advancedSettingSkipMarkAllAsReadLabel => '\"모두 읽음\" 확인 건너뛰기';

  @override
  String get advancedSettingSkipMarkAllAsReadDescription =>
      '받은 메시지함의 읽지 않은 모든 채널을 확인 요청 없이 즉시 읽음으로 표시';

  @override
  String get advancedSettingHideMutedChannelsLabel => '음소거된 채널 기본 숨기기';

  @override
  String get advancedSettingHideMutedChannelsDescription =>
      '음소거한 채널을 커뮤니티 사이드바에서 숨기기';

  @override
  String get advancedSettingShowGifIndicatorLabel => 'GIF 표시기 보기';

  @override
  String get advancedSettingShowAttachmentExpiryLabel => '첨부파일 만료 표시';

  @override
  String get advancedSettingShowMediaDeleteLabel => '삭제 버튼 표시';

  @override
  String get advancedSettingShowMediaDownloadLabel => '다운로드 버튼 표시';

  @override
  String get advancedSettingShowMediaFavoriteLabel => '즐겨찾기 버튼 표시';

  @override
  String get advancedSettingShowSuppressEmbedsLabel => '임베드 숨기기 버튼 표시';

  @override
  String get advancedSettingShowMessageActionBarLabel => '메시지 작업 표시줄 표시';

  @override
  String get advancedSettingShowOnlyMoreButtonLabel => '더보기 버튼만 표시';

  @override
  String get advancedSettingShowQuickReactionsLabel => '빠른 반응 표시';

  @override
  String get advancedSettingEnableShiftToExpandLabel => 'Shift 키로 확장 사용';

  @override
  String get advancedSettingShowDefaultEmojisAutocompleteLabel =>
      '표현 자동 완성에 기본 이모티콘 표시';

  @override
  String get advancedSettingShowCustomEmojisAutocompleteLabel =>
      '표현 자동 완성에 맞춤 이모티콘 표시';

  @override
  String get advancedSettingShowStickersAutocompleteLabel => '표현 자동 완성에 스티커 표시';

  @override
  String get advancedSettingShowSavedMediaAutocompleteLabel =>
      '표현 자동 완성에 저장된 미디어 표시';

  @override
  String get advancedSettingShowGifsButtonLabel => 'GIF 버튼 표시';

  @override
  String get advancedSettingShowMediaButtonLabel => '미디어 버튼 표시';

  @override
  String get advancedSettingShowStickersButtonLabel => '스티커 버튼 표시';

  @override
  String get advancedSettingShowEmojiButtonLabel => '이모티콘 버튼 표시';

  @override
  String get advancedSettingShowSendButtonLabel => '전송 버튼 표시';

  @override
  String get advancedSettingNewDeviceAlertsLabel => '새 기기 알림 표시';

  @override
  String get advancedSettingNewDeviceAlertsDescription =>
      '새 오디오 장치가 연결되면 알림 표시';

  @override
  String get advancedSettingConnectionVolumeControlsLabel => '연결 볼륨 컨트롤';

  @override
  String get advancedSettingConnectionVolumeControlsDescription =>
      '음성 메뉴에서 기기별 참여자 볼륨 슬라이더 표시';

  @override
  String get advancedSettingScreenSharePreviewBehaviorLabel => '화면 공유 미리보기 동작';

  @override
  String get advancedSettingScreenSharePreviewBehaviorDescription =>
      '미리보기, 팝아웃, 스트림 썸네일 동작';

  @override
  String get advancedSettingScreenShareCodecLabel => '화면 공유 코덱';

  @override
  String get advancedSettingScreenShareCodecDescription => '화면 공유용 비디오 코덱';

  @override
  String get advancedSettingScreenShareCodecAuto => '자동 (권장)';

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
      '백그라운드에서 화면 공유 미리보기 일시 중지';

  @override
  String get advancedSettingHideStreamPreviewLabel => '내 스트림 미리보기 썸네일 숨기기';

  @override
  String get advancedSettingDeveloperModeLabel => '개발자 모드 활성화';

  @override
  String get advancedSettingDeveloperModeDescription => '개발자 모드 활성화';

  @override
  String get advancedSettingDefaultSearchEngineLabel => '기본 검색 엔진';

  @override
  String get advancedSettingDefaultSearchEngineDescription =>
      '선택한 텍스트를 검색할 때 기본으로 사용할 검색 엔진을 선택하세요.';

  @override
  String get advancedSettingBuiltInSearchEnginesLabel => '내장 검색 엔진';

  @override
  String get advancedSettingBuiltInSearchEnginesDescription =>
      '내장 검색 엔진을 켜거나 끌 수 있습니다. 켜짐으로 설정된 엔진은 텍스트 선택 시 메시지 상황별 메뉴에 표시됩니다.';

  @override
  String get advancedSettingCustomSearchEnginesLabel => '맞춤 검색 엔진';

  @override
  String advancedSettingCustomSearchEnginesDescription(Object query) {
    return '사용자 지정 URL 패턴으로 검색 엔진을 추가하세요. 검색 텍스트의 자리 표시자로 \'$query\'를 사용하세요.';
  }

  @override
  String get advancedSettingAddSearchEngineLabel => '검색 엔진 추가';

  @override
  String get advancedSettingEnableAtLeastOneSearchEngineLabel =>
      '아래에서 검색 엔진을 1개 이상 사용 설정하세요.';

  @override
  String get advancedSettingRemoveSearchEngineLabel => '검색 엔진 삭제';

  @override
  String get advancedSettingDefaultTranslatorLabel => '기본 번역기';

  @override
  String get advancedSettingDefaultTranslatorDescription =>
      '선택한 텍스트를 번역할 때 기본으로 사용할 번역기를 선택하세요.';

  @override
  String get advancedSettingBuiltInTranslatorsLabel => '내장 번역기';

  @override
  String get advancedSettingBuiltInTranslatorsDescription =>
      '내장 번역기를 켜거나 끌 수 있습니다. 번역기를 켜면 텍스트 선택 시 메시지 상황별 메뉴에 표시됩니다.';

  @override
  String get advancedSettingCustomTranslatorsLabel => '맞춤 번역기';

  @override
  String advancedSettingCustomTranslatorsDescription(Object query) {
    return '사용자 지정 URL 패턴으로 나만의 번역기를 추가하세요. 번역할 텍스트의 자리 표시자로 \'$query\'를 사용하세요.';
  }

  @override
  String get advancedSettingAddTranslatorLabel => '번역기 추가';

  @override
  String get advancedSettingEnableAtLeastOneTranslatorLabel =>
      '아래에서 번역기를 1개 이상 사용 설정하세요.';

  @override
  String get advancedSettingRemoveTranslatorLabel => '번역기 삭제';

  @override
  String get advancedSettingDefaultReverseImageSearchLabel => '기본 이미지 역검색';

  @override
  String get advancedSettingDefaultReverseImageSearchDescription =>
      '이미지 검색 시 기본으로 사용할 역방향 이미지 검색 서비스를 선택하세요.';

  @override
  String get advancedSettingBuiltInReverseImageSearchLabel => '내장된 이미지 역검색';

  @override
  String get advancedSettingBuiltInReverseImageSearchDescription =>
      '내장 이미지 역검색 제공업체를 켜거나 끌 수 있습니다. 켜진 제공업체는 이미지 옵션에 표시됩니다.';

  @override
  String get advancedSettingCustomReverseImageSearchLabel => '맞춤 이미지 역검색';

  @override
  String advancedSettingCustomReverseImageSearchDescription(Object url) {
    return '사용자 지정 URL 패턴으로 나만의 이미지 검색 제공업체를 추가하세요. 이미지 URL의 자리 표시자로 \'$url\'을(를) 사용하세요.';
  }

  @override
  String get advancedSettingAddReverseImageSearchLabel => '역방향 이미지 검색 추가';

  @override
  String searchProviderSearchWith(String engine) {
    return '$engine(으)로 검색';
  }

  @override
  String searchProviderTranslateWith(String engine) {
    return '$engine(으)로 번역';
  }

  @override
  String get advancedSettingEnableAtLeastOneReverseImageSearchLabel =>
      '아래에서 역방향 이미지 검색 제공자를 1개 이상 사용 설정하세요.';

  @override
  String get advancedSettingRemoveReverseImageSearchLabel => '이미지 역검색 삭제';

  @override
  String get advancedSettingAddSearchEngineTitle => '검색 엔진 추가';

  @override
  String get advancedSettingEditSearchEngineTitle => '검색 엔진 편집';

  @override
  String get advancedSettingAddTranslatorTitle => '번역 서비스 추가';

  @override
  String get advancedSettingEditTranslatorTitle => '번역 서비스 편집';

  @override
  String get advancedSettingAddReverseImageSearchTitle => '역방향 이미지 검색 엔진 추가';

  @override
  String get advancedSettingEditReverseImageSearchTitle => '역방향 이미지 검색 엔진 편집';

  @override
  String get advancedSettingSearchProviderNameLabel => '이름';

  @override
  String get advancedSettingSearchProviderUrlLabel => 'URL 패턴';

  @override
  String get advancedSettingSearchProviderNameTextPlaceholder => '내 검색 엔진';

  @override
  String get advancedSettingSearchProviderNameTranslatePlaceholder => '내 번역기';

  @override
  String get advancedSettingSearchProviderNameImagePlaceholder => '내 이미지 역검색';

  @override
  String advancedSettingSearchProviderUrlTextHint(Object query) {
    return '검색 텍스트를 삽입할 위치에 \'$query\'를 사용하세요.';
  }

  @override
  String advancedSettingSearchProviderUrlTranslateHint(Object query) {
    return '\'$query\'를 입력하여 검색하세요.';
  }

  @override
  String advancedSettingSearchProviderUrlImageHint(Object url) {
    return '이미지 URL을 삽입할 위치에 \'$url\'을(를) 사용하세요.';
  }

  @override
  String get advancedSettingSearchProviderNameRequired => '이름을 입력해 주세요.';

  @override
  String get advancedSettingSearchProviderUrlRequired => 'URL 패턴은 필수입니다.';

  @override
  String advancedSettingSearchProviderUrlMustContainQuery(Object query) {
    return 'URL 패턴에는 \'$query\'가 포함되어야 합니다.';
  }

  @override
  String advancedSettingSearchProviderUrlMustContainUrl(Object url) {
    return 'URL 패턴에는 \'$url\'이(가) 포함되어야 합니다.';
  }

  @override
  String get advancedSettingSearchProviderUrlMustBeValid =>
      'URL 패턴은 유효한 URL이어야 합니다.';

  @override
  String get advancedSettingAddSearchProviderAction => '추가';

  @override
  String get advancedSettingEditSearchProviderAction => '편집';

  @override
  String get advancedSettingRemoveSearchProviderConfirmAction => '제거';

  @override
  String advancedSettingRemoveSearchProviderConfirmDescription(
    String engineName,
  ) {
    return '$engineName을(를) 삭제하시겠어요?';
  }

  @override
  String get userSettingsNavApplications => '앱';

  @override
  String get userSettingsNavAppLogs => '앱 로그';

  @override
  String get userSettingsNavFluxerAppPrivacyPolicy => 'OpenPak 앱 개인정보처리방침';

  @override
  String get userSettingsTitle => '설정';

  @override
  String get userSettingsCopyAppInfo => '앱 정보 복사';

  @override
  String get userSettingsNavDeveloperTools => '개발자 도구';

  @override
  String get userSettingsNavLimitsConfig => '제한 구성';

  @override
  String get userSettingsNavFeatureFlags => '기능 플래그';

  @override
  String get userSettingsNavHelp => '도움말 및 지원';

  @override
  String get userSettingsNavWhatsNew => '새로운 기능';

  @override
  String get userSettingsJoinFluxerLabs => 'OpenPak Labs 가입하기';

  @override
  String get userSettingsGiveFeedback => '피드백 보내기';

  @override
  String get userSettingsNavAppLicenses => '앱 라이선스';

  @override
  String get userSettingsAppLicensesDescription =>
      '이 앱에서 사용되는 오픈소스 소프트웨어입니다. 이 앱은 Flutter로 구축되었습니다.';

  @override
  String get userSettingsAppLicensesLoadError => '앱 라이선스를 불러올 수 없습니다.';

  @override
  String userSettingsAppLicensesPackageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '라이선스 $count개',
      one: '라이선스 1개',
    );
    return '$_temp0';
  }

  @override
  String get userSettingsNavLogOut => '로그아웃';

  @override
  String get userSettingsLogOutConfirmTitle => '로그아웃하시겠어요?';

  @override
  String get userSettingsLogOutConfirmDescription => '언제든지 다시 로그인할 수 있습니다.';

  @override
  String get quickSwitcherTabSearch => '검색';

  @override
  String get quickSwitcherTabFriends => '친구';

  @override
  String get quickSwitcherSearchPlaceholder => '채널, 사람 또는 커뮤니티 검색';

  @override
  String get quickSwitcherSearchFriends => '친구 검색';

  @override
  String get quickSwitcherNoMatchesFound => '일치하는 항목 없음';

  @override
  String get quickSwitcherEmptyHint =>
      '다른 이름을 사용하거나 @ / # / ! / * 접두사를 사용하여 결과를 필터링해 보세요.';

  @override
  String get quickSwitcherTitle => '빠른 전환';

  @override
  String quickSwitcherFooterPrefixHint(
    String peoplePrefix,
    String textChannelPrefix,
    String voiceChannelPrefix,
    String communityPrefix,
  ) {
    return '검색어 앞에 $peoplePrefix $textChannelPrefix $voiceChannelPrefix $communityPrefix를 입력하여 결과를 좁힐 수 있습니다.';
  }

  @override
  String get discoverySidebarApps => '앱';

  @override
  String get discoverySidebarThemes => '테마';

  @override
  String get discoverySidebarComingSoon => '출시 예정';

  @override
  String discoverySidebarComingSoonItem(String itemLabel) {
    return '$itemLabel, 출시 예정';
  }

  @override
  String get quickSwitcherSectionPeople => '사람';

  @override
  String get quickSwitcherSectionTextChannels => '텍스트 채널';

  @override
  String get quickSwitcherSectionVoiceChannels => '음성 채널';

  @override
  String get quickSwitcherSectionCommunities => '커뮤니티';

  @override
  String get quickSwitcherHomeLabel => '홈';

  @override
  String get quickSwitcherDirectMessagesLabel => 'DM';

  @override
  String get quickSwitcherFavoritesLabel => '즐겨찾기';

  @override
  String get quickSwitcherUserSettingsLabel => '사용자 설정';

  @override
  String get quickSwitcherNotificationsLabel => '알림';

  @override
  String get quickSwitcherBookmarksLabel => '북마크';

  @override
  String get savedMessagesEmptyTitle => '북마크 없음';

  @override
  String get savedMessagesEmptyBody => '나중에 다시 보고 싶은 메시지는 북마크에 저장하세요.';

  @override
  String get savedMessagesEndBody => '더 이상 볼 내용이 없습니다.';

  @override
  String get savedMessagesRemoveTooltip => '북마크 삭제';

  @override
  String get savedMessagesAddedToast => '북마크에 추가됨';

  @override
  String get savedMessagesRemovedToast => '북마크에서 삭제됨';

  @override
  String get quickSwitcherMentionsLabel => '멘션';

  @override
  String get quickSwitcherFriendsEmptyTitle => '아직 친구가 없습니다';

  @override
  String get quickSwitcherFriendsEmptyHint => '친구를 추가하여 시작해 보세요.';

  @override
  String get quickSwitcherFriendsNoMatchTitle => '검색 결과와 일치하는 친구가 없습니다';

  @override
  String get quickSwitcherFriendsNoMatchHint => '다른 이름을 시도해 보세요.';

  @override
  String get uiClose => '닫기';

  @override
  String get chatJumpToBottom => '아래로 이동';

  @override
  String get chatUnreadDividerNew => '새 메시지';

  @override
  String get uiConfirm => '확인';

  @override
  String get uiUnderstood => '확인';

  @override
  String get uiLoading => '로드 중';

  @override
  String get uiSearch => '검색';

  @override
  String get uiStartCall => '통화 시작';

  @override
  String get uiStartVideoCall => '영상 통화 시작';

  @override
  String get uiPlay => '재생';

  @override
  String get uiPause => '일시 정지';

  @override
  String get uiDownload => '다운로드';

  @override
  String get uiMoreActions => '더 보기';

  @override
  String get uiUnsavedChanges => '저장되지 않은 변경사항';

  @override
  String get uiReset => '초기화';

  @override
  String get uiUnsavedChangesCareful => '주의 — 저장하지 않은 변경 사항이 있습니다';

  @override
  String get uiSaveChanges => '변경 사항 저장';

  @override
  String get uiOpenColorPicker => '색상 선택기 열기';

  @override
  String get uiSelectPlaceholder => '선택';

  @override
  String get uiSearchPlaceholder => '검색';

  @override
  String get uiNoOptionsFound => '옵션 없음';

  @override
  String get uiDismissNotification => '알림 닫기';

  @override
  String get uiColorPickerTitle => '색상 선택';

  @override
  String get mentionConfirmTitle => '모두에게 멘션하시겠어요?';

  @override
  String mentionConfirmEveryoneBody(int count) {
    return '$count명의 멤버에게 알림이 전송됩니다. 계속하시겠어요?';
  }

  @override
  String mentionConfirmHereBody(int count) {
    return '$count명의 온라인 멤버에게 알림이 전송됩니다. 계속하시겠어요?';
  }

  @override
  String mentionConfirmRoleBody(int count, String roleName) {
    return '이 작업은 $roleName 역할을 가진 $count명의 멤버에게 알림을 보냅니다. 계속하시겠어요?';
  }

  @override
  String get mentionConfirmButton => '멘션하기';

  @override
  String get composerEmojiUnavailable => '이 이모지는 사용할 수 없습니다.';

  @override
  String get instanceUrlLabel => '인스턴스 URL';

  @override
  String get instanceUrlPlaceholder => '인스턴스 URL 입력 (예: community.openpak.org)';

  @override
  String get instanceUrlHelper =>
      '공식 인스턴스에는 community.openpak.org을 사용하거나 자체 호스팅 인스턴스의 정확한 URL을 사용하세요.';

  @override
  String get resetToDefaultInstance => 'OpenPak로 재설정';

  @override
  String get instanceConnect => '연결';

  @override
  String get instanceConnecting => '연결 중…';

  @override
  String get instanceConnectFailed => '인스턴스에 연결하지 못했습니다';

  @override
  String instanceConnectFailedDomain(String domain) {
    return '$domain에 연결할 수 없습니다. 다시 시도해 주세요.';
  }

  @override
  String get instanceInvalidDiscoveryResponse =>
      '이 인스턴스의 구성을 읽을 수 없습니다. 주소를 확인하고 다시 시도해 주세요.';

  @override
  String instanceOutdatedForClient(String domain) {
    return '이 인스턴스는 이 앱을 지원하기에는 버전이 오래되었습니다. $domain 운영자에게 OpenPak 업데이트를 요청하세요.';
  }

  @override
  String instanceRequiresNewerClient(String domain) {
    return '$domain은(는) 이 앱보다 최신 버전의 OpenPak를 실행 중입니다. 앱을 업데이트한 후 다시 시도해 주세요.';
  }

  @override
  String instanceInsecureConnection(String domain) {
    return '$domain은(는) 보안 연결(https)을 사용하지 않습니다. OpenPak는 로컬 네트워크에 있는 인스턴스에만 http로 연결합니다.';
  }

  @override
  String get instanceCompatibilityTitle => '이 인스턴스를 사용할 수 없습니다';

  @override
  String get instanceCompatibilityRetry => '다시 시도';

  @override
  String get instanceCompatibilityUpdateApp => '앱 업데이트';

  @override
  String get instanceCompatibilityStatusPagePrompt =>
      '상태 페이지에서 업데이트 소식을 확인하세요.';

  @override
  String get instanceCompatibilityStatusPageLink => '상태 페이지';

  @override
  String get recentInstances => '최근 인스턴스';

  @override
  String removeRecentInstance(String domain) {
    return '$domain을(를) 최근 인스턴스에서 삭제';
  }

  @override
  String get instanceSheetTitle => '인스턴스에 연결';

  @override
  String get changeInstance => '변경';

  @override
  String get instanceConnectionRequired => '로그인하려면 인스턴스에 연결하세요';

  @override
  String get guildNavbarDirectMessages => 'DM';

  @override
  String get guildNavbarExploreDiscoverableCommunities => '커뮤니티 둘러보기';

  @override
  String get discoveryExplore => '둘러보기';

  @override
  String get discoveryExplorePublicCommunities => '공개 커뮤니티 탐색';

  @override
  String get discoveryListingSubheading =>
      '커뮤니티를 여기에 등록하고 싶으신가요? 커뮤니티 설정 > 둘러보기에서 요구 사항을 충족하는 경우 신청하세요.';

  @override
  String get discoverySearchCommunities => '커뮤니티 검색';

  @override
  String get discoveryFilterByLanguage => '언어별 필터';

  @override
  String discoveryFilteringByLanguage(String language) {
    return '$language 필터링 중';
  }

  @override
  String discoverySearchResultsFor(String query) {
    return '“$query” 검색 결과';
  }

  @override
  String get discoveryAllLanguages => '모든 언어';

  @override
  String get discoveryAllCategories => '전체';

  @override
  String get discoveryCategoryGaming => '게임';

  @override
  String get discoveryCategoryMusic => '음악';

  @override
  String get discoveryCategoryEntertainment => '엔터테인먼트';

  @override
  String get discoveryCategoryEducation => '교육';

  @override
  String get discoveryCategoryScienceAndTechnology => '과학 및 기술';

  @override
  String get discoveryCategoryContentCreator => '콘텐츠 크리에이터';

  @override
  String get discoveryCategoryAnimeAndManga => '애니메이션 및 만화';

  @override
  String get discoveryCategoryMoviesAndTv => '영화 및 TV';

  @override
  String get discoveryCategoryOther => '기타';

  @override
  String get discoveryNoCommunitiesMatch => '일치하는 커뮤니티가 없습니다.';

  @override
  String get discoveryJoinCommunity => '커뮤니티 참여하기';

  @override
  String get discoveryOpenCommunity => '커뮤니티 열기';

  @override
  String get discoveryPublicCommunity => '공개 커뮤니티';

  @override
  String discoveryPreviewCommunity(String communityName) {
    return '$communityName 미리 보기';
  }

  @override
  String get discoveryJoined => '가입됨';

  @override
  String discoveryOnlineCount(String count) {
    return '$count명 온라인';
  }

  @override
  String discoveryMemberCount(num count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '멤버 $countString명',
      one: '멤버 1명',
    );
    return '$_temp0';
  }

  @override
  String get discoveryNoDescription => '설명 없음.';

  @override
  String get discoveryCommunities => '커뮤니티';

  @override
  String get discoveryJoinErrorGenericTitle => '이 커뮤니티에 참여할 수 없습니다';

  @override
  String get discoveryJoinErrorGenericMessage => '문제가 발생했습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get discoveryJoinErrorFullTitle => '이 커뮤니티는 가득 찼습니다';

  @override
  String get discoveryJoinErrorFullMessage =>
      '이 커뮤니티는 멤버 수 한도에 도달하여 지금은 참여할 수 없습니다.';

  @override
  String get discoveryJoinErrorMaxGuildsTitle => '커뮤니티 제한에 도달했습니다';

  @override
  String get discoveryJoinErrorMaxGuildsMessage =>
      '최대 커뮤니티 수에 도달했습니다. 커뮤니티를 하나 나간 후 다시 시도해 주세요.';

  @override
  String get discoveryJoinErrorBannedTitle => '이 커뮤니티에 참여할 수 없습니다';

  @override
  String get discoveryJoinErrorBannedMessage => '이 커뮤니티에서 차단되었습니다.';

  @override
  String get discoveryJoinErrorNotAvailableTitle => '이 커뮤니티는 더 이상 이용할 수 없습니다';

  @override
  String get discoveryJoinErrorNotAvailableMessage =>
      '둘러보기에서 빠졌거나 새로운 참여를 받지 않을 수 있습니다. 페이지를 새로고침하면 다시 표시되지 않습니다.';

  @override
  String get discoveryJoinErrorRateLimitTitle => '너무 빠르시네요';

  @override
  String get discoveryJoinErrorRateLimitMessage => '잠시 기다린 후 다시 시도해 주세요.';

  @override
  String get guildNavbarAddCommunity => '커뮤니티 추가';

  @override
  String get guildNavbarHelp => '도움말';

  @override
  String get scrollIndicatorNew => '신규';

  @override
  String get scrollIndicatorNewMessages => '새 메시지';

  @override
  String guildNavbarCollapseFolder(String folderName) {
    return '$folderName 접기';
  }

  @override
  String get guildNavbarGuildSelected => '선택됨';

  @override
  String get guildNavbarGuildUnread => '읽지 않음';

  @override
  String guildNavbarGuildMentions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개의 멘션',
      one: '멘션 1개',
    );
    return '$_temp0';
  }

  @override
  String get navigationItemMuted => '알림 꺼짐';

  @override
  String get authShowPassword => '비밀번호 표시';

  @override
  String get authHidePassword => '비밀번호 숨기기';

  @override
  String get authCheckStillWorking => '계속 작업 중입니다…';

  @override
  String get authVerificationFailed => '인증을 완료할 수 없습니다. 다시 시도해 주세요.';

  @override
  String get chatLoadingMessages => '메시지 불러오는 중';

  @override
  String get friendsMessageFriend => '메시지';

  @override
  String get friendsFriendActions => '친구 작업';

  @override
  String get friendsAcceptRequest => '친구 요청 수락';

  @override
  String get friendsDeclineRequest => '친구 요청 거절';

  @override
  String get friendsCancelRequest => '친구 요청 취소';

  @override
  String get friendsOpenInbox => '받은 메시지함';

  @override
  String get friendsPageTitle => '내 친구';

  @override
  String get friendsActiveNowTitle => '활동 중';

  @override
  String get friendsActiveNowEmptyTitle => '지금은 조용하네요...';

  @override
  String get friendsActiveNowEmptyBody => '친구가 음성 채널에서 활동하면 여기에 표시됩니다.';

  @override
  String get friendsTabOnline => '온라인';

  @override
  String get friendsTabAll => '전체';

  @override
  String get friendsTabPending => '대기 중';

  @override
  String get friendsTabBlocked => '차단됨';

  @override
  String get friendsSearchOnline => '온라인 친구 검색';

  @override
  String get friendsSearchAll => '친구 검색';

  @override
  String get friendsSearchPending => '대기 중인 요청 검색';

  @override
  String get friendsSearchBlocked => '차단된 사용자 검색';

  @override
  String get friendsEmptySearchTitle => '검색 결과와 일치하는 친구가 없습니다';

  @override
  String get friendsEmptySearchBody => '다른 이름을 시도하거나 철자를 확인해 주세요.';

  @override
  String get friendsEmptyOnlineTitle => '온라인 상태인 친구가 없습니다';

  @override
  String get friendsEmptyOnlineBody => '온라인 상태가 되면 여기에 표시됩니다.';

  @override
  String get friendsEmptyAllTitle => '아직 친구가 없습니다';

  @override
  String get friendsEmptyAllBody => '새로운 친구를 더 많이 만나보세요.';

  @override
  String get friendsEmptyPendingTitle => '대기 중인 요청이 없어요';

  @override
  String get friendsEmptyPendingBody => '대기 중인 친구 요청이 여기에 표시됩니다.';

  @override
  String get friendsEmptyBlockedBody => '차단한 사람이 없습니다.';

  @override
  String get friendsOutgoingStatus => '보낸 친구 요청';

  @override
  String get friendsBlockedStatus => '차단됨';

  @override
  String get profileRemoveFriend => '친구 삭제';

  @override
  String get profileUnblockUser => '차단 해제';

  @override
  String get profileAcceptFriendRequest => '친구 요청 수락';

  @override
  String get profileCancelFriendRequest => '친구 요청 취소';

  @override
  String get profileSendFriendRequest => '친구 추가';

  @override
  String get accountOverflowMenu => '계정 옵션';

  @override
  String get navHome => '홈';

  @override
  String get navNotifications => '알림';

  @override
  String get navYou => '나';

  @override
  String get guildFolderSettingsTitle => '폴더 설정';

  @override
  String get guildFolderNameLabel => '폴더 이름';

  @override
  String get guildFolderColorLabel => '폴더 색상';

  @override
  String get guildFolderShowIconWhenCollapsed => '접었을 때 아이콘 표시';

  @override
  String get guildFolderIconLabel => '폴더 아이콘';

  @override
  String get guildFolderDelete => '폴더 삭제';

  @override
  String get guildFolderIconFolder => '폴더';

  @override
  String get guildFolderIconStar => '별';

  @override
  String get guildFolderIconHeart => '하트';

  @override
  String get guildFolderIconBookmark => '북마크';

  @override
  String get guildFolderIconGameController => '게임 컨트롤러';

  @override
  String get guildFolderIconShield => '방패';

  @override
  String get guildFolderIconMusicNote => '음표';

  @override
  String get guildFolderMarkAsRead => '폴더를 모두 읽음으로 표시';

  @override
  String get guildBulkMuteCommunities => '커뮤니티 알림 끄기';

  @override
  String get guildBulkUnmuteCommunities => '커뮤니티 알림 켜기';

  @override
  String get guildBulkCommunityNotificationSettings => '커뮤니티 알림 설정';

  @override
  String get guildBulkCommunityPrivacySettings => '커뮤니티 개인정보 설정';

  @override
  String get guildBulkAllowEveryoneAndHere => '@everyone 및 @here 허용';

  @override
  String get guildBulkAllowRoleMentions => '역할 멘션 허용';

  @override
  String get guildBulkEnableMobilePush => '모바일 푸시 알림 켜기';

  @override
  String get guildBulkDisableMobilePush => '모바일 푸시 알림 끄기';

  @override
  String get guildBulkAllowDirectMessages => 'DM 허용';

  @override
  String get guildBulkBlockDirectMessages => 'DM 차단';

  @override
  String get guildBulkAllowBotDirectMessages => '봇 DM 허용';

  @override
  String get guildBulkBlockBotDirectMessages => '봇 DM 차단';

  @override
  String get guildNavbarGroupDm => '그룹 DM';

  @override
  String get guildNavbarCreateChannel => '채널 만들기';

  @override
  String get guildNavbarChannelType => '채널 유형';

  @override
  String get guildNavbarTextChannel => '텍스트 채널';

  @override
  String get guildNavbarTextChannelDescription => '메시지, 이미지, GIF, 이모지 보내기';

  @override
  String get guildNavbarVoiceChannel => '음성 채널';

  @override
  String get guildNavbarVoiceChannelDescription => '음성, 영상, 화면 공유로 함께 대화하기';

  @override
  String get guildNavbarLinkChannel => '링크 채널';

  @override
  String get guildNavbarLinkChannelDescription => '외부 웹사이트 또는 리소스에 빠르게 액세스';

  @override
  String get guildNavbarNameLabel => '이름';

  @override
  String get guildNavbarNewChannelHint => '새-채널';

  @override
  String get guildNavbarUrlLabel => 'URL';

  @override
  String get guildNavbarUrlHint => 'https://example.com';

  @override
  String get guildNavbarChannelTypeSelection => '채널 유형 선택';

  @override
  String get guildNavbarPrivateChannel => '비공개 채널';

  @override
  String get guildNavbarPrivateChannelDescription =>
      '선택한 멤버와 역할만 이 채널을 볼 수 있습니다.';

  @override
  String get guildNavbarAddMembersOrRoles => '멤버 또는 역할 추가';

  @override
  String get guildNavbarAddMembersOrRolesHint => '멤버 또는 역할 검색';

  @override
  String get guildNavbarCreateCategory => '카테고리 만들기';

  @override
  String get guildNavbarNewCategoryHint => '새 카테고리';

  @override
  String guildNavbarInviteFriendsTo(String communityName) {
    return '$communityName에 친구 초대';
  }

  @override
  String guildNavbarInviteRecipientsChannel(String channelName) {
    return '초대받은 사용자는 #$channelName으로 이동합니다';
  }

  @override
  String get guildNavbarInvitesPausedWarning =>
      '관리자가 이 커뮤니티의 초대를 일시 중지했습니다. 이 초대 링크를 만들 수는 있지만 초대가 다시 활성화되기 전까지는 수락할 수 없습니다.';

  @override
  String get guildNavbarSearchFriends => '친구 검색';

  @override
  String get guildNavbarNoFriendsYet => '아직 친구가 없습니다';

  @override
  String get guildNavbarNoResults => '결과 없음';

  @override
  String get guildNavbarInviteLinkPrompt => '또는 친구에게 초대 링크 보내기:';

  @override
  String get guildNavbarInviteLink => '초대 링크';

  @override
  String get guildNavbarCopy => '복사';

  @override
  String get guildNavbarCopied => '복사됨!';

  @override
  String get guildNavbarInviteExpiresSevenDays => '초대 링크는 7일 후에 만료됩니다.';

  @override
  String get guildNavbarInviteNeverExpires => '이 초대 링크는 만료되지 않습니다.';

  @override
  String guildNavbarInviteExpiresIn(String duration) {
    return '초대 링크가 $duration 후에 만료됩니다.';
  }

  @override
  String get guildNavbarEditInviteLink => '초대 링크 편집';

  @override
  String get guildNavbarInviteLinkSettings => '초대 링크 설정';

  @override
  String get guildNavbarExpireAfter => '다음 기간 후 만료';

  @override
  String get guildNavbarMaxUses => '최대 사용 횟수';

  @override
  String get guildNavbarGrantTemporaryMembership => '임시 멤버십 부여';

  @override
  String get guildNavbarTemporaryMembershipDescription =>
      '역할이 할당되지 않은 경우 멤버가 오프라인이 되면 제거됩니다';

  @override
  String get guildNavbarCreateNewLink => '새 링크 만들기';

  @override
  String get guildNavbarSent => '보냄';

  @override
  String get guildNavbarInvite => '초대';

  @override
  String get guildNavbarLeaveCommunityTitle => '커뮤니티 나가기';

  @override
  String get guildNavbarLeaveCommunityDescription =>
      '이 커뮤니티를 나가시겠습니까? 더 이상 메시지를 볼 수 없습니다.';

  @override
  String get guildNavbarLeaveCommunityConfirm => '커뮤니티 나가기';

  @override
  String get guildNavbarDeleteMyMessagesTitle => '이 커뮤니티에서 내 메시지를 삭제할까요?';

  @override
  String get guildNavbarDeleteMyMessagesDescription =>
      '모든 채널에 걸쳐 여기에 보낸 모든 메시지를 영구적으로 삭제합니다. 실행 취소할 수 없습니다.';

  @override
  String get guildNavbarDeleteMyMessagesConfirm => '내 메시지 삭제';

  @override
  String get guildNavbarDeletedYourMessages => '메시지를 삭제했습니다';

  @override
  String get guildNavbarCouldNotDeleteYourMessages => '내 메시지를 삭제할 수 없습니다';

  @override
  String get guildNavbarRemoveOverride => '재정의 삭제';

  @override
  String guildNavbarMutedUntil(String formattedDate) {
    return '$formattedDate까지 음소거됨';
  }

  @override
  String get channelMutedHint => '음소거됨';

  @override
  String guildNavbarStaffOnlyAccessible(String productName) {
    return '$productName 직원만 액세스할 수 있습니다';
  }

  @override
  String get guildNavbarInvitesPaused => '이 커뮤니티에서는 현재 초대가 일시 중지되었습니다';

  @override
  String get guildNavbarInvitesPausedRaid => '레이드가 의심되어 초대가 일시 중지되었습니다';

  @override
  String get guildNavbarDurationNever => '안 함';

  @override
  String get guildNavbarDuration30Minutes => '30분';

  @override
  String get guildNavbarDuration1Hour => '1시간';

  @override
  String get guildNavbarDuration6Hours => '6시간';

  @override
  String get guildNavbarDuration12Hours => '12시간';

  @override
  String get guildNavbarDuration1Day => '1일';

  @override
  String get guildNavbarDuration7Days => '7일';

  @override
  String guildNavbarDurationSeconds(int count) {
    return '$count초';
  }

  @override
  String get guildNavbarNever => '안 함';

  @override
  String get guildNavbarNoLimit => '제한 없음';

  @override
  String get guildNavbarOneUse => '1회 사용';

  @override
  String guildNavbarUses(int count) {
    return '$count회 사용';
  }

  @override
  String get guildMenuMarkAsRead => '읽음으로 표시';

  @override
  String get guildMenuInviteMembers => '멤버 초대';

  @override
  String get guildMenuCommunitySettings => '커뮤니티 설정';

  @override
  String get guildMenuEditCommunityProfile => '커뮤니티 프로필 편집';

  @override
  String get guildMenuUnmuteCommunity => '커뮤니티 알림 켜기';

  @override
  String get guildMenuMuteCommunity => '커뮤니티 알림 끄기';

  @override
  String get guildMenuHideMutedChannels => '음소거된 채널 숨기기';

  @override
  String get guildMenuDebugCommunity => '커뮤니티 디버그';

  @override
  String get guildMenuCopyCommunityId => '커뮤니티 ID 복사';

  @override
  String get guildMenuReportCommunity => '커뮤니티 신고';

  @override
  String guildMenuMutedUntil(String formattedTime) {
    return '$formattedTime까지';
  }

  @override
  String get guildMenuSettingsGeneral => '일반';

  @override
  String get guildMenuSettingsRoles => '역할 및 권한';

  @override
  String get guildMenuSettingsEmoji => '이모티콘';

  @override
  String get guildMenuSettingsStickers => '스티커';

  @override
  String get guildMenuSettingsSafetyModeration => '안전 및 관리';

  @override
  String get guildMenuSettingsActivityLog => '활동 로그';

  @override
  String get guildMenuSettingsWebhooks => '웹훅';

  @override
  String get guildMenuSettingsDiscovery => '둘러보기';

  @override
  String get guildMenuSettingsMembers => '멤버';

  @override
  String get guildMenuSettingsInviteLinks => '초대';

  @override
  String get guildMenuSettingsBans => '차단된 사용자';

  @override
  String get guildMenuSettingsChannels => '채널';

  @override
  String get guildSettingsNoPermission => '이 설정 탭을 볼 권한이 없습니다.';

  @override
  String get guildSettingsOverviewIconTitle => '아이콘';

  @override
  String get guildSettingsOverviewBannerTitle => '배너';

  @override
  String get guildSettingsOverviewNameTitle => '이름';

  @override
  String get guildSettingsOverviewNameHint => '내 멋진 커뮤니티';

  @override
  String get guildSettingsCreateRole => '역할 만들기';

  @override
  String get guildSettingsRolesListTitle => '역할';

  @override
  String get guildSettingsRolesNewRole => '새로운 역할';

  @override
  String get guildSettingsRolesDeleteRole => '역할 삭제';

  @override
  String get guildSettingsRolesBackToRoles => '역할로 돌아가기';

  @override
  String get guildSettingsBackToSettings => '설정으로 돌아가기';

  @override
  String guildSettingsRolesEditTitle(String name) {
    return '\"$name\" 수정';
  }

  @override
  String get guildSettingsRolesEditSubtitle => '역할 설정 및 권한 구성';

  @override
  String get guildSettingsRolesDisplaySection => '표시';

  @override
  String get guildSettingsRolesRoleName => '역할 이름';

  @override
  String get guildSettingsRolesRoleColor => '역할 색상';

  @override
  String get guildSettingsRolesRoleColorHelper =>
      '색상(hex, rgb(), hsl() 또는 이름)을 입력하거나 선택 도구를 사용하세요.';

  @override
  String get guildSettingsRolesShowSeparately => '이 역할을 따로 표시';

  @override
  String get guildSettingsRolesShowSeparatelyHelper =>
      '이 역할을 가진 멤버를 멤버 목록에 별도 섹션으로 표시합니다.';

  @override
  String get guildSettingsRolesAllowMentions => '이 역할에 대한 멘션 허용';

  @override
  String guildSettingsRolesAllowMentionsHelper(String permission) {
    return '\"$permission\" 권한이 있는 멤버는 이 설정을 무시하고 항상 역할을 멘션할 수 있습니다.';
  }

  @override
  String get guildSettingsRolesRoleIcon => '역할 아이콘';

  @override
  String get guildSettingsRolesRoleIconHelper =>
      '이미지를 업로드하거나 이모티콘을 선택하세요. 멤버 이름 옆에는 아이콘이 있는 역할 중 가장 높은 역할의 아이콘이 표시됩니다.';

  @override
  String guildSettingsRolesRoleIconUploadHint(
    String formats,
    String minimumSize,
    String maxSize,
  ) {
    return '$formats. 최소 $minimumSize, 최대 $maxSize.';
  }

  @override
  String get guildSettingsRolesRoleIconUploadAccessibility => '역할 아이콘 업로드';

  @override
  String guildSettingsRolesRoleIconCurrentEmojiAccessibility(String emojiName) {
    return '현재 역할 아이콘, $emojiName';
  }

  @override
  String get guildSettingsRolesRoleIconCurrentImageAccessibility =>
      '현재 역할 아이콘, 업로드한 이미지';

  @override
  String get guildSettingsRolesRoleIconChooseEmoji => '이모티콘 선택';

  @override
  String get guildSettingsRolesRoleIconUploadImage => '이미지 업로드';

  @override
  String get guildSettingsRolesRoleIconRemove => '아이콘 삭제';

  @override
  String get guildSettingsRolesRoleIconAnimatedError =>
      '움직이는 아이콘은 지원되지 않습니다. 정적 이미지를 사용하세요.';

  @override
  String guildSettingsRolesRoleIconUnsupportedTypeError(String formats) {
    return '지원되지 않는 파일 형식입니다. 지원되는 형식은 $formats입니다.';
  }

  @override
  String get guildSettingsRolesRoleIconLoadError =>
      '이 이미지를 불러올 수 없습니다. 다른 이미지를 사용해 보세요.';

  @override
  String get guildSettingsRolesRoleIconUsagePreviewMessage => '메시지가 표시되는 방식입니다';

  @override
  String roleIconAccessibilityLabel(String roleName) {
    return '역할 아이콘, $roleName';
  }

  @override
  String get roleIconCropTitle => '역할 아이콘 자르기';

  @override
  String get roleIconCropSave => '아이콘 저장';

  @override
  String get roleIconCropSkip => '자르기 건너뛰기';

  @override
  String get roleIconCropFailed => '아이콘 자르기에 실패했습니다. 다시 시도해 주세요.';

  @override
  String roleIconCropDescription(int minimumWidth, int minimumHeight) {
    return '역할 아이콘을 드래그하여 위치를 조정하고 스크롤 휠 또는 핀치로 확대/축소하세요. 권장 최소 크기는 $minimumWidth×$minimumHeight픽셀입니다.';
  }

  @override
  String get guildSettingsRolesClearPermissionsHelp =>
      '이 버튼을 사용하여 모든 권한을 빠르게 지울 수 있습니다.';

  @override
  String get guildSettingsRolesClearPermissions => '권한 지우기';

  @override
  String get guildSettingsRolesPermissionsSection => '권한';

  @override
  String get guildSettingsRolesSearchPermissions => '권한 검색';

  @override
  String get guildSettingsRolesDenseLayout => '간결한 레이아웃';

  @override
  String get guildSettingsRolesComfyLayout => '편안한 레이아웃';

  @override
  String get guildSettingsRolesSingleColumn => '1열';

  @override
  String get guildSettingsRolesTwoColumns => '2열';

  @override
  String get guildSettingsRolesNoPermissionsFound => '일치하는 권한이 없습니다';

  @override
  String get guildSettingsRolesHoistOrder => '호이스트 순서';

  @override
  String get guildSettingsRolesResetHoistOrder => '기본값으로 재설정';

  @override
  String get guildSettingsRolesHoistOrderHelp =>
      '역할을 드래그하여 멤버 목록에 표시되는 순서를 정하세요.';

  @override
  String get guildSettingsRolesNoHoistedRoles =>
      '따로 표시되는 역할이 없습니다. 역할에서 \"이 역할을 따로 표시\"를 켜면 여기에 나타납니다.';

  @override
  String guildSettingsRolesNeedManageRolesPermission(String permission) {
    return '이 권한을 수정하려면 \"$permission\" 권한이 필요합니다.';
  }

  @override
  String get guildSettingsRolesCannotEditHigherRole =>
      '회원님의 최고 역할과 같거나 그보다 높은 역할은 수정할 수 없습니다';

  @override
  String get guildSettingsRolesCannotGrantPermission =>
      '가지고 있지 않은 권한은 부여할 수 없습니다';

  @override
  String get guildSettingsRolesCannotRemoveOwnPermission =>
      '본인에게서 권한을 제거하게 되므로 이 권한을 삭제할 수 없습니다';

  @override
  String get guildSettingsRolesUpdatedSuccess => '역할이 업데이트되었습니다';

  @override
  String get guildSettingsRolesCreatedSuccess => '역할이 생성되었습니다';

  @override
  String get guildSettingsRolesDeletedSuccess => '역할이 삭제되었습니다';

  @override
  String get guildSettingsRolesHoistResetSuccess => '호이스트 순서가 기본값으로 재설정되었습니다';

  @override
  String get guildSettingsRolesNameRequiredTitle => '역할 이름은 필수입니다';

  @override
  String get guildSettingsRolesNameRequiredBody => '저장하기 전에 역할 이름을 지정해 주세요.';

  @override
  String get guildSettingsRolesCreateFailedTitle => '역할을 만들 수 없습니다';

  @override
  String get guildSettingsRolesUpdateFailedTitle => '역할을 업데이트할 수 없습니다';

  @override
  String get guildSettingsRolesDeleteFailedTitle => '역할을 삭제할 수 없습니다';

  @override
  String guildSettingsRolesDeleteFailedBody(String name) {
    return '\"$name\"을(를) 삭제할 수 없습니다. 다시 시도해 주세요.';
  }

  @override
  String get guildSettingsRolesResetHoistFailedTitle => '호이스트 순서를 재설정할 수 없습니다';

  @override
  String get guildSettingsRolesTryAgainInAMoment => '잠시 후에 다시 시도해 주세요.';

  @override
  String guildSettingsRolesDeleteConfirm(String name) {
    return '$name 역할을 삭제하시겠어요? 이 역할이 있는 모든 멤버는 더 이상 해당 역할을 갖지 않게 됩니다.';
  }

  @override
  String get permissionCategoryCommunityWide => '커뮤니티 전체';

  @override
  String get permissionCategoryMessagesMedia => '메시지 및 미디어';

  @override
  String get permissionCategoryModeration => '모더레이션';

  @override
  String get permissionCategoryChannelAccess => '채널 접근';

  @override
  String get permissionCategoryChannelManagement => '채널 관리';

  @override
  String get permissionCategoryAudioVideo => '오디오 및 비디오';

  @override
  String get permissionAdministrator => '관리자';

  @override
  String get permissionAdministratorDescription =>
      '모든 권한을 부여하고 채널 제한을 우회합니다. 매우 민감한 권한입니다.';

  @override
  String get permissionViewActivityLog => '활동 로그 보기';

  @override
  String get permissionViewActivityLogDescription =>
      '커뮤니티의 변경 사항과 모더레이션 작업이 기록된 활동 로그를 봅니다.';

  @override
  String get permissionManageCommunity => '커뮤니티 관리';

  @override
  String get permissionManageCommunityDescription =>
      '이름, 설명, 아이콘 등 커뮤니티 전체 설정을 수정합니다.';

  @override
  String get permissionManageRoles => '역할 관리';

  @override
  String get permissionManageRolesDescription =>
      '본인의 최고 역할보다 낮은 역할을 생성, 수정 또는 삭제합니다. 채널 권한 재정의도 수정할 수 있습니다.';

  @override
  String get permissionManageChannels => '채널 관리';

  @override
  String get permissionManageChannel => '채널 관리';

  @override
  String get permissionManageChannelDescription => '이 채널의 설정을 편집하고 이름을 변경합니다.';

  @override
  String get permissionManagePermissions => '권한 관리';

  @override
  String get permissionManagePermissionsDescription =>
      '이 채널의 역할 및 멤버 권한을 수정합니다.';

  @override
  String get permissionManageWebhooksChannelDescription =>
      '이 채널의 웹훅을 생성, 수정 또는 삭제합니다.';

  @override
  String get permissionViewChannelMembersChannelDescription =>
      '이 채널의 멤버 목록을 볼 수 있습니다.';

  @override
  String get permissionCreateInviteLinksChannelDescription =>
      '이 채널에 대한 초대 링크를 관리합니다.';

  @override
  String get permissionOverwriteDeny => '거부';

  @override
  String get permissionOverwriteInherit => '중립 (상속)';

  @override
  String get permissionOverwriteAllow => '허용';

  @override
  String get permissionOverwriteSetAllHelp =>
      '이 버튼을 사용하여 모든 권한을 빠르게 설정할 수 있습니다.';

  @override
  String get permissionManageChannelsDescription =>
      '채널 및 카테고리를 생성, 수정 또는 삭제합니다.';

  @override
  String get permissionKickMembers => '멤버 추방';

  @override
  String get permissionBanMembers => '멤버 차단';

  @override
  String get permissionCreateInviteLinks => '초대 링크 만들기';

  @override
  String get permissionChangeOwnNickname => '내 닉네임 변경';

  @override
  String get permissionChangeOwnNicknameDescription => '내 닉네임을 변경합니다.';

  @override
  String get permissionManageNicknames => '닉네임 관리';

  @override
  String get permissionManageNicknamesDescription => '다른 멤버의 닉네임을 변경할 수 있습니다.';

  @override
  String get permissionCreateEmojiStickers => '이모티콘 및 스티커 만들기';

  @override
  String get permissionCreateEmojiStickersDescription =>
      '새로운 이모티콘과 스티커를 업로드하고 직접 만든 콘텐츠를 관리하세요.';

  @override
  String get permissionManageEmojiStickers => '이모티콘 및 스티커 관리';

  @override
  String get permissionManageEmojiStickersDescription =>
      '다른 멤버가 만든 이모티콘 및 스티커를 수정하거나 삭제합니다.';

  @override
  String get permissionManageWebhooks => '웹훅 관리';

  @override
  String get permissionManageWebhooksDescription => '웹훅을 생성, 수정 또는 삭제합니다.';

  @override
  String get permissionSendMessages => '메시지 보내기';

  @override
  String get permissionSendTtsMessages => 'TTS 메시지 보내기';

  @override
  String get permissionSendTtsMessagesDescription => '음성으로 메시지 보내기';

  @override
  String get permissionManageMessages => '메시지 관리';

  @override
  String get permissionManageMessagesDescription =>
      '다른 멤버의 메시지를 삭제합니다. 고정 권한은 별도로 관리됩니다.';

  @override
  String get permissionPinMessages => '메시지 고정';

  @override
  String get permissionEmbedLinks => '링크 임베드';

  @override
  String get permissionAttachFiles => '파일 첨부';

  @override
  String get permissionMentionEveryone => '@everyone/@here 및 @역할 사용';

  @override
  String get permissionMentionEveryoneDescription =>
      '모든 사람 또는 역할을 멘션할 수 있습니다(역할 멘션이 허용되지 않은 경우에도).';

  @override
  String get permissionUseExternalEmoji => '외부 이모티콘 사용';

  @override
  String get permissionUseExternalEmojiDescription => '다른 커뮤니티의 이모티콘을 사용합니다.';

  @override
  String get permissionUseExternalStickers => '외부 스티커 사용';

  @override
  String get permissionAddReactions => '반응 추가';

  @override
  String get permissionAddReactionsDescription => '메시지에 새로운 반응을 추가합니다.';

  @override
  String get permissionBypassSlowmode => '슬로우 모드 우회';

  @override
  String get permissionBypassSlowmodeDescription => '채널별 메시지 전송 제한 무시.';

  @override
  String get permissionTimeOutMembers => '멤버 타임아웃';

  @override
  String get permissionTimeOutMembersDescription =>
      '일정 기간 동안 멤버가 메시지를 보내거나, 반응하거나, 음성 채널에 참여하지 못하게 합니다.';

  @override
  String get permissionViewChannel => '채널 보기';

  @override
  String get permissionViewChannelMembers => '채널 멤버 보기';

  @override
  String get permissionViewChannelMembersDescription =>
      '이 커뮤니티의 채널 멤버 목록을 볼 수 있습니다.';

  @override
  String get permissionConnect => '연결';

  @override
  String get permissionSpeak => '말하기';

  @override
  String get permissionStreamVideo => '비디오 스트리밍';

  @override
  String get permissionUseVoiceActivity => '음성 자동 감지 사용';

  @override
  String get permissionUseVoiceActivityDescription =>
      '이 권한이 없으면 눌러서 말하기를 사용해야 합니다.';

  @override
  String get permissionPrioritySpeaker => '우선 발언권';

  @override
  String get permissionMuteMembers => '멤버 음소거';

  @override
  String get permissionDeafenMembers => '멤버 소리 끄기';

  @override
  String get permissionMoveMembers => '멤버 이동';

  @override
  String get permissionMoveMembersDescription =>
      '접근 가능한 채널 간에 멤버를 드래그하여 이동하세요.';

  @override
  String get permissionSetVoiceRegion => '음성 지역 설정';

  @override
  String get permissionManageThreads => '스레드 관리';

  @override
  String get permissionManageThreadsDescription =>
      '스레드의 이름 변경, 보관, 잠금, 삭제와 슬로우 모드 설정을 할 수 있으며 비공개 스레드를 볼 수 있습니다.';

  @override
  String get permissionCreatePublicThreads => '공개 스레드 만들기';

  @override
  String get permissionCreatePublicThreadsDescription =>
      '채널을 볼 수 있는 모든 사람에게 보이는 스레드를 시작할 수 있습니다.';

  @override
  String get permissionCreatePrivateThreads => '비공개 스레드 만들기';

  @override
  String get permissionCreatePrivateThreadsDescription =>
      '초대받은 사람만 참여할 수 있는 스레드를 시작할 수 있습니다.';

  @override
  String get permissionSendMessagesInThreads => '스레드에서 메시지 보내기';

  @override
  String get permissionSendMessagesInThreadsDescription =>
      '스레드와 포럼 게시물에 메시지를 보낼 수 있습니다.';

  @override
  String get permissionCreatePosts => '게시물 만들기';

  @override
  String get permissionCreatePostsDescription =>
      '멤버가 이 채널에서 게시물을 만들 수 있도록 허용합니다.';

  @override
  String get permissionSendMessagesInPosts => '게시물에서 메시지 보내기';

  @override
  String get permissionSendMessagesInPostsDescription =>
      '멤버가 게시물에서 메시지를 보낼 수 있도록 허용합니다.';

  @override
  String get permissionManagePosts => '게시물 관리';

  @override
  String get permissionManagePostsDescription =>
      '멤버가 게시물의 이름을 변경하고, 닫고, 잠그고, 고정 및 삭제하고, 태그를 편집할 수 있도록 허용합니다.';

  @override
  String get threadErrorArchived => '보관된 스레드입니다.';

  @override
  String get threadErrorLocked => '잠긴 스레드입니다. 모더레이터만 게시하거나 다시 열 수 있습니다.';

  @override
  String get threadErrorAlreadyCreated => '이 메시지에 대한 스레드가 이미 있습니다.';

  @override
  String get threadErrorMaxActiveThreads => '이 커뮤니티의 활성 스레드 수가 한도에 도달했습니다.';

  @override
  String get threadErrorMaxMembers => '이 스레드의 멤버 수가 한도에 도달했습니다.';

  @override
  String get threadErrorMaxPinnedPosts => '이 포럼에서는 게시물을 하나만 고정할 수 있습니다.';

  @override
  String get threadErrorMaxForumTags => '포럼에는 태그를 최대 20개까지 만들 수 있습니다.';

  @override
  String get threadErrorTagNamesUnique => '태그 이름은 서로 달라야 합니다.';

  @override
  String get threadErrorNoTagsForEveryone =>
      '태그를 필수로 지정하려면 먼저 모두가 사용할 수 있는 태그를 추가하세요.';

  @override
  String get threadErrorTagRequired => '이 게시물에 태그를 하나 이상 선택해 주세요.';

  @override
  String get threadErrorUnknownTag => '선택한 태그 중 하나가 더 이상 존재하지 않습니다.';

  @override
  String get threadErrorInvalidNotificationSettings =>
      '스레드에 사용할 수 없는 알림 설정입니다.';

  @override
  String get threadErrorSearchIndexNotReady =>
      '게시물을 아직 색인하는 중입니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get threadErrorInvalidChannelType => '이 채널에서는 사용할 수 없는 작업입니다.';

  @override
  String get threadCreate => '스레드 만들기';

  @override
  String get threadName => '스레드 이름';

  @override
  String get threadNameRequired => '스레드 이름을 입력하세요.';

  @override
  String get threadNewThreadPlaceholder => '새 스레드';

  @override
  String get threadPrivate => '비공개 스레드';

  @override
  String get threadPrivateDescription => '초대받은 사람과 모더레이터만 이 스레드를 볼 수 있습니다.';

  @override
  String get threadStarterMessage => '메시지';

  @override
  String get threadStarterMessagePlaceholder => '대화를 시작할 메시지를 입력하세요!';

  @override
  String threadCreateCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds초 후에 다른 스레드를 시작할 수 있습니다.',
    );
    return '$_temp0';
  }

  @override
  String threadCreateFailed(String detail) {
    return '스레드를 시작할 수 없습니다: $detail';
  }

  @override
  String get threadBrowserTitle => '스레드';

  @override
  String get threadBrowserActive => '활성';

  @override
  String get threadBrowserArchived => '닫힘';

  @override
  String get threadBrowserJoined => '참여함';

  @override
  String get threadBrowserOtherActive => '다른 활성 스레드';

  @override
  String get threadBrowserPublic => '공개 스레드';

  @override
  String get threadBrowserPrivate => '비공개 스레드';

  @override
  String get threadBrowserEmpty => '스레드가 없습니다. 임시 텍스트 채널인 스레드로 대화에 집중해 보세요.';

  @override
  String get threadBrowserArchivedEmpty => '닫힌 스레드가 없습니다.';

  @override
  String get threadBrowserLoadMore => '더 불러오기';

  @override
  String get threadBrowserSearch => '스레드 검색';

  @override
  String get threadBrowserSearchEmpty => '일치하는 스레드가 없습니다';

  @override
  String get threadBrowserSearchEmptyHint => '다른 이름을 시도하거나 다른 탭을 확인해 보세요.';

  @override
  String get threadBrowserSearchFailed => '스레드를 검색할 수 없습니다. 나중에 다시 시도해 주세요.';

  @override
  String get threadBrowserSearchIndexing => '커뮤니티 검색 준비 중입니다. 곧 다시 시도합니다...';

  @override
  String threadMessageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '메시지 $count개',
    );
    return '$_temp0';
  }

  @override
  String get threadFailedToMentionSomeRoles =>
      '멘션한 역할 중 일부가 이 스레드에 추가되지 않았습니다.';

  @override
  String get threadMembers => '스레드 멤버';

  @override
  String threadMembersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '멤버 $count명',
    );
    return '$_temp0';
  }

  @override
  String get threadMembersEmpty => '아직 이 스레드에 참여한 사람이 없습니다.';

  @override
  String threadRemoveMember(String name) {
    return '스레드에서 $name님 내보내기';
  }

  @override
  String get threadJoin => '스레드 참여';

  @override
  String get threadLeave => '스레드 나가기';

  @override
  String get threadJoinNotice => '이 스레드에 참여하면 채널 목록에 표시되고 알림을 받을 수 있습니다.';

  @override
  String get threadArchivedNotice => '이 스레드는 닫혔습니다. 메시지를 보내면 다시 열립니다.';

  @override
  String get threadLockedNotice => '이 스레드는 잠겼습니다. 모더레이터만 메시지를 보낼 수 있습니다.';

  @override
  String get threadArchive => '스레드 닫기';

  @override
  String get threadUnarchive => '스레드 다시 열기';

  @override
  String get threadLock => '스레드 잠금';

  @override
  String get threadUnlock => '스레드 잠금 해제';

  @override
  String get threadDelete => '스레드 삭제';

  @override
  String threadDeleteConfirm(String threadName) {
    return '$threadName을(를) 삭제하시겠어요? 이 작업은 되돌릴 수 없습니다.';
  }

  @override
  String get threadDeleted => '스레드 삭제됨';

  @override
  String get threadMarkAsRead => '읽음으로 표시';

  @override
  String get threadMute => '스레드 알림 끄기';

  @override
  String get threadUnmute => '스레드 알림 켜기';

  @override
  String get threadMuted => '스레드 알림을 껐습니다';

  @override
  String get threadUnmuted => '스레드 알림을 켰습니다';

  @override
  String get threadNotificationSettings => '알림 설정';

  @override
  String get threadNotificationParentDefault => '채널 기본값 사용';

  @override
  String get threadCopyLink => '링크 복사';

  @override
  String get threadCopyId => '스레드 ID 복사';

  @override
  String get threadMoreOptions => '더 보기';

  @override
  String get threadSettings => '스레드 설정';

  @override
  String get threadSettingsSaved => '스레드 설정이 저장되었습니다';

  @override
  String get threadAutoArchive => '비활성 시 숨기기';

  @override
  String get threadAutoArchiveDescription =>
      '이 기간 동안 활동이 없으면 스레드가 채널 목록에 더 이상 표시되지 않습니다.';

  @override
  String get threadDefaultAutoArchive => '비활성 시 기본 숨김';

  @override
  String get threadDefaultAutoArchiveDescription =>
      '이 기간 동안 활동이 없으면 새 스레드가 채널 목록에 더 이상 표시되지 않습니다.';

  @override
  String get threadDefaultSlowmode => '기본 스레드 슬로우 모드';

  @override
  String get threadAutoArchiveOneHour => '1시간';

  @override
  String get threadAutoArchiveOneDay => '24시간';

  @override
  String get threadAutoArchiveThreeDays => '3일';

  @override
  String get threadAutoArchiveOneWeek => '1주일';

  @override
  String get threadInvitable => '누구나 초대할 수 있도록 허용';

  @override
  String get threadInvitableDescription => '이 비공개 스레드의 멤버가 다른 사람을 추가할 수 있습니다.';

  @override
  String threadStartedBy(String name) {
    return '$name님이 시작함';
  }

  @override
  String get threadStarterDeleted => '원본 메시지가 삭제되었습니다.';

  @override
  String systemThreadCreated(
    String username,
    String threadLink,
    String allThreadsLink,
  ) {
    return '$username님이 스레드를 시작했습니다: $threadLink. $allThreadsLink을(를) 확인하세요.';
  }

  @override
  String get systemThreadCreatedAllThreadsLink => '모든 스레드';

  @override
  String get systemThreadCreatedThreadFallback => '스레드';

  @override
  String systemPreviewThreadCreated(String username) {
    return '$username님이 스레드를 시작했습니다.';
  }

  @override
  String get guildSettingsEmojiEmpty => '아직 커스텀 이모지가 없습니다.';

  @override
  String get guildSettingsStickersEmpty => '아직 커스텀 스티커가 없습니다.';

  @override
  String get guildSettingsModerationVerificationTitle => '멤버 인증';

  @override
  String get guildSettingsModerationVerificationDescription =>
      '멤버가 게시하거나 커뮤니티 멤버에게 DM을 보내려면 갖춰야 할 조건을 선택하세요.';

  @override
  String get guildSettingsModerationVerificationRolesBypass =>
      '역할이 있는 멤버는 이 검사를 우회할 수 있습니다. 공개 공간의 경우, 인증 활성화를 권장합니다.';

  @override
  String get guildSettingsModerationVerificationDiscoveryNote =>
      '둘러보기에 등록된 커뮤니티는 최소한 이메일 인증이 필요합니다. 커뮤니티가 둘러보기에 등록되어 있는 동안에는 \"없음\"을 선택할 수 없습니다.';

  @override
  String get guildSettingsModerationMatureTitle => '성인 콘텐츠 및 콘텐츠 경고';

  @override
  String get guildSettingsModerationMatureSectionDescription =>
      '멤버를 위한 성인용 콘텐츠 라벨링 및 선택적 콘텐츠 경고를 구성하세요.';

  @override
  String get guildSettingsModerationMatureToggle => '성인 콘텐츠';

  @override
  String get guildSettingsModerationMatureToggleDescription =>
      '이 커뮤니티에 성인용 콘텐츠가 포함되어 있음을 표시하세요.';

  @override
  String get guildSettingsVerificationNone => '없음';

  @override
  String get guildSettingsVerificationNoneDescription => '인증이 필요하지 않습니다.';

  @override
  String get guildSettingsVerificationLow => '낮음';

  @override
  String get guildSettingsVerificationLowDescription => '인증된 이메일 주소가 필요합니다.';

  @override
  String get guildSettingsVerificationMedium => '보통';

  @override
  String get guildSettingsVerificationMediumDescription =>
      '확인된 이메일 주소와 계정 생성 후 5분 이상 경과해야 합니다.';

  @override
  String get guildSettingsVerificationHigh => '높음';

  @override
  String get guildSettingsVerificationHighDescription =>
      '보통 수준의 모든 조건에 더해, 커뮤니티에 가입한 지 10분이 지나야 합니다.';

  @override
  String get guildSettingsAuditLogDescription => '커뮤니티 전체의 모더레이터 활동을 추적합니다.';

  @override
  String get guildSettingsAuditLogEmpty => '아직 활동 로그가 없습니다';

  @override
  String get guildSettingsAuditLogEmptyDescription =>
      '모더레이션 작업 및 커뮤니티 변경 내역이 여기에 표시됩니다.';

  @override
  String get guildSettingsAuditLogFilterAllUsers => '모든 사용자';

  @override
  String get guildSettingsAuditLogFilterAllActions => '모든 작업';

  @override
  String get guildSettingsAuditLogNoReason => '이유가 제공되지 않았습니다.';

  @override
  String get guildSettingsAuditLogUnknownUser => '알 수 없는 사용자';

  @override
  String get guildSettingsAuditLogReason => '사유';

  @override
  String get guildSettingsAuditLogSomeone => '누군가';

  @override
  String get guildSettingsAuditLogSomething => '무언가';

  @override
  String get guildSettingsAuditLogUnknownEntity => '알 수 없는 엔티티';

  @override
  String get guildSettingsAuditLogNothing => '없음';

  @override
  String get guildSettingsAuditLogUnknownTarget => '알 수 없는 대상';

  @override
  String get auditLogActionGuildUpdate => '커뮤니티 업데이트됨';

  @override
  String get auditLogActionChannelCreate => '채널 생성됨';

  @override
  String get auditLogActionChannelUpdate => '채널 업데이트됨';

  @override
  String get auditLogActionChannelDelete => '채널 삭제됨';

  @override
  String get auditLogActionThreadCreate => '스레드 생성됨';

  @override
  String get auditLogActionThreadUpdate => '스레드 업데이트됨';

  @override
  String get auditLogActionThreadDelete => '스레드 삭제됨';

  @override
  String get auditLogActionChannelOverwriteCreate => '채널 권한 추가됨';

  @override
  String get auditLogActionChannelOverwriteUpdate => '채널 권한 업데이트됨';

  @override
  String get auditLogActionChannelOverwriteDelete => '채널 권한 삭제됨';

  @override
  String get auditLogActionMemberKick => '멤버 추방됨';

  @override
  String get auditLogActionMemberPrune => '멤버 정리됨';

  @override
  String get auditLogActionMemberBanAdd => '멤버 차단됨';

  @override
  String get auditLogActionMemberBanRemove => '멤버 차단 해제됨';

  @override
  String get auditLogActionMemberUpdate => '멤버 업데이트됨';

  @override
  String get auditLogActionMemberRoleUpdate => '멤버 역할 업데이트됨';

  @override
  String get auditLogActionMemberMove => '멤버 이동됨';

  @override
  String get auditLogActionMemberDisconnect => '멤버 연결 끊김';

  @override
  String get auditLogActionBotAdd => '봇 추가됨';

  @override
  String get auditLogActionRoleCreate => '역할 생성됨';

  @override
  String get auditLogActionRoleUpdate => '역할 업데이트됨';

  @override
  String get auditLogActionRoleDelete => '역할 삭제됨';

  @override
  String get auditLogActionInviteCreate => '초대 생성됨';

  @override
  String get auditLogActionInviteUpdate => '초대 업데이트됨';

  @override
  String get auditLogActionInviteDelete => '초대 삭제됨';

  @override
  String get auditLogActionWebhookCreate => '웹훅 생성됨';

  @override
  String get auditLogActionWebhookUpdate => '웹훅 업데이트됨';

  @override
  String get auditLogActionWebhookDelete => '웹훅 삭제됨';

  @override
  String get auditLogActionEmojiCreate => '이모티콘 생성됨';

  @override
  String get auditLogActionEmojiUpdate => '이모티콘 업데이트됨';

  @override
  String get auditLogActionEmojiDelete => '이모티콘 삭제됨';

  @override
  String get auditLogActionStickerCreate => '스티커 생성됨';

  @override
  String get auditLogActionStickerUpdate => '스티커 업데이트됨';

  @override
  String get auditLogActionStickerDelete => '스티커 삭제됨';

  @override
  String get auditLogActionMessageDelete => '메시지 삭제됨';

  @override
  String get auditLogActionMessageBulkDelete => '메시지 삭제됨';

  @override
  String get auditLogActionMessagePin => '메시지 고정됨';

  @override
  String get auditLogActionMessageUnpin => '메시지 고정 해제됨';

  @override
  String auditLogSummaryGuildUpdate(String actor) {
    return '$actor님이 커뮤니티 설정을 업데이트했습니다.';
  }

  @override
  String auditLogSummaryChannelCreate(String actor, String target) {
    return '$actor님이 $target 채널을 생성했습니다.';
  }

  @override
  String auditLogSummaryChannelUpdate(String actor, String target) {
    return '$actor님이 $target 채널을 업데이트했습니다.';
  }

  @override
  String auditLogSummaryChannelDelete(String actor, String target) {
    return '$actor님이 $target 채널을 삭제했습니다.';
  }

  @override
  String auditLogSummaryThreadCreate(String actor, String target) {
    return '$actor님이 $target 스레드를 시작했습니다.';
  }

  @override
  String auditLogSummaryThreadUpdate(String actor, String target) {
    return '$actor님이 $target 스레드를 업데이트했습니다.';
  }

  @override
  String auditLogSummaryThreadDelete(String actor, String target) {
    return '$actor님이 $target 스레드를 삭제했습니다.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreate(String actor, String target) {
    return '$actor님이 $target에 대한 채널 권한을 추가했습니다.';
  }

  @override
  String auditLogSummaryChannelOverwriteCreateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor님이 $channel에서 $target에 대한 채널 권한을 추가했습니다.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdate(String actor, String target) {
    return '$actor님이 $target에 대한 채널 권한을 업데이트했습니다.';
  }

  @override
  String auditLogSummaryChannelOverwriteUpdateInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor님이 $channel에서 $target에 대한 채널 권한을 업데이트했습니다.';
  }

  @override
  String auditLogSummaryChannelOverwriteDelete(String actor, String target) {
    return '$actor님이 $target에 대한 채널 권한을 삭제했습니다.';
  }

  @override
  String auditLogSummaryChannelOverwriteDeleteInChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor님이 $channel에서 $target에 대한 채널 권한을 삭제했습니다.';
  }

  @override
  String auditLogSummaryMemberKick(String actor, String target) {
    return '$actor님이 $target님을 추방했습니다.';
  }

  @override
  String auditLogSummaryMemberBanAdd(String actor, String target) {
    return '$actor님이 $target님을 차단했습니다.';
  }

  @override
  String auditLogSummaryMemberBanRemove(String actor, String target) {
    return '$actor님이 $target님의 차단을 해제했습니다.';
  }

  @override
  String auditLogSummaryMemberUpdate(String actor, String target) {
    return '$actor님이 $target님을 업데이트했습니다.';
  }

  @override
  String auditLogSummaryMemberRoleUpdate(String actor, String target) {
    return '$actor님이 $target님의 역할을 업데이트했습니다.';
  }

  @override
  String auditLogSummaryMemberPrune(String actor) {
    return '$actor님이 비활성 멤버를 정리했습니다.';
  }

  @override
  String auditLogSummaryMemberPruneDays(String actor, int days) {
    return '$actor님이 $days일 동안 비활성 멤버를 정리했습니다.';
  }

  @override
  String auditLogSummaryMemberMove(String actor, String target) {
    return '$actor님이 $target님을 다른 음성 채널로 이동했습니다.';
  }

  @override
  String auditLogSummaryMemberMoveToChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor님이 $target님을 $channel로 이동했습니다.';
  }

  @override
  String auditLogSummaryMemberDisconnect(String actor, String target) {
    return '$actor님이 $target님을 음성에서 연결 해제했습니다.';
  }

  @override
  String auditLogSummaryBotAdd(String actor, String target) {
    return '$actor님이 $target 봇을 추가했습니다.';
  }

  @override
  String auditLogSummaryRoleCreate(String actor, String target) {
    return '$actor님이 $target 역할을 생성했습니다.';
  }

  @override
  String auditLogSummaryRoleUpdate(String actor, String target) {
    return '$actor님이 $target 역할을 업데이트했습니다.';
  }

  @override
  String auditLogSummaryRoleDelete(String actor, String target) {
    return '$actor님이 $target 역할을 삭제했습니다.';
  }

  @override
  String auditLogSummaryInviteCreate(String actor, String target) {
    return '$actor님이 $target 초대를 생성했습니다.';
  }

  @override
  String auditLogSummaryInviteCreateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor님이 $channel에 대한 $target 초대를 생성했습니다.';
  }

  @override
  String auditLogSummaryInviteUpdate(String actor, String target) {
    return '$actor님이 $target 초대를 업데이트했습니다.';
  }

  @override
  String auditLogSummaryInviteUpdateForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor님이 $channel에 대한 $target 초대를 업데이트했습니다.';
  }

  @override
  String auditLogSummaryInviteDelete(String actor, String target) {
    return '$actor님이 $target 초대를 삭제했습니다.';
  }

  @override
  String auditLogSummaryInviteDeleteForChannel(
    String actor,
    String target,
    String channel,
  ) {
    return '$actor님이 $channel에 대한 $target 초대를 삭제했습니다.';
  }

  @override
  String auditLogSummaryWebhookCreate(String actor, String target) {
    return '$actor님이 $target 웹훅을 생성했습니다.';
  }

  @override
  String auditLogSummaryWebhookUpdate(String actor, String target) {
    return '$actor님이 $target 웹훅을 업데이트했습니다.';
  }

  @override
  String auditLogSummaryWebhookDelete(String actor, String target) {
    return '$actor님이 $target 웹훅을 삭제했습니다.';
  }

  @override
  String auditLogSummaryEmojiCreate(String actor, String target) {
    return '$actor님이 이모지 $target을(를) 추가했습니다.';
  }

  @override
  String auditLogSummaryEmojiUpdate(String actor, String target) {
    return '$actor님이 이모지 $target을(를) 업데이트했습니다.';
  }

  @override
  String auditLogSummaryEmojiDelete(String actor, String target) {
    return '$actor님이 이모지 $target을(를) 삭제했습니다.';
  }

  @override
  String auditLogSummaryStickerCreate(String actor, String target) {
    return '$actor님이 스티커 $target을(를) 추가했습니다.';
  }

  @override
  String auditLogSummaryStickerUpdate(String actor, String target) {
    return '$actor님이 스티커 $target을(를) 업데이트했습니다.';
  }

  @override
  String auditLogSummaryStickerDelete(String actor, String target) {
    return '$actor님이 스티커 $target을(를) 삭제했습니다.';
  }

  @override
  String auditLogSummaryMessageDelete(String actor) {
    return '$actor님이 메시지를 삭제했습니다.';
  }

  @override
  String auditLogSummaryMessageDeleteInChannel(String actor, String channel) {
    return '$actor님이 $channel에서 메시지를 삭제했습니다.';
  }

  @override
  String auditLogSummaryMessageBulkDelete(String actor) {
    return '$actor님이 여러 메시지를 삭제했습니다.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCount(String actor, int count) {
    return '$actor님이 $count개의 메시지를 삭제했습니다.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteInChannel(
    String actor,
    String channel,
  ) {
    return '$actor님이 $channel에서 여러 메시지를 삭제했습니다.';
  }

  @override
  String auditLogSummaryMessageBulkDeleteCountInChannel(
    String actor,
    int count,
    String channel,
  ) {
    return '$actor님이 $channel에서 $count개의 메시지를 삭제했습니다.';
  }

  @override
  String auditLogSummaryMessagePin(String actor) {
    return '$actor님이 메시지를 고정했습니다.';
  }

  @override
  String auditLogSummaryMessagePinInChannel(String actor, String channel) {
    return '$actor님이 $channel에서 메시지를 고정했습니다.';
  }

  @override
  String auditLogSummaryMessageUnpin(String actor) {
    return '$actor님이 메시지 고정을 해제했습니다.';
  }

  @override
  String auditLogSummaryMessageUnpinInChannel(String actor, String channel) {
    return '$actor님이 $channel에서 메시지 고정을 해제했습니다.';
  }

  @override
  String auditLogSummaryDefault(String actor, String target) {
    return '$actor님이 $target에 대해 감사 작업을 수행했습니다.';
  }

  @override
  String auditLogChangeUpdatedFromTo(
    String field,
    String oldValue,
    String newValue,
  ) {
    return '$field을(를) $oldValue에서 $newValue(으)로 업데이트했습니다.';
  }

  @override
  String auditLogChangeSetTo(String field, String newValue) {
    return '$field을(를) $newValue(으)로 설정했습니다.';
  }

  @override
  String auditLogChangeCleared(String field, String oldValue) {
    return '$field을(를) 지웠습니다 (이전 값: $oldValue).';
  }

  @override
  String auditLogChangeUpdated(String field) {
    return '$field을(를) 업데이트했습니다.';
  }

  @override
  String auditLogChangeRenamedCommunity(String name) {
    return '커뮤니티 이름을 $name(으)로 변경했습니다.';
  }

  @override
  String get auditLogChangeUpdatedCommunityIcon => '커뮤니티 아이콘을 업데이트했습니다.';

  @override
  String get auditLogChangePausedInvites => '초대를 일시 중지했습니다.';

  @override
  String get auditLogChangeResumedInvites => '초대를 재개했습니다.';

  @override
  String get auditLogChangeTurnedOnDetachedBanner => '분리된 배너를 켰습니다.';

  @override
  String get auditLogChangeTurnedOffDetachedBanner => '분리된 배너를 껐습니다.';

  @override
  String get auditLogChangeAllowedFlexibleChannelNames =>
      '유연한 텍스트 채널 이름을 허용했습니다.';

  @override
  String get auditLogChangeDisallowedFlexibleChannelNames =>
      '유연한 텍스트 채널 이름 허용을 중단했습니다.';

  @override
  String get auditLogChangeHidOwnerCrown => '커뮤니티 소유자 왕관을 숨겼습니다.';

  @override
  String get auditLogChangeShowedOwnerCrown => '커뮤니티 소유자 왕관 숨기기를 중단했습니다.';

  @override
  String get auditLogChangeAllowedEmojiCloning =>
      '다른 사용자가 이 커뮤니티의 이모티콘을 복제할 수 있도록 허용했습니다.';

  @override
  String get auditLogChangeStoppedEmojiCloning =>
      '다른 사용자가 이 커뮤니티의 이모티콘을 복제할 수 없도록 변경했습니다.';

  @override
  String get auditLogChangeAllowedStickerCloning =>
      '다른 사용자가 이 커뮤니티의 스티커를 복제할 수 있도록 허용했습니다.';

  @override
  String get auditLogChangeStoppedStickerCloning =>
      '다른 사용자가 이 커뮤니티의 스티커를 복제할 수 없도록 변경했습니다.';

  @override
  String auditLogChangeRenamedChannel(String name) {
    return '채널 이름을 $name(으)로 변경했습니다.';
  }

  @override
  String get auditLogChangeClearedTopic => '주제를 지웠습니다.';

  @override
  String auditLogChangeUpdatedTopic(String topic) {
    return '주제를 $topic(으)로 업데이트했습니다.';
  }

  @override
  String get auditLogChangeEnabledMatureContent => '성인 콘텐츠를 활성화했습니다.';

  @override
  String get auditLogChangeDisabledMatureContent => '성인 콘텐츠를 비활성화했습니다.';

  @override
  String auditLogChangeSetNickname(String nickname) {
    return '닉네임을 $nickname(으)로 설정했습니다.';
  }

  @override
  String auditLogChangeRemovedNickname(String nickname) {
    return '$nickname 닉네임을 삭제했습니다.';
  }

  @override
  String get auditLogChangeMutedMember => '멤버를 음소거했습니다.';

  @override
  String get auditLogChangeUnmutedMember => '멤버 음소거를 해제했습니다.';

  @override
  String get auditLogChangeDeafenedMember => '멤버의 소리를 차단했습니다.';

  @override
  String get auditLogChangeUndeafenedMember => '멤버의 소리 차단을 해제했습니다.';

  @override
  String auditLogChangeAddedRoles(String roles) {
    return '$roles을(를) 추가했습니다.';
  }

  @override
  String auditLogChangeRemovedRoles(String roles) {
    return '$roles을(를) 삭제했습니다.';
  }

  @override
  String auditLogChangeRoleEmojiSet(String emoji) {
    return '역할 아이콘을 $emoji(으)로 설정했습니다';
  }

  @override
  String auditLogChangeRoleEmojiChanged(String oldEmoji, String newEmoji) {
    return '역할 아이콘을 $oldEmoji에서 $newEmoji(으)로 변경했습니다';
  }

  @override
  String get auditLogChangeRoleEmojiRemoved => '역할 아이콘을 삭제했습니다';

  @override
  String get auditLogChangeRoleIconSet => '커스텀 역할 아이콘을 설정했습니다';

  @override
  String get auditLogChangeRoleIconChanged => '커스텀 역할 아이콘을 변경했습니다';

  @override
  String get auditLogChangeRoleIconRemoved => '커스텀 역할 아이콘을 삭제했습니다';

  @override
  String auditLogOptionChannel(String value) {
    return '채널: $value.';
  }

  @override
  String auditLogOptionMessage(String value) {
    return '메시지: $value.';
  }

  @override
  String auditLogOptionInvitedBy(String value) {
    return '$value님이 초대했습니다.';
  }

  @override
  String auditLogOptionDeletedMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '메시지 $count개를 삭제했습니다.',
      one: '메시지 1개를 삭제했습니다.',
    );
    return '$_temp0';
  }

  @override
  String auditLogOptionRemovedMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '멤버 $count명을 추방했습니다.',
      one: '멤버 1명을 추방했습니다.',
    );
    return '$_temp0';
  }

  @override
  String get auditLogOptionInviteNeverExpires => '이 초대는 만료되지 않습니다.';

  @override
  String get auditLogOptionTemporaryMembership => '임시 멤버십을 부여합니다.';

  @override
  String get auditLogOptionPermanentMembership => '영구 멤버십을 부여합니다.';

  @override
  String get guildSettingsWebhooksDescription => '커뮤니티에 설정된 모든 웹훅을 확인하고 관리합니다.';

  @override
  String get guildSettingsWebhooksEmpty => '웹훅 없음';

  @override
  String guildSettingsWebhooksEmptyDescription(String channelSettingsPath) {
    return '이 커뮤니티에는 아직 웹훅이 없습니다. 웹훅을 만들려면 $channelSettingsPath로 이동하세요.';
  }

  @override
  String guildSettingsWebhooksPermissionRequired(String permission) {
    return '커뮤니티의 웹훅을 보거나 수정하려면 \"$permission\" 권한이 필요합니다.';
  }

  @override
  String get guildSettingsWebhooksLoadFailedTitle => '웹훅을 불러오지 못했습니다';

  @override
  String get guildSettingsWebhooksLoadFailedDescription =>
      '웹훅을 불러오는 중 오류가 발생했습니다. 다시 시도해 주세요.';

  @override
  String get guildSettingsWebhooksUpdated => '웹훅 업데이트됨';

  @override
  String get guildSettingsWebhooksUpdateFailed => '웹훅 업데이트 실패';

  @override
  String get guildSettingsUnknownChannel => '알 수 없는 채널';

  @override
  String get guildSettingsCopiedUrl => 'URL이 클립보드에 복사되었습니다';

  @override
  String get guildSettingsDiscoveryDescription =>
      '다른 사람들이 찾아서 참여할 수 있도록 커뮤니티를 둘러보기에 등록하세요.';

  @override
  String get guildSettingsDiscoveryNotEnoughMembersTitle => '멤버 부족';

  @override
  String guildSettingsDiscoveryNotEligible(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count명',
      one: '$count명',
    );
    return '커뮤니티를 둘러보기에 등록하려면 멤버가 최소 $_temp0 필요합니다.';
  }

  @override
  String get guildSettingsDiscoveryStatusLabel => '상태:';

  @override
  String get guildSettingsDiscoveryStatusPending => '대기 중';

  @override
  String get guildSettingsDiscoveryStatusApproved => '승인됨';

  @override
  String get guildSettingsDiscoveryStatusRejected => '거부됨';

  @override
  String get guildSettingsDiscoveryStatusRemoved => '제외됨';

  @override
  String guildSettingsDiscoveryReason(String reason) {
    return '사유: $reason';
  }

  @override
  String get guildSettingsDiscoveryApprovedInfo =>
      '커뮤니티가 둘러보기에 등록되어 있습니다. 아래에서 등록 정보를 업데이트하거나 등록을 철회해 삭제할 수 있습니다.';

  @override
  String get guildSettingsDiscoveryPendingInfo =>
      '신청이 검토 대기 중입니다. 등록 정보를 업데이트하거나 신청을 철회할 수 있습니다.';

  @override
  String get guildSettingsDiscoveryCategory => '카테고리';

  @override
  String get guildSettingsDiscoveryCategoryHelp =>
      '커뮤니티를 가장 잘 나타내는 카테고리를 선택하세요. 언제든지 변경할 수 있습니다.';

  @override
  String get guildSettingsDiscoveryPrimaryLanguage => '기본 언어';

  @override
  String get guildSettingsDiscoveryPrimaryLanguageHelp =>
      '커뮤니티 멤버 대부분이 사용하는 언어입니다. 둘러보기에서 결과를 필터링하는 데 사용됩니다.';

  @override
  String get guildSettingsDiscoveryDescriptionField => '설명';

  @override
  String get guildSettingsDiscoveryDescriptionPlaceholder => '커뮤니티에 대해 설명해 주세요';

  @override
  String get guildSettingsDiscoveryDescriptionRequired => '설명이 필요합니다.';

  @override
  String guildSettingsDiscoveryDescriptionMinLength(int minLength) {
    return '설명은 최소 $minLength자여야 합니다.';
  }

  @override
  String guildSettingsDiscoveryDescriptionMaxLength(int maxLength) {
    return '설명은 최대 $maxLength자까지 가능합니다.';
  }

  @override
  String get guildSettingsDiscoveryTags => '맞춤 태그';

  @override
  String guildSettingsDiscoveryTagsHelp(int maxTags) {
    return '최대 $maxTags개의 태그로 커뮤니티를 더 쉽게 찾을 수 있습니다. 사람들이 둘러보기에서 검색하면 태그가 표시됩니다.';
  }

  @override
  String get guildSettingsDiscoveryTagsHint => '태그를 추가하고 Enter를 누르세요';

  @override
  String get guildSettingsDiscoveryAddTag => '추가';

  @override
  String guildSettingsDiscoveryRemoveTag(String tag) {
    return '태그 $tag 삭제';
  }

  @override
  String get guildSettingsDiscoveryTagErrorTitle => '태그를 추가할 수 없습니다';

  @override
  String guildSettingsDiscoveryTagRequirements(int maxLength) {
    return '태그는 2자에서 $maxLength자 사이의 영숫자여야 합니다.';
  }

  @override
  String guildSettingsDiscoveryTagLimit(int maxTags) {
    return '태그는 최대 $maxTags개까지 추가할 수 있습니다.';
  }

  @override
  String get guildSettingsDiscoveryApply => '적용';

  @override
  String get guildSettingsDiscoverySave => '저장';

  @override
  String get guildSettingsDiscoveryWithdraw => '신청 철회';

  @override
  String get guildSettingsDiscoveryApplicationSent => '둘러보기 등록 신청 완료';

  @override
  String get guildSettingsDiscoveryListingUpdated => '둘러보기 등록 정보 업데이트됨';

  @override
  String get guildSettingsDiscoveryApplicationWithdrawn => '둘러보기 등록 신청 철회됨';

  @override
  String get guildSettingsDiscoveryWithdrawErrorTitle => '신청을 철회할 수 없습니다';

  @override
  String get guildSettingsDiscoveryWithdrawErrorDescription =>
      '잠시 후에 다시 시도해 주세요.';

  @override
  String get guildSettingsMembersSearchHint => '사용자 이름 또는 ID로 검색';

  @override
  String guildSettingsMembersResultsTitle(int count) {
    return '$count명의 멤버';
  }

  @override
  String get guildMembersRecentTitle => '최근 멤버';

  @override
  String guildMembersShowingCount(int displayedCount, int totalCount) {
    return '총 $totalCount명 중 $displayedCount명 표시';
  }

  @override
  String get guildMembersSort => '정렬';

  @override
  String get guildSettingsMembersSortNewest => '최신순';

  @override
  String get guildMembersSortOldest => '오래된 순';

  @override
  String get guildMembersColumnName => '이름';

  @override
  String get guildMembersColumnMemberSince => '멤버 가입일';

  @override
  String guildMembersColumnJoinedProduct(String productName) {
    return '$productName 가입일';
  }

  @override
  String get guildMembersColumnJoinMethod => '참여 방법';

  @override
  String get guildMembersColumnRoles => '역할';

  @override
  String get guildMembersFilterMemberSince => '멤버 가입일로 필터링';

  @override
  String get guildMembersFilterJoinedProduct => '계정 생성일로 필터링';

  @override
  String get guildMembersFilterJoinMethod => '가입 방식별 필터링';

  @override
  String get guildMembersFilterRoles => '역할로 필터링';

  @override
  String get guildMembersFilterAll => '전체';

  @override
  String get guildMembersFilterPast1Hour => '지난 1시간';

  @override
  String get guildMembersFilterPast24Hours => '지난 24시간';

  @override
  String get guildMembersFilterPast7Days => '지난 7일';

  @override
  String get guildMembersFilterPast2Weeks => '지난 2주';

  @override
  String get guildMembersFilterPast3Weeks => '지난 3주';

  @override
  String get guildMembersFilterPast4Weeks => '지난 4주';

  @override
  String get guildMembersFilterPast3Months => '지난 3개월';

  @override
  String get guildMembersFilterCustomRange => '범위 지정...';

  @override
  String get guildMembersDateRangeTitle => '날짜 범위 직접 지정';

  @override
  String get guildMembersDateAfter => '날짜 이후';

  @override
  String get guildMembersDateBefore => '날짜 이전';

  @override
  String get guildMembersClearAll => '모두 지우기';

  @override
  String get guildMembersRowsPerPage => '페이지당 행 수';

  @override
  String get guildMembersEmptySearch => '일치하는 검색 결과가 없습니다.';

  @override
  String get guildMembersLoadError => '멤버를 불러오는 중 문제가 발생했습니다. 나중에 다시 시도해 주세요.';

  @override
  String get guildMembersIndexing => '멤버 색인 중…';

  @override
  String get guildMembersJoinSourceCreator => '커뮤니티 개설자';

  @override
  String get guildMembersJoinSourceInvite => '초대하기';

  @override
  String guildMembersJoinSourceInviteCode(String code) {
    return '초대 ($code)';
  }

  @override
  String guildMembersJoinSourceInvitedBy(String name) {
    return '$name님이 초대했습니다.';
  }

  @override
  String get guildMembersJoinSourceVanityUrl => '맞춤 URL';

  @override
  String get guildMembersJoinSourceBotInvite => '봇 초대';

  @override
  String get guildMembersJoinSourcePlatformAdmin => '플랫폼 관리자';

  @override
  String get guildMembersJoinSourceDiscovery => '둘러보기';

  @override
  String get guildMembersJoinMethodUnknown => '알 수 없음';

  @override
  String get guildMembersCommunityOwner => '커뮤니티 소유자';

  @override
  String get guildMembersViewAllRoles => '모든 역할 보기';

  @override
  String get guildMembersJoinedJustNow => '방금';

  @override
  String guildMembersJoinedMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count분 전',
      one: '1분 전',
    );
    return '$_temp0';
  }

  @override
  String guildMembersJoinedHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count시간 전',
      one: '1시간 전',
    );
    return '$_temp0';
  }

  @override
  String get guildMembersChannelListLabel => '멤버';

  @override
  String get guildSettingsInvitesTitle => '초대';

  @override
  String get guildSettingsInvitesDescription =>
      '이 커뮤니티의 모든 초대를 확인하세요. 새 초대를 만들려면 채널로 이동하여 초대 버튼을 사용하세요.';

  @override
  String get guildSettingsInvitesEmpty => '초대 링크 없음';

  @override
  String get guildSettingsInvitesEmptyDescription =>
      '이 커뮤니티에는 아직 초대 링크가 없습니다. 채널로 이동해 초대를 만들어 사람들을 초대해 보세요.';

  @override
  String get guildSettingsInvitesLoadFailedTitle => '초대 불러오기 실패';

  @override
  String get guildSettingsInvitesLoadFailedDescription =>
      '초대를 불러오는 중 오류가 발생했습니다. 다시 시도해 주세요.';

  @override
  String get guildSettingsInvitesTryAgain => '다시 시도';

  @override
  String get guildSettingsInvitesShowCreatedDate => '만료일 대신 생성일 표시';

  @override
  String get guildSettingsInvitesPauseInvites => '초대 일시 중지';

  @override
  String get guildSettingsInvitesEnableInvites => '초대 활성화';

  @override
  String get guildSettingsInvitesPauseForCommunityTitle => '이 커뮤니티의 초대 일시 중지';

  @override
  String get guildSettingsInvitesEnableForCommunityTitle => '이 커뮤니티의 초대 활성화';

  @override
  String get guildSettingsInvitesPauseConfirmDescription =>
      '초대를 일시 중지할까요? 다시 사용 설정할 때까지 새 사용자는 초대 링크로 참여할 수 없습니다. 기존 멤버는 영향을 받지 않습니다.';

  @override
  String get guildSettingsInvitesEnableConfirmDescription =>
      '초대 기능을 다시 사용하시겠어요? 다른 사용자가 초대 링크를 통해 이 커뮤니티에 다시 참여할 수 있습니다.';

  @override
  String get guildSettingsInvitesPause => '일시 정지';

  @override
  String get guildSettingsInvitesPausedForCommunity =>
      '이 커뮤니티의 초대 기능이 일시 중지되었습니다.';

  @override
  String guildSettingsInvitesPausedBecauseRaid(String productName) {
    return '$productName에서 잠재적인 레이드를 감지하여 초대 기능이 일시 중지되었습니다. 지금은 새 사용자가 참여할 수 없습니다.';
  }

  @override
  String get guildSettingsInvitesLabelInviter => '초대자:';

  @override
  String get guildSettingsInvitesLabelChannel => '채널:';

  @override
  String get guildSettingsInvitesLabelCode => '코드:';

  @override
  String get guildSettingsInvitesLabelUses => '사용 횟수:';

  @override
  String get guildSettingsInvitesLabelCreated => '생성됨:';

  @override
  String get guildSettingsInvitesLabelExpires => '만료:';

  @override
  String get guildSettingsInvitesUnknown => '알 수 없음';

  @override
  String get guildSettingsInvitesNoCategory => '카테고리 없음';

  @override
  String get guildSettingsInvitesExpired => '만료됨';

  @override
  String get guildSettingsInvitesNever => '안 함';

  @override
  String get guildSettingsInvitesCopyLink => '초대 링크 복사';

  @override
  String get guildSettingsInvitesRevoke => '초대 취소';

  @override
  String get guildSettingsInvitesRevokeFailedTitle => '초대를 취소할 수 없습니다';

  @override
  String get guildSettingsInvitesRevokeFailedDescription =>
      '링크가 여전히 유효할 수 있습니다. 잠시 후에 다시 시도해 주세요.';

  @override
  String get guildSettingsBansDescription => '차단된 사용자를 확인하고 관리합니다.';

  @override
  String get guildSettingsBansSearchHint => '차단된 사용자 검색';

  @override
  String get guildSettingsBansEmpty => '차단된 사용자가 없습니다.';

  @override
  String get guildSettingsBanExpiresLabel => '만료';

  @override
  String get guildSettingsBansNoSearchResults => '검색 결과와 일치하는 차단 내역이 없습니다.';

  @override
  String get guildSettingsBanDetailsTitle => '차단 상세정보';

  @override
  String get guildSettingsBanViewDetails => '자세히 보기';

  @override
  String get guildSettingsBannedOn => '차단일';

  @override
  String get guildSettingsBannedBy => '차단한 사람';

  @override
  String get guildSettingsRevokeBanTitle => '차단 해제';

  @override
  String guildSettingsRevokeBanDescription(String displayName) {
    return '$displayName님의 차단을 해제하시겠습니까? 커뮤니티에 다시 참여할 수 있게 됩니다.';
  }

  @override
  String guildSettingsRevokeBanSuccess(String displayName) {
    return '$displayName님의 차단을 해제했습니다.';
  }

  @override
  String get guildSettingsCommunitySettings => '커뮤니티 설정';

  @override
  String get guildSettingsDeleteCommunity => '커뮤니티 삭제';

  @override
  String get guildSettingsDeleteCommunityConfirm =>
      '정말 이 커뮤니티를 삭제하시겠어요? 이 작업은 되돌릴 수 없으며, 모든 채널, 메시지, 설정이 영구적으로 삭제됩니다.';

  @override
  String get guildSettingsCommunityDeleted => '커뮤니티 삭제됨';

  @override
  String get guildSettingsDeleteCommunityFailed => '이 커뮤니티를 삭제할 수 없습니다';

  @override
  String get guildSettingsCategoryExpressions => '표현';

  @override
  String get guildSettingsCategoryCommunity => '커뮤니티';

  @override
  String get guildSettingsCategoryIntegrations => '연동';

  @override
  String get guildSettingsCategoryPeople => '사람';

  @override
  String get guildSettingsOverviewBrandingTitle => '브랜딩';

  @override
  String get guildSettingsOverviewBrandingDescription =>
      '아이콘, 이름, 배너 및 초대 배경 업데이트';

  @override
  String get guildSettingsOverviewBannerUpload => '배너 업로드';

  @override
  String get guildSettingsOverviewIdleTitle => '자리 비움 설정';

  @override
  String get guildSettingsOverviewIdleDescription => 'AFK 채널 및 시간 초과 구성';

  @override
  String get guildSettingsOverviewSystemTitle => '시스템 및 환영';

  @override
  String get guildSettingsOverviewSystemDescription => '시스템 및 환영 메시지 대상 선택';

  @override
  String get guildSettingsOverviewNotificationsTitle => '기본 알림';

  @override
  String get guildSettingsOverviewNotificationsLargeGuild =>
      '250명이 넘는 커뮤니티는 \"멘션만\" 설정으로 자동 전환됩니다. 원래 설정은 그대로 유지되며, 멤버 수가 250명 미만으로 줄어들면 복원됩니다.';

  @override
  String get guildSettingsOverviewFlexibleNames => '텍스트 채널 이름 자유롭게 설정 허용';

  @override
  String get guildSettingsOverviewHideOwnerCrown => '커뮤니티 소유자 크라운 숨기기';

  @override
  String get guildSettingsOverviewDetachedBanner => '분리형 배너';

  @override
  String get guildSettingsOverviewDetachedBannerHint =>
      '커뮤니티 헤더 아래에 배너가 별도의 섹션으로 표시됩니다.';

  @override
  String get guildSettingsOverviewUploadIcon => '아이콘 업로드';

  @override
  String get guildSettingsOverviewRemoveImage => '제거';

  @override
  String get guildSettingsOverviewSplashTitle => '초대 배경';

  @override
  String get guildSettingsOverviewEmbedSplashTitle => '채팅 임베드 배경';

  @override
  String get guildSettingsOverviewUploadBackground => '배경 업로드';

  @override
  String get guildSettingsOverviewNoCommunityBanner => '커뮤니티 배너 없음';

  @override
  String get guildSettingsOverviewNoInviteBackground => '초대 배경 없음';

  @override
  String get guildSettingsOverviewInvitePreviewTitle => '미리보기';

  @override
  String get guildSettingsOverviewInvitePreviewHint =>
      '초대가 방문자에게 어떻게 보이는지 확인하세요.';

  @override
  String get guildSettingsOverviewTextChannelNamesTitle => '텍스트 채널 이름';

  @override
  String get guildSettingsOverviewOwnerCrownTitle => '커뮤니티 소유자 왕관';

  @override
  String get guildSettingsOverviewOwnerCrownDescription =>
      '커뮤니티 소유자 옆에 왕관 아이콘이 표시되는지 여부를 구성합니다.';

  @override
  String get guildSettingsSplashCardAlignment => '카드 정렬';

  @override
  String get guildSettingsSplashAlignmentCenter => '가운데';

  @override
  String get guildSettingsSplashAlignmentLeft => '왼쪽';

  @override
  String get guildSettingsSplashAlignmentRight => '오른쪽';

  @override
  String get guildSettingsSplashAlignmentHint => '넓은 화면에서만 적용됩니다.';

  @override
  String get permissionReadMessageHistory => '메시지 기록 읽기';

  @override
  String guildSettingsOverviewMessageHistoryTitle(String permission) {
    return '\"$permission\" 권한이 없는 사용자가 볼 수 있는 내용 변경';
  }

  @override
  String guildSettingsOverviewMessageHistoryDescription(String permission) {
    return '$permission 권한이 없는 멤버의 경우 메시지 기록 임계값 날짜를 설정하려면 전용 모달을 사용하세요.';
  }

  @override
  String get guildSettingsOverviewMessageHistoryOpen => '메시지 기록 기준일 설정 열기';

  @override
  String get guildSettingsMessageHistoryThresholdTitle => '메시지 기록 공개 시점';

  @override
  String get guildSettingsMessageHistoryThresholdEnable => '메시지 기록 보관 기간 사용';

  @override
  String get guildSettingsMessageHistoryThresholdDate => '기준일';

  @override
  String get guildSettingsMessageHistoryThresholdDateHint =>
      '메시지 기록 읽기 권한이 없는 멤버는 이 날짜 이후에 보낸 메시지를 볼 수 있습니다.';

  @override
  String get guildSettingsMessageHistoryThresholdUpdated =>
      '메시지 기록 공개 시점이 업데이트되었습니다';

  @override
  String get guildSettingsOverviewFlexibleNamesHint =>
      '텍스트 채널 이름에 대문자와 공백을 허용합니다. 이 설정을 끄면 이름이 하이픈과 밑줄이 있는 소문자로 제한됩니다.';

  @override
  String get guildSettingsOverviewHideOwnerCrownHint =>
      '모든 표면에서 커뮤니티 소유자 옆의 왕관 아이콘을 숨깁니다.';

  @override
  String get guildSettingsAnimatedIconRequiresFeature =>
      '애니메이션 아이콘에는 애니메이션 아이콘 커뮤니티 기능이 필요합니다.';

  @override
  String get guildSettingsAnimatedBannerRequiresFeature =>
      '애니메이션 배너에는 애니메이션 배너 커뮤니티 기능이 필요합니다.';

  @override
  String get guildSettingsAfkChannel => '자리 비움/대기 채널';

  @override
  String get guildSettingsAfkChannelHint => 'AFK 상태일 때 멤버를 이 채널로 이동합니다.';

  @override
  String get guildSettingsNoAfkChannel => 'AFK 채널 없음';

  @override
  String get guildSettingsAfkTimeout => '자리 비움 시간 제한';

  @override
  String get guildSettingsAfkTimeout1Min => '1분';

  @override
  String get guildSettingsAfkTimeout5Min => '5분';

  @override
  String get guildSettingsAfkTimeout15Min => '15분';

  @override
  String get guildSettingsAfkTimeout30Min => '30분';

  @override
  String get guildSettingsAfkTimeout1Hour => '1시간';

  @override
  String guildSettingsAfkTimeoutSeconds(int seconds) {
    return '$seconds초';
  }

  @override
  String get guildSettingsSystemChannel => '대상 채널';

  @override
  String get guildSettingsSystemChannelHint => '환영 및 시스템 메시지가 여기에 표시됩니다.';

  @override
  String get guildSettingsNoSystemChannel => '시스템 채널 없음';

  @override
  String get guildSettingsHideJoinMessages => '참여 메시지 숨기기';

  @override
  String get guildSettingsHideJoinMessagesHint => '가입 메시지를 대상 채널에서 숨깁니다.';

  @override
  String get guildSettingsDefaultNotifications => '기본 알림 설정';

  @override
  String get guildSettingsNotificationsAll => '모든 메시지';

  @override
  String get guildSettingsNotificationsAllDescription => '모든 메시지에 대해 알림 받기';

  @override
  String get guildSettingsNotificationsMentions => '멘션만';

  @override
  String get guildSettingsNotificationsMentionsDescription => '멘션에 대해서만 알림 받기';

  @override
  String get guildSettingsOverviewSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. 최대 10MB. 최소: 960×540px (16:9)';

  @override
  String get guildSettingsOverviewEmbedSplashUploadHint =>
      'JPEG, PNG, WebP, AVIF. 최대 10MB. 최소: 960×540px (16:9). 채팅의 초대 임베드에 표시됩니다.';

  @override
  String get guildSettingsModerationContentFilterTitle => '콘텐츠 필터링';

  @override
  String get guildSettingsModerationContentFilterDescription =>
      '성인용으로 표시되지 않은 채널에서 노골적인 콘텐츠가 포함된 메시지를 자동으로 검사합니다.';

  @override
  String get guildSettingsModerationContentFilterDiscoveryNote =>
      '둘러보기에 등록된 커뮤니티는 모든 멤버의 메시지를 스캔해야 합니다. 커뮤니티가 둘러보기에 등록되어 있는 동안에는 이 설정을 변경할 수 없습니다.';

  @override
  String get guildSettingsContentFilterOff => '꺼짐';

  @override
  String get guildSettingsContentFilterOffDescription => '커뮤니티가 자율적으로 운영되도록 허용';

  @override
  String get guildSettingsContentFilterNoRole => '역할 없는 멤버 필터링';

  @override
  String get guildSettingsContentFilterNoRoleDescription => '대부분의 커뮤니티에 권장';

  @override
  String get guildSettingsContentFilterAll => '모두 필터링';

  @override
  String get guildSettingsContentFilterAllDescription =>
      '가족 친화적인 공간을 위한 최고의 보호';

  @override
  String get guildSettingsContentWarningToggle => '콘텐츠 경고 표시';

  @override
  String get guildSettingsContentWarningToggleDescription =>
      '모든 채널에 들어가기 전에 동의 프롬프트를 전환합니다.';

  @override
  String get guildSettingsContentWarningText => '맞춤 경고 문구';

  @override
  String get guildSettingsContentWarningTextPlaceholder =>
      '민감한 콘텐츠가 포함되어 있습니다.';

  @override
  String get guildSettingsModeration2faTitle => '2단계 인증 필수';

  @override
  String get guildSettingsModeration2faDescription =>
      '밴, 추방, 타임아웃 또는 메시지 삭제 전에 관리자에게 2단계 인증을 요구합니다.';

  @override
  String get guildSettingsModeration2faSwitchLabel => '모더레이션 작업에 2단계 인증 필수';

  @override
  String get guildSettingsModeration2faEnableFirstTooltip =>
      '이 설정을 변경하려면 계정에 2단계 인증을 사용 설정하세요';

  @override
  String get guildSettingsEmojiSearchHint => '이모티콘 검색';

  @override
  String get guildSettingsEmojiUploadTitle => '이모티콘 업로드';

  @override
  String get guildSettingsEmojiSlotsTitle => '이모티콘 슬롯';

  @override
  String get guildSettingsEmojiDropZone => '이모티콘 파일을 여기로 드래그 앤 드롭하세요';

  @override
  String get guildSettingsEmojiLoadFailed =>
      '이모티콘을 불러오지 못했습니다. 나중에 다시 시도해 주세요.';

  @override
  String get guildSettingsEmojiSearchEmpty => '검색 결과와 일치하는 이모티콘이 없습니다.';

  @override
  String get guildSettingsEmojiSlotsFull =>
      '이모티콘 최대 개수에 도달했습니다. 공간을 확보하려면 기존 이모티콘을 일부 삭제하세요.';

  @override
  String guildSettingsEmojiUploadRequirements(String maxSize) {
    return '이모티콘 이름은 2자 이상이어야 하며 문자, 숫자, 밑줄을 사용할 수 있습니다. 이모티콘 크기는 $maxSize 이하여야 합니다. 정지 이미지는 자동으로 128x128픽셀로 조정되고 압축됩니다. 애니메이션 이모티콘과 SVG는 업로드 전에 이미 제한을 충족해야 합니다.';
  }

  @override
  String get guildSettingsEmojiSomeFailedTitle => '일부 이모티콘을 추가할 수 없습니다';

  @override
  String get guildSettingsEmojiRenameTitle => '이모티콘 이름 변경';

  @override
  String get guildSettingsEmojiRenameHint => '2~32자, 문자, 숫자, 밑줄.';

  @override
  String get guildSettingsEmojiColumnName => '이름';

  @override
  String get guildSettingsEmojiColumnUploader => '업로드한 사람';

  @override
  String get guildSettingsEmojiDeleteTitle => '이모티콘 삭제';

  @override
  String guildSettingsEmojiDeleteBody(String name) {
    return ':$name: 삭제하시겠어요? 실행 취소할 수 없습니다.';
  }

  @override
  String get guildSettingsEmojiPurgeLabel => '이 이모티콘을 저장소 및 CDN에서 삭제';

  @override
  String get guildSettingsEmojiNameTooShort => '이모티콘 이름은 2자 이상이어야 합니다';

  @override
  String get guildSettingsEmojiNameTooLong => '이모티콘 이름은 32자 이하여야 합니다';

  @override
  String get guildSettingsEmojiInvalidNameTitle => '이모티콘 이름이 유효하지 않습니다';

  @override
  String get guildSettingsEmojiRenameFailedTitle => '이 이모티콘의 이름을 변경할 수 없습니다';

  @override
  String get guildSettingsEmojiDeleteFailedTitle => '이 이모티콘을 삭제할 수 없습니다';

  @override
  String get guildSettingsCloneEmojiTitle => '다른 사람이 내 이모티콘을 복제하도록 허용';

  @override
  String get guildSettingsCloneEmojiDescription =>
      '활성화하면 다른 커뮤니티 멤버가 인앱 원클릭 \"복제\" 단축키를 사용하여 내 맞춤 이모티콘을 복제할 수 있습니다. 이 기능은 다른 멤버가 이미지를 저장하여 직접 업로드하는 것을 막지는 않습니다.';

  @override
  String get guildSettingsCloneStickerTitle => '다른 사람이 내 스티커를 복제하도록 허용';

  @override
  String get guildSettingsCloneStickerDescription =>
      '활성화하면 다른 커뮤니티 회원들이 인앱 원클릭 \"복제\" 단축키를 사용하여 회원님의 맞춤 스티커를 복제할 수 있습니다. 이는 다른 회원들이 이미지를 저장하여 직접 업로드하는 것을 막지는 않습니다.';

  @override
  String guildSettingsClonePermissionHint(String permission) {
    return '이 설정은 \"$permission\" 권한이 있는 멤버만 변경할 수 있습니다.';
  }

  @override
  String get guildSettingsCloneEmojiUpdateFailed => '이모티콘 복제 설정을 업데이트할 수 없습니다';

  @override
  String get guildSettingsCloneStickerUpdateFailed => '스티커 복제 설정을 업데이트할 수 없습니다';

  @override
  String guildSettingsNonAnimatedEmoji(int count) {
    return '일반 이모지 ($count)';
  }

  @override
  String guildSettingsAnimatedEmoji(int count) {
    return '움직이는 이모지 ($count)';
  }

  @override
  String get guildSettingsStickersSearchHint => '스티커 검색';

  @override
  String get guildSettingsStickerSlotsTitle => '스티커 슬롯';

  @override
  String get guildSettingsStickerUploadTitle => '스티커 업로드';

  @override
  String get guildSettingsStickerDropZone =>
      '스티커 파일을 여기로 드래그 앤 드롭하세요(한 번에 하나씩)';

  @override
  String get guildSettingsStickerDensity => '스티커 밀도';

  @override
  String get guildSettingsStickerDensityCozy => '아늑하게';

  @override
  String get guildSettingsStickerDensityCompact => '간략히 보기';

  @override
  String get guildSettingsStickersLoadFailedTitle => '스티커 불러오기 실패';

  @override
  String get guildSettingsStickersLoadFailedBody =>
      '스티커를 불러오는 중 오류가 발생했습니다. 다시 시도해 주세요.';

  @override
  String get guildSettingsStickersSearchEmpty => '검색 결과와 일치하는 스티커가 없습니다.';

  @override
  String get guildSettingsStickerSlotsFull =>
      '스티커 최대 개수에 도달했습니다. 공간을 확보하려면 기존 스티커를 일부 삭제하세요.';

  @override
  String guildSettingsStickerUploadRequirements(String maxSize) {
    return '스티커는 320x320픽셀로 저장되며 $maxSize 이하여야 합니다. 정지된 이미지는 자동으로 크기가 조정되고 압축됩니다. 애니메이션 스티커와 SVG는 제한 내에 있어야 합니다.';
  }

  @override
  String get guildSettingsStickerAddTitle => '스티커 추가';

  @override
  String get guildSettingsStickerEditTitle => '스티커 편집';

  @override
  String get guildSettingsStickerNameLabel => '이름';

  @override
  String get guildSettingsStickerNameHint => '내 멋진 스티커';

  @override
  String get guildSettingsStickerDescriptionLabel => '설명';

  @override
  String get guildSettingsStickerDescriptionHint => '스티커를 설명해 주세요';

  @override
  String guildSettingsStickerTagsLabel(int count, int limit) {
    return '태그 ($count/$limit)';
  }

  @override
  String get guildSettingsStickerTagHint => '태그 추가';

  @override
  String get guildSettingsStickerTagAdd => '추가';

  @override
  String get guildSettingsStickerNameRequired => '이름을 입력해 주세요';

  @override
  String get guildSettingsStickerNameTooShort => '이름은 2자 이상이어야 합니다';

  @override
  String get guildSettingsStickerNameTooLong => '이름은 30자 이하여야 합니다';

  @override
  String get guildSettingsStickerDescriptionTooLong => '설명은 500자 이하여야 합니다';

  @override
  String get guildSettingsStickerCreateFailedTitle => '스티커를 만들 수 없습니다';

  @override
  String get guildSettingsStickerDeleteTitle => '스티커 삭제';

  @override
  String guildSettingsStickerDeleteBody(String name) {
    return '\"$name\"을(를) 삭제하시겠어요? 실행 취소할 수 없습니다.';
  }

  @override
  String get guildSettingsStickerPurgeLabel => '이 스티커를 저장소 및 CDN에서 삭제';

  @override
  String get guildSettingsStickerDeleteFailedTitle => '이 스티커를 삭제할 수 없습니다';

  @override
  String guildSettingsWebhooksInfo(String channelSettingsPath) {
    return '웹훅을 만들려면 $channelSettingsPath을(를) 여세요. 여기에 있는 모든 기존 웹훅을 편집하고 정리할 수 있습니다.';
  }

  @override
  String get guildSettingsBannedUsersTitle => '차단된 사용자';

  @override
  String get guildSettingsInvitesTableInviter => '초대자';

  @override
  String get guildSettingsInvitesTableChannel => '채널';

  @override
  String get guildSettingsInvitesTableCode => '코드';

  @override
  String get guildSettingsInvitesTableUses => '사용 횟수';

  @override
  String get guildSettingsInvitesTableCreated => '생성됨';

  @override
  String get guildSettingsInvitesTableExpires => '만료';

  @override
  String get guildSettingsAuditLogFilterUser => '사용자로 필터링';

  @override
  String get guildSettingsAuditLogFilterAction => '작업으로 필터링';

  @override
  String get createDm => 'DM 만들기';

  @override
  String get createGroupDm => '그룹 DM 만들기';

  @override
  String get createDmNewMessage => '새 메시지';

  @override
  String get createDmSelectFriends => '친구 선택';

  @override
  String get createDmChooseFriendsSubtitle => '메시지를 보낼 친구를 선택하세요.';

  @override
  String get createDmSearchFriends => '친구 검색';

  @override
  String get createDmNoFriendsFound => '친구를 찾을 수 없습니다';

  @override
  String get createDmNoFriendsYet => '아직 친구가 없습니다';

  @override
  String get createDmClaimToStartDms => 'DM을 시작하려면 계정을 등록하세요.';

  @override
  String get createDmVerifyToStartDms => 'DM을 시작하려면 이메일을 인증하세요.';

  @override
  String get createDmVerifyYourEmail => '이메일 주소 인증';

  @override
  String get createDmNewGroup => '새로운 그룹';

  @override
  String createDmCreateGroupWithRecipient(String userName) {
    return '$userName님과 새 그룹 만들기';
  }

  @override
  String get createDmConfirmNewGroup => '새 그룹 확인';

  @override
  String get createDmCreateNewGroup => '새 그룹 만들기';

  @override
  String createDmRemoveFriend(String displayName) {
    return '$displayName 제거';
  }

  @override
  String get createDmDuplicateGroupDescription =>
      '이 멤버들로 구성된 그룹이 이미 있습니다. 새 그룹을 만드시겠어요? 그래도 괜찮아요!';

  @override
  String get createDmNoActivityYet => '아직 활동이 없습니다';

  @override
  String get createDmSomeUsersCantBeAdded => '일부 사용자는 추가할 수 없습니다';

  @override
  String get createDmCreateWithoutThem => '제외하고 만들기';

  @override
  String get createDmUnaddableIntro => '다음 사용자는 그룹 DM에 추가할 수 없습니다:';

  @override
  String createDmUnaddableProceed(int count) {
    return '남은 $count명의 수신자와 그룹 DM을 만들고 나머지는 건너뛸까요?';
  }

  @override
  String get createDmUnaddableNoneRemaining => '그룹 DM을 만들 수 있는 수신자가 없습니다.';

  @override
  String get createDmUnaddableUserNotFound => '사용자를 찾을 수 없습니다';

  @override
  String get createDmUnaddableBlocked => '이 사용자에게 메시지를 보낼 수 없습니다';

  @override
  String get createDmUnaddableNotFriends => '친구 목록에 없음';

  @override
  String get createDmUnaddableGroupDisabled => '그룹 DM 추가를 허용하지 않음';

  @override
  String get dmListMessagesTitle => '메시지';

  @override
  String get dmListDirectMessagesTitle => 'DM';

  @override
  String get dmListFriendsButton => '친구';

  @override
  String get keybindsSearchShortcuts => '단축키 검색';

  @override
  String get keybindSectionDefaults => '기본값';

  @override
  String get keybindSectionMessages => '메시지';

  @override
  String get keybindSectionNavigation => '탐색';

  @override
  String get keybindSectionDragAndDrop => '드래그 앤 드롭';

  @override
  String get keybindSectionChat => '채팅';

  @override
  String get keybindSectionVoiceAndVideo => '음성 및 영상';

  @override
  String get keybindSectionMisc => '기타';

  @override
  String get keybindActionShowShortcutsList => '키보드 단축키 목록 보기';

  @override
  String get keybindActionCopyText => '텍스트 복사';

  @override
  String get keybindActionMarkUnread => '안 읽음으로 표시';

  @override
  String get keybindActionFocusTextarea => '텍스트 입력창 포커스';

  @override
  String get keybindActionSwitchCommunities => '커뮤니티 전환';

  @override
  String get keybindActionSwitchChannels => '채널 전환';

  @override
  String get keybindActionHistoryBack => '채널 방문 기록에서 뒤로 가기';

  @override
  String get keybindActionHistoryForward => '채널 방문 기록에서 앞으로 가기';

  @override
  String get keybindActionJumpUnreadChannels => '읽지 않은 채널로 이동';

  @override
  String get keybindActionJumpMentionChannels => '멘션이 있는 읽지 않은 채널로 이동';

  @override
  String get keybindActionJumpCurrentCall => '현재 통화로 이동';

  @override
  String get keybindActionToggleLastGuildDms => '마지막 커뮤니티와 DM 간 전환';

  @override
  String get keybindActionPreviousCommunityOrDms => '이전 커뮤니티 또는 DM으로 전환';

  @override
  String get keybindActionNextCommunityOrDms => '다음 커뮤니티 또는 DM으로 전환';

  @override
  String get keybindActionGoToDms => 'DM으로 이동';

  @override
  String get keybindActionGoToFirstCommunity => '첫 번째 커뮤니티로 이동';

  @override
  String get keybindActionGoToSecondCommunity => '두 번째 커뮤니티로 이동';

  @override
  String get keybindActionGoToThirdCommunity => '세 번째 커뮤니티로 이동';

  @override
  String get keybindActionGoToFourthCommunity => '네 번째 커뮤니티로 이동';

  @override
  String get keybindActionGoToFifthCommunity => '다섯 번째 커뮤니티로 이동';

  @override
  String get keybindActionGoToSixthCommunity => '여섯 번째 커뮤니티로 이동';

  @override
  String get keybindActionGoToSeventhCommunity => '일곱 번째 커뮤니티로 이동';

  @override
  String get keybindActionGoToEighthCommunity => '여덟 번째 커뮤니티로 이동';

  @override
  String get keybindActionToggleQuickSwitcher => '빠른 전환 열기/닫기';

  @override
  String get keybindActionCreateOrJoinCommunity => '커뮤니티 만들기 또는 참여하기';

  @override
  String get keybindActionStartDragAndDrop => '끌어서 놓기 시작';

  @override
  String get keybindActionMove => '이동';

  @override
  String get keybindActionDropItem => '항목 놓기';

  @override
  String get keybindActionCancel => '취소';

  @override
  String get keybindActionMarkCommunityRead => '커뮤니티를 모두 읽음으로 표시';

  @override
  String get keybindActionMarkChannelRead => '채널을 읽음으로 표시';

  @override
  String get keybindActionStartGroupDm => '그룹 DM 시작';

  @override
  String get keybindActionTogglePinnedMessages => '고정 메시지 전환';

  @override
  String get keybindActionToggleInbox => '받은 메시지함 전환';

  @override
  String get keybindActionMarkTopInboxRead => '받은 메시지함의 최상단 채널을 읽음으로 표시';

  @override
  String get keybindActionMarkAllInboxRead => '받은 메시지함의 모든 채널을 읽음으로 표시';

  @override
  String get keybindActionToggleMemberList => '멤버 목록 또는 음성 채팅 전환';

  @override
  String get keybindActionToggleEmojiPicker => '이모티콘 선택기 전환';

  @override
  String get keybindActionToggleGifPicker => 'GIF 선택기 전환';

  @override
  String get keybindActionToggleStickerPicker => '스티커 선택기 전환';

  @override
  String get keybindActionScrollChatUp => '채팅 위로 스크롤';

  @override
  String get keybindActionScrollChatDown => '채팅 아래로 스크롤';

  @override
  String get keybindActionJumpOldestUnread => '가장 오래된 읽지 않은 메시지로 이동';

  @override
  String get keybindActionFocusComposer => '텍스트 입력창에 포커스';

  @override
  String get keybindActionUploadFile => '파일 업로드';

  @override
  String get keybindActionCopyChannelLink => '채널 링크 복사';

  @override
  String get keybindActionToggleSavedMedia => '저장된 미디어 전환';

  @override
  String get keybindActionSendVoiceMessage => '음성 메시지 보내기';

  @override
  String get keybindActionAnswerCall => '걸려오는 전화 받기';

  @override
  String get keybindActionDeclineCall => '수신 전화 거절';

  @override
  String get keybindActionStartDmCall => 'DM 또는 그룹에서 통화 시작';

  @override
  String get keybindActionToggleSoundboard => '사운드보드 켜고 끄기';

  @override
  String get keybindActionToggleCompactCallView => '간략한 통화 보기 확장 또는 축소';

  @override
  String get keybindActionPushToTalkPriority => '눌러서 말하기 (우선순위)';

  @override
  String get keybindActionVoiceActivityPriority => '음성 활동 우선순위';

  @override
  String get keybindActionOpenHelp => '도움말 열기';

  @override
  String get keybindActionSearchMessages => '메시지 검색';

  @override
  String get keybindActionOpenContextMenu => '상황별 메뉴 열기';

  @override
  String get keybindActionOpenSettings => '설정 열기';

  @override
  String get keybindActionOpenThemeStudio => '테마 스튜디오 팝업 열기';

  @override
  String get keybindActionZoomIn => '확대';

  @override
  String get keybindActionZoomOut => '축소';

  @override
  String get keybindActionZoomReset => '확대/축소 초기화';

  @override
  String get clipboardPasteFailed =>
      '클립보드를 붙여넣을 수 없습니다. 클립보드가 비어 있거나 이 앱에서 차단되었습니다.';

  @override
  String get homeQuickActionDms => 'DM';

  @override
  String get assistantNeedsLogin => 'OpenPak를 열고 먼저 로그인하세요.';

  @override
  String get assistantNotInVoice => '통화 중이 아닙니다.';

  @override
  String get assistantNotFound => 'OpenPak에서 찾을 수 없습니다.';

  @override
  String get assistantDmsDisabled => '이 인스턴스에서는 DM이 비활성화되어 있습니다.';

  @override
  String get assistantFailed => 'OpenPak가 작업을 완료할 수 없습니다.';

  @override
  String get assistantOkMuted => '마이크를 음소거했습니다.';

  @override
  String get assistantOkUnmuted => '마이크 음소거를 해제했습니다.';

  @override
  String get assistantOkLeftVoice => '음성 채널을 나갔습니다.';

  @override
  String get assistantOkJoinedVoice => '음성 채널에 참여 중입니다.';

  @override
  String get assistantOkStartedCall => '통화 시작 중입니다.';

  @override
  String assistantOkStatusSet(String status) {
    return '상태가 $status로 설정되었습니다.';
  }

  @override
  String get assistantOkOpened => 'OpenPak를 엽니다.';

  @override
  String get assistantOkMessageSent => '메시지 전송 완료.';

  @override
  String get assistantOkCustomStatusSet => '상태 메시지가 업데이트되었습니다.';

  @override
  String get assistantOkCustomStatusCleared => '상태 메시지 설정이 지워졌습니다.';

  @override
  String get guildNavbarAnnouncementChannel => '공지 채널';

  @override
  String get guildNavbarAnnouncementChannelDescription =>
      '다른 커뮤니티에서 자신의 채널로 팔로우할 수 있는 업데이트를 게시하세요';

  @override
  String get channelDetailsAnnouncementChannel => '공지 채널';

  @override
  String get channelSettingsAnnouncementChannel => '공지 채널';

  @override
  String get channelSettingsAnnouncementChannelDescription =>
      '다른 커뮤니티에서 이 채널을 팔로우하고 게시하는 내용의 복사본을 받을 수 있습니다.';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotes => '관리자가 익명 투표를 볼 수 있음';

  @override
  String get channelSettingsModeratorsSeeAnonymousVotesDescription =>
      '익명 투표 내역 보기 권한이 있는 멤버가 이 채널의 익명 투표에서 누가 투표했는지 볼 수 있습니다. 투표는 게시될 당시의 설정을 유지합니다.';

  @override
  String get channelSettingsStopAnnouncementTitle => '공지 채널 사용을 중지하시겠어요?';

  @override
  String channelSettingsStopAnnouncementBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개의 채널이 이 채널을 팔로우하고 있습니다. 이 채널을 텍스트 채널로 전환하면 팔로우가 제거됩니다.',
      one: '1개의 채널이 이 채널을 팔로우하고 있습니다. 이 채널을 텍스트 채널로 전환하면 팔로우가 제거됩니다.',
    );
    return '$_temp0';
  }

  @override
  String get channelSettingsStopAnnouncementUnknown =>
      '이 채널을 텍스트 채널로 전환하면 이 채널을 팔로우하는 모든 채널의 팔로우가 해제됩니다.';

  @override
  String get channelSettingsConvertChannel => '전환';

  @override
  String get channelSettingsConvertFailed => '채널을 변환할 수 없습니다';

  @override
  String get channelSettingsChannelHasFollowers =>
      '다른 채널이 아직 이 채널을 팔로우하고 있습니다. 채널을 전환하기 전에 해당 팔로우를 제거하세요.';

  @override
  String get channelMenuFollow => '채널 팔로우';

  @override
  String get channelFollowTitle => '이 채널 팔로우';

  @override
  String get channelFollowBody =>
      '게시된 메시지를 보낼 위치를 선택하세요. 커뮤니티 설정 → 웹훅에서 언제든지 팔로우를 취소할 수 있습니다.';

  @override
  String get channelFollowCommunity => '커뮤니티';

  @override
  String get channelFollowChannel => '채널';

  @override
  String get channelFollowAgeWarning =>
      '이 채널은 연령 제한이 있습니다. 업데이트는 연령 제한 채널로만 전송될 수 있습니다.';

  @override
  String get channelFollowContentWarning =>
      '이 채널에는 콘텐츠 경고가 있습니다. 콘텐츠 경고 또는 연령 제한이 있는 채널에만 업데이트를 보낼 수 있습니다.';

  @override
  String get channelFollowHiddenHint => '웹훅을 관리할 수 없는 커뮤니티 및 채널은 숨겨집니다.';

  @override
  String get channelFollowEmpty =>
      '어떤 커뮤니티에서도 웹훅을 관리할 수 없습니다. 이 채널을 팔로우하도록 관리자에게 요청하세요.';

  @override
  String get channelFollowSubmit => '팔로우';

  @override
  String get channelFollowFailed => '이 채널을 팔로우할 수 없습니다.';

  @override
  String get channelFollowSuccessTitle => '업데이트가 도착했어요!';

  @override
  String channelFollowSuccessBody(String sourceName, String targetName) {
    return '$sourceName에 게시된 메시지가 #$targetName에 표시됩니다.';
  }

  @override
  String get channelFollowSuccessDismiss => '알겠습니다!';

  @override
  String get channelFollowBarrier => '이 채널을 팔로우하면 선택한 채널에서 이 공지사항을 받아볼 수 있습니다.';

  @override
  String get channelHeaderFollow => '채널 팔로우';

  @override
  String get chatMessagePublish => '게시';

  @override
  String get chatMessagePublished => '게시됨';

  @override
  String get chatMessagePublishConfirmTitle => '메시지를 게시하시겠습니까?';

  @override
  String get chatMessagePublishConfirmBody =>
      '이 메시지는 이 채널을 팔로우하는 모든 채널에 복사본을 보냅니다.';

  @override
  String get chatMessagePublishedToast => '메시지가 게시되었습니다';

  @override
  String get chatMessageAlreadyPublished => '이 메시지는 이미 게시되었습니다.';

  @override
  String get chatMessagePublishFailedTitle => '메시지를 게시할 수 없습니다';

  @override
  String get chatMessagePublishFailedBody => '문제가 발생했습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get chatMessagePublishLimitTitle => '잠시만요';

  @override
  String chatMessagePublishLimitBody(String duration) {
    return '$duration 후에 다시 게시할 수 있습니다.';
  }

  @override
  String get chatMessagePublishLimitUnknown =>
      '너무 빠르게 게시하고 있습니다. 잠시 후에 다시 시도해 주세요.';

  @override
  String get chatMessageDeletePublished => '이 채널을 팔로우하는 채널로 전송된 사본도 삭제됩니다.';

  @override
  String get chatMessageEditPublishedTitle => '게시된 메시지를 수정하시겠어요?';

  @override
  String get chatMessageEditPublishedBody => '이 채널을 팔로우하는 채널로 전송된 사본이 업데이트됩니다.';

  @override
  String get chatMessageEditPublishedSave => '저장';

  @override
  String get chatMessageEditLimitTitle => '잠시만요';

  @override
  String chatMessageEditLimitBody(String duration) {
    return '이 게시된 메시지는 $duration 후에 다시 수정할 수 있습니다.';
  }

  @override
  String get chatMessageEditLimitUnknown =>
      '게시된 메시지를 너무 빨리 편집하고 있습니다. 잠시 후에 다시 시도하세요.';

  @override
  String get chatMessageOriginalDeleted => '[원본 메시지가 삭제되었습니다]';

  @override
  String get userTagCommunity => '커뮤니티';

  @override
  String systemFollowAdd(String username, String source) {
    return '$username님이 이 채널이 $source을(를) 팔로우하도록 설정했습니다. 그곳에 게시된 메시지가 여기에 표시됩니다.';
  }

  @override
  String systemPreviewFollowAdd(String username, String source) {
    return '$username님이 이 채널이 $source을(를) 팔로우하도록 설정했습니다.';
  }

  @override
  String get publishNudgeNotSent => '아직 팔로워에게 전송되지 않았습니다.';

  @override
  String get publishNudgeHideForever => '다시 표시 안 함';

  @override
  String get publishNudgeDismiss => '닫기';

  @override
  String get channelSettingsFollowedChannels => '팔로우 중인 채널';

  @override
  String get channelSettingsFollowedChannelsDescription =>
      '이 채널이 팔로우하는 공지 채널입니다. 복사본 수신을 중지하려면 팔로우를 취소하세요.';

  @override
  String get guildSettingsFollowedChannelsDescription =>
      '이 커뮤니티의 채널이 팔로우하는 공지 채널입니다.';

  @override
  String channelSettingsFollowedFrom(String guildName, String channelName) {
    return '$guildName #$channelName에서';
  }

  @override
  String get channelSettingsFollowedPaused =>
      '소스 채널을 더 이상 사용할 수 없어 업데이트가 일시 중지되었습니다.';

  @override
  String channelSettingsUnfollowTitle(String name) {
    return '$name 팔로우를 취소하시겠어요?';
  }

  @override
  String get channelSettingsUnfollowBody =>
      '이 채널은 해당 공지 채널로부터 더 이상 복사본을 받지 않습니다.';

  @override
  String get channelSettingsUnfollow => '팔로우 취소';

  @override
  String get crosspostCommunityTitle => '커뮤니티';

  @override
  String get crosspostGoToCommunity => '커뮤니티로 이동';

  @override
  String get crosspostJoinCommunity => '커뮤니티 가입';

  @override
  String get crosspostSourceFailed => '이 커뮤니티를 불러올 수 없습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String crosspostMembers(int count) {
    return '멤버 $count명';
  }

  @override
  String crosspostOnline(int count) {
    return '$count명 온라인';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count분',
      one: '1분',
    );
    return '$_temp0';
  }

  @override
  String durationSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count초',
      one: '1초',
    );
    return '$_temp0';
  }

  @override
  String get channelUnsupportedTitle => '지원되지 않는 채널 유형';

  @override
  String get channelUnsupportedBody => '이 앱 버전에서는 이 채널 유형을 지원하지 않습니다.';

  @override
  String get channelDetailsUnsupportedChannel => '지원되지 않는 채널';

  @override
  String get forumChannelTypeForum => '포럼';

  @override
  String get forumChannelTypeForumDescription => '주제 및 태그별로 정리된 게시물';

  @override
  String get forumChannelTypeMedia => '미디어';

  @override
  String get forumChannelTypeMediaDescription => '이미지와 동영상을 중심으로 한 게시물';

  @override
  String get forumNewPost => '새 게시물';

  @override
  String get forumNewMediaPost => '새 미디어 게시물';

  @override
  String get forumSearchPosts => '게시물 검색';

  @override
  String get forumViewOptions => '정렬 및 보기';

  @override
  String get forumSearchIndexing =>
      '이 커뮤니티의 검색을 아직 준비하는 중입니다. 준비가 끝나면 게시물이 바로 여기에 표시됩니다.';

  @override
  String get forumNoPosts => '아직 게시물이 없습니다';

  @override
  String get forumNoPostsHint => '가장 먼저 대화를 시작해 보세요.';

  @override
  String get forumNoSearchResults => '검색과 일치하는 게시물이 없습니다';

  @override
  String get forumNoSearchResultsHint => '다른 단어를 사용하거나 태그 필터를 지우세요.';

  @override
  String get forumCreateFirstPost => '첫 게시물 작성하기';

  @override
  String get forumOlderPosts => '이전 게시물';

  @override
  String get forumPostsLoadFailed => '게시물을 불러올 수 없습니다.';

  @override
  String get forumRetry => '다시 시도';

  @override
  String get forumPostPinned => '고정됨';

  @override
  String get forumPostLocked => '잠김';

  @override
  String get forumPostArchived => '보관됨';

  @override
  String get forumPostNewBadge => '새 메시지';

  @override
  String get forumPostStarterDeleted => '원본 메시지가 삭제되었습니다.';

  @override
  String get forumPostBlockedAuthor => '차단한 사람의 게시물';

  @override
  String get threadBlockedAuthor => '차단한 사람의 스레드';

  @override
  String forumPostSnippet(String author, String content) {
    return '$author: $content';
  }

  @override
  String forumPostNewMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개의 새 메시지',
      one: '$count개의 새 메시지',
    );
    return '$_temp0';
  }

  @override
  String forumPostNewMessagesShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '새 메시지 $count',
      one: '새 메시지 1',
    );
    return '$_temp0';
  }

  @override
  String get forumPostHasNewMessagesShort => '새 글';

  @override
  String get forumPostHasNewMessages => '새 메시지';

  @override
  String get forumPostReact => '기본 반응 추가';

  @override
  String get forumOpenPost => '게시물 열기';

  @override
  String get forumEditTags => '태그 수정';

  @override
  String get forumSaveTags => '태그 저장';

  @override
  String forumTagsLimitHint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '태그를 최대 $count개까지 선택하세요.',
      one: '태그를 최대 1개까지 선택하세요.',
    );
    return '$_temp0';
  }

  @override
  String get forumPinPost => '게시물 고정';

  @override
  String get forumUnpinPost => '게시물 고정 해제';

  @override
  String get forumMarkPostRead => '읽음으로 표시';

  @override
  String get forumReportPost => '게시물 신고';

  @override
  String get forumCopyPostLink => '링크 복사';

  @override
  String get forumPostGuidelines => '게시물 가이드라인';

  @override
  String get forumGuidelinesPlaceholder => '이곳에 무엇을 어떻게 게시해야 하는지 알려 주세요.';

  @override
  String get forumPostTitle => '제목';

  @override
  String get forumPostMessage => '메시지';

  @override
  String get forumPostMessagePlaceholder => '게시물의 첫 메시지를 작성하세요';

  @override
  String get forumPostMediaPlaceholder => '캡션 추가';

  @override
  String get forumPostTags => '태그';

  @override
  String get forumPostTagsRequired => '태그 (필수)';

  @override
  String get forumPostAddMedia => '미디어 추가';

  @override
  String get forumPostAddFile => '파일 추가';

  @override
  String get forumPostRemoveAttachment => '첨부 파일 제거';

  @override
  String get forumPostSubmit => '게시';

  @override
  String get forumPostTitleRequired => '게시물 제목을 입력하세요.';

  @override
  String get forumPostMediaRequired => '여기에 게시하려면 이미지나 동영상을 하나 이상 추가하세요.';

  @override
  String get forumPostContentRequired => '메시지를 작성하거나 파일을 추가하세요.';

  @override
  String get forumSortLatestActivity => '최근 활동';

  @override
  String get forumSortCreationTime => '게시 날짜';

  @override
  String get forumLayoutList => '목록 보기';

  @override
  String get forumLayoutGallery => '갤러리 보기';

  @override
  String get forumNewPostsUnread => '새 게시물을 읽지 않음으로 표시';

  @override
  String get forumNewPostsUnreadDescription =>
      '누군가 게시물을 만들면 이 채널을 읽지 않음으로 표시합니다.';

  @override
  String get forumPostSlowmode => '게시물 슬로우 모드';

  @override
  String forumPostSlowmodeDescription(String bypassSlowmodePermissionLabel) {
    return '게시물을 만들 때마다 기다려야 합니다. \"$bypassSlowmodePermissionLabel\" 권한이 있으면 건너뛸 수 있습니다.';
  }

  @override
  String get forumMessageSlowmode => '게시물 내 메시지 슬로우 모드';

  @override
  String get forumMessageSlowmodeDescription => '새 게시물의 메시지에 적용되는 슬로우 모드입니다.';

  @override
  String get forumDefaultAutoArchive => '비활성 시 숨기기';

  @override
  String get forumDefaultAutoArchiveDescription =>
      '새 게시물은 이 기간 동안 활동이 없으면 보관됩니다.';

  @override
  String get forumDefaultReaction => '기본 반응';

  @override
  String get forumSetDefaultReaction => '이모티콘 선택';

  @override
  String get forumChangeDefaultReaction => '변경';

  @override
  String get forumRemoveDefaultReaction => '제거';

  @override
  String get forumDefaultSortOrder => '기본 정렬 순서';

  @override
  String get forumDefaultLayout => '기본 레이아웃';

  @override
  String get forumTagMatchSetting => '태그 필터';

  @override
  String get forumTagMatchSome => '선택한 태그 중 하나라도 일치';

  @override
  String get forumTagMatchAll => '선택한 태그 모두 일치';

  @override
  String get forumRequireTag => '태그 필수';

  @override
  String get forumRequireTagDescription => '게시물을 만들 때 태그를 하나 이상 선택해야 합니다.';

  @override
  String get forumHideMediaDownloads => '미디어 다운로드 옵션 숨기기';

  @override
  String get forumHideMediaDownloadsDescription =>
      '게시물의 이미지와 동영상에서 다운로드, 브라우저에서 열기, 링크 복사를 숨깁니다.';

  @override
  String forumTagsTitle(int count, int max) {
    return '태그($count/$max)';
  }

  @override
  String get forumTagsDescription =>
      '태그는 게시물을 찾고 필터링하는 데 도움이 됩니다. 관리 태그는 모더레이터만 적용할 수 있습니다.';

  @override
  String get forumCreateTag => '태그 만들기';

  @override
  String get forumEditTag => '태그 수정';

  @override
  String get forumSaveTag => '태그 저장';

  @override
  String get forumDeleteTag => '태그 삭제';

  @override
  String get forumTagName => '태그 이름';

  @override
  String get forumTagEmoji => '이모티콘';

  @override
  String get forumTagRemoveEmoji => '이모티콘 제거';

  @override
  String get forumTagModerated => '모더레이터만 적용 가능';

  @override
  String get forumTagModeratedDescription =>
      '스레드 관리 권한이 있는 멤버만 이 태그를 적용하거나 제거할 수 있습니다.';

  @override
  String get forumTagModeratedBadge => '관리 태그';

  @override
  String forumPostCooldown(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds초 후에 다시 게시할 수 있습니다.',
      one: '1초 후에 다시 게시할 수 있습니다.',
    );
    return '$_temp0';
  }

  @override
  String get voiceP2pStartTitle => 'P2P 모드로 시작할까요?';

  @override
  String voiceP2pStartDescription(int maxParticipants) {
    return '오디오와 비디오가 참가자 간에 직접 전송되어 지연 시간이 더 짧습니다. 다른 참가자가 회원님의 IP 주소를 볼 수 있습니다. 최대 $maxParticipants명까지 참여할 수 있습니다. 직접 연결할 수 없는 사람은 누군가 일반 통화로 전환하기 전까지 참여할 수 없습니다.';
  }

  @override
  String get voiceP2pStartConfirm => 'P2P 모드로 시작';

  @override
  String get voiceP2pStartStandard => '일반 통화 시작';

  @override
  String get voiceP2pJoinTitle => 'P2P 통화에 참여하시겠어요?';

  @override
  String voiceP2pJoinDescription(int maxParticipants) {
    return '이 통화는 참가자를 직접 연결합니다. 다른 참가자가 회원님의 IP 주소를 볼 수 있습니다. 최대 $maxParticipants명까지 참여할 수 있습니다. 직접 연결할 수 없으면 누군가 일반 통화로 전환하기 전까지 참여할 수 없습니다.';
  }

  @override
  String voiceP2pPinnedJoinDescription(int maxParticipants) {
    return '이 채널은 P2P 통화만 허용합니다. 참가자는 직접 연결되며 회원님의 IP 주소를 볼 수 있습니다. 최대 $maxParticipants명까지 참여할 수 있습니다. 직접 연결할 수 없으면 참여할 수 없습니다.';
  }

  @override
  String get voiceP2pJoinConfirm => '참여';

  @override
  String get voiceP2pAlwaysAgreeLabel => '다시 묻지 않고 항상 동의';

  @override
  String get voiceP2pAlwaysAgreeSettingLabel => 'P2P 통화 참여에 항상 동의';

  @override
  String get voiceP2pAlwaysAgreeSettingDescription =>
      '묻지 않고 P2P 통화에 참여합니다. 다른 참가자가 회원님의 IP 주소를 볼 수 있습니다.';

  @override
  String get voiceP2pIndicatorLabel => 'P2P';

  @override
  String get voiceP2pIndicatorDescription => '직접 연결입니다. 참가자 간 미디어가 암호화됩니다.';

  @override
  String get voiceP2pSwitchToStandard => '일반 통화로 전환';

  @override
  String get voiceP2pSwitchToStandardDescription =>
      '통화 중인 모든 사람이 서버를 통한 일반 통화로 이동합니다.';

  @override
  String get voiceP2pPeerFailedDescription =>
      '직접 연결할 수 없습니다. 통화에서 나가거나 모두를 일반 통화로 전환하세요.';

  @override
  String get voiceP2pUnavailableError => '지금은 P2P 통화를 사용할 수 없습니다.';

  @override
  String get voiceP2pConsentRequiredError => '이 통화는 P2P 통화이므로 참여하려면 동의가 필요합니다.';

  @override
  String get voiceChannelFullError => '이 통화는 인원이 가득 찼습니다.';

  @override
  String get voiceP2pScreenShareUnavailable =>
      'P2P 통화에서는 이 기기에서 화면 공유를 할 수 없습니다.';

  @override
  String get channelMenuJoinP2p => 'P2P 통화 시작';

  @override
  String get channelSettingsRtcP2pLabel => 'P2P 통화만';

  @override
  String channelSettingsRtcP2pDescription(int maxParticipants) {
    return '참가자는 직접 연결되며 서로의 IP 주소를 볼 수 있습니다. 참여하기 전에 모두 동의해야 합니다. 최대 $maxParticipants명까지 참여할 수 있습니다.';
  }

  @override
  String voiceP2pPeerFailedTitle(String name) {
    return '$name님과 직접 연결할 수 없습니다';
  }

  @override
  String get favoritesRenameCategory => '카테고리 이름 변경';

  @override
  String get friendAcceptFailedTitle => '친구 요청을 수락할 수 없습니다';

  @override
  String get friendAcceptUnavailable =>
      '해당 친구 요청은 더 이상 유효하지 않습니다. 새로고침 후 다시 시도해 주세요.';

  @override
  String get friendAcceptClaimToAccept => '친구 요청을 수락하려면 가입을 완료하세요.';

  @override
  String get friendAcceptFailedMessage => '친구 요청을 수락할 수 없습니다. 다시 시도해 주세요.';

  @override
  String get friendCancelFailedTitle => '친구 요청을 취소할 수 없습니다';

  @override
  String get friendIgnoreFailedTitle => '친구 요청을 무시할 수 없습니다';

  @override
  String get friendIgnoreFailedMessage => '친구 요청을 무시할 수 없습니다. 다시 시도해 주세요.';

  @override
  String get friendRemoveFailedTitle => '친구를 삭제할 수 없습니다';

  @override
  String get friendRemoveFailedMessage => '친구를 삭제할 수 없습니다. 다시 시도해 주세요.';

  @override
  String get userBlockFailedTitle => '사용자를 차단할 수 없습니다';

  @override
  String get userBlockSystemAccount => '이 계정은 차단할 수 없습니다.';

  @override
  String get userBlockFailedMessage => '이 사용자를 차단할 수 없습니다. 다시 시도해 주세요.';

  @override
  String get userUnblockFailedTitle => '사용자 차단을 해제할 수 없습니다';

  @override
  String get userUnblockFailedMessage => '이 사용자 차단을 해제할 수 없습니다. 다시 시도해 주세요.';

  @override
  String friendCancelRequestConfirmDescription(String userName) {
    return '$userName님에게 보낸 친구 요청을 취소하시겠어요?';
  }

  @override
  String get errorSomethingWentWrongTitle => '문제가 발생했습니다';

  @override
  String get errorUnexpectedTryAgain => '예기치 않은 오류가 발생했습니다. 다시 시도해 주세요.';

  @override
  String get errorTwoFactorRequiredTitle => '2단계 인증 필요';

  @override
  String get errorTwoFactorRequiredMessage =>
      '이 커뮤니티에서는 관리 작업을 수행하려면 2단계 인증이 필요합니다. 계속하려면 계정에 2단계 인증을 설정하세요.';

  @override
  String get errorTwoFactorRequiredSetUp => '2단계 인증 설정';

  @override
  String get memberRolesUpdateFailed => '이 멤버의 역할을 업데이트하지 못했습니다. 다시 시도해 주세요.';

  @override
  String get errorMessagingPausedTitle => '메시지 기능이 잠시 멈춰 있어요';

  @override
  String get errorMessagingPausedMessage =>
      '계정의 메시지 기능이 잠시 멈춰 있어요. 이메일로 안내해 드린 간단한 단계 하나만 마치면 다시 이용할 수 있어요.';

  @override
  String get errorFeatureDisabledTitle => '기능이 일시적으로 비활성화됨';

  @override
  String get errorFeatureDisabledMessage => '이 기능은 일시 중지되었습니다. 나중에 다시 시도해 주세요.';

  @override
  String get dmErrorStartConversationTitle => '대화를 시작할 수 없습니다';

  @override
  String get dmErrorCannotMessageMessage =>
      '메시지 수신을 거부했거나 더 이상 같은 커뮤니티에 속해 있지 않을 수 있습니다.';

  @override
  String get dmErrorUnknownUserMessage =>
      '이 사용자는 더 이상 존재하지 않습니다. 새로고침 후 다시 시도해 주세요.';

  @override
  String get dmErrorClaimMessage => 'DM을 시작하려면 먼저 계정을 등록해야 합니다.';

  @override
  String get dmErrorVerifyEmailMessage => 'DM을 시작하려면 먼저 이메일 주소를 인증해야 합니다.';

  @override
  String get dmErrorTooManyRecipientsTitle => '그룹 인원이 너무 많습니다';

  @override
  String get dmErrorTooManyRecipientsMessage =>
      '그룹 DM에 허용된 인원보다 많은 사람을 추가했습니다. 몇 명을 빼고 다시 시도해 주세요.';

  @override
  String get dmErrorMaxGroupDmsTitle => '그룹 DM 한도에 도달했습니다';

  @override
  String get dmErrorMaxGroupDmsMessage =>
      '회원님 또는 추가하려는 상대방이 이미 그룹 DM을 최대 개수만큼 열어 두었습니다. 하나를 나간 뒤 다시 시도해 주세요.';

  @override
  String get groupDmAddFailedTitle => '그룹에 추가할 수 없습니다';

  @override
  String get groupDmInviteFailedTitle => '초대 링크를 만들 수 없습니다';

  @override
  String get dmCloseFailedTitle => 'DM을 닫을 수 없습니다';

  @override
  String get groupDmLeaveFailedTitle => '그룹을 나갈 수 없습니다';

  @override
  String get inviteJoinFailedTitle => '커뮤니티에 참여할 수 없습니다';

  @override
  String get inviteErrorPausedMessage => '관리자가 초대를 일시 중지했습니다. 지금은 참여할 수 없습니다.';

  @override
  String get inviteErrorAtCapacityTitle => '커뮤니티 정원 초과';

  @override
  String get inviteErrorAtCapacityMessage =>
      '이 커뮤니티는 최대 멤버 수에 도달하여 현재 새로운 멤버를 받을 수 없습니다.';

  @override
  String get inviteErrorPresenceTitle => '게이트웨이 연결 필요';

  @override
  String get inviteErrorPresenceMessage =>
      '임시 초대는 실시간 연결이 필요합니다. 연결 상태를 확인하고 다시 시도해 주세요.';

  @override
  String get inviteErrorBannedTitle => '차단되었습니다';

  @override
  String get inviteErrorBannedMessage => '이 커뮤니티에서 차단되어 참여할 수 없습니다.';

  @override
  String get inviteErrorIpBannedTitle => '회원님의 IP가 차단되었습니다';

  @override
  String get inviteErrorIpBannedMessage =>
      '회원님의 IP 주소가 이 커뮤니티에서 차단되어 참여할 수 없습니다.';

  @override
  String get inviteErrorClaimTitle => '계정 인증 필요';

  @override
  String get inviteErrorClaimMessage => '먼저 계정에 이메일과 비밀번호를 추가하세요.';

  @override
  String get leaveCommunityFailedTitle => '커뮤니티 나가기 실패';

  @override
  String get leaveCommunityFailedMessage => '지금은 나갈 수 없습니다. 잠시 후에 다시 시도해 주세요.';

  @override
  String get chatSendFailedTitle => '메시지를 보내지 못했습니다';

  @override
  String get chatSendFailedMessage => '메시지를 다시 보내보세요.';

  @override
  String get chatSendTooQuickTitle => '메시지를 너무 빨리 보내고 있습니다';

  @override
  String get chatRateLimitedMessage => '속도를 늦춰 주세요. 잠시 후 다시 시도해 주세요.';

  @override
  String get chatMatureContentTitle => '성인 콘텐츠는 허용되지 않습니다';

  @override
  String get chatMatureContentGuildMessage =>
      '이 채널은 성인 콘텐츠로 표시되어 있지 않습니다. 성인 콘텐츠는 성인 콘텐츠로 표시된 채널에서만 보낼 수 있습니다. 적절한 경우 모더레이터에게 이 채널 설정을 변경해 달라고 요청하세요.';

  @override
  String chatMatureContentDmMessage(String settingsPath) {
    return '회원님 또는 상대방이 DM에서 민감한 미디어를 차단하도록 설정했습니다. 각자 $settingsPath에서 이 설정을 변경할 수 있습니다.';
  }

  @override
  String get chatMatureContentGroupDmMessage =>
      '이 그룹은 성인 콘텐츠용으로 표시되지 않았습니다. 그룹의 모든 사용자가 18세 이상인 경우 그룹 소유자가 그룹 설정에서 성인 콘텐츠를 사용 설정할 수 있습니다.';

  @override
  String get chatFileTooLargeTitle => '파일 크기가 너무 큽니다';

  @override
  String chatFileTooLargeMessage(String maxSize) {
    return '업로드하려는 파일 중 하나 이상이 파일당 최대 크기인 $maxSize을(를) 초과합니다.';
  }

  @override
  String get chatHeavyTitle => '우와, 너무 많은데요';

  @override
  String get chatReactionsHeavyMessage =>
      '메시지에 반응이 너무 많아요. 더 추가하려면 일부 반응을 삭제해야 합니다.';

  @override
  String get chatReactionTimedOut => '타임아웃 중에는 새 반응을 추가할 수 없습니다.';

  @override
  String chatTooManyAttachmentsMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '파일 $count개',
    );
    return '한 번에 $_temp0까지만 업로드할 수 있습니다. 파일 수를 줄여서 다시 시도하세요.';
  }

  @override
  String get chatEditTooQuickTitle => '메시지를 너무 빨리 수정하고 있습니다';

  @override
  String get chatEditFailedMessage => '메시지 수정을 다시 시도해 주세요.';

  @override
  String get chatDeleteTooQuickTitle => '메시지를 너무 빨리 삭제하고 있습니다';

  @override
  String get chatDeleteTooQuickMessage => '메시지를 더 삭제하기 전에 잠시 기다려 주세요.';

  @override
  String get chatDeleteFailedTitle => '메시지를 삭제하지 못했습니다';

  @override
  String get chatDeleteFailedMessage => '메시지를 다시 삭제해 보세요.';

  @override
  String get chatAttachmentDeleteFailedTitle => '첨부 파일을 삭제할 수 없습니다';

  @override
  String get chatAttachmentDeleteFailedMessage => '해당 첨부 파일을 다시 삭제해 보세요.';

  @override
  String get chatAltTextFailedTitle => '대체 텍스트를 업데이트할 수 없습니다';

  @override
  String get chatAltTextUnknownMessage => '이 메시지는 더 이상 존재하지 않습니다.';

  @override
  String get chatAltTextNoPermission => '이 메시지를 편집할 수 없습니다.';

  @override
  String get chatAltTextUnavailable =>
      '편집 기능을 일시적으로 사용할 수 없습니다. 나중에 다시 시도해 주세요.';

  @override
  String get chatAltTextFailedMessage => '대체 텍스트를 업데이트할 수 없습니다. 다시 시도해 주세요.';

  @override
  String get chatPinFailedTitle => '메시지 고정 실패';

  @override
  String get chatUnpinFailedTitle => '메시지 고정 해제 실패';

  @override
  String get chatPinFailedMessage => '문제가 발생했습니다. 나중에 다시 시도해 주세요.';

  @override
  String get chatPinBlockedMessage => '지금은 이 사용자와 상호작용할 수 없습니다.';

  @override
  String get bookmarkLimitTitle => '북마크 한도에 도달했습니다';

  @override
  String bookmarkLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개',
    );
    return '북마크가 $_temp0에 도달했습니다. 새로 추가하려면 하나를 삭제하세요.';
  }

  @override
  String get savedMediaLimitTitle => '저장된 미디어 한도에 도달했습니다';

  @override
  String savedMediaLimitMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개',
    );
    return '저장된 미디어 항목이 최대 한도인 $_temp0에 도달했습니다. 새로 추가하려면 하나를 삭제하세요.';
  }

  @override
  String get errorContentBlockedTitle => '콘텐츠 차단됨';

  @override
  String get errorContentBlockedMessage =>
      '요청하신 작업이 안전 시스템에 감지되어 완료되지 않았습니다. 오류라고 생각하시면 고객지원팀에 문의해 주세요.';

  @override
  String get errorContentBlockedSelfHostedMessage =>
      '요청하신 작업이 안전 시스템에 감지되어 완료되지 않았습니다. 오류라고 생각하시면 이 인스턴스의 관리자에게 문의해 주세요.';

  @override
  String get channelDeletedToast => '채널 삭제됨';

  @override
  String get categoryDeletedToast => '카테고리 삭제됨';

  @override
  String get channelDeleteNoPermissionTitle => '삭제할 수 없습니다';

  @override
  String get channelDeleteNoPermissionChannel => '이 채널을 삭제할 권한이 없습니다.';

  @override
  String get channelDeleteNoPermissionCategory => '이 카테고리를 삭제할 권한이 없습니다.';

  @override
  String get channelDeleteAlreadyDeletedTitle => '이미 삭제됨';

  @override
  String get channelDeleteAlreadyDeletedChannel =>
      '이 채널은 더 이상 존재하지 않습니다. 이미 삭제되었을 수 있습니다.';

  @override
  String get channelDeleteAlreadyDeletedCategory =>
      '이 카테고리가 더 이상 존재하지 않습니다. 이미 삭제되었을 수 있습니다.';

  @override
  String get channelDeleteFailedChannelTitle => '채널을 삭제할 수 없습니다';

  @override
  String get channelDeleteFailedCategoryTitle => '카테고리를 삭제할 수 없습니다';

  @override
  String get channelPermissionsUpdateFailedTitle => '채널 권한을 업데이트할 수 없습니다';

  @override
  String get channelSettingsSaveFailedTitle => '채널 설정을 저장할 수 없습니다';

  @override
  String get emojiSlotsFullTitle => '사용 가능한 이모티콘 슬롯 없음';

  @override
  String get stickerSlotsFullTitle => '사용 가능한 스티커 슬롯 없음';

  @override
  String get emojiSomeFailedMessage => '이 파일을 검토하고 더 작거나 간단한 이미지로 다시 시도해 주세요.';

  @override
  String get emojiNameInvalidCharacters => '이모티콘 이름에는 문자, 숫자, 밑줄만 사용할 수 있습니다.';

  @override
  String get emojiErrorGoneTitle => '이 이모티콘은 더 이상 존재하지 않습니다';

  @override
  String get emojiRenameGoneMessage => '삭제되었을 수 있습니다. 이름이 이전 상태로 되돌려졌습니다.';

  @override
  String get emojiRenameNoPermissionTitle => '이 이모티콘의 이름을 변경할 수 없습니다';

  @override
  String get emojiRenameNoPermissionMessage =>
      '이 이모티콘의 이름을 변경할 권한이 없습니다. 이름은 이전 상태로 되돌아갔습니다.';

  @override
  String get emojiRenameRateLimitedMessage => '잠시 후 다시 이름을 변경해 주세요.';

  @override
  String get emojiRenameFailedMessage => '이름이 이전으로 되돌려졌습니다. 잠시 후에 다시 시도해 주세요.';

  @override
  String get emojiDeleteGoneMessage => '이미 삭제된 것 같습니다.';

  @override
  String get emojiDeleteNoPermissionTitle => '이 이모티콘을 삭제할 수 없습니다';

  @override
  String get emojiDeleteNoPermissionMessage => '이 이모티콘을 삭제할 권한이 없습니다.';

  @override
  String get emojiDeleteRateLimitedMessage => '잠시 후 다시 삭제해 주세요.';

  @override
  String get stickerTooLargeTitle => '스티커 파일이 너무 큽니다';

  @override
  String stickerTooLargeMessage(String maxSize) {
    return '업로드 서비스에서 스티커가 $maxSize보다 크다고 거부했습니다. 더 작은 파일, 더 간단한 이미지 또는 더 짧은 애니메이션을 사용해 보세요.';
  }

  @override
  String get stickerCreateFailedMessage =>
      '스티커를 준비하는 중에 문제가 발생했습니다. 다른 파일을 시도하거나 잠시 후에 다시 시도해 주세요.';

  @override
  String get stickerUpdateFailedTitle => '이 스티커를 업데이트할 수 없습니다';

  @override
  String get moderationTimeoutFailed => '멤버 타임아웃에 실패했습니다. 다시 시도해 주세요.';

  @override
  String get moderationRemoveTimeoutFailed => '타임아웃을 해제하지 못했습니다. 다시 시도해 주세요.';

  @override
  String get moderationKickFailed => '멤버 추방에 실패했습니다. 다시 시도해 주세요.';

  @override
  String get moderationBanFailed => '멤버 차단에 실패했습니다. 다시 시도해 주세요.';

  @override
  String get transferOwnershipFailedTitle => '소유권 이전에 실패했습니다';

  @override
  String transferOwnershipFailedMessage(String username) {
    return '지금은 $username님에게 소유권을 이전할 수 없습니다.';
  }

  @override
  String get revokeBanFailedTitle => '차단을 해제할 수 없습니다';

  @override
  String get voiceModerationNoPermissionTitle => '권한이 없습니다';

  @override
  String get voiceModerationNoPermissionMessage => '이 멤버에게 이 작업을 수행할 권한이 없습니다.';

  @override
  String get voiceModerationLeftTitle => '통화에서 나갔습니다';

  @override
  String get voiceModerationLeftMessage => '이 멤버는 더 이상 음성 채팅에 연결되어 있지 않습니다.';

  @override
  String get voiceModerationUnknownMemberTitle => '멤버를 찾을 수 없음';

  @override
  String get voiceModerationUnknownMemberMessage =>
      '이 멤버는 더 이상 커뮤니티에 없습니다. 새로고침 후 다시 시도해 주세요.';

  @override
  String get voiceJoinTimedOut => '타임아웃 중에는 참여할 수 없습니다.';

  @override
  String get voiceJoinClaimAccount => '이 음성 채널에 참여하려면 계정을 등록하세요.';

  @override
  String get voiceJoinClaimAccountDirectCall =>
      '1:1 통화를 시작하거나 참여하려면 계정을 등록하세요.';

  @override
  String get voiceJoinUserLimit =>
      '이 음성 채널은 사용자 수 제한에 도달했습니다. 나중에 다시 시도하거나 다른 채널에 참여하세요.';

  @override
  String get voiceJoinConnectionLimit => '이 음성 채널의 연결 제한에 도달했습니다.';

  @override
  String get voiceJoinChannelUnavailable => '이 음성 채널을 더 이상 사용할 수 없습니다.';

  @override
  String get avatarUploadFailedTitle => '아바타를 업로드할 수 없습니다';

  @override
  String get bannerUploadFailedTitle => '배너를 업로드할 수 없습니다';

  @override
  String get animatedImageUseStatic => '대신 정적 이미지를 업로드하세요.';

  @override
  String get passkeyDeleteFailedTitle => '패스키를 삭제할 수 없습니다';

  @override
  String get premiumPaymentsUnavailableTitle => '결제를 이용할 수 없습니다';

  @override
  String get premiumPaymentsUnavailableMessage =>
      '결제가 일시적으로 불가능합니다. 잠시 후에 다시 시도해 주세요.';

  @override
  String get premiumNoSubscriptionTitle => '활성 구독 없음';

  @override
  String get premiumNoSubscriptionMessage =>
      '이 계정에서 활성 구독을 찾을 수 없습니다. 새로고침 후 다시 시도해 주세요.';

  @override
  String get premiumAlreadyCancelingTitle => '이미 취소 예정';

  @override
  String get premiumAlreadyCancelingMessage =>
      '구독은 이미 결제 기간이 끝날 때 취소되도록 설정되어 있습니다.';

  @override
  String get premiumNotCancelingTitle => '구독이 취소 예정 상태가 아닙니다';

  @override
  String get premiumNotCancelingMessage =>
      '구독이 취소되도록 설정되어 있지 않으므로 다시 활성화할 항목이 없습니다.';

  @override
  String get premiumCancelFailedTitle => '구독을 취소할 수 없습니다';

  @override
  String get premiumCancelFailedMessage =>
      '구독을 취소하는 중에 문제가 발생했습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get premiumReactivateFailedTitle => '구독을 다시 활성화할 수 없습니다';

  @override
  String get premiumReactivateFailedMessage =>
      '구독을 다시 활성화하는 중에 문제가 발생했습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get premiumRefundConfirmTitle => '최근 구매를 환불하시겠어요?';

  @override
  String get premiumRefundConfirmBody =>
      '가장 최근 청구서가 환불되고 관련 구독이 취소됩니다. 30일 동안은 직접 환불할 수 없습니다.';

  @override
  String get premiumRefundConfirm => '구매 환불';

  @override
  String get premiumRefundIssuedToast =>
      '환불을 처리했습니다. 내역에 반영되기까지 영업일 기준 며칠이 걸릴 수 있습니다.';

  @override
  String get premiumRefundOutsideWindowTitle => '환불 기간이 지났습니다';

  @override
  String get premiumRefundOutsideWindowMessage =>
      '가장 최근 구매는 환불 가능 기간이 지났습니다. 결제 관련 문제는 고객지원팀에 문의하세요.';

  @override
  String get premiumRefundCooldownTitle => '최근에 환불하셨습니다';

  @override
  String get premiumRefundCooldownMessage =>
      '최근에 셀프 환불을 사용하셨습니다. 쿨다운 기간이 끝나면 다시 환불할 수 있습니다.';

  @override
  String get premiumRefundNothingTitle => '환불할 항목 없음';

  @override
  String get premiumRefundNothingMessage => '이 계정에서 환불할 최근 구매 내역을 찾을 수 없습니다.';

  @override
  String get premiumRefundFailedTitle => '이 구매를 환불할 수 없습니다';

  @override
  String get premiumRefundFailedMessage =>
      '환불 처리 중 문제가 발생했습니다. 문제가 계속되면 고객지원팀에 문의하세요.';

  @override
  String get premiumVerifyEmailTitle => '먼저 이메일을 인증하세요';

  @override
  String premiumVerifyEmailBody(String productName) {
    return '$productName을(를) 구매하려면 먼저 이메일을 인증해야 합니다.';
  }

  @override
  String get premiumCheckoutBlockedTitle => '결제 이용 불가';

  @override
  String premiumCheckoutBlockedBody(String supportEmail) {
    return '이 계정은 결제가 차단되었습니다. 도움이 필요하시면 $supportEmail(으)로 문의하세요.';
  }

  @override
  String get premiumCheckoutBlockedBodySelfHosted => '이 계정의 결제가 차단되었습니다.';

  @override
  String splashGatewayUnreachable(String domain) {
    return '$domain에 연결할 수 없습니다. 인터넷 연결을 확인한 후 다시 시도해 주세요.';
  }

  @override
  String get appLockSettingTitle => '앱 잠금';

  @override
  String get appLockConfigure => '설정';

  @override
  String get appLockSettingDescription =>
      '선택한 시간 동안 백그라운드에 머문 뒤 OpenPak이 PIN을 요청합니다. 앱 잠금은 이 기기의 모든 계정에 적용됩니다.';

  @override
  String get appLockTimeoutLabel => '잠금 대기 시간';

  @override
  String get appLockTimeoutImmediately => '즉시';

  @override
  String get appLockTimeoutThirtySeconds => '30초';

  @override
  String get appLockTimeoutOneMinute => '1분';

  @override
  String get appLockTimeoutFiveMinutes => '5분';

  @override
  String get appLockTimeoutFifteenMinutes => '15분';

  @override
  String get appLockTimeoutOneHour => '1시간';

  @override
  String get appLockTurnOff => '앱 잠금 끄기';

  @override
  String get appLockTurnOffConfirmTitle => '앱 잠금을 끄시겠습니까?';

  @override
  String get appLockTurnOffConfirmBody => '이제 PIN을 입력하지 않고도 OpenPak을 열 수 있습니다.';

  @override
  String get appLockEnterCurrentPinTitle => 'PIN 입력';

  @override
  String appLockEnterCurrentPinSubtitle(int digits) {
    return '계속하려면 현재 $digits자리 PIN을 입력하세요.';
  }

  @override
  String get appLockSetPinTitle => 'PIN 설정';

  @override
  String appLockCreatePinSubtitle(int digits) {
    return '$digits자리 PIN을 설정하세요.';
  }

  @override
  String get appLockConfirmPinSubtitle => '확인을 위해 PIN을 다시 입력하세요';

  @override
  String get appLockPinMismatch => 'PIN이 일치하지 않습니다. 다시 시도해 주세요.';

  @override
  String get appLockTooManyAttemptsShort => '시도 횟수가 너무 많습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get appLockUnlockTitle => 'OpenPak 잠금 해제';

  @override
  String appLockUnlockSubtitlePin(int digits) {
    return '$digits자리 PIN을 입력하세요';
  }

  @override
  String appLockCooldownMessage(String time) {
    return '시도 횟수가 너무 많습니다. $time 후에 다시 시도해 주세요.';
  }

  @override
  String get appLockWrongPin => '잘못된 PIN입니다';

  @override
  String get appLockForgotPin => 'PIN을 잊으셨나요? 로그아웃';

  @override
  String get appLockSignOutConfirmTitle => '로그아웃하고 앱 잠금을 끄시겠습니까?';

  @override
  String get appLockSignOutConfirmBody => '이 기기의 모든 계정에서 로그아웃되며 앱 잠금이 해제됩니다.';

  @override
  String get appLockBiometricReason => 'OpenPak 잠금 해제';

  @override
  String get appLockPinFieldLabel => 'PIN';

  @override
  String get appLockBiometricFailed => '일치하지 않습니다. 다시 시도해 주세요.';

  @override
  String get appLockBiometricFaceId => 'Face ID';

  @override
  String get appLockBiometricFaceUnlock => '얼굴 잠금 해제';

  @override
  String get appLockBiometricFingerprint => '지문';

  @override
  String get appLockBiometricTouchId => 'Touch ID';

  @override
  String get appLockBiometricGeneric => '생체 인증';

  @override
  String appLockUseBiometric(String method) {
    return '$method 사용';
  }

  @override
  String appLockUnlockSubtitleWithBiometric(String method) {
    return '$method을(를) 사용하거나 PIN을 입력하세요';
  }

  @override
  String appLockBiometricSwitchLabel(String method) {
    return '$method(으)로 잠금 해제';
  }

  @override
  String get appLockSetPinButton => 'PIN 설정';

  @override
  String get appLockChangePinButton => 'PIN 변경';

  @override
  String get appLockRowDescription => 'OpenPak을 열 때 PIN 필요';

  @override
  String appLockRowDescriptionEnabled(String duration) {
    return '켜짐. 백그라운드에서 $duration 후 잠깁니다.';
  }

  @override
  String get appLockRowDescriptionEnabledImmediately =>
      '켜짐. OpenPak에서 나가면 즉시 잠깁니다.';

  @override
  String appLockRowDescriptionWithBiometric(String method) {
    return 'OpenPak을 열 때 PIN 또는 $method 필요';
  }

  @override
  String get appLockBiometricSwitchHint => 'PIN도 계속 사용할 수 있습니다';

  @override
  String appLockBiometricEither(String first, String second) {
    return '$first 또는 $second';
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
  String get oxygenUpdateAvailable => '업데이트 가능';

  @override
  String get oxygenUpdating => '업데이트 중…';

  @override
  String oxygenUpdatingProgress(int percent) {
    return '업데이트 중… $percent%';
  }

  @override
  String get desktopDownloadsView => '다운로드 보기';

  @override
  String desktopDownloadsViewActive(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '다운로드 $countString개 진행 중',
      one: '다운로드 $countString개 진행 중',
    );
    return '다운로드 보기. $_temp0';
  }

  @override
  String get desktopDownloadsTitle => '다운로드';

  @override
  String get desktopDownloadsClear => '목록 지우기';

  @override
  String get desktopDownloadsShowInFolder => '폴더에서 보기';

  @override
  String get desktopDownloadsCancel => '다운로드 취소';

  @override
  String get desktopDownloadsRemove => '목록에서 제거';

  @override
  String get desktopDownloadsCompleted => '완료됨';

  @override
  String get desktopDownloadsCancelled => '취소됨. 일부 다운로드된 파일이 삭제되었습니다.';

  @override
  String get desktopDownloadsFileMissing => '파일이 이동되었거나 삭제되었습니다.';

  @override
  String get desktopDownloadsFailed => '실패함';

  @override
  String get desktopDownloadsStarting => '시작 중';

  @override
  String desktopDownloadsProgress(String progress, String total) {
    return '$total 중 $progress';
  }

  @override
  String get desktopDownloadCompleteToast => '다운로드 완료';

  @override
  String desktopTrayShow(String productName) {
    return '$productName 표시';
  }

  @override
  String desktopTrayHide(String productName) {
    return '$productName 숨기기';
  }

  @override
  String desktopBadgeUnreadMessages(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '읽지 않은 메시지: $countString';
  }

  @override
  String get desktopTrayOpenSettings => '설정 열기';

  @override
  String get desktopTrayStatus => '상태';

  @override
  String get desktopTrayAccounts => '계정';

  @override
  String get desktopTrayMuteMic => '마이크 음소거';

  @override
  String get desktopTrayUnmuteMic => '마이크 음소거 해제';

  @override
  String get desktopTrayDeafen => '헤드셋 음소거';

  @override
  String get desktopTrayUndeafen => '헤드셋 음소거 해제';

  @override
  String desktopTrayDisconnectFrom(String channel) {
    return '$channel 연결 끊기';
  }

  @override
  String get desktopTrayDisconnectVoice => '음성 연결 끊기';

  @override
  String get desktopTrayCheckForUpdates => '업데이트 확인';

  @override
  String desktopTrayUpdateNow(String productName) {
    return '지금 $productName 업데이트';
  }

  @override
  String get desktopTrayCopyBuildInfo => '빌드 정보 복사';

  @override
  String desktopTrayRestart(String productName) {
    return '$productName 다시 시작';
  }

  @override
  String desktopTrayQuit(String productName) {
    return '$productName 종료';
  }

  @override
  String get userSettingsNavDesktop => '데스크톱';

  @override
  String get desktopSettingsWindowSectionTitle => '데스크톱 창';

  @override
  String get desktopSettingsShowTrayIcon => '시스템 트레이 아이콘 표시';

  @override
  String get desktopSettingsShowMenuBarIcon => '메뉴 막대 아이콘 표시';

  @override
  String get desktopSettingsMinimizeToTray => '트레이로 최소화';

  @override
  String get desktopSettingsMinimizeToMenuBar => '메뉴 막대로 최소화';

  @override
  String get desktopSettingsCloseToTray => '닫을 때 트레이로 최소화';

  @override
  String get desktopSettingsCloseToMenuBar => '닫을 때 메뉴 막대로 최소화';

  @override
  String get desktopSettingsLaunchAtLogin => '로그인 시 자동 실행';

  @override
  String get desktopSettingsStartMinimized => '최소화된 상태로 시작';

  @override
  String get desktopSettingsStartMinimizedTrayDescription =>
      '로그인 시 실행될 때 창을 열지 않고 시스템 트레이에서 시작합니다';

  @override
  String get desktopSettingsStartMinimizedMenuBarDescription =>
      '로그인 시 실행될 때 창을 열지 않고 메뉴 막대에서 시작합니다';

  @override
  String get desktopSettingsRememberWindowState => '창 크기 및 위치 기억';

  @override
  String get desktopSettingsColoredTrayIcon => '컬러 트레이 아이콘 사용';

  @override
  String get desktopSettingsColoredTrayIconDescription =>
      '작업 표시줄에 맞춘 단색 아이콘 대신 풀 컬러 아이콘을 표시합니다.';

  @override
  String get desktopSettingsUnreadLauncherBadge =>
      '읽지 않은 메시지가 있을 때 앱 아이콘에 배지 표시';

  @override
  String get desktopSettingsUnreadLauncherBadgeDescription =>
      'Linux 작업 표시줄에는 숫자만 표시할 수 있으므로 멘션이 없는 읽지 않은 메시지는 1로 표시됩니다. 멘션은 항상 실제 개수가 표시됩니다.';

  @override
  String get desktopSettingsDarkTaskbarBadge => '어두운 작업 표시줄 배지 사용';

  @override
  String get desktopSettingsDarkTaskbarBadgeDescription =>
      '작업 표시줄 버튼의 읽지 않은 메시지 배지를 빨간색 대신 어두운 회색으로 표시합니다.';

  @override
  String get desktopSettingsUseNativeTitleBar => '기본 제목 표시줄 사용';

  @override
  String get desktopSettingsRestartRequiredDescription => '앱을 다시 시작한 후에 적용됩니다.';

  @override
  String get desktopSettingsTrayIconColorTitle => '트레이 아이콘 색상';

  @override
  String get desktopSettingsTrayIconColorColoredNotice =>
      '여기에서 색상을 선택하려면 컬러 트레이 아이콘을 꺼주세요.';

  @override
  String get desktopSettingsTrayIconColorAuto => '작업 표시줄에 맞추기';

  @override
  String get desktopSettingsTrayIconColorAutoDescription =>
      '작업 표시줄 또는 패널 색상에 따라 흰색 또는 검은색을 자동으로 선택합니다.';

  @override
  String get desktopSettingsTrayIconColorWhite => '흰색';

  @override
  String get desktopSettingsTrayIconColorBlack => '검은색';

  @override
  String get desktopBadgeUnreadMessagesNoCount => '읽지 않은 메시지';

  @override
  String get notificationsInAppLabel => '앱 내 알림 표시';

  @override
  String get notificationsInAppDescription =>
      '앱을 사용하는 중에 새 메시지가 도착하면 화면 상단에 배너를 표시합니다.';

  @override
  String get inAppNotificationSemanticsHint =>
      '두 번 탭하여 엽니다. 왼쪽으로 스와이프하면 다음 알림을 봅니다.';

  @override
  String get notificationsUnreadMessageBadgeLabel => '읽지 않은 메시지 배지 사용';

  @override
  String get keybindActionPushToTalk => '눌러서 말하기';

  @override
  String get keybindActionPushToMute => '눌러서 음소거';

  @override
  String get keybindActionToggleVoiceActivity => '음성 감지 / 눌러서 말하기 전환';

  @override
  String get keybindRecorderSemanticLabel => '단축키 녹화';

  @override
  String get keybindRecorderRecording => '키 조합 또는 마우스 버튼을 누르세요…';

  @override
  String get keybindRecorderUnassigned => '할당되지 않음';

  @override
  String get keybindMouseButtonLeft => '마우스 왼쪽 버튼';

  @override
  String get keybindMouseButtonMiddle => '마우스 가운데 버튼';

  @override
  String get keybindMouseButtonRight => '마우스 오른쪽 버튼';

  @override
  String get keybindMouseButtonBack => '마우스 뒤로 버튼';

  @override
  String get keybindMouseButtonForward => '마우스 앞으로 버튼';

  @override
  String keybindMouseButtonNumber(int button) {
    return '마우스 버튼 $button';
  }

  @override
  String get keybindsCustomSectionTitle => '사용자 지정 단축키';

  @override
  String get keybindsCustomSectionDescription =>
      '나만의 단축키를 추가하세요. 사용자 지정 단축키는 동일한 작업의 기본 단축키를 대체합니다.';

  @override
  String get keybindsAddKeybind => '단축키 추가';

  @override
  String get keybindsRemoveKeybind => '단축키 제거';

  @override
  String get keybindsChooseAction => '작업 선택';

  @override
  String get keybindsDisableBuiltinLabel => '기본 단축키 비활성화';

  @override
  String get keybindsDisableBuiltinDescription => '사용자 지정 단축키만 작동합니다.';

  @override
  String get keybindsSyncAcrossDevicesLabel => '기기 간 단축키 동기화';

  @override
  String get keybindsSyncAcrossDevicesDescription =>
      '이 계정에 로그인된 모든 기기에서 동일한 사용자 지정 단축키와 눌러서 말하기 설정을 사용합니다.';

  @override
  String get audioAndVideoInputModeTitle => '입력 모드';

  @override
  String get audioAndVideoPushToTalkLabel => '눌러서 말하기';

  @override
  String get audioAndVideoPushToTalkDescription =>
      '앱에 포커스가 있고 눌러서 말하기 키를 누르고 있는 동안에만 마이크가 전송됩니다.';

  @override
  String get audioAndVideoPushToTalkKeybindLabel => '눌러서 말하기 단축키';

  @override
  String get audioAndVideoReleaseDelayLabel => '해제 지연 시간';

  @override
  String get audioAndVideoReleaseDelayDescription =>
      '키에서 손을 뗀 후 마이크가 켜져 있는 시간입니다.';

  @override
  String audioAndVideoReleaseDelayMilliseconds(int milliseconds) {
    return '${milliseconds}ms';
  }

  @override
  String audioAndVideoReleaseDelaySeconds(String seconds) {
    return '$seconds초';
  }

  @override
  String get audioAndVideoAutoActivityThresholdLabel => '음성 감지 임계값 자동 설정';

  @override
  String get audioAndVideoAutoActivityThresholdDescription =>
      '끄면 마이크가 전송되기 시작하는 소리 크기를 직접 지정할 수 있습니다.';

  @override
  String get audioAndVideoActivityThresholdLabel => '음성 감지 임계값';

  @override
  String get audioAndVideoActivityThresholdDescription =>
      '입력 음량이 이 수준을 넘으면 마이크가 전송됩니다. 마이크 테스트로 수준을 확인해 보세요.';

  @override
  String get audioAndVideoShowConnectionIdsLabel => '연결 ID 표시';

  @override
  String get audioAndVideoShowConnectionIdsDescription =>
      '음성 연결 패널에 연결 ID를 표시합니다. 통화 문제를 신고할 때 유용합니다.';

  @override
  String get advancedSettingDisableScreenSharePipLabel =>
      '화면 공유 PIP(화면 속 화면) 팝아웃 비활성화';

  @override
  String get advancedSettingScreenShareAv1OptInLabel => 'AV1 화면 공유 허용';

  @override
  String get advancedSettingScreenShareHevcOptInLabel =>
      'H.265 (HEVC) 화면 공유 허용';

  @override
  String get advancedSettingScreenShareOptInDescription =>
      '시청자에게 호환성 문제가 발생할 수 있으므로 기본적으로 꺼져 있습니다.';

  @override
  String get entranceSoundSectionTitle => '입장 사운드';

  @override
  String get entranceSoundSectionDescription =>
      '음성 채널에 참여할 때 모두에게 들리는 짧은 사운드를 재생합니다.';

  @override
  String get entranceSoundUnavailable => '계정에서 사용자 지정 입장 사운드를 사용할 수 없습니다.';

  @override
  String get entranceSoundLoadFailed => '입장 사운드를 불러오지 못했습니다.';

  @override
  String get entranceSoundUploadFailed =>
      '사운드를 업로드하지 못했습니다. 5.2초 이하의 MP3, OGG, M4A 또는 WAV 클립을 사용하세요.';

  @override
  String get entranceSoundUpdateFailed => '입장 사운드를 업데이트하지 못했습니다.';

  @override
  String get entranceSoundTooLarge => '파일 크기가 1MB를 초과합니다.';

  @override
  String get entranceSoundAppliesTo => '적용 대상';

  @override
  String get entranceSoundScopeGlobal => '모든 커뮤니티 및 DM';

  @override
  String get entranceSoundScopeGlobalDescription =>
      '별도로 지정된 커뮤니티나 DM 사운드가 없을 때 기본으로 사용됩니다.';

  @override
  String get entranceSoundScopeGuilds => '모든 커뮤니티';

  @override
  String get entranceSoundScopeGuildsDescription => '자체 사운드가 없는 커뮤니티에서 사용됩니다.';

  @override
  String get entranceSoundScopeDms => 'DM';

  @override
  String get entranceSoundScopeDmsDescription => '모든 DM 통화에 사용됩니다.';

  @override
  String get entranceSoundScopeGuildDescription => '이 커뮤니티에서만 사용됩니다.';

  @override
  String get entranceSoundNone => '사운드 없음';

  @override
  String entranceSoundDuration(String seconds) {
    return '$seconds초';
  }

  @override
  String get entranceSoundPreview => '사운드 재생';

  @override
  String get entranceSoundDelete => '라이브러리에서 삭제';

  @override
  String get entranceSoundUpload => '새로 업로드';

  @override
  String entranceSoundLibraryCount(int count, int max) {
    return '라이브러리: $count/$max';
  }

  @override
  String get streamerModeSectionTitle => '스트리머 모드';

  @override
  String get streamerModeSectionDescription =>
      '방송하거나 화면을 공유하는 동안 개인 정보를 숨기고 알림을 조용히 합니다.';

  @override
  String get streamerModeEnableLabel => '스트리머 모드 활성화';

  @override
  String get streamerModeAutoEnableLabel => '스트리머 모드 자동 활성화';

  @override
  String get streamerModeAutoEnableDescription =>
      'OBS 또는 XSplit이 실행 중일 때 자동으로 켜집니다.';

  @override
  String get streamerModeHidePersonalLabel => '개인 정보 숨기기';

  @override
  String get streamerModeHidePersonalDescription => '이메일, 프로필 연결 및 메모를 숨깁니다.';

  @override
  String get streamerModeHideInviteLinksLabel => '초대 링크 숨기기';

  @override
  String get streamerModeHideInviteLinksDescription =>
      '초대 링크가 화면에서 숨겨지지만 복사는 계속할 수 있습니다.';

  @override
  String get streamerModeDisableSoundsLabel => '모든 효과음 비활성화';

  @override
  String get streamerModeDisableNotificationsLabel => '알림 비활성화';

  @override
  String get streamerModeNagbarMessage => '스트리머 모드가 켜져 있습니다. 개인 정보가 숨겨집니다.';

  @override
  String get streamerModeNagbarDisable => '끄기';

  @override
  String get languageAndTimeRegionalFormatTitle => '지역 형식';

  @override
  String get languageAndTimeRegionalFormatDescription =>
      '날짜, 시간 및 숫자가 이 형식을 따릅니다. 가격은 결제 국가의 통화로 유지됩니다.';

  @override
  String get languageAndTimeRegionalFormatSearch => '형식 검색…';

  @override
  String get languageAndTimeRegionalFormatSameAsLanguage => '언어와 동일';

  @override
  String get languageAndTimeRegionalFormatSystem => '시스템 형식';

  @override
  String get languageAndTimeDateFormatTitle => '날짜 형식';

  @override
  String get languageAndTimeDateFormatAuto => '자동';

  @override
  String get languageAndTimeDateFormatIso => 'ISO 8601';

  @override
  String get languageAndTimeDateFormatDayFirst => '일/월/년';

  @override
  String get languageAndTimeDateFormatMonthFirst => '월/일/년';

  @override
  String get languageAndTimeFormatSyncFailed => '형식을 저장하지 못했습니다. 다시 시도해 주세요.';

  @override
  String get advancedSettingSequentialFileSendLabel => '파일 메시지 순서대로 전송';

  @override
  String get advancedSettingSequentialFileSendDescription =>
      '파일이 포함된 메시지가 보낸 순서대로 도착하도록 이전 업로드가 완료될 때까지 기다립니다.';

  @override
  String get advancedSettingKeepAttachmentsOnEmptyEditLabel =>
      '편집 시 텍스트를 비워도 첨부 파일 유지';

  @override
  String get advancedSettingKeepAttachmentsOnEmptyEditDescription =>
      '텍스트 없이 편집을 저장할 때 아무 작업도 하지 않는 대신 첨부 파일을 유지합니다.';

  @override
  String get advancedSettingDoubleClickActionsLabel => '메시지를 더블 클릭하여 편집 또는 답장';

  @override
  String get advancedSettingDoubleClickActionsDescription =>
      '내 메시지를 더블 클릭하면 편집하고, 다른 사람의 메시지를 더블 클릭하면 답장합니다.';

  @override
  String get messagesMediaConvertEmoticonsLabel => '텍스트 이모티콘을 이모지로 변환';

  @override
  String get messagesMediaConvertEmoticonsDescription =>
      '메시지를 보낼 때 :) 같은 텍스트를 🙂로 변환합니다.';

  @override
  String get languageAndTimeSpellcheckTitle => '맞춤법 검사';

  @override
  String get languageAndTimeSpellcheckLabel => '맞춤법 검사 사용';

  @override
  String get languageAndTimeSpellcheckDescription =>
      '메시지를 입력하는 동안 철자가 틀린 단어에 밑줄을 표시합니다.';

  @override
  String get securityPasskeyTwoFactorLabel => '2단계 인증으로 패스키 요구';

  @override
  String get securityPasskeyTwoFactorDescription =>
      '로그인할 때 비밀번호 입력 후 패스키를 요구합니다.';

  @override
  String get securityPasskeyTwoFactorFailed => '패스키 2단계 인증 설정을 업데이트하지 못했습니다.';

  @override
  String get advancedSettingShowHelpButtonLabel => '고객센터 버튼 표시';

  @override
  String get advancedSettingShowHelpButtonDescription =>
      '커뮤니티 목록 하단에 물음표 버튼을 표시합니다.';

  @override
  String get advancedSettingsCategoryExperimental => '실험실';

  @override
  String get advancedSettingHideBlockedMessagesLabel => '차단한 사용자의 메시지 숨기기';

  @override
  String get advancedSettingHideBlockedMessagesDescription =>
      '차단된 메시지를 접힌 행으로 표시하는 대신 채팅에서 완전히 숨깁니다.';

  @override
  String get accessibilityAnimateGifPickerLabel => 'GIF 선택기에서 GIF 자동 재생';

  @override
  String get guildVanityUrlTitle => '맞춤 URL';

  @override
  String get guildVanityUrlDescription => '커뮤니티에 맞춤 초대 링크를 설정하세요. 비워 두면 제거됩니다.';

  @override
  String get guildVanityUrlHint => 'my-community';

  @override
  String get guildVanityUrlSave => '저장';

  @override
  String guildVanityUrlUses(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count회 사용',
      one: '1회 사용',
    );
    return '$_temp0';
  }

  @override
  String get guildVanityUrlSaved => '맞춤 URL이 저장되었습니다.';

  @override
  String get guildVanityUrlRemoved => '맞춤 URL이 제거되었습니다.';

  @override
  String get guildVanityUrlSaveFailed => '맞춤 URL을 저장하지 못했습니다. 이미 사용 중일 수 있습니다.';

  @override
  String get guildVanityUrlLoadFailed => '맞춤 URL을 불러오지 못했습니다. 다시 시도해 주세요.';

  @override
  String get guildVanityUrlTooShort => '맞춤 URL은 최소 2자 이상이어야 합니다.';

  @override
  String get guildVanityUrlTooLong => '맞춤 URL은 최대 32자 이하여야 합니다.';

  @override
  String get guildVanityUrlInvalidCharacters =>
      '맞춤 URL에는 영문자, 숫자 및 그 사이의 하이픈만 사용할 수 있습니다.';

  @override
  String get operatorPassWallTitle => '운영자의 벽';

  @override
  String get operatorPassWallShowMeLabel => '벽에 내 프로필 표시';

  @override
  String get operatorPassWallSendChangesLabel => '프로필 변경 사항을 벽에 바로 반영';

  @override
  String get operatorPassWallReleaseListLabel => '연간 Operators 목록에 내 이름 추가';

  @override
  String get operatorPassWallReleaseListDescription =>
      '각 연간 목록은 OpenPak 릴리스 노트와 소스 코드 파일에 포함됩니다. 이전 버전이나 다른 사람이 만든 사본은 회수할 수 없습니다.';

  @override
  String get operatorPassLabsTitle => 'OpenPak Labs';

  @override
  String get operatorPassLabsDescription =>
      '패스를 사용하면 OpenPak Labs의 #operators 채널에 참여하여 셀프 호스팅, 봇 및 API에 대해 이야기할 수 있습니다.';

  @override
  String get operatorPassShowOperatorsLabel => '#operators 표시';

  @override
  String get operatorPassShowOperatorsDescription =>
      '이 옵션을 끄면 다시 켤 때까지 #operators 채널에 접근할 수 없게 됩니다.';

  @override
  String get operatorPassGreetingLabel => '#operators에서 환영 인사 받기';

  @override
  String get operatorPassGreetingDescription =>
      '패스가 발급되거나 이 옵션을 켠 직후 #operators에서 이름으로 한 번 환영 인사를 보내드립니다.';

  @override
  String get operatorPassUpdateFailed => 'Operator Pass 설정을 업데이트하지 못했습니다.';

  @override
  String get macPermissionMicrophone => '마이크';

  @override
  String get macPermissionCamera => '카메라';

  @override
  String get macPermissionScreenRecording => '화면 녹화';

  @override
  String get macPermissionInputMonitoring => '입력 모니터링';

  @override
  String get macPermissionMicrophonePurpose =>
      '통화에서 다른 사람이 회원님의 목소리를 들을 수 있습니다.';

  @override
  String get macPermissionCameraPurpose => '영상 통화에서 다른 사람이 회원님의 화면을 볼 수 있습니다.';

  @override
  String get macPermissionScreenRecordingPurpose => '화면이나 창을 공유할 수 있습니다.';

  @override
  String get macPermissionInputMonitoringPurpose =>
      '다른 앱을 사용하는 중에도 눌러서 말하기와 단축키가 작동합니다.';

  @override
  String get macPermissionAllow => '허용';

  @override
  String get macPermissionOpenSystemSettings => '시스템 설정 열기';

  @override
  String macPermissionQuitPromptAdvice(String productName) {
    return 'macOS에서 $productName을(를) 종료하고 다시 열지 묻는 경우 \'나중에\'를 선택하세요.';
  }

  @override
  String get macPermissionAllowed => '허용됨';

  @override
  String get macPermissionNotAllowed => '허용되지 않음';

  @override
  String get macPermissionNotNow => '나중에';

  @override
  String get macPermissionRelaunchToApply => '다시 실행하여 적용';

  @override
  String macPermissionProgress(int current, int total) {
    return '총 $total단계 중 $current단계';
  }

  @override
  String get macPermissionsSettingsTitle => 'macOS 권한';

  @override
  String macPermissionsSettingsDescription(String productName) {
    return '$productName이(가) 음성, 영상, 화면 공유 및 단축키에 사용하는 권한을 확인하세요.';
  }

  @override
  String audioAndVideoEnablePlatformPermission(String permissionName) {
    return '$permissionName 권한 활성화';
  }

  @override
  String audioAndVideoPushToTalkPermissionLimited(
    String productName,
    String permissionName,
  ) {
    return '$permissionName 권한을 활성화하기 전까지는 $productName에 포커스가 있을 때만 눌러서 말하기가 작동합니다.';
  }

  @override
  String get audioAndVideoPushToTalkGlobalDescription =>
      '눌러서 말하기 키를 누르고 있는 동안에만 마이크가 전송됩니다.';

  @override
  String get mediaPermissionBlockedMicrophoneTitle => '마이크 권한 필요';

  @override
  String get mediaPermissionBlockedCameraTitle => '카메라 권한 필요';

  @override
  String get mediaPermissionBlockedScreenTitle => '화면 녹화 권한 필요';

  @override
  String mediaPermissionBlockedMicrophoneBody(String productName) {
    return '$productName에 마이크 접근 권한이 필요합니다. 운영 체제의 개인정보 보호 설정에서 마이크 접근을 허용한 뒤 앱을 다시 시작하세요.';
  }

  @override
  String mediaPermissionBlockedCameraBody(String productName) {
    return '$productName에 카메라 접근 권한이 필요합니다. 운영 체제의 개인정보 보호 설정에서 카메라 접근을 허용한 뒤 앱을 다시 시작하세요.';
  }

  @override
  String mediaPermissionBlockedScreenBody(String productName) {
    return '$productName에 화면 녹화 접근 권한이 필요합니다. 운영 체제의 개인정보 보호 설정에서 화면 녹화를 허용한 뒤 앱을 다시 시작하세요.';
  }

  @override
  String get messageAuthorMenuMention => '멘션';

  @override
  String get messageAuthorMenuCopyWebhookId => '웹후크 ID 복사';

  @override
  String reactionTooltipReactedBy(String emojiName, String reactors) {
    return '$reactors님이 $emojiName 반응을 남겼습니다';
  }

  @override
  String reactionTooltipOthers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '외 $count명',
      one: '외 1명',
    );
    return '$_temp0';
  }

  @override
  String reactionTooltipListPair(String first, String second) {
    return '$first, $second';
  }

  @override
  String reactionTooltipListMany(String items, String last) {
    return '$items, $last';
  }

  @override
  String get reactionTooltipViewAll => '클릭하여 모든 반응 보기';

  @override
  String get emojiMenuFavorite => '이모티콘 즐겨찾기';

  @override
  String get emojiMenuUnfavorite => '이모티콘 즐겨찾기 해제';

  @override
  String get emojiMenuCopyUrl => '이모티콘 URL 복사';

  @override
  String get emojiMenuOpenInBrowser => '브라우저에서 이모티콘 열기';

  @override
  String get emojiMenuCopyId => '이모티콘 ID 복사';

  @override
  String get stickerMenuFavorite => '스티커 즐겨찾기';

  @override
  String get stickerMenuUnfavorite => '스티커 즐겨찾기 해제';

  @override
  String get stickerMenuCopyId => '스티커 ID 복사';

  @override
  String get stickerMenuCopyUrl => '스티커 URL 복사';

  @override
  String get stickerMenuOpenInBrowser => '브라우저에서 스티커 열기';

  @override
  String get emojiMenuCloneTo => '이모티콘 복제 대상…';

  @override
  String get stickerMenuCloneTo => '스티커 복제 대상…';

  @override
  String get expressionMenuEmojiSlotsFull => '이모티콘 슬롯 가득 참';

  @override
  String get expressionMenuStickerSlotsFull => '스티커 슬롯 가득 참';

  @override
  String emojiClonedToast(String sourceName, String targetName) {
    return ':$sourceName: 이모티콘을 $targetName(으)로 복제했습니다';
  }

  @override
  String stickerClonedToast(String stickerName, String targetName) {
    return '$stickerName 스티커를 $targetName(으)로 복제했습니다';
  }

  @override
  String get gifPickerImportFavorites => 'GIF 가져오기';

  @override
  String get gifPickerExportFavorites => 'GIF URL 내보내기';

  @override
  String get gifExportFailed => 'GIF URL을 내보내지 못했습니다';

  @override
  String get gifImportTitle => '즐겨찾기 GIF 가져오기';

  @override
  String get gifImportUrlsLabel => 'GIF URL';

  @override
  String get gifImportInstructions => '아래에 GIF URL을 한 줄에 하나씩 붙여넣으세요.';

  @override
  String get gifImportLimitReached => '즐겨찾기 GIF 한도에 도달했습니다.';

  @override
  String get gifImportStart => '가져오기';

  @override
  String get gifImportCancel => '가져오기 취소';

  @override
  String get gifImportClose => '닫기';

  @override
  String get gifImportDone => '완료';

  @override
  String get gifImportMore => '더 가져오기';

  @override
  String get gifImportBackground => '이 창을 닫아도 됩니다. 가져오기는 백그라운드에서 계속 진행됩니다.';

  @override
  String gifImportProgress(
    int processedCount,
    int totalCount,
    int importedCount,
  ) {
    return '가져오는 중… $processedCount / $totalCount 처리됨, $importedCount개 추가됨.';
  }

  @override
  String gifImportComplete(int importedCount) {
    String _temp0 = intl.Intl.pluralLogic(
      importedCount,
      locale: localeName,
      other: '가져오기 완료. GIF $importedCount개를 추가했습니다.',
      one: '가져오기 완료. GIF 1개를 추가했습니다.',
    );
    return '$_temp0';
  }

  @override
  String gifImportCompleteWithSkipped(int importedCount, int skippedCount) {
    String _temp0 = intl.Intl.pluralLogic(
      importedCount,
      locale: localeName,
      other:
          '가져오기 완료. GIF $importedCount개를 추가했고 $skippedCount개를 건너뛰었습니다(중복 또는 한도 초과).',
      one: '가져오기 완료. GIF 1개를 추가했고 $skippedCount개를 건너뛰었습니다(중복 또는 한도 초과).',
    );
    return '$_temp0';
  }

  @override
  String get mediaViewerDownload => '미디어 다운로드';

  @override
  String get mediaViewerRotateClockwise => '시계 방향으로 회전';

  @override
  String get mediaViewerRotateCounterclockwise => '반시계 방향으로 회전';

  @override
  String get mediaViewerResetPosition => '미디어 위치 초기화';

  @override
  String get keybindActionReplyAdjacent => '위 또는 아래 메시지에 답장';

  @override
  String get keybindActionEditAdjacent => '위 또는 아래의 내 메시지 편집';

  @override
  String get keybindActionToggleEmbeds => '임베드 숨기기 전환';

  @override
  String get chatMediaUrlCopied => 'URL이 클립보드에 복사되었습니다';

  @override
  String get chatMediaMoreActions => '추가 미디어 작업';

  @override
  String get chatMediaReverseImageSearch => '역방향 이미지 검색';

  @override
  String get chatMediaCopyAttachmentId => '첨부 파일 ID 복사';

  @override
  String get chatMessageRemoveReactions => '반응 제거';

  @override
  String get searchProviderDefaultHint => '기본값';

  @override
  String get searchProviderPickerWebSearchTitle => '웹 검색 공급자 선택';

  @override
  String get searchProviderPickerReverseImageTitle => '역방향 이미지 검색 공급자 선택';

  @override
  String get searchProviderPickerTranslationTitle => '번역 공급자 선택';

  @override
  String get searchProviderPickerWebSearchLabel => '웹 검색 공급자';

  @override
  String get searchProviderPickerReverseImageLabel => '역방향 이미지 검색 공급자';

  @override
  String get searchProviderPickerTranslationLabel => '번역 공급자';

  @override
  String searchProviderPickerWebSearchDescription(
    String productName,
    String settingsPath,
  ) {
    return '$productName에서 선택한 텍스트를 검색할 곳을 고르세요. 선택 사항은 기억되며 나중에 $settingsPath에서 변경하거나 직접 공급자를 추가할 수 있습니다.';
  }

  @override
  String searchProviderPickerReverseImageDescription(
    String productName,
    String settingsPath,
  ) {
    return '$productName에서 역방향 이미지 검색을 위해 이미지를 보낼 곳을 고르세요. 선택 사항은 기억되며 나중에 $settingsPath에서 변경하거나 직접 공급자를 추가할 수 있습니다.';
  }

  @override
  String searchProviderPickerTranslationDescription(
    String productName,
    String settingsPath,
  ) {
    return '$productName에서 선택한 텍스트를 번역하기 위해 보낼 곳을 고르세요. 선택 사항은 기억되며 나중에 $settingsPath에서 변경하거나 직접 공급자를 추가할 수 있습니다.';
  }

  @override
  String searchProviderPickerSettingsPath(String settings, String section) {
    return '$settings > $section';
  }

  @override
  String get searchProviderPickerSearchAction => '검색';

  @override
  String get chatMessageCopySelection => '복사';

  @override
  String get chatMessageSearchWeb => '웹에서 검색';

  @override
  String chatMediaCopy(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'image': '이미지 복사',
      'gif': 'GIF 복사',
      'gifv': 'GIF 복사',
      'video': '동영상 복사',
      'audio': '오디오 복사',
      'file': '링크 복사',
      'other': '미디어 복사',
    });
    return '$_temp0';
  }

  @override
  String chatMediaCopyLink(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'image': '이미지 링크 복사',
      'gif': 'GIF 링크 복사',
      'gifv': 'GIF 링크 복사',
      'video': '동영상 링크 복사',
      'audio': '오디오 링크 복사',
      'file': '파일 링크 복사',
      'other': '링크 복사',
    });
    return '$_temp0';
  }

  @override
  String chatMediaOpenLink(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'image': '이미지 링크 열기',
      'gif': 'GIF 링크 열기',
      'gifv': 'GIF 링크 열기',
      'video': '동영상 링크 열기',
      'audio': '오디오 링크 열기',
      'file': '파일 링크 열기',
      'other': '링크 열기',
    });
    return '$_temp0';
  }

  @override
  String chatMediaDownload(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'image': '이미지 다운로드',
      'gif': 'GIF 다운로드',
      'gifv': 'GIF 다운로드',
      'video': '동영상 다운로드',
      'audio': '오디오 다운로드',
      'file': '파일 다운로드',
      'other': '미디어 다운로드',
    });
    return '$_temp0';
  }

  @override
  String chatMessagePressShortcutToReact(String shortcut) {
    return '$shortcut 키를 눌러 반응하기';
  }

  @override
  String get railMenuMarkAllDmsRead => '모든 DM을 읽음으로 표시';

  @override
  String get railMenuShowInlineDmList => '인라인 DM 목록 표시';

  @override
  String get railMenuCollapseInlineDmList => '인라인 DM 목록 접기';

  @override
  String get railMenuShowUnreadDmCountWhenCollapsed => '접혔을 때 읽지 않은 DM 수 표시';

  @override
  String get railMenuShowIncomingFriendRequestCount => '받은 친구 요청 수 표시';

  @override
  String get railMenuMarkAllCommunitiesRead => '모든 커뮤니티를 읽음으로 표시';

  @override
  String get railMenuMuteDms => 'DM 알림 끄기';

  @override
  String get railMenuUnmuteDms => 'DM 알림 켜기';

  @override
  String get railMenuDmNotificationSettings => 'DM 알림 설정';

  @override
  String get railMenuDmPrivacySettings => 'DM 개인정보 보호 설정';

  @override
  String get railMenuIncomingCallsNobody => '수신 통화: 허용 안 함';

  @override
  String get railMenuIncomingCallsFriendsOnly => '수신 통화: 친구만';

  @override
  String get railMenuIncomingCallsEveryone => '수신 통화: 모든 사용자';

  @override
  String get railMenuGroupChatAddsNobody => '그룹 채팅 초대: 허용 안 함';

  @override
  String get railMenuGroupChatAddsFriendsOnly => '그룹 채팅 초대: 친구만';

  @override
  String get railMenuGroupChatAddsEveryone => '그룹 채팅 초대: 모든 사용자';

  @override
  String get railMenuHideHelpButton => '고객센터 버튼 숨기기';

  @override
  String get channelHeaderShowMembers => '멤버 표시';

  @override
  String get channelHeaderHideMembers => '멤버 숨기기';

  @override
  String get channelHeaderMembersUnavailable => '이 화면 너비에서는 멤버 목록을 사용할 수 없습니다';

  @override
  String chatInlineEditEscapeHint(String action) {
    return 'Esc 키로 $action';
  }

  @override
  String chatInlineEditEnterHint(String action) {
    return 'Enter 키로 $action';
  }

  @override
  String get chatInlineEditCancelAction => '취소';

  @override
  String get chatInlineEditSaveAction => '저장';

  @override
  String chatReplyJumpToMessage(String authorName) {
    return '$authorName님의 메시지로 이동';
  }

  @override
  String get composerPlusMenuOpen => '메뉴 열기';

  @override
  String get composerPlusUploadFile => '파일 업로드';

  @override
  String get composerPlusUploadAsFile => '메시지를 파일로 업로드';

  @override
  String get composerPlusSendGift => '선물 보내기';

  @override
  String get composerPlusSendVoiceMessage => '음성 메시지 보내기';

  @override
  String get composerPlusCustomize => '사용자 지정';

  @override
  String get composerPlusCannotUploadFiles => '이 채널에는 파일을 업로드할 수 없습니다.';

  @override
  String get composerPendingStickerRemove => '스티커 제거';

  @override
  String uploadDropTitle(String destination) {
    return '$destination에 업로드';
  }

  @override
  String uploadDropDirectTitle(String destination) {
    return '$destination에 바로 업로드';
  }

  @override
  String get uploadDropDescription =>
      '업로드하기 전에 메시지를 추가할 수 있습니다. Shift 키를 누른 채 놓으면 바로 업로드됩니다.';

  @override
  String get uploadDropDirectDescription => '미리 보기 없이 파일이 즉시 전송됩니다.';

  @override
  String get uploadDropSlowmodeDescription =>
      '업로드하기 전에 메시지를 추가할 수 있습니다. 슬로우 모드에서는 바로 업로드가 비활성화됩니다.';

  @override
  String get uploadDropDirectActive => '바로 업로드 활성화됨';

  @override
  String get uploadDropHoldHint => '누르고 있으면 즉시 업로드';

  @override
  String get userMenuViewProfile => '프로필 보기';

  @override
  String get userMenuMention => '멘션';

  @override
  String get userMenuMessage => '메시지 보내기';

  @override
  String get userMenuStartVoiceCall => '음성 통화 시작';

  @override
  String get userMenuAddNote => '메모 추가';

  @override
  String get userMenuChangeFriendNickname => '친구 별명 변경';

  @override
  String get userMenuInviteToCommunity => '커뮤니티에 초대';

  @override
  String get userMenuAddFriend => '친구 추가';

  @override
  String get userMenuFriendRequestSent => '친구 요청 보냄';

  @override
  String get userMenuAcceptFriendRequest => '친구 요청 수락';

  @override
  String get userMenuIgnoreFriendRequest => '친구 요청 무시';

  @override
  String get userMenuCancelFriendRequest => '친구 요청 취소';

  @override
  String get userMenuRemoveFriend => '친구 삭제';

  @override
  String get userMenuReportMessage => '메시지 신고';

  @override
  String get userMenuReportProfile => '프로필 신고';

  @override
  String get userMenuBlock => '차단';

  @override
  String get userMenuUnblock => '차단 해제';

  @override
  String get userMenuRemoveFromThread => '스레드에서 내보내기';

  @override
  String get userMenuDebugUser => '사용자 디버그';

  @override
  String get userMenuDebugMember => '멤버 디버그';

  @override
  String get userMenuCopyUserId => '사용자 ID 복사';

  @override
  String get confirmShiftSkipTipLabel => '팁:';

  @override
  String confirmShiftSkipTipBody(String key) {
    return '이 작업을 선택할 때 $key 키를 누르고 있으면 확인 창을 건너뛸 수 있습니다.';
  }

  @override
  String get confirmShiftKeyLabel => 'Shift';

  @override
  String get roleMenuCopyId => '역할 ID 복사';

  @override
  String get roleMenuDuplicate => '역할 복제';

  @override
  String roleDuplicateName(String name) {
    return '$name 사본';
  }

  @override
  String get userProfileEditNoteLabel => '메모 편집';

  @override
  String get userProfileLimitedNotice =>
      '이 사용자는 프로필을 제한했습니다. 친구가 아닌 사람에게는 일부 정보가 표시되지 않습니다.';

  @override
  String get userProfileVoiceInVoice => '음성 채널 참여 중';

  @override
  String get userProfileVoiceStreaming => '화면 공유 중';

  @override
  String get userProfileVoiceJoin => '음성 참여';

  @override
  String get userProfileVoiceOpen => '음성 열기';

  @override
  String get userProfileVoiceActivityCall => '통화';

  @override
  String userProfileVoiceOtherCalls(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '외 $count개의 다른 통화',
      one: '외 1개의 다른 통화',
    );
    return '$_temp0';
  }

  @override
  String get userProfileCopyAvatarUrl => '아바타 URL 복사';

  @override
  String get userProfileOpenAvatar => '브라우저에서 아바타 열기';

  @override
  String get userProfileReverseSearchAvatar => '아바타 역방향 이미지 검색';

  @override
  String get userProfileCopyBannerUrl => '배너 URL 복사';

  @override
  String get userProfileOpenBanner => '브라우저에서 배너 열기';

  @override
  String get userProfileReverseSearchBanner => '배너 역방향 이미지 검색';

  @override
  String get userProfileTabOverview => '개요';

  @override
  String userProfileTabMutualGroups(int count) {
    return '함께 있는 그룹 ($count)';
  }

  @override
  String userProfileTabMutualPlaces(int count) {
    return '함께 있는 공간 ($count)';
  }

  @override
  String userProfileGroupMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '멤버 $count명',
      one: '멤버 1명',
    );
    return '$_temp0';
  }

  @override
  String get userProfileVoiceNoPreview => '아직 미리 보기 없음';

  @override
  String get userProfileVoiceWatching => '시청 중';

  @override
  String get userProfileVoiceCannotJoin => '이 음성 채널에 참여할 수 없습니다';

  @override
  String get userProfileNotePlaceholder => '클릭하여 메모 추가';

  @override
  String get userProfileMutualPlacesTitle => '함께 있는 공간';

  @override
  String get userProfileMutualGroupsTitle => '함께 있는 그룹';

  @override
  String get keybindCheatsheetTitle => '단축키';

  @override
  String get keybindSectionAccounts => '계정';

  @override
  String get keybindActionSwitchVoiceChannel => '음성 채널 전환';

  @override
  String get keybindActionToggleDownloads => '다운로드 패널 전환';

  @override
  String get keybindActionOpenAccountSwitcher => '계정 전환기 열기';

  @override
  String get keybindActionSwitchAccountNext => '다음 계정으로 전환';

  @override
  String get keybindActionSwitchAccountPrevious => '이전 계정으로 전환';

  @override
  String get keybindActionSwitchAccountRecent => '최근 사용한 계정으로 돌아가기';

  @override
  String get keybindActionJumpOtherAccountMention => '다른 계정의 최신 멘션으로 이동';

  @override
  String get keybindActionSearchOtherAccounts => '다른 계정 검색';

  @override
  String keybindActionSwitchAccountSlot(int slot) {
    return '계정 $slot(으)로 전환';
  }

  @override
  String get keybindsNoOtherAccountMentions => '다른 계정에 새 멘션이 없습니다.';

  @override
  String get quickSwitcherSectionOtherAccounts => '다른 계정';

  @override
  String get quickSwitcherSearchingAllUsers => '모든 사용자 검색 중';

  @override
  String quickSwitcherSearchingCommunityUsers(String communityName) {
    return '$communityName의 사용자 검색 중';
  }

  @override
  String quickSwitcherAccountOnHost(String accountName, String host) {
    return '$host의 $accountName';
  }

  @override
  String get quickSwitcherAccountSessionExpired => '세션 만료됨';

  @override
  String get quickSwitcherSectionPreviousChannels => '이전 채널';

  @override
  String get quickSwitcherSectionUnreadChannels => '읽지 않은 채널';

  @override
  String get quickSwitcherSearchingTextChannels => '텍스트 채널 검색 중';

  @override
  String get quickSwitcherSearchingVoiceChannels => '음성 채널 검색 중';

  @override
  String get quickSwitcherSearchingCommunities => '커뮤니티 검색 중';

  @override
  String get quickSwitcherGoToMessage => '메시지로 이동';

  @override
  String get quickSwitcherOpenLink => '링크 열기';

  @override
  String get quickSwitcherSearchingPeople => '사용자 검색 중...';

  @override
  String quickSwitcherSuggestionForQuery(
    String query,
    String label,
    int position,
    int count,
  ) {
    return '$query 자동 완성 추천: $label, 총 $count개 중 $position번째';
  }

  @override
  String quickSwitcherSuggestion(String label, int position, int count) {
    return '자동 완성 추천: $label, 총 $count개 중 $position번째';
  }

  @override
  String quickSwitcherResultPosition(int position, int count) {
    return '총 $count개 중 $position번째';
  }

  @override
  String get quickSwitcherRecentChannelsEmpty => '최근 방문한 채널이 여기에 표시됩니다';

  @override
  String get quickSwitcherNoOtherAccounts => '로그인된 다른 계정이 없습니다';

  @override
  String get keybindsMoreOptions => '추가 단축키 옵션';

  @override
  String get keybindsCustomOptions => '사용자 지정 단축키 옵션';

  @override
  String get keybindsSetCustom => '사용자 지정 단축키 설정';

  @override
  String keybindsSetCustomFor(String label) {
    return '\"$label\"의 사용자 지정 단축키 설정';
  }

  @override
  String get keybindsDisableBuiltin => '기본 단축키 비활성화';

  @override
  String get keybindsReEnableBuiltin => '기본 단축키 다시 활성화';

  @override
  String get keybindsResetToBuiltin => '기본값으로 재설정';

  @override
  String keybindsResetActionToBuiltin(String label) {
    return '\"$label\"을(를) 기본값으로 재설정';
  }

  @override
  String get keybindsAddAnotherCustom => '다른 사용자 지정 단축키 추가';

  @override
  String get keybindsGlobalKeybind => '전역 단축키';

  @override
  String get keybindsDeleteKeybind => '단축키 삭제';

  @override
  String get keybindsResetToDefaults => '기본값으로 초기화';

  @override
  String get keybindsResetAllTitle => '모든 단축키를 초기화하시겠습니까?';

  @override
  String get keybindsResetAllDescription =>
      '모든 사용자 지정 단축키가 삭제되고 기본 단축키가 모두 다시 활성화됩니다. 이 작업은 되돌릴 수 없습니다.';

  @override
  String keybindsConflictsWith(String label) {
    return '$label과(와) 충돌함';
  }

  @override
  String get keybindsUnassignedAction => '(할당되지 않음)';

  @override
  String get keybindsNoCustomYet => '아직 사용자 지정 단축키가 없습니다.';

  @override
  String get keybindsNoCustomMatch => '검색 결과와 일치하는 사용자 지정 단축키가 없습니다.';

  @override
  String get keybindsNoDefaultsMatch => '검색 결과와 일치하는 단축키가 없습니다.';

  @override
  String get keybindsChipOverridden => '재정의됨';

  @override
  String get keybindsChipDisabled => '비활성화됨';

  @override
  String get keybindsChipUnassigned => '할당되지 않음';

  @override
  String get keybindsPausedWhileRecording => '녹화하는 동안 단축키가 일시 중지됩니다.';

  @override
  String get keybindRecorderClear => '단축키 지우기';

  @override
  String get keybindsChooseActionHint => '작업을 선택하세요.';

  @override
  String get accountSwitcherSlotHint => '1~9 키를 눌러 바로 전환할 수 있습니다.';

  @override
  String get accountSwitcherOpenHint => '언제든지 다음 단축키로 열기:';

  @override
  String get accountSwitcherManageHint => '관리할 계정을 선택하거나 계정을 드래그하여 순서를 변경하세요.';

  @override
  String get accountSwitcherDone => '완료';

  @override
  String get accountSwitcherCurrentAccount => '현재 계정';

  @override
  String accountSwitcherSlotPosition(int slot) {
    return '$slot 키 누르기';
  }

  @override
  String get accountSwitcherMoveLeft => '왼쪽으로 이동';

  @override
  String get accountSwitcherMoveRight => '오른쪽으로 이동';

  @override
  String accountSwitcherMoved(String displayName, int position, int count) {
    return '$displayName 계정을 총 $count개 중 $position번 위치로 이동했습니다';
  }

  @override
  String get accountSwitcherSearch => '계정 검색';

  @override
  String accountSwitcherNoMatches(String query) {
    return '\"$query\"와(과) 일치하는 계정이 없습니다.';
  }

  @override
  String userAreaPushToTalkOn(String pushToTalkHint) {
    return '눌러서 말하기가 켜져 있습니다. 말하려면 $pushToTalkHint 키를 누르고 있으세요.';
  }

  @override
  String get userAreaPushToTalkOnNoKey =>
      '눌러서 말하기가 켜져 있습니다. 말하려면 눌러서 말하기 키를 누르고 있으세요.';

  @override
  String get voiceMutedByModerators => '관리자에 의해 마이크 음소거됨';

  @override
  String get voiceDeafenedByModerators => '관리자에 의해 헤드셋 음소거됨';

  @override
  String get voiceNoSpeakPermission => '이 채널에서는 말할 수 없습니다';

  @override
  String get voiceMenuInputProfile => '입력 프로필';

  @override
  String get voiceMenuInputLevel => '입력 음량';

  @override
  String get voiceMenuVideoSettings => '비디오 설정';

  @override
  String get voiceMenuPreviewCamera => '카메라 미리 보기';

  @override
  String get voiceMenuShowMyScreenShare => '내 화면 공유 표시';

  @override
  String get voiceMenuVoiceRegionFailed => '음성 지역을 변경하지 못했습니다.';

  @override
  String get voiceMenuMoveTo => '이동 대상…';

  @override
  String get voiceMenuSwitchTo => '전환 대상…';

  @override
  String get voiceMenuMuteEntranceSound => '입장 사운드 음소거';

  @override
  String get voiceMenuEntranceSoundVolume => '입장 사운드 음량';

  @override
  String get voiceMenuDisableVideoLocally => '이 기기에서 비디오 끄기';

  @override
  String get voiceMenuShowNonVideoParticipants => '비디오 없는 참가자 표시';

  @override
  String voiceMenuDevices(int count) {
    return '기기 ($count)';
  }

  @override
  String get voiceMenuThisDevice => '이 기기';

  @override
  String get voiceMenuDesktopDevice => '데스크톱';

  @override
  String get voiceMenuMobileDevice => '모바일';

  @override
  String get voiceMenuMuteDevice => '기기 마이크 음소거';

  @override
  String get voiceMenuDeafenDevice => '기기 헤드셋 음소거';

  @override
  String get voiceMenuTurnOffDeviceCamera => '기기 카메라 끄기';

  @override
  String get voiceMenuTurnOffDeviceStream => '기기 스트림 끄기';

  @override
  String get voiceMenuDisconnectDevice => '기기 연결 끊기';

  @override
  String get voiceMenuCopyDeviceId => '기기 ID 복사';

  @override
  String voiceMenuExpandDevices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '다른 기기 $count개 펼치기',
      one: '다른 기기 1개 펼치기',
    );
    return '$_temp0';
  }

  @override
  String get voiceMenuCollapseDevices => '기기 접기';

  @override
  String get voiceStreamDoubleClickTip => '시청하려면 사용자를 더블 클릭하세요.';

  @override
  String get voicePipResize => 'PIP 크기 조절';

  @override
  String get voicePipDisableScreenSharePopouts => '화면 공유 PIP 팝아웃 비활성화';

  @override
  String get voicePipDisableScreenSharePopoutsTitle =>
      '화면 공유 PIP 팝아웃을 비활성화하시겠습니까?';

  @override
  String voicePipDisableScreenSharePopoutsDescription(String settingsPath) {
    return '화면 공유 PIP 팝아웃이 자동으로 열리지 않게 됩니다. 나중에 $settingsPath에서 다시 켤 수 있습니다.';
  }

  @override
  String get voicePipDisableScreenSharePopoutsConfirm => '팝아웃 비활성화';

  @override
  String get voiceScreenShareShareAudio => '오디오 공유';

  @override
  String get voiceScreenSharePreviewsEnabled => '화면 공유 미리 보기가 활성화되어 있습니다.';

  @override
  String get voiceScreenSharePreviewsDisabled => '화면 공유 미리 보기가 비활성화되어 있습니다.';

  @override
  String get voiceScreenSharePreviewsDisable => '비활성화';

  @override
  String get voiceScreenSharePreviewsEnable => '활성화';

  @override
  String get voiceScreenSharePreviewsLearnMore => '화면 공유 미리 보기에 대해 알아보기';

  @override
  String get voiceScreenSharePreviewsTitle => '화면 공유 미리 보기';

  @override
  String get voiceScreenSharePreviewsToggleDescription =>
      '화면 공유의 미리 보기 프레임을 업로드합니다.';

  @override
  String voiceScreenSharePreviewsInfoGuild(String productName) {
    return '미리 보기가 활성화되면 이 음성 채널에 연결할 권한이 있는 사람들이 시청하기 전에 썸네일을 볼 수 있도록 $productName이(가) 화면 공유의 JPEG 프레임을 주기적으로 업로드합니다.';
  }

  @override
  String voiceScreenSharePreviewsInfoGroupDm(String productName) {
    return '미리 보기가 활성화되면 이 그룹 DM의 다른 사람들이 시청하기 전에 썸네일을 볼 수 있도록 $productName이(가) 화면 공유의 JPEG 프레임을 주기적으로 업로드합니다.';
  }

  @override
  String voiceScreenSharePreviewsInfoDm(String productName) {
    return '미리 보기가 활성화되면 이 DM의 상대방이 시청하기 전에 썸네일을 볼 수 있도록 $productName이(가) 화면 공유의 JPEG 프레임을 주기적으로 업로드합니다.';
  }

  @override
  String voiceScreenSharePreviewsPrivacyGuild(String productName) {
    return '미리 보기 이미지는 전달을 위해 $productName에 임시로 저장되며 종단간 암호화되지 않습니다. 채널 연결 권한은 필요하지만, 스트림을 직접 시청하지 않아도 썸네일을 볼 수 있습니다.';
  }

  @override
  String voiceScreenSharePreviewsPrivacyGroupDm(String productName) {
    return '미리 보기 이미지는 전달을 위해 $productName에 임시로 저장되며 종단간 암호화되지 않습니다. 이 그룹 DM의 멤버는 스트림을 직접 시청하지 않아도 썸네일을 볼 수 있습니다.';
  }

  @override
  String voiceScreenSharePreviewsPrivacyDm(String productName) {
    return '미리 보기 이미지는 전달을 위해 $productName에 임시로 저장되며 종단간 암호화되지 않습니다. 썸네일용 화면 공유 프레임이 업로드되는 것을 원하지 않으면 미리 보기를 비활성화하세요.';
  }

  @override
  String get voiceScreenSharePreviewsDisableBody =>
      '미리 보기를 비활성화하면 이후 미리 보기 업로드가 중단됩니다. 기존 미리 보기 이미지는 스트림이 종료되거나 새로고침될 때까지 표시될 수 있습니다.';

  @override
  String get stageAudienceHeading => '청취 중';

  @override
  String get stageNotStarted => '이 스테이지는 아직 시작되지 않았습니다';

  @override
  String get stageEnded => '이 스테이지는 종료되었습니다';

  @override
  String get stageJoin => '참여';

  @override
  String get stageStart => '스테이지 시작';

  @override
  String get stageEnd => '스테이지 종료';

  @override
  String get stageEndConfirmTitle => '스테이지를 종료하시겠습니까?';

  @override
  String get stageEndConfirmBody => '스테이지에 있는 모든 사용자의 연결이 끊어집니다.';

  @override
  String get stageEditTopic => '주제 변경';

  @override
  String get stageTopicLabel => '주제';

  @override
  String get stageTopicPlaceholder => '다음 업데이트에 대해 무엇이든 물어보세요';

  @override
  String get stageTopicRequired => '주제는 비워 둘 수 없습니다.';

  @override
  String stageTopicTooLong(int max) {
    return '주제는 $max자 이하로 입력해 주세요.';
  }

  @override
  String get stageNotifyEveryone => '이 커뮤니티의 모든 멤버 멘션';

  @override
  String get stageNotifyEveryoneDescription => '스테이지가 시작되면 모든 멤버에게 알림이 전송됩니다.';

  @override
  String get stageSaveTopic => '저장';

  @override
  String get stageRequestToSpeak => '손 들기';

  @override
  String get stageCancelRequest => '손 내리기';

  @override
  String get stageMoveToAudience => '청중으로 이동';

  @override
  String get stageInviteToSpeak => '발언자로 초대';

  @override
  String get stageCancelInvite => '초대 취소';

  @override
  String get stageDismissRequest => '거절';

  @override
  String get stageInvitedStatus => '발언자로 초대됨';

  @override
  String get stageSpeakersFull => '스테이지 발언자 정원이 가득 찼습니다.';

  @override
  String get stageRequestQueueFull => '현재 발언을 요청하는 사람이 너무 많습니다.';

  @override
  String get stageNotLive => '이 스테이지는 진행 중이 아닙니다.';

  @override
  String get stageUnavailable => '현재 이 커뮤니티에서는 스테이지를 사용할 수 없습니다.';

  @override
  String get stageNotInStage => '이 멤버는 더 이상 스테이지에 있지 않습니다.';

  @override
  String get stageRequestClock =>
      '기기의 시계가 너무 앞서 있습니다. 날짜와 시간을 확인한 후 다시 손을 들어 주세요.';

  @override
  String get stageJoinFull => '현재 이 스테이지가 가득 찼습니다. 잠시 후 다시 시도해 주세요.';

  @override
  String get stageJoinClientUnsupported =>
      '이 연결에서는 아직 스테이지에 참여할 수 없습니다. OpenPak을 다시 시작한 후 시도해 주세요.';

  @override
  String get channelTypeStage => '스테이지';

  @override
  String get stageChannelLabel => '스테이지 채널';

  @override
  String get createChannelTypeStageDescription => '많은 청중을 대상으로 토크와 이벤트를 진행합니다';

  @override
  String get channelA11yStageKind => '스테이지 채널';

  @override
  String get channelA11yStageLive => '라이브';

  @override
  String duplicateChannelStageHelper(String channel) {
    return '새 스테이지 채널은 $channel의 권한, 참가자 제한 및 비트레이트를 그대로 사용합니다.';
  }

  @override
  String systemStageStartedWithTopic(String username, String topic) {
    return '$username님이 $topic 스테이지를 시작했습니다.';
  }

  @override
  String systemStageStarted(String username) {
    return '$username님이 스테이지를 시작했습니다.';
  }

  @override
  String systemStageEnded(String username) {
    return '$username님이 스테이지를 종료했습니다.';
  }

  @override
  String systemStageEndedWithTopic(String username, String topic) {
    return '$username님이 $topic 스테이지를 종료했습니다.';
  }

  @override
  String get systemStageEndedAutomatically => '스테이지가 종료되었습니다.';

  @override
  String systemStageEndedAutomaticallyWithTopic(String topic) {
    return '$topic 스테이지가 종료되었습니다.';
  }

  @override
  String systemStageSpeaker(String username) {
    return '$username님이 이제 스테이지에 올라와 있습니다.';
  }

  @override
  String systemStageRaiseHand(String username) {
    return '$username님이 손을 들었습니다.';
  }

  @override
  String systemStageTopic(String username, String topic) {
    return '$username님이 스테이지 주제를 $topic(으)로 변경했습니다.';
  }

  @override
  String get permissionRequestToSpeak => '발언 요청';

  @override
  String get permissionRequestToSpeakDescription =>
      '스테이지 채널에서 발언을 요청할 수 있습니다. 스테이지 관리자가 발언자를 결정합니다.';

  @override
  String get permissionRequestToSpeakChannelDescription =>
      '이 스테이지에서 발언을 요청할 수 있습니다. 스테이지 관리자가 발언자를 결정합니다.';

  @override
  String get permissionModerateStage => '스테이지 관리';

  @override
  String get permissionModerateStageDescription =>
      '멤버가 스테이지 채널에서 발언자를 초대하고, 청중으로 이동시키며, 주제를 변경하고 스테이지를 시작하거나 종료할 수 있습니다. 채널을 편집하거나 삭제할 수는 없습니다.';

  @override
  String get permissionModerateStageChannelDescription =>
      '멤버가 이 스테이지에서 발언자를 초대하고, 청중으로 이동시키며, 주제를 변경하고 스테이지를 시작하거나 종료할 수 있습니다. 채널을 편집하거나 삭제할 수는 없습니다.';

  @override
  String get permissionCategoryStage => '스테이지';

  @override
  String get auditLogActionStageInstanceCreate => '스테이지 시작됨';

  @override
  String get auditLogActionStageInstanceUpdate => '스테이지 업데이트됨';

  @override
  String get auditLogActionStageInstanceDelete => '스테이지 종료됨';

  @override
  String auditLogSummaryStageInstanceCreate(String actor, String channel) {
    return '$actor님이 $channel에서 스테이지를 시작했습니다.';
  }

  @override
  String auditLogSummaryStageInstanceUpdate(String actor, String channel) {
    return '$actor님이 $channel의 스테이지를 업데이트했습니다.';
  }

  @override
  String auditLogSummaryStageInstanceDelete(String actor, String channel) {
    return '$actor님이 $channel의 스테이지를 종료했습니다.';
  }

  @override
  String get stageJoinAsSpeaker => '발언자로 참여';

  @override
  String get stageJoinAsAudience => '청중으로 참여';

  @override
  String stageAudienceCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString명 청취 중',
      one: '$countString명 청취 중',
      zero: '아직 청취 중인 사람이 없습니다',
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
      other: '$countString명 발언 중',
      one: '$countString명 발언 중',
    );
    return '$_temp0';
  }

  @override
  String get stageSpeakersHeading => '발언자';

  @override
  String get stageNobodySpeaking => '스테이지에 발언자가 없습니다.';

  @override
  String get stageNobodyListening => '아직 청취 중인 사람이 없습니다';

  @override
  String get stageWaitingToStart => '스테이지가 시작되기를 기다리는 중입니다.';

  @override
  String get stageEndedEmpty => '이 스테이지는 종료되었습니다.';

  @override
  String stageOneSpeaking(String name) {
    return '$name님이 말하는 중';
  }

  @override
  String stageTwoSpeaking(String first, String second) {
    return '$first님과 $second님이 말하는 중';
  }

  @override
  String stageManySpeaking(String first, String second, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString명',
      one: '$countString명',
    );
    return '$first님, $second님 외 $_temp0이 말하는 중';
  }

  @override
  String get stageSpeakOnStage => '스테이지에 올라가기';

  @override
  String get stageAcceptInvite => '스테이지에 올라가기';

  @override
  String get stageDeclineInvite => '계속 듣기';

  @override
  String get stageMute => '스테이지 음소거';

  @override
  String get stageUnmute => '스테이지 음소거 해제';

  @override
  String get stageMoreOptions => '추가 스테이지 옵션';

  @override
  String get stageRoleListening => '청취 중';

  @override
  String get stageRoleHandRaised => '손 들음';

  @override
  String get stageRoleSpeaker => '발언자';

  @override
  String get stageRequestsToSpeak => '손 든 사용자';

  @override
  String get stageNoRequests => '아직 요청이 없습니다';

  @override
  String get stageNoRequestsDescription => '청취자가 손을 들면 여기에 표시됩니다.';

  @override
  String get stageAllowRequests => '누구나 손 들기 허용';

  @override
  String get stageShowRequests => '요청 표시';

  @override
  String get stageHideRequests => '요청 숨기기';

  @override
  String get stageInviteSent => '초대를 보냈습니다';

  @override
  String get stageRaiseHandDisabled => '손 들기가 비활성화되어 있습니다';

  @override
  String get stageLeaveTheStage => '스테이지에서 내려가기';

  @override
  String get stageEndForEveryone => '모든 사용자에 대해 스테이지 종료';

  @override
  String get stageEndConfirmStayBody =>
      '발언 중인 모든 사용자가 청취 상태로 돌아가며 아무도 연결이 끊어지지 않습니다.';

  @override
  String get stageEndTooTitle => '스테이지도 함께 종료하시겠습니까?';

  @override
  String get stageEndTooBody => '스테이지에 남아 있는 마지막 관리자입니다.';

  @override
  String get stageJustDisconnect => '아니요, 연결만 끊기';

  @override
  String get stageDisconnectAndEnd => '연결 끊고 종료';

  @override
  String get stageInvitedNotice => '관리자가 회원님을 스테이지로 초대했습니다';

  @override
  String stageAudienceInvitedLabel(String name) {
    return '$name, 발언자로 초대됨';
  }

  @override
  String stageAudienceHandLabel(String name) {
    return '$name, 손 들음';
  }

  @override
  String get stageModeratorsOnlyLine => '스테이지 관리자만 이 내용을 볼 수 있습니다.';

  @override
  String get stageDismissMessage => '메시지 숨기기';

  @override
  String stageCollapseSection(String section) {
    return '$section 접기';
  }

  @override
  String stageExpandSection(String section) {
    return '$section 펼치기';
  }

  @override
  String stageInvitedNotification(String channel, String topic) {
    return '관리자가 $topic 주제에 대해 이야기하도록 $channel의 스테이지로 회원님을 초대했습니다.';
  }

  @override
  String stageInvitedNotificationNoTopic(String channel) {
    return '관리자가 $channel의 스테이지로 회원님을 초대했습니다.';
  }

  @override
  String get stageMovedToAudienceToast => '관리자가 회원님을 청중으로 이동했습니다.';

  @override
  String get stageStartDescription => '스테이지가 시작되면 누구나 청취할 수 있습니다.';

  @override
  String get stageJoinWithoutStarting => '먼저 마이크 확인';

  @override
  String get stageJoinWithoutStartingDescription => '라이브를 시작하지 않고 참여합니다.';

  @override
  String get stageJoinAndWait => '지금 참여하여 대기할 수 있습니다.';

  @override
  String get stageChat => '채팅';

  @override
  String get stageFullScreen => '전체 화면';

  @override
  String get stageExitFullScreen => '전체 화면 종료';

  @override
  String stageSpeakerTileLabel(String name) {
    return '$name, 스테이지 발언자';
  }

  @override
  String stageSpeakerTileMutedLabel(String name) {
    return '$name, 스테이지 발언자, 음소거됨';
  }

  @override
  String get stageModerator => '스테이지 관리자';

  @override
  String get stageLiveNow => '스테이지 진행 중';

  @override
  String get stageListenIn => '들으러 가기';

  @override
  String get stageLiveCardDismiss => '이 스테이지 숨기기';

  @override
  String stageSpeakerAndOthers(String name, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString명',
      one: '$countString명',
    );
    return '$name님 외 $_temp0';
  }

  @override
  String stageCurrentlySpeaking(String name) {
    return '$name님이 스테이지에 있습니다.';
  }

  @override
  String stagePeopleSpeaking(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString명이 스테이지에 있습니다.',
      one: '$countString명이 스테이지에 있습니다.',
    );
    return '$_temp0';
  }

  @override
  String get stageInvite => '초대';

  @override
  String get stageInAStage => '스테이지 참여 중';

  @override
  String get stageOpen => '스테이지 열기';

  @override
  String get stageCantJoin => '이 스테이지에 참여할 수 없습니다';

  @override
  String get stageJoinConfirmBody => '청취자로 이 스테이지에 참여하시겠습니까?';

  @override
  String stageOtherDevicesPrompt(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '이미 다른 기기 $countString대에서 이 스테이지에 참여 중입니다. 어떻게 하시겠습니까?',
      one: '이미 다른 기기 $countString대에서 이 스테이지에 참여 중입니다. 어떻게 하시겠습니까?',
    );
    return '$_temp0';
  }

  @override
  String stageOtherDevicesLimitPrompt(int limit) {
    String _temp0 = intl.Intl.pluralLogic(
      limit,
      locale: localeName,
      other: '이 스테이지에서 허용되는 $limit개의 연결을 모두 사용 중입니다. 이 기기로 전환하거나 취소하세요.',
      one: '이미 다른 기기에서 이 스테이지에 참여 중입니다. 이 기기로 전환하거나 취소하세요.',
    );
    return '$_temp0';
  }

  @override
  String get a11yRecording => '녹음 중';

  @override
  String a11yMoreOptionsFor(String name) {
    return '$name의 추가 옵션';
  }

  @override
  String get a11yMoreOptions => '추가 옵션';

  @override
  String get a11yOpensMenu => '메뉴를 엽니다';

  @override
  String get channelA11yTextKind => '텍스트 채널';

  @override
  String get channelA11yVoiceKind => '음성 채널';

  @override
  String get channelA11yAnnouncementKind => '공지 채널';

  @override
  String get channelA11yForumKind => '포럼';

  @override
  String get channelA11yMediaKind => '미디어 채널';

  @override
  String get channelA11yLinkKind => '링크';

  @override
  String get channelA11yThreadKind => '스레드';

  @override
  String get channelA11yPrivateThreadKind => '비공개 스레드';

  @override
  String get channelA11yAgeRestricted => '연령 제한';

  @override
  String get channelA11yPrivate => '비공개';

  @override
  String get channelA11yCannotConnect => '연결할 수 없음';

  @override
  String get channelA11yEncrypted => '종단간 암호화됨';

  @override
  String get channelA11yTyping => '누군가 입력 중';

  @override
  String get channelA11yConnected => '연결됨';

  @override
  String channelA11yVoiceCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '음성 채널에 $countString명 있음',
      one: '음성 채널에 1명 있음',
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

    return '음성 채널에 $limitString명 중 $countString명 있음';
  }

  @override
  String get a11yPopup => '팝업';

  @override
  String navA11yStageCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '스테이지에 $countString명 있음',
      one: '스테이지에 1명 있음',
    );
    return '$_temp0';
  }

  @override
  String get navA11yCameraOn => '카메라 켜짐';

  @override
  String get messageA11yEdited => '편집됨';

  @override
  String get messageA11yPinned => '고정됨';

  @override
  String get messageA11ySilent => '무음';

  @override
  String messageA11yReactions(String list) {
    return '반응: $list';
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
    return '링크 열기: $target';
  }

  @override
  String messageA11yViewProfile(String name) {
    return '$name님의 프로필 보기';
  }

  @override
  String messageA11yNewMessagesLoaded(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '메시지 $countString개를 더 불러왔습니다',
      one: '메시지 1개를 더 불러왔습니다',
    );
    return '$_temp0';
  }

  @override
  String messageA11yDateDivider(String date) {
    return '$date 메시지';
  }

  @override
  String get settingsA11yColorHue => '색조';

  @override
  String settingsA11yColorHueValue(int degrees) {
    final intl.NumberFormat degreesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String degreesString = degreesNumberFormat.format(degrees);

    return '$degreesString도';
  }

  @override
  String get settingsA11yColorArea => '채도 및 명도';

  @override
  String settingsA11yColorAreaValue(int saturation, int brightness) {
    final intl.NumberFormat saturationNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String saturationString = saturationNumberFormat.format(saturation);
    final intl.NumberFormat brightnessNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String brightnessString = brightnessNumberFormat.format(brightness);

    return '채도 $saturationString%, 명도 $brightnessString%';
  }

  @override
  String get settingsA11yColorBrighter => '명도 높이기';

  @override
  String get settingsA11yColorDarker => '명도 낮추기';

  @override
  String get pickerA11ySkinToneDefault => '기본 피부색';

  @override
  String get pickerA11ySkinToneLight => '밝은 피부색';

  @override
  String get pickerA11ySkinToneMediumLight => '약간 밝은 피부색';

  @override
  String get pickerA11ySkinToneMedium => '중간 피부색';

  @override
  String get pickerA11ySkinToneMediumDark => '약간 어두운 피부색';

  @override
  String get pickerA11ySkinToneDark => '어두운 피부색';

  @override
  String get pickerA11ySkinTone => '피부색';

  @override
  String get pickerA11yEmojiPicker => '이모티콘 선택기';

  @override
  String pickerA11yReactWith(String emoji) {
    return '$emoji 반응 남기기';
  }

  @override
  String pickerA11yRemoveStickerNamed(String name) {
    return '$name 스티커 제거';
  }

  @override
  String get pickerA11yExpand => '펼치기';

  @override
  String get pickerA11yCollapse => '접기';

  @override
  String pickerA11yFavoritedItem(String name) {
    return '$name, 즐겨찾기';
  }

  @override
  String pickerA11ySavedMediaItem(String name, String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'image': '$name, 이미지',
      'gif': '$name, GIF',
      'video': '$name, 동영상',
      'audio': '$name, 오디오',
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

    return '사진, 총 $totalString개 중 $positionString번째';
  }

  @override
  String pickerA11yGalleryVideo(int position, int total) {
    final intl.NumberFormat positionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String positionString = positionNumberFormat.format(position);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '동영상, 총 $totalString개 중 $positionString번째';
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

    return '동영상, $duration, 총 $totalString개 중 $positionString번째';
  }

  @override
  String get navA11yCommunityOptionsHint => '커뮤니티 옵션을 엽니다';

  @override
  String composerA11yUploading(String filename) {
    return '$filename 업로드 중';
  }

  @override
  String composerA11yUploadComplete(String filename) {
    return '$filename 업로드 완료';
  }

  @override
  String composerA11yUploadFailed(String filename) {
    return '업로드 실패: $filename';
  }

  @override
  String composerA11yReplyingTo(String name) {
    return '$name님에게 답장하는 중';
  }

  @override
  String get composerA11yEditingMessage => '메시지 편집 중';

  @override
  String composerA11ySuggestionCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '추천 항목 $countString개',
      one: '추천 항목 1개',
      zero: '추천 항목 없음',
    );
    return '$_temp0';
  }

  @override
  String get composerA11yRecordVoiceMessage => '음성 메시지 녹음';

  @override
  String get composerA11yRecordVoiceMessageHint => '핸즈프리 녹음을 시작합니다';

  @override
  String get voiceA11yAnnounceConnecting => '음성 채널에 연결하는 중';

  @override
  String get voiceA11yAnnouncePoorConnection => '연결 상태 불안정';

  @override
  String get voiceA11yAnnounceConnectionRecovered => '연결 상태가 개선되었습니다';

  @override
  String voiceA11yAnnounceCameraOn(String name) {
    return '$name님이 카메라를 켰습니다';
  }

  @override
  String voiceA11yAnnounceCameraOff(String name) {
    return '$name님이 카메라를 껐습니다';
  }

  @override
  String voiceA11yAnnounceScreenShareStarted(String name) {
    return '$name님이 화면 공유를 시작했습니다';
  }

  @override
  String voiceA11yAnnounceScreenShareStopped(String name) {
    return '$name님이 화면 공유를 중지했습니다';
  }

  @override
  String get voiceA11yAnnounceDeafened => '헤드셋 음소거됨';

  @override
  String get voiceA11yAnnounceUndeafened => '헤드셋 음소거 해제됨';

  @override
  String get stageA11yNowSpeaker => '이제 스테이지 발언자입니다';

  @override
  String get stageA11yNowAudience => '이제 청중 상태입니다';

  @override
  String get stageA11yHandLowered => '손을 내렸습니다';

  @override
  String get stageA11yRequestDeclined => '발언 요청이 거절되었습니다';

  @override
  String get stageA11yInviteDeclined => '초대를 거절했습니다';

  @override
  String get stageA11yInviteWithdrawn => '발언 초대가 취소되었습니다';

  @override
  String stageA11yLive(String topic) {
    return '스테이지가 진행 중입니다: $topic';
  }

  @override
  String stageA11yTopicChanged(String topic) {
    return '스테이지 주제가 $topic(으)로 변경되었습니다';
  }

  @override
  String stageA11yRaisedHand(String name) {
    return '$name님이 손을 들었습니다';
  }

  @override
  String stageA11yRaisedHands(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString명이 손을 들었습니다',
      one: '$countString명이 손을 들었습니다',
    );
    return '$_temp0';
  }

  @override
  String stageA11yInviteSentTo(String name) {
    return '$name님에게 초대를 보냈습니다';
  }

  @override
  String stageA11yMovedToAudienceName(String name) {
    return '$name님이 청중으로 이동했습니다';
  }

  @override
  String stageA11yInviteToSpeak(String name) {
    return '$name님을 발언자로 초대';
  }

  @override
  String stageA11yMoveToAudience(String name) {
    return '$name님을 청중으로 이동';
  }

  @override
  String stageA11yCancelInvite(String name) {
    return '$name님의 초대 취소';
  }

  @override
  String stageA11yDismissRequest(String name) {
    return '$name님의 요청 거절';
  }

  @override
  String get stageA11yYou => '나';

  @override
  String stageA11yHeadingCount(String label, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$label, $countString명';
  }

  @override
  String stageA11yTitleLive(String title) {
    return '$title, 라이브';
  }

  @override
  String stageA11yLiveStageHeading(String name) {
    return '$name, 라이브 스테이지';
  }

  @override
  String get stageA11yLoadingListeners => '청취자 불러오는 중';

  @override
  String get stageA11yDismissInvite => '초대 닫기';

  @override
  String stageA11yLiveCard(String topic, String channel) {
    return '스테이지 진행 중, $topic, $channel';
  }

  @override
  String get stageA11yNowLive => '스테이지가 진행 중입니다';

  @override
  String settingsA11yPermissionStateButton(String permission, String state) {
    return '$permission, $state';
  }

  @override
  String get settingsA11yMoveUp => '위로 이동';

  @override
  String get settingsA11yMoveDown => '아래로 이동';

  @override
  String get messageA11yReadSpoilers => '스포일러 읽기';

  @override
  String navA11yPendingFriendRequests(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '대기 중인 친구 요청 $countString개',
      one: '대기 중인 친구 요청 1개',
    );
    return '$_temp0';
  }

  @override
  String get navA11yPinned => '고정됨';

  @override
  String get navA11yBotTag => '봇';

  @override
  String get navA11yKindUser => '사용자';

  @override
  String get navA11yKindGroupDm => '그룹 메시지';

  @override
  String get navA11yKindCommunity => '커뮤니티';

  @override
  String get navA11yKindAccount => '계정';

  @override
  String navA11yQuickSwitcherResultCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '결과 $countString개',
      one: '결과 1개',
    );
    return '$_temp0';
  }

  @override
  String get settingsA11yLocked => '잠김';

  @override
  String get settingsA11yShowPresets => '프리셋 표시';

  @override
  String get settingsA11yLevelSilent => '무음';

  @override
  String get settingsA11yLevelLow => '낮음';

  @override
  String get settingsA11yLevelMedium => '보통';

  @override
  String get settingsA11yLevelHigh => '높음';

  @override
  String get voiceA11yConnectionGood => '양호';

  @override
  String get voiceA11yConnectionFair => '보통';

  @override
  String get voiceA11yConnectionPoor => '불안정';

  @override
  String voiceA11yConnectionQuality(String quality, int latency) {
    final intl.NumberFormat latencyNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String latencyString = latencyNumberFormat.format(latency);

    return '연결 상태: $quality, ${latencyString}ms';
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

    return '총 $countString페이지 중 $pageString페이지';
  }

  @override
  String get voiceA11yStageMediaBlocked => '지금 이 스테이지에서는 사용할 수 없습니다';

  @override
  String get voiceControlVideoNoPermission => '이 채널에서는 카메라를 켤 수 없습니다';

  @override
  String get voiceControlScreenShareNoPermission => '이 채널에서는 화면을 공유할 수 없습니다';

  @override
  String settingsA11yKeybindRecordFor(String action) {
    return '$action 단축키 녹화';
  }

  @override
  String settingsA11yKeybindClearFor(String action) {
    return '$action 단축키 지우기';
  }

  @override
  String get settingsA11yKeybindEnabled => '단축키 활성화됨';

  @override
  String settingsA11yKeybindEnabledFor(String action) {
    return '$action 단축키 활성화됨';
  }

  @override
  String get settingsA11yExpressionName => '이름';

  @override
  String settingsA11yRename(String name) {
    return '$name 이름 변경';
  }

  @override
  String get voiceA11yPipMoveTopLeft => '왼쪽 상단으로 이동';

  @override
  String get voiceA11yPipMoveTopRight => '오른쪽 상단으로 이동';

  @override
  String get voiceA11yPipMoveBottomLeft => '왼쪽 하단으로 이동';

  @override
  String get voiceA11yPipMoveBottomRight => '오른쪽 하단으로 이동';

  @override
  String voiceA11yScreenOf(String name) {
    return '$name님의 화면';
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
    return '$sound 음량';
  }

  @override
  String get voiceA11yYou => '나';

  @override
  String get voiceA11yCameraOn => '카메라 켜짐';

  @override
  String get voiceA11ySharingScreen => '화면 공유 중';

  @override
  String get voiceA11yFocused => '집중 보기 중';

  @override
  String get voiceA11yMuteStream => '스트림 음소거';

  @override
  String voiceA11yMuteStreamOf(String name) {
    return '$name님의 스트림 음소거';
  }

  @override
  String get settingsWallpaperPresetSlate => '슬레이트';

  @override
  String get settingsWallpaperPresetNavy => '네이비';

  @override
  String get settingsWallpaperPresetForest => '포레스트';

  @override
  String get settingsWallpaperPresetBurgundy => '버건디';

  @override
  String get settingsWallpaperPresetPlum => '플럼';

  @override
  String get settingsWallpaperPresetTeal => '틸';

  @override
  String get settingsWallpaperPresetCharcoal => '차콜';

  @override
  String get settingsWallpaperPresetIndigo => '인디고';

  @override
  String get settingsWallpaperPresetDusk => '더스크';

  @override
  String get settingsWallpaperPresetOcean => '오션';

  @override
  String get settingsWallpaperPresetEmber => '엠버';

  @override
  String get settingsWallpaperPresetAurora => '오로라';

  @override
  String get settingsWallpaperPresetMidnight => '미드나이트';

  @override
  String get settingsWallpaperPresetGrape => '그레이프';

  @override
  String get navA11yMoveUp => '위로 이동';

  @override
  String get navA11yMoveDown => '아래로 이동';

  @override
  String get navA11yAddToFolder => '폴더에 추가…';

  @override
  String get navA11yChooseFolder => '폴더 선택';

  @override
  String get navA11yRemoveFromFolder => '폴더에서 제거';

  @override
  String get navA11yFolder => '폴더';

  @override
  String get navA11yFolderContainsCurrent => '현재 커뮤니티 포함됨';

  @override
  String get navA11yInvitesPaused => '초대 일시 중지됨';

  @override
  String get navA11yGuildVoiceActive => '음성 채널에 멤버 있음';

  @override
  String get navA11yGuildStreaming => '화면 공유 중';

  @override
  String get navA11yGuildVideoActive => '비디오 켜짐';

  @override
  String get navA11yGuildStageLive => '스테이지 라이브 진행 중';

  @override
  String get navA11yUnreadMentions => '멘션';

  @override
  String get navA11yJumpToUnreadAbove => '위의 읽지 않은 항목으로 이동';

  @override
  String get navA11yJumpToUnreadBelow => '아래의 읽지 않은 항목으로 이동';

  @override
  String get navA11yShowChat => '채팅 표시';

  @override
  String get navA11yWindowMinimize => '최소화';

  @override
  String get navA11yWindowMaximize => '최대화';

  @override
  String get navA11yWindowRestore => '이전 크기로 복원';

  @override
  String get navA11yFilterActive => '필터 적용됨';

  @override
  String navA11yPage(int page) {
    final intl.NumberFormat pageNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String pageString = pageNumberFormat.format(page);

    return '$pageString페이지';
  }

  @override
  String get navA11yMorePages => '페이지 더 보기';

  @override
  String get navA11yViewFullProfile => '전체 프로필을 엽니다';

  @override
  String get navA11yProfileBanner => '프로필 배너';

  @override
  String get navA11ySignInPage => '로그인 페이지';

  @override
  String get navA11yAllPermissions => '모든 권한';

  @override
  String get uiA11yEightCharacterCodeHint => '8자리 코드';

  @override
  String mediaA11yHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString시간',
      one: '1시간',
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
      other: '$countString분',
      one: '1분',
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
      other: '$countString초',
      one: '1초',
    );
    return '$_temp0';
  }

  @override
  String mediaA11yPositionOfDuration(String position, String duration) {
    return '$duration 중 $position';
  }

  @override
  String get mediaA11ySeekBar => '재생 위치';

  @override
  String mediaA11yPlayVideoNamed(String name) {
    return '동영상 재생: $name';
  }

  @override
  String mediaA11yGridImage(String name, int position, int total) {
    final intl.NumberFormat positionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String positionString = positionNumberFormat.format(position);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$name, 총 $totalString개 중 $positionString번째 이미지';
  }

  @override
  String mediaA11yGridVideo(String name, int position, int total) {
    final intl.NumberFormat positionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String positionString = positionNumberFormat.format(position);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$name, 총 $totalString개 중 $positionString번째 동영상';
  }

  @override
  String chatA11yReactionChip(String emoji, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '반응 $countString개',
      one: '반응 1개',
    );
    return '$emoji, $_temp0';
  }

  @override
  String get chatA11yShowWhoReacted => '반응한 사용자 보기';

  @override
  String get chatA11ySpoilerRevealed => '스포일러 표시됨';

  @override
  String get chatA11ySpoilerHidden => '스포일러, 숨겨짐';

  @override
  String get mediaA11yEmbedImage => '이미지';

  @override
  String mediaA11yEmbedImageNamed(String title) {
    return '이미지: $title';
  }

  @override
  String get uiA11yShowDetails => '세부 정보 표시';

  @override
  String uiA11yEmojiNamed(String name) {
    return '$name 이모티콘';
  }

  @override
  String get uiA11yRecoveryKeyHint => '4자씩 8개 그룹으로 구성된 32자리 키';

  @override
  String forumA11yReactionCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '반응 $countString개',
      one: '반응 1개',
    );
    return '$_temp0';
  }

  @override
  String get forumA11yYouReacted => '내가 반응함';

  @override
  String get forumA11yRemoveReaction => '기본 반응 제거';

  @override
  String get uiColorHexHelper => '16진수 색상 코드를 입력하거나 선택기를 사용하세요.';

  @override
  String get uiColorInvalid => '잘못된 색상입니다. #FF5733 같은 16진수 값을 입력해 보세요.';

  @override
  String voiceA11yStreamVolumeMuted(int value) {
    final intl.NumberFormat valueNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String valueString = valueNumberFormat.format(value);

    return '음소거됨, $valueString%';
  }

  @override
  String get voiceA11yPages => '페이지';

  @override
  String voiceA11yPipWidth(int width) {
    final intl.NumberFormat widthNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String widthString = widthNumberFormat.format(width);

    return '너비 $widthString픽셀';
  }

  @override
  String get navA11yConnectionVerified => '인증됨';

  @override
  String get navA11yConnectionUnverified => '미인증';

  @override
  String get stageDeclineInviteToSpeak => '발언 초대 거절';

  @override
  String stageJoinChannelLabel(String channel) {
    return '$channel 참여';
  }

  @override
  String get stageStartTitle => '스테이지를 시작할까요?';

  @override
  String get stageStartSubtitle => '채널 목록과 스테이지 화면에 주제가 표시됩니다.';

  @override
  String stageInvitedDialogBody(String channel) {
    return '$channel의 모든 사람이 회원님의 목소리를 들을 수 있습니다.';
  }

  @override
  String get stageMusicTurnOff => '음악 끄기';

  @override
  String get stageMusicTurnOn => '음악 켜기';

  @override
  String get stageMusicLive => '스테이지가 진행 중일 때는 음악이 꺼집니다';

  @override
  String get stageMusicDeafened => '헤드셋이 음소거된 동안에는 음악이 꺼집니다';

  @override
  String get stageMusicMicOn => '마이크가 켜져 있는 동안에는 음악이 꺼집니다';

  @override
  String get stageMusicStreamer => '스트리머 모드에서는 음악이 꺼집니다';

  @override
  String get stageMusicMenu => '배경 음악';

  @override
  String get stageShowMyOwnCamera => '내 카메라 표시';

  @override
  String get stageNobodyOnStageLine => '스테이지에 발언자가 없습니다';

  @override
  String stageTwoSpeakers(String first, String second) {
    return '$first님과 $second님';
  }

  @override
  String get stageLiveCardOpenStage => '스테이지 열기';

  @override
  String get stageLiveCardViewing => '이 스테이지 보는 중';

  @override
  String get stageLiveCardListening => '청취 중';

  @override
  String get stageLiveCardOnStage => '스테이지 발언 중';

  @override
  String get stageLiveCardShowAgain => '다시 표시';

  @override
  String stageLiveCardEndedAt(String time) {
    return '$time에 종료됨';
  }

  @override
  String get stageLiveCardHidden => '목록에서 숨겨짐';

  @override
  String get stageLiveCardNoTopic => '아직 주제 없음';

  @override
  String get stageLiveCardJoining => '참여 중…';

  @override
  String get stageWelcomeTitle => '청취자로 참여했습니다';

  @override
  String get stageWelcomeBody =>
      '지금은 청취 상태로 참여해 있습니다. 발언하고 싶으면 손을 들어 주세요. 관리자가 스테이지로 초대할 수 있습니다.';

  @override
  String get stageWelcomeConfirm => '청취 시작';

  @override
  String get stageInStageStatus => '스테이지 참여 중';

  @override
  String get stagePanelVideo => '비디오';

  @override
  String get stagePanelScreen => '화면';

  @override
  String get stageCameraSpeakersOnly => '스테이지 발언자만 카메라를 켤 수 있습니다';

  @override
  String get stageScreenSpeakersOnly => '스테이지 발언자만 화면을 공유할 수 있습니다';

  @override
  String get stageWaitingTitle => '스테이지 시작 대기 중';

  @override
  String get stageWaitingModerator => '준비가 되면 라이브를 시작하세요.';

  @override
  String get stageWaitingListener => '관리자가 곧 스테이지를 시작합니다.';

  @override
  String stageWaitingOne(String name) {
    return '$name님이 대기 중';
  }

  @override
  String stageWaitingTwo(String first, String second) {
    return '$first님과 $second님이 대기 중';
  }

  @override
  String stageWaitingMany(String name, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString명',
      one: '$countString명',
    );
    return '$name님 외 $_temp0이 대기 중';
  }

  @override
  String get settingsAlwaysShowCallControlsLabel => '통화 컨트롤 항상 표시';

  @override
  String get settingsAlwaysShowCallControlsDescription =>
      '통화 중 유휴 상태가 되어도 통화 컨트롤과 타일 버튼을 숨기지 않고 화면에 계속 표시합니다.';

  @override
  String get navA11yTyping => '입력 중';

  @override
  String get composerPlusCreatePoll => '투표 만들기';

  @override
  String get pollCreateTitle => '투표 만들기';

  @override
  String get pollCreatePost => '게시';

  @override
  String get pollCreateQuestionLabel => '질문';

  @override
  String get pollCreateQuestionHint => '무엇을 물어보고 싶나요?';

  @override
  String get pollCreateQuestionRequired => '질문을 입력하세요.';

  @override
  String get pollCreateAnswersLabel => '선택지';

  @override
  String pollCreateAnswerHint(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return '선택지 $numberString';
  }

  @override
  String get pollCreateAnswerRequired => '선택지를 하나 이상 추가하세요.';

  @override
  String get pollCreateAddAnswer => '선택지 추가';

  @override
  String pollCreateRemoveAnswer(int number) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return '선택지 $numberString 삭제';
  }

  @override
  String get pollCreateAddEmoji => '이모티콘 추가';

  @override
  String get pollCreateAddEmojiToQuestion => '질문에 이모티콘 추가';

  @override
  String get pollCreateChangeEmoji => '이모티콘 변경';

  @override
  String get pollCreateRemoveEmoji => '이모티콘 제거';

  @override
  String get pollCreateDurationLabel => '기간';

  @override
  String get pollCreateAllowMultiple => '복수 선택 허용';

  @override
  String get pollCreateVotesLabel => '투표 공개 여부';

  @override
  String get pollCreateVotesPublic => '공개';

  @override
  String get pollCreateVotesAnonymous => '익명';

  @override
  String get pollCreateMoreOptions => '옵션 더 보기';

  @override
  String get pollCreateShowResultsLabel => '결과 표시 시점';

  @override
  String get pollCreateResultsAlways => '항상';

  @override
  String get pollCreateResultsAlwaysHint => '투표가 진행되는 동안 누구나 득표수를 볼 수 있습니다.';

  @override
  String get pollCreateResultsAfterVoting => '투표 후';

  @override
  String get pollCreateResultsAfterVotingHint => '투표를 완료하면 득표수를 볼 수 있습니다.';

  @override
  String get pollCreateResultsAfterEnd => '투표 종료 후';

  @override
  String get pollCreateResultsAfterEndHint => '투표가 끝날 때까지 득표수가 숨겨집니다.';

  @override
  String get pollCreateResultsSummaryAlways => '결과 항상 표시';

  @override
  String get pollCreateResultsSummaryAfterVoting => '투표 후 결과 표시';

  @override
  String get pollCreateResultsSummaryAfterEnd => '투표 종료 후 결과 표시';

  @override
  String pollCreateSummaryWithMultiple(String results) {
    return '$results, 복수 선택 허용';
  }

  @override
  String get pollCreateSettingsFixed => '게시한 후에는 이 설정을 변경할 수 없습니다.';

  @override
  String pollDurationHours(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString시간',
      one: '$countString시간',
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
      other: '$countString일',
      one: '$countString일',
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
      other: '$countString주',
      one: '$countString주',
    );
    return '$_temp0';
  }

  @override
  String get pollSelectOneAnswer => '선택지 1개를 고르세요';

  @override
  String get pollSelectMultipleAnswers => '선택지를 1개 이상 고르세요';

  @override
  String get pollPrivacyPublic =>
      '공개 투표입니다. 이 채널의 모든 사람이 회원님의 투표 내역을 볼 수 있습니다.';

  @override
  String get pollPrivacyModerators =>
      '익명 투표입니다. 관리자는 회원님의 투표 내역을 볼 수 있지만 다른 멤버는 볼 수 없습니다.';

  @override
  String get pollPrivacyAnonymous =>
      '익명 투표입니다. 다른 멤버와 관리자 모두 회원님의 투표 내역을 볼 수 없습니다.';

  @override
  String get pollPrivacyAnonymousGroup =>
      '익명 투표입니다. 이 그룹의 다른 사람들은 회원님의 투표 내역을 볼 수 없습니다.';

  @override
  String get pollPrivacySmallGroup =>
      '소규모 그룹에서는 득표수 변화만으로 누구에게 투표했는지 드러날 수 있습니다.';

  @override
  String get pollResultsAfterVoting => '투표한 후에 결과가 표시됩니다.';

  @override
  String get pollResultsAfterEnd => '투표가 종료된 후에 결과가 표시됩니다.';

  @override
  String get pollClosed => '투표 종료됨';

  @override
  String get pollVote => '투표하기';

  @override
  String get pollRemoveVote => '투표 취소';

  @override
  String get pollShowResults => '결과 보기';

  @override
  String get pollGoBack => '돌아가기';

  @override
  String pollShowVoters(String answer) {
    return '$answer 투표자 보기';
  }

  @override
  String get pollYourVote => '내 투표';

  @override
  String get pollWinningAnswer => '최다 득표';

  @override
  String get pollTiedForMostVotes => '공동 최다 득표';

  @override
  String pollVoteCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString표',
      one: '$countString표',
    );
    return '$_temp0';
  }

  @override
  String get pollNoVotesYet => '아직 투표 없음';

  @override
  String pollAnswerVotes(String answer, String votes) {
    return '$answer, $votes';
  }

  @override
  String get pollLessThanAMinuteLeft => '1분 미만 남음';

  @override
  String pollMinutesLeft(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString분 남음',
      one: '$countString분 남음',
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
      other: '$countString시간 남음',
      one: '$countString시간 남음',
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
      other: '$countString일 남음',
      one: '$countString일 남음',
    );
    return '$_temp0';
  }

  @override
  String get pollEnd => '지금 투표 종료';

  @override
  String get pollEndTitle => '지금 투표를 종료하시겠습니까?';

  @override
  String get pollEndBody => '투표가 즉시 중단되며 모든 사람에게 최종 결과가 표시됩니다.';

  @override
  String get pollEndConfirm => '투표 종료';

  @override
  String get pollEndFailed => '투표를 종료하지 못했습니다. 다시 시도해 주세요.';

  @override
  String get pollVoteTimedOut => '타임아웃 상태에서는 투표할 수 없습니다.';

  @override
  String get pollVoteEnded => '이미 종료된 투표입니다.';

  @override
  String get pollVoteUnknownAnswer => '이 투표에 없는 선택지입니다.';

  @override
  String get pollVoteSingleAnswer => '이 투표에서는 하나만 선택할 수 있습니다.';

  @override
  String get pollVoteLimitReached => '해당 선택지는 이미 최대 득표수에 도달했습니다.';

  @override
  String get pollVoteFailed => '투표를 처리하지 못했습니다. 다시 시도해 주세요.';

  @override
  String get pollVoteAddEmail => '투표에 참여하려면 이메일을 추가하세요.';

  @override
  String get pollVoteConfirmEmail => '투표에 참여하려면 이메일을 인증하세요.';

  @override
  String get pollsUnavailable => '계정에서 투표 기능을 사용할 수 없습니다.';

  @override
  String get pollResultTied => '동점으로 마감되었습니다';

  @override
  String get pollResultTiedAnswers => '동점 선택지';

  @override
  String pollResultTiedPercent(String percent) {
    return '각 $percent';
  }

  @override
  String get pollResultNoVotes => '투표한 사람이 없습니다';

  @override
  String get pollResultViewPoll => '투표 보기';

  @override
  String systemPollClosed(String username, String question) {
    return '$username님의 $question 투표가 종료되었습니다.';
  }

  @override
  String notificationPollPreview(String question) {
    return '투표: $question';
  }

  @override
  String notificationPollClosedPreview(String question) {
    return '투표 종료됨: $question';
  }

  @override
  String get permissionCreatePolls => '투표 만들기';

  @override
  String get permissionCreatePollsDescription => '멤버가 투표할 수 있는 투표를 게시합니다.';

  @override
  String get permissionCreatePollsChannelDescription => '이 채널에 투표를 게시합니다.';

  @override
  String get permissionSeeVotesOnAnonymousPolls => '익명 투표 내역 보기';

  @override
  String get permissionSeeVotesOnAnonymousPollsDescription =>
      '\"관리자가 익명 투표를 볼 수 있음\" 설정이 켜진 채널의 익명 투표에서 각 항목에 누가 투표했는지 볼 수 있습니다.';

  @override
  String get permissionSeeVotesOnAnonymousPollsChannelDescription =>
      '\"관리자가 익명 투표를 볼 수 있음\" 설정이 켜져 있는 경우 이 채널의 익명 투표에서 각 항목에 누가 투표했는지 볼 수 있습니다.';

  @override
  String get selfAssignableRolesPageTitle => '역할';

  @override
  String get selfAssignableRolesNotAvailableTitle => '선택할 수 있는 역할이 없습니다';

  @override
  String get selfAssignableRolesNotAvailableBody =>
      '이 커뮤니티에는 직접 선택할 수 있는 역할이 없습니다.';

  @override
  String get selfAssignableRolesIntro => '원하는 역할을 직접 선택하세요. 언제든지 변경할 수 있습니다.';

  @override
  String get selfAssignableRolesEmptySectionHint =>
      '역할이 추가되기 전까지는 멤버에게 이 섹션이 보이지 않습니다.';

  @override
  String get selfAssignableRolesPickOne => '1개 선택';

  @override
  String selfAssignableRolesPickUpTo(int count) {
    return '최대 $count개 선택';
  }

  @override
  String get selfAssignableRolesLockedSectionHint =>
      '필수 역할을 보유한 멤버만 이 섹션을 볼 수 있습니다.';

  @override
  String get selfAssignableRolesNoSectionsForEditors =>
      '설명과 역할을 포함한 섹션을 추가하면 멤버들이 여기에서 해당 역할을 직접 선택할 수 있습니다.';

  @override
  String get selfAssignableRolesNoRolesToPick => '지금 선택할 수 있는 역할이 없습니다.';

  @override
  String get selfAssignableRolesAddSection => '섹션 추가';

  @override
  String get selfAssignableRolesEditSections => '섹션 편집';

  @override
  String get selfAssignableRolesCantPickYetTitle => '아직 역할을 선택할 수 없습니다';

  @override
  String get selfAssignableRolesAccountTooNew =>
      '계정을 만든 지 얼마 되지 않아 이 커뮤니티에서 역할을 선택할 수 없습니다.';

  @override
  String get selfAssignableRolesNotMemberLongEnough =>
      '이 커뮤니티에 참여한 지 얼마 되지 않아 역할을 선택할 수 없습니다.';

  @override
  String get selfAssignableRolesTimedOut => '타임아웃 상태에서는 역할을 선택할 수 없습니다.';

  @override
  String get selfAssignableRolesFinishAccount =>
      '이 커뮤니티에서 역할을 선택하려면 계정 설정을 완료하세요.';

  @override
  String get selfAssignableRolesRoleElevated =>
      '관리 권한이나 관리자 권한이 있는 역할은 셀프 부여 역할로 설정할 수 없습니다.';

  @override
  String get selfAssignableRolesRoleAboveModerators =>
      '셀프 부여 역할은 관리 권한이 있는 모든 역할보다 아래에 있어야 합니다.';

  @override
  String selfAssignableRolesSectionNumber(int sectionNumber) {
    return '섹션 $sectionNumber';
  }

  @override
  String selfAssignableRolesMoveSectionUp(int sectionNumber) {
    return '섹션 $sectionNumber 위로 이동';
  }

  @override
  String selfAssignableRolesMoveSectionDown(int sectionNumber) {
    return '섹션 $sectionNumber 아래로 이동';
  }

  @override
  String selfAssignableRolesDeleteSection(int sectionNumber) {
    return '섹션 $sectionNumber 삭제';
  }

  @override
  String selfAssignableRolesAddRoleToSection(int sectionNumber) {
    return '섹션 $sectionNumber에 역할 추가';
  }

  @override
  String selfAssignableRolesAddRequiredRoleToSection(int sectionNumber) {
    return '섹션 $sectionNumber의 필수 역할에 역할 추가';
  }

  @override
  String get selfAssignableRolesCantOpenSection =>
      '이 섹션의 일부 역할이 회원님의 최고 역할보다 위에 있습니다. 더 많은 멤버에게 공개할 수 없습니다.';

  @override
  String get selfAssignableRolesSectionTextPlaceholder =>
      '이 역할들이 어떤 용도인지 멤버들에게 알려주세요';

  @override
  String selfAssignableRolesRemoveRoleFromSection(String roleName) {
    return '이 섹션에서 $roleName 제거';
  }

  @override
  String selfAssignableRolesMoveRole(String roleName) {
    return '$roleName 이동';
  }

  @override
  String selfAssignableRolesRoleDescriptionLabel(String roleName) {
    return '$roleName 설명';
  }

  @override
  String get selfAssignableRolesRoleDescriptionPlaceholder => '설명 (선택 사항)';

  @override
  String get selfAssignableRolesAddAtLeastOneRole => '역할을 하나 이상 추가하세요.';

  @override
  String get selfAssignableRolesRoleLimitLabel => '멤버가 선택 가능한 수';

  @override
  String get selfAssignableRolesRoleLimitAny => '제한 없음';

  @override
  String get selfAssignableRolesRoleLimitOne => '역할 1개만';

  @override
  String selfAssignableRolesRoleLimitUpTo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '최대 $count개 역할',
      one: '최대 $count개 역할',
    );
    return '$_temp0';
  }

  @override
  String get selfAssignableRolesRequiredRolesLabel => '다음 역할을 가진 멤버에게만 표시';

  @override
  String get selfAssignableRolesEveryoneCanSee => '모든 멤버가 이 섹션을 볼 수 있습니다.';

  @override
  String selfAssignableRolesStopRequiringRole(String roleName) {
    return '$roleName 필수 조건 제거';
  }

  @override
  String get selfAssignableRolesNoSectionsYet =>
      '아직 섹션이 없습니다. 멤버가 직접 역할을 선택할 수 있도록 섹션을 추가해 보세요.';

  @override
  String get selfAssignableRolesNoRolesToAdd => '추가할 역할이 없습니다';

  @override
  String get selfAssignableRolesSwitchLabel => '셀프 부여 역할';

  @override
  String get selfAssignableRolesSwitchDescription =>
      '멤버가 역할 페이지에서 직접 역할을 선택할 수 있습니다.';

  @override
  String get selfAssignableRolesRoleIsSelfAssignable =>
      '멤버가 역할 페이지에서 이 역할을 선택할 수 있습니다.';

  @override
  String get selfAssignableRolesRoleBlockedElevated =>
      '이 역할은 역할 페이지에 등록되어 있지만 관리 권한이 있는 동안에는 멤버가 선택할 수 없습니다.';

  @override
  String get selfAssignableRolesRoleBlockedAboveModerators =>
      '이 역할은 역할 페이지에 등록되어 있지만 관리 권한이 있는 모든 역할보다 아래로 이동하기 전까지는 멤버가 선택할 수 없습니다.';

  @override
  String get selfAssignableRolesPageLinkHint => '역할 페이지를 엽니다';

  @override
  String get auditLogGuildSelfAssignableRolesTurnedOn => '셀프 부여 역할을 켰습니다';

  @override
  String get auditLogGuildSelfAssignableRolesTurnedOff => '셀프 부여 역할을 껐습니다';

  @override
  String get auditLogGuildSelfAssignableRoleSectionsChanged =>
      '셀프 부여 역할 섹션을 변경했습니다';

  @override
  String get selfAssignableRolesSectionDescriptionLabel => '설명';

  @override
  String get selfAssignableRolesAddRole => '역할 추가';

  @override
  String get selfAssignableRolesRolesLabel => '역할';

  @override
  String auditLogSummaryMemberOwnRolesUpdate(String actor) {
    return '$actor님이 자신의 역할을 업데이트했습니다.';
  }

  @override
  String auditLogSummaryMemberSelfAssignedRolesUpdate(String actor) {
    return '$actor님이 자신의 셀프 부여 역할을 업데이트했습니다.';
  }

  @override
  String selfAssignableRolesSectionOptions(int sectionNumber) {
    return '섹션 $sectionNumber 옵션';
  }

  @override
  String get selfAssignableRolesEditRoleHint => '설명 편집 또는 제거';

  @override
  String favoriteItemsAutoNameImageFrom(String name) {
    return '$name님의 이미지';
  }

  @override
  String favoriteItemsAutoNameGifFrom(String name) {
    return '$name님의 GIF';
  }

  @override
  String favoriteItemsAutoNameVideoFrom(String name) {
    return '$name님의 동영상';
  }

  @override
  String favoriteItemsAutoNameAudioFrom(String name) {
    return '$name님의 오디오';
  }

  @override
  String favoriteItemsAutoNameStickerFrom(String name) {
    return '$name님의 스티커';
  }

  @override
  String favoriteItemsAutoNameLinkFrom(String name) {
    return '$name님의 링크';
  }

  @override
  String get favoriteItemsKindImage => '이미지';

  @override
  String get favoriteItemsKindGif => 'GIF';

  @override
  String get favoriteItemsKindVideo => '동영상';

  @override
  String get favoriteItemsKindAudio => '오디오';

  @override
  String get favoriteItemsKindSticker => '스티커';

  @override
  String get favoriteItemsKindLink => '링크';

  @override
  String get favoriteItemsAddedToast => '즐겨찾기에 추가됨';

  @override
  String get favoriteItemsOpenAction => '열기';

  @override
  String get favoriteItemsRemovedToast => '즐겨찾기에서 제거됨';

  @override
  String favoriteItemsRemovedManyToast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '즐겨찾기 $count개 제거됨',
      one: '즐겨찾기 $count개 제거됨',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsUndo => '실행 취소';

  @override
  String get favoriteItemsCouldNotAdd => '즐겨찾기에 추가하지 못했습니다. 다시 시도해 주세요.';

  @override
  String get favoriteItemsCouldNotRemove => '즐겨찾기에서 제거하지 못했습니다. 다시 시도해 주세요.';

  @override
  String favoriteItemsCouldNotRemoveMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '즐겨찾기 $count개를 제거하지 못했습니다. 다시 시도해 주세요.',
      one: '즐겨찾기 $count개를 제거하지 못했습니다. 다시 시도해 주세요.',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsCouldNotSave => '변경 사항을 저장하지 못했습니다. 다시 시도해 주세요.';

  @override
  String favoriteItemsRestoredToast(String name) {
    return '$name 복원됨';
  }

  @override
  String favoriteItemsRestoreMismatch(String name) {
    return '$name을(를) 복원할 수 없습니다. 이 컴퓨터의 사본이 다른 파일입니다.';
  }

  @override
  String favoriteItemsRestoreTooLarge(String name, String limit) {
    return '$name은(는) 용량이 너무 커서 복원할 수 없습니다. 제한은 $limit입니다.';
  }

  @override
  String favoriteItemsRestoreFailed(String name) {
    return '$name을(를) 복원하지 못했습니다. 다시 시도해 주세요.';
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
  String get favoriteItemsAddToFavorites => '즐겨찾기에 추가';

  @override
  String get favoriteItemsRemoveFromFavorites => '즐겨찾기에서 제거';

  @override
  String get favoritesChannelsTitle => '즐겨찾기 채널';

  @override
  String get favoritesAddToFavoriteChannels => '즐겨찾기 채널에 추가';

  @override
  String get favoritesRemoveFromFavoriteChannels => '즐겨찾기 채널에서 제거';

  @override
  String get emojiMenuPinToTop => '상단에 고정';

  @override
  String get emojiMenuUnpinFromTop => '상단 고정 해제';

  @override
  String get stickerMenuPinToTop => '상단에 고정';

  @override
  String get stickerMenuUnpinFromTop => '상단 고정 해제';

  @override
  String get bookmarksSearchPlaceholder => '북마크 검색';

  @override
  String get bookmarksOnlyWithFiles => '파일이 있는 항목만';

  @override
  String get bookmarksNoLongerAvailable => '더 이상 사용할 수 없음';

  @override
  String get bookmarksEditedAfterSave => '저장 후 편집됨';

  @override
  String bookmarksSavedOn(String date) {
    return '$date에 저장됨';
  }

  @override
  String bookmarksCopyTakenOn(String date) {
    return '$date에 사본 저장됨';
  }

  @override
  String get bookmarksPoll => '투표';

  @override
  String get bookmarksFromAdultChannel => '18+ 채널의 메시지';

  @override
  String get bookmarksEditLabel => '라벨 편집';

  @override
  String get bookmarksAddALabel => '라벨 추가';

  @override
  String get bookmarksPartialSearch => '가장 최근 북마크만 검색되었습니다.';

  @override
  String get bookmarksLoadFailed => '북마크를 불러오지 못했습니다';

  @override
  String get bookmarksCouldNotChange => '북마크를 변경하지 못했습니다. 다시 시도해 주세요.';

  @override
  String get bookmarksEmptyTitle => '아직 북마크가 없습니다';

  @override
  String get bookmarksEndTitle => '목록의 끝입니다';

  @override
  String get bookmarksEndText => '모든 항목을 확인했습니다.';

  @override
  String get bookmarksCopyText => '텍스트 복사';

  @override
  String get bookmarksLostAccess => '이 저장된 메시지에 대한 접근 권한을 잃었습니다. 제거하시겠습니까?';

  @override
  String get bookmarksRemove => '제거';

  @override
  String bookmarksJumpTo(String name) {
    return '$name(으)로 이동';
  }

  @override
  String bookmarksGroupMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '멤버 $count명',
      one: '멤버 $count명',
    );
    return '$_temp0';
  }

  @override
  String get bookmarksDirectMessage => 'DM';

  @override
  String bookmarksLabel(String label) {
    return '라벨: $label';
  }

  @override
  String get favoriteItemsTab => '즐겨찾기';

  @override
  String get favoriteItemsSearchPlaceholder => '즐겨찾기 검색';

  @override
  String get favoriteItemsOptions => '즐겨찾기 옵션';

  @override
  String get favoriteItemsSend => '보내기';

  @override
  String get favoriteItemsRename => '이름 변경';

  @override
  String get favoriteItemsEditTags => '태그 편집';

  @override
  String get favoriteItemsCopyLink => '링크 복사';

  @override
  String get favoriteItemsJumpToMessage => '메시지로 이동';

  @override
  String get favoriteItemsShowInFolder => '폴더에서 보기';

  @override
  String get favoriteItemsDownload => '다운로드';

  @override
  String get favoriteItemsDownloadFailed => '다운로드하지 못했습니다. 다시 시도해 주세요.';

  @override
  String get favoriteItemsRestore => '복원';

  @override
  String get favoriteItemsUploadAgain => '다시 업로드';

  @override
  String get favoriteItemsFileMissing => '파일 없음';

  @override
  String favoriteItemsNamedFileMissing(String name) {
    return '$name, 파일 없음';
  }

  @override
  String favoriteItemsMeta(String kind, String detail) {
    return '$kind, $detail';
  }

  @override
  String favoriteItemsAddedOn(String date) {
    return '$date에 추가됨';
  }

  @override
  String favoriteItemsRestoreItem(String name) {
    return '$name 복원';
  }

  @override
  String favoriteItemsSendItem(String name) {
    return '$name 보내기';
  }

  @override
  String get favoriteItemsName => '이름';

  @override
  String get favoriteItemsTags => '태그';

  @override
  String get favoriteItemsAltText => '대체 텍스트';

  @override
  String get favoriteItemsAltTextPlaceholder => '스크린 리더 사용자를 위해 설명을 입력하세요';

  @override
  String get favoriteItemsTagsPlaceholder => '쉼표로 태그 구분';

  @override
  String get favoriteItemsSortBy => '정렬 기준';

  @override
  String get favoriteItemsType => '유형';

  @override
  String get favoriteItemsExport => '즐겨찾기 내보내기';

  @override
  String get favoriteItemsImport => '즐겨찾기 가져오기';

  @override
  String get favoriteItemsSettings => '즐겨찾기 설정';

  @override
  String get favoriteItemsOpenFavorites => '즐겨찾기 열기';

  @override
  String get favoriteItemsEmptyTitle => '아직 즐겨찾기가 없습니다';

  @override
  String get favoriteItemsEmptyHintDesktop =>
      '미디어 위에 마우스를 올리고 별표를 선택하거나 마우스 오른쪽 버튼을 클릭하세요';

  @override
  String get favoriteItemsEmptyHintTouch => '미디어를 길게 누른 다음 즐겨찾기에 추가를 탭하세요';

  @override
  String get favoriteItemsNoResults => '결과 없음';

  @override
  String get favoriteItemsTryAnotherSearch => '다른 검색어를 입력하거나 모든 유형을 표시해 보세요.';

  @override
  String get favoriteItemsTryAnotherWord => '다른 검색어를 입력해 보세요.';

  @override
  String get favoriteItemsCheckConnection => '연결 상태를 확인하고 다시 시도해 주세요.';

  @override
  String get favoriteItemsLoadFailed => '즐겨찾기를 불러오지 못했습니다';

  @override
  String get favoriteItemsLoadStale =>
      '즐겨찾기를 새로고침하지 못했습니다. 표시된 목록이 최신 상태가 아닐 수 있습니다.';

  @override
  String get favoriteItemsTryAgain => '다시 시도';

  @override
  String get favoriteItemsDone => '완료';

  @override
  String favoriteItemsResultsFor(int count, String query) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개',
      one: '$count개',
    );
    return '이름 및 태그에서 \"$query\"에 대한 결과 $_temp0';
  }

  @override
  String get favoriteItemsFirstTitle => '첫 번째 즐겨찾기가 추가되었습니다';

  @override
  String get favoriteItemsFirstText =>
      '추가한 모든 항목이 이 탭에 표시됩니다. 항목을 선택해 보내거나 메뉴에서 이름과 태그를 편집할 수 있습니다.';

  @override
  String get favoriteItemsFirstTextTouch =>
      '추가한 모든 항목이 이 탭에 표시됩니다. 탭하여 보내거나 길게 눌러 이름과 태그를 편집할 수 있습니다.';

  @override
  String get favoriteItemsUploadFile => '파일 업로드';

  @override
  String get favoriteItemsDropToAdd => '파일을 여기에 놓아 즐겨찾기에 추가하세요';

  @override
  String favoriteItemsUploadingOne(String name, double percent) {
    final intl.NumberFormat percentNumberFormat =
        intl.NumberFormat.percentPattern(localeName);
    final String percentString = percentNumberFormat.format(percent);

    return '$name 업로드 중 ($percentString)';
  }

  @override
  String favoriteItemsUploadingMany(int done, int total, double percent) {
    final intl.NumberFormat percentNumberFormat =
        intl.NumberFormat.percentPattern(localeName);
    final String percentString = percentNumberFormat.format(percent);

    return '$total개 중 $done개 업로드 중 ($percentString)';
  }

  @override
  String get favoriteItemsUploadingSpoken => '즐겨찾기에 파일 업로드 중';

  @override
  String favoriteItemsUploaded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '즐겨찾기에 파일 $count개를 추가했습니다',
      one: '즐겨찾기에 파일 $count개를 추가했습니다',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsUploadAlreadyFavorite(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '파일 $count개는 이미 즐겨찾기에 있습니다',
      one: '파일 $count개는 이미 즐겨찾기에 있습니다',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsUploadTooLarge(String name, String limit) {
    return '$name은(는) 용량이 너무 커서 즐겨찾기에 추가할 수 없습니다. 제한은 $limit입니다.';
  }

  @override
  String favoriteItemsUploadUnsupported(String name) {
    return '$name은(는) 즐겨찾기에 추가할 수 없습니다. 이미지, GIF, 동영상 또는 오디오 파일을 선택하세요.';
  }

  @override
  String favoriteItemsUploadFailed(String name) {
    return '$name을(를) 즐겨찾기에 추가하지 못했습니다. 다시 시도해 주세요.';
  }

  @override
  String get favoriteItemsUploadCancelled => '업로드가 취소되었습니다';

  @override
  String get favoriteItemsAddFromLink => '링크로 추가';

  @override
  String get favoriteItemsLinkLabel => '링크';

  @override
  String get favoriteItemsLinkAdd => '추가';

  @override
  String get favoriteItemsLinkInvalid => 'http:// 또는 https://로 시작하는 링크를 입력하세요.';

  @override
  String favoriteItemsOpenPreview(String title) {
    return '$title 열기';
  }

  @override
  String get favoriteItemsGotIt => '확인';

  @override
  String favoriteItemsShowingNewest(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '최근 즐겨찾기 $countString개에서 검색한 결과 표시 중';
  }

  @override
  String get favoriteItemsFilterAll => '모든 즐겨찾기';

  @override
  String get favoriteItemsFilterImages => '이미지';

  @override
  String get favoriteItemsFilterGifs => 'GIF';

  @override
  String get favoriteItemsFilterVideos => '동영상';

  @override
  String get favoriteItemsFilterStickers => '스티커';

  @override
  String get favoriteItemsFilterLinks => '링크';

  @override
  String get favoriteItemsFilterAudio => '오디오';

  @override
  String get favoriteItemsRecentlyUsed => '최근 사용순';

  @override
  String get favoriteItemsSortAdded => '최근 추가순';

  @override
  String get favoriteItemsSortName => '이름순';

  @override
  String get favoriteItemsSortSize => '크기순';

  @override
  String get favoriteItemsToggleShortcut => '즐겨찾기 전환';

  @override
  String get favoriteItemsShowButton => '즐겨찾기 버튼 표시';

  @override
  String get favoriteItemsPinned => '고정됨';

  @override
  String get favoriteItemsCopiesOnThisComputer => '이 컴퓨터에 사본 보관';

  @override
  String get favoriteItemsCopiesOffTitle => '이 컴퓨터에 사본 보관 꺼짐';

  @override
  String get favoriteItemsCopiesOffDetail => '선택한 폴더에 각 즐겨찾기의 사본을 보관합니다.';

  @override
  String favoriteItemsCopiesCopying(int done, int total) {
    final intl.NumberFormat doneNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String doneString = doneNumberFormat.format(done);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$totalString개 중 $doneString개 복사 중';
  }

  @override
  String get favoriteItemsCopiesUpToDateTitle => '이 컴퓨터의 사본이 최신 상태입니다';

  @override
  String get favoriteItemsCopiesUpToDate => '최신 상태';

  @override
  String favoriteItemsCopiesCountAndSize(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '파일 $count개, $size',
      one: '파일 $count개, $size',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsCopiesUpToDateCopied(String when) {
    return '최신 상태, 마지막 복사: $when';
  }

  @override
  String get favoriteItemsCopiesPausedTitle => '사본 복사 일시 중지됨';

  @override
  String get favoriteItemsCopiesPausedDetail => '즐겨찾기 설정에서 재개할 수 있습니다';

  @override
  String get favoriteItemsCopiesOfflineTitle => '연결 대기 중';

  @override
  String get favoriteItemsCopiesOfflineDetail => '다시 온라인 상태가 되면 복사가 재개됩니다';

  @override
  String get favoriteItemsCopiesDiskFull =>
      '디스크 공간이 부족합니다. 공간을 확보한 후 다시 시도해 주세요.';

  @override
  String get favoriteItemsCopiesMissingFolder =>
      'OpenPak에서 폴더를 찾을 수 없습니다. 드라이브를 다시 연결하거나 다른 폴더를 선택하세요.';

  @override
  String get favoriteItemsCopiesNoPermission =>
      'OpenPak에 이 폴더에 쓸 권한이 없습니다. 다른 폴더를 선택하거나 폴더 권한을 변경하세요.';

  @override
  String get favoriteItemsCopiesOtherAccount =>
      '이 폴더에는 다른 계정의 즐겨찾기가 들어 있습니다. 다른 폴더를 선택하세요.';

  @override
  String get favoriteItemsOpenFolder => '폴더 열기';

  @override
  String get favoriteItemsChooseFolder => '폴더 선택';

  @override
  String get favoriteItemsCopiesPause => '일시 중지';

  @override
  String get favoriteItemsCopiesResume => '재개';

  @override
  String get favoriteItemsCopiesOnThisPhone => '이 휴대전화에 사본 보관';

  @override
  String get favoriteItemsCopiesOffTitlePhone => '이 휴대전화에 사본 보관 꺼짐';

  @override
  String get favoriteItemsCopiesOffDetailPhone => '이 휴대전화에 각 즐겨찾기의 사본을 보관합니다.';

  @override
  String get favoriteItemsCopiesUpToDateTitlePhone => '이 휴대전화의 사본이 최신 상태입니다';

  @override
  String get favoriteItemsKeepCopiesPhone => '이 휴대전화에 사본 보관';

  @override
  String get favoriteItemsKeepCopiesTextPhone =>
      'OpenPak이 모든 즐겨찾기를 이 휴대전화에 파일로 저장하고, 즐겨찾기를 추가하거나 제거할 때 사본을 업데이트합니다. 즐겨찾기의 원본 파일을 더 이상 사용할 수 없는 경우 이 사본에서 복원할 수 있습니다.';

  @override
  String get favoriteItemsCopiesTurnedOffPhone =>
      '복사가 꺼져 있습니다. 이 휴대전화에 이미 저장된 사본은 그대로 유지됩니다.';

  @override
  String get favoriteItemsCopiesRemovedNotePhone =>
      '즐겨찾기를 제거하면 이 휴대전화의 사본은 30일 동안 보관된 후 삭제됩니다.';

  @override
  String get favoriteItemsCopiesDiskFullPhone =>
      '이 휴대전화의 저장 공간이 부족합니다. 공간을 확보한 후 다시 시도해 주세요.';

  @override
  String get favoriteItemsCopiesSaveFailedPhone =>
      '이 휴대전화에 사본을 저장하지 못했습니다. 다시 시도해 주세요.';

  @override
  String favoriteItemsRestoreMismatchPhone(String name) {
    return '$name을(를) 복원할 수 없습니다. 이 휴대전화의 사본이 다른 파일입니다.';
  }

  @override
  String favoriteItemsRestoreBannerPhone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '즐겨찾기 $count개의 원본 파일을 더 이상 사용할 수 없습니다. 이 휴대전화의 사본에서 복원할 수 있습니다.',
      one: '즐겨찾기 $count개의 원본 파일을 더 이상 사용할 수 없습니다. 이 휴대전화의 사본에서 복원할 수 있습니다.',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsCopiesStorageUsed => '사용된 저장 공간';

  @override
  String get favoriteItemsKeepCopies => '이 컴퓨터에 사본 보관';

  @override
  String get favoriteItemsKeepCopiesText =>
      'OpenPak이 모든 즐겨찾기를 선택한 폴더에 파일로 저장하고, 즐겨찾기를 추가하거나 제거할 때 폴더를 업데이트합니다. 즐겨찾기의 원본 파일을 더 이상 사용할 수 없는 경우 이 사본에서 복원할 수 있습니다.';

  @override
  String get favoriteItemsCopiesTurnedOff =>
      '복사가 꺼져 있습니다. 폴더와 그 안의 파일은 그대로 유지됩니다.';

  @override
  String get favoriteItemsCopiesRemovedNote =>
      '즐겨찾기를 제거하면 사본이 이 폴더 안의 Removed 폴더로 이동되며 30일 후 삭제됩니다.';

  @override
  String get favoriteItemsCopiesStatus => '상태';

  @override
  String get favoriteItemsCopiesFiles => '파일';

  @override
  String get favoriteItemsCopiesOnDisk => '디스크 사용량';

  @override
  String get favoriteItemsCopiesLastCopied => '마지막 복사';

  @override
  String get favoriteItemsCopiesNever => '아직 없음';

  @override
  String get favoriteItemsRestoreBannerTitle => '누락된 파일';

  @override
  String favoriteItemsRestoreBanner(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '즐겨찾기 $count개의 원본 파일을 더 이상 사용할 수 없습니다. 이 컴퓨터의 사본에서 복원할 수 있습니다.',
      one: '즐겨찾기 $count개의 원본 파일을 더 이상 사용할 수 없습니다. 이 컴퓨터의 사본에서 복원할 수 있습니다.',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsRestoreAll => '모두 복원';

  @override
  String favoriteItemsRestoring(int done, int total) {
    return '$total개 중 $done개 복원 중';
  }

  @override
  String favoriteItemsRestoredFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '파일 $count개 복원됨',
      one: '파일 $count개 복원됨',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsRestoredFilesSentence(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '파일 $count개를 복원했습니다.',
      one: '파일 $count개를 복원했습니다.',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsTransferTitle => '내보내기 및 가져오기';

  @override
  String get favoriteItemsTransferText =>
      '내보내기를 하면 모든 파일과 이름, 태그 및 출처 목록이 하나의 .zip 파일로 저장됩니다. 가져올 때는 원본 메시지나 링크가 필요하지 않으며 이미 보유한 항목은 건너뜁니다.';

  @override
  String get favoriteItemsShowInSuggestions => '자동 완성 추천에 즐겨찾기 표시';

  @override
  String get favoriteItemsShowInSuggestionsText =>
      '메시지 입력창에 콜론(:)과 단어를 입력하면 일치하는 즐겨찾기가 이모티콘 옆에 표시됩니다.';

  @override
  String get favoriteItemsShowButtonText =>
      '메시지 입력창 옆에 별표 버튼을 표시합니다. 선택하면 즐겨찾기가 열립니다.';

  @override
  String get favoriteItemsHowItWorks => '즐겨찾기 사용 방법';

  @override
  String get favoriteItemsLearnMore => '자세히 알아보기';

  @override
  String get favoriteItemsYourFavorites => '내 즐겨찾기';

  @override
  String get favoriteItemsExportPreparing => '즐겨찾기 준비 중';

  @override
  String get favoriteItemsImportPreparing => '파일 읽는 중';

  @override
  String get favoriteItemsExportRunning => '즐겨찾기 내보내는 중';

  @override
  String get favoriteItemsImportRunning => '즐겨찾기 가져오는 중';

  @override
  String favoriteItemsExportProgress(int done, int total) {
    return '$total개 중 $done개 내보내는 중';
  }

  @override
  String favoriteItemsImportProgress(int done, int total) {
    return '$total개 중 $done개 가져오는 중';
  }

  @override
  String get favoriteItemsAllTypes => '모든 유형';

  @override
  String get favoriteItemsSelect => '선택';

  @override
  String get favoriteItemsListView => '목록';

  @override
  String get favoriteItemsGridView => '격자';

  @override
  String get favoriteItemsLayout => '레이아웃';

  @override
  String favoriteItemsSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개 선택됨',
      one: '$count개 선택됨',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsExportSelected => '내보내기';

  @override
  String get favoriteItemsMore => '더 보기';

  @override
  String get favoriteItemsSelectAll => '모두 선택';

  @override
  String favoriteItemsExported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '즐겨찾기 $count개 내보냄',
      one: '즐겨찾기 $count개 내보냄',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsExportedSentence(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '즐겨찾기 $count개를 내보냈습니다.',
      one: '즐겨찾기 $count개를 내보냈습니다.',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsMissingFilesSentence(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '파일 $count개를 더 이상 사용할 수 없었습니다.',
      one: '파일 $count개를 더 이상 사용할 수 없었습니다.',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsExportFailed => '즐겨찾기를 내보내지 못했습니다. 다시 시도해 주세요.';

  @override
  String get favoriteItemsNothingToExport => '아직 내보낼 즐겨찾기가 없습니다';

  @override
  String favoriteItemsImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '즐겨찾기 $count개 가져옴',
      one: '즐겨찾기 $count개 가져옴',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsImportedSentence(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '즐겨찾기 $count개를 가져왔습니다.',
      one: '즐겨찾기 $count개를 가져왔습니다.',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsAlreadyHereSentence(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개는 이미 즐겨찾기에 있었습니다.',
      one: '$count개는 이미 즐겨찾기에 있었습니다.',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsNothingNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '새로 가져올 항목이 없습니다. $count개 모두 이미 즐겨찾기에 있습니다.',
      one: '새로 가져올 항목이 없습니다. 이미 즐겨찾기에 있습니다.',
    );
    return '$_temp0';
  }

  @override
  String favoriteItemsImportSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '항목 $count개를 추가하지 못했습니다',
      one: '항목 $count개를 추가하지 못했습니다',
    );
    return '$_temp0';
  }

  @override
  String get favoriteItemsImportUnreadable =>
      '이 파일을 읽을 수 없습니다. OpenPak 즐겨찾기 아카이브(.zip) 또는 링크 목록(.txt)을 선택하세요.';

  @override
  String get favoriteItemsImportNewer =>
      '이 아카이브는 더 최신 버전의 OpenPak에서 만들어졌습니다. 앱을 업데이트한 후 다시 시도해 주세요.';

  @override
  String get favoriteItemsExportCancelled => '내보내기가 취소되었습니다';

  @override
  String get favoriteItemsImportCancelled => '가져오기가 취소되었습니다';

  @override
  String get favoriteItemsImportCancelledSentence => '가져오기가 취소되었습니다.';

  @override
  String favoriteItemsSentenceJoin(String first, String second) {
    return '$first $second';
  }

  @override
  String get favoriteItemsTransferBusy =>
      '내보내기 또는 가져오기가 아직 진행 중입니다. 완료된 후 다시 시도해 주세요.';

  @override
  String get favoriteItemsKeywordExport => '내보내기';

  @override
  String get favoriteItemsKeywordImport => '가져오기';

  @override
  String get favoriteItemsKeywordFolder => '폴더';

  @override
  String get favoriteItemsKeywordRestore => '복원';

  @override
  String get openPakAddToCalendar => '캘린더에 추가';

  @override
  String get openPakAllConsoles => '모든 콘솔';

  @override
  String openPakGameCount(int count) {
    return '게임 $count개';
  }

  @override
  String get openPakLiveNow => '진행 중';

  @override
  String openPakCodeCopied(String console) {
    return '$console 코드를 복사했습니다';
  }

  @override
  String openPakShareReview(String game) {
    return '공개 · $game\n\n이벤트 링크를 확인하고 새 게시물을 작성하세요. 채팅 및 방 정보는 공유되지 않습니다.';
  }

  @override
  String get openPakAllGames => '모든 게임';

  @override
  String get openPakBackToDay => '일간 보기로 돌아가기';

  @override
  String get openPakBackToMonth => '월간 보기로 돌아가기';

  @override
  String get openPakBrowseOpenMaker => 'OpenMaker 둘러보기';

  @override
  String get openPakCalendar => '캘린더';

  @override
  String get openPakCancel => '취소';

  @override
  String get openPakChooseAReminderBeforeSavingSaved =>
      '저장하기 전에 알림을 선택하세요. 저장된 일정은 스케줄이 변경되어도 자동으로 업데이트되지 않습니다.';

  @override
  String get openPakClearSearch => '검색어 지우기';

  @override
  String get openPakClose => '닫기';

  @override
  String get openPakCopyLink => '링크 복사';

  @override
  String get openPakCouldNotCopyTheCode => '코드를 복사하지 못했습니다.';

  @override
  String get openPakCouldNotLoadGamesTryRefresh =>
      '게임을 불러오지 못했습니다. 새로고침을 시도해 보세요.';

  @override
  String get openPakCouldNotOpenACalendarApp => '캘린더 앱을 열지 못했습니다.';

  @override
  String get openPakCouldNotOpenTheEventPage => '이벤트 페이지를 열지 못했습니다.';

  @override
  String get openPakCouldNotOpenVideoCheckYour =>
      '동영상을 열지 못했습니다. 연결 상태를 확인해 주세요.';

  @override
  String get openPakCourseHistoryBrowseOnly => '코스 기록 (조회 전용)';

  @override
  String get openPakCourseMakerTagOrID => '코스, 제작자, 태그 또는 ID';

  @override
  String get openPakCupResults => '컵 결과';

  @override
  String get openPakDiscussions => '토론';

  @override
  String get openPakEnds => '종료';

  @override
  String get openPakEventDetails => '이벤트 세부 정보';

  @override
  String get openPakEventEnded => '이벤트 종료됨';

  @override
  String get openPakFindAGameOrConsole => '게임 또는 콘솔 찾기';

  @override
  String get openPakGames => '게임';

  @override
  String get openPakHelpVideosPakka => '도움말 동영상 · Pakka';

  @override
  String get openPakHideDetails => '세부 정보 숨기기';

  @override
  String get openPakLinkCopied => '링크 복사됨';

  @override
  String get openPakLocalTime => '현지 시간';

  @override
  String get openPakNextEvent => '다음 이벤트';

  @override
  String get openPakNextMonth => '다음 달';

  @override
  String get openPakNoEventsOnThisDay => '이 날에는 예정된 이벤트가 없습니다.';

  @override
  String get openPakNoFeatureListYet => '아직 기능 목록이 없습니다';

  @override
  String get openPakNoMatchingGames => '일치하는 게임이 없습니다.';

  @override
  String get openPakNoMatchingGuides => '일치하는 가이드가 없습니다.';

  @override
  String get openPakOpenComposer => '작성창 열기';

  @override
  String get openPakOpenDiscussion => '토론 열기';

  @override
  String get openPakOpenPakCommunitySignInIsUnavailable =>
      'OpenPak 커뮤니티 로그인을 사용할 수 없습니다.';

  @override
  String get openPakPasteThisLinkIntoSubscribeBy =>
      '캘린더 앱의 URL로 구독 메뉴에 이 링크를 붙여넣으세요. 앱이 새로고침되면 변경 사항이 반영됩니다.';

  @override
  String get openPakPlayerCountsUnavailable => '플레이어 수를 불러올 수 없습니다.';

  @override
  String get openPakPlayingNow => '지금 플레이 중';

  @override
  String get openPakPreviousMonth => '이전 달';

  @override
  String get openPakRefresh => '새로고침';

  @override
  String get openPakScheduleUnavailableOrOutOfDate =>
      '일정을 불러올 수 없거나 오래되었습니다. 다시 시도';

  @override
  String get openPakSearchOpenMaker => 'OpenMaker 검색';

  @override
  String get openPakSearchGuides => '가이드 검색';

  @override
  String get openPakSelectTheLinkAndCopyIt => '링크를 선택하여 직접 복사하세요.';

  @override
  String get openPakShareToOpenVerse => 'OpenVerse에 공유';

  @override
  String get openPakShowDiscussions => '토론 표시';

  @override
  String get openPakStageRotation => '스테이지 로테이션';

  @override
  String get openPakStarts => '시작';

  @override
  String get openPakSubscribe => '구독';

  @override
  String get openPakToday => '오늘';

  @override
  String get openPakUseYourOpenPakAccountToFind =>
      'OpenPak 계정으로 친구를 찾고 대화에 참여하세요.';

  @override
  String openPakPlaying(String count) {
    return '$count명 플레이 중';
  }

  @override
  String openPakLocalEvents(int count) {
    return '현지 시간 · 이벤트 $count개';
  }

  @override
  String openPakDayEvents(String date, int count) {
    return '$date, 이벤트 $count개';
  }

  @override
  String openPakCupResultsUrl(String url) {
    return '컵 결과를 보려면 $url 페이지를 여세요.';
  }

  @override
  String openPakCopyCode(String console) {
    return '$console 코드 복사';
  }

  @override
  String openPakSubscribeTo(String game) {
    return '$game 구독';
  }

  @override
  String openPakViewCup(String edition) {
    return 'OpenKart에서 $edition 컵 보기';
  }

  @override
  String openPakFeatureCount(String count, String total) {
    return '지원되는 기능 · $total개 중 $count개';
  }

  @override
  String openPakBrowserLink(String url) {
    return '브라우저에서 열기: $url';
  }

  @override
  String get openPakShowCalendar => '캘린더 표시';

  @override
  String get openPakShowGames => '게임 표시';

  @override
  String get openPakReminders => '15분 전 알림';

  @override
  String get openPakViewSchedule => 'OpenSplat 일정 보기';

  @override
  String get openPakStatusLive => '라이브';

  @override
  String get openPakStatusBeta => '베타';

  @override
  String get openPakDiscussionLabel => '토론';

  @override
  String get openPakLobbyRetrying => '세션을 불러올 수 없습니다. 잠시 후 다시 시도합니다…';

  @override
  String get openPakLobbyConnected => '접속 중인 플레이어';

  @override
  String get openPakLobbySessions => '게임 세션';

  @override
  String get openPakLobbySeats => '참여 중인 자리';

  @override
  String get openPakLobbyServers => '응답 중인 서버';

  @override
  String get openPakLobbyTitle => '게임 로비';

  @override
  String openPakLobbyChecked(String time) {
    return '$time에 확인됨';
  }

  @override
  String get openPakLobbyPending =>
      '일부 서버에서 아직 응답하지 않았습니다. 더 많은 세션이 있을 수 있습니다.';

  @override
  String get openPakLobbySearch => '게임 찾기';

  @override
  String get openPakLobbyAvailable => '빈 자리만 보기';

  @override
  String get openPakLobbyFriends => '친구와 함께';

  @override
  String get openPakLobbyPublic => '공개만 보기';

  @override
  String get openPakLobbyClear => '필터 초기화';

  @override
  String get openPakLobbyUnavailable => '세션을 불러올 수 없음';

  @override
  String get openPakLobbyNone => '보고된 세션 없음';

  @override
  String get openPakLobbyNoMatch => '일치하는 세션 없음';

  @override
  String get openPakLobbyFull => '가득 참';

  @override
  String get openPakLobbyOne => '빈 자리 1개';

  @override
  String openPakLobbyMany(String count) {
    return '빈 자리 $count개';
  }

  @override
  String openPakLobbyPrivateCount(String count, String total) {
    return '비공개 · 플레이어 $total명 중 $count명';
  }

  @override
  String openPakLobbyPublicCount(String count, String total) {
    return '공개 · 플레이어 $total명 중 $count명';
  }

  @override
  String openPakLobbyPlaying(String count) {
    return '플레이 중인 친구 ($count)';
  }

  @override
  String get openPakMessagePreviews => '메시지 미리보기';

  @override
  String get openPakMessagePreviewsHint =>
      '이 기기의 모든 계정에 대한 Android 알림에 이름, 텍스트, 이미지를 표시합니다. 이 설정을 끄면 현재 알림이 삭제되고 빠른 답장이 숨겨집니다.';

  @override
  String get openPakMessagePreviewsError =>
      '알림 업데이트를 완료하지 못했습니다. 이 설정을 확인하고 이전 알림을 지워 주세요.';
}
