// swift-tools-version: 6.2

import Foundation
import PackageDescription

private let utilsAndAsyncAlgorithms: [Target.Dependency] = [
    .target(name: "Utils"),
    .product(name: "AsyncAlgorithms", package: "swift-async-algorithms"),
]
private let lapack: [SwiftSetting] = [.swiftLanguageMode(.v6), .define("ACCELERATE_NEW_LAPACK")]

private struct Event {
    let target: Target
    let testSources: [String]
    let inputs: [Resource]
    let excludedFromTests: [String]
}

private func event(
    _ year: Int, solutions solutionDays: [Int], tests testDays: [Int]? = nil,
    inputs inputDays: [Int]? = nil, part1: [Int]? = nil, part2: [Int]? = nil,
    hasImports: Bool = false, hasTestSupport: Bool = true
) -> Event {
    func paths(_ days: [Int], suffix: String) -> [String] {
        days.map { day in
            let directory = String(format: "Day%02d", day)
            return "\(directory)/\(year)_\(directory)\(suffix)"
        }
    }

    let path = "Events/\(year)"
    let solutions = paths(solutionDays, suffix: ".swift") + (hasImports ? ["\(year)_Imports.swift"] : [])
    let tests = (hasTestSupport ? ["\(year)_TestSupport.swift"] : []) + paths(testDays ?? solutionDays, suffix: "Tests.swift")
    let inputs = paths(inputDays ?? solutionDays, suffix: ".txt")
    let statements = paths(part1 ?? solutionDays, suffix: "_Part1.md") + paths(part2 ?? solutionDays, suffix: "_Part2.md")
    let dependencies: [Target.Dependency] = switch year {
        case 2026: utilsAndAsyncAlgorithms + [.product(name: "Graphs", package: "swift-graphs")]
        case 2022: utilsAndAsyncAlgorithms + [.product(name: "BigInt", package: "BigInt")]
        case 2020...2025: utilsAndAsyncAlgorithms
        default: ["Utils"]
    }
    let swiftSettings: [SwiftSetting]? = switch year {
        case 2023, 2024: lapack
        case 2025: nil
        default: [.swiftLanguageMode(.v6)]
    }

    return Event(
        target: .target(
            name: "AoC-\(year)",
            dependencies: dependencies,
            path: path,
            exclude: statements + inputs + tests,
            sources: solutions,
            swiftSettings: swiftSettings
        ),
        testSources: tests.map { "\(path)/\($0)" },
        inputs: inputs.map { .copy("\(path)/\($0)") },
        excludedFromTests: (statements + solutions).map { "\(path)/\($0)" }
    )
}

private let events = [
    // Begin puzzle inventory
    event(2026, solutions: Array(1...12)),
    event(2025, solutions: Array(1...12)),
    event(2024, solutions: Array(1...25), part2: Array(1...24)),
    event(2023, solutions: Array(1...25), hasImports: true),
    event(2022, solutions: Array(1...25), hasImports: true),
    event(2021, solutions: Array(1...25), hasImports: true),
    event(2020, solutions: Array(1...25), part2: Array(1...24), hasImports: true),
    event(2019, solutions: Array(1...25)),
    event(2018, solutions: Array(1...25)),
    event(2017, solutions: Array(1...25)),
    event(2016, solutions: Array(1...25)),
    event(2015, solutions: Array(1...25)),
    // End puzzle inventory
]

let package = Package(
    name: "AdventOfCode",
    platforms: [
        .macOS(.v15),
        .iOS(.v18),
    ],
    products: [
        .executable(name: "FetchEvents", targets: ["FetchEvents"]),
        .library(name: "AoC_2023", targets: ["AoC-2023"]),
    ],
    dependencies: [
        .package(url: "https://github.com/apple/swift-algorithms.git", from: "1.2.0"),
        .package(url: "https://github.com/apple/swift-async-algorithms.git", from: "1.0.0"),
        .package(url: "https://github.com/apple/swift-argument-parser.git", from: "1.2.0"),
        .package(url: "https://github.com/apple/swift-collections.git", from: "1.0.0"),
        .package(url: "https://github.com/attaswift/BigInt.git", from: "5.7.0"),
        .package(url: "https://github.com/scinfu/SwiftSoup.git", from: "2.4.3"),
        .package(
            url: "https://github.com/tevelee/swift-graphs.git",
            .upToNextMinor(from: "0.8.0"),
            traits: [.defaults, "GridGraph", "Optimization", "Advanced"]
        ),
        .package(url: "https://github.com/ordo-one/benchmark.git", from: "1.40.0"),
    ],
    targets: events.map(\.target) + [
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
                .product(name: "BigInt", package: "BigInt"),
                .product(name: "Algorithms", package: "swift-algorithms"),
                .product(name: "AsyncAlgorithms", package: "swift-async-algorithms"),
                .product(name: "Collections", package: "swift-collections"),
                .product(name: "Graphs", package: "swift-graphs"),
            ],
            swiftSettings: [.swiftLanguageMode(.v6)]
        ),
        .testTarget(
            name: "AdventOfCodeTests",
            dependencies: events.map { .target(name: $0.target.name) } + ["Utils", "FetchEvents"],
            path: ".",
            exclude: ["Sources", "Benchmarks", "DEVELOPMENT.md", "Makefile", "README.md"] + events.flatMap(\.excludedFromTests),
            sources: ["Tests"] + events.flatMap(\.testSources),
            resources: events.flatMap(\.inputs)
        ),
        .executableTarget(
            name: "FetchEvents",
            dependencies: [
                .product(name: "SwiftSoup", package: "SwiftSoup"),
                .product(name: "ArgumentParser", package: "swift-argument-parser"),
            ],
            swiftSettings: [.swiftLanguageMode(.v6)]
        ),
        .executableTarget(name: "RunBenchmarks"),
    ]
)
