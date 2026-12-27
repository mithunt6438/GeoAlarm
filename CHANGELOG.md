# Changelog

All notable changes to **GeoAlarm** (`com.mithun.geoalarm`) are documented here.
This project adheres to [Semantic Versioning](https://semver.org/).

## [2.4.0] - 2026-12-27

### Added
- **15 km slider & unlimited custom radius.** Expanded the location picker slider from 3 km up to 15 km using piecewise steps (`100 m – 1 km` by 100 m, `1.25 – 3 km` by 250 m, `3.5 – 15 km` by 500 m) with automatic map zoom-out for larger circles, and removed the 100 km ceiling in the custom radius dialog (up to Earth's half-circumference).
- **Volume & Power button alarm stop (ON by default).** Press Volume Up, Volume Down, or Power to immediately dismiss a ringing alarm over the lock screen or in the background without changing alarm volume. Includes an on-screen hint and a toggle under **Settings → Alarm sound**.

### Fixed
- **Sound picker cancel bug.** Cancelling the ringtone or audio file picker no longer resets the displayed sound name to "Default alarm tone" when a custom tone was previously set.
- **Sound preview button state.** The Stop preview icon now resets back to Play automatically when the preview tone finishes or the screen pauses.
- **One-shot fallback notification spam.** Non-repeating alarms are now consumed if `AlarmForegroundService` falls back to a notification, and fallback notifications are cleared on alarm dismissal.
- **Watch service lifecycle & watchdog cleanup.** Re-registers the system-state receiver on quick service restart, cancels orphan watchdog wakeups inside `stopWatching()`, guards `stopLocationWatch`/`stopAlarm` service calls safely, fixes `PendingIntent` request-code collisions, and auto-heals a stopped watch service when reopening the app.
- **Location picker & custom radius polish.** Fixed search-clear (`X`) debounce/coordinate race condition, initial map zoom for speed-widened radii, and Miles floor rounding (`0.07 mi` / `330 ft`) when toggling units at 100 m.

## [2.3.0] - 2026-12-21

### Added
- **Google Maps, Satellite (Hybrid), and Satellite map styles.** Added Google Maps as the default map view alongside Satellite (Hybrid), Satellite, and OpenStreetMap styles, with a layer switcher directly in the location picker. Satellite views preserve true colors in dark mode.
- **Google Maps URL coordinate parsing.** Paste Google Maps links (`@lat,lng`, `q=lat,lng`, `ll=lat,lng`, `center=lat,lng`) directly into the search bar to jump to the exact coordinates offline.

## [2.2.2] - 2026-12-21

### Fixed
- **Blank startup screen on release builds.** Registered all Android plugins cleanly, added R8 keep rules, and hardened startup initialization with try/catch guards.
- **GeoAlarm release branding.** Set application ID (`com.mithun.geoalarm`), app name, and custom icon/branding.

## [2.2.1] - 2026-12-16

### Added
- **Trigger on leaving.** Choose whether an alarm fires when **Arriving** in or **Leaving** your chosen area, with exit-aware alarm and notification wording.
- **"Always" repeat mode & cleaner schedule sheet.** Split frequency (**Once** / **Daily** / **Always**) from weekday chips so an alarm can ring on every re-entry or exit on selected days.
- **Opt-in auto-stop on exit.** Optional per-alarm switch (off by default, with confirmation prompt) that stops a ringing arrival alarm automatically if you leave the chosen area.
- **Faster map aiming & editing.** "Add alarm" opens at the current map view center, and long-pressing any alarm pin on the map opens edit mode directly.

## [2.2.0] - 2026-12-05

### Added
- **Regular notification mode, active time-of-day windows, Nth-arrival trigger, and background media pause/resume.**
- **Hardened offline GPS recovery** under Xiaomi / OEM Battery Saver, Android 14+ foreground service compliance, and 30-day offline map tile caching.
