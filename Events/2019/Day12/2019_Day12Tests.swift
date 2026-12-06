import AoC_2019
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2019_Day12

extension Year2019 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day12 {
        private let example: Input = """
        <x=-1, y=0, z=2>
        <x=2, y=-10, z=-7>
        <x=4, y=-8, z=8>
        <x=3, y=5, z=-1>
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1(steps: 10) == 179)
        }

        @Test
        func part2_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart2() == 2772)
        }

        private let secondExample: Input = """
        <x=-8, y=-10, z=0>
        <x=5, y=5, z=10>
        <x=2, y=-7, z=3>
        <x=9, y=-8, z=-3>
        """

        @Test
        func energyAfterOneHundredSteps() throws {
            let problem = try CurrentPuzzle(secondExample)
            #expect(problem.solvePart1(steps: 100) == 1940)
        }

        @Test
        func secondSystemPeriod() throws {
            let problem = try CurrentPuzzle(secondExample)
            #expect(problem.solvePart2() == 4_686_774_924)
        }

        @Test
        func equalAndUnequalAxes() throws {
            let problem = try CurrentPuzzle("<x=3, y=0, z=0>\n<x=5, y=0, z=0>")
            #expect(problem.solvePart1(steps: 1) == 8)
        }

        @Test
        func europaMovesByItsVelocity() throws {
            let problem = try CurrentPuzzle("<x=1, y=2, z=3>")
            #expect(problem.positions(after: 1, initialVelocities: [.init(-2, 0, 3)]) == [.init(-1, 2, 6)])
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1(steps: 1000) == 10_189)
            #expect(problem.solvePart2() == 469_671_086_427_712)
        }
    }
}
