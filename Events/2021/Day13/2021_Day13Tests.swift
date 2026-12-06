import AoC_2021
import Testing

private typealias CurrentPuzzle = AoC_2021_Day13

extension Year2021 {
    struct Day13 {
        private let example: Input = """
        6,10
        0,14
        9,10
        0,3
        10,4
        4,11
        6,0
        6,12
        4,1
        0,13
        10,12
        3,4
        3,0
        8,4
        1,10
        2,14
        8,10
        9,0

        fold along y=7
        fold along x=5
        """

        @Test
        func part1_intro() throws {
            let problem = try CurrentPuzzle(example)
            #expect(problem.solvePart1() == 17)
        }

        @Test
        func dotsOnTheUnfoldedPaper() throws {
            let problem = try CurrentPuzzle(example)
            #expect(diagram(of: problem, afterFolds: 0) == """
            ...#..#..#.
            ....#......
            ...........
            #..........
            ...#....#.#
            ...........
            ...........
            ...........
            ...........
            ...........
            .#....#.##.
            ....#......
            ......#...#
            #..........
            #.#........
            """)
        }

        @Test
        func dotsAfterTheHorizontalFold() throws {
            let problem = try CurrentPuzzle(example)
            #expect(diagram(of: problem, afterFolds: 1) == """
            #.##..#..#.
            #...#......
            ......#...#
            #...#......
            .#.#..#.###
            ...........
            ...........
            """)
        }

        @Test
        func verticalFoldCompletesTheSquare() throws {
            let problem = try CurrentPuzzle(example)
            #expect(diagram(of: problem, afterFolds: 2) == """
            #####
            #...#
            #...#
            #...#
            #####
            .....
            .....
            """)
        }

        @Test
        func foldsHorizontallyWithoutAVerticalInstruction() {
            let problem = CurrentPuzzle("""
            0,1
            0,5

            fold along y=3
            """)
            #expect(problem.solvePart1() == 1)
            #expect(diagram(of: problem, afterFolds: 1) == ".\n#\n.")
        }

        @Test
        func offCenterFoldsKeepLaterCreasesInPlace() {
            let problem = CurrentPuzzle("""
            0,0
            2,0
            7,0

            fold along x=3
            fold along x=1
            """)
            #expect(diagram(of: problem, afterFolds: 1) == "##.#")
            #expect(diagram(of: problem, afterFolds: 2) == "##")
        }

        private func diagram(of problem: CurrentPuzzle, afterFolds count: Int) -> String {
            let paper = problem.paper(afterFolds: count)
            return (0..<paper.height).map { y in
                (0..<paper.width).map { x in
                    paper.dots.contains(.init(x: x, y: y)) ? "#" : "."
                }.joined()
            }.joined(separator: "\n")
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 729)
            #expect(problem.solvePart2() == "RGZLBHFP")
        }
    }
}
