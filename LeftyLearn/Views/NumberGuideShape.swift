//
//  NumberGuideShape.swift
//  LeftyLearn
//
//  Created by Sai Sudheer Dontha on 7/8/26.
//

import Foundation
import SwiftUI

struct NumberGuideShape: Shape {
    let digit: Int

    func path(in rect: CGRect) -> Path {
        var p = Path()

        func pt(_ nx: CGFloat, _ ny: CGFloat) -> CGPoint {
            CGPoint(x: rect.minX + rect.width * nx, y: rect.minY + rect.height * ny)
        }

        switch digit {
        case 0:
            p.addEllipse(in: CGRect(x: rect.minX + rect.width * 0.2, y: rect.minY,
                                     width: rect.width * 0.6, height: rect.height))
        case 1:
            p.move(to: pt(0.5, 0.05)); p.addLine(to: pt(0.5, 0.95))
            p.move(to: pt(0.5, 0.05)); p.addLine(to: pt(0.32, 0.2))
        case 2:
            p.move(to: pt(0.2, 0.25))
            p.addQuadCurve(to: pt(0.75, 0.22), control: pt(0.5, -0.05))
            p.addQuadCurve(to: pt(0.25, 0.7), control: pt(0.85, 0.45))
            p.addLine(to: pt(0.15, 0.92)); p.addLine(to: pt(0.82, 0.92))
        case 3:
            p.move(to: pt(0.2, 0.12))
            p.addQuadCurve(to: pt(0.35, 0.48), control: pt(0.85, 0.12))
            p.addQuadCurve(to: pt(0.2, 0.9), control: pt(0.9, 0.55))
        case 4:
            p.move(to: pt(0.65, 0.05)); p.addLine(to: pt(0.15, 0.65)); p.addLine(to: pt(0.85, 0.65))
            p.move(to: pt(0.65, 0.05)); p.addLine(to: pt(0.65, 0.95))
        case 5:
            p.move(to: pt(0.75, 0.08)); p.addLine(to: pt(0.25, 0.08)); p.addLine(to: pt(0.22, 0.45))
            p.addQuadCurve(to: pt(0.25, 0.9), control: pt(0.9, 0.55))
        case 6:
            p.move(to: pt(0.65, 0.1))
            p.addQuadCurve(to: pt(0.22, 0.65), control: pt(0.15, 0.35))
            p.addEllipse(in: CGRect(x: rect.minX + rect.width * 0.2, y: rect.minY + rect.height * 0.55,
                                     width: rect.width * 0.55, height: rect.height * 0.4))
        case 7:
            p.move(to: pt(0.18, 0.1)); p.addLine(to: pt(0.82, 0.1)); p.addLine(to: pt(0.38, 0.92))
        case 8:
            p.addEllipse(in: CGRect(x: rect.minX + rect.width * 0.25, y: rect.minY,
                                     width: rect.width * 0.5, height: rect.height * 0.48))
            p.addEllipse(in: CGRect(x: rect.minX + rect.width * 0.2, y: rect.minY + rect.height * 0.46,
                                     width: rect.width * 0.6, height: rect.height * 0.54))
        case 9:
            p.addEllipse(in: CGRect(x: rect.minX + rect.width * 0.25, y: rect.minY,
                                     width: rect.width * 0.55, height: rect.height * 0.45))
            p.move(to: pt(0.75, 0.25))
            p.addQuadCurve(to: pt(0.35, 0.95), control: pt(0.8, 0.75))
        default:
            break
        }
        return p
    }
}
