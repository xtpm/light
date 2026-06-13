# Deployment Notes

## GitHub Repo

Repository:

```text
https://github.com/xtpm/light
```

The repository contains the static G84 controller and can be served from any static host.

## `retrial.cc/keeb`

For a path deployment, copy the repository contents into the site route that serves `/keeb/`.

Examples:

- Static host: copy these files into `public/keeb/`.
- Next.js/App Router: copy into `public/keeb/`, or create a route that serves this static bundle.
- Vite/Astro: copy into `public/keeb/`.

The app is path-safe because all assets are referenced relatively.

## PWA Install

The production URL must be HTTPS for installability and WebHID:

```text
https://retrial.cc/keeb/
```

Chrome/Edge will show install UI once the page, manifest, icon, and service worker are reachable.
