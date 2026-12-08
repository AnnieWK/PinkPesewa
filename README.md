# KudiLink / PinkPesewa

**A touch-friendly self-service kiosk dashboard for microfinance customers, built with Flutter.**

KudiLink gives a customer a clear, one-screen view of their money and the three or four things they actually come to a branch to do: check a balance, apply for a loan, repay a loan and send money. One codebase produces two complete brand looks, **KudiLink** (navy and amber) and **PinkPesewa** (rose and amber), so the same product can be white-labelled for different institutions.

> **Status:** UI prototype. All balances and names are demo data and there is no backend yet.

---

## Why this app exists

Microfinance institutions serve customers who are often new to banking, may not be confident readers, and frequently queue at a branch for simple tasks. A self-service kiosk can take that pressure off tellers, but only if the screen is instantly understandable.

KudiLink explores that problem as a design exercise:

- **Everything important is visible without scrolling through menus.** Balances sit at the top, actions sit below.
- **Status is communicated by colour *and* words.** A loan is tagged `OVERDUE • REPAY SOON` in red, savings are tagged `HEALTHY` in green, so the meaning never depends on colour alone.
- **Actions are big and few.** Large buttons with an icon, a short title and a plain-language subtitle ("Quick approval at your branch").
- **One product, many brands.** The colour palette is driven by a single build flag, which shows how a fintech product can be re-skinned for different partners without forking the code.

## Who it is for / what it could be used for

- Microfinance and savings-and-loans branches that want a self-service kiosk or tablet screen
- A starting point for a customer-facing mobile banking app
- A portfolio example of accessible, high-contrast fintech UI in Flutter
- A white-label template: change the brand constants and ship a new look

## Features

- **Account overview:** savings and loan balance cards with clear status tags (healthy / overdue)
- **Four main actions:** Check Balance, Apply for Loan, Make Repayment, Send Money
- **Send Money flow:** a confirmation screen showing the recipient and amount, with a confirmation message back on the dashboard
- **Two brands from one codebase:** switch with a single build flag (see below)
- **High-contrast, accessible colour choices.** The pink brand uses a dark wine colour for text on amber because the brighter rose did not have enough contrast, which keeps it readable
- **Instruction bar and branch footer** so the kiosk always tells the user what to do next and where it is connected
- **Runs on** Android, iOS, web, Windows, macOS and Linux (standard Flutter targets)

## Choose a brand

```bash
# KudiLink: navy + amber (default)
flutter run

# PinkPesewa: rose + amber
flutter run --dart-define=BRAND=pink
```

The flag is read at compile time in `lib/main.dart` (`kPink`), and every colour, name and initial flows from it.

## Project structure

```
lib/
  main.dart               App, brand constants, colour palette, dashboard UI
  send_money_screen.dart  Send Money confirmation screen
test/
  widget_test.dart        Smoke test: dashboard shows all four actions
```

## Tech stack

- Flutter and Dart (version constraint is in `pubspec.yaml`)
- Material widgets, no third-party packages

## Getting started

**Prerequisites:** the [Flutter SDK](https://docs.flutter.dev/get-started/install) and an emulator, a connected device, or Chrome.

```bash
git clone https://github.com/AnnieWK/kudilink.git
cd kudilink
flutter pub get
flutter run
flutter test
```

## Roadmap / ideas

- Connect the balances to a real core-banking API
- Make Check Balance, Apply for Loan and Make Repayment open real screens
- PIN or card sign-in
- Local-language support (for example Twi) and larger-text mode
- Receipt printing or SMS confirmation after a transfer

## What this project demonstrates

- Designing a customer-facing financial screen around clarity and low reading effort
- Using compile-time configuration (`--dart-define`) for white-labelling
- Structuring a Flutter UI into reusable helper widgets (balance cards, action buttons)
- Navigation, snackbars and a basic widget test

## Where this came from

Merged from three early projects: the original KudiLink dashboard, the PinkPesewa variant, and the Send Money screen from a separate exercise.
