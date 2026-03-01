//
//  UserProfile.swift
//  Fledge
//
//  Created by Daniel Diaz de Leon on 20/02/26.
//

import Foundation
import SwiftUI
import Combine

class UserProfile: ObservableObject {

    @Published var name: String {
        didSet { UserDefaults.standard.set(name, forKey: "userName") }
    }
    @Published var city: String {
        didSet { UserDefaults.standard.set(city, forKey: "userCity") }
    }
    @Published var goal: String {
        didSet { UserDefaults.standard.set(goal, forKey: "userGoal") }
    }
    @Published var diet: String {
        didSet { UserDefaults.standard.set(diet, forKey: "userDiet") }
    }
    @Published var style: String {
        didSet { UserDefaults.standard.set(style, forKey: "userStyle") }
    }

    @Published var totalXP: Int {
        didSet { UserDefaults.standard.set(totalXP, forKey: "totalXP") }
    }

    init() {
        self.name    = UserDefaults.standard.string(forKey: "userName") ?? ""
        self.city    = UserDefaults.standard.string(forKey: "userCity") ?? "Monterrey"
        self.goal    = UserDefaults.standard.string(forKey: "userGoal") ?? ""
        self.diet    = UserDefaults.standard.string(forKey: "userDiet") ?? ""
        self.style   = UserDefaults.standard.string(forKey: "userStyle") ?? ""
        self.totalXP = UserDefaults.standard.integer(forKey: "totalXP")
    }

    var isComplete: Bool {
        !goal.isEmpty && !diet.isEmpty && !style.isEmpty
    }

    var displayName: String { name.isEmpty ? "you" : name }
    var displayCity: String { city.isEmpty ? "your city" : city }

    /// Tags derived from onboarding signals used to sort missions by relevance.
    ///
    /// Rules:
    /// - Only tags that appear on actual missions are used here; dead tags produce
    ///   zero filtering effect and have been removed from MissionTag entirely.
    /// - Pillar tags (.city, .adultMode, .growth) are excluded — the call site
    ///   already filters by Pillar before applying tag-based sorting.
    /// - Diet is intentionally excluded: no missions are tagged by dietary
    ///   preference. Diet personalises mission *content* via MoodVariant text
    ///   (e.g. meal-planning language), not which missions surface.
    var relevantTags: [MissionTag] {
        var tags: [MissionTag] = []

        // Goal → surface missions with matching content focus
        switch goal {
        case "Staying healthy":    tags += [.health, .routine]
        case "Saving money":       tags += [.money, .admin]
        case "Exploring the city": tags += [.exploration, .navigation]
        case "Meeting people":     tags += [.exploration, .independence]
        default: break
        }

        // Style → influence ordering within the surfaced missions
        switch style {
        case "I like a clear plan":     tags += [.routine]
        case "I figure it out as I go": tags += [.exploration, .independence]
        default: break
        }

        return tags
    }

    func reset() {
        name  = ""
        city  = ""
        goal  = ""
        diet  = ""
        style = ""
    }
}

extension String {
    func personalized(name: String, city: String) -> String {
        let resolvedName = name.isEmpty ? "you" : name
        let resolvedCity = city.isEmpty ? "your city" : city
        return self
            .replacingOccurrences(of: "{name}", with: resolvedName)
            .replacingOccurrences(of: "{city}", with: resolvedCity)
    }
}
