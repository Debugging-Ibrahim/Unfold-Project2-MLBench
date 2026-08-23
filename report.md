# Unfold Social Feed — Actionable Issues Grouped by Feature Branches

This document categorizes all reported bugs, UI refinements, and feature enhancements into their respective Git feature branches.

---

## 🟢 Branch 1: `feature_auth` (Day 1 — Onboarding & Auth Flow)

- [ ] **Profile Picture Selection at Signup**: Enable profile picture selection directly on the Signup Profile screen (Step 1).
- [ ] **Real-Time Username Availability**: Check and display username uniqueness directly on the Signup Profile screen (Step 1) instead of delaying until after the Interests screen.
- [ ] **Name Initials Fallback Avatar**: If a user skips choosing a profile picture, automatically generate and display their Name Initials (e.g., **"JD"** for John Doe) as their default avatar.
- [ ] **App Launch & Session Persistence**:
  - Store onboarding completion status in local storage (`isFirstLaunch`). Show onboarding **only on the very first launch**.
  - On subsequent app launches, bypass onboarding. If user session is active, navigate directly to **Home Screen**; if session expired, navigate to **Sign In Screen**.
  - Fix system back gesture on auth/post screens so it does not send the user back into the onboarding flow.

---

## 🟡 Branch 2: `feature_post` (Day 2 — Post Creation & Stories)

- [ ] **Clean Bottom Sheet UI**: Remove the double notch artifact from the Camera/Gallery source selection bottom sheet.
- [ ] **Back Gesture Navigation**: Ensure system back gesture when creating a post cleanly returns the user to the Home Screen where they left off.
- [ ] **Story Interaction & Controls**:
  - Remove the "Send Reply" bar from the story viewer, keeping only the Like button.
  - If the user owns the story, display the live like count, viewer/liker list, and a Trash icon to delete the story.

---

## 🟠 Branch 3: `feature_feed` (Day 3 — Home Feed & Post Interactions)

- [ ] **Live Like Counter Updates**: Ensure post like counter increments immediately when liked (+1) and decrements when unliked (-1) in real-time.
- [ ] **Live Comment Counter & Storage**: Ensure comment counter increments (+1) upon posting a comment, and verify comments persist in Firestore (`posts/{postId}/comments`).
- [ ] **Post Options (3-Dots Menu)**: Wire the 3-dots icon on Home Feed post cards to open a functional bottom sheet (Share, Copy Link, Delete/Report).

---

## 🔵 Branch 4: `feature_explore` (Day 4 — Search, User Discovery & Filters)

- [ ] **User Profile Navigation from Search**: Tapping a user in search results navigates to that user's full public profile screen (Instagram-style).
- [ ] **Unfollow Confirmation Bottom Sheet**: Tapping the "Following" button on a user opens a confirmation bottom sheet with an "Unfollow" action button.
- [ ] **Explore Category Filters & Search Filter Icon**: Wire category filter chips (Photography, Art, Travel, etc.) and the search bar filter icon to filter items in the explore grid by category.

---

## 🟣 Branch 5: `feature_profile` (Day 5 — Profile, Timeline, Saved & Settings)

- [ ] **Firestore Saved Posts Sync**: Fetch and display real post documents matching `currentUser.savedPosts` in the Saved tab on the Profile screen.
- [ ] **Real-Time Profile Post & Like Stats**: Wire profile header stat counters so **Posts count** and **Total Likes count** update dynamically as posts are added or liked.
- [ ] **Live Firestore User Timeline**: Replace hardcoded seeded posts in the Timeline tab with a real-time Firestore stream (`authorId == currentUser.uid`).
- [ ] **Complete Removal of Seeded Data**: Purge all static mock post arrays from both Profile and Timeline screens.
- [ ] **Settings / Manage Profile Screen**: Wire the Settings icon in the Profile section to open a dedicated Settings / Manage Profile screen (Account details, Security, Preferences).
- [ ] **Logout Button**: Add a functional Logout button inside the Settings screen that signs out of Firebase Auth and returns the user to the Sign In screen.
- [ ] **Delete Account Button & Themed Confirmation Popup**:
  - Add a "Delete Account" option inside the Settings screen.
  - Tapping it displays an **Unfold-themed confirmation popup** (styled strictly in Unfold brand colors: Big Stone `#141D38` background, Blue Slate `#222D49` card, Bright Sun `#FCD34D` action button, and Soft White `#F8FAFC` text — **no generic red or green colors**).
  - Deletes user Firestore document, user posts, and Firebase Auth account cleanly.
- [ ] **Settings Button Owner Visibility**: Display the Settings button **only if the current user is the owner** of the profile; hide it when viewing another user's profile.
- [ ] **Remove Share Button from Profile**: Remove the unnecessary share button from the profile screen header.
- [ ] **Profile Layout Clipping Fix**: Fix layout padding so the "Edit Profile" button is fully visible and not clipped at the bottom of the screen.
- [ ] **Profile Filter Chips**: Enable category filter chips on the Profile tab to filter the user's posts grid by category.

---

## 🔴 New Branch: `feature_app_navigation` (Cross-Cutting Navigation & App Lifecycle)

*(Note: Items involving global app routing and back-button behavior can be handled in this dedicated branch or integrated across Auth and Feed branches.)*

- [ ] **Global Back Stack & Session Guarding**: Prevent accidental app exit/onboarding re-entry on system back swipe.
