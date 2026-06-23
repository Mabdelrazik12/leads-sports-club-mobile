# Leads Sports Club — Flutter App

A full interactive prototype of the Leads Sports Club membership mobile app, implemented in Flutter with GoRouter + Riverpod.

## Setup

```bash
cd leads_sports_club
flutter pub get
flutter run
```

## Requirements

- Flutter 3.16+ (Dart 3.0+)
- iOS or Android device/simulator

## Architecture

- **State management**: Riverpod (`flutter_riverpod`)
- **Navigation**: GoRouter (`go_router`)
- **Fonts**: Google Fonts (Archivo Expanded display, Manrope UI)

## Structure

```
lib/
├── main.dart                  # Entry point
├── theme/
│   ├── colors.dart            # Brand tokens: navy #16243F + orange #E8772E
│   ├── typography.dart        # Archivo Expanded (display) + Manrope (UI)
│   └── theme.dart             # ThemeData, radii, shadows
├── models/models.dart         # Data models
├── data/mock_data.dart        # Mock data (guest profile, installments, etc.)
├── providers/app_provider.dart # Riverpod state (bookings, saved listings, etc.)
├── router/router.dart         # GoRouter with all 22 routes
├── widgets/app_widgets.dart   # Shared widgets (LeadsBtn, LeadsCard, etc.)
└── screens/                   # 22 screens
    ├── welcome_screen.dart
    ├── login_screen.dart      # Member tab + Guest tab
    ├── register_screen.dart
    ├── hub_screen.dart        # Guest landing
    ├── club360_screen.dart
    ├── apply_screen.dart      # Multi-step wizard (Individual/Family)
    ├── dashboard_screen.dart  # Application timeline
    ├── interview_screen.dart
    ├── payment_screen.dart    # Full / Installment + Bank / Online
    ├── installment_screen.dart
    ├── installment_choose_screen.dart
    ├── installment_online_screen.dart
    ├── pending_screen.dart
    ├── activation_screen.dart # Animated welcome + member card
    ├── member_screen.dart     # Member home
    ├── settlement_screen.dart
    ├── notifications_screen.dart
    ├── profile_screen.dart
    ├── reservations_screen.dart # Court booking
    ├── marketplace_screen.dart
    ├── marketplace_item_screen.dart
    └── marketplace_list_screen.dart
```

## Brand

- **Navy**: `#16243F`
- **Orange**: `#E8772E`  
- **Gold**: `#F2913E`
- Display font: Archivo Expanded 800
- UI font: Manrope 500–700

## Assets

Place the official crest at `assets/images/leads-crest.png` (already included).
