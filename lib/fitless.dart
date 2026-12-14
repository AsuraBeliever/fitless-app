// Fitless: everything that makes this fork "Fitless" instead of GymMane lives
// here or is marked "Fitless:" in the code, so upstream merges stay easy.

const kFitlessName = 'Fitless';

/// Our own release number, set by the release build
/// (--dart-define=FITLESS_VERSION=0.1.0). kAppVersion (about_screen.dart) stays
/// GymMane's, so the About screen shows which GymMane release we are built on.
const kFitlessVersion = String.fromEnvironment('FITLESS_VERSION', defaultValue: 'dev');

/// Required by GymMane's ADDITIONAL_TERMS.md (GPL-3.0 §7(b)): keep it on the
/// About screen.
const kFitlessAttribution = 'Based on GymMane by InlitX';
