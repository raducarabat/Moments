//
//  GratefulMomentsApp.swift
//  GratefulMoments
//
//  Created by Doppler on 20.02.2026.
//

import SwiftUI
import SwiftData

@main
struct GratefulMomentsApp: App {
    let dataContainer = DataContainer()
    
    var body: some Scene {
        WindowGroup {
            MomentsView()
                .environment(dataContainer)
        }
        .modelContainer(dataContainer.modelContainer)
    }
}
