import RegexBuilder
import Utils

public final class AoC_2026_Day7: Puzzle {
    private var locations: LinearSystem<String>

    public init(_ input: Input) throws {
        locations = try LinearSystem(dimensions: 2) { position in
            for line in try input.wholeInput.lines {
                let (location, instruction) = try Instruction.parse(line)
                switch instruction {
                    case let .at(point):
                        position(location) == point
                    case let .offset(delta, from: origin):
                        position(location) == position(origin) + delta
                    case let .between(first, second):
                        2 * position(location) == position(first) + position(second)
                }
            }
        }
    }

    public func solvePart1() throws(SolutionError) -> String {
        try coordinates(of: "SHOVEL")
    }

    public func solvePart2() throws(SolutionError) -> String {
        try coordinates(of: "X")
    }

    private func coordinates(of name: String) throws(SolutionError) -> String {
        switch locations.solution(for: name) {
            case let .unique(values): return values.map(\.description).joined(separator: ",")
            case .underdetermined: throw SolutionError("Cannot uniquely locate \(name)")
            case .inconsistent: throw SolutionError("Conflicting instructions for \(name)")
            case .nonintegral: throw SolutionError("Nonintegral coordinates for \(name)")
        }
    }
}

private enum Instruction {
    case at(SIMD2<Int>)
    case offset(SIMD2<Int>, from: String)
    case between(String, String)

    static func parse(_ line: String) throws(ParseError) -> (name: String, instruction: Self) {
        guard let match = line.wholeMatch(of: regex),
              let instruction = match.firstCapture(of: Self.self) else {
            throw ParseError("Invalid location instruction: \(line)")
        }
        return (match.1, instruction)
    }

    private nonisolated(unsafe) static let regex = Regex {
        let locationName = Capture(/[A-Z]+/) { String($0) }
        let integer = integerCapture(matching: /[+-]?[0-9]+/)
        let coordinates = Capture {
            integer
            ","
            integer
        } fromCaptures: { _, x, y in
            SIMD2(x, y)
        }

        locationName
        " is "
        ChoiceOf {
            Capture {
                "at "
                coordinates
            } fromCaptures: { _, point in
                Instruction.at(point)
            }
            Capture {
                coordinates
                " from "
                locationName
            } fromCaptures: { _, offset, source in
                Instruction.offset(offset, from: source)
            }
            Capture {
                "between "
                locationName
                " and "
                locationName
            } fromCaptures: { _, first, second in
                Instruction.between(first, second)
            }
        }
    }
}
