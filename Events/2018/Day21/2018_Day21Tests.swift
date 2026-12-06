import AoC_2018
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2018_Day21

extension Year2018 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day21 {
        private let twoHaltingValues: Input = """
        #ip 5
        seti 1 0 1
        eqrr 1 0 2
        addr 2 5 5
        seti 4 0 5
        seti 99 0 5
        seti 2 0 1
        eqrr 1 0 2
        addr 2 5 5
        seti 0 0 5
        seti 99 0 5
        """

        @Test
        func firstHaltingValue() throws {
            let problem = try CurrentPuzzle(twoHaltingValues)
            #expect(problem.solvePart1() == 1)
        }

        @Test
        func lastHaltingValue() throws {
            let problem = try CurrentPuzzle(twoHaltingValues)
            #expect(problem.solvePart2() == 2)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 2_525_738)
            #expect(problem.solvePart2() == 11_316_540)
        }
    }
}
