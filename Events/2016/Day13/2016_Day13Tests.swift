import AoC_2016
import Testing

private typealias CurrentPuzzle = AoC_2016_Day13

extension Year2016 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day13 {
        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle("10")
            #expect(problem.solvePart1(targetX: 7, targetY: 4) == 11)
        }

        @Test
        func part2_includesStartingLocation() throws {
            let problem = try CurrentPuzzle("10")
            #expect(problem.solvePart2(steps: 0) == 1)
        }

        @Test
        func officeLayout() throws {
            let problem = try CurrentPuzzle("10")
            let rows = (0..<7).map { y in
                (0..<10).map { x in problem.isWall(x: x, y: y) ? "#" : "." }.joined()
            }
            #expect(rows == [".#.####.##", "..#..#...#", "#....##...", "###.#.###.", ".##..#..#.", "..##....#.", "#...##.###"])
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1(targetX: 31, targetY: 39) == 82)
            #expect(problem.solvePart2(steps: 50) == 138)
        }
    }
}
