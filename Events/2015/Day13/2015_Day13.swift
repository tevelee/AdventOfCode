import Foundation
import Algorithms
import Utils

public final class AoC_2015_Day13 {
    private var happiness: [String: [String: Int]] = [:]

    public init(_ input: Input) throws {
        for line in try input.wholeInput.lines {
            let words = line.trimmingCharacters(in: CharacterSet(charactersIn: ".")).split(separator: " ")
            guard words.count == 11, let amount = Int(words[3]) else { throw ParseError(line) }
            happiness[String(words[0]), default: [:]][String(words[10])] = words[2] == "gain" ? amount : -amount
        }
    }

    private func bestArrangement(guests: [String]) -> Int {
        guard let host = guests.first else { return 0 }
        func sharedHappiness(_ left: String, _ right: String) -> Int {
            (happiness[left]?[right] ?? 0) + (happiness[right]?[left] ?? 0)
        }
        return Array(guests.dropFirst()).permutations().maxValue { others in
            var previous = host, total = 0
            for guest in others {
                total += sharedHappiness(previous, guest)
                previous = guest
            }
            return total + sharedHappiness(previous, host)
        } ?? 0
    }

    public func solvePart1() -> Int { bestArrangement(guests: Array(happiness.keys)) }
    public func solvePart2() -> Int { bestArrangement(guests: [""] + happiness.keys) }
}
