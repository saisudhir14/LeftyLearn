import SwiftUI
import PencilKit

struct WarmUpListView: View {
    var body: some View {
        List {
            Section("Lines") {
                drillRow(for: .horizontalLines)
                drillRow(for: .verticalLines)
            }
            Section("Curves") {
                drillRow(for: .circle)
                drillRow(for: .spiral)
                drillRow(for: .wave)
            }
            Section("Control") {
                drillRow(for: .zigzag)
                drillRow(for: .leftDiagonals)
            }
        }
        .navigationTitle("Warm-ups")
        .navigationDestination(for: Drill.self) { DrillPracticeView(drill: $0) }
    }

    @ViewBuilder
    private func drillRow(for kind: DrillKind) -> some View {
        if let drill = Drill.warmUps.first(where: { $0.kind == kind }) {
            NavigationLink(value: drill) {
                Label {
                    VStack(alignment: .leading, spacing: 2) {
                        Text(drill.title).font(.body)
                        Text(drill.instruction)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                            .lineLimit(1)
                    }
                } icon: {
                    Image(systemName: drill.symbol)
                        .foregroundStyle(.tint)
                }
            }
        }
    }
}

struct DrillPracticeView: View {
    let drill: Drill
    @State private var canvasView = PKCanvasView()

    var body: some View {
        VStack(spacing: 16) {
            Text(drill.instruction)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal)

            ZStack {
                RoundedRectangle(cornerRadius: 24)
                    .fill(Color(.secondarySystemBackground))

                DrillGuideShape(kind: drill.kind)
                    .stroke(style: StrokeStyle(lineWidth: 4, lineCap: .round, dash: [2, 16]))
                    .foregroundStyle(.tertiary)
                    .padding(40)

                PencilCanvasView(canvasView: $canvasView)
                    .padding(8)
            }
            .aspectRatio(1.4, contentMode: .fit)
            .padding()

            Spacer()
        }
        .navigationTitle(drill.title)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("Clear") { canvasView.drawing = PKDrawing() }
            }
        }
    }
}

#Preview { NavigationStack { WarmUpListView() } }
