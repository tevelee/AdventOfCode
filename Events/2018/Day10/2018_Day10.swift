import Utils

public final class AoC_2018_Day10 {
    private struct Light {
        let start, velocity: SIMD2<Int>
        func position(at time: Int) -> SIMD2<Int> { start &+ velocity &* SIMD2(repeating: time) }
    }
    private let lights: [Light]

    public init(_ input: Input) throws {
        lights = try input.wholeInput.lines.map { line in
            let values = line.integers
            guard values.count == 4 else { throw ParseError() }
            return Light(start: .init(values[0], values[1]), velocity: .init(values[2], values[3]))
        }
        guard !lights.isEmpty else { throw ParseError() }
    }

    private func spread(at time: Int) -> Int {
        let points = lights.map { $0.position(at: time) }
        let x = points.minAndMaxValues(of: \.x)!, y = points.minAndMaxValues(of: \.y)!
        return x.max - x.min + y.max - y.min
    }

    private lazy var alignment: Int = {
        // Both spans are convex in time. Find the first second when they stop shrinking.
        var lower = 0, upper = 1
        while spread(at: upper + 1) < spread(at: upper) { upper *= 2 }
        while lower < upper {
            let time = (lower + upper) / 2
            if spread(at: time + 1) < spread(at: time) { lower = time + 1 }
            else { upper = time }
        }
        return lower
    }()

    public func solvePart2() -> Int { alignment }

    public func solvePart1() -> String {
        let points = Set(lights.map { $0.position(at: alignment) })
        let x = points.minAndMaxValues(of: \.x)!, y = points.minAndMaxValues(of: \.y)!
        let columns = Set(points.map(\.x))
        var letters: [String] = [], column = x.min
        while column <= x.max {
            guard columns.contains(column) else { column += 1; continue }
            let start = column
            while columns.contains(column) { column += 1 }
            let glyph = (y.min...y.max).map { row in
                String((start..<column).map { points.contains(SIMD2($0, row)) ? "#" : "." } as [Character])
            }
            letters.append(Self.alphabet[glyph.joined(separator: "/")] ?? glyph.joined(separator: "\n"))
        }
        return letters.joined()
    }

    // The sample uses eight rows; the larger sky messages use ten.
    private static let alphabet = [
        "#...#/#...#/#...#/#####/#...#/#...#/#...#/#...#": "H",
        "###/.#./.#./.#./.#./.#./.#./###": "I",
        "..##../.#..#./#....#/#....#/#....#/######/#....#/#....#/#....#/#....#": "A",
        "#####./#....#/#....#/#....#/#####./#....#/#....#/#....#/#....#/#####.": "B",
        ".####./#....#/#...../#...../#...../#...../#...../#...../#....#/.####.": "C",
        "######/#...../#...../#...../#####./#...../#...../#...../#...../######": "E",
        "######/#...../#...../#...../#####./#...../#...../#...../#...../#.....": "F",
        ".####./#....#/#...../#...../#...../#..###/#....#/#....#/#...##/.###.#": "G",
        "#....#/#....#/#....#/#....#/######/#....#/#....#/#....#/#....#/#....#": "H",
        "...###/....#./....#./....#./....#./....#./....#./#...#./#...#./.###..": "J",
        "#....#/#...#./#..#../#.#.../##..../##..../#.#.../#..#../#...#./#....#": "K",
        "#...../#...../#...../#...../#...../#...../#...../#...../#...../######": "L",
        "#....#/##...#/##...#/#.#..#/#.#..#/#..#.#/#..#.#/#...##/#...##/#....#": "N",
        "#####./#....#/#....#/#....#/#####./#...../#...../#...../#...../#.....": "P",
        "#####./#....#/#....#/#....#/#####./#..#../#...#./#...#./#....#/#....#": "R",
        "#....#/#....#/.#..#./.#..#./..##../..##../.#..#./.#..#./#....#/#....#": "X",
        "######/.....#/.....#/....#./...#../..#.../.#..../#...../#...../######": "Z"
    ]
}
