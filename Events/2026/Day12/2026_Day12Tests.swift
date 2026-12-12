import AoC_2026
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2026_Day12

extension Year2026 {
    struct Day12 {
        private let example: Input = """
        Room "T":

        92tt9
        2929t
        TTt2T
        ttt29
        99t9t

        ##.##
        ##..#
        ..#..
        #...#
        ##.##

        Room "t":

        t9tt9
        9t2tt
        t9t9t
        tt22t
        9tt29

        ##.##
        ##..#
        ..#..
        #..##
        ##.##

        Room "9":

        92229
        ttt9t
        t2ttt
        t9t29
        9tt9t

        ##.##
        ###.#
        ..#..
        #.###
        ##.##

        Room "2":

        92299
        222t2
        222t2
        9t222
        29229

        ##.##
        #..##
        ..#..
        ##..#
        ##.##
        """

        @Test
        func part1_withoutExpansions() throws {
            let problem = try CurrentPuzzle(example)
            #expect(try problem.solvePart1(expansions: 0) == 40)
        }

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(try problem.solvePart1() == 19_472_200)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(try problem.solvePart1() == 969_026_638_395_306)
        }
    }
}
