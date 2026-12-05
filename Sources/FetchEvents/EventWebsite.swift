import Foundation

@MainActor
struct EventWebsite {
    enum Resource {
        case statement, input
    }

    enum Download {
        case available(Data)
        case locked
    }

    enum FetchError: Error, Equatable, CustomStringConvertible {
        case invalidSession
        case httpStatus(Int, URL)
        case invalidResponse(URL)

        var description: String {
            switch self {
            case .invalidSession: "Advent of Code requires a valid session for this input."
            case let .httpStatus(status, url): "HTTP \(status) while fetching \(url)."
            case let .invalidResponse(url): "Unexpected response while fetching \(url)."
            }
        }
    }

    var session: String?
    var load: (URLRequest) async throws -> (Data, URLResponse) = { try await URLSession.shared.data(for: $0) }

    func fetch(_ resource: Resource, for id: FetchEvents.ID) async throws -> Download {
        let day = URL(string: id.puzzleAddress)!
        let url = resource == .input ? day.appending(component: "input") : day
        var request = URLRequest(url: url)
        if let session {
            request.httpShouldHandleCookies = false
            request.setValue("session=\(session)", forHTTPHeaderField: "Cookie")
        }
        let (data, response) = try await load(request)
        guard let http = response as? HTTPURLResponse else { throw FetchError.invalidResponse(url) }
        let body = String(data: data, encoding: .utf8)
        switch http.statusCode {
        case 401, 403:
            throw FetchError.invalidSession
        case 400, 404:
            if body?.contains("Please don't repeatedly request this endpoint before it unlocks!") == true { return .locked }
            if body?.contains("Please log in to get your puzzle input.") == true { throw FetchError.invalidSession }
            throw FetchError.httpStatus(http.statusCode, url)
        case 200:
            guard let body, !body.isEmpty else { throw FetchError.invalidResponse(url) }
            if body.hasPrefix("Please don't repeatedly request this endpoint before it unlocks!") { return .locked }
            if body.hasPrefix("Please log in to get your puzzle input.") { throw FetchError.invalidSession }
            if resource == .input, http.mimeType != "text/plain" { throw FetchError.invalidResponse(url) }
            return .available(data)
        default:
            throw FetchError.httpStatus(http.statusCode, url)
        }
    }
}
