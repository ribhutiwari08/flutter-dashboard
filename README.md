# Adstacks Media – Office Dashboard (Flutter)

A responsive Flutter dashboard (mobile / tablet / web) matching the assignment mockup:
sidebar nav, top search bar, promo banner, All Projects, Top Creators, performance
line chart, calendar, and Birthday/Anniversary cards.

## 1. Install Flutter (skip if already installed)

1. Download the SDK: https://docs.flutter.dev/get-started/install
2. Extract it and add `flutter/bin` to your PATH.
3. Verify:
   ```bash
   flutter doctor
   ```
   Fix any red ❌ items it reports (Android Studio, Chrome for web, Xcode for iOS, etc).

## 2. Get this project running

```bash
# unzip the project you downloaded, then:
cd flutter_dashboard

# enable web support (one-time)
flutter config --enable-web

# install dependencies
flutter pub get

# run in Chrome (web) to preview like the mockup
flutter run -d chrome

# or run on a connected phone / emulator
flutter run
```

Resize the Chrome window (or use DevTools device toolbar) to see the mobile,
tablet, and desktop layouts change automatically — that's the responsiveness
requirement covered by `lib/utils/responsive.dart`.

## 3. Project structure

```
lib/
  main.dart                     -> app entry point
  screens/dashboard_screen.dart -> chooses mobile/tablet/desktop layout
  widgets/
    sidebar.dart                -> left navigation
    top_bar.dart                -> search + icons
    banner_card.dart            -> "Top Rating Project" banner
    all_projects.dart           -> All Projects list
    top_creators.dart           -> Top Creators table
    performance_chart.dart      -> line chart (fl_chart)
    calendar_widget.dart        -> mini calendar
    birthday_anniversary.dart   -> Birthday / Anniversary cards
  utils/responsive.dart         -> breakpoints + shared colors
```

Edit the hard-coded lists (projects, creators, chart data, calendar highlights)
in each widget file to hook up your real office data / API later.

## 4. Build for web

```bash
flutter build web --release
```
This outputs static files to `build/web/`.

## 5. Deploy — Option A: Firebase Hosting

```bash
npm install -g firebase-tools
firebase login
firebase init hosting
#  - "What do you want to use as your public directory?" -> build/web
#  - "Configure as a single-page app?" -> Yes
#  - Do NOT overwrite index.html

firebase deploy
```
Firebase prints your live URL (e.g. `https://your-project.web.app`) — that's
the link to share.

## 6. Deploy — Option B: Vercel

```bash
npm install -g vercel
cd build/web
vercel --prod
```
Vercel will print a live deployment URL.

(Alternatively, push `build/web` to a GitHub repo and import it in the Vercel
dashboard as a static site — output directory `build/web`, no build command.)

## 7. Submission

Email to hr@adstacks.in:
- The live deployment link (Firebase or Vercel URL from step 5/6)
- The source code — zip the whole `flutter_dashboard` folder (exclude
  `build/` and `.dart_tool/`) or share a GitHub repo link.

## Notes / next steps if you want to go further

- Swap the mini calendar / chart placeholders for `table_calendar` and richer
  `fl_chart` styling if you want pixel-perfect fidelity to the mockup.
- Add real navigation (e.g. `go_router`) so sidebar items switch pages.
- Wire up state management (Provider/Riverpod/Bloc) once real data/APIs exist.
