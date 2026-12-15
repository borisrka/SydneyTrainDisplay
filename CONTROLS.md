# Manual display controls

Run the app and make its window active, then press a key.

| Key | Display |
| --- | --- |
| 1 | Next stop with the scrolling stopping-at list |
| 2 | Next stop with the “Exit for” panel |
| 3 | Arrival: one centred station name on white |
| 4 | Announcement in progress |
| 5 | Information not available |
| Esc | Dismiss announcement/unavailable and restore the last normal screen |
| R | Toggle the reference overlay |
| S | Save the current state to the project screenshots folder |

States stay selected until you issue another command. Changes are instant.
Holding a state key does not repeatedly trigger it.
Esc does nothing on the next-stop, exit-for or arrival screen.

For example: press **2 → 4 → Esc** to show exit information, interrupt it with
an announcement, then restore exit information. Pressing **3 → 4 → 5 → Esc**
returns to arrival.

The scrolling list pauses while hidden and resumes when you return.
The system clock continues running. Selecting a state does not advance stations.
Edgecliff and the three scrolling names are still static demonstration data.
The train and bus icons come from the supplied Transport for NSW icon guide;
the selection of connections has not been verified for this station. Announcement and unavailable screens include recreated reference pictograms.
Exit for includes the bus pictogram beside the T and B symbols.
No audio is played.

## Screenshots

Keep the reference hidden for the milestone captures.

| State key | S saves |
| --- | --- |
| 1 | screenshots/step-05-1.png |
| 2 | screenshots/step-05-2.png |
| 3 | screenshots/step-05.png |
| 4 | screenshots/step-05-4.png |
| 5 | screenshots/step-05-5.png |

S overwrites the image for that state only.

## How the commands work

DisplayController.h holds the selected state in C++. Its Q_ENUM gives the states
readable names in QML. Its Q_PROPERTY notifies the screen when the selection
changes. Each keyboard shortcut calls selectState; a later control panel can call
the same method. dismissMessage restores the last normal screen.

This is manual state selection. Timed journey simulation remains a later step.
