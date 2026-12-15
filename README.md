# Sydney Train Display — step-04a

Move the right-hand station names and dots upward repeatedly.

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

The three placeholder stations scroll while the left name stays fixed.

S saves the window to screenshots/step-04a.png.
R toggles the half-transparent reference photo.

![Continuous station scroll](screenshots/step-04a.png)

## Context

[Development story on LinkedIn](https://www.linkedin.com/feed/update/urn:li:activity:7538465790384070656/).

The logical canvas is provisional 1920 × 320. The older LED measurement does
not establish the LCD dimensions. The planned 1920 × 480 hardware is future work.
Personal project; not affiliated with Transport for NSW.

DejaVu Sans is bundled with its licence. New Frank is not included. To use a locally licensed file, set NEW_FRANK_FONT_FILE in your local CMake configuration.

## Check this version

Run ctest --test-dir build --output-on-failure. Tests exercise the real screen and screenshot helper; normal runs save images into a temporary folder.
