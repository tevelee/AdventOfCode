import AoC_2016
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2016_Day8

extension Year2016 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day8 {
        private let example: Input = """
        rect 3x2
        rotate column x=1 by 1
        rotate row y=0 by 4
        rotate column x=1 by 1
        """

        @Test
        func part1_intro() async throws {
            let problem = CurrentPuzzle(example)
            #expect(try await problem.solvePart1(width: 7, height: 3) == 6)
        }

        @Test
        func displayedPixels() async throws {
            let problem = CurrentPuzzle(example)
            #expect(try await problem.render(width: 7, height: 3) == """
            .#..#.#
            #.#....
            .#.....
            """)
        }

        @Test
        func rectangle() async throws {
            let problem = CurrentPuzzle("rect 3x2")
            #expect(try await problem.render(width: 7, height: 3) == "###....\n###....\n.......")
        }

        @Test
        func rotatedColumn() async throws {
            let problem = CurrentPuzzle("rect 3x2\nrotate column x=1 by 1")
            #expect(try await problem.render(width: 7, height: 3) == "#.#....\n###....\n.#.....")
        }

        @Test
        func rotatedRow() async throws {
            let problem = CurrentPuzzle("rect 3x2\nrotate column x=1 by 1\nrotate row y=0 by 4")
            #expect(try await problem.render(width: 7, height: 3) == "....#.#\n###....\n.#.....")
        }

        @Test
        func readsLetterL() async throws {
            let problem = CurrentPuzzle("""
            rect 4x1
            rotate column x=0 by 5
            rotate column x=1 by 5
            rotate column x=2 by 5
            rotate column x=3 by 5
            rect 1x6
            """)
            #expect(try await problem.solvePart2(width: 5, height: 6) == "L")
        }

        @Test(.tags(.live))
        func live() async throws {
            let problem = try CurrentPuzzle()
            #expect(try await problem.solvePart1(width: 50, height: 6) == 123)
            #expect(try await problem.solvePart2(width: 50, height: 6) == "AFBUPZBJPS")
        }
    }
}
