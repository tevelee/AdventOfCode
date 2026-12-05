// swift-tools-version: 6.0

import Foundation
import PackageDescription

private let utilsAndAsyncAlgorithms: [Target.Dependency] = [
    .target(name: "Utils"),
    .product(name: "AsyncAlgorithms", package: "swift-async-algorithms"),
]
private let lapack: [SwiftSetting] = [.swiftLanguageMode(.v6), .define("ACCELERATE_NEW_LAPACK")]

private struct PuzzleDay {
    private let pathPrefix: String

    init(_ number: Int, in year: Int) {
        let name = String(format: "Day%02d", number)
        pathPrefix = "\(name)/\(year)_\(name)"
    }

    var solution: String { "\(pathPrefix).swift" }
    var tests: String { "\(pathPrefix)Tests.swift" }
    var input: String { "\(pathPrefix).txt" }
    var statements: [String] { [1, 2].map { "\(pathPrefix)_Part\($0).md" } }
}

private func event(
    _ year: Int,
    through lastDay: Int,
    inputsThrough lastInputDay: Int? = nil,
    dependencies: [Target.Dependency] = ["Utils"],
    additionalSources: [String] = [],
    swiftSettings: [SwiftSetting]? = [.swiftLanguageMode(.v6)]
) -> [Target] {
    let path = "Events/\(year)"
    let eventDirectory = URL(fileURLWithPath: #filePath).deletingLastPathComponent().appendingPathComponent(path)
    let days = (1...lastDay).map { PuzzleDay($0, in: year) }
    let solutions = days.map(\.solution) + additionalSources
    let tests = days.map(\.tests)
    let inputs = (1...(lastInputDay ?? lastDay)).map { PuzzleDay($0, in: year).input }
    let statements = days.flatMap(\.statements).filter {
        FileManager.default.fileExists(atPath: eventDirectory.appendingPathComponent($0).path)
    }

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

// FetchEvents advances this inventory after it writes a day's files.
private let registeredDays = [
    // Begin puzzle days
    2015: 25,
    2016: 25,
    2017: 25,
    2018: 25,
    2019: 25,
    2020: 25,
    2021: 25,
    2022: 25,
    2023: 25,
    2024: 25,
    2025: 12,
    2026: 6,
    // End puzzle days
]

private let eventTargets = registeredDays.sorted { $0.key > $1.key }.flatMap { year, day -> [Target] in
    switch year {
    case 2026:
        return event(year, through: day, inputsThrough: 12, dependencies: utilsAndAsyncAlgorithms + [.product(name: "Graphs", package: "swift-graphs")])
    case 2025:
        return event(year, through: day, dependencies: utilsAndAsyncAlgorithms, swiftSettings: nil)
    case 2024:
        return event(year, through: day, dependencies: utilsAndAsyncAlgorithms, swiftSettings: lapack)
    case 2023:
        return event(year, through: day, dependencies: utilsAndAsyncAlgorithms, additionalSources: ["2023_Imports.swift"], swiftSettings: lapack)
    case 2022:
        return event(year, through: day, dependencies: utilsAndAsyncAlgorithms, additionalSources: ["2022_Imports.swift"])
    case 2021:
        return event(year, through: day, dependencies: utilsAndAsyncAlgorithms, additionalSources: ["2021_Imports.swift"])
    case 2020:
        return event(year, through: day, dependencies: utilsAndAsyncAlgorithms, additionalSources: ["2020_Imports.swift"])
    case 2019:
        return event(year, through: day)
    case 2018:
        return event(year, through: day)
    case 2017:
        return event(year, through: day)
    case 2016:
        return event(year, through: day)
    case 2015:
        return event(year, through: day)
    default:
        return event(year, through: day)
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
         .package(url: "https://github.com/tevelee/swift-graphs.git", from: "0.4.4")
    ],
    targets: eventTargets + [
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
    ]
)
