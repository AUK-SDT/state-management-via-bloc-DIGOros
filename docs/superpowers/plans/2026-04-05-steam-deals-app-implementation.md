# Steam Deals & Multi-Level Favorites Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Build a Flutter app that fetches Steam deals from the CheapShark API and allows users to save favorites with three priority levels (Red, Orange, Yellow) using local storage.

**Architecture:** Model-Service-Screen architecture. `http` for API calls, `shared_preferences` for persistence, and `FutureBuilder` for state handling.

**Tech Stack:** Flutter, Dart, `http`, `shared_preferences`.

---

### Task 1: Project Setup and Dependencies

**Files:**
- Modify: `pubspec.yaml`
- Modify: `.gitignore`

- [ ] **Step 1: Add dependencies to `pubspec.yaml`**
Add `http: ^1.2.1` and `shared_preferences: ^2.2.3`.

- [ ] **Step 2: Run `flutter pub get`**

- [ ] **Step 3: Update `.gitignore` to ensure any local config is ignored**

### Task 2: Create Data Models

**Files:**
- Create: `lib/models/deal.dart`

- [ ] **Step 1: Implement `Deal` class with JSON factory**
Properties: `title`, `salePrice`, `normalPrice`, `savings`, `thumb`, `dealID`, `steamAppID`.

### Task 3: Implement API Service

**Files:**
- Create: `lib/services/api_service.dart`

- [ ] **Step 1: Implement `ApiService` class**
Methods: `fetchTopSteamDeals()` and `searchDeals(String query)`. Use `http.get`.

### Task 4: Implement Storage Service

**Files:**
- Create: `lib/services/storage_service.dart`

- [ ] **Step 1: Implement `StorageService` using `shared_preferences`**
Methods: `getFavorites()`, `addFavorite(Deal deal, int priority)`, `removeFavorite(String dealID)`.

### Task 5: Build Main Deals Screen

**Files:**
- Create: `lib/screens/deals_screen.dart`
- Modify: `lib/main.dart`

- [ ] **Step 1: Create `DealsScreen` with `FutureBuilder`**
Handle 3 states: `CircularProgressIndicator` (loading), `Text('Error')` (error), and `ListView.builder` (loaded).

- [ ] **Step 2: Add Search functionality**
Add a `TextField` that triggers `searchDeals`.

- [ ] **Step 3: Implement Priority Selection Dialog**
A dialog showing Red (1), Orange (2), and Yellow (3) options when the heart icon is tapped.

### Task 6: Build Favorites Screen

**Files:**
- Create: `lib/screens/favorites_screen.dart`

- [ ] **Step 1: Create `FavoritesScreen`**
List all saved deals with their color-coded priority indicators.

### Task 7: Navigation and Final Polish

**Files:**
- Modify: `lib/screens/deals_screen.dart`
- Modify: `lib/main.dart`

- [ ] **Step 1: Add navigation between Deals and Favorites**
- [ ] **Step 2: Apply "Steam-inspired" dark theme**
