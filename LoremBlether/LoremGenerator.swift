//
//  LoremGenerator.swift
//  LoremBlether
//
//  Created by Alan Brown on 18/03/2026.
//

struct LoremGenerator {
    static let sentences: [String] = [
        "Lorem ipsum dolor sit amet, consectetur adipiscing elit.",
        "Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.",
        "Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris.",
        "Duis aute irure dolor in reprehenderit in voluptate velit esse cillum.",
        "Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia.",
        "Nulla facilisi morbi tempus iaculis urna id volutpat lacus laoreet.",
        "Pretium lectus quam id leo in vitae turpis massa sed.",
        "Aliquam etiam erat velit scelerisque in dictum non consectetur a.",
        "Amet volutpat consequat mauris nunc congue nisi vitae suscipit tellus.",
        "Egestas integer eget aliquet nibh praesent tristique magna sit amet.",
        "Feugiat pretium nibh ipsum consequat nisl vel pretium lectus quam.",
        "Viverra accumsan in nisl nisi scelerisque eu ultrices vitae auctor.",
        "Turpis egestas maecenas pharetra convallis posuere morbi leo urna molestie.",
        "Pellentesque habitant morbi tristique senectus et netus et malesuada fames.",
        "Commodo ullamcorper a lacus vestibulum sed arcu non odio euismod.",
        "Enim blandit volutpat maecenas volutpat blandit aliquam etiam erat velit.",
        "Sagittis vitae et leo duis ut diam quam nulla porttitor.",
        "Orci nulla pellentesque dignissim enim sit amet venenatis urna cursus.",
        "Cras fermentum odio eu feugiat pretium nibh ipsum consequat nisl.",
        "Dignissim diam quis enim lobortis scelerisque fermentum dui faucibus in.",
    ]

    static let sentencesPerParagraph = 5

    static func generate(sentences count: Int, classicOpening: Bool, wrapInPTags: Bool) -> String {
        let selected = pick(count: count, classicOpening: classicOpening)
        let text = selected.joined(separator: " ")
        return wrapInPTags ? "<p>\(text)</p>" : text
    }

    static func generate(paragraphs count: Int, classicOpening: Bool, wrapInPTags: Bool) -> String {
        var paras: [String] = []
        for p in 0..<count {
            let selected = pick(count: sentencesPerParagraph, classicOpening: classicOpening && p == 0)
            let text = selected.joined(separator: " ")
            paras.append(wrapInPTags ? "<p>\(text)</p>" : text)
        }
        return paras.joined(separator: wrapInPTags ? "\n" : "\n\n")
    }

    private static func pick(count: Int, classicOpening: Bool) -> [String] {
        var result: [String] = []
        if classicOpening {
            result.append(sentences[0])
            let remaining = count - 1
            if remaining > 0 {
                let start = Int.random(in: 1..<sentences.count)
                for i in 0..<remaining {
                    result.append(sentences[(start + i) % sentences.count])
                }
            }
        } else {
            let start = Int.random(in: 0..<sentences.count)
            for i in 0..<count {
                result.append(sentences[(start + i) % sentences.count])
            }
        }
        return result
    }
}
