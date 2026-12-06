private import Collections
import Utils

public final class AoC_2023_Day15: Puzzle {
    private let steps: AnyAsyncSequence<[Character]>

    public init(_ input: Input) {
        steps = input.characters.filter { $0 != "\n" }.split(by: ",").eraseToAnyAsyncSequence()
    }

    public func solvePart1() async throws -> Int {
        try await steps.sum(of: hash)
    }

    public func solvePart2() async throws -> Int {
        var boxes: [Int: OrderedDictionary<String, Int>] = [:]
        for try await step in steps {
            if let index = step.firstIndex(of: "-") {
                let label = String(step[..<index])
                boxes[hash(for: label), default: [:]][label] = nil
            } else if let index = step.firstIndex(of: "="), let focalLength = step[index + 1].wholeNumberValue {
                let label = String(step[..<index])
                boxes[hash(for: label), default: [:]][label] = focalLength
            }
        }
        return boxes.sum { boxIndex, lenses in
            lenses.values.enumerated().sum { offset, focalLength in
                (boxIndex + 1) * (offset + 1) * focalLength
            }
        }
    }

    private func hash(for characters: some Sequence<Character>) -> Int {
        characters.compactMap(\.asciiValue).reduce(0) { result, character in
            (result + Int(character)) * 17 % 256
        }
    }
}
