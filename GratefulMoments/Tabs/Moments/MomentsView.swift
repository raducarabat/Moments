//
//  MomentsView.swift
//  GratefulMoments
//
//  Created by Doppler on 24.02.2026.
//

import SwiftUI
import SwiftData

struct MomentsView: View {
    @State private var showCreateMoment = false
    @State private var selectedMoment : Moment?
    
    @Query(sort: \Moment.timestamp)
    private var moments: [Moment] = []
    
    var body: some View {
        NavigationStack{
            MomentList(moments: moments, onTap: { moment in
                selectedMoment = moment
            })
            .navigationDestination(item: $selectedMoment, destination: { moment in
                MomentDetailView(moment: moment)
            })
            .listSectionSpacing(.compact)
            .toolbar {
                ToolbarItem(placement: .bottomBar) {
                    Spacer()
                }
                
                ToolbarItem(placement: .bottomBar) {
                    Button("New Moment", systemImage: "plus", role: .confirm) {
                        showCreateMoment = true
                    }
                    .sheet(isPresented: $showCreateMoment) {
                        MomentEntryView()
                    }
                }
            }
            .overlay {
                if moments.isEmpty {
                    ContentUnavailableView {
                        Label("No moments yet!", systemImage: "exclamationmark.circle.fill")
                    } description: {
                        Text("Post a note or photo to start filling this space with gratitude.")
                    }
                }
            }
            .navigationTitle("Moments")
            .toolbarTitleDisplayMode(.inlineLarge)
        }
    }
}

#Preview {
    MomentsView()
        .sampleDataContainer()
        .preferredColorScheme(.dark)
}

#Preview("No moments"){
    let container = DataContainer(includeSampleMoments: false)
    MomentsView()
        .environment(container)
        .modelContainer(container.modelContainer)
        .preferredColorScheme(.dark)
}
