# Privacy Policy

**GeoAlarm** (`com.mithun.geoalarm`) · last updated 27 December 2026

## The short version

GeoAlarm has no account system, no analytics, no advertising, and no
server of its own. Your saved destinations and your GPS location never leave
your phone, because there is nowhere for them to go.

## What the app stores

Everything below is stored **only on your device**, in the app's private
storage, and is deleted when you uninstall the app:

| Data | Why | Where |
|---|---|---|
| Saved destinations (label, coordinates, radius, schedule) | To know when to wake you | Device only |
| Alarm sound, vibration, and hardware-button stop preferences | To ring and stop the way you chose | Device only |
| Distance unit (km / miles), map style, and theme preference | To remember your display settings | Device only |
| Cached map tiles (up to 30 days) | So maps still render offline | Device only |

## Location

GeoAlarm uses your location **solely** to measure how far you are from a
destination you saved, and to ring an alarm when you arrive or leave.

- Your location is processed on your device and is **never transmitted**
  anywhere.
- It is **not stored** — each GPS fix is compared against your saved
  destinations and discarded.
- Background location access is required so the alarm works while the app is
  closed and your screen is off.
- Location access stops completely when you have no active alarms.

## Network connections

**The alarm makes none.** Detecting arrival uses GPS/GNSS, which is a
receive-only radio, and distance checks happen locally on your phone. It rings
with no internet connection or SIM card at all.

Two optional UI features use the network while you are actively viewing the map
or searching by name:

1. **Map tiles** — Depending on the map style you pick in the layer switcher:
   - **Google Maps / Satellite (Hybrid) / Satellite** (`mt1.google.com`) —
     default raster map and satellite tiles.
   - **OpenStreetMap & community styles** (`tile.openstreetmap.org`,
     `tile-a.openstreetmap.fr`, `tile.opentopomap.org`,
     `a.tile-cyclosm.openstreetmap.fr`) — optional open-source map styles you
     can switch to anytime.
2. **Place search & reverse geocoding**:
   - **Photon** (`photon.komoot.io`) — autocomplete place search as you type.
     Photon is free software (Apache 2.0) hosted by Komoot.
   - **OpenStreetMap Nominatim** (`nominatim.openstreetmap.org`) — converting a
     picked map point into a street address, and fallback place search.

As with any map app, tile and search requests reveal your IP address to the
tile/geocoding provider along with the map region you are viewing or the query
you typed. When searching by name, the app sends the approximate centre of the
visible map as a ranking hint so nearby places appear first.

What is **never** sent anywhere:

- Your saved alarms or labels
- Your live GPS track or background location fixes
- Anything at all when you paste coordinates or a Google Maps link directly
  into the search bar

Map tiles are requested only for areas you view (and optionally prefetched once
around a new alarm, which you can disable in **Settings → Offline maps**) and
kept locally for 30 days.

There is no GeoAlarm server, and no other network connection is made.

## Permissions and why each is needed

| Permission | Purpose |
|---|---|
| `ACCESS_FINE_LOCATION` / `ACCESS_COARSE_LOCATION` | Measure distance to your destination |
| `ACCESS_BACKGROUND_LOCATION` | Let the alarm work while the app is closed and screen is off |
| `FOREGROUND_SERVICE` + `_LOCATION` + `_MEDIA_PLAYBACK` | Keep watching and play looping alarm audio without being killed |
| `POST_NOTIFICATIONS` | Show the alarm and ongoing "watching" status notification |
| `USE_FULL_SCREEN_INTENT` | Show the alarm screen over your lock screen |
| `WAKE_LOCK` | Wake the device reliably when an alarm rings |
| `VIBRATE` | Vibrate alongside the alarm |
| `RECEIVE_BOOT_COMPLETED` | Restore armed alarms after a phone reboot |
| `REQUEST_IGNORE_BATTERY_OPTIMIZATIONS` | Prevent Android Doze from delaying alarms |
| `INTERNET` | Download map tiles and search places by name |

## Children

GeoAlarm collects no personal data from anyone, including children.

## Changes

Any change to this policy will appear in this file in the repository's public
Git history.

## Contact

Questions or privacy concerns? Open an issue at
<https://github.com/mithunt6438/GeoAlarm/issues>.
