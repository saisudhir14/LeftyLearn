//
//  Drill.swift
//  LeftyLearn
//
//  Created by Sai Sudheer Dontha on 7/8/26.
//

import Foundation

enum DrillKind {
    case horizontalLines, verticalLines, circle, spiral, zigzag, wave, leftDiagonals
}

struct Drill: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let instruction: String
    let symbol: String          // SF Symbol name
    let kind: DrillKind

    static let warmUps: [Drill] = [
        .init(title: "Straight Lines",
              instruction: "Trace left to right, keeping each line steady.",
              symbol: "minus", kind: .horizontalLines),
        .init(title: "Standing Lines",
              instruction: "Pull each line from top to bottom.",
              symbol: "line.diagonal", kind: .verticalLines),
        .init(title: "Circles",
              instruction: "Trace the circle in one smooth motion.",
              symbol: "circle", kind: .circle),
        .init(title: "Spiral",
              instruction: "Follow the spiral outward without lifting.",
              symbol: "hurricane", kind: .spiral),
        .init(title: "Zig-Zags",
              instruction: "Sharp turns at each corner — stay on the path.",
              symbol: "chevron.up.chevron.down", kind: .zigzag),
        .init(title: "Waves",
              instruction: "Smooth, flowing curves — no sharp edges.",
              symbol: "wave.3.right", kind: .wave),
        .init(title: "Left Push-Strokes",
              instruction: "Push up-and-left. This is the motion lefties rely on most.",
              symbol: "arrow.up.left", kind: .leftDiagonals)
    ]
}
