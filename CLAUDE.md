# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a SwiftUI application for iOS/macOS called "One Stretch". It's an Xcode project using Swift and SwiftUI framework.

## Build and Test Commands

### Building
```bash
# Build for debug
xcodebuild -scheme "One Stretch" -configuration Debug build

# Build for release
xcodebuild -scheme "One Stretch" -configuration Release build

# Clean build
xcodebuild -scheme "One Stretch" clean
```

### Testing
```bash
# Run all tests
xcodebuild -scheme "One Stretch" test

# Run specific test target
xcodebuild -scheme "One Stretch" -only-testing:One_StretchTests test
xcodebuild -scheme "One Stretch" -only-testing:One_StretchUITests test
```

### Running in Simulator
```bash
# List available simulators
xcrun simctl list devices

# Build and run on specific simulator (replace device ID)
xcodebuild -scheme "One Stretch" -destination 'platform=iOS Simulator,name=iPhone 16' build
```

## Architecture

### Core Structure
- **One_StretchApp.swift**: The main app entry point using SwiftUI's @main attribute. Defines the WindowGroup scene.
- **ContentView.swift**: Main tab navigation controller with three tabs: Today, Progress, and Settings.

### Data Layer
- **Models/**
  - `Stretch.swift`: Core stretch model with body parts, difficulty levels, and timed cues
  - `StretchProgress.swift`: User progress tracking with streak calculation logic
  - `UserSettings.swift`: User preferences and app settings
  - `StretchLibrary.swift`: Contains all 52 weekly stretches with progressions

### Business Logic
- **ViewModels/**
  - `StretchManager.swift`: Main singleton managing stretches, progress, and settings
  - `StorageManager.swift`: Handles UserDefaults persistence
  - `TimerManager.swift`: Countdown timer with cue system for stretches

### Views
- **Views/**
  - `DailyStretchView.swift`: Main stretch screen with timer and animations
  - `ProgressView.swift`: Calendar heat map and statistics
  - `SettingsView.swift`: User preferences and app settings
  - `CompletionView.swift`: Celebration screen after completing daily stretch

### Key Design Patterns
- MVVM architecture with ObservableObject view models
- Singleton pattern for StretchManager and StorageManager
- UserDefaults for data persistence (structured for easy Core Data migration)
- Weekly progression system (52 stretches, one per week)
- Streak tracking with automatic daily reset

### Testing
- Uses Swift's modern Testing framework (import Testing)
- Unit tests in `One StretchTests/`
- UI tests in `One StretchUITests/`

## TODO - Features to Complete Full Vision

### High Priority
- [ ] **Push Notifications**: Implement daily reminders using UserNotifications framework
  - Request permission during onboarding
  - Schedule daily notification at user-selected time (default 9am)
  - Notification text: "Time for your daily stretch! Keep your X-day streak alive 🔥"
  - Update notification when user changes time in settings

- [ ] **Onboarding Flow**: Create 3-screen introduction
  - Screen 1: "One stretch per week" concept explanation
  - Screen 2: "Build a daily habit" with streak explanation  
  - Screen 3: "Track your progress" showing heat map preview
  - Set up notification permissions
  - Mark hasCompletedOnboarding in UserSettings

- [ ] **Stretch Animations**: Replace placeholder with actual animations
  - Option 1: Integrate Lottie for smooth animations
  - Option 2: Create custom Core Animation sequences
  - Show looping animation of current stretch
  - Ensure animations are clear and easy to follow

### Medium Priority
- [ ] **StoreKit Integration**: Add Pro subscription ($2.99/month)
  - Set up StoreKit configuration
  - Add subscription management in SettingsView
  - Pro features to unlock:
    - Browse all 52 stretches in library view
    - Skip week option
    - Multiple timer durations (60, 90, 120 seconds)
    - Detailed written instructions
    - Filter by body part

- [ ] **Library Screen (Pro Only)**: Browse all stretches
  - Grid view of all 52 stretches
  - Lock icons for future weeks (unless Pro)
  - Preview animations and descriptions
  - Filter by body part
  - Search functionality

- [ ] **Dark Mode Support**: Full dark mode implementation
  - Respect system settings
  - Add toggle in settings for manual control
  - Ensure all colors work in both modes
  - Test calendar heat map in dark mode

### Low Priority
- [ ] **Haptic Feedback**: Add tactile responses
  - Timer start/stop
  - Streak milestone celebrations
  - Completing daily stretch
  - Tab switches

- [ ] **Improved Animations**:
  - Smooth transitions between screens
  - Celebration animations for streak milestones (7, 30, 100 days)
  - Subtle breathing animation during stretches
  - Progress ring animation improvements

- [ ] **Enhanced Progress Tracking**:
  - Weekly completion rate
  - Monthly statistics
  - Export progress data
  - Share streak achievements

- [ ] **Apple Watch Companion App** (Future):
  - Timer on watch
  - Quick complete from watch
  - Complication showing streak

## Current State
- ✅ Core MVP completed with daily stretch, timer, streak tracking, and calendar
- ✅ 52-week progression system implemented
- ✅ Basic settings and navigation in place
- ⏳ Ready for notification system and onboarding flow