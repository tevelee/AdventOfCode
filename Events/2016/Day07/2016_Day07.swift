import Algorithms
import Utils

public final class AoC_2016_Day7 {
    private let input: Input
    public init(_ input: Input) { self.input = input }

    private struct Address {
        var supernets: [Substring] = [], hypernets: [Substring] = []

        init(_ text: String) {
            for (index, segment) in text.split(omittingEmptySubsequences: false, whereSeparator: { "[]".contains($0) }).enumerated() {
                if index.isMultiple(of: 2) { supernets.append(segment) }
                else { hypernets.append(segment) }
            }
        }

        private func containsABBA(_ segment: Substring) -> Bool {
            segment.windows(ofCount: 4).contains { window in
                let letters = Array(window)
                return letters[0] != letters[1] && letters[0] == letters[3] && letters[1] == letters[2]
            }
        }

        var supportsTLS: Bool { supernets.contains(where: containsABBA) && !hypernets.contains(where: containsABBA) }

        var supportsSSL: Bool {
            let hypernetTriples = Set(hypernets.flatMap { $0.windows(ofCount: 3).map(String.init) })
            return supernets.contains { segment in
                segment.windows(ofCount: 3).contains { window in
                    let letters = Array(window)
                    return letters[0] == letters[2] && letters[0] != letters[1]
                        && hypernetTriples.contains(String([letters[1], letters[0], letters[1]]))
                }
            }
        }
    }

    public func solvePart1() async throws -> Int { try await input.lines.map(Address.init).count(where: \.supportsTLS) }
    public func solvePart2() async throws -> Int { try await input.lines.map(Address.init).count(where: \.supportsSSL) }
}
