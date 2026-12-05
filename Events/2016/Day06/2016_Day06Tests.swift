import AoC_2016
import PuzzleTestSupport
import Testing
import Utils

private typealias CurrentPuzzle = AoC_2016_Day6

@Suite(.disabled("Puzzle solution pending"))
private struct Day6 {
    private let example: Input = """
    eedadn
    drvtee
    eandsr
    raavrd
    atevrs
    tsrnev
    sdttsa
    rasrtv
    nssdts
    ntnada
    svetve
    tesnvt
    vntsnd
    vrdear
    dvrsen
    enarar
    """

    @Test
    func part1_intro() async throws {
        let problem = CurrentPuzzle(example)
        #expect(try await problem.solvePart1() == "easter")
    }

    @Test
    func part2_intro() async throws {
        let problem = CurrentPuzzle(example)
        #expect(try await problem.solvePart2() == "advent")
    }

    @Test(.tags(.live))
    func live() async throws {
        let problem = try CurrentPuzzle(.live(in: .module))
        #expect(try await problem.solvePart1() == "ygjzvzib")
        #expect(try await problem.solvePart2() == "pdesmnoz")
    }
}
