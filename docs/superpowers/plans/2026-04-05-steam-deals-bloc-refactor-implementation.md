# Steam Deals BLoC Refactor Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Refactor the Steam Deals app to use the BLoC pattern for state management, decoupling UI from business logic.

**Architecture:** Model-Service-BLoC-Screen architecture. Uses `flutter_bloc` for state management and `equatable` for state comparison.

**Tech Stack:** Flutter, Dart, `flutter_bloc`, `equatable`.

---

### Task 1: Add Dependencies (Manual Action Required)

**Files:**
- Modify: `pubspec.yaml`

- [ ] **Step 1: Add `flutter_bloc` and `equatable` to `pubspec.yaml`**
Add `flutter_bloc: ^8.1.5` and `equatable: ^2.0.5`.

- [ ] **Step 2: WAIT for user to run `flutter pub get`**
Do NOT proceed until the user confirms dependencies are installed.

### Task 2: Create Deals BLoC (Events & States)

**Files:**
- Create: `lib/blocs/deals/deals_event.dart`
- Create: `lib/blocs/deals/deals_state.dart`
- Create: `lib/blocs/deals/deals_bloc.dart`

- [ ] **Step 1: Define `DealsEvent` classes**
Include `FetchDeals`, `SearchDeals(String query)`, and `SortDeals(String sortBy)`.

- [ ] **Step 2: Define `DealsState` classes**
Include `DealsInitial`, `DealsLoading`, `DealsLoaded(List<Deal> deals)`, and `DealsError(String message)`.

- [ ] **Step 3: Implement `DealsBloc`**
Connect `ApiService` calls to the events and emit corresponding states.

### Task 3: Create Favorites BLoC (Events & States)

**Files:**
- Create: `lib/blocs/favorites/favorites_event.dart`
- Create: `lib/blocs/favorites/favorites_state.dart`
- Create: `lib/blocs/favorites/favorites_bloc.dart`

- [ ] **Step 1: Define `FavoritesEvent` classes**
Include `LoadFavorites`, `AddFavorite(Deal deal, int priority)`, and `RemoveFavorite(String dealID)`.

- [ ] **Step 2: Define `FavoritesState` classes**
Include `FavoritesInitial`, `FavoritesLoading`, and `FavoritesLoaded(List<Deal> favorites)`.

- [ ] **Step 3: Implement `FavoritesBloc`**
Connect `StorageService` calls to the events and emit corresponding states.

### Task 4: Setup MultiBlocProvider in main.dart

**Files:**
- Modify: `lib/main.dart`

- [ ] **Step 1: Wrap MaterialApp with `MultiBlocProvider`**
Provide both `DealsBloc` and `FavoritesBloc` globally.

### Task 5: Refactor DealsScreen to use BLoC

**Files:**
- Modify: `lib/screens/deals_screen.dart`

- [ ] **Step 1: Replace `setState` logic with `BlocBuilder<DealsBloc, DealsState>`**
- [ ] **Step 2: Replace manual API calls with `context.read<DealsBloc>().add(Event)`**

### Task 6: Refactor FavoritesScreen to use BLoC

**Files:**
- Modify: `lib/screens/favorites_screen.dart`

- [ ] **Step 1: Replace `setState` logic with `BlocBuilder<FavoritesBloc, FavoritesState>`**
- [ ] **Step 2: Replace manual Storage calls with `context.read<FavoritesBloc>().add(Event)`**

### Task 7: Cleanup and Final Verification

- [ ] **Step 1: Remove unused `_isLoading`, `_deals`, and manual fetch methods from screen files.**
- [ ] **Step 2: Verify that all sorting, searching, and 3-level favorites still work as expected.**
