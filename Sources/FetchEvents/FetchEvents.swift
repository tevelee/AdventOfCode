import ArgumentParser
import Foundation
import SwiftSoup

@MainActor
@main
package struct FetchEvents: AsyncParsableCommand {
    @Argument(help: "Path")
    var path: String

    @Option(name: .long)
    var start = 2026

    @Option(name: .long)
    var end = 2026

    @Option(name: .long)
    var session: String?

    @Flag
    var downloadInputs: Bool = false

    @Flag(help: "Update Package.swift from the local event files without downloading puzzles.")
    var refreshManifest = false

    package nonisolated init() {}

    package mutating func run() async throws {
        if refreshManifest {
            try PuzzleCheckout(root: URL(filePath: path)).refreshManifest()
        } else {
            try await fetchEvents(from: EventWebsite(session: session), report: { print($0) })
        }
    }

    package func fetchEvents(from website: EventWebsite, report: (String) -> Void = { _ in }) async throws {
        let checkout = PuzzleCheckout(root: URL(filePath: path))
        for year in start...end {
            for number in PuzzleDay.days(in: year) {
                let day = PuzzleDay(year: year, day: number)
                guard case let .available(data) = try await website.fetch(.statement, for: day) else { break }
                let statements = try convertTaskToMarkdown(String(decoding: data, as: UTF8.self), from: day)
                var input: Data?
                if downloadInputs, try checkout.needsInput(for: day) {
                    guard case let .available(data) = try await website.fetch(.input, for: day) else { break }
                    input = data
                }
                try checkout.register(day, solution: sourceFileTemplate(for: day), tests: testFileTemplate(for: day),
                                      input: input, statements: statements)
                report("\(year) day \(number)")
            }
        }
        report("Finished")
    }

    private func convertTaskToMarkdown(_ html: String, from id: PuzzleDay) throws -> (part1: String, part2: String?) {
        let articles = try SwiftSoup.parse(html, id.puzzleAddress).select("main article").array()
        guard let part1 = articles.first else {
            throw EventWebsite.FetchError.invalidResponse(URL(string: id.puzzleAddress)!)
        }
        return try (process(article: part1), articles.dropFirst().first.map(process))
    }

    private func process(article: Element) throws -> String {
        try article.getChildNodes().map(convert).joined(separator: "\n")
    }

    private func convert(node: Node) throws -> String {
        if let element = node as? TextNode {
            return element.text()
        }
        guard let element = node as? Element else {
            return ""
        }
        let text = try element.text(trimAndNormaliseWhitespace: false)
        return switch element.tagName() {
            case "h1":
                "# \(text)"
            case "h2":
                "## \(text)"
            case "h3":
                "### \(text)"
            case "h4":
                "#### \(text)"
            case "h5":
                "##### \(text)"
            case "h6":
                "##### \(text)"
            case "span" where element.hasAttr("title"):
                try "\(text)<!--- \(element.attr("title")) -->"
            case "p", "div", "span":
                try element.getChildNodes().map(convert).joined()
            case "li":
                try markdownListItem(element)
            case "em" where element.hasClass("star"):
                "***\(text)***"
            case "em":
                "**\(text)**"
            case "s":
                "~\(text)~"
            case "a":
                try "[\(text)](\(linkDestination(for: element)))"
            case "code":
                "`\(text)`"
            case "pre":
                fencedCodeBlock(text)
            case "hr":
                "---"
            case "br":
                "\n"
            case "ul":
                try element.getChildNodes().map(convert).joined(separator: "\n")
            default:
                text
        }
    }

    private func markdownListItem(_ element: Element) throws -> String {
        let body = try element.getChildNodes().map(convert).joined()
        return element.children().first()?.tagName() == "pre" ? body : "- " + body
    }

    private func linkDestination(for element: Element) throws -> String {
        let url = try element.absUrl("href")
        guard let match = url.wholeMatch(of: #/https://adventofcode\.com/(?<year>\d{4})/day/(?<day>\d+)/#),
              let year = Int(match.year), let day = Int(match.day) else { return url }
        let destination = PuzzleDay(year: year, day: day)
        return "../../\(year)/\(destination.dayName)/\(destination.statementFileName(part: 1))"
    }

    private func fencedCodeBlock(_ text: String) -> String {
        let prefix = text.hasPrefix("\n") ? "" : "\n"
        let suffix = text.hasSuffix("\n") ? "" : "\n"
        return "\n```\(prefix)\(text)\(suffix)```\n"
    }

    private func sourceFileTemplate(for id: PuzzleDay) -> String {
        let solutions = id.scoredParts.map { part in
            #"""
                public func solvePart\#(part)() async throws -> Int {
                    0
                }
            """#
        }.joined(separator: "\n\n")

        return #"""
        import Utils

        public final class \#(id.className): Puzzle {
            private let input: Input

            public init(_ input: Input) {
                self.input = input
            }

        \#(solutions)
        }

        """#
    }

    private func testFileTemplate(for id: PuzzleDay) -> String {
        let examples = id.scoredParts.map { part in
            #"""
                    @Test
                    func part\#(part)_intro() async throws {
                        let problem = CurrentPuzzle(example)
                        #expect(try await problem.solvePart\#(part)() == 0)
                    }
            """#
        }.joined(separator: "\n\n")
        let liveExpectations = id.scoredParts.map { part in
            "            #expect(try await problem.solvePart\(part)() == 0)"
        }.joined(separator: "\n")

        return #"""
        import \#(id.moduleName)
        import Testing
        import Utils

        private typealias CurrentPuzzle = \#(id.className)

        extension Year\#(id.year) {
            @Suite(.disabled("Puzzle solution pending"))
            struct Day\#(id.day) {
                private let example: Input = ""

        \#(examples)

                @Test(.tags(.live))
                func live() async throws {
                    let problem = try CurrentPuzzle()
        \#(liveExpectations)
                }
            }
        }

        """#
    }
}
