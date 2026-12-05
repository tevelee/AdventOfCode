import Utils

public final class AoC_2015_Day6 {
    private let input: Input
    public init(_ input: Input) { self.input = input }

    private enum Instruction {
        case on, off, toggle

        init(_ line: String) throws {
            if line.hasPrefix("turn on ") { self = .on }
            else if line.hasPrefix("turn off ") { self = .off }
            else if line.hasPrefix("toggle ") { self = .toggle }
            else { throw ParseError(line) }
        }

        func switchLight(_ light: Int) -> Int {
            switch self { case .on: 1; case .off: 0; case .toggle: 1 - light }
        }

        func adjustBrightness(_ light: Int) -> Int {
            switch self { case .on: light + 1; case .off: max(0, light - 1); case .toggle: light + 2 }
        }
    }

    private func total(applying update: (Instruction, Int) -> Int) async throws -> Int {
        let side = 1000
        var lights = [Int](repeating: 0, count: side * side)
        for try await line in input.lines {
            let instruction = try Instruction(line)
            let (left, top, right, bottom) = try line.integers.elements()
            guard 0 <= left, left <= right, right < side, 0 <= top, top <= bottom, bottom < side else { throw ParseError(line) }
            for row in top...bottom {
                for index in (row * side + left)...(row * side + right) {
                    lights[index] = update(instruction, lights[index])
                }
            }
        }
        return lights.sum()
    }

    public func solvePart1() async throws -> Int { try await total { $0.switchLight($1) } }
    public func solvePart2() async throws -> Int { try await total { $0.adjustBrightness($1) } }
}
