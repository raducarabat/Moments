//
//  MomentDetailView.swift
//  GratefulMoments
//
//  Created by Doppler on 24.02.2026.
//

import SwiftUI
import SwiftData

struct MomentDetailView: View {
    let moment: Moment
    @State private var showDeleteDialog = false
    
    @Environment(\.dismiss) private var dismiss
    @Environment(DataContainer.self) private var dataContainer
    
    var body: some View {
        ScrollView {
            VStack(alignment:.leading, spacing: 12){
                Text(moment.timestamp.formatted(date: .abbreviated, time: .omitted))
                Text(moment.note)
                if let image = moment.image{
                    Image(uiImage: image)
                        .resizable()
                        .scaledToFit()
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .toolbar{
            ToolbarItem(placement: .destructiveAction) {
                Button("Delete", systemImage: "trash") {
                    showDeleteDialog = true
                }
                .confirmationDialog("Delete Moment", isPresented: $showDeleteDialog) {
                    Button("Delete Moment", role:.destructive){
                        dataContainer.context.delete(moment)
                        
                        do{
                            try dataContainer.context.save()
                            dismiss()
                        } catch {
                            //do nothing
                        }
                    }
                } message: {
                    Text("Are you sure you want to delete this moment?")
                }
            }
        }
        .navigationTitle(moment.title)
        .toolbarTitleDisplayMode(.inline)
        .padding()
    }
}

//#Preview {
//    let container = DataContainer(includeSampleMoments: true)
//    NavigationStack{
//        MomentDetailView(moment: Moment.longTextSample)
//            .environment(container)
//    }
//}
