# Design Spec: Steam Deals BLoC Refactor
**Date:** 2026-04-05
**Status:** Draft

## 1. Overview
This project refactors the existing Steam Deals app from `setState()` based state management to the **BLoC (Business Logic Component)** pattern. The goal is to decouple the UI from the business logic, making the code more maintainable, testable, and scalable.

## 2. Requirements Reference
- **BLoC Pattern**: Use `flutter_bloc` for state management.
- **Isolation**: Move all business logic (API calls, sorting, local storage) out of the UI.
- **States**: Maintain the 3 required states: `Loading`, `Error`, and `Loaded`.
- **Organization**: Follow the `bloc`, `model`, `service`, `screen` folder structure.

## 3. Architecture & Components

### 3.1. DealsBloc (`blocs/deals/`)
- **Responsibility**: Fetching, searching, and sorting the live Steam deals list.
- **Events**:
    - `FetchTopDeals`: Triggers `ApiService.fetchTopSteamDeals`.
    - `SearchGame(String query)`: Triggers `ApiService.searchDeals`.
    - `SortBy(String sortBy)`: Triggers API sorting (Price, Savings, etc.).
- **States**:
    - `DealsInitial`: Initial state before any action.
    - `DealsLoading`: Data is being fetched.
    - `DealsLoaded(List<Deal> deals)`: Data successfully retrieved.
    - `DealsError(String message)`: Fetching failed.

### 3.2. FavoritesBloc (`blocs/favorites/`)
- **Responsibility**: Managing the local favorites list and its 3 priority levels.
- **Events**:
    - `LoadFavorites`: Fetches from `StorageService`.
    - `AddFavorite(Deal deal, int priority)`: Saves to local storage.
    - `RemoveFavorite(String dealID)`: Deletes from local storage.
- **States**:
    - `FavoritesInitial`: Before loading.
    - `FavoritesLoading`: Accessing storage.
    - `FavoritesLoaded(List<Deal> favorites)`: Data retrieved.

## 4. Technical Details

### 4.1. Implementation Strategy
- **`flutter_bloc`**: Main package for state management.
- **`equatable`**: For efficient state comparison.
- **`MultiBlocProvider`**: Wrap the entire app to provide both BLoCs globally.
- **`BlocBuilder`**: Replace `FutureBuilder` and `setState` in `DealsScreen` and `FavoritesScreen`.

### 4.2. UI Interaction
- UI only emits **Events** (e.g., button clicks).
- UI only reacts to **States** (e.g., rebuilding the list).
- No API or storage calls will be made directly within any screen file.

## 5. Constraints & Preferences
- **Manual Dependencies**: I will NOT run `flutter pub get`. The user will handle this manually after I update the `pubspec.yaml`.

## 6. Success Criteria
- [ ] UI is successfully decoupled from business logic.
- [ ] 3-level favorites still function perfectly via `FavoritesBloc`.
- [ ] Sorting and searching still function via `DealsBloc`.
- [ ] No `setState` or `FutureBuilder` is used for core data in screen files.
