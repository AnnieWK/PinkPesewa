# KudiLink / PinkPesewa

A microfinance self-service kiosk dashboard built with Flutter. One codebase, two brand looks.

## Features
- Dashboard with savings and loan balance cards (healthy / overdue states)
- Large, touch-friendly actions: Check Balance, Apply for Loan, Make Repayment, Send Money
- Send Money confirmation screen
- Two brand variants chosen at build time:

| Command | Brand |
|---|---|
| `flutter run` | KudiLink (navy + amber) |
| `flutter run --dart-define=BRAND=pink` | PinkPesewa (rose + amber) |

All figures are demo data; there is no backend.

## Run it
```bash
flutter pub get
flutter run
```

## Where this came from
Merged from four early projects: `kudilink`, `kudilink_personal` (the pink variant), and the Send Money screen from `class4`.
