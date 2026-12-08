import RegexBuilder
import Testing
import Utils

private struct RegexTests {
    @Test
    func nestedCaptureTransformsTypedFieldsWithinItsBounds() throws {
        let pair = Regex {
            "["
            Capture {
                integerCapture()
                ","
                integerCapture()
            } fromCaptures: { _, x, y in SIMD2(x, y) }
            "]"
        }
        #expect(try pair.parse("[12,3]", as: "pair").1 == SIMD2(12, 3))
        #expect("[12,3x]".wholeMatch(of: pair) == nil)
    }

    @Test
    func requiredRecordPreservesNamedCaptures() throws {
        let valve = /Valve (?<name>[A-Z]+)/
        #expect(try valve.parse("Valve AA", as: "valve").name == "AA")
        #expect(throws: ParseError.self) { try valve.parse("Valve AA!", as: "valve") }
        #expect(throws: ParseError.self) { try valve.parse("open Valve AA", as: "valve") }
    }

    @Test
    func firstCaptureSelectsFromTheMatchingAlternative() throws {
        let pattern = ChoiceOf {
            Capture("one") { _ in 1 }
            Regex {
                integerCapture()
                ","
                integerCapture()
            }
            "none"
        }

        let pair = try #require("2,3".wholeMatch(of: pattern))
        #expect(pair.firstCapture(of: Int.self) == 2)
        #expect(pair.firstCapture(of: Substring.self) == nil)
        let none = try #require("none".wholeMatch(of: pattern))
        #expect(none.firstCapture(of: Int.self) == nil)
    }

    @Test
    func initializerReceivesOnlyCapturesInDeclarationOrder() throws {
        struct Motion: Equatable {
            let direction: Substring
            let steps: Int
            let unit: Substring?
        }
        let motion = Regex {
            #/([UDLR]) /#
            integerCapture()
            /(?: (steps))?/
        }

        let withoutUnit = try motion.parse("R 12", as: "motion", using: dropFirst(Motion.init))
        let withUnit = try motion.parse("L 3 steps", as: "motion", using: dropFirst(Motion.init))
        #expect(withoutUnit == Motion(direction: "R", steps: 12, unit: nil))
        #expect(withUnit == Motion(direction: "L", steps: 3, unit: "steps"))
        #expect(throws: ParseError.self) {
            try motion.parse("R 12!", as: "motion", using: dropFirst(Motion.init))
        }
    }

    @Test
    func integerCapturesRespectTheirGrammarAndRange() throws {
        let pair = Regex {
            integerCapture()
            ","
            integerCapture(matching: /[+-]?[0-9]+/)
        }

        let (_, first, second) = try pair.parse("007,\(Int.min)", as: "pair")
        #expect(first == 7 && second == Int.min)
        #expect(try pair.parse("0,+2", as: "pair").2 == 2)
        for source in ["-1,2", "+1,2", "1,", "1, 2", "\(Int.max)0,2"] {
            #expect(throws: ParseError.self) { try pair.parse(source, as: "pair") }
        }
    }

    @Test
    func optionalBranchLeavesBothIntegerCapturesAbsent() throws {
        let number = integerCapture(matching: /[0-9]{1,3}/)
        let pair = Regex {
            number
            ","
            number
        }
        let value = Regex {
            ChoiceOf {
                "empty"
                pair
            }
        }

        let (_, left, right) = try value.parse("empty", as: "value")
        #expect(left == nil && right == nil)
        #expect(try value.parse("3,42", as: "value").2 == 42)
        #expect(throws: ParseError.self) { try value.parse("3,1234", as: "value") }
    }
}
