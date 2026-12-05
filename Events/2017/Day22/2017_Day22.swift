import Utils

public final class AoC_2017_Day22 {
    private enum State { case clean, weakened, infected, flagged }
    private let initial: [SIMD2<Int>: State]

    public init(_ input: Input) throws {
        let rows = try input.wholeInput.lines.map(Array.init)
        var infected: [SIMD2<Int>: State] = [:]
        for (y, row) in rows.enumerated() {
            for x in row.indices where row[x] == "#" {
                infected[SIMD2(x - row.count / 2, y - rows.count / 2)] = .infected
            }
        }
        initial = infected
    }

    public func solvePart1(bursts: Int) -> Int { infections(after: bursts, evolved: false) }
    public func solvePart2(bursts: Int) -> Int { infections(after: bursts, evolved: true) }

    private func infections(after bursts: Int, evolved: Bool) -> Int {
        var nodes = initial, position = SIMD2<Int>.zero, direction = SIMD2(0, -1), count = 0
        for _ in 0..<bursts {
            switch nodes[position] ?? .clean {
            case .clean:
                direction = SIMD2(direction.y, -direction.x)
                nodes[position] = evolved ? .weakened : .infected
                if !evolved { count += 1 }
            case .weakened:
                nodes[position] = .infected
                count += 1
            case .infected:
                direction = SIMD2(-direction.y, direction.x)
                nodes[position] = evolved ? .flagged : nil
            case .flagged:
                direction = .zero &- direction
                nodes[position] = nil
            }
            position = position &+ direction
        }
        return count
    }
}
