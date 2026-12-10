# Notice 101

A small notice board for students, built with Flutter. Unread notices stand out, tapping one expands it in place and marks it read straight away, and a failed save rolls back with a Retry snackbar.

**Stack:** Flutter 3.50.2 / Dart 3.14, flutter_riverpod with riverpod_annotation, go_router, dio, freezed, easy_localization (English and Bangla), shared_preferences.

## How to run

```
flutter pub get
dart run build_runner build
flutter run
```

Tested on a Google Pixel 10 (Android 17). Android Studio with the Android SDK is needed, plus NDK 28.2.13676358.

## Screenshots

All taken on one phone.

| Loading | Notices | Opened in place |
| ![Loading](screenshots/Screenshot_20261210-161415.png) | ![Notices](screenshots/Screenshot_20261210-161423.png) | ![Opened](screenshots/Screenshot_20261210-161428.png) |

| Save failed (rollback) | Unread: all caught up | Error |
| ![Rollback](screenshots/Screenshot_20261210-161439.png) | ![Caught up](screenshots/Screenshot_20261210-161516.png) | ![Error](screenshots/Screenshot_20261210-161908.png) |

| Empty | Bangla | Dark mode |
| ![Empty](screenshots/Screenshot_20261210-161957.png) | ![Bangla](screenshots/Screenshot_20261210-161459.png) | ![Dark](screenshots/Screenshot_20261210-162041.png) |

Screen recording: [screenshots/demo.mp4](screenshots/screen-20261210-162520-1796898284962~2.mp4)

## Features

- Notice list with All / Unread / Exams / Classes filter chips and an unread count badge.
- Tap a notice to expand it in place. It is marked read immediately and the badge counts down.
- Mark all read, with rollback if the save fails.
- Pull to refresh, loading skeletons, empty state, error state with Retry, and a friendly "You're all caught up" view for Unread.
- Read state survives an app restart.
- English and Bangla (language button in the app bar), light and dark mode.

## Verifying the states

- **Loading:** restart the app. Skeletons show for 5 seconds because the mock GET is delayed.
- **Empty:** comment out the line marked `EMPTY STATE` in `lib/features/notices/data/mock_api.dart` and restart.
- **Error:** turn on airplane mode and restart or pull to refresh. Reconnect and tap Retry.
- **Rollback:** tap the bug icon (debug builds only), then open an unread notice or tap Mark all read. The next save fails once and a Retry snackbar appears.
- **Persistence:** read a notice, close the app fully, reopen it.

## Project structure

`lib/features/notices/{data,domain,presentation}`

- `domain`: the Notice model (freezed) and the repository interface.
- `data`: the mock API (a custom Dio adapter) and the repository implementation.
- `presentation`: the screen, widgets and the Riverpod controller.

Screens import only domain code. `main.dart` provides the data implementation through a Riverpod override.

## Key decisions

- **Optimistic updates:** a notice is marked read in state first. If the save fails, only the notices from that request are restored, then a Retry snackbar is shown.
- **Double taps:** notices that are already read or still saving are skipped.
- **Mock API:** a custom Dio adapter. GET takes 5s so the loading state is visible. Saves take 0.5 s. The brief mentioned both numbers, so I used each one for its own purpose.
- **Persistence:** read IDs are saved in shared_preferences after a successful mock save.
- **Unread without colour alone:** unread items use bold text, a "New" label, a different icon and full opacity. Read items fade back.
- **Open card stays visible:** in the Unread filter the open card stays on screen until I tap elsewhere, so it doesn't disappear when it is marked read.
- **Time only:** the data has times but no dates, so only the time is shown.
- **Data:** the brief supplied 5 notices. I wrote 7 more (English and Bangla) to reach 12.
- **Riverpod automatic retry is off,** so errors are shown instead of retried silently.
- **Offline error:** the mock API checks connectivity, so airplane mode shows the real error state.


## What I cut

- Swipe to mark read or unread with undo.
- Attachment chips.
- Automated tests.

## What I would do with more time

- Unit tests for rollback and double taps, plus widget tests for the states.
- Shimmer on the skeletons.
- Full dates and "yesterday" style labels.
- An offline banner.

## AI usage

Tool: Claude. The full list of prompts, in order, is in [PROMPTS.md](PROMPTS.md).
