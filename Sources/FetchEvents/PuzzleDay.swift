import Foundation

package struct PuzzleDay {
    let year: Int
    let day: Int

    package init(year: Int, day: Int) {
        self.year = year
        self.day = day
    }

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

    package var inputFileName: String {
        "\(fileStem).txt"
    }

    package func statementFileName(part: Int) -> String {
        "\(fileStem)_Part\(part).md"
    }

    var puzzleAddress: String {
        "https://adventofcode.com/\(year)/day/\(day)"
    }

    package func eventDirectory(in root: URL) -> URL {
        root.appending(components: "Events", String(year))
    }

    package func dayDirectory(in root: URL) -> URL {
        eventDirectory(in: root).appending(component: dayName)
    }
}
