//
//  UserSettings.swift
//  One Stretch
//
//  User preferences and settings
//

import Foundation

struct UserSettings: Codable {
    var notificationEnabled: Bool
    var notificationTime: Date
    var timerDuration: TimeInterval
    var hasCompletedOnboarding: Bool
    var isPro: Bool
    var preferredColorScheme: ColorSchemePreference
    
    init() {
        self.notificationEnabled = true
        self.notificationTime = Calendar.current.date(bySettingHour: 9, minute: 0, second: 0, of: Date()) ?? Date()
        self.timerDuration = 90
        self.hasCompletedOnboarding = false
        self.isPro = false
        self.preferredColorScheme = .system
    }
}

enum ColorSchemePreference: String, Codable, CaseIterable {
    case system = "System"
    case light = "Light"
    case dark = "Dark"
}