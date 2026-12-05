import Utils

public final class AoC_2016_Day8 {
    private let input: Input
    public init(_ input: Input) { self.input = input }

    private func display(width: Int, height: Int) async throws -> [[Bool]] {
        var screen = Array(repeating: Array(repeating: false, count: width), count: height)
        for try await line in input.lines {
            let (a, b) = try line.integers.elements()
            if line.hasPrefix("rect ") {
                for y in 0..<b { for x in 0..<a { screen[y][x] = true } }
            } else if line.hasPrefix("rotate row ") {
                let row = screen[a]
                for x in 0..<width { screen[a][(x + b) % width] = row[x] }
            } else if line.hasPrefix("rotate column ") {
                let column = screen.map { $0[a] }
                for y in 0..<height { screen[(y + b) % height][a] = column[y] }
            } else { throw ParseError(line) }
        }
        return screen
    }

    public func solvePart1(width: Int, height: Int) async throws -> Int {
        try await display(width: width, height: height).sum { $0.count(where: { $0 }) }
    }

    package func render(width: Int, height: Int) async throws -> String {
        try await display(width: width, height: height).map { String($0.map { $0 ? "#" : "." }) }.joined(separator: "\n")
    }

    public func solvePart2(width: Int, height: Int) async throws -> String {
        let pixels = try await display(width: width, height: height)
        return BlockLetters4x6.read(width / 5) { x, y in pixels.indices.contains(y) && pixels[y][x] }
    }
}
