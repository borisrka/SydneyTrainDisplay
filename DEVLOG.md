# Development log

The tagged checkpoints were reconstructed from the development session for publication; commit dates are publication dates, not backdated session history.

## step-00 — Canvas

**Goal:** Scale a white logical canvas uniformly inside a black window.

**What changed:** Canvas, preview dimensions and the S screenshot command.

**Why:** Bindings update scale automatically; centred anchors keep leftover space balanced.

**How to verify:** Open CMakeLists.txt in Qt Creator, configure a Qt 6.10+ desktop kit, build with Cmd+B and run with Cmd+R. A blank white preview. Press S to capture the current window. R toggles the reference from step-01 onward.

**Screenshots:** screenshots/step-00.png.

**Validation:** This checkpoint is reconstructed for publication and is built and exercised before it is committed. Screenshots are captured from that version using the bundled free font (from step-03 onward).

**Open questions / TODO(measure):** LCD canvas size, exact layout proportions and header colour remain provisional. The 59 × 10 cm estimate and 96 × 16 count describe the older LED sign, not the LCD.

## step-01 — Reference overlay

**Goal:** Toggle a half-transparent field reference with R.

**What changed:** External reference JPEG and R visibility toggle.

**Why:** A child Image inherits canvas scaling; opacity lets the layout show through.

**How to verify:** Open CMakeLists.txt in Qt Creator, configure a Qt 6.10+ desktop kit, build with Cmd+B and run with Cmd+R. R shows and hides the reference; capture with it visible. Press S to capture the current window. R toggles the reference from step-01 onward.

**Screenshots:** screenshots/step-01.png.

**Validation:** This checkpoint is reconstructed for publication and is built and exercised before it is committed. Screenshots are captured from that version using the bundled free font (from step-03 onward).

**Open questions / TODO(measure):** LCD canvas size, exact layout proportions and header colour remain provisional. The 59 × 10 cm estimate and 96 × 16 count describe the older LED sign, not the LCD.

## step-02 — Grey-box layout

**Goal:** Establish next-stop regions before adding text.

**What changed:** Strip, headers, name area, divider and three rows.

**Why:** Proportions derive from the canvas so the layout is independent of its aspect ratio.

**How to verify:** Open CMakeLists.txt in Qt Creator, configure a Qt 6.10+ desktop kit, build with Cmd+B and run with Cmd+R. Grey regions with no text or markers. Press S to capture the current window. R toggles the reference from step-01 onward.

**Screenshots:** screenshots/step-02.png.

**Validation:** This checkpoint is reconstructed for publication and is built and exercised before it is committed. Screenshots are captured from that version using the bundled free font (from step-03 onward).

**Open questions / TODO(measure):** LCD canvas size, exact layout proportions and header colour remain provisional. The 59 × 10 cm estimate and 96 × 16 count describe the older LED sign, not the LCD.

## step-03 — Static next-stop screen

**Goal:** Replace boxes with static text and line markers.

**What changed:** Static Edgecliff content, three stations, 10:05 clock, confirmed T4 line colour, free font and optional local font loading.

**Why:** Text.Fit protects long names; one font-family binding and named layout values keep adjustments local.

**How to verify:** Open CMakeLists.txt in Qt Creator, configure a Qt 6.10+ desktop kit, build with Cmd+B and run with Cmd+R. Static text, T4 strips and markers; the clock remains 10:05. Press S to capture the current window. R toggles the reference from step-01 onward.

**Screenshots:** screenshots/step-03.png.

**Validation:** This checkpoint is reconstructed for publication and is built and exercised before it is committed. Screenshots are captured from that version using the bundled free font (from step-03 onward).

**Open questions / TODO(measure):** LCD canvas size, exact layout proportions and header colour remain provisional. The 59 × 10 cm estimate and 96 × 16 count describe the older LED sign, not the LCD.

## step-04 — Live local clock

**Goal:** Bind Time now to a C++ system-clock property.

**What changed:** Clock.h, Q_PROPERTY and its change signal.

**Why:** A timer reads actual local time; the NOTIFY signal refreshes QML only when the formatted minute changes.

**How to verify:** Open CMakeLists.txt in Qt Creator, configure a Qt 6.10+ desktop kit, build with Cmd+B and run with Cmd+R. Time now matches the computer and changes at a minute boundary. Press S to capture the current window. R toggles the reference from step-01 onward.

**Screenshots:** screenshots/step-04.png.

**Validation:** This checkpoint is reconstructed for publication and is built and exercised before it is committed. Screenshots are captured from that version using the bundled free font (from step-03 onward).

**Open questions / TODO(measure):** LCD canvas size, exact layout proportions and header colour remain provisional. The 59 × 10 cm estimate and 96 × 16 count describe the older LED sign, not the LCD.

## step-04a — Continuous station scroll

**Goal:** Move the right-hand station names and dots upward repeatedly.

**What changed:** Clipped row viewport, linear NumberAnimation and repeated rows.

**Why:** Clipping protects the header; repeated content conceals the loop reset.

**How to verify:** Open CMakeLists.txt in Qt Creator, configure a Qt 6.10+ desktop kit, build with Cmd+B and run with Cmd+R. The three placeholder stations scroll while the left name stays fixed. Press S to capture the current window. R toggles the reference from step-01 onward.

**Screenshots:** screenshots/step-04a.png.

**Validation:** This checkpoint is reconstructed for publication and is built and exercised before it is committed. Screenshots are captured from that version using the bundled free font (from step-03 onward).

**Open questions / TODO(measure):** LCD canvas size, exact layout proportions and header colour remain provisional. The 59 × 10 cm estimate and 96 × 16 count describe the older LED sign, not the LCD.

## step-05 — Arrival and manual display states

**Goal:** Select the five display views manually from the keyboard.

**What changed:** DisplayController.h, arrival, Exit for and message screens, keys 1–5/Esc, mode icons and recreated SVG pictograms.

**Why:** C++ owns the selected state; a later control panel can call the same commands as the shortcuts.

**How to verify:** Open CMakeLists.txt in Qt Creator, configure a Qt 6.10+ desktop kit, build with Cmd+B and run with Cmd+R. 1 next stop; 2 Exit for; 3 arrival; 4 announcement; 5 unavailable; Esc restores the last normal view. Press S to capture the current window. R toggles the reference from step-01 onward.

**Screenshots:** screenshots/step-05-1.png, screenshots/step-05-2.png, screenshots/step-05.png, screenshots/step-05-4.png, screenshots/step-05-5.png.

**Validation:** This checkpoint is reconstructed for publication and is built and exercised before it is committed. Screenshots are captured from that version using the bundled free font (from step-03 onward).

**Open questions / TODO(measure):** LCD canvas size, exact layout proportions and header colour remain provisional. The 59 × 10 cm estimate and 96 × 16 count describe the older LED sign, not the LCD.

## Publication — Runnable Git history and the LinkedIn story

**Goal:** Publish the work with runnable earlier steps and screenshots attached to their commits.

**What changed:** Reconstructed and verified seven learning checkpoints, added a reusable real-screen smoke check, and separated ScreenshotSaver into a header so the test uses the real helper. Added tags, screenshot gallery, build instructions, artwork/font credits, a story collage and a short Mac demo. The README links to the published LinkedIn post.

**Why:** The earlier work had no real commits. Reconstructing explicitly labelled checkpoints makes it possible to study each increment without pretending the original session was committed. Dates were not backdated. A free bundled font makes public checkouts reproducible without distributing New Frank.

**How to verify:** Open CMakeLists.txt in Qt Creator, select the Qt 6.10+ desktop kit, Cmd+B then Cmd+R. Or build with CMake and run CTest. Switch to a step tag and use a separate build directory to run an earlier version.

**Screenshots:** Each step's PNG is in that step's commit; the final state has five view captures. The main README and screenshots/README.md link all of them.

**Open questions / TODO(measure):** The linked post describes pause–scroll–pause, but this source still has continuous scrolling. LCD dimensions and exact layout remain provisional. JSON journeys and Linux device deployment are future work.

**Publication final check:** The project builds from its original Qt Creator directory after becoming a standalone repository. The relocated smoke test passed; its key helper now checks window activation explicitly before delivering commands. No application behaviour changed in this final test refinement.
