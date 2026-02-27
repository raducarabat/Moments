//
//  MomentRow.swift
//  GratefulMoments
//
//  Created by Doppler on 27.02.2026.
//

import SwiftUI

struct MomentRow: View {
    let moment: Moment
    
    var onTap: () -> Void
    
    var body: some View {
        Button {
            onTap()
        } label: {
            HStack(spacing: 16){
                VStack(alignment:.leading){
                    Text(moment.title)
                        .foregroundStyle(.primary)
                        .font(.default.bold())
                        .lineLimit(1)
                    
                    Spacer()
                    
                    Text(moment.timestamp.formatted(date: .numeric, time: .omitted))
                        .foregroundStyle(.secondary)
                        .font(.subheadline)
                }
                Spacer()
                Group {
                    if let image = moment.thumbnail {
                        Image(uiImage: image)
                            .resizable()
                            .scaledToFill()
                    } else {
                        Color.clear
                    }
                }
                .frame(width: 44, height: 44)
                .clipShape(RoundedRectangle(cornerRadius: 8))
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}
