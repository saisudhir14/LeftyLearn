//
//  NumbersFlow.swift
//  LeftyLearn
//
//  Created by Sai Sudheer Dontha on 7/8/26.
//

import Foundation
import SwiftUI
import PencilKit

struct NumbersListView: View {
    private let columns = [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text("Tip: tilt your paper clockwise so your hand trails below the line, not over it.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .padding(.horizontal)

                LazyVGrid(columns: columns, spacing: 16) {
                    ForEach(NumberDrill.all) { drill in
                        NavigationLink(value: drill) {
                            numberTile(drill)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal)
            }
            .padding(.vertical)
        }
        .navigationTitle("Numbers")
        .navigationDestination(for: NumberDrill.self) { NumberPracticeView(drill: $0) }
    }

    private func numberTile(_ drill: NumberDrill) -> some View {
        Text("\(drill.digit)")
            .font(.system(.largeTitle, design: .rounded).weight(.bold))
            .foregroundStyle(.tint)
            .frame(maxWidth: .infinity)
            .frame(height: 84)
            .background(
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .fill(Color.accentColor.opacity(0.12))
            )
    }
}

struct NumberPracticeView: View {
    let drill: NumberDrill
    @State private var canvasView = PKCanvasView()
    private let guidePadding: CGFloat = 40

    private var nextDrill: NumberDrill? {
        guard let index = NumberDrill.all.firstIndex(of: drill), index + 1 < NumberDrill.all.count else {
            return nil
        }
        return NumberDrill.all[index + 1]
    }

    var body: some View {
        VStack(spacing: 16) {
            Text(drill.instruction)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal)

            GeometryReader { geo in
                let rect = CGRect(x: guidePadding, y: guidePadding,
                                   width: geo.size.width - guidePadding * 2,
                                   height: geo.size.height - guidePadding * 2)

                ZStack {
                    RoundedRectangle(cornerRadius: 24)
                        .fill(Color(.secondarySystemBackground))

                    NumberGuideShape(digit: drill.digit)
                        .stroke(style: StrokeStyle(lineWidth: 4, lineCap: .round, dash: [2, 16]))
                        .foregroundStyle(.tertiary)
                        .padding(guidePadding)

                    Circle()
                        .fill(Color.green)
                        .frame(width: 14, height: 14)
                        .position(x: rect.minX + rect.width * drill.startPoint.x,
                                  y: rect.minY + rect.height * drill.startPoint.y)

                    PencilCanvasView(canvasView: $canvasView)
                        .padding(8)
                }
            }
            .aspectRatio(1.4, contentMode: .fit)
            .padding()

            if let nextDrill {
                NavigationLink(value: nextDrill) {
                    Text("Next Number")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .padding(.horizontal)
            } else {
                Text("Great job — you've traced every number!")
                    .font(.headline)
                    .foregroundStyle(.secondary)
                    .padding(.top, 4)
            }

            Spacer()
        }
        .navigationTitle("Number \(drill.digit)")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("Clear") { canvasView.drawing = PKDrawing() }
            }
        }
    }
}

#Preview { NavigationStack { NumbersListView() } }
