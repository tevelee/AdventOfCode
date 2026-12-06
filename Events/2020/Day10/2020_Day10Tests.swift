import AoC_2020
import Testing

private typealias CurrentPuzzle = AoC_2020_Day10

extension Year2020 {
    struct Day10 {
        private let example: Input = """
        16
        10
        15
        5
        1
        11
        7
        19
        6
        12
        4
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 35)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 8)
        }

        private let largerExample: Input = """
        28
        33
        18
        42
        31
        14
        46
        20
        48
        47
        24
        23
        49
        45
        19
        38
        39
        11
        1
        32
        25
        35
        8
        17
        7
        9
        4
        2
        34
        10
        3
        """

        @Test
        func largerJoltageDifferences() throws {
            let problem = try CurrentPuzzle(largerExample)
            #expect(problem.solvePart1() == 220)
        }

        @Test
        func largerArrangementCount() throws {
            let problem = try CurrentPuzzle(largerExample)
            #expect(problem.solvePart2() == 19_208)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 2775)
            #expect(problem.solvePart2() == 518_344_341_716_992)
        }
    }
}
