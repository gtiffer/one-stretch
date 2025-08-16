//
//  StretchManager.swift
//  One Stretch
//
//  Main business logic manager for stretches and progress
//

import Foundation
import SwiftUI
import Combine

@MainActor
class StretchManager: ObservableObject {
    static let shared = StretchManager()
    
    @Published var currentStretch: Stretch?
    @Published var userProgress: UserProgress
    @Published var userSettings: UserSettings
    @Published var todayCompleted: Bool = false
    @Published var allStretches: [Stretch] = []
    
    private let storageManager = StorageManager.shared
    private var cancellables = Set<AnyCancellable>()
    
    private init() {
        self.userProgress = storageManager.loadUserProgress()
        self.userSettings = storageManager.loadUserSettings()
        self.allStretches = StretchLibrary.generateAllStretches()
        
        loadCurrentStretch()
        checkTodayCompletion()
        
        NotificationCenter.default.publisher(for: UIApplication.willEnterForegroundNotification)
            .sink { [weak self] _ in
                self?.checkForNewDay()
            }
            .store(in: &cancellables)
    }
    
    func loadCurrentStretch() {
        let currentWeek = userProgress.getCurrentWeekNumber()
        currentStretch = allStretches.first { $0.weekNumber == currentWeek }
        
        if currentStretch == nil && !allStretches.isEmpty {
            currentStretch = allStretches[0]
        }
    }
    
    func completeToday() {
        userProgress.markCompleted()
        todayCompleted = true
        storageManager.saveUserProgress(userProgress)
        
        let weeksSinceStart = Calendar.current.dateComponents([.weekOfYear], from: userProgress.startDate, to: Date()).weekOfYear ?? 0
        if weeksSinceStart > 0 && weeksSinceStart % 7 == 0 {
            advanceToNextWeek()
        }
    }
    
    func advanceToNextWeek() {
        userProgress.currentWeek = min(52, userProgress.currentWeek + 1)
        storageManager.saveUserProgress(userProgress)
        loadCurrentStretch()
    }
    
    func skipToWeek(_ weekNumber: Int) {
        guard userSettings.isPro else { return }
        userProgress.currentWeek = max(1, min(52, weekNumber))
        storageManager.saveUserProgress(userProgress)
        loadCurrentStretch()
    }
    
    func checkTodayCompletion() {
        todayCompleted = userProgress.hasCompletedToday()
    }
    
    func checkForNewDay() {
        let wasCompleted = todayCompleted
        checkTodayCompletion()
        
        if wasCompleted && !todayCompleted {
            userProgress.updateStreak()
            storageManager.saveUserProgress(userProgress)
        }
    }
    
    func updateSettings(_ settings: UserSettings) {
        userSettings = settings
        storageManager.saveUserSettings(settings)
    }
    
    func resetProgress() {
        userProgress = UserProgress()
        todayCompleted = false
        storageManager.saveUserProgress(userProgress)
        loadCurrentStretch()
    }
    
    func getStreakText() -> String {
        if userProgress.currentStreak == 0 {
            return "Start your streak today!"
        } else {
            return "🔥 \(userProgress.currentStreak) day streak!"
        }
    }
    
    func getCompletionDatesForMonth(_ date: Date) -> Set<Date> {
        let calendar = Calendar.current
        let components = calendar.dateComponents([.year, .month], from: date)
        
        return userProgress.completedDates.filter { completedDate in
            let dateComponents = calendar.dateComponents([.year, .month], from: completedDate)
            return dateComponents.year == components.year && dateComponents.month == components.month
        }
    }
}