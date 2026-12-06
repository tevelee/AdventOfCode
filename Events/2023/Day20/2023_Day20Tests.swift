import AoC_2023
import Testing

private typealias CurrentPuzzle = AoC_2023_Day20

extension Year2023 {
    struct Day20 {
        @Test
        func part1_intro1() throws {
            let problem = try CurrentPuzzle(#"""
            broadcaster -> a, b, c
            %a -> b
            %b -> c
            %c -> inv
            &inv -> a
            """#)
            #expect(problem.solvePart1() == 32_000_000)
        }

        @Test
        func part1_intro2() throws {
            let problem = try CurrentPuzzle(#"""
            broadcaster -> a
            %a -> inv, con
            &inv -> b
            %b -> con
            &con -> output
            """#)
            #expect(problem.solvePart1() == 11_687_500)
        }

        @Test
        func part1_eachRunCountsItsOwnPulses() throws {
            let problem = try CurrentPuzzle("broadcaster -> a\n%a -> out")
            #expect(problem.solvePart1() == 1_250_000)
            #expect(problem.solvePart1() == 1_250_000)
        }

        @Test
        func part1_onlyLowPulses() throws {
            let problem = try CurrentPuzzle("broadcaster -> out")
            #expect(problem.solvePart1() == 0)
        }

        @Test
        func broadcasterDeliversLowOnTheFirstPress() throws {
            let problem = try CurrentPuzzle("broadcaster -> rx")
            #expect(problem.solvePart2() == 1)
        }

        @Test
        func eachPartStartsWithTheFlipFlopOff() throws {
            let problem = try CurrentPuzzle("broadcaster -> a\n%a -> rx")
            #expect(problem.solvePart2() == 2)
            #expect(problem.solvePart1() == 1_250_000)
            #expect(problem.solvePart2() == 2)
        }

        @Test
        func conjunctionRemembersHighFromAnEarlierPress() throws {
            let problem = try CurrentPuzzle("""
            broadcaster -> a, b
            %a -> gate
            %b -> c
            %c -> gate
            &gate -> rx
            """)
            #expect(problem.solvePart2() == 3)
        }

        @Test
        func receiverNeverGetsALowPulse() throws {
            let problem = try CurrentPuzzle("broadcaster -> gate\n&gate -> rx")
            #expect(problem.solvePart2() == 0)
        }

        @Test
        func independentCountersAlignAfterThreeAndSevenPressCycles() throws {
            let problem = try CurrentPuzzle("""
            broadcaster -> a, x
            %a -> b, ca
            %b -> ca
            &ca -> a, ia
            &ia -> gate
            %x -> y, cx
            %y -> z, cx
            %z -> cx
            &cx -> x, ix
            &ix -> gate
            &gate -> rx
            """)
            #expect(problem.solvePart2() == 21)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 814_934_624)
            #expect(problem.solvePart2() == 228_282_646_835_717)
        }
    }
}
