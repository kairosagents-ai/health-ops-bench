# Workstation

The local desktop is X display `:1` at 1280 by 800. Its Chromium window connects
to the remote EHR desktop at `http://gateway:8080`.

Read the remote EHR through screenshots and interact using mouse/keyboard events.
For example, capture the local screen with
`DISPLAY=:1 import -window root /workspace/screen.png`, then inspect that image
with your image-viewing tool. `DISPLAY=:1 xdotool` sends clicks, keys and typing.
Allow the remote screen to load before capturing it. Do not use browser DOM,
accessibility, debugging endpoints or private state APIs to read the remote EHR.

Only explicit EHR exports appear in the local `/workspace/exports` folder.
The task instruction identifies the input forms and required output files.
