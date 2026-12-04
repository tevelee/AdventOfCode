import Foundation

private let puzzleTracingEnabled = ProcessInfo.processInfo.environment["AOC_TRACE"] == "1"

package func withPuzzleTrace(_ write: () -> Void) {
    if puzzleTracingEnabled {
        write()
    }
}
