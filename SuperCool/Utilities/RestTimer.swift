//
//  RestTimer.swift
//  SuperCool - Workout Tracker
//
//  Timer for rest periods between sets
//

import Foundation
import Combine
import AVFoundation

class RestTimer: ObservableObject {
    @Published var timeRemaining: Int = 0
    @Published var isRunning: Bool = false
    @Published var totalTime: Int = 60

    private var timer: Timer?
    private var audioPlayer: AVAudioPlayer?

    /// Start the timer with a specified duration
    func start(duration: Int) {
        totalTime = duration
        timeRemaining = duration
        isRunning = true

        timer?.invalidate()
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            self?.tick()
        }
    }

    /// Stop the timer
    func stop() {
        timer?.invalidate()
        timer = nil
        isRunning = false
        timeRemaining = 0
    }

    /// Pause the timer
    func pause() {
        timer?.invalidate()
        timer = nil
        isRunning = false
    }

    /// Resume the timer
    func resume() {
        guard !isRunning && timeRemaining > 0 else { return }
        isRunning = true

        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            self?.tick()
        }
    }

    /// Reset timer to initial value
    func reset() {
        stop()
        timeRemaining = totalTime
    }

    /// Add 15 seconds to current time
    func addTime(_ seconds: Int = 15) {
        timeRemaining += seconds
        totalTime += seconds
    }

    /// Remove 15 seconds from current time
    func removeTime(_ seconds: Int = 15) {
        timeRemaining = max(0, timeRemaining - seconds)
    }

    /// Timer tick - decrement time
    private func tick() {
        if timeRemaining > 0 {
            timeRemaining -= 1
        } else {
            // Timer finished
            stop()
            playCompletionSound()
        }
    }

    /// Format time as MM:SS
    var timeFormatted: String {
        let minutes = timeRemaining / 60
        let seconds = timeRemaining % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }

    /// Progress as a percentage (0.0 to 1.0)
    var progress: Double {
        guard totalTime > 0 else { return 0 }
        return Double(totalTime - timeRemaining) / Double(totalTime)
    }

    /// Play a sound when timer completes
    private func playCompletionSound() {
        // System sound for completion
        AudioServicesPlaySystemSound(1013) // Bell sound
    }

    deinit {
        timer?.invalidate()
    }
}
