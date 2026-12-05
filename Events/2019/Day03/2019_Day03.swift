import Utils

public final class AoC_2019_Day3 {
    private typealias Point = SIMD2<Int>
    private let crossings: [(distance: Int, steps: Int)]

    public init(_ input: Input) throws {
        let (first, second) = try input.wholeInput.lines.elements()
        let firstVisit = try Self.trace(first)
        crossings = try Self.trace(second).compactMap { point, steps in
            firstVisit[point].map { (abs(point.x) + abs(point.y), $0 + steps) }
        }
    }

    private static func trace(_ wire: String) throws -> [Point: Int] {
        var visits: [Point: Int] = [:]
        var position = Point.zero
        var steps = 0
        for segment in wire.split(separator: ",") {
            guard let length = Int(segment.dropFirst()), length >= 0 else { throw ParseError() }
            let direction: Point = switch segment.first {
            case "U": Point(0, 1)
            case "D": Point(0, -1)
            case "L": Point(-1, 0)
            case "R": Point(1, 0)
            default: throw ParseError()
            }
            for _ in 0..<length {
                position &+= direction
                steps += 1
                if position != .zero, visits[position] == nil { visits[position] = steps }
            }
        }
        return visits
    }

    public func solvePart1() -> Int { crossings.minValue(of: \.distance) ?? 0 }
    public func solvePart2() -> Int { crossings.minValue(of: \.steps) ?? 0 }
}
