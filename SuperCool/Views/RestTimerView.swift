//
//  RestTimerView.swift
//  SuperCool - Workout Tracker
//
//  Rest timer for tracking time between sets
//

import SwiftUI

struct RestTimerView: View {
    @Environment(\.dismiss) private var dismiss
    @StateObject private var timer = RestTimer()

    @State private var selectedDuration: Int = 60
    let durations = [30, 45, 60, 90, 120, 180]

    var body: some View {
        NavigationView {
            VStack(spacing: 30) {
                Spacer()

                // Timer Display
                ZStack {
                    Circle()
                        .stroke(Color.gray.opacity(0.2), lineWidth: 15)
                        .frame(width: 250, height: 250)

                    Circle()
                        .trim(from: 0, to: timer.progress)
                        .stroke(
                            timer.isRunning ? Color.blue : Color.green,
                            style: StrokeStyle(lineWidth: 15, lineCap: .round)
                        )
                        .frame(width: 250, height: 250)
                        .rotationEffect(.degrees(-90))
                        .animation(.linear, value: timer.progress)

                    VStack(spacing: 8) {
                        Text(timer.timeFormatted)
                            .font(.system(size: 60, weight: .bold, design: .rounded))
                            .monospacedDigit()

                        if !timer.isRunning && timer.timeRemaining == 0 && timer.totalTime > 0 {
                            Text("Complete!")
                                .font(.headline)
                                .foregroundColor(.green)
                        } else if timer.isRunning {
                            Text("Rest Time")
                                .font(.headline)
                                .foregroundColor(.secondary)
                        }
                    }
                }

                // Duration Selector (when timer is stopped)
                if !timer.isRunning && timer.timeRemaining == 0 {
                    VStack(spacing: 12) {
                        Text("Select Duration")
                            .font(.headline)

                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 12) {
                                ForEach(durations, id: \.self) { duration in
                                    DurationButton(
                                        duration: duration,
                                        isSelected: selectedDuration == duration,
                                        action: { selectedDuration = duration }
                                    )
                                }
                            }
                            .padding(.horizontal)
                        }
                    }
                }

                // Time Adjustment Buttons (when timer is running or paused)
                if timer.isRunning || (timer.timeRemaining > 0 && timer.timeRemaining < timer.totalTime) {
                    HStack(spacing: 20) {
                        Button(action: { timer.removeTime(15) }) {
                            Label("-15s", systemImage: "minus.circle.fill")
                                .font(.headline)
                        }
                        .buttonStyle(.bordered)

                        Button(action: { timer.addTime(15) }) {
                            Label("+15s", systemImage: "plus.circle.fill")
                                .font(.headline)
                        }
                        .buttonStyle(.bordered)
                    }
                }

                // Control Buttons
                HStack(spacing: 20) {
                    if timer.isRunning {
                        Button(action: { timer.pause() }) {
                            Label("Pause", systemImage: "pause.circle.fill")
                                .font(.title3)
                                .frame(width: 120)
                        }
                        .buttonStyle(.borderedProminent)
                    } else if timer.timeRemaining > 0 {
                        Button(action: { timer.resume() }) {
                            Label("Resume", systemImage: "play.circle.fill")
                                .font(.title3)
                                .frame(width: 120)
                        }
                        .buttonStyle(.borderedProminent)

                        Button(action: { timer.reset() }) {
                            Label("Reset", systemImage: "arrow.counterclockwise.circle.fill")
                                .font(.title3)
                                .frame(width: 120)
                        }
                        .buttonStyle(.bordered)
                    } else {
                        Button(action: { timer.start(duration: selectedDuration) }) {
                            Label("Start", systemImage: "play.circle.fill")
                                .font(.title3)
                                .frame(width: 200)
                        }
                        .buttonStyle(.borderedProminent)
                    }
                }

                Spacer()
            }
            .padding()
            .navigationTitle("Rest Timer")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        timer.stop()
                        dismiss()
                    }
                }
            }
        }
    }
}

struct DurationButton: View {
    let duration: Int
    let isSelected: Bool
    let action: () -> Void

    var durationText: String {
        if duration >= 60 {
            let minutes = duration / 60
            return "\(minutes)m"
        } else {
            return "\(duration)s"
        }
    }

    var body: some View {
        Button(action: action) {
            Text(durationText)
                .font(.headline)
                .frame(width: 70, height: 50)
                .background(isSelected ? Color.blue : Color(.systemGray5))
                .foregroundColor(isSelected ? .white : .primary)
                .cornerRadius(10)
        }
    }
}

struct RestTimerView_Previews: PreviewProvider {
    static var previews: some View {
        RestTimerView()
    }
}
