import AoC_2019
import Testing

private typealias CurrentPuzzle = AoC_2019_Day18
extension CurrentPuzzle: Puzzle {}

private struct Day18 {
    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle("""
        #########
        #b.A.@.a#
        #########
        """)
        #expect(problem.solvePart1() == 8)
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle("""
        #######
        #a.#Cd#
        ##...##
        ##.@.##
        ##...##
        #cB#Ab#
        #######
        """)
        #expect(problem.solvePart2() == 8)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 6162)
        #expect(problem.solvePart2() == 1556)
    }
}
