# Sydney Train Display — step-05

Select the five display views manually from the keyboard.

This runnable checkpoint was reconstructed from the development notes and then
verified for publication. It is not a recovered original historical commit.
Later refinements are consolidated where needed.

## Run

Open CMakeLists.txt in Qt Creator, select Qt 6.10 or newer (tested with 6.12.1
on macOS), configure, build with Cmd+B, and run with Cmd+R.

Or:
```sh
cmake -S . -B build -DCMAKE_PREFIX_PATH=/path/to/Qt/6.x/macos
cmake --build build
```

On macOS run build/appSydneyTrainDisplay.app/Contents/MacOS/appSydneyTrainDisplay.
On Linux run build/appSydneyTrainDisplay.

## This step

1 next stop; 2 Exit for; 3 arrival; 4 announcement; 5 unavailable; Esc restores the last normal view.

S saves the window to screenshots/step-05-1.png.
R toggles the half-transparent reference photo.

![Arrival and manual display states](screenshots/step-05-1.png)

![Arrival and manual display states](screenshots/step-05-2.png)

![Arrival and manual display states](screenshots/step-05.png)

![Arrival and manual display states](screenshots/step-05-4.png)

![Arrival and manual display states](screenshots/step-05-5.png)

## Context

[Development story on LinkedIn](https://www.linkedin.com/feed/update/urn:li:activity:7538465790384070656/).

The logical canvas is provisional 1920 × 320. The older LED measurement does
not establish the LCD dimensions. The planned 1920 × 480 hardware is future work.
Personal project; not affiliated with Transport for NSW.

DejaVu Sans is bundled with its licence. New Frank is not included. To use a locally licensed file, set NEW_FRANK_FONT_FILE in your local CMake configuration.

## Check this version

Run ctest --test-dir build --output-on-failure. Tests exercise the real screen and screenshot helper; normal runs save images into a temporary folder.
