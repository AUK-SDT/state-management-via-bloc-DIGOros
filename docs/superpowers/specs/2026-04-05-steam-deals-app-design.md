# Design Spec: Steam Deals & Multi-Level Favorites (CheapShark API)
**Date:** 2026-04-05
**Status:** Draft

## 1. Overview
A Flutter application that displays live Steam game deals using the CheapShark API. Users can search for specific games and mark them as favorites with three distinct priority levels (Red, Orange, Yellow).

## 2. Requirements Reference
- **Networking**: `http` package with `async/await` and `Future`.
- **JSON Parsing**: Model class for `Deal` objects.
- **UI States**: Explicit handling of `Loading`, `Error`, and `Loaded`.
- **Architecture**: Separated into `models`, `services`, and `screens`.
- **Data Security**: API base URL is public; no sensitive keys required for this specific API, but `.env` pattern will be used if needed.

## 3. Architecture & Components

### 3.1. Models (`models/`)
- **`Deal`**:
    - `title` (String)
    - `salePrice` (String)
    - `normalPrice` (String)
    - `savings` (String)
    - `thumb` (String)
    - `steamAppID` (String?)
    - `dealID` (String)
- **`FavoriteDeal`**: Extends or wraps `Deal` with a `priority` level (1=Red, 2=Orange, 3=Yellow).

### 3.2. Services (`services/`)
- **`CheapSharkService`**: 
    - `fetchTopSteamDeals()`: Fetches top deals where `storeID=1`.
    - `searchDeals(String title)`: Searches deals by title.
- **`StorageService`**: (Optional/Utility) Uses `shared_preferences` to persist favorite deals and their priorities locally.

### 3.3. Screens (`screens/`)
- **`DealsScreen`**: 
    - Search bar at the top.
    - ListView of `Deal` cards.
    - Tapping a "Heart" icon opens a priority picker (Red, Orange, Yellow).
- **`FavoritesScreen`**:
    - Displays list of saved games grouped or filtered by priority level.
    - Ability to remove or change priority.

## 4. Technical Details

### 4.1. API Endpoints
- **Top Deals**: `https://www.cheapshark.com/api/1.0/deals?storeID=1&upperPrice=50`
- **Search**: `https://www.cheapshark.com/api/1.0/deals?storeID=1&title={query}`

### 4.2. UI State Management
- `DealsScreen` will use a `FutureBuilder` or a local state `_isLoading`, `_errorMessage`, and `_deals` list to satisfy the requirement for 3 UI states.

### 4.3. Priority Levels
- **Red**: High Priority (Top Deals/Must Buy).
- **Orange**: Medium Priority (Waiting for better price).
- **Yellow**: Low Priority (Just keeping an eye on it).

## 5. Success Criteria
- [ ] App launches and fetches Steam deals automatically.
- [ ] Search functionality filters results correctly.
- [ ] Loading spinner shown during API calls.
- [ ] Error message shown if network fails.
- [ ] Favorites can be saved with 3 levels of priority.
- [ ] Favorites persist after app restart (via StorageService).
- [ ] Favorites Screen displays the prioritized list.
