# Sydney Train Display

A small C++ / Qt Quick recreation of a Sydney Trains onboard passenger display,
built in runnable learning steps.

[LinkedIn development story](https://www.linkedin.com/feed/update/urn:li:activity:7538465790384070656/)
· [Development log](DEVLOG.md) · [Keyboard controls](CONTROLS.md) ·
[15-second Mac demo](docs/demo.mp4) · [Screenshot gallery](screenshots/README.md)

![Working next-stop view](screenshots/step-05-1.png)

## What runs now

- A fixed logical canvas scaled uniformly and centred in a black window.
- A reference-photo overlay toggled with R.
- Next stop with the T4 strip and markers, live local clock and a scrolling list.
- Exit for, full-screen arrival, announcement and unavailable-information views.
- A C++ controller with manual keyboard commands, including dismissal of messages.

The station names are still demonstration data. The list repeats those names;
selecting a screen does not advance a journey. No audio is played.

## Try it in Qt Creator

1. Clone this repository and open CMakeLists.txt in Qt Creator.
2. Select a Qt 6.10+ desktop kit with Qt Quick and Qt Svg.
3. Configure, build (Cmd+B on macOS), and run (Cmd+R).
4. Activate the preview window and use the keys below.

Tested for this publication with Qt 6.12.1 on macOS, CMake and a C++17 compiler.
Qt Test is needed for the checks; use -DBUILD_TESTING=OFF for an app-only build.
The 1194 × 199 logical-point preview is fixed-size.

| Key | Action |
| --- | --- |
| 1 | Next stop and scrolling stations |
| 2 | Exit for |
| 3 | Arrival: centred station name |
| 4 | Announcement in progress |
| 5 | Information unavailable |
| Esc | Return from a temporary message to the last normal screen |
| R | Toggle reference overlay |
| S | Save the current view into screenshots/ |

## Build from the command line

```sh
cmake -S . -B build -DCMAKE_PREFIX_PATH=/path/to/Qt/6.x/macos
cmake --build build
ctest --test-dir build --output-on-failure
```

On macOS launch build/appSydneyTrainDisplay.app/Contents/MacOS/appSydneyTrainDisplay.
On Linux the executable is build/appSydneyTrainDisplay. Device deployment and
full-screen startup remain future milestones.

The smoke test opens a preview, sends actual Qt key events, checks visible views
and icon loading, tests long names, and uses the real screenshot helper.
The clock test waits for a real local minute boundary and can take about a minute.
Normal tests save captures to a temporary folder, leaving tracked screenshots alone.

## Go backwards through the build

**These are reconstructed learning checkpoints, not recovered original commits.**
The initial session was not committed as it happened. For publication, the stages
were rebuilt from the notes, compiled, run and captured. Commit dates are the
publication dates; later visual refinements are consolidated into the relevant
checkpoint. Each tag contains runnable code, a step log, checks and its screenshot.

| Checkpoint | Adds | Commit | Screenshot |
| --- | --- | --- | --- |
| [step-00](https://github.com/borisrka/SydneyTrainDisplay/tree/step-00) | Canvas | [37890b68](https://github.com/borisrka/SydneyTrainDisplay/commit/37890b68a8ee5a758d830067cf77c9f3c5b4cb7c) | [View](screenshots/step-00.png) |
| [step-01](https://github.com/borisrka/SydneyTrainDisplay/tree/step-01) | Reference overlay | [cfdd6914](https://github.com/borisrka/SydneyTrainDisplay/commit/cfdd6914c807ba4eeae13c11eaca0731cca5f252) | [View](screenshots/step-01.png) |
| [step-02](https://github.com/borisrka/SydneyTrainDisplay/tree/step-02) | Grey-box layout | [af16d6c0](https://github.com/borisrka/SydneyTrainDisplay/commit/af16d6c07f6a96d3081270ed5f62692923101aa7) | [View](screenshots/step-02.png) |
| [step-03](https://github.com/borisrka/SydneyTrainDisplay/tree/step-03) | Static next-stop content | [9f7a481c](https://github.com/borisrka/SydneyTrainDisplay/commit/9f7a481c64aa9c707d5fc2adaf4e154965946ea8) | [View](screenshots/step-03.png) |
| [step-04](https://github.com/borisrka/SydneyTrainDisplay/tree/step-04) | Live clock | [460ba752](https://github.com/borisrka/SydneyTrainDisplay/commit/460ba75210f453641401dd7277948d0aeee05d75) | [View](screenshots/step-04.png) |
| [step-04a](https://github.com/borisrka/SydneyTrainDisplay/tree/step-04a) | Continuous stopping-at scroll | [11c4d565](https://github.com/borisrka/SydneyTrainDisplay/commit/11c4d565046011915e722eda8e7e5b1f44b547d8) | [View](screenshots/step-04a.png) |
| [step-05](https://github.com/borisrka/SydneyTrainDisplay/tree/step-05) | Arrival and manual states | [57404226](https://github.com/borisrka/SydneyTrainDisplay/commit/574042265ed1c50c895b08a4d69cca239509ee1e) | [View](screenshots/step-05.png) |

For example, run the grey-box version:

```sh
git switch --detach step-02
cmake -S . -B build/step-02 -DCMAKE_PREFIX_PATH=/path/to/Qt/6.x/macos
cmake --build build/step-02
ctest --test-dir build/step-02 --output-on-failure
```

Open that checkout's CMakeLists.txt in Qt Creator to run it there.
Use a separate build directory per checkpoint. Return to the latest version with
git switch main. Save or commit your own edits before switching.

## Measurements and provisional values

The current design canvas is **1920 × 320**, defined once in Main.qml.
It is provisional. The **96 × 16** count and **about 59 × 10 cm** field estimate
describe the older amber LED sign, **not the LCD**. They do not establish or
disprove the LCD aspect ratio.

The planned 8.8-inch 1920 × 480 bar display is a separate hardware target.
The source still uses continuous scrolling at a provisional 1500 ms per row;
the pause–scroll–pause behaviour described in the LinkedIn post is not implemented.
Exact physical dimensions, spacing and header colour still need confirmation.

## Fonts and artwork

DejaVu Sans is bundled with its [licence](fonts/DEJAVU-LICENSE).
New Frank is commercial and is **not included**. You can select a locally licensed
OTF file through the NEW_FRANK_FONT_FILE CMake cache setting; keep that path in
your local build, not in source control. One layout.fontFamily binding selects
the local font when available and otherwise uses DejaVu Sans.

The checkpoint screenshots use bundled DejaVu Sans for reproducibility. The
development-story collage shows earlier captures using the locally installed
New Frank face.

[Icon sources and credits](assets/icons/README.md) distinguish the downloaded
train/bus mode symbols from the approximate recreated display pictograms.
No affiliation with Transport for NSW is implied.

## Development story

![Observe, measure, build and run](docs/development-story.png)

[Watch the Mac prototype](docs/demo.mp4). The clip demonstrates the current
prototype; it is not a Linux hardware deployment.

See [original session notes](docs/session-devlog.md) and
[publication validation](docs/validation.md).

## Next milestones

Journey JSON and a C++ source interface → phase simulator → station progression
and final-stop handling → full journey recording → optional LED mode → Linux
full-screen deployment.

Personal project by Boris Ryavkin. Not affiliated with Transport for NSW.
