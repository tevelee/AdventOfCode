import AoC_2015
import Testing

private typealias CurrentPuzzle = AoC_2015_Day22
extension CurrentPuzzle: Puzzle {}

private struct Day22 {
    @Test
    func part1_intro1() throws {
        let problem = try CurrentPuzzle("""
        Hit Points: 13
        Damage: 8
        """)
        #expect(problem.solvePart1(hitPoints: 10, mana: 250) == 226)
    }

    @Test
    func part1_intro2() throws {
        let problem = try CurrentPuzzle("""
        Hit Points: 14
        Damage: 8
        """)
        #expect(problem.solvePart1(hitPoints: 10, mana: 250) == 641)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 1269)
        #expect(problem.solvePart2() == 1309)
    }
}
