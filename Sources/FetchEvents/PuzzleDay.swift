import Foundation

struct PuzzleDay {
    let year: Int
    let day: Int

    static func days(in year: Int) -> ClosedRange<Int> {
        1...(year < 2025 ? 25 : 12)
    }

    var scoredParts: [Int] {
        day == Self.days(in: year).upperBound ? [1] : [1, 2]
    }

    var moduleName: String {
        "AoC_\(year)"
    }

    var className: String {
        "\(moduleName)_Day\(day)"
    }

    var dayName: String {
        String(format: "Day%02d", day)
    }

    var fileStem: String {
        "\(year)_\(dayName)"
    }

    var inputFileName: String {
        "\(fileStem).txt"
    }

    func statementFileName(part: Int) -> String {
        "\(fileStem)_Part\(part).md"
    }

    var puzzleAddress: String {
        "https://adventofcode.com/\(year)/day/\(day)"
    }

    func eventDirectory(in root: URL) -> URL {
        root.appending(components: "Events", String(year))
    }

    func dayDirectory(in root: URL) -> URL {
        eventDirectory(in: root).appending(component: dayName)
    }
}
