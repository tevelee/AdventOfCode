import Foundation
import ArgumentParser
import SwiftSoup

@MainActor let urlSession = URLSession.shared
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

        var inputFileName: String {
            "\(year)_day\(day).txt"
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

    private enum FetchError: Error {
        case invalidURL
        case invalidData
        case invalidSession
    }

    mutating func run() async throws {
        authenticateSession()
        for year in start...end {
            for day in ID.days(in: year) {
                let id = ID(year: year, day: day)
                if downloadInputs {
                    if try await !downloadInput(for: id) {
                        break
                    }
                }
                print("\(year) day \(day)")
                let html = try await fetchTask(for: id)
                guard let converted = try convertTaskToMarkdown(html, from: id) else { break }
                try bootstrap(for: id)
                try writeTask(for: id, part1: converted.part1, part2: converted.part2)
            }
        }
        print("Finished")
    }

    func authenticateSession() {
        urlSession.configuration.httpAdditionalHeaders = [
            "User-Agent": "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.1 Safari/605.1.15"
        ]
        if let session, let cookie = HTTPCookie(properties: [
            .name: "session",
            .value: session,
            .domain: ".adventofcode.com",
            .path: "/"
        ]) {
            HTTPCookieStorage.shared.setCookie(cookie)
        }
    }

    private func fetchTask(for id: ID) async throws -> String {
        guard let url = URL(string: id.puzzleAddress) else {
            throw FetchError.invalidURL
        }
        let request = URLRequest(url: url)
        let (data, _) = try await urlSession.data(for: request)
        guard let string = String(data: data, encoding: .utf8) else {
            throw FetchError.invalidData
        }
        return string
    }

    private func bootstrap(for id: ID) throws {
        let root = URL(filePath: path)
        let day = id.dayDirectory(in: root)
        let support = id.eventDirectory(in: root).appending(component: "TestSupport")
        let files = [
            day.appending(component: "\(id.dayName).swift"): sourceFileTemplate(for: id),
            day.appending(component: "\(id.dayName)Tests.swift"): testFileTemplate(for: id),
            day.appending(component: id.inputFileName): "",
            support.appending(component: "Tests.swift"): tagsFileTemplate(),
            support.appending(component: "Puzzle.swift"): puzzleFileTemplate(),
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
        try content.write(to: file)
    }

    private func downloadInput(for id: ID) async throws -> Bool {
        let fileURL = id.dayDirectory(in: URL(filePath: path)).appending(component: id.inputFileName)
        let fileSize = (try? fileManager.attributesOfItem(atPath: fileURL.path)[.size] as? Double) ?? 0
        guard fileSize == 0 else {
            return true
        }
        guard let url = URL(string: "\(id.puzzleAddress)/input") else {
            throw FetchError.invalidURL
        }
        let request = URLRequest(url: url)
        let (data, _) = try await urlSession.data(for: request)
        if let string = String(data: data, encoding: .utf8) {
            if string.contains("Please log in to get your puzzle input.") {
                throw FetchError.invalidSession
            }
            if string.contains("Please don't repeatedly request this endpoint before it unlocks!") {
                return false
            }
        }
        try write(file: fileURL, content: data, overwrite: true)
        return !data.isEmpty
    }

    private func writeTask(for id: ID, part1: String, part2: String?) throws {
        let directoryURL = id.dayDirectory(in: URL(filePath: path))
        try fileManager.createDirectory(
            at: directoryURL,
            withIntermediateDirectories: true
        )
        try part1.write(
            to: directoryURL.appending(component: "Part1.md"),
            atomically: true,
            encoding: .utf8
        )
        try part2?.write(
            to: directoryURL.appending(component: "Part2.md"),
            atomically: true,
            encoding: .utf8
        )
    }

    private func convertTaskToMarkdown(_ html: String, from id: ID) throws -> (part1: String, part2: String?)? {
        guard let articles = try? SwiftSoup.parse(html, id.puzzleAddress).select("main article").array(),
              let part1 = articles.first else {
            return nil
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
                url = "../../\(year)/\(destination.dayName)/Part1.md"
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
        import Testing
        import Utils
        
        private typealias CurrentPuzzle = \#(id.className)
        extension CurrentPuzzle: Puzzle {}
        
        @Suite(.disabled("Puzzle solution pending"))
        private struct Day\#(id.day) {
            private let example: Input = ""

        \#(examples)
        
            @Test(.tags(.live))
            func live() async throws {
                let problem = try CurrentPuzzle()
        \#(liveExpectations)
            }
        }
        
        """#
    }

    private func tagsFileTemplate() -> String {
        #"""
        import Testing
        
        extension Tag {
            @Tag static var live: Tag
        }
        
        """#
    }

    private func puzzleFileTemplate() -> String {
        #"""
        import Foundation
        import Testing
        import Utils
        
        protocol Puzzle {
            init(_ input: Input) throws
            static var year: Int { get }
            static var day: Int { get }
        }
        
        extension Puzzle {
            private static var className: String {
                String(reflecting: Self.self)
            }
        
            @inlinable static var day: Int {
                className.integers.last!
            }
        
            @inlinable static var year: Int {
                className.integers.first!
            }
        }
        
        extension Puzzle {
            init() throws {
                try self.init(file("\(Self.year)_day\(Self.day)"))
            }
        }
        
        func file(_ fileName: String, fileExtension: String = "txt") throws -> Input {
            let url = try #require(Bundle.module.url(forResource: fileName, withExtension: fileExtension))
            return .contentsOfFile(url)
        }
        
        """#
    }
}
