//
//  HomeView.swift
//  LeftyLearn
//
//  Created by Sai Sudheer Dontha on 7/8/26.
//

import SwiftUI

struct HomeView: View {
    var body: some View {
        NavigationStack {
            List {
                Section {
                    ForEach(Unit.all) { unit in
                        if unit.isAvailable {
                            NavigationLink(value: unit) {
                                unitRow(unit)
                            }
                        } else {
                            unitRow(unit)
                                .opacity(0.4)
                        }
                    }
                } header: {
                    Text("Your path to writing lefty")
                }
            }
            .navigationTitle("LeftyLearn")
            .navigationDestination(for: Unit.self) { unit in
                destination(for: unit)
            }
        }
    }

    @ViewBuilder
    private func unitRow(_ unit: Unit) -> some View {
        Label {
            VStack(alignment: .leading, spacing: 2) {
                Text(unit.title).font(.body)
                Text(unit.isAvailable ? unit.subtitle : "Coming soon")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        } icon: {
            Image(systemName: unit.symbol)
                .foregroundStyle(.tint)
        }
    }

    @ViewBuilder
    private func destination(for unit: Unit) -> some View {
        switch unit.title {
        case "Warm-ups":
            WarmUpListView()
        case "Numbers":
            NumbersListView()
        default:
            Text("Coming soon")
        }
    }
}

#Preview { HomeView() }
