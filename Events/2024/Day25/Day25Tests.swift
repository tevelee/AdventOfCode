import AoC_2024
import Testing

private typealias CurrentPuzzle = AoC_2024_Day25
extension CurrentPuzzle: Puzzle {}

private struct Day25 {
    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle("""
        #####
        .####
        .####
        .####
        .#.#.
        .#...
        .....
        
        #####
        ##.##
        .#.##
        ...##
        ...#.
        ...#.
        .....
        
        .....
        #....
        #....
        #...#
        #.#.#
        #.###
        #####
        
        .....
        .....
        #.#..
        ###..
        ###.#
        ###.#
        #####
        
        .....
        .....
        .....
        #....
        #.#..
        #.#.#
        #####
        """)
        #expect(problem.solve() == 3)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solve() == 3_057)
    }
}
