//
//  DrillGuideShape.swift
//  LeftyLearn
//
//  Created by Sai Sudheer Dontha on 7/8/26.
//

import Foundation
import SwiftUI

struct DrillGuideShape: Shape {
    let kind: DrillKind

    func path(in rect: CGRect) -> Path {
        var p = Path()
        switch kind {
        case .horizontalLines:
            for i in 1...3 {
                let y = rect.minY + rect.height * CGFloat(i) / 4
                p.move(to: CGPoint(x: rect.minX, y: y))
                p.addLine(to: CGPoint(x: rect.maxX, y: y))
            }
        case .verticalLines:
            for i in 1...5 {
                let x = rect.minX + rect.width * CGFloat(i) / 6
                p.move(to: CGPoint(x: x, y: rect.minY))
                p.addLine(to: CGPoint(x: x, y: rect.maxY))
            }
        case .circle:
            let d = min(rect.width, rect.height) * 0.85
            p.addEllipse(in: CGRect(x: rect.midX - d/2, y: rect.midY - d/2, width: d, height: d))
        case .spiral:
            let center = CGPoint(x: rect.midX, y: rect.midY)
            let maxR = min(rect.width, rect.height) / 2 * 0.9
            let steps = 260, turns = 3.0
            for i in 0...steps {
                let t = Double(i) / Double(steps)
                let theta = t * turns * 2 * .pi
                let r = maxR * t
                let pt = CGPoint(x: center.x + CGFloat(cos(theta)) * r,
                                 y: center.y + CGFloat(sin(theta)) * r)
                i == 0 ? p.move(to: pt) : p.addLine(to: pt)
            }
        case .zigzag:
            let cols = 6
            let top = rect.minY + rect.height * 0.25
            let bot = rect.minY + rect.height * 0.75
            for i in 0...cols {
                let x = rect.minX + rect.width * CGFloat(i) / CGFloat(cols)
                let y = i.isMultiple(of: 2) ? bot : top
                let pt = CGPoint(x: x, y: y)
                i == 0 ? p.move(to: pt) : p.addLine(to: pt)
            }
        case .wave:
            let steps = 140
            let amp = rect.height * 0.22
            for i in 0...steps {
                let t = Double(i) / Double(steps)
                let x = rect.minX + rect.width * CGFloat(t)
                let y = rect.midY + amp * CGFloat(sin(t * 4 * .pi))
                let pt = CGPoint(x: x, y: y)
                i == 0 ? p.move(to: pt) : p.addLine(to: pt)
            }
        case .leftDiagonals:
            let n = 4
            for i in 0..<n {
                let x = rect.minX + rect.width * (0.3 + 0.6 * CGFloat(i) / CGFloat(n))
                p.move(to: CGPoint(x: x, y: rect.maxY))
                p.addLine(to: CGPoint(x: x - rect.width * 0.28, y: rect.minY))
            }
        }
        return p
    }
}
