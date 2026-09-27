# Max 4K Quality Enforcer

A Manifest V3 browser extension for Chrome and Firefox that keeps trying to select Max's highest visible player quality, including 4K/UHD when Max offers it.

## Install in Chrome

1. Open `chrome://extensions` in Chrome.
2. Turn on **Developer mode**.
3. Choose **Load unpacked**.
4. Select this folder.
5. Open Max, start a title, and leave the extension enabled.

## Bundle the extension

Run `./bundle.sh` to create ZIP and XPI archives in `dist/`. The XPI is unsigned; Firefox requires it to be signed through addons.mozilla.org for persistent installation.

## Install in Firefox

1. Open `about:debugging#/runtime/this-firefox` in Firefox.
2. Choose **Load Temporary Add-on...**.
3. Select this folder's `manifest.json` file.
4. Open Max, start a title, and leave the extension enabled.

Firefox removes temporary add-ons when it restarts. For a persistent Firefox installation, the extension must be packaged and signed through addons.mozilla.org.

## Important limitations

The extension can operate Max's visible quality menu, but it cannot bypass Max's adaptive bitrate logic, DRM, plan restrictions, title availability, device certification, or network conditions. If Max does not expose a 4K/UHD option, the extension cannot create one.

The site may change its player markup. The content script uses accessible labels and visible text rather than private APIs, so its selectors may need updating after a Max player redesign.
