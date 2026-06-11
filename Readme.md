# UserDirectory

An iOS app that fetches and displays a list of users from a remote API, with a detail screen showing extended profile information.

## Setup Instructions

1. Clone the repository.
2. Open `UserDirectory.xcodeproj` in Xcode.
3. Select a simulator (iOS 15+) and press **Run** (`Cmd+R`).
4. No API keys, dependencies, or third-party package managers are required — the project uses only Foundation/UIKit and `URLSession`.

## Tech Stack

- **Language:** Swift (async/await concurrency)
- **UI Framework:** UIKit (Storyboard-based: `Main.storyboard`, `LaunchScreen.storyboard`, Programmatic views for cell and detail view)
- **Networking:** `URLSession` (no third-party networking libraries)
- **Persistence:** None (data is fetched fresh on each launch)
- **Architecture Pattern:** MVVM (Model-View-ViewModel)

## Architecture

The project follows MVVM with a clean folder structure:

```
UserDirectory/
├── Model/        - Codable data models (User, Address, Geo, Company)
├── Services/     - APIService (network layer)
├── Utilities/    - NetworkError (error types)
├── ViewModel/    - UserListViewModel, UserDetailViewModel
├── View/         - View controllers and table view cells
└── Resources/    - Storyboards, App/Scene delegates, assets
```

- **Model layer**: `User` and nested structs map directly to the JSON response from `https://jsonplaceholder.typicode.com/users`. All fields are optional to tolerate missing/partial API data.
- **Services layer**: `APIServiceProtocol` defines the contract; `APIService` implements it using `URLSession`, returning `[User]` or throwing a `NetworkError` (invalid URL, request failure, bad response, decoding failure).
- **ViewModel layer**: `UserListViewModel` owns the user list state and exposes a `ViewState` enum (`loading`, `loaded`, `empty`, `error`) via an `onStateChange` closure, allowing the view controller to react to state changes without tight coupling. `UserDetailViewModel` exposes formatted data for a single user.
- **View layer**: `UserListViewController` displays the list in a `UITableView` using `UserTableViewCell`; tapping a row navigates to `UserDetailViewController`, which shows full profile details (address, company, contact info).
- **Dependency Injection**: The service is injected into the view model via initializer (defaults to the real `APIService`), enabling easy substitution with mocks for testing.

## Assumptions / Limitations

- Assumes a working internet connection; there is no offline caching or local persistence — data is re-fetched every launch.
- Relies on the public JSONPlaceholder API, which returns static/mock data (not user-editable; create/update/delete operations are not supported by the backend).
- All model fields are optional since the API contract isn't strictly guaranteed; UI should handle `nil` values gracefully (e.g., showing placeholders).
- No pagination — the API returns a fixed small set of users (10), so the full list is loaded at once.
- No unit/UI test target is currently included in the project.
- Unable to provide IPA file as it needs apple developer program enrolled account to create the IPA file.
- Screen recording included in the repository for reference.
