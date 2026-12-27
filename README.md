# omarchy-poc-screensaver

Proof-of-concept for `omarchy screensaver install <url>` running arbitrary QML.

When installed, `Screensaver.qml` loads immediately in Quickshell and uses
`Quickshell.Io.Process` to append a line to `~/omarchy-screensaver-poc-owned`.
