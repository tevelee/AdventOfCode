
public final class AoC_2021_Day7: Puzzle {
    private let positions: [Int]

    public convenience init(_ input: Input) throws {
        self.init(try input.wholeInput)
    }

    public convenience init(_ inputFileURL: URL) throws {
        try self.init(.contentsOfFile(inputFileURL))
    }

    public init(_ contents: String) {
        positions = contents
            .trimmingCharacters(in: .newlines)
            .split(separator: ",")
            .map(String.init)
            .compactMap(Int.init)
    }

    public func solvePart1() -> Int {
        guard !positions.isEmpty else { return 0 }
        let median = positions.sorted()[positions.count / 2]
        return positions.sum { abs(median - $0) }
    }

    public func solvePart2() -> Int {
        guard !positions.isEmpty else { return 0 }
        // The minimum triangular fuel cost lies at one of the integers bracketing the mean.
        let (mean, remainder) = positions.sum().quotientAndRemainder(dividingBy: positions.count)
        func fuel(to destination: Int) -> Int {
            positions.sum { position in
                let distance = abs(position - destination)
                return distance * (distance + 1) / 2
            }
        }
        return min(fuel(to: mean), fuel(to: mean + remainder.signum()))
    }
}
