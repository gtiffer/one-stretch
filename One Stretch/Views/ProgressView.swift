//
//  ProgressView.swift
//  One Stretch
//
//  Shows user progress with calendar heat map and statistics
//

import SwiftUI

struct ProgressView: View {
    @StateObject private var stretchManager = StretchManager.shared
    @State private var selectedMonth = Date()
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    statsSection
                    calendarSection
                    progressSection
                }
                .padding()
            }
            .navigationTitle("Progress")
            .navigationBarTitleDisplayMode(.large)
        }
    }
    
    private var statsSection: some View {
        VStack(spacing: 16) {
            HStack(spacing: 16) {
                StatCard(
                    title: "Current Streak",
                    value: "\(stretchManager.userProgress.currentStreak)",
                    icon: "flame.fill",
                    color: .orange
                )
                
                StatCard(
                    title: "Best Streak",
                    value: "\(stretchManager.userProgress.longestStreak)",
                    icon: "star.fill",
                    color: .yellow
                )
            }
            
            HStack(spacing: 16) {
                StatCard(
                    title: "Total Days",
                    value: "\(stretchManager.userProgress.totalDaysCompleted)",
                    icon: "calendar",
                    color: .blue
                )
                
                StatCard(
                    title: "Current Week",
                    value: "\(stretchManager.userProgress.currentWeek)/52",
                    icon: "chart.line.uptrend.xyaxis",
                    color: .green
                )
            }
        }
    }
    
    private var calendarSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Activity Calendar")
                .font(.headline)
            
            CalendarHeatMap(
                month: $selectedMonth,
                completedDates: stretchManager.userProgress.completedDates
            )
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
    
    private var progressSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Your Journey")
                .font(.headline)
            
            if let currentStretch = stretchManager.currentStretch {
                HStack {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("This Week's Focus")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                        
                        Text(currentStretch.name)
                            .font(.title3)
                            .fontWeight(.semibold)
                        
                        HStack {
                            ForEach(currentStretch.bodyParts, id: \.self) { part in
                                Text(part.rawValue)
                                    .font(.caption)
                                    .padding(.horizontal, 8)
                                    .padding(.vertical, 4)
                                    .background(Color.blue.opacity(0.1))
                                    .foregroundColor(.blue)
                                    .cornerRadius(8)
                            }
                        }
                    }
                    
                    Spacer()
                    
                    Image(systemName: "figure.flexibility")
                        .font(.system(size: 40))
                        .foregroundColor(.blue)
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(12)
            }
            
            let daysUntilNextWeek = 7 - (Calendar.current.component(.weekday, from: Date()) - 1)
            HStack {
                Image(systemName: "arrow.forward.circle.fill")
                    .foregroundColor(.purple)
                Text("\(daysUntilNextWeek) days until next stretch")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(Color(.systemGray6))
            .cornerRadius(12)
        }
    }
}

struct StatCard: View {
    let title: String
    let value: String
    let icon: String
    let color: Color
    
    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(color)
            
            Text(value)
                .font(.title)
                .fontWeight(.bold)
            
            Text(title)
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

struct CalendarHeatMap: View {
    @Binding var month: Date
    let completedDates: Set<Date>
    
    private let calendar = Calendar.current
    private let dateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMMM yyyy"
        return formatter
    }()
    
    var body: some View {
        VStack(spacing: 12) {
            HStack {
                Button(action: previousMonth) {
                    Image(systemName: "chevron.left")
                        .foregroundColor(.blue)
                }
                
                Spacer()
                
                Text(dateFormatter.string(from: month))
                    .font(.headline)
                
                Spacer()
                
                Button(action: nextMonth) {
                    Image(systemName: "chevron.right")
                        .foregroundColor(.blue)
                }
                .disabled(calendar.isDate(month, equalTo: Date(), toGranularity: .month))
            }
            
            let days = generateDaysInMonth()
            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 7), spacing: 8) {
                ForEach(["S", "M", "T", "W", "T", "F", "S"], id: \.self) { day in
                    Text(day)
                        .font(.caption)
                        .fontWeight(.bold)
                        .foregroundColor(.secondary)
                }
                
                ForEach(days, id: \.self) { date in
                    if let date = date {
                        DayCell(
                            date: date,
                            isCompleted: isDateCompleted(date),
                            isToday: calendar.isDateInToday(date)
                        )
                    } else {
                        Color.clear
                            .frame(height: 35)
                    }
                }
            }
        }
    }
    
    private func generateDaysInMonth() -> [Date?] {
        guard let monthRange = calendar.range(of: .day, in: .month, for: month),
              let firstOfMonth = calendar.date(from: calendar.dateComponents([.year, .month], from: month)) else {
            return []
        }
        
        let firstWeekday = calendar.component(.weekday, from: firstOfMonth) - 1
        var days: [Date?] = Array(repeating: nil, count: firstWeekday)
        
        for day in monthRange {
            if let date = calendar.date(byAdding: .day, value: day - 1, to: firstOfMonth) {
                days.append(date)
            }
        }
        
        while days.count % 7 != 0 {
            days.append(nil)
        }
        
        return days
    }
    
    private func isDateCompleted(_ date: Date) -> Bool {
        let normalizedDate = calendar.startOfDay(for: date)
        return completedDates.contains(normalizedDate)
    }
    
    private func previousMonth() {
        if let newMonth = calendar.date(byAdding: .month, value: -1, to: month) {
            month = newMonth
        }
    }
    
    private func nextMonth() {
        if let newMonth = calendar.date(byAdding: .month, value: 1, to: month) {
            if !calendar.isDate(newMonth, equalTo: Date(), toGranularity: .month) &&
               newMonth <= Date() {
                month = newMonth
            }
        }
    }
}

struct DayCell: View {
    let date: Date
    let isCompleted: Bool
    let isToday: Bool
    
    private let calendar = Calendar.current
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 8)
                .fill(backgroundColor)
                .frame(height: 35)
            
            if isToday {
                RoundedRectangle(cornerRadius: 8)
                    .stroke(Color.blue, lineWidth: 2)
                    .frame(height: 35)
            }
            
            Text("\(calendar.component(.day, from: date))")
                .font(.system(size: 14))
                .fontWeight(isToday ? .bold : .regular)
                .foregroundColor(textColor)
        }
    }
    
    private var backgroundColor: Color {
        if isCompleted {
            return Color.green.opacity(0.7)
        } else if date > Date() {
            return Color(.systemGray5)
        } else {
            return Color(.systemGray6)
        }
    }
    
    private var textColor: Color {
        if isCompleted {
            return .white
        } else if date > Date() {
            return .secondary
        } else {
            return .primary
        }
    }
}