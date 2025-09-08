# CowCare

CowCare is a Flutter app for farmers and vets to monitor cow health in real-time, including vitals, locations, alerts, and device pairing.

## Features

- **Authentication**: Email/password login with role-based access (farmer, vet, admin)
- **Dashboard**: Herd overview with summary cards and cow list
- **Map View**: Interactive map showing cow locations
- **Cow Details**: Live vitals, charts, alerts, and notes
- **Alerts**: Filterable alerts with acknowledgment
- **Device Pairing**: BLE, QR, and manual tag entry
- **Offline Support**: Cache data and sync when online
- **Realtime Updates**: WebSocket for live vitals and alerts

## Setup

### Prerequisites

- Flutter SDK (3.9.2+)
- Android SDK (for Android builds)
- Xcode (for iOS builds)

### Installation

1. Clone the repository:
   ```bash
   git clone <repo-url>
   cd cowcare
   ```

2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Set up environment variables:
   - Copy `.env.example` to `.env`
   - Configure backend URLs

4. Run the app:
   ```bash
   flutter run
   ```

### Backend Configuration

The app supports both mock and real backend:

- **Mock Backend**: Enabled by default for local testing
- **Real Backend**: Set `USE_MOCK_BACKEND=false` in `.env` and configure API URLs

Mock backend replicates the following endpoints:
- POST /auth/login
- GET /farms/{farmId}/cows
- GET /cows/{cowId}/vitals
- WS /realtime?farmId=f1
- POST /alerts/{alertId}/ack

## Building

### Android APK

```bash
flutter build apk --release
```

The APK will be generated at `build/app/outputs/flutter-apk/app-release.apk`

### iOS Archive

```bash
flutter build ios --release
```

Open Xcode and archive the project for TestFlight.

## Testing

Run tests:
```bash
flutter test
```

## Project Structure

```
lib/
├── core/           # Themes, utilities
├── domain/         # Models, business logic
├── data/           # Repositories, services, mock backend
├── presentation/   # Screens, widgets, providers
└── shared/         # Common widgets, constants

assets/
├── images/         # Placeholder images
└── icons/          # App icons

test/               # Unit and widget tests
```

## Environment Variables

Create a `.env` file:

```
USE_MOCK_BACKEND=true
API_BASE_URL=https://api.cowcare.com
WS_URL=wss://ws.cowcare.com
```

## Contributing

1. Follow the modular architecture
2. Use Riverpod for state management
3. Write tests for new features
4. Ensure accessibility compliance

## License

[Add license information]
