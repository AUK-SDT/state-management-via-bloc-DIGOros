# Design Spec: Steam Deals Sorting & Ratings Expansion
**Date:** 2026-04-05
**Status:** Draft

## 1. Overview
This expansion adds sorting (by Savings, Price, and Rating) and displays Steam user rating percentages for each game deal. Sorting is handled by re-fetching data from the CheapShark API to ensure the globally "best" deals are shown for each category.

## 2. Requirements Reference
- **Sorting**: API-driven sorting using `sortBy` URL parameter.
- **Ratings**: Display `steamRatingPercent` on deal cards.
- **UI States**: Re-fetch data with loading indicator during sort changes.

## 3. Architecture & Components

### 3.1. Models Update (`models/deal.dart`)
- **Add Fields**:
    - `steamRatingPercent` (String?)
    - `steamRatingText` (String?)
    - `metacriticScore` (String?)
    - `dealRating` (String?)

### 3.2. Services Update (`services/api_service.dart`)
- **`fetchTopSteamDeals({String? sortBy})`**: 
    - Accept optional `sortBy` parameter.
    - Append `&sortBy={key}` to the request URL.
    - Supported keys: `Savings`, `Price`, `Metacritic`, `Reviews`.

### 3.3. Screens Update (`screens/deals_screen.dart`)
- **`DealsScreen`**:
    - **UI**: Add a `PopupMenuButton` in the search bar or app bar for sorting selection.
    - **Logic**: Store `_currentSort` in state and use it in `_fetchDeals`.
- **`Deal` Card**:
    - Add a `Row` or `Badge` showing the Steam rating (e.g., "92% Positive").

## 4. Technical Details

### 4.1. Sorting Parameters
- **Savings**: `sortBy=Savings`
- **Price**: `sortBy=Price`
- **Rating**: `sortBy=Reviews` (Steam Rating) or `sortBy=Metacritic`.

### 4.2. UI Elements
- **Sort Icon**: `Icons.sort` or `Icons.filter_list`.
- **Rating Badge**: Color-coded (Green for 80%+, Yellow for 50-79%, Red for <50%).

## 5. Success Criteria
- [ ] Users can sort the live deals list by Price, Savings, and Rating.
- [ ] Selecting a sort option triggers a new API call with a loading indicator.
- [ ] Each deal card displays a clearly visible Steam rating percentage.
- [ ] Sorting is persistent (remains active until changed or search is performed).
