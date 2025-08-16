//
//  SettingsView.swift
//  One Stretch
//
//  Settings and preferences screen
//

import SwiftUI

struct SettingsView: View {
    @StateObject private var stretchManager = StretchManager.shared
    @State private var notificationTime = Date()
    @State private var notificationsEnabled = true
    @State private var showingResetAlert = false
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Notifications") {
                    Toggle("Daily Reminders", isOn: $notificationsEnabled)
                        .onChange(of: notificationsEnabled) { _, newValue in
                            updateNotificationSettings(enabled: newValue)
                        }
                    
                    if notificationsEnabled {
                        DatePicker(
                            "Reminder Time",
                            selection: $notificationTime,
                            displayedComponents: .hourAndMinute
                        )
                        .onChange(of: notificationTime) { _, newValue in
                            updateNotificationTime(newValue)
                        }
                    }
                }
                
                Section("Premium") {
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("One Stretch Pro")
                                .font(.headline)
                            Text("Unlock all stretches & features")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        
                        Spacer()
                        
                        if stretchManager.userSettings.isPro {
                            Text("Active")
                                .font(.caption)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 6)
                                .background(Color.green.opacity(0.2))
                                .foregroundColor(.green)
                                .cornerRadius(8)
                        } else {
                            Button("Upgrade") {
                                
                            }
                            .font(.caption)
                            .buttonStyle(.borderedProminent)
                        }
                    }
                }
                
                Section("Data") {
                    Button(role: .destructive) {
                        showingResetAlert = true
                    } label: {
                        Label("Reset All Progress", systemImage: "arrow.counterclockwise")
                    }
                }
                
                Section("About") {
                    HStack {
                        Text("Version")
                        Spacer()
                        Text("1.0.0")
                            .foregroundColor(.secondary)
                    }
                    
                    Link(destination: URL(string: "https://example.com/privacy")!) {
                        HStack {
                            Text("Privacy Policy")
                            Spacer()
                            Image(systemName: "arrow.up.right.square")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                    
                    Link(destination: URL(string: "https://example.com/terms")!) {
                        HStack {
                            Text("Terms of Service")
                            Spacer()
                            Image(systemName: "arrow.up.right.square")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                }
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.large)
            .alert("Reset Progress?", isPresented: $showingResetAlert) {
                Button("Cancel", role: .cancel) { }
                Button("Reset", role: .destructive) {
                    stretchManager.resetProgress()
                }
            } message: {
                Text("This will delete all your progress and streak data. This action cannot be undone.")
            }
            .onAppear {
                notificationsEnabled = stretchManager.userSettings.notificationEnabled
                notificationTime = stretchManager.userSettings.notificationTime
            }
        }
    }
    
    private func updateNotificationSettings(enabled: Bool) {
        var settings = stretchManager.userSettings
        settings.notificationEnabled = enabled
        stretchManager.updateSettings(settings)
    }
    
    private func updateNotificationTime(_ time: Date) {
        var settings = stretchManager.userSettings
        settings.notificationTime = time
        stretchManager.updateSettings(settings)
    }
}