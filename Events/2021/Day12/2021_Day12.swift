public final class AoC_2021_Day12: Puzzle {
    private let passages: [Cave: Set<Cave>]

    public convenience init(_ input: Input) throws {
        try self.init(input.wholeInput)
    }

    public convenience init(_ inputFileURL: URL) throws {
        try self.init(.contentsOfFile(inputFileURL))
    }

    public init(_ contents: String) {
        var passages: [Cave: Set<Cave>] = [:]
        for line in contents.lines {
            let caves = line.split(separator: "-").map(Cave.init)
            passages[caves[0], default: []].insert(caves[1])
            passages[caves[1], default: []].insert(caves[0])
        }
        self.passages = passages
    }

    public func solvePart1() -> Int {
        pathsToEnd(canRevisitSmallCave: false)
    }

    public func solvePart2() -> Int {
        pathsToEnd(canRevisitSmallCave: true)
    }

    private func pathsToEnd(canRevisitSmallCave: Bool) -> Int {
        let start = Visit(cave: .start, canRevisitSmallCave: canRevisitSmallCave)
        return memoizedValue(for: start) { [passages] visit, pathsFrom in
            passages[visit.cave, default: []].sum { neighbor in
                if neighbor == .end { return 1 }
                return visit.entering(neighbor).map(pathsFrom) ?? 0
            }
        }
    }

    private enum Cave: Hashable {
        case start, end, small(String), large(String)

        init(_ name: Substring) {
            switch name {
                case "start": self = .start
                case "end": self = .end
                default: self = name.allSatisfy(\.isLowercase) ? .small(String(name)) : .large(String(name))
            }
        }
    }

    private struct Visit: Hashable {
        var cave: Cave
        var smallCaves: Set<Cave> = []
        var canRevisitSmallCave: Bool

        func entering(_ neighbor: Cave) -> Visit? {
            guard neighbor != .start else { return nil }
            var next = self
            next.cave = neighbor
            if case .small = neighbor, !next.smallCaves.insert(neighbor).inserted {
                guard canRevisitSmallCave else { return nil }
                next.canRevisitSmallCave = false
            }
            return next
        }
    }
}
