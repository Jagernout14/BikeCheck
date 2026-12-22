# BikeCheck

iOS app for riders who maintain their own bikes. Build each bike from components, see its total weight, and keep a service log for every part.

The app talks to its own backend, [BikeCheck-API](https://github.com/Jagernout14/BikeCheck-API) (FastAPI + SQLite + JWT).

<p>
  <img src="Screenshots/garage.png" width="200">
  <img src="Screenshots/bike.png" width="200">
  <img src="Screenshots/component.png" width="200">
  <img src="Screenshots/catalog.png" width="200">
</p>

## Features

- **Sign up and log in.** The JWT token is stored in the Keychain, so the session survives app restarts.
- **Garage.** A list of your bikes with a hero card for the selected one. The selection is remembered between launches.
- **Bike.** Total weight and a table of installed components. Rename or delete a bike from the navigation bar menu. Remove a part with a swipe (asks for confirmation first).
- **Shared catalog.** Search, category filter chips and paginated loading. Install a part on the bike in one tap, or add your own part to the catalog and install it right away.
- **Component.** Weight, installation date, last service and the full service history of the part.
- **Service log.** Add a record with mileage, date and a description of the work done. Open any record to see its details.
- **History tab.** All service records across all bikes, with pagination and an empty state.
- A loading indicator on every screen that talks to the server.

## Tech stack

- Swift, UIKit, programmatic layout with Auto Layout (no storyboards)
- MVVM + Coordinators with closure-based bindings
- Swift concurrency with main actor isolation by default (Xcode 26 build setting)
- Networking: `URLSession` + `async/await`, protocol-oriented `Endpoint` and one generic `NetworkClient`
- `Codable` with snake_case mapping, typed `NetworkError` with user-facing messages
- Keychain for the token, `UserDefaults` for the selected bike, both behind protocols
- No third-party dependencies

## Architecture

```
SceneDelegate → AppCoordinator → LoginViewController
                               → MainTabBarCoordinator → GarageCoordinator  → garage, bike, catalog, component, forms
                                                       → HistoryCoordinator → history, service details
```

- **AppCoordinator** owns the window root and switches between login and the main flow (log in, log out).
- **MainTabBarCoordinator** creates the tab bar and one child coordinator per tab. Log out travels up through closures: Garage → tab bar → app. The whole main flow is then released.
- **GarageCoordinator** and **HistoryCoordinator** own their navigation controllers and decide which screen to open next. Screens don't know about each other or about coordinators: they only report events through closures.
- **ScreenFactory** builds every screen with its view model and dependencies, so coordinators deal only with navigation.
- **Every screen is split into three parts:** a `UIView` subclass for the layout, a `ViewModel` for state and network calls, and a `ViewController` that binds them together.
- **Shared UI** lives in `Core/UI`: reusable cells, `FormFieldView`, and `LoadingView` with the `LoadingDisplayable` protocol, which gives any view a full-screen loading indicator through a default implementation.

## Project structure

```
BikeCheck/App
├── Core
│   ├── Assembly     # ScreenFactory
│   ├── API          # base URL, JSON coding, endpoints per resource
│   ├── Network      # Endpoint protocol, NetworkClient, NetworkError
│   ├── Storage      # Keychain token storage, selected bike storage
│   ├── Navigation   # CoordinatorProtocol, AppCoordinator
│   ├── UI           # shared views and cells
│   └── Extensions   # date and weight formatting, navigation bar appearance
├── Features         # one folder per screen: View, ViewModel, ViewController (+ flow coordinators)
├── Models           # Codable models matching the API
└── Resources        # assets, colors
```

## Running the project

1. Start the backend. Follow the steps in the [BikeCheck-API README](https://github.com/Jagernout14/BikeCheck-API#run-locally). The server runs at `http://127.0.0.1:8000`.
2. Open `BikeCheck.xcodeproj` in Xcode 26 or newer.
3. Run on an iOS 18.6+ simulator.
4. Create an account on the login screen, or use the Swagger UI at `http://127.0.0.1:8000/docs`.

The base URL is set in `Core/API/BikeCheckEndpoint.swift`. To use a real iPhone, run the server on your Mac's local IP and change the URL there.

## Roadmap

- Move all text fields to the shared `FormFieldView`
- Empty states for Garage, bike and catalog search
- Bike photos
- Return to the login screen when the session expires
