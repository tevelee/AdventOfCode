import AoC_2020
import PuzzleTestSupport
import Testing

private typealias CurrentPuzzle = AoC_2020_Day21

@Suite(.disabled("Puzzle solution pending"))
private struct Day21 {
    private let example: Input = """
    mxmxvkd kfcds sqjhc nhms (contains dairy, fish)
    trh fvjkl sbzzf mxmxvkd (contains dairy)
    sqjhc fvjkl (contains soy)
    sqjhc mxmxvkd sbzzf (contains fish)
    """

    @Test
    func part1_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart1() == 5)
    }

    @Test
    func part2_intro() throws {
        let problem = try CurrentPuzzle(example)
        #expect(problem.solvePart2() == "mxmxvkd,sqjhc,fvjkl")
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle(.live(in: .module))
        #expect(problem.solvePart1() == 2517)
        #expect(problem.solvePart2() == "rhvbn,mmcpg,kjf,fvk,lbmt,jgtb,hcbdb,zrb")
    }
}
