//
//  MomentHexagonView.swift
//  GratefulMoments
//
//  Created by Krishify on 07/01/26.
//

import SwiftUI

struct MomentHexagonView: View {
    var moment: Moment
    @State var layout: HexagonLayout = .standard
    @Environment(\.locale) private var locale
    
    var body: some View {
        Hexagon(layout: layout, moment: moment) {
            hexagonContent()
        }
    }
    
    private func hexagonContent() -> some View {
        ZStack(alignment: .bottom) {
            if hasImage {
                Color.clear
                contentStack()
                    .frame(maxWidth: .infinity)
                    .padding(.top, 8)
                    .background(.ultraThinMaterial)
            } else {
                Color.ember
                contentStack()
                    .frame(height: layout.size * 0.80)
            }
            
            Text(moment.timeStamp.formatted(
                .dateTime.locale(locale)
                .month(.abbreviated).day()
            ))
            .font(.footnote)
            .padding(.bottom, layout.size * 0.08)
            .frame(maxWidth: layout.size / 3, maxHeight: layout.timestampHeight)
            .fixedSize(horizontal: false, vertical: true)
        }
        .foregroundStyle(.white)
    }
    
    private func contentStack() -> some View {
        VStack(alignment: .leading) {
            Text(moment.title)
                .font(layout.titleFont)
            
            if !moment.note.isEmpty, !hasImage {
                Text(moment.note)
                    .font(layout.bodyFont)
            }
        }
        .frame(maxWidth: layout.size * 0.80)
        .frame(maxHeight: layout.size * (hasImage ? 0.15: 0.50))
        .padding(.bottom, layout.size * layout.textBottomPadding)
    }
    
    private var hasImage: Bool {
        moment.image != nil
    }
}

#Preview {
    ScrollView {
        MomentHexagonView(moment: Moment.imageSample)
        MomentHexagonView(moment: Moment.imageSample, layout: .large)
        MomentHexagonView(moment: Moment.sample)
        MomentHexagonView(moment: Moment.sample, layout: .large)
    }
}

#Preview("English language, region Great Britian") {
    MomentHexagonView(moment: Moment.imageSample)
        .environment(\.locale, Locale(identifier: "en_GB"))
}

#Preview("Spanish language") {
    MomentHexagonView(moment: Moment.imageSample)
        .environment(\.locale, Locale(identifier: "es"))
}
