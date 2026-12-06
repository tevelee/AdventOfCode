import Darwin
import Foundation

// Xcode can launch a standalone package executable from any working directory.
let packageRoot = URL(filePath: #filePath).deletingLastPathComponent()
    .appending(path: "../..", directoryHint: .isDirectory).standardizedFileURL
var arguments = [
    "xcrun", "--sdk", "macosx", "--toolchain", "XcodeDefault", "swift", "package", "--package-path", packageRoot.path,
    "benchmark", "run", "--no-progress",
]
if let filter = ProcessInfo.processInfo.environment["AOC_BENCHMARK_FILTER"], !filter.isEmpty {
    arguments += ["--filter", filter]
}

// Replace the launcher so Xcode's Stop button and exit status belong to the benchmark command.
var argv = arguments.map { strdup($0) } + [nil]
execv("/usr/bin/xcrun", &argv)
perror("Launching the Swift package benchmark")
exit(EXIT_FAILURE)
