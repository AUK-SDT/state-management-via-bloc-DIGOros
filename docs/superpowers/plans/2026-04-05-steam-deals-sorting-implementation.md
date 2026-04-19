# Steam Deals Sorting & Ratings Expansion Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Add sorting by Savings, Price, and Rating, and display Steam rating percentages on each deal card by updating the model, service, and UI.

**Architecture:** Enhancing existing Model-Service-Screen pattern with API-driven sorting and new UI badges.

**Tech Stack:** Flutter, Dart, `http`.

---

### Task 1: Update Deal Model

**Files:**
- Modify: `lib/models/deal.dart`

- [ ] **Step 1: Add new fields to `Deal` class**
Add `steamRatingPercent`, `steamRatingText`, `metacriticScore`, and `dealRating`.

- [ ] **Step 2: Update `fromJson` and `toJson`**

### Task 2: Update API Service for Sorting

**Files:**
- Modify: `lib/services/api_service.dart`

- [ ] **Step 1: Update `fetchTopSteamDeals` to accept `sortBy`**
```dart
Future<List<Deal>> fetchTopSteamDeals({String? sortBy}) async {
  // ... append &sortBy=$sortBy to the URL
}
```

### Task 3: Update Deals Screen UI for Sorting

**Files:**
- Modify: `lib/screens/deals_screen.dart`

- [ ] **Step 1: Add `_currentSort` state variable**

- [ ] **Step 2: Add `PopupMenuButton` for sorting in the AppBar**
Options: "Price", "Savings", "Reviews" (Steam Rating).

- [ ] **Step 3: Update `_fetchDeals` to pass `_currentSort`**

### Task 4: Add Steam Rating Badge to Deal Card

**Files:**
- Modify: `lib/screens/deals_screen.dart`
- Modify: `lib/screens/favorites_screen.dart`

- [ ] **Step 1: Create a helper method/widget `_buildRatingBadge`**
Display `steamRatingPercent` with color-coding (Green/Yellow/Red).

- [ ] **Step 2: Integrate badge into the `ListTile` or `Card` UI**
