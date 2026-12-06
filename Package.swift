// swift-tools-version: 6.2

import Foundation
import PackageDescription

private let utilsAndAsyncAlgorithms: [Target.Dependency] = [
    .target(name: "Utils"),
    .product(name: "AsyncAlgorithms", package: "swift-async-algorithms"),
]
private let lapack: [SwiftSetting] = [.swiftLanguageMode(.v6), .define("ACCELERATE_NEW_LAPACK")]

private let eventsDirectory = URL(fileURLWithPath: #filePath)
    .deletingLastPathComponent()
    .appendingPathComponent("Events")

private struct PuzzleDay {
    private let pathPrefix: String

    init(directory: String, year: Int) {
        pathPrefix = "\(directory)/\(year)_\(directory)"
    }

    var solution: String { "\(pathPrefix).swift" }
    var tests: String { "\(pathPrefix)Tests.swift" }
    var input: String { "\(pathPrefix).txt" }
    var statements: [String] { [1, 2].map { "\(pathPrefix)_Part\($0).md" } }
}

private func event(
    _ year: Int,
    dependencies: [Target.Dependency] = ["Utils"],
    additionalSources: [String] = [],
    swiftSettings: [SwiftSetting]? = [.swiftLanguageMode(.v6)]
) throws -> [Target] {
    let path = "Events/\(year)"
    let directory = eventsDirectory.appendingPathComponent(String(year))
    let files = Set(try FileManager.default.subpathsOfDirectory(atPath: directory.path))
    let days = files.filter { $0.wholeMatch(of: /Day[0-9]{2}/) != nil }.sorted()
        .map { PuzzleDay(directory: $0, year: year) }
    let solutions = days.map(\.solution).filter(files.contains) + additionalSources
    let tests = (["\(year)_TestSupport.swift"] + days.map(\.tests)).filter(files.contains)
    let inputs = days.map(\.input).filter(files.contains)
    let statements = days.flatMap(\.statements).filter(files.contains)

    return [
        .target(
            name: "AoC-\(year)",
            dependencies: dependencies,
            path: path,
            exclude: statements + inputs + tests,
            sources: solutions,
            swiftSettings: swiftSettings
        ),
        .testTarget(
            name: "AoC-\(year)-Tests",
            dependencies: [.target(name: "AoC-\(year)"), .target(name: "PuzzleTestSupport")],
            path: path,
            exclude: statements + solutions,
            sources: tests,
            resources: inputs.map { .copy($0) },
            swiftSettings: [.swiftLanguageMode(.v6)]
        ),
    ]
}

// FetchEvents updates this fingerprint when puzzle filenames change so SwiftPM reevaluates the manifest.
// Puzzle file fingerprint: 1bedd28683b69300d8836432fbbe8ba9ad9326b34b41b29e4581e1a456f5d01f

private let years = try FileManager.default.contentsOfDirectory(at: eventsDirectory, includingPropertiesForKeys: [.isDirectoryKey])
    .filter { try $0.resourceValues(forKeys: [.isDirectoryKey]).isDirectory == true }
    .map(\.lastPathComponent)
    .filter { $0.wholeMatch(of: /[0-9]{4}/) != nil }
    .compactMap(Int.init)
    .sorted(by: >)

private let eventTargets = try years.flatMap { year -> [Target] in
    switch year {
    case 2026:
        try event(year, dependencies: utilsAndAsyncAlgorithms + [.product(name: "Graphs", package: "swift-graphs")])
    case 2025:
        try event(year, dependencies: utilsAndAsyncAlgorithms, swiftSettings: nil)
    case 2024:
        try event(year, dependencies: utilsAndAsyncAlgorithms, swiftSettings: lapack)
    case 2023:
        try event(year, dependencies: utilsAndAsyncAlgorithms, additionalSources: ["2023_Imports.swift"], swiftSettings: lapack)
    case 2022:
        try event(year, dependencies: utilsAndAsyncAlgorithms, additionalSources: ["2022_Imports.swift"])
    case 2021:
        try event(year, dependencies: utilsAndAsyncAlgorithms, additionalSources: ["2021_Imports.swift"])
    case 2020:
        try event(year, dependencies: utilsAndAsyncAlgorithms, additionalSources: ["2020_Imports.swift"])
    case 2019:
        try event(year)
    case 2018:
        try event(year)
    case 2017:
        try event(year)
    case 2016:
        try event(year)
    case 2015:
        try event(year)
    default:
        try event(year)
    }
}

let package = Package(
    name: "AdventOfCode",
    platforms: [
        .macOS(.v15),
        .iOS(.v18)
    ],
    products: [
        .executable(name: "FetchEvents", targets: ["FetchEvents"]),
        .library(name: "AoC_2023", targets: ["AoC-2023"])
    ],
    dependencies: [
         .package(url: "https://github.com/apple/swift-algorithms.git", from: "1.2.0"),
         .package(url: "https://github.com/apple/swift-async-algorithms.git", from: "1.0.0"),
         .package(url: "https://github.com/apple/swift-argument-parser.git", from: "1.2.0"),
         .package(url: "https://github.com/apple/swift-collections.git", from: "1.0.0"),
         .package(url: "https://github.com/scinfu/SwiftSoup.git", from: "2.4.3"),
         .package(
             url: "https://github.com/tevelee/swift-graphs.git",
             .upToNextMinor(from: "0.6.1"),
             traits: [.defaults, "GridGraph", "Optimization", "Advanced"]
         ),
         .package(url: "https://github.com/ordo-one/benchmark.git", from: "1.40.0"),
    ],
    targets: eventTargets + [
        .executableTarget(
            name: "Puzzles",
            dependencies: [
                .product(name: "Benchmark", package: "benchmark"),
                "Utils", "AoC-2020", "AoC-2021", "AoC-2022", "AoC-2023", "AoC-2024", "AoC-2025", "AoC-2026",
            ],
            path: "Benchmarks/Puzzles",
            plugins: [.plugin(name: "BenchmarkPlugin", package: "benchmark")]
        ),
        .target(
            name: "Utils",
            dependencies: [
                .product(name: "Algorithms", package: "swift-algorithms"),
                .product(name: "AsyncAlgorithms", package: "swift-async-algorithms"),
                .product(name: "Collections", package: "swift-collections"),
                .product(name: "Graphs", package: "swift-graphs"),
            ],
            swiftSettings: [.swiftLanguageMode(.v6)]
        ),
        .target(
            name: "PuzzleTestSupport",
            dependencies: ["Utils"],
            path: "Tests/PuzzleTestSupport"
        ),
        .testTarget(
            name: "Utils-Tests",
            dependencies: ["Utils"],
            path: "Tests/Utils",
            swiftSettings: [.swiftLanguageMode(.v6)]
        ),

        .executableTarget(
            name: "FetchEvents",
            dependencies: [
                .product(name: "SwiftSoup", package: "SwiftSoup"),
                .product(name: "ArgumentParser", package: "swift-argument-parser"),
            ],
            swiftSettings: [.swiftLanguageMode(.v6)]
        ),
        .testTarget(name: "FetchEventsTests", dependencies: ["FetchEvents"]),
        .executableTarget(name: "RunBenchmarks"),
    ]
)
