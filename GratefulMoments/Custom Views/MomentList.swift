//
//  MomentList.swift
//  GratefulMoments
//
//  Created by Doppler on 27.02.2026.
//

import SwiftUI

struct MomentList: View {
    var moments: [Moment]
    
    var onTap: (Moment) -> Void
    
    private var sectionDict: [DateSection:[Moment]] {
        Dictionary(grouping: moments, by: {getDateSection(for: $0.timestamp)})
    }
    
    private var sections: [DateSection] {
        sortedSections(from: sectionDict)
    }
    
    var body: some View {
        List {
            Section {
            } header: {
                    Text("^[\(moments.count) Moments](inflect: true)")
                    .font(.subheadline)
                    .foregroundStyle(.primary)
                    .listRowInsets(.init(top: -32,
                                         leading: 0,
                                         bottom: 0,
                                         trailing: 0))
            }
            
            ForEach(sections, id: \.self) { section in
                Section{
                    ForEach(sectionDict[section]!) { moment in
                        MomentRow(moment: moment) {
                            onTap(moment)
                        }
                    }
                } header: {
                    Text(section.title)
                    .font(.title2.bold())
                    .listRowInsets(.init(top: 0,
                                         leading: 0,
                                         bottom: 12,
                                         trailing: 0))
                }
                .headerProminence(.increased)
            }
        }
    }
}
