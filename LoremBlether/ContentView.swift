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

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Generate")
                .font(.caption)
                .foregroundStyle(.secondary)
                .padding(.horizontal, 8)

            generateButton("1 Sentence") {
                LoremGenerator.generate(sentences: 1, classicOpening: classicOpening, wrapInPTags: wrapInPTags)
            }
            generateButton("3 Sentences") {
                LoremGenerator.generate(sentences: 3, classicOpening: classicOpening, wrapInPTags: wrapInPTags)
            }
            generateButton("1 Paragraph") {
                LoremGenerator.generate(paragraphs: 1, classicOpening: classicOpening, wrapInPTags: wrapInPTags)
            }
            generateButton("3 Paragraphs") {
                LoremGenerator.generate(paragraphs: 3, classicOpening: classicOpening, wrapInPTags: wrapInPTags)
            }
            generateButton("5 Paragraphs") {
                LoremGenerator.generate(paragraphs: 5, classicOpening: classicOpening, wrapInPTags: wrapInPTags)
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
    private func generateButton(_ label: String, text: @escaping () -> String) -> some View {
        Button(label) {
            copyAndConfirm(text())
        }
        .buttonStyle(.bordered)
        .frame(maxWidth: .infinity)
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
