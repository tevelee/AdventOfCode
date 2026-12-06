import AoC_2019
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2019_Day3

extension Year2019 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day3 {
        private let example: Input = """
        R8,U5,L5,D3
        U7,R6,D4,L4
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 6)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 30)
        }

        private let secondExample: Input = """
        R75,D30,R83,U83,L12,D49,R71,U7,L72
        U62,R66,U55,R34,D71,R55,D58,R83
        """

        @Test
        func secondClosestIntersection() throws {
            let problem = try CurrentPuzzle(secondExample)
            #expect(problem.solvePart1() == 159)
        }

        @Test
        func secondFewestSteps() throws {
            let problem = try CurrentPuzzle(secondExample)
            #expect(problem.solvePart2() == 610)
        }

        private let thirdExample: Input = """
        R98,U47,R26,D63,R33,U87,L62,D20,R33,U53,R51
        U98,R91,D20,R16,D67,R40,U7,R15,U6,R7
        """

        @Test
        func thirdClosestIntersection() throws {
            let problem = try CurrentPuzzle(thirdExample)
            #expect(problem.solvePart1() == 135)
        }

        @Test
        func thirdFewestSteps() throws {
            let problem = try CurrentPuzzle(thirdExample)
            #expect(problem.solvePart2() == 410)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 2180)
            #expect(problem.solvePart2() == 112_316)
        }
    }
}
