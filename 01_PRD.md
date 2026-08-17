# Unfold — Product Requirements Document

## 1. Problem Statement & Target User

**Problem:** As part of a 10-day internship sprint (Day 25–34), we need a Flutter-based social feed app that demonstrates core social-media mechanics — auth, profiles, following, posting, and a personalized feed — built manually to reinforce Flutter/Firebase fundamentals rather than leaning on AI-generated code.

**Target user:** For this MVP, the "user" is any signed-up individual who wants a simple space to share photo posts with captions and follow other users' feeds — modeled closely on Instagram's core loop (not a niche audience; this is a learning-focused clone of a proven pattern).

**Context constraint:** This is a learning project. Code should be written manually wherever possible; Claude/AI is used for planning and specs, not implementation.

## 2. Core Feature List

Tagged by where the logic/data lives: **on-device**, **backend**, or **hybrid**.

### Onboarding
- Intro slides, first-launch only — *on-device* (local flag via SharedPreferences)
- Signup/Login — Email/Password + Google Sign-In — *backend* (Firebase Auth)
- Forgot Password — *backend* (Firebase Auth email reset)
- Signup fields: username (unique, checked against Firestore), first/last name, gender, DOB, profile picture (optional), address (optional), bio (optional), interests (select 5 from predefined list) — *backend* (Firestore user doc + Storage for profile picture)

### Feed (Tab 1)
- Posts from followed users only — *backend* (Firestore query filtered by following list)
- Like, comment, view comments, save post — *backend* (Firestore subcollections/fields)
- Tap profile picture → opens that user's timeline — *backend* (Firestore read)

### Search / Explore (Tab 2)
- Search users by unique username — *backend* (Firestore query)
- Default view: suggested users by matching interests — *backend* (Firestore query filtered by shared interests array)

### Post (Tab 3)
- Upload image from gallery or camera — *hybrid* (on-device picker/camera, then upload to Firebase Storage)
- Caption + publish — *backend* (Firestore write)

### My Timeline (Tab 4)
- View own past posts + reactions — *backend* (Firestore query by uid)

### Profile (Tab 5)
- View/edit profile details — *backend* (Firestore update)
- Saved section — view saved posts — *backend* (Firestore saved-posts collection/array)

## 3. Out-of-Scope / Non-Goals (v1)

Explicitly **not** building in this MVP, to prevent scope creep during the 10-day window:

- Direct messaging / chat
- Stories or ephemeral content
- Video posts (image only for v1)
- Push notifications
- Comment replies/threading (flat comments only)
- Post editing after publish (delete only, if time allows — otherwise not even that)
- Multi-image carousel posts (single image per post)
- Hashtags or location tagging
- Admin/moderation tooling
- iOS build (Android/Google Play only, per brief)
- Offline-first sync / caching layer beyond default Firestore caching

## 4. Monetization Model

None. This is an internship learning project — no monetization, no gating, no ads.

## 5. Success Criteria for v1

- APK shared by **26 August**, with daily progress updates during the build window
- A new user can complete signup (with all required fields), see the interest picker, and land on an empty feed
- A user can follow another user and see that user's posts appear in their feed
- A user can create a post (image + caption) from gallery or camera and see it appear on their own timeline and in followers' feeds
- Like, comment, and save all function and persist across app restarts
- Search finds users by exact/partial username; Explore shows interest-matched suggestions
- Profile view/edit works, including the Saved section
- No crashes on the core happy-path flows above (edge cases like poor network handling are best-effort, not blocking)
