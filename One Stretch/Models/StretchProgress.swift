//
//  StretchProgress.swift
//  One Stretch
//
//  Data model for tracking user progress and streaks
//

import Foundation

struct StretchProgress: Codable {
    let date: Date
    let stretchId: UUID
    let completed: Bool
    let completionTime: Date?
    
    init(date: Date = Date(), stretchId: UUID, completed: Bool = false, completionTime: Date? = nil) {
        self.date = Calendar.current.startOfDay(for: date)
        self.stretchId = stretchId
        self.completed = completed
        self.completionTime = completionTime
    }
}

struct UserProgress: Codable {
    var completedDates: Set<Date>
    var currentStreak: Int
    var longestStreak: Int
    var totalDaysCompleted: Int
    var currentWeek: Int
    var startDate: Date
    var lastCompletedDate: Date?
    
    init() {
        self.completedDates = []
        self.currentStreak = 0
        self.longestStreak = 0
        self.totalDaysCompleted = 0
        self.currentWeek = 1
        self.startDate = Date()
        self.lastCompletedDate = nil
    }
    
    mutating func markCompleted(for date: Date = Date()) {
        let normalizedDate = Calendar.current.startOfDay(for: date)
        
        if !completedDates.contains(normalizedDate) {
            completedDates.insert(normalizedDate)
            totalDaysCompleted += 1
            lastCompletedDate = normalizedDate
            updateStreak()
        }
    }
    
    mutating func updateStreak() {
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date())
        
        var streak = 0
        var checkDate = today
        
        while completedDates.contains(checkDate) {
            streak += 1
            guard let previousDay = calendar.date(byAdding: .day, value: -1, to: checkDate) else { break }
            checkDate = previousDay
        }
        
        if streak == 0 && lastCompletedDate != nil {
            if let yesterday = calendar.date(byAdding: .day, value: -1, to: today),
               completedDates.contains(yesterday) {
                checkDate = yesterday
                while completedDates.contains(checkDate) {
                    streak += 1
                    guard let previousDay = calendar.date(byAdding: .day, value: -1, to: checkDate) else { break }
                    checkDate = previousDay
                }
            }
        }
        
        currentStreak = streak
        if streak > longestStreak {
            longestStreak = streak
        }
    }
    
    func hasCompletedToday() -> Bool {
        let today = Calendar.current.startOfDay(for: Date())
        return completedDates.contains(today)
    }
    
    func getCurrentWeekNumber() -> Int {
        let calendar = Calendar.current
        let weeksSinceStart = calendar.dateComponents([.weekOfYear], from: startDate, to: Date()).weekOfYear ?? 0
        return min(52, max(1, (weeksSinceStart % 52) + 1))
    }
}