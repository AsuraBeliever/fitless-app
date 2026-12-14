# Fitless

Fitless is a personal fork of [GymMane](https://github.com/InlitX/GymMane) by InlitX:
the same offline gym and nutrition log, plus a few changes for one user.
**Based on GymMane by InlitX** — GPL-3.0, see [LICENSE](LICENSE) and [ADDITIONAL_TERMS.md](ADDITIONAL_TERMS.md).

## What Fitless changes
- **Dishes stay one line.** Logging a saved dish (or a one-meal AI answer) shows it in the day as one
  line you can tap open to see and adjust its ingredients; swipe it away to delete the whole dish.
- **Pieces when editing.** A food you already logged offers "1 piece · 50 g … 4 pieces" like the add sheet.
- Own app id (`app.fitless`) and name, so it installs next to GymMane.

Every change is marked `Fitless:` in the code (or lives in `lib/fitless.dart`), to keep merges small.

## Staying on the latest GymMane
`.github/workflows/fitless-sync.yml` checks GymMane's latest release every day, merges it, runs the
tests and publishes a new Fitless release. On a conflict or a failing test it opens an issue instead.
Releases are tagged `fitless-vX.Y.Z`; GymMane's own `vX.Y.Z` tags are not ours.
