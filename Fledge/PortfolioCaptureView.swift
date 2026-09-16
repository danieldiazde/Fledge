import SwiftUI

// This file exists only on the portfolio capture branch.
struct PortfolioCaptureView: View {
    let screen: String

    var body: some View {
        Group {
            switch screen {
            case "mission":
                NavigationStack {
                    MissionDetailView(mission: MissionData.all.first { !$0.isComplete } ?? MissionData.all[0])
                }
            case "progress":
                SkyView()
            default:
                DashboardView()
            }
        }
        .preferredColorScheme(screen == "progress" ? .dark : .light)
    }
}
