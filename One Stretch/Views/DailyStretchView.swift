//
//  DailyStretchView.swift
//  One Stretch
//
//  Main screen showing today's stretch with timer
//

import SwiftUI

struct DailyStretchView: View {
    @StateObject private var stretchManager = StretchManager.shared
    @StateObject private var timerManager = TimerManager()
    @State private var showingCompletion = false
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    streakHeader
                    
                    if let stretch = stretchManager.currentStretch {
                        stretchContent(stretch)
                    } else {
                        Text("Loading stretch...")
                            .font(.headline)
                            .foregroundColor(.secondary)
                    }
                }
                .padding()
            }
            .navigationTitle("Today's Stretch")
            .navigationBarTitleDisplayMode(.large)
            .onAppear {
                stretchManager.checkTodayCompletion()
            }
            .sheet(isPresented: $showingCompletion) {
                CompletionView()
            }
        }
    }
    
    private var streakHeader: some View {
        VStack(spacing: 8) {
            Text(stretchManager.getStreakText())
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(stretchManager.userProgress.currentStreak > 0 ? .orange : .primary)
            
            if stretchManager.todayCompleted {
                Label("Completed today!", systemImage: "checkmark.circle.fill")
                    .font(.subheadline)
                    .foregroundColor(.green)
            }
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
    
    private func stretchContent(_ stretch: Stretch) -> some View {
        VStack(spacing: 20) {
            stretchAnimation(stretch)
            
            VStack(alignment: .leading, spacing: 12) {
                Text(stretch.name)
                    .font(.title)
                    .fontWeight(.bold)
                
                Text(stretch.description)
                    .font(.body)
                    .foregroundColor(.secondary)
                
                HStack {
                    ForEach(stretch.bodyParts, id: \.self) { part in
                        Text(part.rawValue)
                            .font(.caption)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(Color.blue.opacity(0.1))
                            .foregroundColor(.blue)
                            .cornerRadius(8)
                    }
                }
                
                Text("Week \(stretch.weekNumber) of 52")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            
            timerView(stretch)
            
            if !stretch.instructions.isEmpty {
                instructionsView(stretch)
            }
        }
    }
    
    private func stretchAnimation(_ stretch: Stretch) -> some View {
        ZStack {
            RoundedRectangle(cornerRadius: 20)
                .fill(LinearGradient(
                    colors: [Color.blue.opacity(0.1), Color.purple.opacity(0.1)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                ))
                .frame(height: 250)
            
            Image(systemName: "figure.flexibility")
                .font(.system(size: 120))
                .foregroundColor(.blue)
                .scaleEffect(timerManager.isRunning ? 1.1 : 1.0)
                .animation(.easeInOut(duration: 2).repeatForever(autoreverses: true), value: timerManager.isRunning)
        }
    }
    
    private func timerView(_ stretch: Stretch) -> some View {
        VStack(spacing: 16) {
            ZStack {
                Circle()
                    .stroke(Color.gray.opacity(0.3), lineWidth: 8)
                    .frame(width: 200, height: 200)
                
                Circle()
                    .trim(from: 0, to: timerManager.progress)
                    .stroke(
                        LinearGradient(
                            colors: [.blue, .purple],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ),
                        style: StrokeStyle(lineWidth: 8, lineCap: .round)
                    )
                    .frame(width: 200, height: 200)
                    .rotationEffect(.degrees(-90))
                    .animation(.linear, value: timerManager.progress)
                
                VStack(spacing: 8) {
                    Text(timerManager.timeString)
                        .font(.system(size: 48, weight: .medium, design: .rounded))
                        .monospacedDigit()
                    
                    if let currentCue = timerManager.currentCue {
                        Text(currentCue)
                            .font(.callout)
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                            .transition(.opacity)
                    }
                }
            }
            
            HStack(spacing: 20) {
                if !timerManager.isRunning && !timerManager.isPaused {
                    Button(action: startTimer) {
                        Label("Start", systemImage: "play.fill")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(width: 140, height: 50)
                            .background(stretchManager.todayCompleted ? Color.gray : Color.blue)
                            .cornerRadius(25)
                    }
                    .disabled(stretchManager.todayCompleted)
                } else {
                    Button(action: timerManager.togglePause) {
                        Label(timerManager.isPaused ? "Resume" : "Pause", systemImage: timerManager.isPaused ? "play.fill" : "pause.fill")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(width: 100, height: 50)
                            .background(Color.orange)
                            .cornerRadius(25)
                    }
                    
                    Button(action: timerManager.reset) {
                        Label("Reset", systemImage: "arrow.counterclockwise")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(width: 100, height: 50)
                            .background(Color.red)
                            .cornerRadius(25)
                    }
                }
            }
        }
    }
    
    private func instructionsView(_ stretch: Stretch) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Instructions")
                .font(.headline)
            
            ForEach(Array(stretch.instructions.enumerated()), id: \.offset) { index, instruction in
                HStack(alignment: .top, spacing: 12) {
                    Text("\(index + 1)")
                        .font(.caption)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .frame(width: 24, height: 24)
                        .background(Circle().fill(Color.blue))
                    
                    Text(instruction)
                        .font(.body)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
    
    private func startTimer() {
        if let stretch = stretchManager.currentStretch {
            timerManager.startTimer(duration: stretch.duration, cues: stretch.cues) {
                completeStretch()
            }
        }
    }
    
    private func completeStretch() {
        stretchManager.completeToday()
        showingCompletion = true
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            withAnimation {
                timerManager.reset()
            }
        }
    }
}