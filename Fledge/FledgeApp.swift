//
//  FledgeApp.swift
//  Fledge
//
//  Created by Daniel Diaz de Leon on 19/02/26.
//

import SwiftUI
import SwiftData

@main
struct FledgeApp: App {
    private let captureScreen = ProcessInfo.processInfo.environment["PORTFOLIO_SCREEN"]

    init() {
        if ProcessInfo.processInfo.environment["PORTFOLIO_SCREEN"] != nil {
            let defaults = UserDefaults.standard
            defaults.set("Alex", forKey: "userName")
            defaults.set("Monterrey", forKey: "userCity")
            defaults.set("Exploring the city", forKey: "userGoal")
            defaults.set("No restrictions", forKey: "userDiet")
            defaults.set("I like a clear plan", forKey: "userStyle")
            defaults.set(Date(), forKey: "arrivalDate")
            defaults.set(0, forKey: "weekOverride")
            let completed = Array(MissionData.all.prefix(6))
            for mission in completed {
                mission.isComplete = true
                MissionStore.save(mission)
            }
            defaults.set(completed.reduce(0) { $0 + $1.xpValue }, forKey: "totalXP")
        }
    }
    @StateObject private var arrivalManager = ArrivalManager()
    @StateObject private var userProfile   = UserProfile()
    @StateObject private var moodManager   = MoodManager()

    var body: some Scene {
        WindowGroup {
            Group {
                if let captureScreen {
                    PortfolioCaptureView(screen: captureScreen)
                } else {
                    ContentView()
                }
            }
                .environmentObject(arrivalManager)
                .environmentObject(userProfile)
                .environmentObject(moodManager)
                .onAppear {
                    if captureScreen == nil {
                        NotificationManager.shared.requestPermissionAndSchedule()
                    }
                }
        }
        .modelContainer(for: [Mission.self, MoodStepRecord.self, MoodResourceRecord.self])
    }
}
