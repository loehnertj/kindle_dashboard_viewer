# Dashboard Viewer

This is a lightweight Kindle extension that periodically downloads a PNG image and displays it via the Kindle `eips` command. This is similar to the popular `onlinescreensaver` extension, but does not depend on the Screensaver hack.

## Prerequisites

- **Jailbreak:** A jailbroken Kindle with ability to run unsigned extensions. See https://kindlemodding.org/jailbreaking/index.html.
- **KUAL:** Required to run the extension. https://kindlemodding.org/jailbreaking/post-jailbreak/installing-kual-mrpi/

## Configuration

**Edit settings:** After downloading, configure by editing [dashboard_viewer/dashboard_viewer_settings.txt](dashboard_viewer/dashboard_viewer_settings.txt).
- `sleeptime`: seconds between updates;
- `url`: PNG image URL, device native resolution, 8-bit grayscale

## Installation

Copy into the extension folder to your Kindle, i.e. place the files under `/mnt/us/extensions/dashboard_viewer`.

## Usage Notes

The extension does not autostart by itself. Open KUAL and choose `Dashboard Viewer` - `Start`.

Once started, the script will continue to run and update the display even when the device is not in screensaver mode. To stop it, choose `Dashboard Viewer` - `Stop` in KUAL.

It will not start automatically when the Kindle is restarted (e.g. due to empty battery).

## Troubleshooting

**Logfile:** Runtime output (stdout/stderr) is appended to `dashboard_viewer.log` and can be retrieved via USB.

If images are not updating: check network, ensure `url` is reachable and returns a PNG, and verify `sleeptime` in the settings.

If the script fails to start: verify the settings file is present at `extensions/dashboard_viewer/dashboard_viewer_settings.txt` and is readable.

## Hacking

- [dashboard_viewer/menu.json](dashboard_viewer/menu.json) - defines the KUAL menu items, i.e. toplevel entry points.
- [dashboard_viewer/bin/start.sh](dashboard_viewer/bin/start.sh) — launcher that runs the main script and redirects logs to `dashboard_viewer.log`.
- [dashboard_viewer/bin/dashboard_viewer.sh](dashboard_viewer/bin/dashboard_viewer.sh) — main loop that downloads and displays the image.
- [dashboard_viewer/dashboard_viewer_settings.txt](dashboard_viewer/dashboard_viewer_settings.txt) — user-editable settings.

## License

MIT License. Full text see [LICENSE.md](LICENSE.md)

## Contact

The script is in a works-for-me state right now. Feel free to open issues/PRs.

https://github.com/loehnertj/kindle_dashboard_viewer
