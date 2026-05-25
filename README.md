# Expense Tracker

A Flutter personal finance app for recording expenses, filtering spending by
month and category, and reviewing simple analytics from a clean mobile-first
dashboard.

## Portfolio Snapshot

- Built a feature-first Flutter app with clear `data`, `domain`, and
  `presentation` boundaries.
- Implemented a testable expense flow using repository, use case, and
  `ChangeNotifier` view-model layers.
- Designed a dark Material UI with totals, monthly summaries, category filters,
  day-grouped transactions, and an add-expense form.
- Added widget coverage for the main app shell.

## Features

- Add and delete expense records.
- Filter expenses by category and month.
- Group expense history by transaction date.
- Show total spend, current-month spend, and entry count.
- Review category analytics for the selected month.
- Run with an in-memory repository, making the app easy to demo without backend
  setup.

## Tech Stack

- Flutter and Dart
- Material UI
- ChangeNotifier state management
- Feature-first architecture
- `flutter_test` for widget testing

## Project Structure

```text
lib/
  app/                  App composition and scroll behavior
  core/                 Theme and shared app foundations
  features/expenses/
    data/               In-memory repository implementation
    domain/             Entities, repository contract, use cases
    presentation/       Page, widgets, and view model
```

## Run Locally

```bash
flutter pub get
flutter run
```

## Quality Checks

```bash
flutter analyze
flutter test
```

## Resume Bullet

Built a feature-first Flutter expense tracker with category/month filtering,
day-grouped history, analytics summaries, and testable
repository/use-case/view-model layers.
