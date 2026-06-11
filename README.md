# Wallet App (standalone Flutter project)

Chhota but proper-structured Flutter project jo Wallet feature dikhata hai —
client demo ke liye. Koi Firebase / Stripe / API key nahi; data in-memory (mock).

## Features
- Balance card (gradient, green theme)
- Add Money (bottom sheet + quick amount chips)
- Quick buy eSIM (wallet se deduct, balance kam ho to error)
- Transaction history (credit / debit, amount, date)

## Project structure
```
wallet_app/
├── pubspec.yaml
├── analysis_options.yaml
├── lib/
│   ├── main.dart                 # app entry
│   ├── theme.dart                # colors / ThemeData
│   ├── models/
│   │   └── wallet_transaction.dart
│   ├── data/
│   │   └── wallet_store.dart      # state (ChangeNotifier)
│   ├── screens/
│   │   └── wallet_screen.dart
│   └── widgets/
│       ├── balance_card.dart
│       ├── buy_chip.dart
│       └── transaction_tile.dart
├── test/
│   └── widget_test.dart
└── android/                       # native android config (manifest, gradle, kotlin)
```

## Run kaise kare

Flutter SDK install hona chahiye: https://docs.flutter.dev/get-started/install

**Recommended (1 command sab set kar deta hai):**
```bash
cd wallet_app
flutter create .      # missing platform files (gradle wrapper, icons, ios, web) bhar deta hai
                      # — ye existing lib/ aur android/ ko overwrite NAHI karta
flutter pub get
flutter run           # device/emulator pe
```

Browser me chalana ho:
```bash
flutter run -d chrome
```

> Note: `android/` folder ke source files (AndroidManifest, build.gradle, MainActivity.kt)
> already shamil hain taaki native setup dikhe. `flutter create .` sirf binary cheezein
> (gradle-wrapper.jar, launcher icons) aur ios/web add karta hai — aapka code safe rehta hai.

## Real app se link
Ye demo memory me data rakhta hai (app band hone par reset). Real `roamy_esim` project me
yahi flow Firestore + Stripe + server functions se connect hota hai:
add_money_to_wallet, purchase_esim_with_wallet, wallet_transactions_record.
