import Utils

public final class AoC_2015_Day16 {
    private let input: Input
    private static let readings = ["children": 3, "cats": 7, "samoyeds": 2, "pomeranians": 3,
                                   "akitas": 0, "vizslas": 0, "goldfish": 5, "trees": 3, "cars": 2, "perfumes": 1]

    public init(_ input: Input) { self.input = input }

    private func sue(matching agrees: (String, Int, Int) -> Bool) async throws -> Int {
        for try await line in input.lines {
            let words = line.split { " :, ".contains($0) }
            guard words.count >= 2, words.count.isMultiple(of: 2), let id = Int(words[1]) else { throw ParseError(line) }
            let matches = try stride(from: 2, to: words.count, by: 2).allSatisfy { index in
                let name = String(words[index])
                guard let reading = Self.readings[name], let count = Int(words[index + 1]) else { throw ParseError(line) }
                return agrees(name, count, reading)
            }
            if matches { return id }
        }
        return 0
    }

    public func solvePart1() async throws -> Int { try await sue { _, count, reading in count == reading } }

    public func solvePart2() async throws -> Int {
        try await sue { name, count, reading in
            switch name {
            case "cats", "trees": count > reading
            case "pomeranians", "goldfish": count < reading
            default: count == reading
            }
        }
    }
}
