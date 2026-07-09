//
//  Unit.swift
//  LeftyLearn
//
//  Created by Sai Sudheer Dontha on 7/8/26.
//

import Foundation
import Foundation

struct Unit: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let subtitle: String
    let symbol: String
    let isAvailable: Bool

    static let all: [Unit] = [
        .init(title: "Warm-ups",
              subtitle: "Build control before letters",
              symbol: "hand.draw",
              isAvailable: true),
        .init(title: "Numbers",
              subtitle: "0 through 9",
              symbol: "textformat.123",
              isAvailable: true),
        .init(title: "Uppercase Print",
              subtitle: "Capital letters",
              symbol: "textformat.size.larger",
              isAvailable: false),
        .init(title: "Lowercase Print",
              subtitle: "Small letters",
              symbol: "textformat.size.smaller",
              isAvailable: false),
        .init(title: "Words",
              subtitle: "Spacing and flow",
              symbol: "text.word.spacing",
              isAvailable: false),
        .init(title: "Cursive",
              subtitle: "Connected writing",
              symbol: "scribble.variable",
              isAvailable: false),
        .init(title: "Free Writing",
              subtitle: "Write on real paper",
              symbol: "doc.text.image",
              isAvailable: false)
    ]
}
