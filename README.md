# Notice Board

A single-screen notice board built for the 10 Minute School Junior Product Engineer (Flutter)
assessment. Students see their school notices, unread items stand out, tapping a notice opens it
in place and marks it read instantly, and a failed save rolls back kindly with a retry.

Flutter 3.38 · Dart 3 · `flutter_riverpod` (codegen) · `dio` · `freezed` · `go_router` ·
`easy_localization` · `flutter_secure_storage`

<p>
  <img src="docs/screenshots/02-notices.png" width="240" alt="Notices list" />
  <img src="docs/screenshots/03-opened-in-place.png" width="240" alt="Notice opened in place" />
  <img src="docs/screenshots/04-rollback.png" width="240" alt="Failed save rolled back" />
</p>

## Contents

- [Screenshots](#screenshots)
- [Features](#features)
- [Getting started](#getting-started)
- [Download the APK](#download-the-apk)
- [Architecture](#architecture)
- [Mock API](#mock-api)
- [State and optimistic writes](#state-and-optimistic-writes)
- [Motion](#motion)
- [Tests and quality](#tests-and-quality)
- [Decisions](#decisions)
- [Limitations and next steps](#limitations-and-next-steps)
- [AI usage](#ai-usage)

## Screenshots

Captured on the Android 36 emulator, 1080 × 2400.

| Loading (5 s skeletons) | Notices | Opened in place |
| --- | --- | --- |
| <img src="docs/screenshots/01-loading.png" width="240" /> | <img src="docs/screenshots/02-notices.png" width="240" /> | <img src="docs/screenshots/03-opened-in-place.png" width="240" /> |
| **Save failed (rollback)** | **Unread filter, empty** | **Empty** |
| <img src="docs/screenshots/04-rollback.png" width="240" /> | <img src="docs/screenshots/05-unread-empty.png" width="240" /> | <img src="docs/screenshots/06-empty.png" width="240" /> |
| **Error + retry** | **Dark** | **Bangla** |
| <img src="docs/screenshots/07-error.png" width="240" /> | <img src="docs/screenshots/08-dark.png" width="240" /> | <img src="docs/screenshots/09-bangla.png" width="240" /> |

Settings, theme, language and the debug switches:

<img src="docs/screenshots/10-settings.png" width="300" alt="Settings" />

30-second walkthrough with the animations:
**[docs/demo.mp4](docs/demo.mp4)**

## Features

**Notices**
- 12 mock notices in English and Bangla, with category, time and read flag.
- Reads through a repository, from a mock API that answers after 5 seconds.
- Tap a card to expand it in place — there is no separate detail screen. The notice is marked
  read immediately and the unread badge counts down at once.
- Unread is obvious without colour alone: bold title, a "New" text pill, a left accent bar and a
  read/unread semantics label. Read cards fade back.
- Optimistic **Mark all read**, with rollback if the save fails.
- Pull to refresh; a failed refresh keeps the list and offers a retry instead of blanking it.
- Read state survives an app restart (secure storage, hydrated by the mock API on next launch).
- Swipe a card to mark it read or unread, with an undo action.
- An attachment chip on notices that have a link.

**States**
- Skeleton loading that fills the page with a moving shimmer.
- Empty state, and a friendly "You're all caught up" for the Unread filter.
- Error state with a retry action.

**Filtering**
- All / Unread chips and category chips — one selection at a time (picking a category clears the
  read filter and the other categories).
- Unread count badge in the header.

**Debug panel** (gear icon)
- Fail loads (sticky), fail next save (one-shot) and return an empty list (sticky) to demonstrate
  the error, rollback and empty states. Only one switch is active at a time and toggling one
  reloads the list immediately.
- Reload notices, and reset saved read state.

**Product**
- Bangla and English through `easy_localization`; no hard-coded copy in the UI, including Bangla
  digits in counts.
- Light and dark themes from one palette (`#0891B2`, `#E6F6FA`, `#0F2530`, `#E5484D`).
- Motion throughout, respecting the platform reduce-motion setting.

## Getting started

Requirements: Flutter 3.38+ (Dart 3.10+), an Android device or emulator.

```bash
flutter pub get
flutter run                    # debug on a connected device
```

Build artifacts:

```bash
flutter build apk --release    # build/app/outputs/flutter-apk/app-release.apk
flutter build appbundle        # Play Store bundle
```

### Regenerating code

`freezed` and `riverpod_generator` outputs are committed, so this is only needed after changing
models or providers:

```bash
dart run build_runner build --force-jit
```

`--force-jit` is required on this SDK: build_runner 2.15 AOT-compiles its build script, and a
transitive package (`objective_c`, via `connectivity_plus`) ships native build hooks that
`dart compile` rejects on Dart 3.10.

## Download the APK

The latest build is attached to the
[latest GitHub release](https://github.com/Mahfuz-00/10_minute_school_flutter_assessment/releases/latest)
(`notice-board-1.0.0.apk`, package `bd.tenschool.notice_board`).

It is signed with the debug keystore so it can be installed directly with
`adb install -r notice-board-1.0.0.apk`; it is not Play Store signed.

## Architecture

Clean architecture, one folder per feature, with the dependency rule pointing inwards:

```
lib/
├── core/
│   ├── config/        # delays, endpoints, storage keys
│   ├── debug/         # debug switches (riverpod Notifier + MockApiControl seam)
│   ├── di/            # composition root: data sources, repository, use cases
│   ├── error/         # sealed Failure + DioException mapping
│   ├── motion/        # durations, curves, entrance/pop helpers
│   ├── network/       # NetworkInfo (connectivity_plus)
│   ├── router/        # go_router
│   └── theme/         # colour scheme, spacing, radius, text styles
└── features/
    ├── notices/
    │   ├── data/          # Dio mock adapter, remote/local sources, DTOs, repository
    │   ├── domain/        # Notice entity, repository contract, use cases
    │   └── presentation/  # controller, filters, page, widgets, formatting
    └── settings/
        └── presentation/  # theme, language and the debug panel
```

`presentation → domain ← data`: screens only import domain providers, and the data layer is wired
in `core/di/providers.dart`, the composition root imported by `main.dart` and the debug panel.

| Layer | Pieces |
| --- | --- |
| Domain | `Notice` (freezed), `NoticesRepository` contract, `GetNotices`, `SetNoticeReadState`, `MarkAllNoticesRead` |
| Data | `NoticeModel` / `NoticesResponseModel`, `MockNoticesApi`, `DioNoticesRemoteDataSource`, `SecureNoticesLocalDataSource`, `NoticesRepositoryImpl` |
| Presentation | `NoticesController` (AsyncNotifier), `NoticeFilter`, `NoticesPage`, card and state widgets |

## Mock API

`data/datasources/mock_notices_api.dart` implements Dio's `HttpClientAdapter`, so the real Dio
pipeline (base URL, timeouts, `DioException`) is exercised while the data comes from
`assets/mock/notices.json`. Read flags live in the adapter's memory and are hydrated from local
storage on first use.

| Call | Response |
| --- | --- |
| `GET /notices` | `{ server_time, notices: [...] }` |
| `GET /notices?filter=unread` | same shape, unread only |
| `POST /notices/{id}/read` | `{ id, is_read: true }` |
| `POST /notices/{id}/unread` | same shape, `is_read: false` (added for swipe-to-unread) |
| `POST /notices/read-all` | `{ updated: <count> }` |

Reads answer after 5 s so the skeletons are verifiable; writes answer after 650 ms so optimistic
updates feel instant. The adapter also honours the debug switches (sticky load failure, one-shot
save failure, empty payload).

## State and optimistic writes

`NoticesController` holds the notices, the expanded card, in-flight ids and one-shot feedback
messages.

- **Open** expands the card and, if unread, marks it read optimistically: the read flag flips in
  state, then the write goes out. On failure the card returns to unread and a snackbar offers
  Retry.
- **Mark all read** snapshots the list, flips every card, and restores the snapshot if the write
  fails, again with Retry. Double taps are blocked while a write is in flight (`pendingIds`, and
  `isMarkingAll` for the bulk action).
- **Feedback** is a `FeedbackMessage` on the state (translation key + optional action). The page
  listens once, shows a snackbar, and clears it in a post-frame callback.

## Motion

Timings and curves live in `lib/core/motion/app_motion.dart` (nothing longer than 400 ms), and all
of it collapses to instant when the platform asks for reduced motion.

| Where | Motion |
| --- | --- |
| Card expands | Body grows over 300 ms, copy fades in behind it |
| Card becomes read | One 240 ms controller drives the accent bar to zero, the "New" pill scaling away, and the title/icon/border tint |
| Mark all read | Same transition staggered 55 ms per row |
| Unread badge | Count bumps the pill and cross-fades the label |
| Filter chips | Selected chip overshoots 3.5% then settles |
| List | Rows fade up 10 px, 45 ms apart, when they first appear |
| Skeletons | Highlight sweeps across the rows every 1.25 s |
| Empty / error | Tinted circle scales in from 0.86, copy follows 40 ms later |
| Swipe | Snap-back over 260 ms, then the undo offer |
| Settings route | 320 ms slide + fade (`CustomTransitionPage`) |

## Tests and quality

```bash
dart format lib test
flutter analyze     # No issues found!
flutter test        # 20 tests pass
```

| Suite | Covers |
| --- | --- |
| `test/notices_repository_test.dart` | Read-flag merge, ordering, persistence, failure propagation |
| `test/mock_notices_api_test.dart` | Endpoints, in-memory read state, load/save failure switches, empty payload |
| `test/debug_flags_test.dart` | Switches are mutually exclusive and one-shot where intended |
| `test/motion_test.dart` | Frames pumped and intermediate values asserted (mid-fade card, staggered rows, running shimmer) |

## Decisions

1. **Dio adapter instead of a fake class.** It keeps the networking stack real and proves the
   error mapping; the `?filter=unread` endpoint is implemented and tested even though the UI
   filters client-side for instant chip taps.
2. **Roll back to the previous value, not the inverse.** A failed write restores exactly what was
   there, so a partially applied bulk action cannot corrupt the list.
3. **Read flags live in two places on purpose.** The adapter's memory makes the mock behave like a
   server; secure storage makes the state survive a restart.
4. **Times are resolved against `server_time`.** The mock data only carries a time of day, so it
   is mapped to today, or yesterday when it would be in the future.
5. **One place for motion.** Durations, curves and entrance helpers are shared, and every
   animation has a reduced-motion fallback.

## Limitations and next steps

- No real backend, auth, pagination, search or attachment viewer; the attachment chip copies the
  link instead of opening a browser.
- Theme and language are not persisted across restarts (only the read state is, as required).
- If I had more time: widget tests for the controller's optimistic flows, a live connectivity
  listener so the error state appears the moment the device goes offline, server-side unread
  filtering, a TalkBack/large-text pass, and a CI workflow running format, analyze and test.

## AI usage

Every prompt used to build this is logged in [docs/AI_USAGE.md](docs/AI_USAGE.md).
