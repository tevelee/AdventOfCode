import AoC_2022
import Testing

private typealias CurrentPuzzle = AoC_2022_Day18

extension Year2022 {
    struct Day18 {
        private let example: Input = """
        2,2,2
        1,2,2
        3,2,2
        2,1,2
        2,3,2
        2,2,1
        2,2,3
        2,2,4
        2,2,6
        1,2,5
        3,2,5
        2,1,5
        2,3,5
        """

        @Test
        func part1_intro() async throws {
            let problem = CurrentPuzzle(example)
            #expect(try await problem.solvePart1() == 64)
        }

        @Test
        func part2_intro() async throws {
            let problem = CurrentPuzzle(example)
            #expect(try await problem.solvePart2() == 58)
        }

        @Test
        func overlappingScanCoordinatesDescribeOneCube() async throws {
            let scan: Input = """
            0,0,0
            1,0,0
            1,0,0
            """
            let problem = CurrentPuzzle(scan)
            #expect(try await problem.solvePart1() == 10)
            #expect(try await problem.solvePart2() == 10)
        }

        @Test
        func invalidCubeCoordinateThrowsParseError() async {
            let problem = CurrentPuzzle("0,unknown,2")
            await #expect(throws: ParseError.self) { try await problem.solvePart1() }
        }

        @Test(.tags(.live))
        func live() async throws {
            let problem = try CurrentPuzzle()
            #expect(try await problem.solvePart1() == 4460)
            #expect(try await problem.solvePart2() == 2498)
        }
    }
}
