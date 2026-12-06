import AoC_2023
import Testing

private typealias CurrentPuzzle = AoC_2023_Day8

extension Year2023 {
    struct Day8 {
        @Test
        func part1_intro1() throws {
            let problem = try CurrentPuzzle("""
            RL

            AAA = (BBB, CCC)
            BBB = (DDD, EEE)
            CCC = (ZZZ, GGG)
            DDD = (DDD, DDD)
            EEE = (EEE, EEE)
            GGG = (GGG, GGG)
            ZZZ = (ZZZ, ZZZ)
            """)
            #expect(problem.solvePart1() == 2)
        }

        @Test
        func part1_intro2() throws {
            let problem = try CurrentPuzzle("""
            LLR

            AAA = (BBB, BBB)
            BBB = (AAA, ZZZ)
            ZZZ = (ZZZ, ZZZ)
            """)
            #expect(problem.solvePart1() == 6)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle("""
            LR

            11A = (11B, XXX)
            11B = (XXX, 11Z)
            11Z = (11B, XXX)
            22A = (22B, XXX)
            22B = (22C, 22C)
            22C = (22Z, 22Z)
            22Z = (22B, 22B)
            XXX = (XXX, XXX)
            """)
            #expect(problem.solvePart2() == 6)
        }

        @Test
        func part2_cyclesWithDifferentArrivalOffsets() throws {
            let problem = try CurrentPuzzle("""
            L

            11A = (11B, 11B)
            11B = (11Z, 11Z)
            11Z = (11A, 11A)
            22A = (22B, 22B)
            22B = (22C, 22C)
            22C = (22Z, 22Z)
            22Z = (22A, 22A)
            """)
            #expect(problem.solvePart2() == 11)
        }

        @Test
        func ghostsCanMeetMidPassBeforeTheCycle() throws {
            let problem = try CurrentPuzzle("""
            LRR

            11A = (11Z, 11A)
            11Z = (11Z, XXX)
            22A = (22Z, 22A)
            22Z = (22Z, XXX)
            XXX = (XXX, XXX)
            """)
            #expect(problem.solvePart2() == 1)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 14_893)
            #expect(problem.solvePart2() == 10_241_191_004_509)
        }
    }
}
