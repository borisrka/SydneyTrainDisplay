# Original session notes

These notes were written during the uncommitted development session. Some validation limitations and interim values describe that earlier moment. See the root DEVLOG and tagged checkpoints for the reconstructed, verified publication history.

# Development log

## Step 00 — Canvas

**Goal:** Show a fixed logical white canvas, uniformly scaled and centred in a black window, and save a screenshot with S.

**What changed:**
- Main.qml: replaced the station-label layout with a blank canvas; grouped canvas and preview dimensions at the top; added the S shortcut.
- main.cpp: added a small C++ screenshot helper exposed to QML.
- CMakeLists.txt: supplied the project screenshots directory to the helper so the run directory does not affect the save location.
- DEVLOG.md: started this development log.

**Why:** The canvas keeps drawing coordinates independent of the physical display. A QML binding is an expression that Qt updates when its inputs change. Here, Math.min chooses the smaller width/height scale so the entire canvas fits without distortion. Anchors keep it centred. Window colour fills any space around it with black. Minimum and maximum dimensions bind to the window dimensions to keep the preview size locked.

The canvasSize property is the single place to change the design dimensions. previewSize controls the separate preview window dimensions. These dimensions use logical units; a Retina screenshot can contain more physical pixels.

Q_OBJECT enables Qt's meta-object features for the C++ helper; Q_INVOKABLE makes save callable from QML. The context property gives QML access to that helper. grabWindow captures the window content, including any black bands, without macOS window decorations. Saving S again replaces the same image.

**How to verify:**
1. Open CMakeLists.txt in Qt Creator (File → Open File or Project).
2. Select the installed desktop Qt 6.12.1 for macOS kit and configure the project if prompted.
3. Build → Build Project (Cmd+B).
4. Click the green Run triangle (Cmd+R).
5. Expect a blank white 1194×199 logical-point window with an empty title and no station text.
6. With the preview active, press S. Check Application Output for “Screenshot saved” and open screenshots/step-00.png in this project.
7. To check letterboxing, temporarily change previewSize to Qt.size(1194, 300), rebuild and run: expect equal black bands above and below the white canvas. Restore Qt.size(1194, 199) and rebuild before taking the milestone screenshot.

**Validation:** Built successfully with the existing Qt 6.12.1 macOS Debug kit and launched the executable without QML errors. Visual appearance and the S key still need the manual check above.

**Screenshot filename:** screenshots/step-00.png.

**Open questions / TODO(measure):**
- Measure the real LCD panel and update canvasSize (currently provisional 1920×320).
- The existing project requires Qt 6.10 or newer and the installed kit is 6.12.1. No Qt version migration was made in this milestone; the requested LTS kit choice remains to be confirmed.
- No colours, fonts, journey data or reference overlays are introduced in this step.

## Step 01 — Reference overlay

**Goal:** Toggle a half-transparent reference photo over the canvas with R.

**What changed:**
- reference/next-stop.jpg: converted Boris's first attached next-stop photo from WebP to JPEG, preserving the full photograph.
- Main.qml: added an Image filling the canvas, an opacity constant of 0.5, a visibility property initially false, and the R shortcut.
- main.cpp: exposed the reference file URL to QML and changed the screenshot filename to step-01.png.
- CMakeLists.txt: defined the reference photo path in the project directory.

**Why:** An Image is a Qt Quick item for drawing a picture. anchors.fill makes it match its parent canvas. As a child of the canvas, it shares the canvas scaling. Image.Stretch deliberately stretches the photograph across the entire canvas. Opacity 0.5 blends the photograph equally with the white background. The visible binding follows referenceVisible; R flips that boolean between true and false. No animation is used. The reference remains an external file, so replacing it at the same path does not require rebuilding (restart the app to reload it). This project path is a development aid; deployment paths come later.

**How to verify:**
1. In Qt Creator, open CMakeLists.txt and use the existing Qt 6.12.1 macOS desktop kit.
2. Stop any previous running preview, then Build → Build Project (Cmd+B).
3. Click Run (Cmd+R). The canvas starts blank white.
4. With the preview active, press R: the full first photograph should appear stretched across the canvas at 50% opacity.
5. Press R again: it should immediately disappear. Press R once more to show it.
6. Press S with the overlay visible. Check Application Output for “Screenshot saved” and open screenshots/step-01.png.

**Validation:** The project built successfully with the installed Qt 6.12.1 macOS Debug kit. The executable launched without QML or image-loading errors. Keyboard toggling and the resulting screenshot still require the manual check above.

**Screenshot filename:** screenshots/step-01.png (overlay visible).

**Open questions / TODO(measure):**
- The supplied photograph includes the surrounding carriage and perspective distortion. It is usable for testing the overlay, but accurate layout tracing needs a cropped, straightened reference replacing this JPEG.
- Canvas dimensions remain provisional until the LCD is measured.
- This milestone does not confirm the T4 header or line colours.

## Step 02 — Next-stop layout in grey boxes

**Goal:** Establish the next-stop screen regions as plain grey rectangles without text.

**What changed:**
- Main.qml: added the vertical strip, left header and large name area, thin divider, right header and three station-row boxes.
- Main.qml: grouped provisional proportions, derived dimensions and diagnostic greys in one QtObject named layout.
- main.cpp: changed S to save step-02.png.

**Why:** Grey boxes let us inspect the structure before adding text and markers. QtObject groups settings without drawing anything. Horizontal measurements derive from canvas width; vertical measurements derive from canvas height. The name area and row heights use the remaining space after the header and gaps, so the layout does not depend on a 6:1 canvas. All guessed proportions are explicitly marked TODO(measure). The greys only distinguish the boxes and are not proposed real train colours.

A Repeater creates three copies of a Rectangle. Each copy receives an index (0, 1 or 2), which determines its vertical position. The reference Image is declared after the rectangles, so it draws above them and still toggles with R.

**How to verify:**
1. In Qt Creator, open CMakeLists.txt with the Qt 6.12.1 macOS desktop kit.
2. Stop the previous preview. Build → Build Project (Cmd+B), then Run (Cmd+R).
3. Expect a white canvas with a narrow grey strip near the left, a grey header over a large light-grey name area, a thin dark-grey vertical divider, and a right grey header over three equally sized light-grey rows. White gaps separate the boxes. There should be no text, dots or circle marker.
4. Press R to inspect the photo overlay; press R again to hide it.
5. With the reference hidden, press S and open screenshots/step-02.png.
6. Optional proportion check: temporarily change canvasSize to Qt.size(1280, 320), rebuild and run. The same regions should fit in the narrower canvas, centred with black bands at the sides. Restore Qt.size(1920, 320) and rebuild before taking the milestone screenshot.

**Validation:** Built successfully with the installed Qt 6.12.1 macOS Debug kit and launched without QML errors. Visual alignment, R toggling and the screenshot shortcut still require the manual check above. The optional canvas-size check was not run.

**Screenshot filename:** screenshots/step-02.png (reference hidden).

**Open questions / TODO(measure):**
- Measure the LCD canvas dimensions and the strip, divider, header, gaps and column proportions.
- The full reference photo still includes carriage surroundings and perspective distortion; it cannot yet support precise tracing.
- Final header and T4 line colours remain unconfirmed. Diagnostic greys are placeholders.

## Step 03 — Static next-stop content

**Goal:** Replace the diagnostic boxes with static text, line strips and station markers.

**What changed:**
- Main.qml: added “Next stop”, “Edgecliff”, “Stopping at”, static “Time now 10:05”, and Edgecliff / Kings Cross / Martin Place rows. Added a large outlined circle and three smaller station markers on azure strips.
- Main.qml: replaced diagnostic greys with white content, black text and blue headers with white text. Boris confirmed blue is correct for the T4 header during this step.
- Main.qml: grouped font, colour and layout settings; moved the left strip close to the edge and adjusted the column split using the improved reference as a visual guide.
- fonts/DejaVuSans.ttf and fonts/DEJAVU-LICENSE: added the free stand-in font and its redistribution licence. No New Frank files were added.
- CMakeLists.txt: bundled the stand-in font as a QML resource.
- reference/next-stop.jpg: replaced the earlier full-carriage photo with Boris's new closer reference, converted to JPEG without cropping or straightening.
- main.cpp: changed S to save step-03.png.
- screenshots/step-03.png: captured the rendered static screen during verification.

**Why:** Text draws each label. FontLoader loads the bundled free font; layout.fontFamily selects it in one place, which can later be changed to a locally installed New Frank family. Text.Fit reduces the font size if necessary to fit the given width and height. Text remains static, with no transitions. A Rectangle with equal width and height and radius equal to half its width makes a circle; its white fill and coloured border form the marker. The Repeater now uses a list of station strings, supplied to each row as modelData.

All dimensions still derive from the canvas. Blue is confirmed as the header colour, while the particular hex values and precise proportions remain provisional. No SP badges, live clock or journey logic were introduced.

**How to verify:**
1. In Qt Creator, open CMakeLists.txt with the installed Qt 6.12.1 macOS desktop kit.
2. Stop the old preview. Build → Build Project (Cmd+B), then Run (Cmd+R).
3. Expect a white screen with a blue header, “Next stop” over a large black “Edgecliff”, a large outlined circle on the left strip, and the three named stations with small markers on the right.
4. The right header should read “Stopping at” and “Time now 10:05”. The time must remain unchanged.
5. Press R to inspect the improved reference, then R again to hide it.
6. With the reference hidden, press S to save screenshots/step-03.png.

**Validation:** The app built and launched without QML errors. A temporary external Qt harness loaded the same Main.qml and font, changed the main name to Bondi Junction and Wolli Creek, and checked rendered content width and height against the name area. Both passed (widths about 877 and 682 logical units respectively, within a 972-unit area). It restored Edgecliff and saved the rendered window to screenshots/step-03.png; that image was visually inspected. The harness was kept outside the project. The S and R keyboard actions still need the manual check above.

**Screenshot filename:** screenshots/step-03.png (reference hidden).

**Open questions / TODO(measure):**
- Sample the exact T4 azure line and blue header hex values from a suitable real photo.
- Measure the LCD canvas and refine all provisional spacing, text sizes and marker sizes.
- The improved reference still has perspective distortion and surrounding bezel; overlay alignment remains approximate.
- New Frank may have different metrics, so repeat long-name checks after swapping locally.
- The clock is deliberately static until milestone 4.

### Step 03 correction — Confirmed T4 line colour

**Goal:** Use Boris's supplied T4 line colour.

**What changed:** Main.qml now sets the single lineColour constant to #005AA3. This updates both vertical strips and all marker borders. The separate headerColour is unchanged.

**Why:** The supplied specification replaces the provisional line colour: CMYK 100/69/4/1; RGB 0/90/163; HEX #005AA3; PMS 2935C; vinyl AVERY 841 SCUBA BLUE. These values were provided by Boris; the display uses the RGB hex value.

**How to verify:** Stop the old preview in Qt Creator, press Cmd+B then Cmd+R. Check the darker blue strips and marker borders. With the reference hidden, press S to replace screenshots/step-03.png.

**Screenshot filename:** screenshots/step-03.png (refresh after this correction).

**Open questions / TODO(measure):** The T4 line colour is now resolved, superseding the earlier line-colour TODO. The exact header blue and layout measurements remain open. Milestone 4 has not started.

**Correction validation:** Build passed and the updated app launched without QML errors. The external layout harness refreshed screenshots/step-03.png with the confirmed line colour.

### Step 03 correction — Local New Frank and body text colour

**Goal:** Preview with Boris's local commercial font and supplied body-text colour.

**What changed:** Main.qml uses body text #4C4C4E and an optional local FontLoader, falling back to bundled DejaVu Sans. The font family remains selected in layout.fontFamily. CMakeLists.txt adds the optional NEW_FRANK_FONT_FILE cache setting; main.cpp exposes its file URL. This build's local setting points to <local New Frank OTF file>. No commercial font files were copied into the project or bundled. The folder contains Condensed and Compressed faces, but no standard-width regular face, so Condensed Regular was chosen.

**Why:** A CMake cache setting belongs to the local build, allowing other machines to use the free fallback or select their own licensed file. FontLoader reports Ready after successfully loading; the family binding then selects it. The supplied colour image's hex #4C4C4E corresponds to RGB 76/76/78, while its printed RGB reads 76/76/87. The implementation follows the hex pending clarification.

**How to verify:** Stop the old preview in Qt Creator, build with Cmd+B and run with Cmd+R. Expect condensed New Frank lettering and dark grey station text; the blue header still has white text. Press S with the reference hidden to save screenshots/step-03.png. To configure another build, open Projects → Build Settings → CMake and set NEW_FRANK_FONT_FILE to the desired local OTF file, then reconfigure and rebuild. Leave it empty for DejaVu Sans.

**Validation:** Build and app launch passed without QML errors. The external runtime harness loaded the local font and repeated the long-name checks: Bondi Junction and Wolli Creek both fit (about 720 and 540 logical units wide in a 972-unit area). Refreshed and visually inspected screenshots/step-03.png.

**Screenshot filename:** screenshots/step-03.png.

**Open questions / TODO(measure):** Confirm the body-colour hex/RGB discrepancy and whether Condensed Regular is the intended New Frank face. Precise header colour and layout measurements remain open. Milestone 4 has not started.

### Step 03 correction — White clearance beside header strips

**Goal:** Match the white separation between the header backgrounds and vertical line strips shown in Boris's annotated reference.

**What changed:** Main.qml splits the header background into two rectangles. A single headerLineGap setting leaves white space after the left strip and on both sides of the central strips at header height. It derives from canvas width and is marked TODO(measure). Existing strip positions, markers and the current header colour setting were preserved.

**Why:** The white canvas shows through wherever the header rectangles stop short of the strips. Two backgrounds make these gaps explicit without covering the strips with extra white rectangles.

**How to verify:** Stop the old preview in Qt Creator; Cmd+B then Cmd+R. Look for narrow white vertical gaps between the header backgrounds and the coloured strips. Press S with the reference hidden to save screenshots/step-03.png.

**Validation:** Build and app launch passed without QML errors. The runtime harness refreshed screenshots/step-03.png and the image was inspected for the header gaps.

**Screenshot filename:** screenshots/step-03.png.

**Open questions / TODO(measure):** Measure the exact white clearance. This remains a milestone 3 refinement; the live clock has not started.

## Step 04 — Live Time now clock

**Goal:** Display the computer's current local time as HH:mm and keep it updated.

**What changed:**
- Clock.h: added a small C++ clock object, initialized from the system clock and checked every second.
- main.cpp: exposed the clock to QML as displayClock and changed S to save step-04.png.
- Main.qml: bound the existing Time now label to displayClock.timeText.
- CMakeLists.txt: registered Clock.h with the application build.

**Why:** Q_PROPERTY makes a C++ value readable by QML. READ names its getter; NOTIFY names the signal that tells QML to update a binding. QTimer emits timeout regularly; the connected function reads the actual system time instead of counting elapsed minutes. When the formatted minute changes, timeTextChanged is emitted. The display changes instantly without animation. The one-second refresh interval is a technical polling choice, not a measured train timing.

**How to verify:**
1. In Qt Creator, stop the previous preview and select the existing macOS desktop kit.
2. Build with Cmd+B, then run with Cmd+R.
3. Expect the existing next-stop screen with Time now showing the computer's local time in 24-hour HH:mm format.
4. Watch across a minute boundary: the minute should update within about a second under normal operation.
5. Keep the reference hidden and press S to save screenshots/step-04.png.

**Screenshot filename:** screenshots/step-04.png.

**Open questions / TODO(measure):**
- The clock uses the operating system timezone; set the future Linux device to Australia/Sydney for Sydney time.
- Existing canvas, layout and exact header-colour questions remain open. No arrival screen or journey simulator was added.

**Validation:** Build and app launch passed without QML errors. An external temporary Qt harness loaded the actual screen and Clock class, checked the initial label against system time, and observed the live binding update from 13:59 to 14:00 at the real minute boundary. It captured screenshots/step-04.png after that update. The harness is outside the project.

## Step 04a — Continuous stopping-at scroll

**Goal:** Add the persistent upward station-list movement Boris requested from his screen recording.

**Reference evidence:** Inspected the supplied 13.15-second recording “2026-12-15 at 2.07.07 PM.mov” with the video-understanding skill. From roughly 0–9 seconds, the right-hand station names and dots scroll upward while the main station, headers and clock remain fixed. At roughly 10 seconds the right panel switches to “Exit for”; that separate panel is outside this increment. Playback controls were ignored. The clip does not show the scroll returning to its first station.

**What changed:**
- Main.qml: placed the right-hand rows in a clipped viewport below the header, animated the row container upward, and repeated the start of the list after its end to make a continuous loop.
- Main.qml: kept the three static placeholder names in a single list and added scrollMsPerRow, provisionally 1500 milliseconds per row, marked TODO(measure).
- main.cpp: changed S to save step-04a.png.
- screenshots/step-04a.png: captured the view during scrolling.

**Why:** NumberAnimation changes a numeric property over time; here it changes the container's y coordinate. Easing.Linear keeps the speed constant, and Animation.Infinite repeats the movement. clip hides portions of rows outside the stopping-at body, keeping the header clear. Extra rows repeat the beginning so the visible content matches when the animation resets. The percent operator maps repeated row indexes back to the three station names. This loops placeholder content for the animation preview; it does not simulate passing stations.

This explicit request adds scrolling to the previously static design. The main station name still stays static, and no fades were introduced. Existing colours and font settings were preserved.

**How to verify:**
1. In Qt Creator, stop the previous preview.
2. Use the existing macOS desktop kit, build with Cmd+B, then run with Cmd+R.
3. Expect Edgecliff on the left to stay still. On the right, Edgecliff, Kings Cross and Martin Place and their dots move steadily upward, clipped at the header and canvas bottom.
4. Watch for at least two cycles (about nine seconds). The three placeholder names should repeat without a blank gap or visible jump.
5. Check that the header and live clock remain fixed. R still toggles the reference.
6. With the reference hidden, press S during motion to save screenshots/step-04a.png. The exact row positions depend on when S is pressed.

**Validation:** Build and app launch passed without QML errors. An external temporary Qt harness checked that the row container moved upward between samples, wrapped after a cycle, and retained the correct clock text. It captured screenshots/step-04a.png during movement; the image was visually inspected. The harness remains outside the project.

**Screenshot filename:** screenshots/step-04a.png.

**Open questions / TODO(measure):**
- Measure the exact scrolling rate from the original footage; 1500 ms per row is an approximation.
- The continuous loop of three names is a preview choice requested for persistent motion, not a verified real-display end-of-list behaviour.
- Full remaining-journey data, end-of-list rules and the “Exit for” panel remain later work. Milestone 5 has not started.

## Step 05 — Arrival screen and manual state commands

**Goal:** Let the operator select display states from the keyboard whenever desired.

**Scope:** Boris explicitly requested keyboard commands after step 04a, expanding this increment beyond the originally planned static arrival screen. This completes the static arrival view and adds manual state switching; it does not implement the timed journey simulator.

**Reference evidence:** Reused the inspected 2.07.07 PM clip for continuous stopping-at scrolling and its switch to “Exit for.” Inspected the other four supplied recordings with Video Understanding: 2.02.25 PM shows “Exit for” and “Stopping at”; the usable beginning of 2.02.40 PM shows the stopping list; 2.06.16 PM shows “Announcement in progress” around 0–8 seconds and “Information not available. Visit transportnsw.info” around 12–20 seconds. The 2.05.40 PM recording is tightly cropped to the upper reflection and does not clearly establish another screen state. Playback controls and YouTube play/pause symbols were ignored. The arrival view follows Boris's original field photo and requirements.

**What changed:**
- DisplayController.h: added named C++ states, a selectState command and dismissal of temporary messages back to the last normal screen.
- main.cpp: exposed the controller to QML and made screenshot filenames depend on the selected state.
- Main.qml: added keys 1–5 and Esc, a centred arrival station, an Exit for panel and two full-canvas text messages. Bound screen visibility to the controller state. Paused scrolling when hidden. Kept the clock running.
- CMakeLists.txt: included the controller for Qt's type registration.
- CONTROLS.md: documented commands, state behaviour and screenshot filenames.
- screenshots/step-05.png and step-05-{1,2,4,5}.png: captured the five states.

**Why:** Q_ENUM makes the C++ state names available to QML; QML_ELEMENT registers the type so expressions can use names such as DisplayController.Arrival. QML_UNCREATABLE means the application supplies the controller instance instead of letting the screen construct another. The state Q_PROPERTY and its change signal let QML show the selected view immediately. Q_INVOKABLE exposes the commands so both keyboard shortcuts and a future control panel can use the same C++ logic. Temporary messages remember the last normal screen, so Esc has a predictable return destination. No timer chooses display states.

Exit-for content currently uses plain placeholder labels “Train   Bus”; real connection data is not yet wired. The message screens use text without the reference pictograms. No branding assets or playback symbols were added. Existing font, body colour and current header colour were preserved.

**How to verify:**
1. Open CMakeLists.txt in Qt Creator with the existing macOS desktop kit.
2. Stop the old preview, build with Cmd+B, then run with Cmd+R.
3. Make the preview active. Press 1: the existing next-stop list scrolls.
4. Press 2: the right panel switches instantly to Exit for; the main station and clock remain.
5. Press 3: only a large centred Edgecliff appears on white.
6. Press 4: Announcement in progress fills the white screen.
7. Press 5: Information not available and Visit transportnsw.info appear.
8. Press Esc: return to arrival, the last normal screen selected in this sequence.
9. Try 2 → 4 → Esc: return to Exit for. Try 1 → 4 → Esc: the stopping list resumes.
10. R still toggles the reference. Hide it, press 3, then S to save screenshots/step-05.png. Other states save separate images listed in CONTROLS.md.

**Validation:** Build and app launch passed without QML errors. An external temporary QtTest harness loaded the actual QML and controller, delivered keys 1–5, and checked the resulting controller state and visible views. It verified Esc restoration through successive messages, no effect from Esc on a normal screen, and pause/resume of hidden scrolling. All checks passed. Captured all five views and visually inspected arrival, exit-for and both message screens. The harness remains outside the project.

**Screenshot filename:** screenshots/step-05.png (arrival), plus screenshots/step-05-1.png, step-05-2.png, step-05-4.png and step-05-5.png for the other states.

**Open questions / TODO(measure):**
- Refine arrival and message text sizes after measuring the LCD; they derive from canvas height and remain provisional.
- Verify station-specific connections before replacing the Exit for placeholder.
- Reference pictograms are omitted in this minimal increment.
- Journey files, real data bindings and automatic phase simulation remain later milestones. State selection currently does not change stations.

### Step 05 correction — Transport mode icons

**Goal:** Replace the Exit for placeholder text with the symbols from Boris's supplied icon guide.

**What changed:** Downloaded sydney_trains.png and sydney_buses.png unchanged from Transport for NSW's “Key to icons and line codes” page into assets/icons. Added source credit and direct asset URLs in assets/icons/README.md, bundled the two PNGs in CMake, and replaced the connection text with a QML Row containing two Images. Icon size and spacing are named provisional constants. Updated CONTROLS.md and screenshots/step-05-2.png.

**Why:** Row positions its child items side by side with the configured spacing. Image.PreserveAspectFit keeps the icons' proportions. Bundling the images makes rendering independent of internet access. Boris explicitly requested these specific mode symbols, updating the original restriction on branding assets for this use. No corporate logo was added.

**How to verify:** In Qt Creator, stop the old preview, Cmd+B then Cmd+R. Activate the preview and press 2. Expect the orange train T and blue bus B symbols under Exit for. Hide the reference and press S to save screenshots/step-05-2.png.

**Validation:** Build and app launch passed without QML errors. The external Qt harness sent key 2, verified both images were loaded and visible, and captured screenshots/step-05-2.png. The image was visually inspected.

**Screenshot filename:** screenshots/step-05-2.png.

**Open questions / TODO(measure):** The supplied page does not include the announcement pictogram seen in the recording; that screen remains text-only. The page provides the two mode symbols as 32×32 PNGs, so larger rendering can soften their edges. Icon size and spacing remain provisional, and station-specific connection selection still needs data verification.

### Step 05 correction — Message and bus pictograms

**Goal:** Add the corresponding announcement, unavailable-information and bus pictograms from Boris's references.

**What changed:** Added three small SVG recreations in assets/icons: announcement.svg, information-unavailable.svg and bus-pictogram.svg. The supplied Desktop files are full display screenshots, so their pictograms were recreated as vector artwork without embedding the surrounding screen or text. Main.qml now displays the message icon to the left of its text, using named size and spacing settings, and adds the bus pictogram beside the T and B symbols. CMake now bundles these assets and links Qt Svg for rendering. Restored shortcut 4, which was absent in the working QML during verification. Updated source notes, CONTROLS.md and the three affected screenshots.

**Why:** SVG describes shapes rather than a fixed grid of pixels, so these pictograms remain sharp as the canvas scales. The message text starts after the icon and its gap, preventing overlap. Image.PreserveAspectFit retains each icon's proportions. QML selects the appropriate message icon from the current controller state.

**How to verify:** Stop the previous preview in Qt Creator, Cmd+B then Cmd+R. Press 2 to see T, B and the bus outline. Press 4 to see the face-and-sound-waves icon beside Announcement in progress. Press 5 to see the white exclamation mark on a cyan circle beside Information not available. Hide the reference and press S in each state.

**Validation:** Build passed. The external Qt harness delivered keys 2, 4 and 5, checked each icon was loaded and visible, checked that message text fitted its available width without overlapping the icon, and refreshed all three state screenshots. The screenshots were visually inspected. The initial shortcut failure was traced to missing key 4 in Main.qml; after restoring it, all checks passed.

**Screenshot filenames:** screenshots/step-05-2.png, screenshots/step-05-4.png and screenshots/step-05-5.png.

**Open questions / TODO(measure):** The three drawings approximate the reference shapes. Their cyan (#00A9E0), message icon size and spacing remain provisional. Exact official vector originals could replace them later without changing the screens. No journey or simulator work was added.
