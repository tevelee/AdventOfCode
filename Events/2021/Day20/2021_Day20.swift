public final class AoC_2021_Day20: Puzzle {
    private let enhancement: [Int]
    private let inputImage: Image
    private lazy var imageAfterTwoSteps = inputImage.enhanced(using: enhancement, times: 2)

    public convenience init(_ input: Input) throws {
        self.init(try input.wholeInput)
    }

    public convenience init(_ inputFileURL: URL) throws {
        try self.init(.contentsOfFile(inputFileURL))
    }

    public init(_ input: String) {
        let sections = input.paragraphs
        enhancement = sections[0].joined().map { $0 == "#" ? 1 : 0 }
        precondition(enhancement.count == 512)
        inputImage = Image(pixels: sections[1].map { row in row.map { $0 == "#" ? 1 : 0 } }, background: 0)
    }

    public func solvePart1() -> Int {
        imageAfterTwoSteps.litPixelCount
    }

    public func solvePart2() -> Int {
        imageAfterTwoSteps.enhanced(using: enhancement, times: 50 - 2).litPixelCount
    }

    private struct Image {
        let pixels: [[Int]]
        let background: Int

        var litPixelCount: Int {
            pixels.sum { $0.sum() }
        }

        func enhanced(using algorithm: [Int], times steps: Int) -> Image {
            iterate(from: self, times: steps) { $0.enhanced(using: algorithm) }
        }

        private func enhanced(using algorithm: [Int]) -> Image {
            let width = pixels[0].count + 2
            let backgroundRow = Array(repeating: background * 7, count: width)
            var top = backgroundRow
            var middle = backgroundRow
            var result: [[Int]] = []
            for row in -1..<pixels.count + 1 {
                var bottom = backgroundRow
                if pixels.indices.contains(row + 1) {
                    let padded = [background, background] + pixels[row + 1] + [background, background]
                    for column in 0..<width {
                        bottom[column] = padded[column] * 4 + padded[column + 1] * 2 + padded[column + 2]
                    }
                }
                // Three rows of three binary digits form the enhancement index.
                result.append((0..<width).map { column in
                    algorithm[top[column] * 64 + middle[column] * 8 + bottom[column]]
                })
                (top, middle) = (middle, bottom)
            }
            return Image(pixels: result, background: algorithm[background == 0 ? 0 : 511])
        }
    }
}
