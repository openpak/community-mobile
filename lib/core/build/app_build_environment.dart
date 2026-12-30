enum AppBuildEnvironment {
  canary,
  beta,
  stable;

  String get desktopDisplayName => switch (this) {
    AppBuildEnvironment.stable => 'OpenPak Community',
    AppBuildEnvironment.beta => 'OpenPak Community Beta',
    AppBuildEnvironment.canary => 'OpenPak Community Canary',
  };
}
