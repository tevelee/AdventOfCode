import AoC_2015
import Testing

private typealias CurrentPuzzle = AoC_2015_Day21
extension CurrentPuzzle: Puzzle {}

private struct Day21 {
    @Test
    func cheapestWeaponBeatsExampleBoss() throws {
        let problem = try CurrentPuzzle("""
        Hit Points: 12
        Damage: 7
        Armor: 2
        """)
        #expect(problem.solvePart1() == 8)
    }

    @Test(.tags(.live))
    func live() throws {
        let problem = try CurrentPuzzle()
        #expect(problem.solvePart1() == 111)
        #expect(problem.solvePart2() == 188)
    }
}
