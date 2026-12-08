import Utils
import Foundation

public final class AoC_2026_Day8: Puzzle {
    private let seed: [Character]
    private let passwordStartOffset: Int
    private let passwordLength: Int

    public init(_ input: Input) throws {
        let parameters = #/
        Seed:\ (?<seed>[A-Za-z]+)\R
        Password\ start:\ (?<start>[0-9]+)\R
        Password\ length:\ (?<length>[0-9]+)\R?
        /#
        let match = try parameters.parse(input.wholeInput, as: "password parameters")
        guard let start = Int(match.start), let length = Int(match.length) else {
            throw ParseError()
        }
        seed = Array(match.seed)
        passwordStartOffset = start - 1
        passwordLength = length
    }

    public func solvePart1() -> String {
        password(at: passwordStartOffset)
    }

    public func solvePart2() -> String {
        password(at: passwordStartOffset + 100_000_000_000_000)
    }

    private func password(at initialOffset: Int) -> String {
        String((0 ..< passwordLength).map { offset in
            character(at: initialOffset + offset)
        })
    }

    private func character(at index: Int) -> Character {
        if index < seed.count { return seed[index] }

        // length = start + (i*(i+1))/2
        // 0 = i^2 + i - 2 * start - 2 * length
        // i = (-1 +- sqrt(1+4*(2 * start + 2 * length))) / 2
        // i = (−1 + sqrt(1 + 8 * (length − start))) / 2
        let distance = Double(index - seed.count)
        let iteration = 1 + Int((sqrt(1 + 8 * distance) - 1) / 2)
        let blockStart = seed.count + iteration * (iteration - 1) / 2
        let offset = index - blockStart
        return character(at: 2 * (iteration - 1) - offset)
    }
}
