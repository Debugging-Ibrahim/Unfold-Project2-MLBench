# Unfold — Project Roadmap & Git Workflow Guide

> **Target Submission Date:** August 26, 2026  
> **Remaining Time:** 6 Days (August 21 – August 26)  
> **Project Goal:** Complete Flutter + Firebase Social Feed App MVP with daily GitHub commits and feature-branch Git workflow.

---

## 1. Where You Stand Right Now (Current Status Audit)

As of **August 20, 2026**, the project has a fully functional, high-fidelity UI foundation adhering to the Unfold design system (`UColors`, `UTextTheme`, `UDeviceUtils`, `rules.md`).

### ✅ Completed UI Features & Components
1. **Design System & Foundation:**
   - Color palette (`Bright Sun #FCDB32`, `Big Stone #141D38`, `Midnight #0B1024`, `Blue Slate #222D49`).
   - Custom fonts (`Boldonse`, `Krisha`, `Manrope`, `Caveat`).
   - Reusable utilities (`ULocalStorage`, `USnackbars`, `UDeviceUtils`, `UImages`, `UTexts`).
2. **Onboarding:**
   - Multi-slide intro carousel, orbit hero, animated collage, and first-launch local state persistence.
3. **Authentication Screens (UI):**
   - Sign In screen (Email/Password & Google button).
   - Sign Up profile screen (Username, First/Last Name, Gender, DOB timeline picker).
   - Sign Up interests screen (5-interest selectable grid logic).
4. **Feed & Post Flow (UI + Local Storage):**
   - Main Feed stream layout, reusable `UPostCard` (Likes, Comments, Saves UI).
   - Multi-user Instagram-style story viewer (`UStoryViewModal`) with vertical drag-to-dismiss gesture.
   - New post composer (`UNewPostScreen`) with device gallery picker (`image_picker`) and `ULocalStorage` persistence.
   - Pull-to-refresh (`RefreshIndicator`) across all tabs.
5. **Explore / Search (UI):**
   - Search bar UI, category filter pills, masonry grid view.
6. **Timeline & Profile (UI):**
   - Personal timeline event feed, summary stat cards.
   - Bento grid profile layout, bio, follower count, saved posts tab.
7. **Navigation:**
   - Floating glassmorphic bottom navigation bar switching tabs seamlessly.

### ⚠️ Pending Work
1. **Unpushed UI Code:** Local changes are currently on branch `UI_design` and need to be committed, pushed, and merged into `development`.
2. **Firebase Backend Integration:** Linking live data services (Firebase Auth, Firestore, Firebase Storage) to replace local demo state.

---

## 2. Git Workflow Protocol & How to Push

Per your Project Manager's requirements, you must strictly follow this branching strategy:

```
                  ┌────────────────────────────────────────┐
                  │  feature/auth, feature/post, etc.      │
                  └──────────────────┬─────────────────────┘
                                     │ (Complete & Test)
                                     ▼
┌────────┐     Merge      ┌────────────────────┐     Merge      ┌────────┐
│  main  │ ◄───────────── │    development     │ ◄───────────── │feature/│
└────────┘   (Final Release) └────────────────────┘  (Feature Done) └────────┘
```

### Protocol Rules:
1. **Never work directly on `main`.**
2. **`development`** is your integration branch where completed features live.
3. **Feature branches** (e.g., `feature_auth`, `feature_post`, `feature_feed`, `feature_explore`, `feature_profile`) are created off `development`.
4. **Push code daily** to GitHub on your feature branch.
5. **Merge to `development`** once a feature is finished and verified, then **delete the feature branch**.
6. **Merge `development` into `main`** on August 26 for final submission.

---

### 💡 Step-by-Step Lifecycle for Every New Feature

Follow these exact terminal steps whenever you start, develop, and complete a new feature branch:

#### Step 1: Start a New Feature Branch
Always branch off the latest `development` branch:
```bash
# 1. Switch to development branch
git checkout development

# 2. Pull latest updates from GitHub
git pull origin development

# 3. Create and switch to your new feature branch
git checkout -b feature_auth  # Replace with feature_post, feature_feed, etc.
```

#### Step 2: Work & Save Daily Progress
As you code throughout the day, commit and push your work to GitHub on your feature branch:
```bash
# 1. Stage changes
git add .

# 2. Commit with descriptive message
git commit -m "feat(auth): add Firebase Auth service and login logic"

# 3. Push feature branch to GitHub (daily update)
git push -u origin feature_auth
```

#### Step 3: Complete & Merge Feature into `development`
When the feature is tested and 100% complete, merge it into `development` and clean up:
```bash
# 1. Switch back to development
git checkout development

# 2. Merge your completed feature branch
git merge feature_auth

# 3. Push updated development branch to GitHub
git push origin development

# 4. Delete the local feature branch
git branch -d feature_auth

# 5. Delete remote feature branch from GitHub (optional)
git push origin --delete feature_auth
```

---

## 3. Immediate Action: Push Unpushed UI Code (Today - Aug 20)

Before starting backend feature branches, synchronize your local UI work to GitHub:

### Step-by-Step Commands:

```bash
# 1. Check current status
git status

# 2. Stage all modified and new UI files
git add .

# 3. Commit your UI design work
git commit -m "feat: complete UI design system, onboarding, auth screens, story modal, and new post flow"

# 4. Push branch UI_design to GitHub
git push -u origin UI_design

# 5. Switch to development branch (create if not existing)
git checkout development || git checkout -b development

# 6. Merge UI_design into development
git merge UI_design

# 7. Push updated development branch to GitHub
git push -u origin development

# 8. Clean up local UI_design branch (optional)
git branch -d UI_design
```

---

## 4. 6-Day Feature Breakdown & Roadmap (Aug 21 – Aug 26)

```
┌─────────────────────────────────────────────────────────────────────────────┐
│ AUG 21: Feature 1 - Firebase Auth & User Profile Document (feature/auth)   │
├─────────────────────────────────────────────────────────────────────────────┤
│ AUG 22: Feature 2 - Image Upload & Post Backend (feature/post)              │
├─────────────────────────────────────────────────────────────────────────────┤
│ AUG 23: Feature 3 - Following System & Feed Query (feature/feed)            │
├─────────────────────────────────────────────────────────────────────────────┤
│ AUG 24: Feature 4 - Username Search & Interest Explore (feature/explore)   │
├─────────────────────────────────────────────────────────────────────────────┤
│ AUG 25: Feature 5 - User Timelines, Profile Edit & Saved (feature/profile)  │
├─────────────────────────────────────────────────────────────────────────────┤
│ AUG 26: Feature 6 - Final QA, Release APK Build & Main Merge (main)        │
└─────────────────────────────────────────────────────────────────────────────┘
```

---

### 📅 Day 1 (August 21) — Feature: Firebase Authentication & User Profiles

**Branch Name:** `feature/auth`

#### Technical Tasks:
1. Initialize Firebase (`Firebase.initializeApp()`) in `main.dart`.
2. Connect `FirebaseAuthService`:
   - Signup with Email & Password.
   - Login with Email & Password.
   - Google Sign-In integration (`google_sign_in`).
   - Password reset email trigger (`sendPasswordResetEmail`).
3. Firestore User Document Creation (`users/{uid}`):
   - Store `uid`, `username`, `firstName`, `lastName`, `fullName`, `gender`, `dob`, `address`, `bio`, `profilePicUrl`, `interests` (array of strings), `createdAt`.
4. Username Uniqueness Validation:
   - Perform Firestore query `users.where('username', '==', inputUsername)` before allowing registration.

#### Git Commands (End of Day 1):
```bash
git checkout development
git checkout -b feature/auth

# ... do daily work & testing ...

git add .
git commit -m "feat(auth): integrate Firebase Auth, Google Sign-In, and Firestore user doc with username uniqueness check"
git push -u origin feature/auth

# Merge to development when feature is complete:
git checkout development
git merge feature/auth
git push origin development
git branch -d feature/auth
```

---

### 📅 Day 2 (August 22) — Feature: Post Upload & Cloud Storage

**Branch Name:** `feature/post`

#### Technical Tasks:
1. Connect `image_picker` for Camera capture and Gallery selection in `UNewPostScreen`.
2. Upload image file to Firebase Storage:
   - Path: `/posts/{uid}/{timestamp}.jpg`.
   - Retrieve public download URL (`downloadUrl`).
3. Create Post Document in Firestore (`posts/{postId}`):
   - Fields: `id`, `authorId`, `authorName`, `authorHandle`, `authorAvatar`, `imageUrl`, `caption`, `createdAt` (Timestamp), `likesCount` (0), `commentsCount` (0), `likedBy` ([]), `savedBy` ([]).
4. Update user's post count in `users/{uid}` doc.

#### Git Commands (End of Day 2):
```bash
git checkout development
git checkout -b feature/post

# ... do daily work & testing ...

git add .
git commit -m "feat(post): add camera/gallery upload to Firebase Storage and Firestore post document creation"
git push -u origin feature/post

# Merge to development when feature is complete:
git checkout development
git merge feature/post
git push origin development
git branch -d feature/post
```

---

### 📅 Day 3 (August 23) — Feature: Following System & Personalized Feed

**Branch Name:** `feature/feed`

#### Technical Tasks:
1. Firestore Following System:
   - Maintain `users/{uid}/following` array or subcollection of followed user IDs.
2. Personalized Feed Query:
   - Query Firestore `posts` collection where `authorId` is in `currentUser.following` (plus own posts).
   - Order by `createdAt` descending.
3. Realtime Social Interactions:
   - **Like / Unlike:** Atomic update of `posts/{postId}.likedBy` array (`FieldValue.arrayUnion` / `arrayRemove`) and `likesCount`.
   - **Save / Unsave:** Update `currentUser.savedPosts` array in Firestore.
   - **Comments:** Add flat comment subcollection `posts/{postId}/comments/{commentId}` and build comment modal sheet.

#### Git Commands (End of Day 3):
```bash
git checkout development
git checkout -b feature/feed

# ... do daily work & testing ...

git add .
git commit -m "feat(feed): implement Firestore following feed query, realtime likes, comments, and saves"
git push -u origin feature/feed

# Merge to development when feature is complete:
git checkout development
git merge feature/feed
git push origin development
git branch -d feature/feed
```

---

### 📅 Day 4 (August 24) — Feature: Username Search & Interest-Based Explore

**Branch Name:** `feature/explore`

#### Technical Tasks:
1. Username Search Engine:
   - Query Firestore `users` collection matching username substring / prefix (`where('username', '>=', query)`).
2. Interest-Based Recommendation System:
   - Default view: Fetch users matching current user's interests array using `users.where('interests', 'array-contains-any', currentUser.interests)`.
3. User Timeline Navigation:
   - Tapping any user search result or profile avatar opens that user's timeline screen with a dynamic **Follow / Unfollow** button.

#### Git Commands (End of Day 4):
```bash
git checkout development
git checkout -b feature/explore

# ... do daily work & testing ...

git add .
git commit -m "feat(explore): implement username search engine, interest-matching suggestions, and user profile navigation"
git push -u origin feature/explore

# Merge to development when feature is complete:
git checkout development
git merge feature/explore
git push origin development
git branch -d feature/explore
```

---

### 📅 Day 5 (August 25) — Feature: User Timeline, Profile Edit & Saved Section

**Branch Name:** `feature/profile`

#### Technical Tasks:
1. My Timeline Stream:
   - Query Firestore `posts` where `authorId == currentUser.uid` ordered by date.
2. Edit Profile Flow:
   - Edit name, bio, address, interests.
   - Upload new profile picture to Firebase Storage `/profiles/{uid}.jpg` and update Firestore user document.
3. Saved Posts Section:
   - Fetch post documents matching IDs stored in `currentUser.savedPosts` array.

#### Git Commands (End of Day 5):
```bash
git checkout development
git checkout -b feature/profile

# ... do daily work & testing ...

git add .
git commit -m "feat(profile): complete My Timeline post query, profile editing with avatar upload, and saved posts section"
git push -u origin feature/profile

# Merge to development when feature is complete:
git checkout development
git merge feature/profile
git push origin development
git branch -d feature/profile
```

---

### 📅 Day 6 (August 26) — Final QA, Release APK Build & Main Branch Submission

**Branch Name:** `main`

#### Technical Tasks:
1. Perform full end-to-end happy path testing on a physical Android device:
   - Onboarding $\rightarrow$ Signup $\rightarrow$ Interest Selection $\rightarrow$ Feed $\rightarrow$ Create Post $\rightarrow$ Search $\rightarrow$ Follow User $\rightarrow$ Profile Edit.
2. Ensure memory settings in `android/gradle.properties` are set for R8 release compilation:
   ```properties
   org.gradle.jvmargs=-Xmx4096m -XX:MaxMetaspaceSize=1024m
   kotlin.incremental=false
   kotlin.compiler.execution.strategy=in-process
   ```
3. Build Release APK:
   ```bash
   flutter build apk --release
   ```
4. Merge `development` into `main` & Tag Submission:

```bash
# Switch to main branch
git checkout main

# Merge development into main
git merge development

# Tag final v1.0 MVP release
git tag -a v1.0.0-mvp -m "Unfold Social Feed App v1.0.0 Final MVP Submission"

# Push main branch and tags to GitHub
git push origin main --tags
```

---

## 5. Daily Update Template (Send to PM Every Evening)

Copy and fill this daily message to send to your project manager:

```markdown
📢 **Daily Update — Unfold Social Feed App**
📅 **Date:** [Date]
📌 **Feature Branch:** `feature/[feature-name]`

✅ **Accomplished Today:**
- Implemented [Feature Details]
- Built [UI/Backend components]
- Tested on Android physical device

🔄 **Git Status:** Pushed commits to `origin/feature/[feature-name]`

🎯 **Plan for Tomorrow:**
- Work on `feature/[next-feature]`

⚠️ **Blockers / Help Needed:**
- None / [State if stuck anywhere]
```

---

## 6. Summary: Where You Stand Right Now

| Dimension | Status | Notes |
|---|---|---|
| **UI Design & Layouts** | 🟢 **95% Complete** | Beautiful, dark, expressive UI across all screens adhering to `UColors` & `UTextTheme`. |
| **Local Post & Story Flow** | 🟢 **90% Complete** | Gallery photo picker, multi-user Instagram stories, and `ULocalStorage` working. |
| **Git Workflow Sync** | 🟡 **Needs Action** | Unpushed UI code on `UI_design` branch needs to be committed & merged to `development`. |
| **Firebase Backend Services** | 🔴 **0% (Next Up)** | Auth, Firestore user docs, post uploads, following feed, and search queries starting Aug 21. |
| **Time Remaining** | ⏳ **6 Days** | Ample time to complete backend features if following the 1-feature-per-day roadmap above. |
