import Utils

public final class AoC_2016_Day9 {
    private let file: [UInt8]
    public init(_ input: Input) throws {
        file = Array(try input.wholeInput.filter { !$0.isWhitespace }.utf8)
    }

    private func length(of range: Range<Int>, recursive: Bool) -> Int {
        var index = range.lowerBound, total = 0
        while index < range.upperBound {
            guard file[index] == UInt8(ascii: "(") else { index += 1; total += 1; continue }
            let end = file[index..<range.upperBound].firstIndex(of: UInt8(ascii: ")"))!
            let marker = String(decoding: file[index + 1..<end], as: UTF8.self).integers
            let repeated = (end + 1)..<(end + 1 + marker[0])
            total += marker[1] * (recursive ? length(of: repeated, recursive: true) : repeated.count)
            index = repeated.upperBound
        }
        return total
    }

    public func solvePart1() -> Int { length(of: file.indices, recursive: false) }
    public func solvePart2() -> Int { length(of: file.indices, recursive: true) }
}
