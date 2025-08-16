//
//  TimerManager.swift
//  One Stretch
//
//  Manages countdown timer for stretches
//

import Foundation
import SwiftUI
import Combine

@MainActor
class TimerManager: ObservableObject {
    @Published var timeRemaining: TimeInterval = 90
    @Published var isRunning = false
    @Published var isPaused = false
    @Published var progress: Double = 0
    @Published var currentCue: String?
    
    private var totalDuration: TimeInterval = 90
    private var timer: Timer?
    private var cues: [TimedCue] = []
    private var completion: (() -> Void)?
    private var lastCueIndex = -1
    
    var timeString: String {
        let minutes = Int(timeRemaining) / 60
        let seconds = Int(timeRemaining) % 60
        return String(format: "%d:%02d", minutes, seconds)
    }
    
    func startTimer(duration: TimeInterval, cues: [TimedCue], completion: @escaping () -> Void) {
        self.totalDuration = duration
        self.timeRemaining = duration
        self.cues = cues.sorted { $0.time < $1.time }
        self.completion = completion
        self.isRunning = true
        self.isPaused = false
        self.progress = 0
        self.lastCueIndex = -1
        self.currentCue = nil
        
        startCountdown()
    }
    
    private func startCountdown() {
        timer?.invalidate()
        
        timer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { _ in
            Task { @MainActor in
                self.updateTimer()
            }
        }
    }
    
    private func updateTimer() {
        guard isRunning && !isPaused else { return }
        
        timeRemaining -= 0.1
        progress = 1.0 - (timeRemaining / totalDuration)
        
        let elapsed = totalDuration - timeRemaining
        for (index, cue) in cues.enumerated() {
            if elapsed >= cue.time && index > lastCueIndex {
                currentCue = cue.message
                lastCueIndex = index
                
                DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                    if self.lastCueIndex == index {
                        self.currentCue = nil
                    }
                }
                break
            }
        }
        
        if timeRemaining <= 0 {
            complete()
        }
    }
    
    func togglePause() {
        isPaused.toggle()
        if isPaused {
            timer?.invalidate()
        } else {
            startCountdown()
        }
    }
    
    func reset() {
        timer?.invalidate()
        isRunning = false
        isPaused = false
        timeRemaining = totalDuration
        progress = 0
        currentCue = nil
        lastCueIndex = -1
    }
    
    private func complete() {
        timer?.invalidate()
        isRunning = false
        isPaused = false
        progress = 1.0
        completion?()
    }
    
    deinit {
        timer?.invalidate()
    }
}