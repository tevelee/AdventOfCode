import Foundation
import ArgumentParser
import SwiftSoup

@MainActor let fileManager = FileManager.default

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

    struct ID {
        let year: Int
        let day: Int

        static func days(in year: Int) -> ClosedRange<Int> {
            1...(year < 2025 ? 25 : 12)
        }

        var scoredParts: [Int] {
            day == Self.days(in: year).upperBound ? [1] : [1, 2]
        }

        var moduleName: String {
            "AoC_\(year)"
        }

        var className: String {
            "\(moduleName)_Day\(day)"
        }

        var dayName: String {
            String(format: "Day%02d", day)
        }

        var fileStem: String {
            "\(year)_\(dayName)"
        }

        var inputFileName: String {
            "\(fileStem).txt"
        }

        func statementFileName(part: Int) -> String {
            "\(fileStem)_Part\(part).md"
        }

        var puzzleAddress: String {
            "https://adventofcode.com/\(year)/day/\(day)"
        }

        func eventDirectory(in root: URL) -> URL {
            root.appending(components: "Events", String(year))
        }

        func dayDirectory(in root: URL) -> URL {
            eventDirectory(in: root).appending(component: dayName)
        }
    }

    mutating func run() async throws {
        try await fetchEvents(from: EventWebsite(session: session), report: { print($0) })
    }

    func fetchEvents(from website: EventWebsite, report: (String) -> Void = { _ in }) async throws {
        for year in start...end {
            for day in ID.days(in: year) {
                let id = ID(year: year, day: day)
                guard case .available(let data) = try await website.fetch(.statement, for: id) else { break }
                let statements = try convertTaskToMarkdown(String(decoding: data, as: UTF8.self), from: id)
                if downloadInputs, try await !downloadInputIfNeeded(for: id, from: website) { break }
                try bootstrap(for: id)
                try writeTask(for: id, part1: statements.part1, part2: statements.part2)
                report("\(year) day \(day)")
            }
        }
        report("Finished")
    }

    private func bootstrap(for id: ID) throws {
        let root = URL(filePath: path)
        let day = id.dayDirectory(in: root)
        let files = [
            day.appending(component: "\(id.fileStem).swift"): sourceFileTemplate(for: id),
            day.appending(component: "\(id.fileStem)Tests.swift"): testFileTemplate(for: id),
            day.appending(component: id.inputFileName): "",
        ]
        for (file, template) in files {
            try write(file: file, content: Data(template.utf8))
        }
        try includeInPackage(id, at: root.appending(component: "Package.swift"))
    }

    private func includeInPackage(_ id: ID, at manifestURL: URL) throws {
        guard fileManager.fileExists(atPath: manifestURL.path) else { return }
        var manifest = try String(contentsOf: manifestURL, encoding: .utf8)
        let events = manifest.matches(of: /(?m)^\h*event\(\s*(?<year>\d{4})\s*,\s*through:\s*(?<lastDay>\d+)/)
        guard let event = events.first(where: { Int($0.year) == id.year }),
              let lastDay = Int(event.lastDay), id.day > lastDay else { return }
        manifest.replaceSubrange(event.lastDay.startIndex..<event.lastDay.endIndex, with: String(id.day))
        try manifest.write(to: manifestURL, atomically: true, encoding: .utf8)
    }
    
    private func write(file: URL, content: Data, overwrite: Bool = false) throws {
        if !overwrite, fileManager.fileExists(atPath: file.relativePath) {
            return
        }
        try fileManager.createDirectory(at: file.deletingLastPathComponent(), withIntermediateDirectories: true)
        try content.write(to: file, options: .atomic)
    }

    private func downloadInputIfNeeded(for id: ID, from website: EventWebsite) async throws -> Bool {
        let url = id.dayDirectory(in: URL(filePath: path)).appending(component: id.inputFileName)
        if fileManager.fileExists(atPath: url.path), try url.resourceValues(forKeys: [.fileSizeKey]).fileSize != 0 {
            return true
        }
        guard case .available(let data) = try await website.fetch(.input, for: id) else { return false }
        try write(file: url, content: data, overwrite: true)
        return true
    }

    private func writeTask(for id: ID, part1: String, part2: String?) throws {
        let directoryURL = id.dayDirectory(in: URL(filePath: path))
        try fileManager.createDirectory(
            at: directoryURL,
            withIntermediateDirectories: true
        )
        try part1.write(
            to: directoryURL.appending(component: id.statementFileName(part: 1)),
            atomically: true,
            encoding: .utf8
        )
        try part2?.write(
            to: directoryURL.appending(component: id.statementFileName(part: 2)),
            atomically: true,
            encoding: .utf8
        )
    }

    private func convertTaskToMarkdown(_ html: String, from id: ID) throws -> (part1: String, part2: String?) {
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
                let destination = ID(year: year, day: day)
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

    private func sourceFileTemplate(for id: ID) -> String {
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

    private func testFileTemplate(for id: ID) -> String {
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
