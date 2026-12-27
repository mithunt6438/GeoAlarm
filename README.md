<div align="center">

  <img src="assets/images/app_logo.png" alt="GeoAlarm Logo" width="128" />

  <h1>GeoAlarm</h1>

  <h3>Reminds you at the right place</h3>

  <p><em>Sleep on the bus or train. Remember the errand. It rings when you arrive — completely offline.</em></p>

  <br/>

  <a href="https://github.com/mithunt6438/GeoAlarm/raw/apk-v2.4.0/GeoAlarm-v2.4.0-arm64-v8a.apk">
    <img src="https://img.shields.io/badge/Download_APK_(arm64--v8a)-v2.4.0_(19_MB)-14B8A6?style=for-the-badge&logo=android&logoColor=white" alt="Download GeoAlarm APK (arm64-v8a)"/>
  </a>
  &nbsp;
  <a href="https://github.com/mithunt6438/GeoAlarm/releases/latest">
    <img src="https://img.shields.io/badge/All_Releases-GitHub-1E293B?style=for-the-badge&logo=github&logoColor=white" alt="GitHub Releases"/>
  </a>

  <br/><br/>

  <a href="#-how-to-use-it"><img src="https://img.shields.io/badge/How_to_Use-475569?style=flat-square" alt="How to use"/></a>
  <img src="https://img.shields.io/badge/Android-6.0%2B-3DDC84?style=flat-square&logo=android&logoColor=white" alt="Android 6.0+"/>
  <img src="https://img.shields.io/badge/Flutter-3.x-02569B?style=flat-square&logo=flutter&logoColor=white" alt="Flutter"/>
  <img src="https://img.shields.io/badge/Kotlin-2.x-7F52FF?style=flat-square&logo=kotlin&logoColor=white" alt="Kotlin"/>
  <img src="https://img.shields.io/badge/No_Ads-No_Tracking-blueviolet?style=flat-square" alt="No ads, no tracking"/>
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-green?style=flat-square" alt="MIT License"/></a>

</div>

<br/>

---

## 📱 Download & Install

| | |
|---|---|
| **Latest version** | **`v2.4.0`** — see [CHANGELOG.md](CHANGELOG.md) |
| **Works on** | Android 6.0 (Marshmallow) or newer |
| **Package ID** | `com.mithun.geoalarm` |
| **Price** | Free & open source. No ads, no accounts, no tracking, no subscriptions. |

### Direct APK Downloads (`v2.4.0`)

| Build | Best For | Size | Download | SHA-256 |
|---|---|---|---|---|
| **arm64-v8a** *(Recommended)* | Nearly all modern Android phones (2016+) | 19 MB | [Download GeoAlarm-v2.4.0-arm64-v8a.apk](https://github.com/mithunt6438/GeoAlarm/raw/apk-v2.4.0/GeoAlarm-v2.4.0-arm64-v8a.apk) | `2accb059ac32995ae5fc321002fa2c35ce1e8f404ac0aedc628c4b88937c2f24` |
| **armeabi-v7a** | Older 32-bit Android devices | 17 MB | [Download GeoAlarm-v2.4.0-armeabi-v7a.apk](https://github.com/mithunt6438/GeoAlarm/raw/apk-v2.4.0/GeoAlarm-v2.4.0-armeabi-v7a.apk) | `6667d8f7aa27ae99b036f4f92e14eedce32da909c0a9153e57d6e2179f7822f1` |

> **How to install:** Tap a download link above, open the `.apk` file on your Android phone, and allow **"Install unknown apps"** for your browser or file manager when prompted.  
> **Upgrading from an older release signed with a different key?** If Android shows *"App not installed"*, uninstall the older build first and then install `v2.4.0`.

### What's New in `v2.4.0`
- **15 km slider & unlimited custom radius:** Smooth piecewise slider from **100 m up to 15 km** (`100 m – 1 km` in 100 m steps, `1.25 – 3 km` in 250 m steps, `3.5 – 15 km` in 500 m steps), plus tap the radius badge to enter **any unlimited distance** (up to 20,000 km / 12,427 mi).
- **Volume & Power buttons stop alarm (ON by default):** Press **Volume Up**, **Volume Down**, or the **Power button** to immediately silence and dismiss a ringing alarm (can be toggled under **Settings → Alarm sound**).
- **Reliability & UI bug fixes:** Fixed cancelling the sound picker blanking out the selected tone name, fixed the sound preview Stop button staying stuck, prevented fallback alarm spam on one-shot alarms, fixed watch service restart edge cases and orphan watchdog wakeups, fixed search-clear race conditions, and auto-healed stopped watch services when reopening the app.

See [CHANGELOG.md](CHANGELOG.md) for `v2.3.0` (Google Maps & Satellite views, Google Maps URL coordinate pasting) and earlier releases.

---

## 📖 How to Use It

<table>
  <tr>
    <td width="64" align="center"><h2>1</h2></td>
    <td><strong>Pick your destination</strong><br/><sub>Search by place name, paste coordinates or a Google Maps link, or drag the map under the fixed pin. No account needed.</sub></td>
  </tr>
  <tr>
    <td align="center"><h2>2</h2></td>
    <td><strong>Set your trigger radius & schedule</strong><br/><sub>Slide from 100 m to 15 km — or tap the radius pill to type any custom distance. Optionally choose Arriving/Leaving, repeat days, time window, or notification-only mode.</sub></td>
  </tr>
  <tr>
    <td align="center"><h2>3</h2></td>
    <td><strong>Put your phone away</strong><br/><sub>When you enter (or leave) the zone, GeoAlarm wakes your lock screen with a looping alarm. Stop it with the on-screen button, Volume Up/Down, or the Power button.</sub></td>
  </tr>
</table>

> ### ⚡ Test Before Your First Real Trip
> Open **Menu → Alarm reliability** and tap **Run 15-second alarm test**, then lock your screen. This confirms your phone lets GeoAlarm wake the lock screen and ring reliably before you rely on it on a train or bus.

---

## ✨ Features

| | Feature | Details |
|---|---|---|
| 🔔 | **Real full-screen alarm** | Loops on Android's `STREAM_ALARM` audio channel so it rings even on silent/DND, wakes your lock screen, and pauses/resumes background music or podcasts automatically. |
| 🎛️ | **Volume & Power button stop** | Press Volume Up, Volume Down, or Power to dismiss a ringing alarm immediately (ON by default; configurable in Settings). |
| 📏 | **15 km slider + unlimited radius** | Fine 100 m steps up to 1 km, smooth slider up to 15 km, or tap the radius pill to type any custom distance in `m`/`km` or `ft`/`mi`. |
| 🗺️ | **Google Maps, Satellite & OpenStreetMap** | Switch between **Google Maps**, **Satellite (Hybrid)**, **Satellite**, **OpenStreetMap**, **Humanitarian**, **Topographic**, and **Cycle** layers on both the main map and picker. |
| 🔗 | **Paste Google Maps links or coordinates** | Paste a Google Maps URL (`@lat,lng`, `q=lat,lng`), raw coordinates (`23.8103, 90.4125`), or `geo:` URI straight into search — works completely offline. |
| 📶 | **100% offline arrival detection** | Uses receive-only GPS/GNSS directly on your phone — no internet, SIM, or Play Services required to ring. Viewed map tiles and alarm surroundings stay cached for 30 days. |
| 🔁 | **Flexible schedules & triggers** | Trigger on **Arriving** or **Leaving**, **Once / Daily / Always**, custom weekdays, optional **active time-of-day windows** (including overnight), **Nth arrival**, **opt-in auto-stop on exit**, and **notification-only mode**. |
| 🎵 | **Custom alarm sound & vibration** | Choose any system ringtone or local audio file (MP3, M4A, OGG, WAV, FLAC) with safe fallback if the file becomes unavailable. |
| 🔋 | **Battery-aware adaptive polling** | Polls rarely when far away, tightens smoothly as you approach the perimeter, and stands down on days when no alarm is scheduled. |
| 🛡️ | **Built-in OEM reliability guide** | Detects your phone brand and links straight to the required lock-screen and battery settings for Xiaomi/MIUI/HyperOS, Samsung, Oppo, Vivo, OnePlus, Huawei, Honor, and more. |
| 🌙 | **Light & dark themes** | Material 3 UI with smart dark-mode map styling (satellite imagery keeps natural colors). |

---

## 📶 Does It Need the Internet?

**The alarm itself never needs an internet connection.**

GPS is a receive-only radio. GeoAlarm compares your phone's GPS coordinates against your saved destinations completely on-device, so it rings in tunnels, on airplane mode, or with no mobile data.

Only **downloading uncached map tiles** and **searching places by name** require a connection. Even without signal, previously viewed tiles and the area around each saved alarm stay cached for 30 days, and you can still place alarms by dragging the map or typing coordinates directly.

---

## 🛡️ Making Sure It Rings (Important for Android OEMs)

Many Android manufacturers restrict background apps and lock-screen pop-ups by default. Open **Menu → Alarm reliability** inside GeoAlarm for guided buttons tailored to your device:

| Phone Brand | Recommended Settings |
|---|---|
| **Xiaomi / Redmi / Poco (MIUI & HyperOS)** | Enable **Autostart**, set Battery saver to **No restrictions**, and in **Other permissions** enable **Show on Lock screen** & **Display pop-up windows while running in the background**. |
| **Samsung (One UI)** | **Battery → Unrestricted** and add GeoAlarm to **Never sleeping apps**. |
| **Oppo / Realme (ColorOS)** | Allow **Auto-launch** and **Allow background activity**. |
| **Vivo / iQOO (Funtouch / OriginOS)** | Allow **Autostart** and **High background power consumption**. |
| **OnePlus (OxygenOS)** | Set Battery to **Don't optimize**, enable **Auto-launch**, and disable aggressive background optimization. |
| **Huawei / Honor (EMUI / MagicOS)** | **App launch → Manage manually** (enable all three toggles). |
| **Google Pixel / Motorola / Nothing / Sony / Nokia** | Standard in-app onboarding permissions are sufficient. |

---

## 🔒 Privacy

- **Zero accounts, zero servers, zero analytics, zero ads.**
- All saved alarms, notes, coordinates, and settings stay strictly on your device.
- No Google Play Services dependency — works on standard Android, Huawei HMS, and de-Googled ROMs.
- Read the full [Privacy Policy](PRIVACY.md) for details on map tile and search requests.

---

## 👩‍💻 For Developers

### Architecture

```text
                     ┌──────────────────┐
                     │   Flutter UI     │  search · pin · radius
                     │  (config only)   │  settings · reliability
                     └────────┬─────────┘
                              │  arms alarm via MethodChannel
                              ▼
              ┌──────────────────────────────┐
              │  LocationWatchService (Kt)   │
              │  platform LocationManager    │
              │  adaptive perimeter polling  │
              └──────────────┬───────────────┘
                             ▼
                  ARRIVAL / EXIT DETECTED
                             │
                             ▼
              ┌──────────────────────────────┐
              │  AlarmForegroundService (Kt) │  ← runs even if Flutter is dead
              └──────────────┬───────────────┘
                             │
           ┌─────────────────┼─────────────────┐
           ▼                 ▼                 ▼
     USAGE_ALARM        Vibration      AlarmActivity (Kt)
     looping audio                   lock-screen UI + Volume/Power stop
```

### Prerequisites
- **[Flutter SDK](https://docs.flutter.dev/get-started/install)** (3.x stable)
- **Android SDK** and **JDK 17**
- **Python 3** + `PyYAML` (only if editing `locale/en.yaml`)

No Maps API key or cloud account is required.

### Build & Test Locally

```bash
git clone https://github.com/mithunt6438/GeoAlarm.git
cd GeoAlarm
flutter pub get
flutter analyze
flutter test
flutter build apk --release
```

> **App icons** under `android/app/src/main/res/mipmap-*` are custom artwork committed directly — do not run `flutter_launcher_icons`.

### Updating Localized Strings
Edit [`locale/en.yaml`](locale/en.yaml) and regenerate Android XML / Dart / Fastlane strings with:

```bash
python3 tool/gen_locale.py
```

### Release Signing
Local `flutter build apk --release` falls back to debug signing so anyone can build an installable APK immediately. To sign with your own keystore:

```bash
keytool -genkey -v -keystore geoalarm-release.jks -keyalg RSA \
  -keysize 4096 -validity 10000 -alias geoalarm
cp android/key.properties.example android/key.properties
```

Fill in your keystore details in `android/key.properties` (git-ignored).

---

## 🤝 Contributing

Bug reports, device-specific reliability tips, and pull requests are welcome!
- Found a bug? [Open a Bug Report](https://github.com/mithunt6438/GeoAlarm/issues/new?template=bug_report.md) (please include your phone model and Android version).
- Have an idea? [Request a Feature](https://github.com/mithunt6438/GeoAlarm/issues/new?template=feature_request.md).

---

## 📄 License

- **Owner & Maintainer:** [Mithun6438](https://github.com/mithunt6438) (`com.mithun.geoalarm`)
- **License:** [MIT License](LICENSE)
- **Map data & search:** © [OpenStreetMap](https://www.openstreetmap.org/copyright) contributors (ODbL) · Photon · Google Maps tiles where selected.
