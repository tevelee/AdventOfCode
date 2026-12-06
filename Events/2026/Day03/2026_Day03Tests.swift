import AoC_2026
import PuzzleTestSupport
import Testing

private typealias CurrentPuzzle = AoC_2026_Day3
extension CurrentPuzzle: Puzzle {}

private struct Day3 {
    @Test
    func part1_intro1() throws {
        let problem = try CurrentPuzzle("""
        #...#
        .....
        .....
        .....
        #...#
        """)
        #expect(problem.solvePart1() == 1)
    }

    @Test
    func part1_intro2() throws {
        let problem = try CurrentPuzzle("""
        .#..#
        .....
        .....
        .#..#
        .....
        """)
        #expect(problem.solvePart1() == 1)
    }

    @Test
    func part1_intro3() throws {
        let problem = try CurrentPuzzle("""
        .....
        .....
        .##..
        .##..
        .....
        """)
        #expect(problem.solvePart1() == 1)
    }

    @Test
    func part1_intro4() throws {
        let problem = try CurrentPuzzle("""
        #.###
        .##.#
        ##.##
        .#.#.
        .##.#
        """)
        #expect(problem.solvePart1() == 1)
    }

    @Test
    func part1_intro5() throws {
        let problem = try CurrentPuzzle("""
        #..#
        .##.
        .##.
        #..#
        """)
        #expect(problem.solvePart1() == 2)
    }

    @Test
    func part1_intro6() throws {
        let problem = try CurrentPuzzle("""
        #...#
        .....
        ..#.#
        .....
        #.#.#
        """)
        #expect(problem.solvePart1() == 2)
    }

    @Test
    func part1_intro7() throws {
        let problem = try CurrentPuzzle("""
        #...#..
        .......
        ..#...#
        .......
        #...#..
        .......
        ..#...#
        """)
        #expect(problem.solvePart1() == 2)
    }

    @Test
    func part1_intro8() throws {
        let problem = try CurrentPuzzle("""
        .##..
        .##.#
        .....
        #.##.
        ..##.
        """)
        #expect(problem.solvePart1() == 2)
    }

    @Test
    func part1_intro9() throws {
        let problem = try CurrentPuzzle("""
        #.#.#
        .....
        #.#.#
        .....
        #.#.#
        """)
        #expect(problem.solvePart1() == 5)
    }

    @Test
    func part1_intro10() throws {
        let problem = try CurrentPuzzle("""
        #####
        #####
        #####
        #####
        #####
        """)
        #expect(problem.solvePart1() == 30)
    }

    @Test
    func part2_intro1() throws {
        let problem = try CurrentPuzzle("""
        #...#
        .....
        .....
        .....
        #...#
        """)
        #expect(problem.solvePart2() == 1)
    }

    @Test
    func part2_intro2() throws {
        let problem = try CurrentPuzzle("""
        .#...
        ....#
        .....
        #....
        ...#.
        """)
        #expect(problem.solvePart2() == 1)
    }

    @Test
    func part2_intro3() throws {
        let problem = try CurrentPuzzle("""
        ..#..
        .....
        #...#
        .....
        ..#..
        """)
        #expect(problem.solvePart2() == 1)
    }

    @Test
    func part2_intro4() throws {
        let problem = try CurrentPuzzle("""
        ....#..
        .......
        #......
        .......
        ......#
        .......
        ..#....
        """)
        #expect(problem.solvePart2() == 1)
    }

    @Test
    func part2_intro5() throws {
        let problem = try CurrentPuzzle("""
        #..#..#
        .......
        .......
        #..#..#
        .......
        .......
        #..#..#
        """)
        #expect(problem.solvePart2() == 6)
    }

    @Test
    func part2_intro6() throws {
        let problem = try CurrentPuzzle("""
        ..#....
        ....#..
        .#....#
        ...#...
        #....#.
        ..#....
        ....#..
        """)
        #expect(problem.solvePart2() == 6)
    }

    @Test
    func part2_intro7() throws {
        let problem = try CurrentPuzzle("""
        #.###
        .##.#
        ##.##
        .#.#.
        .##.#
        """)
        #expect(problem.solvePart2() == 5)
    }

    @Test
    func part2_intro8() throws {
        let problem = try CurrentPuzzle("""
        #######
        #######
        #######
        #######
        #######
        #######
        #######
        """)
        #expect(problem.solvePart2() == 196)
    }

    @Suite(.tags(.live), .serialized)
    struct Day3Live {
        private let problem: CurrentPuzzle
        init() async throws {
            problem = try await CurrentPuzzle()
        }
        
        @Test("Day 3 Part 1")
        func part1() {
            #expect(problem.solvePart1() == 413)
        }
        
        @Test("Day 3 Part 2")
        func part2() {
            #expect(problem.solvePart2() == 2467)
        }
    }
}
