# SimpleTask (Flutter) — Working Doc
_Last updated: 2026-12-02_

## What this is
SOFE 4640U Lab 5: the SimpleTask app rebuilt in Flutter. Home lists tasks (kept in state only),
New Task adds one, long-press deletes after an AlertDialog. Custom indigo/amber theme.

## Stack & commands
- Flutter (Dart 3), Material 3, no packages beyond the SDK
- `flutter analyze` · `flutter test` · `flutter run`
- Code arrives as patches: `git apply <path>/NNNN-*.patch`, then commit from your own account

## File map
- `lib/main.dart` — entry point, `SimpleTaskApp`
- `lib/theme/app_theme.dart` — colours, gradient, pill button style
- `lib/models/task.dart` — `Task` + the 5 task colours
- `lib/widgets/task_tile.dart` — coloured card: title, deadline, description
- `lib/widgets/empty_state.dart` — asset image + "No tasks here."
- `lib/utils/date_format.dart` — "Dec 9, 2026" formatting
- `assets/images/empty_tasks.png` — empty-state image (declared in pubspec.yaml)
- `lib/screens/home_screen.dart` — Home: app bar, task list / empty state, FAB, long-press delete
- `lib/screens/new_task_screen.dart` — New Task form: title, description, date picker, colour picker, Done
- `test/widget_test.dart` — widget tests

## Current status
- ✅ Done: Base project + custom theme; task model, coloured tiles, empty state; New Task screen + navigation; long-press delete
- ⏭️ Next: Run on emulator, take the 4 report screenshots, write the 1–2 page report

## Decisions
- 2026-12-02: Tasks in a `List<Task>` in `_HomeScreenState` — lab says no database
- 2026-12-02: New Task returns the `Task` via `Navigator.pop(context, task)`; back arrow pops null
- 2026-12-02: Extra styling = gradient background + pill-shaped amber buttons

## Known issues / gotchas
- Flutter isn't installed in Claude's workspace; run `flutter analyze` + `flutter test` locally after each patch.

## Session log (last 5 only)
- 2026-12-02: Base project + theme.
- 2026-12-02: Task list + empty state.
- 2026-12-02: New Task screen + navigation.
- 2026-12-02: Long-press delete with confirmation.
