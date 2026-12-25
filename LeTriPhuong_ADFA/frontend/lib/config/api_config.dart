/// Server address. `10.0.2.2` is the host machine as seen by the Android
/// emulator. Override with `--dart-define=API_BASE_URL=http://host:port`.
const String apiBaseUrl = String.fromEnvironment(
  'API_BASE_URL',
  defaultValue: 'http://10.0.2.2:8080',
);
