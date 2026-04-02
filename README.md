# Pepkor POS

POS demo app for Pep stores — login + clothing basket flow with MVVM, Riverpod, Freezed, and Drift.

## Getting Started

```bash
flutter create . --project-name pepkor --org com.scotch
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run -d windows
```

## Swap Auth Mode

Open `lib/features/auth/providers/auth_providers.dart`:

```dart
const bool useWindowsApi = false;  // true = Windows API, false = local SQLite
```

### Test Credentials (Local Mode)

| Cashier ID | Password |
|------------|----------|
| `001`      | `1234`   |
| `002`      | `5678`   |
| `admin`    | `admin`  |

### Product Catalog — Clothing (seeded SKUs)

| SKU  | Product                  | Size | Colour   | Price     |
|------|--------------------------|------|----------|-----------|
| `01` | Pep Basic T-Shirt        | M    | White    | R 49.99   |
| `02` | Denim Jeans Straight Fit | 32   | Blue     | R 199.99  |
| `03` | Hooded Zip Sweater       | L    | Charcoal | R 149.99  |
| `04` | Cotton Cargo Shorts      | M    | Khaki    | R 129.99  |
| `05` | Fleece Track Pants       | XL   | Black    | R 179.99  |

All items have 15% VAT applied at checkout.

## Project Structure

```
pepkor/
├── pubspec.yaml
├── README.md
└── lib/
    ├── main.dart                                    # Entry point + ProviderScope
    │
    ├── core/
    │   ├── database/
    │   │   └── local_db.dart                        # Drift DB singleton + seed data
    │   ├── network/
    │   │   ├── api_client.dart                      # HTTP client for Windows API
    │   │   └── api_exception.dart                   # Custom exception type
    │   └── theme/
    │       └── app_theme.dart                       # Centralized theme config
    │
    └── features/
        ├── auth/
        │   ├── domain/
        │   │   ├── auth_service.dart                # Abstract interface
        │   │   └── auth_state.dart                  # Freezed state
        │   ├── data/
        │   │   ├── cashiers.dart                    # Drift table definition
        │   │   ├── daos/
        │   │   │   └── cashiers_dao.dart            # findByCredentials()
        │   │   └── services/
        │   │       ├── windows_auth_service.dart     # Remote implementation
        │   │       └── local_auth_service.dart       # Local implementation
        │   ├── providers/
        │   │   └── auth_providers.dart              # All auth providers + swap flag
        │   └── presentation/
        │       ├── auth_view_model.dart              # Notifier<AuthState>
        │       ├── auth_gate.dart                    # Login ↔ Basket switch
        │       └── login_screen.dart                 # Login UI
        │
        └── basket/
            ├── domain/
            │   └── basket_state.dart                # Freezed: BasketLine + BasketState
            ├── data/
            │   ├── items.dart                       # Drift table (clothing catalog)
            │   └── daos/
            │       └── items_dao.dart               # findBySku()
            ├── providers/
            │   └── basket_providers.dart            # itemsDao + basketViewModel
            └── presentation/
                ├── basket_view_model.dart            # Notifier<BasketState>
                └── basket_screen.dart                # Basket UI + Scan dialog + Checkout
```

## Architecture

```
Auth flow (Freezed state + Notifier + swappable service):
  LoginScreen → AuthViewModel → AuthService (interface)
                                  ├── WindowsAuthService → ApiClient → Windows API
                                  └── LocalAuthService   → CashiersDao → LocalDb

Basket flow (Freezed state + Notifier + DAO):
  BasketScreen → BasketViewModel → ItemsDao.findBySku() → LocalDb
                   │
                   ├── addItem(sku)    → lookup clothing item, add to basket
                   ├── removeLine(i)   → remove line, recalculate or go empty
                   ├── clearBasket()   → reset to empty
                   └── checkout()      → emit checkedOut state
```
