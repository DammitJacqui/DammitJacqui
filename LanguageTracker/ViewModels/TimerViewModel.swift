//
//  TimerViewModel.swift
//  LanguageTracker
//
//  Manages timer state for both Focus Timer and Activity Logger
//

import Foundation
import SwiftUI
import Combine

@Observable
class TimerViewModel {
    var isRunning: Bool = false
    var isPaused: Bool = false
    var elapsedSeconds: Int = 0
    var focusDuration: Int = 1500 // 25 minutes in seconds
    var breakDuration: Int = 300 // 5 minutes in seconds
    var isBreak: Bool = false
    var shouldBlockApps: Bool = false

    private var timer: Timer?
    private var startTime: Date?

    // Focus Timer specific
    func startFocusTimer(duration: Int, blockApps: Bool = false) {
        self.focusDuration = duration
        self.shouldBlockApps = blockApps
        self.elapsedSeconds = 0
        self.isBreak = false
        startTimer()

        if blockApps {
            // TODO: Integrate with Screen Time API
            // This requires Family Controls framework
        }
    }

    // Activity Logger specific
    func startActivityLogger() {
        self.elapsedSeconds = 0
        startTimer()
    }

    private func startTimer() {
        self.isRunning = true
        self.isPaused = false
        self.startTime = Date()

        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            guard let self = self else { return }
            self.elapsedSeconds += 1

            // Check if focus timer is complete
            if !self.isBreak && self.elapsedSeconds >= self.focusDuration {
                self.handleFocusTimerComplete()
            }
        }
    }

    func pauseTimer() {
        self.isPaused = true
        timer?.invalidate()
        timer = nil
    }

    func resumeTimer() {
        self.isPaused = false
        startTimer()
    }

    func stopTimer() -> Int {
        self.isRunning = false
        self.isPaused = false
        timer?.invalidate()
        timer = nil

        let seconds = elapsedSeconds
        self.elapsedSeconds = 0

        if shouldBlockApps {
            // TODO: Remove app blocking
        }

        return seconds
    }

    private func handleFocusTimerComplete() {
        // Play completion sound/haptic
        let generator = UINotificationFeedbackGenerator()
        generator.notificationOccurred(.success)

        // Start break timer
        self.isBreak = true
        self.elapsedSeconds = 0
    }

    var formattedTime: String {
        let hours = elapsedSeconds / 3600
        let minutes = (elapsedSeconds % 3600) / 60
        let seconds = elapsedSeconds % 60

        if hours > 0 {
            return String(format: "%02d:%02d:%02d", hours, minutes, seconds)
        } else {
            return String(format: "%02d:%02d", minutes, seconds)
        }
    }

    var progressPercentage: Double {
        guard focusDuration > 0 else { return 0 }
        return min(Double(elapsedSeconds) / Double(focusDuration), 1.0)
    }
}
