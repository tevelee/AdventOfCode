import Foundation
import ArgumentParser
import SwiftSoup

@MainActor
@main
struct FetchEvents: AsyncParsableCommand {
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

    mutating func run() async throws {
        try await fetchEvents(from: EventWebsite(session: session), report: { print($0) })
    }

    func fetchEvents(from website: EventWebsite, report: (String) -> Void = { _ in }) async throws {
        let checkout = PuzzleCheckout(root: URL(filePath: path))
        for year in start...end {
            for number in PuzzleDay.days(in: year) {
                let day = PuzzleDay(year: year, day: number)
                guard case .available(let data) = try await website.fetch(.statement, for: day) else { break }
                let statements = try convertTaskToMarkdown(String(decoding: data, as: UTF8.self), from: day)
                var input: Data?
                if downloadInputs, try checkout.needsInput(for: day) {
                    guard case .available(let data) = try await website.fetch(.input, for: day) else { break }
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
        switch element.tagName() {
        case "h1":
            return "# \(text)"
        case "h2":
            return "## \(text)"
        case "h3":
            return "### \(text)"
        case "h4":
            return "#### \(text)"
        case "h5":
            return "##### \(text)"
        case "h6":
            return "##### \(text)"
        case "span" where element.hasAttr("title"):
            return try "\(text)<!--- \(element.attr("title")) -->"
        case "p", "div", "span":
            return try element.getChildNodes().map(convert).joined()
        case "li":
            let body = try element.getChildNodes().map(convert).joined()
            if element.children().first()?.tagName() == "pre" {
                return body
            } else {
                return "- " + body
            }
        case "em" where element.hasClass("star"):
            return "***\(text)***"
        case "em":
            return "**\(text)**"
        case "s":
            return "~\(text)~"
        case "a":
            var url = try element.absUrl("href")
            if let match = url.wholeMatch(of: #/https://adventofcode\.com/(?<year>\d{4})/day/(?<day>\d+)/#),
               let year = Int(match.year), let day = Int(match.day) {
                let destination = PuzzleDay(year: year, day: day)
                url = "../../\(year)/\(destination.dayName)/\(destination.statementFileName(part: 1))"
            }
            return "[\(text)](\(url))"
        case "code":
            return "`\(text)`"
        case "pre":
            let prefix = text.hasPrefix("\n") ? "" : "\n"
            let suffix = text.hasSuffix("\n") ? "" : "\n"
            return "\n```\(prefix)\(text)\(suffix)```\n"
        case "hr":
            return "---"
        case "br":
            return "\n"
        case "ul":
            return try element.getChildNodes().map(convert).joined(separator: "\n")
        default:
            return text
        }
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
        
        public final class \#(id.className) {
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
            "        #expect(try await problem.solvePart\(part)() == 0)"
        }.joined(separator: "\n")

        return #"""
        import \#(id.moduleName)
        import PuzzleTestSupport
        import Testing
        import Utils
        
        private typealias CurrentPuzzle = \#(id.className)
        
        @Suite(.disabled("Puzzle solution pending"))
        private struct Day\#(id.day) {
            private let example: Input = ""

        \#(examples)
        
            @Test(.tags(.live))
            func live() async throws {
                let problem = try CurrentPuzzle(.live(in: .module))
        \#(liveExpectations)
            }
        }
        
        """#
    }
}
