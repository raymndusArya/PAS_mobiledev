# pas_mobiledev

A clean, modern, and extensible Flutter starter application designed to run seamlessly across **Android, iOS, Web, and Desktop**.

---

## Features

- **Cross-Platform Ready:** Configured for Android, iOS, Web, Windows, macOS, and Linux from a single codebase.
- **Polished Home Screen:** Replaces the default counter template with a welcoming header, concise intro message, and interactive action cards.
- **Responsive Layout:** Adapts cleanly across mobile phones, tablets, and wide desktop/web viewports.
- **Modular Architecture:** Cleanly separated layers for assets, reusable UI components, state controllers, menus, models, and pages.
- **Centralized Routing:** Pre-wired navigation managed in a dedicated `routes.dart` file.
- **Starter Tests Included:** Smoke and widget tests to verify rendering, navigation, and build health out of the box.

---

## Project Structure

```text
pas_mobiledev/
├── lib/
│   ├── assets/
│   │   ├── fonts/            # Custom typography and font files
│   │   └── images/           # Local images, icons, and illustrations
│   ├── components/           # Reusable UI widgets (cards, buttons, headers)
│   ├── controller/           # Business logic and state management controllers
│   ├── menu/                 # Navigation menus, drawers, or bottom nav bars
│   ├── models/               # Data models and schemas
│   ├── pages/                # Application screens and placeholder sections
│   ├── main.dart             # Application entry point
│   └── routes.dart           # Centralized route definitions and navigation
├── test/
│   └── widget_test.dart      # UI smoke tests and navigation verification
└── pubspec.yaml              # Dependencies and asset declarations
