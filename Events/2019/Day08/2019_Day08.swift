import Algorithms
import Utils

public final class AoC_2019_Day8 {
    private let image: [Int]

    public init(_ input: Input) throws { image = try input.wholeInput.compactMap(\.wholeNumberValue) }

    public func solvePart1(width: Int, height: Int) -> Int {
        let counts = image.chunks(ofCount: width * height).map { $0.frequencies() }
        guard let layer = counts.min(by: { $0[0, default: 0] }) else { return 0 }
        return layer[1, default: 0] * layer[2, default: 0]
    }

    package func pixels(width: Int, height: Int) -> [Int] {
        let size = width * height
        return (0..<size).map { pixel in
            stride(from: pixel, to: image.count, by: size).lazy.map { self.image[$0] }.first { $0 != 2 } ?? 2
        }
    }

    public func solvePart2(width: Int, height: Int) -> String {
        let visible = pixels(width: width, height: height)
        let rows = visible.chunks(ofCount: width).map { row in row.map { $0 == 1 ? "#" : "." }.joined() }
        return BlockLetters4x6.read((width + 1) / 5, from: rows)
    }
}
