//
//  StorageManager.swift
//  One Stretch
//
//  Handles all data persistence using UserDefaults
//

import Foundation

class StorageManager {
    static let shared = StorageManager()
    
    private let userDefaults = UserDefaults.standard
    
    private enum Keys {
        static let userProgress = "userProgress"
        static let userSettings = "userSettings"
        static let completedDates = "completedDates"
    }
    
    private init() {}
    
    func saveUserProgress(_ progress: UserProgress) {
        if let encoded = try? JSONEncoder().encode(progress) {
            userDefaults.set(encoded, forKey: Keys.userProgress)
        }
        
        let dateStrings = progress.completedDates.map { ISO8601DateFormatter().string(from: $0) }
        userDefaults.set(dateStrings, forKey: Keys.completedDates)
    }
    
    func loadUserProgress() -> UserProgress {
        if let data = userDefaults.data(forKey: Keys.userProgress),
           let decoded = try? JSONDecoder().decode(UserProgress.self, from: data) {
            return decoded
        }
        
        var progress = UserProgress()
        
        if let dateStrings = userDefaults.array(forKey: Keys.completedDates) as? [String] {
            let formatter = ISO8601DateFormatter()
            progress.completedDates = Set(dateStrings.compactMap { formatter.date(from: $0) })
            progress.updateStreak()
        }
        
        return progress
    }
    
    func saveUserSettings(_ settings: UserSettings) {
        if let encoded = try? JSONEncoder().encode(settings) {
            userDefaults.set(encoded, forKey: Keys.userSettings)
        }
    }
    
    func loadUserSettings() -> UserSettings {
        if let data = userDefaults.data(forKey: Keys.userSettings),
           let decoded = try? JSONDecoder().decode(UserSettings.self, from: data) {
            return decoded
        }
        return UserSettings()
    }
    
    func clearAllData() {
        userDefaults.removeObject(forKey: Keys.userProgress)
        userDefaults.removeObject(forKey: Keys.userSettings)
        userDefaults.removeObject(forKey: Keys.completedDates)
    }
}