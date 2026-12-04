import AoC_2020
import Testing

private typealias CurrentPuzzle = AoC_2020_Day24
extension CurrentPuzzle: Puzzle {}

private struct Day24 {
    private let example: Input = """
    sesenwnenenewseeswwswswwnenewsewsw
    neeenesenwnwwswnenewnwwsewnenwseswesw
    seswneswswsenwwnwse
    nwnwneseeswswnenewneswwnewseswneseene
    swweswneswnenwsewnwneneseenw
    eesenwseswswnenwswnwnwsewwnwsene
    sewnenenenesenwsewnenwwwse
    wenwwweseeeweswwwnwwe
    wsweesenenewnwwnwsenewsenwwsesesenwne
    neeswseenwwswnwswswnw
    nenwswwsewswnenenewsenwsenwnesesenew
    enewnwewneswsewnwswenweswnenwsenwsw
    sweneswneswneneenwnewenewwneswswnese
    swwesenesewenwneswnwwneseswwne
    enesenwswwswneneswsenwnewswseenwsese
    wnwnesenesenenwwnenwsewesewsesesew
    nenewswnwewswnenesenwnesewesw
    eneswnwswnwsenenwnwnwwseeswneewsenese
    neswnwewnwnwseenwseesewsenwsweewe
    wseweeenwnesenwwwswnew
    """

    @Test
    func part1_intro() async throws {
        let problem = CurrentPuzzle(example)
        #expect(try await problem.solvePart1() == 10)
    }

    @Test
    func part2_intro() async throws {
        let problem = CurrentPuzzle(example)
        #expect(try await problem.solvePart2() == 2208)
    }

    @Test(.tags(.live))
    func live() async throws {
        let problem = try CurrentPuzzle()
        #expect(try await problem.solvePart1() == 512)
        #expect(try await problem.solvePart2() == 4120)
    }
}
