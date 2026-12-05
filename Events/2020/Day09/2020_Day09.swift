import Algorithms

public final class AoC_2020_Day9 {
    private let numbers: [Int]

    public init(_ input: Input) throws {
        numbers = try input.wholeInput.integers
    }

    public convenience init(_ inputFileURL: URL) throws {
        try self.init(.contentsOfFile(inputFileURL))
    }

    private func canSum(to number: Int, in window: ArraySlice<Int>) -> Bool {
        var seen: Set<Int> = []
        for term in window {
            let complement = number - term
            if term != complement, seen.contains(complement) { return true }
            seen.insert(term)
        }
        return false
    }

    package func isValidNext(_ number: Int, preambleLength: Int) -> Bool {
        canSum(to: number, in: numbers.suffix(preambleLength))
    }

    public func solvePart1(preambleLength: Int) -> Int {
        for index in numbers.indices.dropFirst(preambleLength) {
            let window = numbers[(index - preambleLength)..<index]
            if !canSum(to: numbers[index], in: window) { return numbers[index] }
        }
        return 0
    }

    public func solvePart2(preambleLength: Int) -> Int {
        let invalid = solvePart1(preambleLength: preambleLength)
        var prefixSum = 0
        var firstIndexAfterSum = [0: 0]
        for (end, number) in numbers.enumerated() {
            prefixSum += number
            if let start = firstIndexAfterSum[prefixSum - invalid], start < end,
               let bounds = numbers[start...end].minAndMax() {
                return bounds.min + bounds.max
            }
            if firstIndexAfterSum[prefixSum] == nil { firstIndexAfterSum[prefixSum] = end + 1 }
        }
        return 0
    }
}
