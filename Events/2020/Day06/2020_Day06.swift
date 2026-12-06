
public final class AoC_2020_Day6: Puzzle {
    let groups: [[Set<Character>]]

    public init(_ input: Input) throws {
        groups = try input.wholeInput.paragraphs.map { group in
            group.map(Set.init)
        }
    }

    public convenience init(_ inputFileURL: URL) throws {
        try self.init(.contentsOfFile(inputFileURL))
    }

    public func solvePart1() -> Int {
        groups.sum { group in
            group.reduce { $0.union($1) }?.count ?? 0
        }
    }

    public func solvePart2() -> Int {
        groups.sum { group in
            group.reduce { $0.intersection($1) }?.count ?? 0
        }
    }
}
