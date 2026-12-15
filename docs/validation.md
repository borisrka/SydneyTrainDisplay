# Publication validation

Date: 2026-12-15. Platform: macOS. Qt: 6.12.1 desktop.
Build system: CMake + Ninja. C++: 17.

The seven checkpoints were configured and built independently, their app
executables were launched, and their smoke tests captured the actual view through
the S shortcut and the real ScreenshotSaver helper. The screenshots were added
in their corresponding commits. No checkpoint was merely labelled without a build.

| Tag | Build | Launch / screen checks | Screenshots |
| --- | --- | --- | --- |
| step-00 | Passed | Passed | 1 |
| step-01 | Passed | Passed | 1 |
| step-02 | Passed | Passed | 1 |
| step-03 | Passed | Passed | 1 |
| step-04 | Passed | Passed | 1 |
| step-04a | Passed | Passed | 1 |
| step-05 | Passed | Passed | 5 |

The real minute-rollover test on step-05 passed in 60.38 seconds.

The committed smoke checks cover the available behaviour at each stage:
reference toggle, screenshot key/output, rendered long-name fit, clock binding,
scroll movement, direct state keys, panel visibility, icon readiness and Esc
restoration. They also check pause/resume when the list is hidden.

Tests use the real source QML and C++ helpers. CHECKPOINT_INDEX enables only the
features available in that tag. A small import is prepended in the test harness
because it loads the screen from disk rather than through the executable's QML
resource module. The application binary was also launched to check that module
loading succeeds.

This does not claim Linux device, HDMI hardware, unattended startup, REST,
journey-data, audio or timed phase-simulator validation. Those features are not
implemented yet.

After installing the standalone Git repository in the original project folder, the Qt Creator build and relocated smoke test also passed (2.96 seconds). The test explicitly checks window activation before delivering each key command.
