//
//  MomentDetailView.swift
//  GratefulMoments
//
//  Created by Krishify on 07/01/26.
//

import SwiftUI
import SwiftData

struct MomentDetailView: View {
    var moment: Moment
    @State private var showConfirmationDialog: Bool = false
    
    @Environment(DataContainer.self) private var dataContainer
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        ScrollView {
            contentStack
        }
        .navigationTitle(moment.title)
        .toolbar {
            ToolbarItem(placement: .destructiveAction) {
                Button {
                    showConfirmationDialog = true
                } label: {
                    Image(systemName: "trash")
                }
                .confirmationDialog("Delete Moment", isPresented: $showConfirmationDialog) {
                    Button("Delete Moment", role: .destructive) {
                        dataContainer.context.delete(moment)
                        try? dataContainer.context.save()
                        dismiss()
                    }
                } message: {
                    Text("The moment will be permanently deleted. Earned badges won't be removed.")
                }
            }
        }
    }
    
    private var contentStack: some View {
        VStack(alignment: .leading) {
            HStack {
                Text(moment.timeStamp, style: .date)
                    .font(.subheadline)
                Spacer()
                ForEach(moment.badges) { badge in
                    NavigationLink {
                        BadgeDetailView(badge: badge)
                    } label: {
                        Image(badge.details.image)
                            .resizable()
                            .frame(width: 44, height: 44)
                    }
                }
            }
            
            if !moment.note.isEmpty {
                Text(moment.note)
                    .textSelection(.enabled)
            }
            
            if let image = moment.image {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFit()
                    .clipShape(RoundedRectangle(cornerRadius: 16))
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
    }
}

#Preview {
    NavigationStack {
        MomentDetailView(moment: .imageSample)
            .sampleDataContainer()
    }
}

#Preview("Long note") {
    NavigationStack {
        MomentDetailView(moment: Moment.longTextSample)
            .sampleDataContainer()
    }
}
