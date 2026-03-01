//
//  ContentView.swift
//  Fledge
//
//  Created by Daniel Diaz de Leon on 19/02/26.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject private var arrivalManager: ArrivalManager
    @EnvironmentObject private var userProfile: UserProfile

    var body: some View {
        Group {
            if !arrivalManager.hasSetArrivalDate {
                NarrativeOnboardingView()
            } else if !userProfile.isComplete {
                ProfileSetupView()
            } else {
                MainTabView()
            }
        }
    }
}
