import FetchEvents
import Foundation
import Testing

@MainActor
private struct FetchEventsTests {
    private let locked = "Please don't repeatedly request this endpoint before it unlocks!"
    private let statement = "<main><article><h2>Example</h2></article></main>"

    private func response(_ url: URL, _ status: Int, _ type: String, _ body: String) -> (Data, URLResponse) {
        (Data(body.utf8), HTTPURLResponse(url: url, statusCode: status, httpVersion: nil,
                                          headerFields: ["Content-Type": type])!)
    }

    @Test
    func failedInputCanBeRetriedAndSuccessfulInputIsPreserved() async throws {
        let root = URL.temporaryDirectory.appending(component: UUID().uuidString)
        let day = root.appending(path: "Events/2026/Day01")
        try FileManager.default.createDirectory(at: day, withIntermediateDirectories: true)
        defer { try? FileManager.default.removeItem(at: root) }
        let input = day.appending(component: "2026_Day01.txt")
        try Data().write(to: input)
        let command = try FetchEvents.parse([root.path, "--download-inputs"])
        var attempts = 0
        let website = EventWebsite { request in
            let url = try #require(request.url)
            switch url.path {
                case "/2026/day/1": return response(url, 200, "text/html", statement)
                case "/2026/day/1/input":
                    attempts += 1
                    return attempts == 1 ? response(url, 503, "text/html", "<h1>Unavailable</h1>")
                        : response(url, 200, "text/plain", "puzzle input\n")
                default: return response(url, 404, "text/plain", locked)
            }
        }

        let inputURL = try #require(URL(string: "https://adventofcode.com/2026/day/1/input"))
        await #expect(throws: EventWebsite.FetchError.httpStatus(503, inputURL)) {
            try await command.fetchEvents(from: website)
        }
        #expect(try Data(contentsOf: input).isEmpty)
        try await command.fetchEvents(from: website)
        try await command.fetchEvents(from: website)
        #expect(try Data(contentsOf: input) == Data("puzzle input\n".utf8))
        #expect(attempts == 2)
    }

    @Test
    func aLockedDayStopsOnlyItsYear() async throws {
        let command = try FetchEvents.parse([".", "--start", "2025", "--end", "2026"])
        var paths: [String] = []
        let website = EventWebsite { request in
            let url = try #require(request.url)
            paths.append(url.path)
            return response(url, 404, "text/plain", locked)
        }
        try await command.fetchEvents(from: website)
        #expect(paths == ["/2025/day/1", "/2026/day/1"])
    }

    @Test
    func failedStatementsAndLoginPagesSurfaceErrors() async throws {
        let command = try FetchEvents.parse(["."])
        for (status, body) in [(503, "<main>Unavailable</main>"), (200, "<main>Sign in</main>")] {
            let website = EventWebsite { request in try response(#require(request.url), status, "text/html", body) }
            await #expect(throws: EventWebsite.FetchError.self) { try await command.fetchEvents(from: website) }
        }
        let id = PuzzleDay(year: 2026, day: 1)
        let login = EventWebsite { request in try response(#require(request.url), 400, "text/plain", "Please log in to get your puzzle input.") }
        await #expect(throws: EventWebsite.FetchError.invalidSession) { try await login.fetch(.input, for: id) }
        let html = EventWebsite { request in try response(#require(request.url), 200, "text/html", "<html>Sign in</html>") }
        await #expect(throws: EventWebsite.FetchError.self) { try await html.fetch(.input, for: id) }
    }
}
