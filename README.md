# Grocery Shops (Flutter Technical Test - Track A)

A Flutter app that loads and displays grocery shops from the provided API with:

- shop cards (cover, name, description, ETA, minimum order, location, availability)
- debounced search (name/description)
- sorting (ETA asc, minimum order asc)
- filtering (All / Open only)
- clear controls
- loading, error, empty, and no-results states

## Architecture

The project follows APO-aligned layering:

- `data`: Retrofit API service, DTO models, mappers, repository implementation
- `domain`: entities, repository contract, use case
- `presentation`: Cubit + Freezed state + UI widgets/views
- `core`: networking, error models/handlers, shared result wrappers, DI

State management is `flutter_bloc` with `Cubit`.

## API Contract

Endpoint:

- `GET /shop/test/find/all/shop`

Required request inputs:

- query: `deviceKind`
- header: `secretKey`

Base URL is configurable via dart-define.

## Configuration (Security)

Secrets are **not** hardcoded in source.
Use runtime dart-defines:

```bash
flutter run \
  --dart-define=API_BASE_URL=https://api.orianosy.com/ \
  --dart-define=SHOP_SECRET_KEY=<SHOP_SECRET_KEY> \
  --dart-define=SHOP_DEVICE_KIND=android
```

### Required defines

- `API_BASE_URL` (optional, defaults to `https://api.orianosy.com/`)
- `SHOP_SECRET_KEY` (**required**, no default)
- `SHOP_DEVICE_KIND` (optional, defaults to `android`)
  
If `SHOP_SECRET_KEY` is missing, the app does not load shops and instead shows a clear configuration error state in the UI.

## Getting Started

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run \
  --dart-define=API_BASE_URL=https://api.orianosy.com/ \
  --dart-define=SHOP_SECRET_KEY=<SHOP_SECRET_KEY> \
  --dart-define=SHOP_DEVICE_KIND=android
```

## Validation

```bash
flutter analyze
flutter test
```

## Assumptions / Trade-offs

- Track A scope only (single screen list behavior).
- Search/sort/filter are applied client-side on fetched data.
- Default state is `All` + original API order, empty search, no sort.
- Text preference is English (`en`) with Arabic (`ar`) fallback.
