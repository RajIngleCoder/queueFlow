# QueueFlow Project Overview & Jira Task Guide

This document provides a comprehensive summary of the current **QueueFlow** implementation. It is designed to be shared with LLMs (like ChatGPT) to facilitate the generation of structured Jira tasks for full-scale development.

## 📱 Project Description
QueueFlow is a real-time queueing management system designed to eliminate physical waiting lines. It provides separate interfaces for **Consumers** (to join and track queues) and **Stall Owners** (to manage and serve customers).

---

## 🛠 Tech Stack
- **Framework**: Flutter (Latest Stable)
- **UI Architecture**: Custom Responsive Wrapper (Fixed Mobile Viewport: 393x852)
- **State Management**: `ChangeNotifier` (Shared Single Source of Truth)
- **Data Layer**: Frontend Simulation (In-memory storage with `AppState` service)

---

## 🏗 Current Implementation Details

### 1. Core State & Simulation (`AppState`)
The app currently runs on a high-fidelity frontend simulation.
- **Shared Singleton**: Both User and Owner flows talk to the same `AppState` object.
- **Auto-Progression**: A background `Timer` serves the front-of-line every 2.5 minutes automatically.
- **Dynamic Calculation**: Estimated wait times and "users ahead" counts are calculated live based on position.

### 2. Consumer Flow (Raj Sharma - `raj/raj123`)
- **Onboarding**: Animated entry point.
- **Home Screen**: 
  - Scan QR CTA.
  - "My Queue" active ticket card (updates live).
  - List of nearby stalls with live status (Open/Busy).
- **Queue Status**: 
  - Dynamic "Position Ring" (#9 → #8 → ...).
  - Progress bar tracking movement toward the front.
  - Notification alert settings.

### 3. Owner Flow (Tech Hub - `techhub/owner123`)
- **Dashboard**:
  - Highlights currently serving position.
  - Live list of waiting customers (sorted by position).
  - "Serve Next" manual trigger for instant queue movement.
- **History**:
  - Log of all served tickets during the current session.
- **Settings**:
  - **Status Toggle**: Switch between `ACCEPTING` and `CLOSED`.
  - **Wait Time Adj**: Update wait-time-per-person metrics.

---

## 📝 Guide for Jira Task Generation
*When inputting this into ChatGPT, use the following prompt structure:*

> "Based on the provided QueueFlow project summary, generate a set of Epic-level and Story-level Jira tasks to transition this app from a **Frontend Simulation** to a **Production-Ready System**. 
> 
> Please include:
> 1. **Epic: Backend Integration** (Replacing `AppState` with a real Spring Boot/MySQL API).
> 2. **Epic: Authentication Layer** (Switching to Firebase Auth or JWT).
> 3. **Epic: Real-time Comms** (Transitioning from Timer/Polling to WebSockets or FCM).
> 4. **Epic: UI/UX Scalability** (Handling 100+ stalls/users).
> 
> For each story, provide: Title, Description, Acceptance Criteria, and Technical Notes."

---

## 📂 Key Files Mapping
- **State Logic**: `lib/services/app_state.dart`
- **User Screens**: `lib/screens/home_screen.dart`, `lib/screens/queue_status_screen.dart`
- **Owner Screens**: `lib/screens/owner/owner_dashboard_screen.dart`, `lib/screens/owner/owner_history_screen.dart`
- **Navigation**: `lib/widgets/bottom_nav.dart`, `lib/widgets/owner_bottom_nav.dart`
- **Entry Point**: `lib/main.dart`
