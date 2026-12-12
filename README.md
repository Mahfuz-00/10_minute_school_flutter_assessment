# Notices — 10 Minute School Flutter assessment

A single-screen notice board. Students see notices, unread items stand out,
tapping a card opens it in place and marks it read instantly, and a failed save
rolls back kindly with a Retry snackbar.

Built with Flutter + Dart 3, clean architecture (`features/<name>/{data,domain,presentation}`),
`flutter_riverpod` with `riverpod_annotation` codegen, `freezed`, `dio` (with a
`HttpClientAdapter` mock), `go_router`, `easy_localization`, and
`flutter_secure_storage`.

## Screens

| Loading (skeletons, 5 s) | Notices | Opened in place |
| --- | --- | --- |
| ![Loading](docs/screenshots/01-loading.png) | ![Notices](docs/screenshots/02-notices.png) | ![Opened](docs/screenshots/03-opened-in-place.png) |

| Save failed (rollback) | Unread filter, empty | Empty |
| --- | --- | --- |
| ![Rollback](docs/screenshots/04-rollback.png) | ![All caught up](docs/screenshots/05-unread-empty.png) | ![Empty](docs/screenshots/06-empty.png) |

| Error | Dark mode | Bangla |
| --- | --- | --- |
| ![Error](docs/screenshots/07-error.png) | ![Dark](docs/screenshots/08-dark.png) | ![Bangla](docs/screenshots/09-bangla.png) |

30 second walkthrough: [`docs/demo.mp4`](docs/demo.mp4)

## How to run

```bash
flutter pub get          # Flutter 3.38.9 / Dart 3.10.8
flutter run              # any device/emulator; tested on an Android 36 emulator
```

Regenerating code (only needed after changing freezed models or providers):

```bash
dart run build_runner build --force-jit
```

`--force-jit` is required on this SDK: build_runner 2.15 AOT-compiles its build
script, and a transitive package (`objective_c`, pulled in by `connectivity_plus`)
ships native build hooks that `dart compile` rejects on Dart 3.10. All generated
`*.freezed.dart` / `*.g.dart` files are committed, so reviewers can skip this step.

Checks used before committing:

```bash
dart format lib test
flutter analyze          # No issues found!
flutter test             # 20 tests pass
```

## Trying the states (debug panel)

Gear icon → **Debug switches**. Only one switch is active at a time — turning
one on clears the others:

| Switch | What it does |
| --- | --- |
| Fail loads | Sticky: every `GET /notices` fails until you switch it off, so the error state stays put. Switching it off reloads and recovers. |
| Fail next save | One shot: the next `POST` throws, so the optimistic write rolls back and the snackbar offers Retry. |
| Return an empty list | Sticky: `GET` answers `{ "notices": [] }` until you switch it off. |
| Reload notices | Re-runs the load with skeletons |
| Reset saved read state | Clears the persisted read flags like a fresh install |

Turning a switch on **reloads the list immediately**, so the empty and error
states are one tap away: tap the switch, go back, and the state is already there.

The mock API answers after 5 seconds (so the skeletons are verifiable, as the
brief asks) while writes take 650 ms so optimistic updates feel instant.

## What is implemented

Must have:
- Notices fetched through a repository from a mock API (`assets/mock/notices.json`) — `MockNoticesApi` implements Dio's `HttpClientAdapter`, so the real Dio pipeline is exercised.
- 12 notices, English + Bangla, categories, times and read flags.
- All / Unread filter chips plus an unread count badge; pull to refresh. The chips are a single choice — All, Unread, or one category at a time; tapping the active category goes back to All.
- Tap expands the card in place and marks it read instantly; the badge counts down at once.
- Optimistic **Mark all read** and per-notice writes, both with rollback + Retry snackbar. Double taps are blocked per notice and while marking all.
- Unread is obvious without colour alone: bold title, "New" text pill, left accent bar and a read/unread semantics label. Read cards fade back.
- Loading skeletons, empty state, error state with Retry, and the friendly "You're all caught up" view for the Unread filter.
- Read state survives an app restart (secure storage, hydrated by the mock API on next launch).
- Screens never import the data layer.

Bonus:
- Category filter chips.
- Swipe to mark read/unread with an Undo action.
- Attachment chip on notices that have a link (tap copies the link).
- Debug switches for the failure paths.
- Bangla + English, light + dark theme.

## Motion

The animation pass is motion only — no state or layout behaviour changed. Timings
and curves live in `lib/core/motion/app_motion.dart` (nothing longer than 400 ms,
two curves), and every one of them is skipped when the platform asks for reduced
motion (`MediaQuery.disableAnimations`).

| Where | Motion |
| --- | --- |
| Card expands | Body grows over 300 ms and its copy fades in behind it |
| Card becomes read | One 240 ms controller drives the accent bar to zero, the "New" pill scaling away, and the title/icon/border tint |
| Mark all read | Same read transition, staggered 55 ms per row so the list reads as a wave |
| Unread badge | The count bumps the pill and cross-fades the label |
| Filter chips | The selected chip overshoots 3.5% then settles |
| List | Rows fade up 10 px, 45 ms apart, when they first appear |
| Skeletons | A highlight sweeps across the rows every 1.25 s instead of a pulse |
| Empty / error | The tinted circle scales in from 0.86, the copy follows 40 ms later |
| Snackbar | Material's slide-up with the themed floating bar |
| Swipe | Snap-back over 260 ms, then the undo offer |
| Settings route | 320 ms slide + fade via `CustomTransitionPage` |

`test/motion_test.dart` pumps real frames and asserts intermediate values: a card
caught mid-fade, a row still waiting for its turn in the wave, and a shimmer that
keeps scheduling frames.

## Architecture

```
lib/
  core/
    config/        # delays, endpoints, storage keys
    debug/         # debug switches (riverpod Notifier + MockApiControl seam)
    di/            # composition root: datasources, repository, use cases
    error/         # sealed Failure + DioException mapping
    network/       # NetworkInfo (connectivity_plus)
    router/        # go_router
    theme/         # colour scheme, spacing, radius, text styles
  features/
    notices/
      data/        # Dio mock adapter, remote/local data sources, DTOs, repository impl
      domain/      # Notice entity, repository contract, use cases
      presentation/# providers (controller, filters), pages, widgets, formatting
    settings/      # theme, language and the debug panel
```

Dependency rule: `presentation -> domain <- data`. Screens only import domain
providers; the data layer is wired in `core/di/providers.dart` (the composition
root), which is imported by `main.dart` and the settings debug panel.

### The mock API

`data/datasources/mock_notices_api.dart` implements the endpoints from the brief
and keeps the read flags in memory, hydrated from local storage on first use:

| Call | Response |
| --- | --- |
| `GET /notices` | `{ server_time, notices: [...] }` |
| `GET /notices?filter=unread` | same shape, unread only |
| `POST /notices/{id}/read` | `{ id, is_read: true }` |
| `POST /notices/read-all` | `{ updated: <count> }` |

I also added `POST /notices/{id}/unread` because the swipe gesture needs a way to
revert a notice; the brief's table had no endpoint for it.

## Key decisions

1. **Dio adapter over a fake class.** It keeps `Dio` real (base URL, timeouts,
   `DioException` types) and proves the failure mapping. The `?filter=unread`
   endpoint exists and is tested; the UI filters instantly client-side so chip
   taps do not cost a 5 second round trip.
2. **Optimistic writes with a pending set.** Each write stores the previous read
   flag, sets it optimistically, and rolls back to that exact value on failure
   (not a blind invert), then offers Retry.
3. **One-shot feedback on state.** `FeedbackMessage` carries a translation key
   plus an optional action, so a failed write can offer Retry/Undo; the page
   listens once and clears it in a post-frame callback.
4. **Read flags live in the mock API's memory and in secure storage.** The
   adapter hydrates from storage on first load and the repository persists after
   every accepted write, which is what makes the state survive a restart.
5. **Timestamps.** The mock data only has a time of day, so it is resolved
   against `server_time` (today if not in the future, otherwise yesterday), and
   labels render as "12 min ago", "3 h ago", "Yesterday" or a weekday.
6. **Theme and spacing are centralised** in `core/theme`, so no screen invents a
   colour or a gap; light and dark are the same palette with different tones.
7. **Text is never hard-coded** — every string comes from
   `assets/translations/{en,bn}.json`, including Bangla digits in counts.

## What I cut

- No real backend, auth, pagination, search or attachment viewer; the attachment
  chip copies the link instead of opening a browser (keeps the dependency list
  honest).
- Theme and language are not persisted across restarts (only the read state is,
  because the brief requires that specifically).
- No widget/golden tests. Repository and mock adapter are unit tested; the
  controller's optimistic flows were verified by hand on the emulator (see the
  screenshots).

## With more time

- Widget tests for the controller with a `ProviderContainer` (double tap,
  rollback, undo).
- A live connectivity listener so the error state appears the moment the device
  goes offline, instead of on the next request.
- Pagination or server-side unread filtering once the list grows.
- A TalkBack / large-text pass and haptics on swipe.
- A CI workflow running format, analyze and test on every push.

## AI usage

Every prompt used is logged in [`docs/AI_USAGE.md`](docs/AI_USAGE.md).
