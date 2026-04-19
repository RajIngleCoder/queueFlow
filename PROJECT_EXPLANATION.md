# QueueFlow: Flutter Prototype Architectural Breakdown

This document provides a comprehensive architectural and functional overview of the **QueueFlow** Flutter application. It is tailored for developers or AI agents (like Claude) to understand how the project creates a high-fidelity experience using a **frontend-only simulation** approach.

---

## 🏗 Core Philosophy: "The Local Simulation"
The primary goal of this prototype was to deliver a "production-feel" real-time experience without requiring a backend (Spring Boot/MySQL) or a live database. 

### ⚙️ How it works:
Instead of API calls, the app uses a central **`AppState`** service that mimics a server in memory.
- **Source of Truth**: All screens subscribe to a single `AppState` instance.
- **Auto-Progression**: A `Timer.periodic` triggers every 150 seconds (2.5m) to "serve" the person at the front of the queue, shifting everyone else (including the user, Raj) forward automatically.
- **Reactive Updates**: We use `ListenableBuilder` to ensure UI components react instantly to state changes.

---

## 📂 Project Structure & Responsibilities

### `lib/core/`
- **`theme.dart`**: Implements the Material 3 design system, focusing on gradients, glassmorphism, and modern typography.
- **`responsive.dart`**: Contains the `ResponsiveWrapper`, which constraints the UI to a **393x852** (iPhone 14) viewport, ensuring the app looks fixed and professional on any device or browser size.

### `lib/services/`
- **`app_state.dart`**: **The "Brain" of the application.**
  - **In-Memory Records**: Stores lists of customers, stalls, and history.
  - **Auth Logic**: Handles simple credential validation for two roles.
  - **Queue Logic**: Manages `serveNext()`, which shifts customer positions.
  - **Simulation**: Hosts the background timer that moves the queue in real-time.

### `lib/screens/` (Consumer Flow)
- **`onboarding_screen.dart`**: Premium entry point with landing animations.
- **`login_screen.dart`**: Simple validation for the "Raj" account.
- **`home_screen.dart`**: Displays nearby stalls and a **Live Ticket Card** that updates as Raj moves forward in line.
- **`queue_status_screen.dart`**: Features the **Position Ring** (#9 → #8) and wait-time estimations.

### `lib/screens/owner/` (Terminal Flow)
- **`owner_dashboard_screen.dart`**: Allows stall owners to see the live queue and manually click "Serve Next."
- **`owner_history_screen.dart`**: Tracks all customers served in the current session.
- **`owner_settings_screen.dart`**: Controls operational toggles (Stall Status: Open/Closed).

### `lib/widgets/`
- **`custom_button.dart`**: Polymorphic button component with custom scale-down animations for touch feedback.
- **`stall_card.dart`**: Dynamic list component for stall status and wait-counts.

---

## 🛠 Strategic Technical Implementation

### 1. Zero-Loading Persistence
Since the app uses a singleton `AppState`, progress is never lost while the app is running. Transitions between the Home screen and Status screen are instant because they both read the same local state.

### 2. The "Live" Simulation Logic
- **Pre-set Scenario**: Upon launch, we assume Raj is at **Position #9**. 
- **Auto-Increment**: If you leave the app open, the timer will push Raj forward.
- **Owner-Interaction**: If you log in as the **Owner** in a separate browser tab and serve people, the **User's screen** in the first tab will update immediately because of the shared simulation logic.

### 3. Backend-Ready Design
Every part of the code is structured to be "Network-Ready." To transition to production:
- Replace local `List` manipulation with `http.get` / `http.post`.
- Replace the `Timer` with `WebSocket` listener (`Socket.io` or `SignalR`).
- The UI layer would require **zero changes**.

---

## 🔑 Prototype Credentials
The code validates the following hardcoded pairs:

- **Consumer Account**: `raj` / `raj123`
- **Stall Owner Account**: `techhub` / `owner123`
