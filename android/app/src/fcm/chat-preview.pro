# The upstream plugin registers a Telecom account on every engine attach.
# This flavor has no ConnectionService. Drop that single startup call and
# fail the release build if the method survives optimization.
-assumenosideeffects class com.hiennv.flutter_callkit_incoming.InAppCallManager {
    public void registerPhoneAccount();
}
-checkdiscard class com.hiennv.flutter_callkit_incoming.InAppCallManager {
    public void registerPhoneAccount();
}
