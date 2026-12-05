import Utils

public final class AoC_2018_Day6 {
    private let sites: [SIMD2<Int>]
    private let columns, rows: ClosedRange<Int>

    public init(_ input: Input) throws {
        sites = try input.wholeInput.lines.map { line in
            let (x, y) = try line.integers.elements()
            return SIMD2(x, y)
        }
        guard let x = sites.minAndMaxValues(of: \.x), let y = sites.minAndMaxValues(of: \.y) else { throw ParseError() }
        columns = x.min...x.max
        rows = y.min...y.max
    }

    package func totalDistance(x: Int, y: Int) -> Int {
        sites.sum { abs(x - $0.x) + abs(y - $0.y) }
    }

    public func solvePart1() -> Int {
        var areas = Array(repeating: 0, count: sites.count), infinite: Set<Int> = []
        for y in rows {
            for x in columns {
                var nearest: Int?, shortest = Int.max
                for (id, site) in sites.enumerated() {
                    let distance = abs(x - site.x) + abs(y - site.y)
                    if distance < shortest { shortest = distance; nearest = id }
                    else if distance == shortest { nearest = nil }
                }
                guard let nearest else { continue }
                areas[nearest] += 1
                if x == columns.lowerBound || x == columns.upperBound || y == rows.lowerBound || y == rows.upperBound {
                    infinite.insert(nearest)
                }
            }
        }
        return areas.indices.filter { !infinite.contains($0) }.maxValue { areas[$0] } ?? 0
    }

    public func solvePart2(distanceLimit: Int) -> Int {
        guard distanceLimit > 0 else { return 0 }
        let margin = distanceLimit / sites.count
        let horizontal = (columns.lowerBound - margin...columns.upperBound + margin).map { x in sites.sum { abs(x - $0.x) } }
        let vertical = (rows.lowerBound - margin...rows.upperBound + margin).map { y in sites.sum { abs(y - $0.y) } }
        return horizontal.sum { dx in vertical.count { dx + $0 < distanceLimit } }
    }
}
