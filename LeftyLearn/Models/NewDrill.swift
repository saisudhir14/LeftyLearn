//
//  NewDrill.swift
//  LeftyLearn
//
//  Created by Sai Sudheer Dontha on 7/8/26.
//

import Foundation
import CoreGraphics

struct NumberDrill: Identifiable, Hashable {
    let id = UUID()
    let digit: Int
    let instruction: String
    let startPoint: CGPoint   // normalized 0...1 — where the stroke should begin

    static let all: [NumberDrill] = [
        .init(digit: 0, instruction: "Start at the top. Curve left and down — a smooth pull for your left hand.",
              startPoint: CGPoint(x: 0.5, y: 0.05)),
        .init(digit: 1, instruction: "Pull straight down. The simplest stroke — a great one to build confidence.",
              startPoint: CGPoint(x: 0.5, y: 0.05)),
        .init(digit: 2, instruction: "Curve over the top to the right, then pull down and across to the left.",
              startPoint: CGPoint(x: 0.25, y: 0.25)),
        .init(digit: 3, instruction: "Two curves stacked — push out to the right, then push out again just below.",
              startPoint: CGPoint(x: 0.25, y: 0.12)),
        .init(digit: 4, instruction: "Pull the diagonal down, cross it with a flat line, then drop straight down.",
              startPoint: CGPoint(x: 0.65, y: 0.05)),
        .init(digit: 5, instruction: "Straight line across, then pull down and curve out at the bottom.",
              startPoint: CGPoint(x: 0.75, y: 0.08)),
        .init(digit: 6, instruction: "Curve down and around into a loop — a spiral that pulls naturally toward you.",
              startPoint: CGPoint(x: 0.65, y: 0.1)),
        .init(digit: 7, instruction: "Straight line across the top, then pull the diagonal firmly down-left.",
              startPoint: CGPoint(x: 0.2, y: 0.1)),
        .init(digit: 8, instruction: "Two loops stacked — a small circle sitting on a bigger one.",
              startPoint: CGPoint(x: 0.5, y: 0.05)),
        .init(digit: 9, instruction: "Loop at the top, then pull the tail straight down.",
              startPoint: CGPoint(x: 0.65, y: 0.1))
    ]
}
