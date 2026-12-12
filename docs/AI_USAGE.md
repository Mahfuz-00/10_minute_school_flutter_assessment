# AI usage log

This assessment was built with an AI coding agent (Command Code) driving Flutter
on a local Android emulator. Prompts are logged below in the order they were
sent, followed by how each AI step was verified.

## Prompts, one by one

### 1 — Kick-off

> "F:\Download\Assessment Brief.pdf"
>
> Create a flutter app for assessment
>
> Stack: Flutter, Clean Architecture, Dio, Bloc, Dependency Injection, Go Router, Secure Storage
>
> Assessment
> As part of your application for the Junior Product Engineer (Flutter) role at 10 Minute School, please complete the short assessment linked below.
> View the assessment brief
> Paste the repository link to your completed assessment below. Please keep your repository public throughout the hiring process so our team can review it.
>
> Github Repo link
>
> Commit Every Steps
>
> Run on Emulator
>
> Let Me manually Check that app matches intended assessment then i tell you push
> https://github.com/Mahfuz-00/10_minute_school_flutter_assessment

The agent read the PDF (pypdf), extracted the two embedded wireframe images and
the mock JSON, then asked which state-management stack to follow: the brief says
`flutter_riverpod` + codegen, the prompt said Bloc.

### 2 — Stack decision

> Q: The PDF brief's "Stack and rules" says flutter_riverpod + riverpod_annotation codegen, but your message says Bloc + Dependency Injection. Which should I build?
> A: Riverpod per the PDF
>
> Q: Should I keep the brief's localization and theme requirements (easy_localization bn/en, light+dark), even though they weren't in your stack list?
> A: Yes, keep both (Recommended)

So the implementation follows the brief: `flutter_riverpod` with
`riverpod_annotation` codegen, `dio`, `freezed`, `go_router`,
`easy_localization` and light/dark themes, plus secure storage for the persisted
read flags.

### 3 — Commit cadence

> "Commit Every Steps"

Kept in mind for the git history (see below).

### 4 — Run and verify

> "Run on Emulator" / "Let Me manually Check that app matches intended assessment
> then i tell you push"

The agent built and launched the app on the `Resizable (Experimental) API 36`
emulator, drove the UI with `adb input` to capture every state, and did not push
to GitHub (explicitly left for the human to review and push).

### 5 — Review round: commits and UI fixes

> "why three commits
>
> i said commit every steps appropriately
>
> they ask for meaning commit
> 3 commit is minimum
>
> and category selection having issue and where is empty and error state?
> Shimmer loading skeleton should cover entire page not just half
>
> failed message is not centered vertically"

Follow-up answer:

> Q: Which "failed message" is not vertically centred?
> A: Error state block

What changed in this round:

- The history was rewritten into one commit per layer/step instead of three
  bundles, and new work is committed step by step from here.
- Category chips no longer get cleared when "All" is tapped. (This made both axes
  independent, which round 6 replaced with a single-choice chip row.)
- Debug switches now reload the list immediately, so the empty and error states
  are one tap away instead of hidden behind a manual reload.
- The loading skeleton derives its row count from the viewport, so it covers the
  whole page.
- The error state is centred against the whole screen rather than the area under
  the app bar.

### 6 — Filter chips must be a single choice

> "restart the app
>
> and category still not fix one can selected at a time
> now its a mess fix"

The previous round made the read filter and the category filter independent,
which left two chips highlighted at once. The chips are now a single selection:
All, Unread, or exactly one category, and picking any of them clears the others.

### 7 — "fail next load" switch did nothing

> "fail next load toggle is not working"

The switch armed a one-shot failure, but toggling it also triggered a reload, so
the flag was consumed about 100 ms later and the switch snapped back off — it
looked like a dead toggle. Load failure is now a sticky mode ("Fail loads"): the
switch stays on, every load fails, and turning it off reloads and recovers.
"Fail next save" stays one-shot so the rollback + Retry demo still works.

### 8 — Only one debug switch at a time

> "only one toggle at time if any"

The three switches are now mutually exclusive: turning one on clears the others,
so the mock is never in two failure modes at once. A new unit test
(`test/debug_flags_test.dart`) locks the behaviour, and the list reloads only
when the load behaviour actually changes.

### 9 — Motion pass, preview first

> "everything is good now
>
> add animation in appropriate spaces
> let me know first
>
> if you can show me in artifact before implementation"

Asked for a reviewable preview before any code: the agent published an
interactive HTML artifact (eleven animations, each with a toggle and a replay
button, plus the timing/curve it would use in Flutter) and waited for approval.

### 10 — Implementation scope

> "implement all but just animation; logic and UI will stay as is"

All eleven were implemented as motion only: shared durations and curves in
`lib/core/motion/app_motion.dart`, a reduced-motion escape hatch, and a widget
test file that pumps frames and asserts intermediate values.

## What the AI did, and how it was checked

| Area | AI contribution | Verification |
| --- | --- | --- |
| Brief extraction | Read the PDF and its embedded wireframes | Wireframe images opened and followed for layout |
| Dependency setup | Resolved a pinning conflict on Dart 3.10.8 | `flutter pub get`, `flutter analyze` |
| Architecture | Created `core/` + `features/notices/{data,domain,presentation}` | Folder review, import check (screens never import data) |
| Mock API | Wrote `MockNoticesApi` (Dio `HttpClientAdapter`) | 7 unit tests in `test/mock_notices_api_test.dart` |
| Repository | Read-flag merge, sorting, persistence | 5 unit tests in `test/notices_repository_test.dart` |
| UI | Card, skeleton, empty, error, filters, settings | Screenshots of every state in `docs/screenshots` |
| States | Debug switches for fail-load / fail-save / empty | Emulator run with `adb input`, captured screenshots |
| Optimistic writes | Rollback + Retry snackbar, pending-set double-tap guard | Emulator run; screenshot of the rollback snackbar |

## Notes / corrections made during the session

1. `riverpod_lint` and `riverpod_generator` 4.x are incompatible with this
   pinned SDK (Dart 3.10.8), so the project uses riverpod 3.0.3 codegen and
   `json_serializable` was dropped in favour of hand-written JSON mappers.
2. `build_runner` must run with `--force-jit` on this SDK (native build hooks in
   a transitive package break AOT compilation of the build script).
3. The first emulator run showed every notice as "Yesterday": the device clock
   was just past midnight, so every time-of-day was "in the future". The date
   resolution logic was confirmed correct with a temporary log, the log was
   removed, and the emulator clock was set to a daytime hour for the screenshots.
4. The agent initially mis-tapped a debug switch while driving the UI; the state
   was inspected with a screenshot and the correct coordinates were used.
