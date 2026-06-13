# retrial g84

Static WebHID lighting controller for the EPOMAKER G84.

## Run Locally

```powershell
powershell -ExecutionPolicy Bypass -File .\server.ps1
```

Open `http://localhost:4173/` in Chrome or Edge, plug the keyboard in over USB-C, then connect from the app.

## Install As A PC App

Chrome and Edge can install this as a standalone app because it includes a web app manifest and service worker.

1. Open the app on `http://localhost:4173/` or `https://retrial.cc/keeb/`.
2. Use the browser install button in the address bar.
3. Launch it later from the Start menu as `retrial g84`.

WebHID requires Chrome/Edge and a secure context. `localhost` works for local development; production should use HTTPS.

## Deploy At `retrial.cc/keeb`

This app uses relative URLs, so it can be copied into any static `/keeb/` folder.

Required files:

```text
index.html
styles.css
app.js
manifest.webmanifest
sw.js
icon.svg
vendor/Epomaker_G84.JSON
```

If `retrial.cc` is a static site, copy those files into its `keeb` route/folder and deploy. If it is behind a framework router, serve this directory as static assets at `/keeb/`.

## Controls

- Main RGB matrix/backlight
- Logo lighting
- Side lighting
- VIA/QMK effects, brightness, speed, hue, saturation
- Profile import/export

The app uses the standard VIA lighting commands from the official G84 JSON. Per-key static painting needs firmware support beyond the stock VIA lighting menu.
