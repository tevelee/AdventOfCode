import AoC_2015
import Testing

private typealias CurrentPuzzle = AoC_2015_Day21

extension Year2015 {
    @Suite(.disabled("Puzzle solution pending"))
    struct Day21 {
        @Test
        func cheapestWeaponBeatsExampleBoss() throws {
            let problem = try CurrentPuzzle("""
            Hit Points: 12
            Damage: 7
            Armor: 2
            """)
            #expect(problem.solvePart1() == 8)
        }

        @Test
        func exampleDuel() throws {
            let problem = try CurrentPuzzle("Hit Points: 12\nDamage: 7\nArmor: 2")
            #expect(problem.playerWins(hitPoints: 8, damage: 5, armor: 5))
        }

        @Test
        func part2_mostExpensiveLosingLoadout() throws {
            let problem = try CurrentPuzzle("Hit Points: 1000\nDamage: 1000\nArmor: 0")
            #expect(problem.solvePart2() == 356)
        }

        @Test(.tags(.live))
        func live() throws {
            let problem = try CurrentPuzzle()
            #expect(problem.solvePart1() == 111)
            #expect(problem.solvePart2() == 188)
        }
    }
}
