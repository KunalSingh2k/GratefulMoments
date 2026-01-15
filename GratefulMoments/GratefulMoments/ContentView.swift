//
//  ContentView.swift
//  GratefulMoments
//
//  Created by Krishify on 07/01/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            Tab("Moments", image: "MomentsTab") {
                MomentsView()
            }
            Tab("Achievements", systemImage: "medal.fill") {
                AchievementsView()
            }
        }
    }
}

#Preview {
    ContentView()
        .sampleDataContainer()
}

#Preview("Dark Mode") {
    ContentView()
        .sampleDataContainer()
        .preferredColorScheme(.dark)
}
