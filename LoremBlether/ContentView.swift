//
//  ContentView.swift
//  LoremBlether
//
//  Created by Alan Brown on 18/03/2026.
//

import SwiftUI

struct ContentView: View {
    @State private var wrapInPTags = false
    @State private var classicOpening = true
    @State private var showCopied = false
    @State private var dismissTask: Task<Void, Never>?

    private let sentenceCounts = [1, 2, 3, 4, 5]
    private let paragraphCounts = [1, 2, 3, 4, 5]

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Select text to copy")
                .font(.caption)
                .foregroundStyle(.secondary)
                .padding(.horizontal, 8)

            buttonRow(
                symbol: "§",
                counts: sentenceCounts,
                tooltipUnit: "sentence"
            ) { count in
                LoremGenerator.generate(sentences: count, classicOpening: classicOpening, wrapInPTags: wrapInPTags)
            }

            buttonRow(
                symbol: "¶",
                counts: paragraphCounts,
                tooltipUnit: "paragraph"
            ) { count in
                LoremGenerator.generate(paragraphs: count, classicOpening: classicOpening, wrapInPTags: wrapInPTags)
            }

            Divider()

            Toggle("Wrap in <p> tags", isOn: $wrapInPTags)
                .padding(.horizontal, 8)
            Toggle("Classic opening", isOn: $classicOpening)
                .padding(.horizontal, 8)

            Divider()

            Button("Quit") {
                NSApplication.shared.terminate(nil)
            }
            .buttonStyle(.borderless)
            .foregroundStyle(.secondary)
            .padding(.horizontal, 8)
        }
        .padding(.vertical, 8)
        .frame(width: 260)
        .overlay {
            if showCopied {
                RoundedRectangle(cornerRadius: 10)
                    .fill(.regularMaterial)
                    .overlay {
                        Text("Copied!")
                            .font(.headline)
                    }
                    .transition(.opacity.combined(with: .scale))
            }
        }
    }

    @ViewBuilder
    private func buttonRow(
        symbol: String,
        counts: [Int],
        tooltipUnit: String,
        generator: @escaping (Int) -> String
    ) -> some View {
        HStack(spacing: 0) {
            ForEach(counts, id: \.self) { count in
                Button {
                    copyAndConfirm(generator(count))
                } label: {
                    Text(String(repeating: symbol, count: count))
                        .frame(maxWidth: .infinity)
                }
                .help("\(count) \(tooltipUnit)\(count > 1 ? "s" : "")")
            }
        }
        .buttonStyle(.bordered)
        .padding(.horizontal, 8)
    }

    private func copyAndConfirm(_ text: String) {
        NSPasteboard.general.clearContents()
        NSPasteboard.general.setString(text, forType: .string)
        dismissTask?.cancel()
        withAnimation(.easeIn(duration: 0.15)) { showCopied = true }
        dismissTask = Task {
            try? await Task.sleep(for: .seconds(1.5))
            guard !Task.isCancelled else { return }
            withAnimation(.easeOut(duration: 0.3)) { showCopied = false }
        }
    }
}

#Preview {
    ContentView()
}
